#import "style.typ": *
// 依据参考中文译本整理（原书 v0.6 结构）
= 认证加密

本章，我们终于来到了对称加密的最高点。在这里，我们将构建能够同时确保数据机密性和完整性的系统，即使面对的是那些能够同时与发送方和接收方进行恶意交互的，极具攻击性的攻击者。我们将这样的系统称为#strong[认证加密(authenticated
encryption)]。或者简单地称它们是 AE
安全的。本章将会收束我们对对称加密的讨论，还会展示如何在现实世界中正确地进行安全的加密。

回顾一下，当我们在第5章中讨论 CPA 安全性时，我们强调，CPA
安全性并不提供任何完整性保证。攻击者可以篡改 CPA
安全密码的输出，而不被解密者发现。在本章中，我们将会介绍许多现实世界中的设置，其中，未被发现的密文篡改会损害消息的机密性和完整性。因此，单靠
CPA
安全性几乎无法满足任何应用的实际需求。相对地，应用程序总是应该使用认证加密来确保消息的机密性和完整性。我们强调，即使一个系统只要求机密性，CPA
安全性也是远远不够的。

在本章中，我们将讨论认证加密的概念，并构建几个 AE 系统。有两种构建 AE
系统的一般范式。第一种被称为#strong[通用组合(generic
composition)]，它可以将 CPA 安全的密码与安全的 MAC
相结合。有许多方法可以结合这两个密码学原语，但并非所有的组合都是安全的。下面，我们简单考虑两个例子。

令 $( E \, D )$ 是一个密码，$( S \, V )$ 是一个 MAC。令
$k_(upright(e n c))$ 是一个密码密钥，$k_(upright(m a c))$ 是一个 MAC
密钥。我们立即就可以想到两种将加密与完整性相结合的方案，如图 9.1
所示，它们运行如下：

/ 先加密后 MAC: #block[
使用 $c arrow.l^(upright(R)) E ( k_(upright(e n c)) \, m )$
加密消息，然后用
$upright(t a g) arrow.l^(upright(R)) S ( k_(upright(m a c)) \, c )$
计算密文的 MAC；结果是密文-标签对
$( c \, upright(t a g) )$。这种方法在 TLS 1.2 协议和后续版本中，以及在
IPsec 协议和广泛使用的 NIST GCM 标准中都得到了支持（见 9.7 节）。
]

/ 先 MAC 后加密: #block[
使用
$upright(t a g) arrow.l^(upright(R)) S ( k_(upright(m a c)) \, m )$
计算消息的 MAC，然后使用
$c arrow.l^(upright(R)) E ( k_(upright(e n c)) \, ( m \, upright(t a g) ) )$
加密消息-标签对；结果是密文 $c$。这种方法被用在了 TLS 的旧版本（例如 SSL
3.0 和后续的 TLS 1.0 版本）和 802.11i WiFi 加密协议中。
]

事实证明，对于任意 CPA 安全的密码和安全的 MAC
的组合，都只有第一种方法是安全的。其直觉是，密文上的 MAC
可以防止对密文的任何篡改。我们将表明，第二种方法可能是不安全的------MAC
和密码之间的交互可能会出现问题，导致所产生的系统不是 AE
安全的。这使得一些已经被广泛部署的系统反复遭到攻击。

#fig("fig:9-1")[
两种组合加密和 MAC 的方法
]
构建认证加密的第二种范式是直接利用分组密码或
PRF，而不需要先构建一个独立的密码或
MAC。这种方法有时被称为#strong[集成方案(integrated schemes)]。OCB
加密模式是这一范式的一个典型案例（见练习 9.17）。其他的例子包括
IAPM、XCBC、CCFB 等方案。

#note[
#strong[认证加密标准。]

像 OpenSSL 这样的密码学库通常会提供一个 CPA 安全加密的接口（比如带有随机
IV 的计数器模式），以及一个单独用来计算消息的 MAC
的接口。在过去，开发者需要自己正确地组合这两种密码学原语来实现认证加密。每个系统的做法都不尽相同，而且，并非所有在实践中使用的实例都是安全的。

最近，一些安全认证加密标准被陆续提出。一种被称为 Galois 计数模式 (Galois
Counter Mode, GCM) 的流行方法使用先加密后 MAC
的方法来组合随机计数器模式加密和 Carter-Wegman MAC（见 9.7
节）。我们将在本章的稍后部分研究这种结构的细节及其安全性。我们鼓励开发者使用由底层密码学库提供的认证加密模式，而不要自己去实现它们。

]
== 认证加密：定义

首先，对于一个密码 $cal(E)$，我们定义什么叫做 $cal(E)$
提供认证加密。事实上，它必须满足两个属性。第一，$cal(E)$ 必须是 CPA
安全的。第二，$cal(E)$
必须提供密文完整性，其定义如下。密文完整性是一个新的属性，它抓住这样一个事实，即
$cal(E)$ 应当具备与 MAC 相似的属性。令 $cal(E) = ( E \, D )$
是一个定义在 $( cal(K) \, cal(M) \, cal(C) )$
上的密码。我们使用下面的攻击游戏来定义密文完整性，如图 9.2
所示。该游戏与 MAC 攻击游戏 6.1 相似。

#game("9.1", title: "密文完整性")[
对于一个定义在 $( cal(K) \, cal(M) \, cal(C) )$ 上的给定密码
$cal(E) = ( E \, D )$ 和一个给定对手 $cal(A)$，攻击游戏运行如下：

- 挑战者随机选择一个 $k arrow.l^(upright(R)) cal(K)$。

- $cal(A)$ 向挑战者发起多次查询。对于 $i = 1 \, 2 \, dots.h$，第 $i$
  次查询包含一条消息 $m_i in cal(M)$。挑战者计算
  $c_i arrow.l^(upright(R)) E ( k \, m_i )$，并将 $c_i$ 发送给
  $cal(A)$。

- 最后，$cal(A)$ 输出一个候选密文 $c in cal(C)$，该文本不在 $cal(A)$
  所得到的密文集合中，即： $ c in.not { c_1 \, c_2 \, dots.h } $

如果 $c$ 是用 $k$ 加密得到的一条有效密文，即
$D ( k \, c ) eq.not sans(r e j e c t)$，我们就称 $cal(A)$
赢得游戏。我们将 $cal(A)$ 相对于 $cal(E)$ 的优势定义为
$upright(C I) sans(a d v) [ cal(A) \, cal(E) ]$，即 $cal(A)$
赢得游戏的概率。最后，如果 $cal(A)$ 最多发起 $Q$ 次加密查询，我们就称
$cal(A)$ 是一个 #strong[$Q$ 次查询对手 ($Q$-query adversary)]。

]
#defn("9.1")[
如果对于每个有效对手
$cal(A)$，$upright(C I) sans(a d v) [ cal(A) \, cal(E) ]$
的值都可忽略不计，我们就称密码 $cal(E) = ( E \, D )$
提供#strong[密文完整性 (ciphertext integrity, CI)]。

]
CPA
安全性和密文完整性是认证加密所必须的属性。这在下面的定义中得到了体现。

#fig("fig:9-2")[
密文完整性攻击游戏（攻击游戏 9.1）
]
#defn("9.2")[
对于一个密码 $cal(E) = ( E \, D )$，如果 $cal(E)$ (1)
在选择明文攻击下是语义安全的，以及 (2) 能够提供密文完整性，我们就称
$cal(E)$ 能够提供#strong[认证加密]，或者简单地称它是 #strong[AE
安全]的。

]
为什么定义 9.2
是正确的？特别地，为什么我们要求#emph[密文]完整性，而不是其他的什么#emph[明文]完整性的概念（这可能看起来更自然）？在
9.2
节中，我们会描述一类非常阴险的攻击，称为#emph[选择密文攻击]，我们将看到，我们对
AE 安全性的定义足以（事实上是必要的）防止这种攻击。在 9.3
节中，我们将对该定义给出一个更高层次的理由。

=== 一次性认证加密

在实践中，我们经常使用对称密钥对单一消息进行加密。该密钥不会被再次使用。例如，在发送加密电子邮件时，我们经常选择一个临时密钥，并用这个临时密钥来加密电子邮件的正文。随后，这个临时密钥也会被加密，然后附在电子邮件的首部中被一起发送出去。每发送一封电子邮件，都会生成一个新的临时密钥。

在这种设置下，我们可以使用一次性的加密方案，比如流密码。所选择的密码必须是语义安全的，但不一定需要是
CPA
安全的。同样地，该密码提供一次性的密文完整性就足够了，这是一个比密文完整性更弱的概念。特别是，我们可以修改攻击游戏
9.1，使得对手只能获得单独的某条消息 $m$ 的加密。

#defn("9.3")[
如果对于每个有效的单次查询对手
$cal(A)$，$upright(C I) sans(a d v) [ cal(A) \, cal(E) ]$
的值都可忽略不计，我们就称密码 $cal(E) = ( E \, D )$
提供#strong[一次性密文完整性 (one-time ciphertext integrity)]。

]
#defn("9.4")[
对于一个密码 $cal(E) = ( E \, D )$，如果 $cal(E)$
是语义安全的，并且能够提供一次性密文完整性，我们就称 $cal(E)$
能够提供#strong[一次性认证加密(one-time authenticated
encryption)]，或者称它是 #strong[1AE 安全]的。

]
在那些对称密钥只会被使用一次的应用中，1AE
安全性就足够了。我们将会表明，对于图 9.1 中的先加密后 MAC
构造，如果所使用的是语义安全的密码和一次性
MAC，它就能够提供一次性认证加密。用一次性 MAC 替代 MAC
能够显著提高效率。

== 认证加密的引申义

在构建 AE 安全的系统之前，让我们先再讨论一下定义
9.1，看看它到底意味着什么。考虑一个发送者 Alice 和一个接收者
Bob，他们共享一个密钥 $k$。Alice 通过公网向 Bob
发送了一连串的消息。每条消息都用一个 AE 安全的密码
$cal(E) = ( E \, D )$ 加密，使用的密钥就是 $k$。

首先，考虑一个窃听对手 $cal(A)$。由于 $cal(E)$ 是 CPA
安全的，这并不能使得 $cal(A)$ 获取任何新的关于 Alice 发送给 Bob
的消息的信息。

现在，考虑一个更具侵略性的对手 $cal(A)$，它试图让 Bob 收到一条并不由
Alice
发出的消息。我们声称这不可能发生。为了了解原因，不妨考虑下面这个只有一条消息的例子：Alice
向 Bob 发送一条 $m$ 的加密消息，但密文 $c$ 在中途被 $cal(A)$
截获。对手的目标是创造某个 $hat(c)$，使得
$hat(m) := D ( k \, hat(c) ) eq.not sans(r e j e c t)$，同时
$hat(m) eq.not m$。这样的 $hat(c)$ 就能够欺骗 Bob，使他认为 Alice
发送的是 $hat(m)$，而不是 $m$。但这样一来，$cal(A)$ 也能够就 $cal(E)$
赢得攻击游戏 9.1，而这与 $cal(E)$ 的密文完整性相矛盾。因此，$cal(A)$
不可能修改 $c$
而不被发现。更一般地说，将该论证应用于多条消息的场合，我们就能表明，$cal(A)$
不能使 Bob 接受任何不由 Alice
发出的消息。这里，更一般的结论是，#emph[密文完整性]就能够导出#emph[消息完整性]。

=== 选择密文攻击：一个例子

我们现在考虑一种更具侵略性的攻击类型，称为#strong[选择密文攻击(chosen
ciphertext attack)]。正如我们将要看到的，即使面对如此强大的攻击，AE
安全的密码也能为消息提供机密性和完整性。

为了说明选择密文攻击，假设 Alice 向 Bob
发送了一封电子邮件。简单起见，我们假设每封电子邮件都以字符 `To:`
为开头，后面紧跟着收件人的邮箱地址。因此，发送给 Bob 的邮件会以
`To:bob@mail.com` 作为开头，而发送给 Mel 的邮件则会从 `To:mel@mail.com`
开始。邮件服务器会解密收到的每一封邮件，并将其发送到收件人的收件箱：以
`To:bob@mail.com` 为开头的邮件会被送入 Bob 的收件箱，而以
`To:mel@mail.com` 为开头的邮件会被送入 Mel 的收件箱。

这个故事中的攻击者 Mel 想要阅读 Alice 发给 Bob 的邮件。对 Mel
来说不幸的是，Alice 很小心，她用一个只有 Alice
和邮件服务器知道的密钥加密了邮件。当邮件服务器收到密文 $c$
时，它会解密密文，并将得到的明文发送到 Bob 的收件箱。因此，Mel
是无法阅读这封邮件的。

然而，我们表明，如果 Alice 用 CPA
安全的密码，比如随机化计数器模式或随机化 CBC
模式来加密邮件，Mel就能很容易地获得邮件内容。方法如下：Mel 在密文 $c$
到达邮件服务器之前截获它，并对其进行修改，以获取一个新的密文
$hat(c)$，并使 $hat(c)$ 的密文以 `To:mel@mail.com`
为开头，但其余部分与原始消息相同。此后，Mel 再将 $hat(c)$
转发给邮件服务器。当邮件服务器收到 $hat(c)$
时，它会解密这条密文，并（错误地）将明文发送给 Mel 的收件箱，使得 Mel
可以轻松读取它。

为了成功发起这种攻击，Mel 必须首先解决以下问题：给定某条消息
$( u thin bar.v.double thin m )$ 的加密 $c$，其中 $u$
是一个固定的已知前缀（在我们的例子中，$u := mono("To:bob@mail.com")$），生成一条密文
$hat(c)$，它的解密是 $( v thin bar.v.double thin m )$，其中，$v$
是另一个前缀（在我们的例子中，$v := mono("To:mel@mail.com")$）。

我们表明，如果加密方案是随机化计数器模式或随机化 CBC 模式，Mel
就可以轻松地解决这个问题。简单起见，我们假设 $u$ 和 $v$
都是二进制序列，其长度与底层分组密码的分组大小相同。与之前一样，我们记
$c [ 0 ]$ 和 $c [ 1 ]$ 分别是 $c$ 的第一个和第二个分组，其中
$c [ 0 ]$ 就是随机 IV。Mel 构建 $hat(c)$ 的方法如下：

- 随机化计数器模式：$hat(c)$ 与 $c$ 基本相同，只是
  $hat(c) [ 1 ] := c [ 1 ] xor u xor v$。

- 随机化 CBC 模式：$hat(c)$ 与 $c$ 基本相同，只是
  $hat(c) [ 0 ] := c [ 0 ] xor u xor v$。

不难看出，在这两种情况下，对 $hat(c)$ 的解密都是从前缀 $v$ 开始的（见
3.3.2 小节）。现在，Mel 就能够获得 $hat(c)$ 的解密，并且明文读取秘密消息
$m$。

刚才发生了什么？我们已经证明了，这两种加密模式都是 CPA
安全的，但是上面的介绍展示了破解它们的方法。这就是一个选择密文攻击的例子------通过查询对
$hat(c)$ 的解密，Mel 就能够推断出对 $c$
的解密。这种攻击再次展示了攻击者如何利用一个密码的#emph[易被控制性(malleability)]------我们曾经在
3.3.2 小节中展示过一个基于易被控制性的攻击方式。

正如我们刚刚看到的，当攻击者可以解密某些密文时，即便他不能直接解密他感兴趣的密文，一个
CPA
安全的系统也会变得完全不安全。换句话说，密文完整性的缺失就会完全损害机密性------就算明文完整性不是明确的安全要求，情况也是如此。

我们非正式地论证，如果 Alice 使用的是一个 AE 安全的密码
$cal(E) = ( E \, D )$，上述攻击就无法成功。假设 Mel 截获了一条密文
$c := E ( k \, m )$。他试图创建另一条密文 $hat(c)$，它满足 (1)
$hat(m) := D ( k \, hat(c) )$ 从前缀 $v$ 开始，以及 (2) 对手可以从
$hat(m)$ 恢复
$m$，特别地，$hat(m) eq.not sans(r e j e c t)$。密文完整性------以及随之而来的
AE 安全性------意味着，攻击者无法创建这样的
$hat(c)$。事实上，攻击者无法创建任何新的有效密文，因此，一个 AE
安全的密码就可以挫败这种攻击。

在下一小节中，我们将正式定义选择密文攻击。我们还将表明，如果一个密码是
AE 安全的，那么即使面对这种类型的攻击，它也是安全的。

=== 选择密文攻击：定义

在这一小节中，我们将正式定义选择密文攻击。在这样的攻击中，对手拥有选择明文攻击中攻击者所拥有的所有权力，除此之外，它还可以获取由它选取的密文的解密------但受到一个限制。回顾一下，在选择明文攻击中，对手向挑战者发起了一连串的加密查询，并获取了一些密文作为应答。我们施加的限制是，对手不得要求解密这些密文中的任意一条。虽然这样的限制对于使攻击游戏有意义来说是有必要的，但它看起来可能有点不直观：如果对手可以解密由它选择的密文，为什么它不能解密最重要的密文？我们将在后面（9.3
节）更深层次地解释这个定义背后的直觉。我们将在下面（9.2.3
小节）表明，如果一个密码是 AE 安全的，它对选择密文攻击也是安全的。

下面是正式的攻击游戏：

#game("9.2", title: "CCA 安全性")[
对于一个定义在 $( cal(K) \, cal(M) \, cal(C) )$ 上的给定密码
$cal(E) = ( E \, D )$ 和一个给定对手 $cal(A)$，我们定义两个实验。对于
$b = 0 \, 1$，我们定义：

#strong[实验 $b$：]

- 挑战者随机选取 $k arrow.l^(upright(R)) cal(K)$。

- $cal(A)$ 向挑战者发起一连串查询。每个查询都属于下面两种类型中的一个：

  - #emph[加密查询]：对于 $i = 1 \, 2 \, dots.h$，第 $i$
    个加密查询由一对消息 $( m_(i 0) \, m_(i 1) ) in cal(M)^2$
    组成。挑战者计算
    $c_i arrow.l^(upright(R)) E ( k \, m_(i b) )$，并将 $c_i$ 发送给
    $cal(A)$。

  - #emph[解密查询]：对于 $j = 1 \, 2 \, dots.h$，第 $j$
    个解密查询由一条密文 $hat(c)_j in cal(C)$
    组成，该密文不是对之前任意一次加密查询的应答，即：
    $ hat(c)_j in.not { c_1 \, c_2 \, dots.h } $ 挑战者计算
    $hat(m)_j arrow.l D ( k \, hat(c)_j )$，并将 $hat(m)_j$ 发送给
    $cal(A)$。

- 在游戏结束时，对手输出一个比特 $hat(b) in { 0 \, 1 }$。

令 $W_b$ 是 $cal(A)$ 在实验 $b$ 中输出 $1$ 的事件。我们将 $cal(A)$
相对于 $cal(E)$ 的#strong[优势]定义为：
$ upright(C C A) sans(a d v) [ cal(A) \, cal(E) ] := #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] $

]
我们强调，在上述攻击游戏中，加密查询和解密查询可以以任意次序交错进行。

#defn("9.5", title: "CCA 安全性")[
如果对于所有的有效对手
$cal(A)$，$upright(C C A) sans(a d v) [ cal(A) \, cal(E) ]$
的值都可忽略不计，我们就称密码 $cal(E)$
#strong[对选择密文攻击是语义安全的(semantically secure against chosen
ciphertext attack)]，简称为 #strong[CCA 安全的 (CCA-secure)]。

]
在某些情况下，每条消息都需要生成一个新的密钥，因此，一个特定的密钥 $k$
只会被用于加密一条消息。当攻击者试图愚弄用户用一个 $k$
来解密多条密文时，系统也想要对选择密文攻击保持安全性。对于这些情况，我们定义针对下述对手的安全性，它只能发起#emph[一次]加密查询，但是可以发起多次解密查询。

#defn("9.6", title: "1CCA 安全性")[
在攻击游戏 9.2 中，如果对手 $cal(A)$
被限制只能发起一次加密查询，我们就将其优势表示为
$upright(1 C C A) sans(a d v) [ cal(A) \, cal(E) ]$。如果对于所有的有效对手
$cal(A)$，$upright(1 C C A) sans(a d v) [ cal(A) \, cal(E) ]$
的值都可忽略不计，我们就称密码 $cal(E)$
#strong[对选择密文攻击是一次性语义安全的(one-time semantically secure
against chosen ciphertext attack)]，简称为 #strong[1CCA 安全的
(CCA-secure)]。

]
正如 2.2.5 小节所讨论的，攻击游戏 9.2
也可以被重构为一个“比特猜测”游戏，此时，挑战者不再拥有两个独立的实验，而是会随机选择一个
$b in { 0 \, 1 }$，然后针对对手 $cal(A)$ 运行实验
$b$。在这个游戏中，我们定义 $cal(A)$ 的#emph[比特猜测优势]
$upright(C C A) sans(a d v)^(*) [ cal(A) \, cal(E) ]$（以及
$upright(1 C C A) sans(a d v)^(*) [ cal(A) \, cal(E) ]$）为
$| Pr [ hat(b) = b ] - 1 \/ 2 |$。2.2.5 小节中的一般结论（即式
(2.11)）在此也同样适用：
#eqn("9.1")[$ upright(C C A) sans(a d v) [ cal(A) \, cal(E) ] = 2 dot.op upright(C C A) sans(a d v)^(*) [ cal(A) \, cal(E) ] $]
同样地，对于被限制只能进行单次加密查询的对手，我们有：
#eqn("9.2")[$ upright(1 C C A) sans(a d v) [ cal(A) \, cal(E) ] = 2 dot.op upright(1 C C A) sans(a d v)^(*) [ cal(A) \, cal(E) ] $]
=== 认证加密意味着选择密文安全性

下面我们表明，每个 AE 安全的系统都是 CCA 安全的。同样地，每个 1AE
安全的系统都是 1CCA 安全的。

#thm("9.1")[
令 $cal(E) = ( E \, D )$ 是一个密码。如果 $cal(E)$ 是 AE
安全的，那么它也是 CCA 安全的。如果 $cal(E)$ 是 1AE 安全的，那么它也是
1CCA 安全的。

特别地，假设 $cal(A)$ 是一个针对 $cal(E)$ 的 CCA 对手，它最多发起
$Q_(upright(e))$ 次加密查询和 $Q_(upright(d))$ 次解密查询。则存在一个
CPA 对手 $cal(B)_(upright(c p a))$ 和一个 CI 对手
$cal(B)_(upright(c i))$，其中，$cal(B)_(upright(c p a))$ 和
$cal(B)_(upright(c i))$ 都是围绕 $cal(A)$ 的基本包装器，满足：
#eqn("9.3")[$ upright(C C A) sans(a d v) [ cal(A) \, cal(E) ] lt.eq upright(C P A) sans(a d v) [ cal(B)_(upright(c p a)) \, cal(E) ] + 2 Q_(upright(d)) dot.op upright(C I) sans(a d v) [ cal(B)_(upright(c i)) \, cal(E) ] $]
此外，$cal(B)_(upright(c p a))$ 和 $cal(B)_(upright(c i))$
最多都只能发起 $Q_(upright(e))$ 次加密查询。

]
在证明该定理之前，我们先指出它的一个逆命题：如果一个密码是 CCA
安全的，并且能够提供#emph[明文]完整性，它就一定是 AE 安全的。在练习 9.15
中，我们要求你证明这一命题。这两个结论共同为下面这一论断提供了一个非常强的支撑，即
AE
安全性对于在非安全信道上的通用通信需求来说是#emph[正确的]安全定义。我们还注意到，建立一个不提供密文（或明文）完整性的
CCA 安全密码也是有可能的，我们会在练习 9.12 中提供一个例子。

#proof[
一个 CCA 对手 $cal(A)$
发起加密查询和被允许的解密查询。我们首先论证，所有对于这些解密查询的应答都必然是
$sans(r e j e c t)$。想要知道为什么，不妨观察一下，如果对手曾经发起过一个有效的解密查询
$c_i$，并且对它的解密不是 $sans(r e j e c t)$，那么这个 $c_i$
就可以被用于赢得密文完整性游戏。因此，由于 $cal(A)$
的所有解密查询都会被拒绝，对手无法通过发起解密查询学到任何新的东西，因此还不如直接丢弃掉它们。在移除解密查询后，我们最终得到的就是一个标准的
CPA 游戏。由于 $cal(E)$ 是 CPA
安全的，因此对手无法赢得该游戏。我们的结论就是，$cal(A)$ 在赢得 CCA
游戏中的优势可忽略不计。

]
#proof[
假设 $cal(A)$ 是一个有效 CCA 对手，它像在攻击游戏 9.2 中那样攻击
$cal(E)$，最多发起 $Q_(upright(e))$ 次加密查询和 $Q_(upright(d))$
次解密查询。我们想证明，如果 $cal(E)$ 是 AE
安全的，$upright(C C A) sans(a d v) [ cal(A) \, cal(E) ]$
就是可忽略不计的。下面，我们使用 CCA 和 CPA
攻击游戏的比特猜测版本，并表明：
#eqn("9.4")[$ upright(C C A) sans(a d v)^(*) [ cal(A) \, cal(E) ] lt.eq upright(C P A) sans(a d v)^(*) [ cal(B)_(upright(c p a)) \, cal(E) ] + Q_(upright(d)) dot.op upright(C I) sans(a d v) [ cal(B)_(upright(c i)) \, cal(E) ] $]
其中，$cal(B)_(upright(c p a))$ 和 $cal(B)_(upright(c i))$
是两个有效对手。这样，根据式 (9.4)，(9.1) 和 (5.4)，我们就能得到式
(9.3)。此外，正如我们将要看到的，对手 $cal(B)_(upright(c p a))$ 最多发起
$Q_(upright(e))$ 次加密查询；因此，如果 $cal(E)$ 是 1AE
安全的，它也一定是 1CCA 安全的。

#strong[游戏 $upright(bold(0))$。] 我们将游戏 $0$ 定义为攻击游戏 9.2
的比特猜测版本。在该游戏中，挑战者工作如下：

随机选取 $b arrow.l^(upright(R)) { 0 \, 1 }$ \/\/ $cal(A)$
#emph[会试着猜测] $b$ \
随机选取 $k arrow.l^(upright(R)) cal(K)$

当从 $cal(A)$ 处收到第 $i$ 个加密查询 $( m_(i 0) \, m_(i 1) )$ 时： \
将 $c_i arrow.l^(upright(R)) E ( k \, m_b )$ 发送给 $cal(A)$

当从 $cal(A)$ 处收到第 $j$ 个解密查询 $hat(c)_j$ 时： \
($1$) 将 $D ( k \, hat(c)_j )$ 发送给 $cal(A)$

最终，对手输出一个猜测比特 $hat(b) in { 0 \, 1 }$。如果
$b = hat(b)$，我们就称 $cal(A)$ 赢得了该游戏，我们用 $W_0$
表示这一事件。根据定义，比特猜测优势就是：
#eqn("9.5")[$ upright(C C A) sans(a d v)^(*) [ cal(A) \, cal(E) ] = #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - 1 \/ 2 #scale(x: 120%, y: 120%)[|] $]
#strong[游戏 $upright(bold(1))$。] 现在，我们将挑战者逻辑的第 ($1$)
行修改如下：

($1$) 将 $sans(r e j e c t)$ 发送给 $cal(A)$

我们声称，$cal(A)$ 无法将这个挑战者与原来的挑战者区分开来。令 $Z$ 为
$cal(A)$ 在游戏 $1$ 中发出一个解密查询 $hat(c)_j$，满足
$D ( k \, hat(c)_j ) eq.not sans(r e j e c t)$ 的事件。显然，只要 $Z$
不发生，游戏 $0$ 和游戏 $1$ 的进程就是相同的。因此，根据差分引理（即定理
4.7），我们可以得到
$| Pr [ W_0 ] - Pr [ W_1 ] | lt.eq Pr [ Z ]$。

使用与定理 6.1 的证明中类似的“猜测策略”，我们可以利用 $cal(A)$
来建立一个 CI 对手 $cal(B)_(upright(c i))$，它能以至少
$Pr [ Z ] \/ Q_(upright(d))$ 的概率赢得 CI 攻击游戏。请注意，在游戏
$1$ 中，解密算法根本就没有被使用过。对手 $cal(B)_(upright(c i))$
的策略就是简单地猜测一个随机数
$omega in { 1 \, dots.h \, Q_(upright(d)) }$，然后扮演 $cal(A)$
的挑战者：

- 当 $cal(A)$ 发起加密查询时，$cal(B)_(upright(c i))$
  将其转发给自己的挑战者，并将挑战者的应答返回给 $cal(A)$。

- 当 $cal(A)$ 发起解密查询 $hat(c)_j$ 时，$cal(B)_(upright(c i))$
  只是简单地将 $sans(r e j e c t)$ 发送给 $cal(A)$，除非
  $j = omega$，此时 $cal(B)_(upright(c i))$ 会输出 $hat(c)_j$ 并停机。

不难看出
$upright(C I) sans(a d v) [ cal(B)_(upright(c i)) \, cal(E) ] gt.eq Pr [ Z ] \/ Q_(upright(d))$，因此：
#eqn("9.6")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] lt.eq Pr [ Z ] lt.eq Q_(upright(d)) dot.op upright(C I) sans(a d v) [ cal(B)_(upright(c i)) \, cal(E) ] $]
#strong[最后的归约。] 由于在游戏 $1$
中，所有的解密查询都被拒绝，所以它本质上就是一个 CPA
攻击游戏。更确切地说，我们可以构建一个 CPA 对手
$cal(B)_(upright(c p a))$，它扮演 $cal(A)$ 的挑战者：

- 当 $cal(A)$ 发起加密查询时，$cal(B)_(upright(c p a))$
  将其转发给自己的挑战者，并将挑战者的应答返回给 $cal(A)$。

- 当 $cal(A)$ 发起解密查询时，$cal(B)_(upright(c p a))$ 只是简单地将
  $sans(r e j e c t)$ 发送给 $cal(A)$。

在游戏结束时，$cal(B)_(upright(c p a))$ 只需输出 $cal(A)$
所输出的那个比特 $hat(b)$。显然：
#eqn("9.7")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_1 ] - 1 \/ 2 #scale(x: 120%, y: 120%)[|] = upright(C P A) sans(a d v)^(*) [ cal(B)_(upright(c p a)) \, cal(E) ] $]
综合式 (9.5)，(9.6) 和 (9.7)，我们就可以得到式 (9.4)，故而定理得证。

]
== 作为抽象接口的加密

为了深入理解认证加密的定义，我们表明，它准确地捕捉了一个直观的概念，即作为一个#emph[抽象接口(abstract
interface)]的安全加密。AE
安全性意味着，对这种接口的实际实现可以被一个理想化实现取代。而在这个理想化实现中，消息实际上是从发送方直接跳变到接收方的，根本不需要经过任何网络通信（甚至是任何加密方式的通信）。下面，我们更系统地阐述这一想法。

假设发送方 $S$ 和接收方 $R$
正在使用某个任意的、基于互联网的系统（比如游戏、拍卖、银行等等）。另外，我们假设
$S$ 和 $R$ 已经共享了一个随机的加密密钥 $k$。在协议过程中，$S$ 会向 $R$
发送消息 $m_1 \, m_2 \, dots.h$ 的加密。消息 $m_i$ 由 $S$
所使用协议的逻辑决定，我们不管它到底是什么。我们可以想象，$S$ 将消息
$m_i$ 放在它的“发件箱”中，而发件箱的具体工作细节与 $S$
无关。当然，我们还是能知道 $S$ 的发件箱中会发生什么：$m_i$ 会被 $k$
加密成 $c_i$，而后者会通过一条电线被发送至 $R$。

在接收侧，当一条密文 $hat(c)$ 抵达电线位于 $R$ 的那一端时，它就会被 $k$
解密。如果解密的结果是一条消息
$hat(m) eq.not sans(r e j e c t)$，这条消息就会被放到 $R$
的“收件箱”中。每当有消息出现在 $R$ 的收件箱中，$R$
都可以读取这条消息，并根据它的协议逻辑对消息进行处理，而不必担心消息是如何到达的。

攻击者可能试图以多种方式破坏 $S$ 和 $R$ 之间的通信：

- 第一，攻击者可能会丢弃、重排或重放 $S$ 所发送的密文。

- 第二，攻击者可能会篡改由 $S$ 发送的密文，或注入一些凭空创建的新密文。

- 第三，攻击者可能掌握了由 $S$
  发送的某些消息的部分知识，或者甚至能够影响其中一些消息的选择。

- 第四，通过观察 $R$ 的行为，攻击者可能会收集到经过 $R$
  处理的某些消息的部分知识。即使是关于交付给 $R$
  的密文是否被拒绝的知识也可能是有用的。

在描述了一个抽象的加密接口及其实现之后，我们下面描述这个接口的一种#emph[理想实现(ideal
implementation)]，它以一种直观的方式捕捉到了认证加密所提供的安全性保证。当
$S$ 将 $m_i$ 放到它的“发件箱”中时，理想实现现在不再对 $m_i$
进行加密，而是加密一条与 $m_i$ 无关的假消息
$italic(d u m m y)_i$（它们的长度应当相同），以此来创建一条密文
$c_i$。因此，$c_i$ 可以被视作是 $m_i$
的一个“把手”，但不包含任何（除了长度之外）的关于 $m_i$ 的信息。当 $c_i$
到达 $R$ 时，对应的消息 $m_i$ 被神奇地从 $S$ 的发件箱复制到 $R$
的收件箱中。如果一条密文到达 $R$，但不在先前生成的 $c_i$
中，理想实现就会丢弃它。

这个理想实现其实只是一种思想实验。它显然不能以任何有效的方式在物理上实现（如果不先发明远程传输的话）。然而，正如我们将要论证的那样，如果底层密码
$cal(E)$
提供认证加密，理想实现------就所有实际目的而言------都等同于真正的实现。因此，协议设计者不需要担心真实实现的任何细节，或者加密定义的细微差别：他可以假装他正在使用抽象的加密接口及其理想实现，其中的密文都只是把手，而消息都会神奇地从
$S$ 跳变到 $R$。

请注意，就算是在理想实现中，攻击者仍然可能丢弃、重排或重放密文，而这些行为将导致对应的消息被丢弃、重排或重放。使用序列号和缓冲区处理这些问题并不困难，但这些工作要留给更高层的协议。

下面，我们非正式地论证，当 $cal(E)$
能够提供认证加密时，现实世界中的实现与理想实现是没有任何区别的。该论证分三步进行。我们先从真实的实现开始，在每一步中，我们都会做一些轻微的修改。

- 首先，我们对 $R$ 的收件箱的真实实现进行修改，如下所示。当一条密文
  $hat(c)$ 到达 $R$ 那一端时，由 $S$ 先前生成的密文列表
  $c_1 \, c_2 \, dots.h$ 会被扫描，如果 $hat(c) = c_i$，相应的消息 $m_i$
  就会被神奇地从 $S$ 的发件箱复制到 $R$
  的收件箱中，而不需要实际运行解密算法。

  $cal(E)$ 的正确性属性保证，修改后的行为与真正实现完全相同。

- 其次，我们再次修改 $R$ 的收件箱上的实现，此时，如果一条密文 $hat(c)$
  到达 $R$ 那一端，但不在 $S$ 所生成的密文列表中，该实现就会丢弃
  $hat(c)$。

  对手能够区分这种修改和第一种修改的唯一方法是，它创造一条不会被拒绝，但不是由
  $S$ 产生的密文。但这是不可能的，因为 $cal(E)$ 有密文完整性。

- 第三，我们修改 $S$ 的发件箱的实现，用对 $italic(d u m m y)_i$
  的加密取代对 $m_i$ 的加密。$R$
  的收件箱的实现仍与第二次修改相同。请注意，解密算法在第二和第三种修改中都没有被使用。因此，一个能够区分这个修改和第二个修改的对手就可以被用来直接破解
  $cal(E)$ 的 CPA 安全性。因此，由于 $cal(E)$ 是 CPA
  安全的，这两种修改就是不可区分的。

由于第三个修改与理想实现相同，我们可以看到，从对手的角度来看，真实实现和理想实现是无法区分的。

我们没有考虑到的一个技术问题是，存在这样一种可能性，即由 $S$ 产生的
$c_i$ 不是唯一的。当然，如果我们要把 $c_i$
看作是理想实现中的把手，唯一性似乎是一个基本属性。事实上，CPA
安全意味着，在理想实现中，生成的 $c_i$ 是唯一的概率是压倒性的，参见练习
5.12。

== 基于通用组合的认证加密密码

在本节，我们试图通过组合一个 CPA 安全的密码和一个安全的 MAC
组合来构建认证加密。我们将会表明，先加密后 MAC 范式总是 AE
安全的，但是先 MAC 后加密范式却不是这样。

=== 先加密后MAC

令 $cal(E) = ( E \, D )$ 是一个定义在
$( cal(K)_(upright(e)) \, cal(M) \, cal(C) )$
上的密码，$cal(I) = ( S \, V )$ 是一个定义在
$( cal(K)_(upright(m)) \, cal(C) \, cal(T) )$ 上的 MAC。先加密后 MAC
系统
$cal(E)_(upright(E t M)) = ( E_(upright(E t M)) \, D_(upright(E t M)) )$，简称为
$upright(E t M)$，定义如下：

$E_(upright(E t M)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) m )$
$:=$ $c arrow.l^(upright(R)) E ( k_(upright(e)) \, m )$,
$t arrow.l^(upright(R)) S ( k_(upright(m)) \, c )$ \
输出 $( c \, t )$

$D_(upright(E t M)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) ( c \, t ) )$
$:=$ 如果 $V ( k_(upright(m)) \, c \, t ) = sans(r e j e c t)$，则输出
$sans(r e j e c t)$ \
否则输出 $D ( k_(upright(e)) \, c )$

我们称 $upright(E t M)$ 系统定义在
$( cal(K)_(upright(e)) times cal(K)_(upright(m)) \, #h(0em) cal(M) \, #h(0em) cal(C) times cal(T) )$
上。下面的定理将表明，$cal(E)_(upright(E t M))$ 能够提供认证加密。

#thm("9.2")[
令 $cal(E) = ( E \, D )$ 是一个密码，$cal(I) = ( S \, V )$ 是一个
MAC 系统。如果 $cal(E)$ 是 CPA 安全的，且 $cal(I)$ 是一个安全的 MAC
系统，则 $cal(E)_(upright(E t M))$ 就是 AE 安全的。此外，如果 $cal(E)$
是语义安全的，且 $cal(I)$ 是一个一次性安全的 MAC 系统，则
$cal(E)_(upright(E t M))$ 就是 1AE 安全的。

特别地，对于每个像攻击游戏 9.1 中那样攻击 $cal(E)_(upright(E t M))$
的密文完整性对手 $cal(A)_(upright(c i))$，都存在一个像攻击游戏 6.1
中那样攻击 $cal(I)$ 的 MAC 对手 $cal(B)_(upright(m a c))$，其中
$cal(B)_(upright(m a c))$ 是一个围绕 $cal(A)_(upright(c i))$
的基本包装器，由其发起的签名查询不多于由 $cal(A)_(upright(c i))$
发起的加密查询，满足：

$ upright(C I) sans(a d v) [ cal(A)_(upright(c i)) \, cal(E)_(upright(E t M)) ] = upright(M A C) sans(a d v) [ cal(B)_(upright(m a c)) \, cal(I) ] $

对于每个像攻击游戏 5.2 中那样攻击 $cal(E)_(upright(E t M))$ 的 CPA 对手
$cal(A)_(upright(c p a))$，都存在一个像攻击游戏 5.2 中那样攻击 $cal(E)$
的 CPA 对手 $cal(B)_(upright(c p a))$，其中 $cal(B)_(upright(c p a))$
是一个围绕 $cal(A)_(upright(c p a))$
的基本包装器，由其发起的加密查询不多于由 $cal(A)_(upright(c p a))$
发起的加密查询，满足：

$ upright(C P A) sans(a d v) [ cal(A)_(upright(c p a)) \, cal(E)_(upright(E t M)) ] = upright(C P A) sans(a d v) [ cal(B)_(upright(c p a)) \, cal(E) ] $

]
#proof[
我们先证明 $cal(E)_(upright(E t M))$
能够提供密文完整性。该证明可以通过一个直接的归约实现。假设
$cal(A)_(upright(c i))$ 是一个攻击 $cal(E)_(upright(E t M))$
的密文完整性对手。我们构建一个攻击 $cal(I)$ 的 MAC 对手
$cal(B)_(upright(m a c))$。

对手 $cal(B)_(upright(m a c))$ 在 $cal(I)$ 的 MAC
攻击游戏中扮演对手的角色，它与一个 MAC 挑战者
$upright(bold(C))_(upright(m a c))$ 交互，后者在交互开始时随机选取一个
$k_(upright(m)) arrow.l^(upright(R)) cal(K)_(upright(m))$。然后，对手
$cal(B)_(upright(m a c))$ 模拟 $cal(A)_(upright(c i))$ 的
$cal(E)_(upright(E t M))$ 密文完整性挑战者，运行如下：

随机选取 $k_(upright(e)) arrow.l^(upright(R)) cal(K)_(upright(e))$ \
当从 $cal(A)_(upright(c i))$ 处收到一个查询 $m_i in cal(M)$ 时： \
令 $c_i arrow.l^(upright(R)) E ( k_(upright(e)) \, m_i )$ \
在 $c_i$ 处查询 $upright(bold(C))_(upright(m a c))$，并获得一个应答
$t_i arrow.l^(upright(R)) S ( k_(upright(m)) \, c_i )$ \
将 $( c_i \, t_i )$ 发送给 $cal(A)_(upright(c i))$ \/\/ #emph[于是有]
$( c_i \, t_i ) = E_(upright(E t M)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, m_i )$
\
最后，$cal(A)_(upright(c i))$ 输出一条密文
$( c \, t ) in cal(C) times cal(T)$ \
输出该消息-标签对 $( c \, t )$

应该明确的是，$cal(B)_(upright(m a c))$
就像在一个真正的密文完整性攻击游戏中一样对 $cal(A)_(upright(c i))$
的查询给出了应答。因此，对手 $cal(A)_(upright(c i))$ 能以
$upright(C I) sans(a d v) [ cal(A)_(upright(c i)) \, cal(E)_(upright(E t M)) ]$
的概率输出一条能让它赢得攻击游戏 9.1 的密文 $( c \, t )$，满足
$( c \, t ) in.not { ( c_1 \, t_1 ) \, dots.h }$ 且
$V ( k_(upright(m)) \, c \, t ) = sans(a c c e p t)$。由此可知，$( c \, t )$
是一个能让 $cal(B)_(upright(m a c))$ 赢得 MAC
攻击游戏的消息-标签对。因此，我们可得
$upright(C I) sans(a d v) [ cal(A)_(upright(c i)) \, cal(E)_(upright(E t M)) ] = upright(M A C) sans(a d v) [ cal(B)_(upright(m a c)) \, cal(I) ]$，正如定理所要求的。

剩下的工作就是证明，如果 $cal(E)$ 是 CPA 安全的，则
$cal(E)_(upright(E t M))$
也是安全的。这就等于是说，密文中包含的那个使用密钥 $k_(upright(m))$
计算出来的（因而根本不涉及加密密钥
$k_(upright(e))$）标签不会在攻击者破坏 $cal(E)_(upright(E t M))$ 的 CPA
安全性时提供帮助。这部分的证明非常简单，我们将其留作练习（可参见练习
5.20）。

]
回顾一下我们在第6章中给出的安全的 MAC
的定义，我们要求，给定一个消息-标签对
$( c \, t )$，攻击者无法制造一个新的标签 $t eq.not t'$，同时使得
$( c \, t' )$
也是一个合法的消息-标签对。在当时，这样的要求似乎有些奇怪：如果攻击者已经有了一个
$c$ 的有效标签，我们为什么还要关心它能否为 $c$
找到另一个标签？现在，我们看到，如果攻击者能为 $c$ 找到另一个有效标签
$t'$，他就可以破坏 $upright(E t M)$ 的密文完整性。攻击者可以使用
$upright(E t M)$ 的密文 $( c \, t )$ 来构建另一条有效密文
$( c \, t' )$，并赢得密文完整性游戏。我们对安全的 MAC
的定义能够确保，攻击者无法修改 $upright(E t M)$ 的密文而不被发现。

==== 实现先加密后 MAC 时的常见错误

在实现先加密后 MAC 时，一个常见的错误是为密码和 MAC
选用相同的密钥，即设置
$k_(upright(e)) = k_(upright(m))$。由此产生的系统无法提供认证加密，而且可能是不安全的，如练习
9.8 中所展示的那样。在定理 9.2
的证明中，我们利用了这样一个事实，即两个密钥 $k_(upright(e))$ 和
$k_(upright(m))$ 的选择是相互独立的。

另一种常见的错误是只对密文的一部分应用 MAC
签名算法。我们看一个例子。假设底层的 CPA 安全密码
$cal(E) = ( E \, D )$ 是由随机化 CBC 模式（见 5.4.3
小节）构建的，那么消息 $m$ 的加密就是
$( r \, c ) arrow.l^(upright(R)) E ( k \, m )$，这里的 $r$
是一个随机 IV。当实现先加密后 MAC
$cal(E)_(upright(E t M)) = ( E_(upright(E t M)) \, D_(upright(E t M)) )$
时，加密算法被错误地定义为：
$ E_(upright(E t M)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) m ) := #scale(x: 120%, y: 120%)[{] ( r \, c ) arrow.l^(upright(R)) E ( k_(upright(e)) \, m ) \, #h(0em) t arrow.l^(upright(R)) S ( k_(upright(m)) \, c ) \, #h(0em) upright("输出") thin ( r \, c \, t ) #scale(x: 120%, y: 120%)[}] $
这里，$E ( k_(upright(e)) \, m )$ 输出了密文 $( r \, c )$，但 MAC
签名算法只被应用到了 $c$ 上，而 IV 没有受到 MAC
的保护。这个错误会完全破坏密文完整性：给定一条密文
$( r \, c \, t )$，攻击者可以创建另一条有效密文
$( r' \, c \, t )$，而 $r' eq.not r$。解密算法无法检测到这种对 IV
的修改，更不会输出 $sans(r e j e c t)$。相反，解密算法会输出
$D ( k_(upright(e)) \, ( r' \, c ) )$。由于
$( r' \, c \, t )$
是一条有效密文，对手就赢得了密文完整性游戏。更糟糕的是，假如
$( r \, c \, t )$ 是对一条消息 $m$ 的加密，那么对于任意的 $Delta$，将
$( r \, c \, t )$ 改为 $( r xor Delta \, c \, t )$ 都会使得 CBC
解密算法输出一条消息 $m'$，而
$m' [ 0 ] = m [ 0 ] xor Delta$。这意味着，攻击者可以将 $m$
的第一个分组中的头部信息改为它自己所选择的任何值。ISO 19772
认证加密标准的一个早期版本正是犯了这个错误
[namprempre2014reconsidering]。类似地，在 2013 年，有人发现苹果公司的
iOS 系统中为数据加密而建立的 `RNCryptor` 设施使用了一个错误的先加密后
MAC，其中的 HMAC 没有被应用到加密 IV 上 [napier2013rncryptor]。

在实现中，另一个需要注意的隐患是，在整条消息的完整性标签都被验证完成之前，系统不应当输出任何明文数据。9.9
节会介绍这方面的一个例子。

=== 先 MAC 后加密一般是不安全的：SSL 上的填充预言机攻击

接下来，我们考虑由一个 CPA 安全密码和一个安全的 MAC 的构成的先 MAC
后加密通用组合。我们将表明，这种构造不一定是 AE
安全的，而且可能会导致许多现实世界中的问题。

为了准确定义先 MAC 后加密范式，令 $cal(I) = ( S \, V )$ 是一个定义在
$( cal(K)_(upright(m)) \, cal(M) \, cal(T) )$ 上的
MAC，$E = ( E \, D )$ 是一个定义在
$( cal(K)_(upright(e)) \, cal(M) times cal(T) \, cal(C) )$
上的密码。先 MAC 后加密系统
$cal(E)_(upright(M t E)) = ( E_(upright(M t E)) \, D_(upright(M t E)) )$，或简称
$upright(M t E)$，定义如下：

$E_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) m )$
$:=$ $t arrow.l^(upright(R)) E ( k_(upright(m)) \, m )$,
$c arrow.l^(upright(R)) S ( k_(upright(e)) \, thin ( m \, t ) )$
\
输出 $c$

$D_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) c )$
$:=$ $( m \, t ) arrow.l D ( k_(upright(e)) \, c )$ \
如果 $V ( k_(upright(m)) \, m \, t ) = sans(r e j e c t)$，则输出
$sans(r e j e c t)$ \
否则输出 $D ( k_(upright(e)) \, c )$

我们称 $upright(M t E)$ 系统定义在
$( cal(K)_(upright(e)) times cal(K)_(upright(m)) \, #h(0em) cal(M) \, #h(0em) cal(C) )$。

#note[
#strong[一种被彻底破解的 $upright(bold(M t E))$ 密码。]

我们表明，就算 $cal(E)$ 是一个 CPA 安全的密码，$cal(I)$ 是一个安全的
MAC，$upright(M t E)$ 也不一定是 AE 安全的。事实上，对于广泛使用的密码和
MAC 来说，$upright(M t E)$
很可能是不安全的，而这在事实上已经导致了很多针对已部署系统的重大攻击。

考虑一下用于保护 WWW 流量的 SSL 3.0
协议，该协议已经被使用了二十多年（但在现代浏览器中被禁用）。SSL 3.0 使用
$upright(M t E)$ 来组合随机化 CBC 模式加密和安全
MAC。我们曾在第5章中表明，随机化 CBC 模式加密是 CPA
安全的，尽管如此，这种组合仍然被彻底破解了：攻击者可以使用选择密文攻击有效地解密所有流量。这就导致了一种针对
SSL 3.0 的破坏性攻击，称为 #strong[POODLE] [moller2014poodle]。

我们假设 CBC 中所使用的底层分组密码运行在 $16$ 字节分组上，就像 AES
那样。回顾一下，CBC 模式加密将其输入填充到分组长度的整数倍，而在 SSL 3.0
中，具体的做法如下：如果需要一个长度为 $p > 0$
字节的填充序列，该方案就用一个长为 $p - 1$
字节的任意序列来填充消息，并且增加再额外增加一个字节，该字节的值就是
$( p - 1 )$。如果消息长度已经是分组长度（$16$ 字节）的整数倍，SSL 3.0
就会添加一个长为 $16$ 字节的假分组，其最后一个字节被置为 $15$，而其前
$15$
字节是任意内容。在解密过程中，算法会读取最后一个字节，并移除其值相应的那么多字节，以正确地移除填充。

具体来说，将 $upright(M t E)$ 应用于随机化 CBC 模式加密和安全 MAC
得到的密码
$cal(E)_(upright(M t E)) = ( E_(upright(M t E)) \, D_(upright(M t E)) )$
工作如下：

- $E_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, thin m )$：首先，使用
  MAC 签名算法为 $m$ 计算一个定长标签
  $t arrow.l^(upright(R)) E ( k_(upright(m)) \, m )$。然后，用随机化
  CBC 加密对 $m thin bar.v.double thin t$
  进行加密：对信息进行填充，然后使用密钥 $k_(upright(e))$ 和一个随机的
  IV 在 CBC 模式下进行加密。因此，下面的数据会被加密以生成密文 $c$：
#eqn("9.8")[$ #box(stroke: black, inset: 3pt, [$ #h(2em) #h(2em) upright("消息") #h(0em) m #h(2em) #h(2em) $]) #box(stroke: black, inset: 3pt, [$ quad upright("标签") #h(0em) t quad $]) #box(stroke: black, inset: 3pt, [$ quad upright("填充") #h(0em) p quad $]) $]
  请注意，标签 $t$
  并不保护填充的完整性。我们将利用这一点，用选择密文攻击来打破 CPA
  安全性。

- $D_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, thin c )$：运行
  CBC 解密以获得式 (9.8) 中的明文数据。然后，读取式 (9.8)
  中最后一字节，并从数据中移除与其值相等长度的字节（即，如果最后一字节的值是
  $3$，就移除该字节，再额外移除 $3$ 个字节），以完全移除填充
  $p$。最后验证 MAC 标签，如果有效，就返回剩余的字节作为消息，否则就输出
  $sans(r e j e c t)$。

SSL 3.0 和 TLS 1.0 都使用了随机化 CBC
加密的一种有缺陷的变体，我们曾在练习 5.13
中讨论过这个问题，但它与我们这里的讨论无关。在这里，我们假设所使用的随机化
CBC 加密的实现是正确的。

]
#note[
#strong[选择密文攻击。]

我们展示一种针对 $cal(E)_(upright(M t E))$
系统的选择密文攻击，它能让对手解密由其挑选的任何密文。考虑到这种攻击的存在，即使底层密码是
CPA 安全的，$cal(E)_(upright(M t E))$ 也不一定是 AE
安全的。接下来，我们用 $( E \, D )$ 表示用在 CBC
加密中的底层分组密码，它作用于 $16$ 字节的数据分组。

假设对手截获了一条对应于未知消息 $m$ 的有效密文
$c := E_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, thin m )$。$m$
的长度满足如下条件，即当 MAC 标签 $t$ 被添加到 $m$
之后，$( m thin bar.v.double thin t )$ 的长度是 $16$
字节的整数倍。这就意味着，在 CBC 加密的过程中，有一个完整的 $16$
字节填充分组被添加到了消息后，且这个填充分组的最后一个字节的值是
$15$。因此，密文看起来就像下面这样：
$ c quad = quad underbrace(#box(stroke: black, inset: 3pt, [$ quad c [ 0 ] quad $]), upright("IV")) #h(-1em) underbrace(#box(stroke: black, inset: 3pt, [$ quad c [ 1 ] quad $]) #h(0em) #h(0em) #h(0em) dots.h.c quad, m thin upright("的加密")) underbrace(quad #box(stroke: black, inset: 3pt, [$ #h(0em) c [ ell - 1 ] #h(0em) $]), upright("加密标签")) #h(-1em) underbrace(#box(stroke: black, inset: 3pt, [$ quad c [ ell ] quad $]), upright("加密填充")) $

我们首先证明，对手能够学到一些关于 $m [ 0 ]$（$m$ 的第一个 $16$
字节分组）的知识。这将打破 $cal(E)_(upright(M t E))$
的语义安全性。攻击者用 $c [ 1 ]$ 替换 $c$
的最后一个分组，以准备一个选择密文查询 $hat(c)$。也就是说：
#eqn("9.9")[$ hat(c) quad := quad #box(stroke: black, inset: 3pt, [$ quad c [ 0 ] quad $]) #box(stroke: black, inset: 3pt, [$ quad c [ 1 ] quad $]) quad dots.h.c quad #box(stroke: black, inset: 3pt, [$ #h(0em) c [ ell - 1 ] #h(0em) $]) #h(-1em) underbrace(#box(stroke: black, inset: 3pt, [$ quad c [ 1 ] quad $]), upright("加密填充？")) $]
根据 CBC 解密的定义，解密 $hat(c)$ 的最后一个分组可以得到 $16$
字节的明文分组：
$ v := D (k_(upright(e)) \, c [ 1 ]) xor c [ ell - 1 ] = m [ 0 ] xor c [ 0 ] xor c [ ell - 1 ] $
如果 $v$ 最后一字节的值是
$15$，那么在解密过程中，最后一个分组会被视为一个填充分组而被删除。剩下的序列是一个有效的消息-标签对，能够被正确地解密。如果
$v$ 最后一字节的值不是 $15$，那么对解密查询的应答很有可能就是
$sans(r e j e c t)$。

换言之，如果对 $hat(c)$ 的解密查询的应答不是
$sans(r e j e c t)$，攻击者就能知道，$m [ 0 ]$ 的最后一个字节就等于
$u := 15 xor c [ 0 ] xor c [ ell - 1 ]$
的最后一个字节。否则，攻击者也能知道 $m [ 0 ]$ 的最后一个字节不等于
$u$ 的最后一个字节。这就直接打破了 $cal(E)_(upright(M t E))$
的语义安全性：攻击者能够获得一些关于明文 $m$ 的知识。

读者可以用选择密文攻击中的对手（就像在攻击游戏 9.2
中那样）重述上述攻击，我们将它留作一个启发性的练习。只要通过单次明文查询和单次密文查询，对手就能以
$1 \/ 256$ 的优势赢得游戏。这就证明 $cal(E)_(upright(M t E))$
是不安全的。

现在，假设攻击者使用另一个 IV 获得了对 $m$ 的另一个加密
$c'$。攻击者可以用密文 $c$ 和 $c'$
来构造四个有用的选择密文查询：它可以用 $c [ 1 ]$ 或 $c' [ 1 ]$ 替换
$c$ 或 $c'$ 的最后一个分组。攻击者发出这四个密文查询，就可以了解到
$m [ 0 ]$ 的最后一字节是否等于以下四个值：
$ 15 xor c [ 0 ] xor c [ ell - 1 ] \, #h(2em) 15 xor c [ 0 ] xor c' [ ell - 1 ] \, #h(2em) 15 xor c' [ 0 ] xor c [ ell - 1 ] \, #h(2em) 15 xor c' [ 0 ] xor c' [ ell - 1 ] $
中某一个的最后一字节。如果这四个值各不相同，他们就能给攻击者提供四次学习
$m [ 0 ]$ 的最后一字节的机会。使用对消息 $m$
的新加密多次重复这一过程，攻击者很快就能确定 $m [ 0 ]$
的最后一字节。每次选择密文查询都能以 $1 \/ 256$
的概率确定该字节。因此，平均来说，只要进行 $256$
次选择密文查询，攻击者就能知道 $m [ 0 ]$
的最后一字节的确切值。所以，攻击者可以打破语义安全性，更具体地说，它可以恢复明文的一个字节。接下来，假设攻击者能够请求对
$m$ 右移一比特后明文的加密，得到一条密文 $c_1$。将 $c 1 [ 1 ]$
插入上一阶段密文（即对未移位的 $m$
的加密）的最后一个分组，然后发出选择密文查询，攻击者就能揭示 $m [ 0 ]$
的倒数第二个字节。对 $m$ 的每个字节重复该过程，就能够揭示 $m$
的全部信息。下面我们表明，这能够导出一种针对 SSL 3.0 的真实攻击。

]
#note[
#strong[彻底攻破 SSL 3.0。]

选择密文攻击似乎只在理论上可行，但事实上，它们经常被转化为极具破坏性的现实世界攻击。考虑一个网络浏览器和一个名为
`bank.com` 的受害网络服务器。在两者之间交换的信息使用 SSL 3.0
加密。浏览器和服务器之间共享一个被称为 cookie
的秘密，浏览器在它每一个发往 `bank.com` 的请求中都嵌入了这个
cookie。抽象地讲，浏览器发往 `bank.com` 的请求看起来就像：
$ #box(stroke: black, inset: 3pt, [$ #h(0em) upright("GET") #h(0em) mono("path") quad upright("cookie:") #h(0em) mono("cookie") #h(0em) $]) $
其中，`path` 指浏览器向 `bank.com` 请求的资源的标识符。浏览器只会在它向
`bank.com` 发出的请求中插入该 cookie。

攻击者的目标是恢复秘密的 cookie。首先，它让浏览器访问
`attacker.com`，在那里，它会向浏览器发送一个 JavaScript
程序。这个程序会迫使浏览器请求 `bank.com` 的资源
`/AA`。之所以请求这个路径，是为了确保消息和 MAC 的长度是分组长度（$16$
字节）的倍数，这是攻击所需要的。因此，浏览器向 `bank.com` 发送以下请求：
#eqn("9.10")[$ #box(stroke: black, inset: 3pt, [$ #h(0em) upright("GET") #h(0em) mono("/AA") quad upright("cookie:") #h(0em) mono("cookie") #h(0em) $]) $]
该请求会被 SSL 3.0 加密。攻击者可以截获这个加密请求 $c$，并对 MtE
发起选择密文攻击，以了解 cookie 的一个字节。也就是说，攻击者会像式 (9.9)
那样准备好一个 $hat(c)$，将 $hat(c)$ 发送给 `bank.com`，并查看`bank.com`
是否应答一个 SSL 报错信息。如果没有产生报错信息，攻击者就能知道 cookie
的一个字节。JavaScript 程序可以迫使浏览器重复发出式 (9.10)
中的请求，以给攻击者提供它所需的新鲜密文，直到最终揭示 cookie
的一个字节。

一旦对手知道了 cookie 的一个字节，它就可以让 JavaScript 程序向
`bank.com` 发出请求：
$ #box(stroke: black, inset: 3pt, [$ #h(0em) upright("GET") #h(0em) mono("/AAA") quad upright("cookie:") #h(0em) mono("cookie") #h(0em) $]) $
以将 cookie 右移一个字节。这就为攻击者提供了一新的密文分组，不妨将其称作
$c_1 [ 2 ]$，其中 cookie
被右移了一个字节。重新向服务器发送上一阶段的请求，但现在最后一个分组被替换为
$c_1 [ 2 ]$，直到揭示 cookie 的第二个字节。对 cookie
的每一个字节重复这一过程，最终就能够揭示整个 cookie。

实际上，浏览器中的 JavaScript
程序能够为攻击者发动选择明文攻击提供充足的工具。而拦截网络中的数据包，对其进行修改并观察服务器的响应，就能为攻击者发动选择密文攻击提供充分的信息。这两者的结合就能完全打破
SSL 3.0 的 MtE 加密。

一个小细节是，每当 `bank.com` 应答一个 SSL 报错信息，SSL
会话都会关闭。但这并不构成问题：每当浏览器中的 JavaScript 程序向
`bank.com` 发起一个新的请求，都会自动启动一个新的 SSL
会话。因此，每个选择密文查询都是在不同的会话密钥下加密的，但这对攻击来说没有任何区别：每个查询都会检验
cookie
的一个字节是否等于一个已知的随机字节。只要有足够的查询，攻击者就能了解整个
cookie。

]
=== 其他填充预言机攻击

TLS 1.0 是 SSL 3.0 的一个更新版本。它在填充中添加新的结构（见 5.4.4
小节），以此来防御上一小节中的攻击：当填充 $p$
个字节时，填充中所有字节的内容都会被置为
$p - 1$。此外，在解密过程中，解密者需要检查所有填充字节的值是否都是正确的，如果不然就拒绝密文。这使得攻击者难以发动上一小节中介绍的攻击。当然，我们的目标只是想要表明
MtE 一般来说是不安全的，而 SSL 3.0 已经充分说明了这一点。

#note[
#strong[一种填充预言机计时攻击。]

尽管 TLS 1.0 加入了新的防御措施，但是对 MtE
解密的简陋实现仍然可能遭受攻击。假设这种实现是这样工作的：首先，它使用
CBC
解密所收到的密文；然后，它检查填充结构是否有效，如果不然，它就拒绝该密文；反之，如果填充是有效的，它就检查完整性标签，如果标签也是有效的，它就返回明文。在这个实现中，只有填充结构有效时，完整性标签才会被检查。这意味着，如果有一条密文包含无效的填充结构，而另一条密文包含有效的填充，但其标签是无效的，那么前者会比后者更快被拒绝。攻击者可以测量服务器应答一次选择密文查询所需的时间，如果很快就返回了一条
TLS
错误消息，它就能知道填充结构是无效的。否则，它至少能了解到这个填充是有效的。

这种计时信道被称为#strong[填充预言机边信道(padding oracle
side-channel)]。就像我们在 SSL 3.0
中所做的那样，我们也可以根据这种行为设计一个选择密文攻击，来完全解密一个秘密
cookie，读者可以将其当作一种很好的练习。为了了解如何实现这种攻击，不妨假设一个攻击者截获了一条加密
TLS 1.0 记录 $c$。令 $m$ 是 $c$ 的解密。假设攻击者想要检验 $m [ 2 ]$
的最后一字节是否等于某个固定值 $b$。攻击者创建一个新的密文分组
$hat(c) [ 1 ] := c [ 1 ] xor B$，并将包含三个分组的记录
$hat(c) = ( c [ 0 ] \, hat(c) [ 1 ] \, c [ 2 ] )$
发送给服务器。在对 $hat(c)$ 进行 CBC 解密后，最后一个明文分组将是：
$ hat(m) [ 2 ] := hat(c) [ 1 ] xor D ( k \, c [ 2 ] ) = m [ 2 ] xor B $
如果 $m [ 2 ]$ 的最后一字节等于 $b$，$hat(m) [ 2 ]$ 的最后一比特就是
$0$，而这是一个有效的填充。服务器会尝试验证完整性标签，而这就会导致响应缓慢。如果
$m [ 2 ]$ 的最后一字节不等于 $b$，$hat(m) [ 2 ]$ 就不以 $0$
结尾，并且这很可能是一个无效的填充，而服务器很快就会给出应答。通过测量响应时间，攻击者就可以了解到
$m [ 2 ]$ 的最后一字节是否等于 $b$。就像我们对 SSL 3.0
所做的那样，用多个选择密文查询来重复这一过程，就可以揭示整个秘密
cookie。

有一种和用在 TLS 1.0 中的攻击类似，但更加复杂的 MtE
填充预言机计时攻击，被称作 Lucky13 [al2013lucky]。想要在实现 TLS 1.0
解密时针对 Lucky13 攻击隐藏计时信息是相当有挑战性的。

]
#note[
#strong[信息性报错消息。]

更糟糕的是，TLS 1.0 规范 [dierks1999rfc2246] 中规定，当收到的密文因
MAC 验证错误而被拒绝时，服务器应发送一种特定类型（被称作
`bad_record_mac`）的报错消息；而当密文因填充分组无效而被拒绝时，服务器应发送另一种类型（被称作
`decryption_failed`）的报错消息。理论上，这就能告诉攻击者，一条密文被拒绝到底是因为填充分组无效，还是因为完整性标签被损坏。这就可以使上述选择密文攻击成为可能，而且不需要借助于计时信息。唯一幸运的是，报错消息是加密的，攻击者无法看到错误代码。

尽管如此，这里仍然有一个重要的教训：当解密失败时，系统决不应该解释原因。应该发送一个通用的“`decryption_failed`”代码，而不提供任何其他信息。这个问题在
TLS 1.1
中得到了承认和解决。此外，当解密失败时，无论失败的原因是什么，正确的实现总是应该花费相同的时间提供应答。

]
=== 安全的先 MAC 后加密实例

尽管在应用于 CPA 安全的密码时，MtE
一般是不安全的，但是对于我们在第5章中讨论的一些特定的 CPA
密码来说，它仍然可以被证明是安全的。我们将在下面的定理 9.3 中表明，如果
$cal(E)$ 恰好实现了随机化计数器模式，MtE 就是安全的。我们将在练习 9.9
中表明，假设没有消息填充，上述结论对于随机化 CBC 来说也是成立的。

定理 9.3 表明，即使 MAC 只是一次性安全的，具有随机化计数模式的先 MAC
后加密也是 AE
安全的。也就是说，使用一个较弱的，只对能发起#emph[单次]选择消息查询的对手安全的
MAC 也足够了。直观地说，我们能用这样的弱 MAC 证明安全性的原因是，MAC
值是被加密的，因而对手更难攻击 MAC。由于一次性 MAC 比多次性 MAC
更短更快，所以具有随机化计数器模式的先 MAC 后加密比先加密后 MAC
略有优势。尽管如此，上一小节中介绍的针对先 MAC
后加密的攻击表明，想要正确实现它仍然是很难的，因此我们不应该使用这种构造。

我们从一个如 5.4.2 小节中讨论的随机化计数器模式密码
$cal(E) = ( E \, D )$ 开始。我们假设 $cal(E)$ 具有 5.4.2 节末尾的 AES
计数器模式案例研究中所展示的一般结构。即我们使用一个计数器模式的变体，其中，密码
$cal(E)$ 由一个定义在
$( cal(K)_(upright(e)) \, thin cal(X) times bb(Z)_ell \, thin cal(Y) )$
上的 PRF $F$ 构建，且 $cal(Y) := { 0 \, 1 }^n$。更准确地说，对于消息
$m in cal(Y)^(lt.eq ell)$，算法 $E$ 运行如下：
$ E ( k_(upright(e)) \, thin m ) := mat(delim: "{", #none, x arrow.l^(upright(R)) cal(X); #none, upright("对于") #h(0em) j = 0 \, dots.h \, | m | - 1 :; #none, #h(2em) u [ j ] arrow.l F ( k_(upright(e)) \, thin ( x \, j ) ) xor m [ j ]; #none, upright("输出") #h(0em) c := ( x \, u ) in cal(X) times cal(Y)^(| m |)) $
算法 $D ( k_(upright(e)) \, c )$ 的定义也与此类似。令
$cal(I) = ( S \, V )$ 是一个定义在
$( cal(K)_(upright(m)) \, thin cal(M) \, thin cal(T) )$ 上的一次性
MAC，其中
$cal(M) := cal(Y)^(lt.eq ell_(upright(m)))$，$cal(T) := cal(Y)^(ell_(upright(t)))$，并且
$ell_(upright(m)) + ell_(upright(t)) < ell$。

基于 $F$ 和 $cal(I)$ 的先 MAC 后加密密码
$cal(E)_(upright(M t E)) = ( E_(upright(M t E)) \, D_(upright(M t E)) )$
接受 $cal(M)$ 中的消息，定义如下：
#eqn("9.11")[$  & E_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, thin m ) := #scale(x: 120%, y: 120%)[{] #h(0em) t arrow.l^(upright(R)) S ( k_(upright(m)) \, m ) \, quad c arrow.l^(upright(R)) E ( k_(upright(e)) \, thin ( m thin bar.v.double thin t ) ) \, quad upright("输出") #h(0em) c #h(0em) #scale(x: 120%, y: 120%)[}]\
 & D_(upright(M t E)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, thin c ) := mat(delim: "{", #none, ( m thin bar.v.double thin t ) arrow.l D ( k_(upright(e)) \, c ); #none, upright("如果") #h(0em) V ( k_(upright(m)) \, m \, t ) = sans(r e j e c t) upright("，则输出") #h(0em) sans(r e j e c t); #none, upright("否则输出") #h(0em) m) $]
正如我们在 9.4.1 小节末尾和练习 9.8 中讨论的，两个密钥 $k_(upright(e))$
和 $k_(upright(m))$ 的选择必须是相互独立的。如果设置
$k_(upright(e)) = k_(upright(m))$，下面的安全性定理就会完全失效。

#thm("9.3")[
假设 $cal(I)$ 是一个安全的一次性 MAC，$F$ 是一个安全的 PRF，其中
$1 \/ | cal(X) |$ 可忽略不计，则式 (9.11) 中的由 PRF $F$ 和 MAC
$cal(I)$ 构建的密码
$cal(E)_(upright(M t E)) = ( E_(upright(M t E)) \, D_(upright(M t E)) )$
能够提供认证加密。

特别地，对于每个在攻击游戏 9.1 中攻击 $cal(E)_(upright(M t E))$ 的 $Q$
次查询密文完整性对手 $cal(A)_(upright(c i))$，都存在两个如攻击游戏 6.1
中那样攻击 $cal(I)$ 的 MAC 对手 $cal(B)_(upright(m a c))$ 和
$cal(B)'_(upright(m a c))$，以及一个如攻击游戏 4.2 中那样攻击 $F$ 的 PRF
对手 $cal(B)_(upright(p r f))$，它们都是围绕 $cal(A)_(upright(c i))$
的基本包装器，满足：

#eqn("9.12")[$ upright(C I) sans(a d v) [ cal(A)_(upright(c i)) \, cal(E)_(upright(M t E)) ] lt.eq & upright(P R F) sans(a d v) [ cal(B)_(upright(p r f)) \, F ] +\
 & #h(0em) #h(0em) Q dot.op upright(M A C)_1 sans(a d v) [ cal(B)_(upright(m a c)) \, cal(I) ] + upright(M A C)_1 sans(a d v) [ cal(B)'_(upright(m a c)) \, cal(I) ] + frac(Q^2, 2 | cal(X) |) $]

对于每个如攻击游戏 5.2 中那样攻击 $cal(E)_(upright(M t E))$ 的 CPA 对手
$cal(A)_(upright(c p a))$，都存在一个如攻击游戏 5.2 中那样攻击 $cal(E)$
的 CPA 对手 $cal(B)_(upright(c p a))$，其中 $cal(B)_(upright(c p a))$
是一个围绕 $cal(A)_(upright(c p a))$ 的基本包装器，满足：

$ upright(C P A) sans(a d v) [ cal(A)_(upright(c p a)) \, cal(E)_(upright(M t E)) ] = upright(C P A) sans(a d v) [ cal(B)_(upright(c p a)) \, cal(E) ] $

]
#proof[
该系统的 CPA 安全性可以由随机化计数器模式的 CPA
安全性立即得出。挑战在于，如何证明 $cal(E)_(upright(M t E))$
的密文完整性。令 $cal(A)_(upright(c i))$
是一个密文完整性对手。该对手发起一系列的查询
$m_1 \, dots.h \, m_Q$。对于每个 $m_i$，CI 挑战者都向
$cal(A)_(upright(c i))$ 发送一条密文 $c_i = ( x_i \, u_i )$，其中
$x_i$ 是一个随机的 IV，$u_i$ 是使用 PRF $F$ 由 $x_i$ 派生的伪随机填充
$r_i$ 对数对 $m_i thin bar.v.double thin t_i$
进行一次性填充加密的结果。这里，$t_i$ 是在 $m_i$ 上计算的 MAC
标签。在攻击游戏结束时，对手 $cal(A)_(upright(c i))$ 输出一条密文
$c = ( x \, u )$，该密文不在 $c_i$ 之列，如果 $c$
是一条有效密文，我们就称 $cal(A)_(upright(c i))$ 获胜。这意味着，$u$
使用从 $x$ 派生来的伪随机填充 $r$ 解密到
$m thin bar.v.double thin t$，而 $t$ 是一个 $m$ 上的有效标签。

现在，利用 PRF 安全性和 $x_i$
不太可能重复的事实，我们可以有效地用真随机的填充取代伪随机的 $r_i$（和
$r$），同时不影响 $cal(A)_(upright(c i))$ 的优势。这就是式 (9.12) 中
$upright(P R F) sans(a d v) [ cal(B)_(upright(p r f)) \, F ]$ 和
$Q^2 \/ 2 | cal(X) |$ 这两项的来源。请注意，在做了这一修改后，$t_i$
就被完美地隐藏了起来，不会被对手发现。

下面，我们考虑 $cal(A)_(upright(c i))$
在这个修改后的攻击游戏中获胜的两种不同的方式：

- 在第一种方式中，$cal(A)_(upright(c i))$ 输出的 $x$ 值不在 $x_i$
  中。但是，在这种情况下，$cal(A)_(upright(c i))$
  获胜的唯一方法就是希望随机消息上的随机标签是有效的。这就是式 (9.12) 中
  $upright(M A C)_1 sans(a d v) [ cal(B)'_(upright(m a c)) \, cal(I) ]$
  这一项的由来。

- 在第二种情况下，对于某个 $j = 1 \, dots.h \, Q$，$x$ 的值就等于
  $x_j$。在这种情况下，为了获胜，$u$ 必须能在填充 $r_j$ 下被解密为
  $m thin bar.v.double thin t$，其中 $t$ 是一个 $m$
  上的有效标签。此外，由于 $c eq.not c_j$，我们有
  $( m \, t ) eq.not ( m_j \, t_j )$。为了把 $cal(A)_(upright(c i))$
  变成一个一次性 MAC 对手，我们必须事先猜测索引
  $j$：对于所有与猜测索引不同的索引
  $i$，我们都可以用一个假标签来代替标签 $t_i$。这种猜测策略就是式 (9.12)
  中
  $Q dot.op upright(M A C)_1 sans(a d v) [ cal(B)_(upright(m a c)) \, cal(I) ]$
  这一项的来源。

]
#proof[
为了证明密文完整性，我们让 $cal(A)_(upright(c i))$
与几个挑战者交互，这些挑战者之间密切相关。对于
$j = 0 \, 1 \, 2 \, 3 \, 4$，我们定义 $W_j$ 为对手在游戏 $j$
中获胜的事件。

#strong[游戏 $upright(bold(0))$。]和之前一样，我们首先让
$cal(A)_(upright(c i))$ 与攻击游戏 9.1
中的标准密文完整性挑战者交互，因为后者适用于
$cal(E)_(upright(M t E))$，因此，我们有
$Pr [ W_0 ] = upright(C I) sans(a d v) [ cal(A)_(upright(c i)) \, cal(E)_(upright(M t E)) ]$。

#strong[游戏
$upright(bold(1))$。]现在，我们用真正独立的一次性填充来替换计数器模式密码中的伪随机填充。由于
$F$ 是一个安全的 PRF，并且 $1 \/ | cal(X) |$
可忽略不计，对手不会注意到这种差别。由此产生的 $cal(E)_(upright(M t E))$
的 CI 挑战者的工作方式如下：

随机选取 $k_(upright(m)) arrow.l^(upright(R)) cal(K)_(upright(m))$ \/\/
#emph[选择一个随机 MAC 密钥] \
随机选取 $omega arrow.l^(upright(R)) { 1 \, dots.h \, Q }$ \/\/
#emph[这个 $omega$ 将在游戏 3 中使用]

当收到第 $i$ 个查询 $m_i in cal(Y)^(lt.eq ell_(upright(m)))$ 时，对于
$i = 1 \, 2 \, dots.h$： \
($1$) 令 $t_i arrow.l S ( k_(upright(m)) \, m_i ) in cal(T)$ \/\/
#emph[计算 $m_i$ 的标签] \
($2$) 随机选取 $x_i arrow.l^(upright(R)) cal(X)$ \/\/
#emph[选择一个随机的 IV] \
随机选取
$r_i arrow.l^(upright(R)) cal(Y)^(| m_i | + ell_(upright(t)))$ \/\/
#emph[选择一个足够长的真随机一次性填充] \
令
$u_i arrow.l ( m_i thin bar.v.double thin t_i ) xor r_i$，$c_i arrow.l ( x_i \, u_i )$
\/\/ #emph[构建密文] \
将 $c_i$ 发送给对手

当收到 $c = ( x \, u ) in.not { c_1 \, c_2 \, dots.h }$ 时： \
\/\/ #emph[解密密文 $c$] \
($3$) 如果存在某个 $j$ 使得 $x = x_i$： \
则令 $( m thin bar.v.double thin t ) arrow.l u xor r_j$ \
($4$) 否则，随机选取 $r arrow.l^(upright(R)) cal(Y)^(| u |)$，并令
$( m thin bar.v.double thin t ) arrow.l u xor r$

\/\/ #emph[检查产生的消息-标签对] \
如果 $V ( k_(upright(m)) \, m \, t ) = sans(a c c e p t)$： \
则输出“获胜” \
否则输出“失败”

请注意，在第 ($3$) 行中，可能会出现多个满足 $x = x_j$ 的
$j$，此时，我们可以取较小的那一个。

一个标准论证表明，存在一个有效的 PRF 对手 $cal(B)_(upright(p r f))$
满足：
#eqn("9.13")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_1 ] - Pr [ W_0 ] #scale(x: 120%, y: 120%)[|] lt.eq upright(P R F) sans(a d v) [ cal(B)_(upright(p r f)) \, F ] + frac(Q^2, 2 | cal(X) |) $]
请注意，如果想要再小心一点，我们也可以把这个论证分成两步。在第一步中，我们打出我们的“PRF牌”，将
$F ( k_(upright(e)) \, dot.op )$ 替换成一个真随机函数
$f$，这就引入了式 (9.13) 中的
$upright(P R F) sans(a d v) [ cal(B)_(upright(p r f)) \, F ]$
这一项。在第二步中，我们使用“健忘的侏儒”技术，让 $f$
的所有输出都是相互独立的。对“所有 $x_i$
都是各不相同的”这一事件使用差分引理，就会在式 (9.13) 中引入
$Q^2 \/ 2 | cal(X) |$ 这一项。

#strong[游戏
$upright(bold(2))$。]现在，我们限制对手的获胜条件，要求最终的密文 $c$
中所使用的 IV 就是游戏期间发送给 $cal(A)_(upright(c i))$ 的诸多 IV
中的一个。特别地，我们将第 ($4$) 行改为：

($4$) 否则，输出“失败”（并停机）

令 $Z_2$ 表示如下事件：在游戏 $2$ 中，尽管使用了先前未使用过的
$x in cal(X)$，但来自 $cal(A)_(upright(c i))$ 的最终密文
$c = ( x \, u )$ 仍然是有效的。我们知道，除非事件 $Z_2$
发生，否则这两个游戏的进程是完全相同的。当事件 $Z_2$ 在游戏 $2$
中发生时，产生的数对 $( m \, t )$ 随机均匀地分布在
$cal(Y)^(| u | - ell_(upright(t))) times cal(Y)^(ell_(upright(t)))$
上。这样的数对不太可能是一个有效的消息-标签对。不仅如此，游戏 $2$
中的挑战者对第 ($1$) 行中生成的所有标签 $t_i$
都使用一次性填充进行了有效的加密，所以即使用假标签替换这些标签，也不会影响
$Z_2$ 发生的概率。基于这些观察，我们很容易构建一个有效的 MAC 对手
$cal(B)'_(upright(m a c))$，使得
$Pr [ Z_2 ] lt.eq upright(M A C)_1 sans(a d v) [ cal(B)'_(upright(m a c)) \, cal(I) ]$。对手
$cal(B)'_(upright(m a c))$ 运行如下：它像在游戏 $2$ 中一样扮演
$cal(A)_(upright(c i))$ 的挑战者，除了在上述第 ($1$) 行中，它会令
$t_i arrow.l 0^(ell_(upright(t)))$。当 $cal(A)_(upright(c i))$ 输出
$c = ( x \, u )$ 时，对手 $cal(B)'_(upright(m a c))$ 输出一个
$cal(Y)^(| u | - ell_(upright(t))) times cal(Y)^(ell_(upright(t)))$
上的随机数对。因此，根据差分引理，我们有：
#eqn("9.14")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_2 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] lt.eq upright(M A C)_1 sans(a d v) [ cal(B)'_(upright(m a c)) \, cal(I) ] $]
#strong[游戏
$upright(bold(3))$。]我们进一步限制对手的获胜条件，要求密文伪造使用的是发送给
$cal(A)_(upright(c i))$ 的第 $omega$ 条密文中的 IV。这里的 $omega$ 是
${ 1 \, dots.h \, Q }$ 中的一个随机数，由挑战者选出。和游戏 $2$
相比，获胜条件的唯一变化是将第 ($3$) 修改为：

($3$) 如果 $x = x_omega$： \

由于 $omega$ 与 $cal(A)_(upright(c i))$ 的观察完全无关，我们知道：
#eqn("9.15")[$ Pr [ W_3 ] gt.eq ( 1 \/ Q ) dot.op Pr [ W_2 ] $]
#strong[游戏 $upright(bold(4))$。]最后，我们修改挑战者，使其只对
$cal(A)_(upright(c i))$ 发出的第 $omega$
次查询计算有效标签。对于所有其他的查询，挑战者只会编造一个任意的（无效）标签。由于标签是用一次性填充加密的，对手无法分辨他得到的是不是无效标签的加密结果。特别地，和游戏
$3$ 相比，唯一的变化是用下面这两行替换掉第 ($1$) 行：

($1$) 令 $t_i arrow.l ( 0^n )^(ell_(upright(t))) in cal(T)$ \
如果 $i = omega$，则令
$t_i arrow.l S ( k_(upright(m)) \, m_i ) in cal(T)$ \/\/ #emph[只会为
$m_omega$ 计算正确的标签]

从对手的视角来看，这个游戏与游戏 $3$ 是完全相同的，因此：
#eqn("9.16")[$ Pr [ W_4 ] = Pr [ W_3 ] $]
#strong[最后的归约。]我们声称，存在一个有效的一次性 MAC 伪造者
$cal(B)_(upright(m a c))$，使得：
#eqn("9.17")[$ Pr [ W_4 ] = upright(M A C)_1 sans(a d v) [ cal(B)_(upright(m a c)) \, cal(I) ] $]
成立。对手 $cal(B)_(upright(m a c))$ 与 MAC 挑战者 $upright(bold(C))$
交互，其工作方式如下：

随机选取 $omega arrow.l^(upright(R)) { 1 \, dots.h \, Q }$ \
当收到第 $i$ 个查询 $m_i in { 0 \, 1 }^(ell_(upright(m)))$ 时，对于
$i = 1 \, 2 \, dots.h$： \
令 $t_i arrow.l ( 0^n )^(ell_(upright(t))) in cal(T)$ \
如果 $i = omega$，则向 $upright(bold(C))$ 查询 $m_i$ 上的标签，记应答为
$t_i in cal(T)$ \
随机选取 $x arrow.l^(upright(R)) cal(X)$ \/\/ #emph[选择一个随机的 IV] \
随机选取
$r_i arrow.l^(upright(R)) cal(Y)^(| m_i | + ell_(upright(t)))$ \/\/
#emph[选择一个足够长的随机一次性填充] \
令
$u_i arrow.l ( m_i thin bar.v.double thin t_i ) xor r_i$，$c_i arrow.l ( x_i \, u_i )$
\
将 $c_i$ 发送给对手

当 $cal(A)_(upright(c i))$ 输出 $c = ( x \, u )$ 时： \
如果 $x = x_omega$： \
令 $( m thin bar.v.double thin t ) arrow.l u xor r_omega$ \
输出 $( m \, t )$ 作为消息-标签伪造

由于 $c eq.not c_omega$，我们知道
$( m \, t ) eq.not ( m_omega \, t_omega )$。因此，只要
$cal(A)_(upright(c i))$ 赢得游戏 $4$，我们就知道
$cal(B)_(upright(m a c))$ 没有中止，而且会输出一个能够让它赢得一次性 MAC
攻击游戏的数对 $( m \, t )$。由此可见
$Pr [ W_4 ] = upright(M A C)_1 sans(a d v) [ cal(B)_(upright(m a c)) \, cal(I) ]$，正如定理所要求的。

]
=== 是先加密后 MAC，还是先 MAC 后加密？

到目前为止，我们证明了以下几个关于 MtE 和 EtM 范式的事实：

- 只要密码是 CPA 安全的，MAC 是安全的，EtM 就能提供认证加密。密文上的
  MAC 可以防止对密文的任何篡改。

- MtE 通常不是安全的------存在一些基于 CPA 安全密码的非 AE 安全
  MtE。此外，由于潜在的计时边信道可能会导致严重的选择密文攻击，正确实现
  MtE
  也是很困难的。尽管如此，对于特定的密码，比如随机化计数器模式和随机化
  CBC 模式的密码，即使 MAC 只是一次性安全的，MtE 也是 AE 安全的。

- 练习 9.10 中讨论了第三种范式，称为加密并 MAC
  (EaM)。该练习表明，如果使用的是随机化计数器模式的密码，只要 MAC
  是安全的 PRF，EaM 就是安全的。EaM 在各方面都比 EtM
  差，因此不应该被使用。

这些事实，以及对 MtE 的攻击实例都表明，EtM
是更好的应用范式。当然，至关重要的是，底层密码首先必须是 CPA
安全的，底层 MAC 也必须是安全的 MAC。否则，EtM 可能根本无法提供安全性。

鉴于历史上实现这些范式时曾出现过的种种错误，我们建议开发者不要自己去实现
EtM。开发者最好使用一个加密标准，比如说 GCM（见 9.7 节），它使用 EtM
来提供开箱即用的认证加密。

== 带有关联数据的基于nonce的认证加密

在这一节中，我们将扩展认证加密的语法来符合其常用的形式。首先，正如我们对加密和
MAC 所做的那样，我们会定义基于 nonce
的认证加密，它能使得加解密算法具有确定性，但是会将唯一的 nonce
作为输入。这种方法不但可以缩短密文，也能提高安全性。

其次，为了扩展加密算法，我们会为加密算法额外提供一条输入消息，称为#strong[关联数据(associated
data)]，其完整性受到密文的保护，但机密性则不然。很多设置都会需要关联数据。例如，当在网络协议中加密数据包时，认证加密能够保护数据包主体，但数据包的首部必须以透明方式传输，以便网络能够将数据包传送到其预定的目的地。尽管如此，我们还是要确保数据包首部的完整性。此时，首部就可以作为关联数据被输入到加密算法中。

支持关联数据的密码被称为 #strong[AD 密码]。基于 nonce 的 AD
密码的语法如下： $ c = E ( k , m , d , cal(N) ) $
其中，$c in cal(C)$ 是密文，$k in cal(K)$ 是密钥，$m in cal(M)$
是消息，$d in cal(D)$
是关联数据，$cal(N) in cal(N)$ 是
nonce。此外，我们要求加密算法 $E$ 是确定性的。类似地，解密的语法变成了：
$ D ( k , c , d , cal(N) ) $ 它输出一条消息 $m$ 或者
$sans(r e j e c t)$。我们称基于 nonce 的 AD 密码定义在
$( cal(K) , cal(M) , cal(D) , cal(C) , cal(N) )$
上。和之前一样，我们要求，#emph[只要被赋予相同的 nonce 和关联数据]，由
$E$ 产生的密文就一定能被 $D$ 正确地解密。也就是说，对于所有的密钥
$k$，所有的消息 $m$，所有的关联数据 $d$，以及所有的 nonce 值
$cal(N) in cal(N)$，我们都有：
$ D ( k , thin E ( k , m , d , cal(N) ) , thin d , thin cal(N) ) = m $

如果输入到加密算法中的消息 $m$ 是一条空消息，那么密码 $( E \, D )$
本质上就变成了用于关联数据 $d$ 的 MAC 系统。

#note[
#strong[CPA 安全性。]

对于一个基于 nonce 的 AD 密码，假设在加密过程中#emph[没有 nonce
会被多次使用]，如果该密码不会向窃听者泄露任何有用的信息，我们就称它是
CPA 安全的。基于 nonce 的 AD 密码的 CPA 安全性定义与基于 nonce 的密码的
CPA 安全性定义（见 5.5 节）基本一致。唯一的区别在加密查询方面。对于
$b = 0 \, 1$，在实验 $b$ 中，加密查询会按如下方式处理：

第 $i$ 次加密查询的内容是一对长度相同的消息
$m_(i 0) \, m_(i 1) in cal(M)$，关联数据 $d_i in cal(D)$，以及一个唯一的
nonce
$cal(N)_i in cal(N) without { cal(N)_1 , dots.h , cal(N)_(i - 1) }$。

挑战者计算
$c_i arrow.l E ( k , m_(i b) , d_i , cal(N)_i )$，并将
$c i$ 发送给对手。

除此之外，其他部分都与 5.5 节中的定义相同。请注意，关联数据 $d_i$
是在对手的控制之下的，nonce 值 $cal(N)_i$
也是如此，只需要保证其唯一性即可。对于 $b = 0 \, 1$，令 $W_b$ 是对手
$cal(A)$ 在实验 $b$ 中输出 $1$ 的事件。我们将 $cal(A)$ 相对于 $cal(E)$
的优势定义为：
$ upright(n C P A)_(upright(a d)) sans(a d v) [ cal(A) \, cal(E) ] := #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] $

]
#defn("9.7", title: "CPA 安全性")[
如果对于所有的有效对手
$cal(A)$，$upright(n C P A)_(upright(a d)) sans(a d v) [ cal(A) \, cal(E) ]$
的值都可忽略不计，我们就称基于 nonce 的 AD
密码#strong[对选择明文攻击是语义安全的(semantically secure against
chosen plaintext attack)]，简称为是 #strong[CPA 安全的 (CPA-secure)]。

]
#note[
#strong[密文完整性。]

如果一个攻击者能够在密钥 $k$ 下请求由它所选择的消息、关联数据和 nonce
的加密结果，但仍然无法输出一个能够被解密算法接受的新三元组
$( c , d , cal(N) )$，我们就称基于 nonce 的 AD
密码能够提供密文完整性。尽管如此，对手决不能使用曾经使用过的 nonce
发起加密查询。

更确切地说，我们按如下方式修改密文完整性游戏（攻击游戏 9.1）：

]
#game("9.3", title: "密文完整性")[
对于一个定义在
$( cal(K) , cal(M) , cal(D) , cal(C) , cal(N) )$
上的给定 AD 密码 $cal(E) = ( E \, D )$ 和一个给定对手
$cal(A)$，攻击游戏运行如下：

- 挑战者随机选取一个 $k arrow.l^(upright(R)) cal(K)$。

- $cal(A)$ 对挑战者发起一系列查询。对于 $i = 1 \, 2 \, dots.h$，第 $i$
  次查询包含一条消息 $m_i in cal(M)$，关联数据
  $d_i in cal(D)$，以及一个先前未被使用过的 nonce
  $cal(N)_i in cal(N) without { cal(N)_1 , dots.h , cal(N)_(i - 1) }$。挑战者计算
  $c_i arrow.l E ( k , m_i , d_i , cal(N)_i )$，并将
  $c i$ 交给 $cal(A)$。

- 最终，$cal(A)$ 输出一个候选三元组
  $( c , d , cal(N) )$，其中
  $c in cal(C)$，$d in cal(D)$，$cal(N) in cal(N)$，且该三元组与它先前收到的所有三元组都不同，即：
  $ ( c , d , cal(N) ) in.not { ( c_1 , d_1 , cal(N)_1 ) , #h(0em) ( c_2 , d_2 , cal(N)_2 ) , #h(0em) dots.h } $

如果
$D ( k , c , d , cal(N) ) eq.not sans("reject")$，我们就称
$cal(A)$ 赢得游戏。我们将 $cal(A)$ 相对于 $cal(E)$ 的优势定义为
$upright(n C I)_(upright(a d)) sans(a d v) [ cal(A) \, cal(E) ]$，即
$cal(A)$ 赢得游戏的概率。

]
#defn("9.8")[
如果对于所有的有效对手
$cal(A)$，$upright(n C I)_(upright(a d)) sans(a d v) [ cal(A) \, cal(E) ]$
的值都可忽略不计，我们就称基于 nonce 的 AD 密码 $cal(E) = ( E \, D )$
具有#strong[密文完整性]。

]
#note[
#strong[认证加密。]

现在，我们可以为 AD 密码定义基于 nonce
的认证加密。我们将其称作#strong[基于 nonce 的 AEAD 密码(nonce-based AEAD
cipher)]，其中，AEAD 指的是#strong[带有关联数据的认证加密 (authenticated
encryption with associated data)]。

]
#defn("9.9")[
如果基于 nonce 的 AD 密码 $cal(E) = ( E \, D )$ 是 CPA
安全的，并且具有密文完整性，我们就称 $cal(E)$
提供认证加密，或将其简称为#strong[基于 nonce 的 AEAD 密码(nonce-based
AEAD cipher)]。

]
#note[
#strong[通用先加密后 MAC 组合。]

我们可以将一个基于 nonce 的 CPA 安全密码 $( E \, D )$（如 5.5
节）和一个基于 nonce 的安全 MAC $( S \, V )$（如 7.5
节）组合起来，以构建一个基于 nonce 的 AEAD 密码
$cal(E) = ( E_(upright(E t M)) \, D_(upright(E t M)) )$，方法如下：

$E_(upright("EtM")) ( ( k_(upright(e)) , k_(upright(m)) ) , #h(0em) m , d , cal(N) )$
$:=$ $c arrow.l E ( k_(upright(e)) , m , cal(N) )$,
$t arrow.l S ( k_(upright(m)) , #h(0em) ( c , d ) , #h(0em) cal(N) )$
\
输出 $( c \, t )$

$D_(upright("EtM")) ( ( k_(upright(e)) , k_(upright(m)) ) , #h(0em) ( c , t ) , d , cal(N) )$
$:=$ 如果
$V ( k_(upright(m)) , #h(0em) ( c , d ) , #h(0em) t , #h(0em) cal(N) ) = sans("reject")$，则输出
$sans(r e j e c t)$ \
否则输出 $D ( k_(upright(e)) , c , d , cal(N) )$

EtM 系统定义在
$( cal(K)_(upright(e)) times cal(K)_(upright(m)) , cal(M) , cal(D) , cal(C) times cal(T) , cal(N) )$上。下面的定理将表明，$cal(E)_(upright(E t M))$
是一个安全的 AEAD 密码。

]
#thm("9.4")[
令 $cal(E) = ( E \, D )$ 是一个基于 nonce
的密码，$cal(I) = ( S \, V )$ 是一个基于 nonce 的 MAC 系统。假设
$cal(E)$ 是 CPA 安全的，$cal(I)$ 是一个安全的 MAC，则
$cal(E)_(upright(E t M))$ 是一个基于 nonce 的 AEAD 密码。

]
定理 9.4 的证明与定理 9.2 基本相同。

== 另一个变体：带有关联数据的 CCA 安全密码

在 9.5 节中，我们为密码引入了两个新的特征：nonce
和关联数据。我们可以考虑两种变化：包含 nonce
但没有关联数据的密码，以及包含关联数据但没有 nonce
的密码。我们还可以考察这些变体的其他安全属性，比如 CCA
安全性。详细地考察所有变体显然是枯燥乏味的。尽管如此，我们还是考察一个在后文中很重要的变体，即带有关联数据的
CCA 安全密码（但不包含 nonce）。

为了定义这个概念，我们首先定义带有关联数据的密码，或者 AD
密码的概念，该密码中不包含 nonce。对于这样的一个密码
$cal(E) = ( E \, D )$，加密算法可能是概率性的，其工作原理如下：
$ c arrow.l^(upright(R)) E ( k \, m \, d ) $ 其中 $c in cal(C)$
是密文，$k in cal(K)$ 是密钥，$m in cal(M)$ 是消息，$d in cal(D)$
是关联数据。解密的语法是： $ D ( k \, c \, d ) $ 它输出一条消息 $m$ 或
$sans(r e j e c t)$。我们称 AD 密码定义在
$( cal(K) \, cal(M) \, cal(D) \, cal(C) )$
上。和之前一样，我们要求，只要两者被赋予相同的关联数据，由 $E$
产生的密文就一定能被 $D$ 正确地解密，即：
$ Pr #scale(x: 120%, y: 120%)[[] D ( k \, #h(0em) E ( k \, m \, d ) \, #h(0em) d ) = m #scale(x: 120%, y: 120%)[]] = 1 $

#defn("9.10", title: "带有关联数据的 CCA 和 1CCA 安全性")[
普通密码的 CCA 安全性定义可以很自然地被迁移到 AD
密码上。我们可以按如下方式修改攻击游戏 9.2。对于加密查询，除了一对消息
$( m_(i 0) \, m_(i 1) )$ 外，对手还要提交关联数据
$d_i$，而挑战者会计算
$c_i arrow.l^(upright(R)) E ( k \, m_(i b) \, d_i )$。对于解密查询，除了密文
$hat(c)$ 外，对手也要提交关联数据 $hat(d)$，挑战者计算
$hat(m) arrow.l D ( k \, hat(c) \, hat(d) )$。限制在于，数对
$( hat(c) \, hat(d) )$ 不能与任何一个之前的加密查询
$( c_1 \, d_1 ) \, thin ( c_2 \, d_2 ) \, dots.h$ 相等。我们将对手
$cal(A)$ 在这个游戏中的优势定义为
$upright(C C A)_(upright(a d)) sans(a d v) [ cal(A) \, cal(E) ]$。如果对于所有的有效对手
$cal(A)$，上述优势都可忽略不计，我们就称该密码是 #strong[CCA
安全的]。如果我们像定义 9.6
那样将对手限制为只能发起单次加密查询，它的优势就被定义为
$upright(1 C C A)_(upright(a d)) sans(a d v) [ cal(A) \, cal(E) ]$。如果对于所有的有效对手
$cal(A)$，这个优势都可忽略不计，我们就称该密码是 #strong[1CCA 安全的]。

]
#note[
#strong[通用先加密后 MAC 组合。]

在后面的应用中，我们主要使用 1CCA
安全性这个概念，所以简单起见，我们现在聚焦于对这个概念的考察。我们可以将一个语义安全密码
$( E \, D )$ 和一个一次性 MAC $( S \, V )$ 组合起来，以构建一个 1CCA
安全的 AD 密码
$cal(E) = ( E_(upright(E t M)) \, D_(upright(E t M)) )$，方法如下：

$E_(upright(E t M)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) m \, d )$
$:=$ $c arrow.l E ( k_(upright(e)) \, m )$,
$t arrow.l S ( k_(upright(m)) \, #h(0em) ( c \, d ) )$
\
输出 $( c \, t )$

$D_(upright(E t M)) ( ( k_(upright(e)) \, k_(upright(m)) ) \, #h(0em) ( c \, t ) \, d )$
$:=$ 如果
$V ( k_(upright(m)) \, #h(0em) ( c \, d ) \, #h(0em) t ) = sans(r e j e c t)$，则输出
$sans(r e j e c t)$ \
否则输出 $D ( k_(upright(e)) \, c \, d )$

EtM 系统定义在
$( cal(K)_(upright(e)) times cal(K)_(upright(m)) \, cal(M) \, cal(D) \, cal(C) times cal(T) )$
上。

]
#thm("9.5")[
令 $cal(E) = ( E \, D )$ 是一个语义安全密码，$cal(I) = ( S \, V )$
是一个一次性安全的 MAC。则 $cal(E)_(upright(E t M))$ 是一个 1CCA 安全的
AD 密码。

]
定理 9.5 的证明是非常直接的，我们将其作为一个练习留给读者。

我们观察到，在语义安全密码 $cal(E) = ( E \, D )$
的大多数常见实现中，加密算法 $E$ 都是确定性的。同样，在一次性安全 MAC
$cal(I) = ( S \, V )$
的大多数常见实现中，签名算法也都是确定性的。因此，对于这样的实现，所产生的
1CCA 安全 AD 密码也会包含一个确定性的加密算法。

== 案例研究：Galois 计数器模式 (GCM)

Galois 计数器模式 (GCM) 是一种流行的基于 nonce 的 AEAD 密码，它于 2007
年被 NIST 标准化。GCM 是一个先加密后 MAC 密码，组合了一个 CPA
安全密码和一个安全的 MAC。这个 CPA 安全密码是基于 nonce
的计数器模式密码，通常使用 AES 实现。而安全 MAC 通常用一个 Carter-Wegman
MAC 实现，它的底层是一个名为 GHASH 的带密钥哈希函数，后者是 7.4 节中
$H_(upright(x p o l y))$
函数的一个变体。当对空消息进行加密时，该密码就变成了一个称为
#strong[GMAC] 的 MAC 系统，它能为关联数据提供完整性。

GCM 在底层使用了一个分组密码 $cal(E) = ( E \, D )$，比如定义在
$( cal(K) \, cal(X) )$ 上的 AES，其中
$cal(X) := { 0 \, 1 }^128$。该分组密码会被用于计数器模式加密和
Carter-Wegman MAC。GHASH 函数定义在
$( cal(X) \, cal(X)^(lt.eq ell) \, cal(X) )$ 上，其中
$ell := 2^32 - 1$。

GCM 可以接受不同长度的 nonce，但我们先描述一个使用 $96$ 比特 nonce
$cal(N)$ 的 GCM，这是一个最简单的例子。GCM
的加密算法运行如下：

输入：密钥 $k in cal(K)$，消息 $m$，关联数据 $d$，以及 nonce
$cal(N) in { 0 , 1 }^96$

令 $k_(upright(m)) arrow.l E ( k \, thin 0^128 )$ \/\/ #emph[首先生成
GHASH 密钥]

计算计数器模式加密中计数器的初始值： \
令
$x arrow.l ( cal(N) thin bar.v.double thin 0^31 1 ) in { 0 , 1 }^128$
\
令 $x' arrow.l x + 1$ \/\/ #emph[计数器的初始值]

令 $c arrow.l {$ 令计数器从 $x'$ 开始，用计数器模式对 $m$ 进行加密的结果
$}$ \
令 $d' arrow.l {$ 用 $0$ 将 $d$ 填充到 $128$ 比特的最小整数倍 $}$ \
令 $c' arrow.l {$ 用 $0$ 将 $c$ 填充到 $128$ 比特的最小整数倍 $}$

计算 Carter-Wegman MAC： \
($*$) 令
$h arrow.l upright(G H A S H) #scale(x: 180%, y: 180%)[(] k_(upright(m)) \, #h(0em) ( d' thin bar.v.double thin c' thin bar.v.double thin upright(l e n g t h) ( d ) thin bar.v.double thin upright(l e n g t h) ( c ) ) #scale(x: 180%, y: 180%)[)] quad in { 0 \, 1 }^128$
\
令 $t arrow.l h xor E ( k \, x ) quad in { 0 \, 1 }^128$

输出 $( c \, t )$ \/\/ #emph[先加密后 MAC 的密文]

第 ($*$) 行中的每个 $upright(l e n g t h)$ 字段都是一个 $64$
比特的值，表示各自字段的长度（以字节计）。如果输入 nonce
$cal(N)$ 的长度不是 $96$ 比特，它就会被填充到
$128$ 的最小整数倍，产生一个填充后的序列
$cal(N)'$。此外，计数器的初始值 $x$ 由
$x arrow.l upright("GHASH") ( k_(upright(m)) , ( cal(N)' thin bar.v.double thin upright("length") ( cal(N) ) ) )$
产生，这是一个 ${ 0 \, 1 }^128$ 上的值。

和之前一样，完整性标签 $t$ 可以被截断成任何所需的长度。标签 $t$
越短，系统就越容易受到密文完整性攻击。

被加密的消息必须短于 $2^32$ 个分组（即消息必须在 $cal(X)_v$ 中，其中
$v < 2^32$）。标准中建议，不要使用相同的密钥 $k$ 加密超过 $2^32$
条消息。

GCM 解密算法的输入包括一个密钥 $k in cal(K)$，一条密文
$( c \, t )$，相关数据 $d$，以及一个 nonce
$cal(N)$。它的操作与先加密后 MAC
是一样的：它先计算 $k_(upright(m)) arrow.l E ( k \, 0^128 )$，然后检查
Carter-Wegman 完整性标签 $t$。如果标签是有效的，它就输出对 $c$
的计数器模式解密。我们强调，解密必须是原子性的：在整条消息全部通过完整性标签的验证之前，不应当输出任何明文数据。

#note[
#strong[GHASH。]

剩下的工作就是描述定义在 $( cal(X) \, cal(X)^(lt.eq ell) \, cal(X) )$
上的带密钥哈希函数 GHASH。这个哈希函数被用于 Carter-Wegman MAC
中，因此安全起见，它必须是一个 DUF。我们曾在 7.4 节中表明，函数
$H_(upright(x p o l y))$ 是一个 DUF，而 GHASH
本质上和它是一样的。回顾一下，$H_(upright(x p o l y)) ( k \, z )$
的工作原理是在 $k$ 点处评估一个由 $z$ 派生而来的多项式。我们在描述
$H_(upright(x p o l y))$ 时使用了模素数 $p$ 的算术运算，所以 $z$
的两个分组和输出都应当是 $bb(Z)_p$ 上的元素。

哈希函数 GHASH 与 $H_(upright(x p o l y))$
几乎完全相同，只是输入消息分组和输出都是 ${ 0 \, 1 }^128$
上的元素。另外，在 GHASH 中，DUF 属性对异或运算符
$xor$（而不是模算术减法）成立。正如我们在备注 7.4
中所讨论的，为了建立一个 XOR-DUF，我们可以使用定义在有限域
$upright(G F) ( 2^128 )$ 上的多项式。这是一个由 $2^128$
个元素组成的域，称为 #strong[Galois 域]，这也是 GCM
名字的来源。这个域由既约多项式 $g ( X ) := X^128 + X^7 + X^2 + X + 1$
定义。$upright(G F) ( 2^128 )$ 的元素是 $upright(G F) ( 2 )$
上的小于 $128$ 阶的多项式，其算术运算都以 $g ( X )$
为模。虽然这听起来好像花哨，但 $upright(G F) ( 2^128 )$
中的所有元素都可以很方便地用一个 $128$
比特序列表示（每一比特编码多项式的一个系数）。域中的加法就是异或计算，而乘法可能稍微复杂一点，但仍然不是太难（见下文------许多现代计算机都提供了直接的硬件支持）。

有了上述符号，对于 $k in upright(G F) ( 2^128 )$ 和
$z in ( upright(G F) ( 2^128 ) )^v$，函数
$upright(G H A S H) ( k \, z )$ 就是 $upright(G F) ( 2^128 )$
上的多项式评估：
#eqn("9.18")[$ upright(G H A S H) ( k \, z ) := z [ 0 ] k^v + z [ 1 ] k^(v - 1) + dots.h.c + z [ v - 1 ] k in upright(G F) ( 2^128 ) $]
就是这样。在第($*$)行中，在 GHASH 的输入中加入两个
$upright(l e n g t h)$ 字段可以确保，即使对于不同长度的消息，XOR-DUF
属性也能得到保证。

]
#note[
#strong[安全性。]

GCM 的 AEAD 安全性与我们对先加密后 MAC 通用组合的分析（定理
9.4）类似，可以从作为 PRF 的底层分组密码的安全性得到。GCM
与我们的通用组合的主要区别在于，GCM
在涉及到密钥时“走了一些弯路”：它只使用了一个密钥 $k$，并使用
$E ( k \, 0^n )$ 作为 GHASH 的密钥，并使用 $E ( k \, x )$ 作为掩盖
GHASH 输出的填充，这与 Carter-Wegman
的做法类似，但不完全相同。重要的是，计数器模式加密是从计数器值
$x' := x + 1$ 开始的，因此我们可以确保，用于加密消息的 PRF
输入与用于派生 GHASH 密钥和填充的输入是不同的。上面的讨论聚焦于 nonce 是
$96$ 比特的情况。另一种情况，即 GHASH 被应用于 nonce 中以计算
$x$，需要更多的分析------见练习 9.14。

GCM 没有抵抗 nonce 重复使用的能力。如果一个 nonce
意外地被用在了两条不同的消息上，这些消息的所有机密性都会丧失掉。更糟的是，GHASH
的密钥 $k_(upright(m))$ 也会被暴露（见练习
7.13），而这就可以被用来破坏密文完整性。因此在 GCM
中，至关重要的一件事就是不重复使用 nonce 值。

]
#note[
#strong[优化和性能。]

有很多方法可以对 GCM 和 GHASH 的实现进行优化。在实践中，我们通常使用
Horner 方法评估式 (9.18) 中的多项式，因此，处理每个明文分组都只需要在
$upright(G F) ( 2^128 )$ 上做一次加法和一次乘法。

最近，英特尔在其指令集中增加了一条特殊指令（称为
`PCLMULQDQ`）以快速进行二元多项式乘法。这条指令不能直接被用来实现
GHASH，因为它与 $upright(G F) ( 2^128 )$
中元素的标准表示方式不兼容。幸运的是，Gueron
的工作展示了如何克服这些困难并使用 `PCLMULQDQ` 指令来加速英特尔平台上的
GHASH 的方法。

由于 GHASH 对每个分组只需要在 $upright(G F) ( 2^128 )$
上做一次加法和一次乘法，所以有人可能会认为，GCM
加解密过程中的大部分时间都花在了计数器模式的 AES 上。然而，由于 AES
硬件实现的改进，特别是 AES-NI
指令的流水线化，情况并非总是如此。在英特尔（于 2013 年推出）的 Haswell
处理器上，由于 GHASH 的额外开销，GCM
会比纯计数器模式慢三倍左右。然而，即将到来的 `PCLMULQDQ`
实现优化可能会使 GCM
只比纯计数器模式稍微昂贵一点点，这是人们所能期望的最好结果。

我们应该指出，目前已经有可能实现成本并不显著高于 AES
计数器模式的安全认证加密------这可以通过 OCB 这样的集成方案实现（见练习
9.17）。

]
== 案例研究：TLS 1.3 记录协议

传输层安全 (Transport Layer Security, TLS)
协议是迄今为止部署最广泛的安全协议。几乎所有的网上购物都受到 TLS
的保护。尽管 TLS
主要用于保护网络流量，但它其实是一个通用的协议，可以用来保护许多其他类型的流量，比如电子邮件、即时通信等等。

TLS 的原始版本由网景 (Netscape) 设计，它在当时被称作安全套接字层协议
(Secure Socket Layer protocol, SSL)。SSL 2.0 于 1994
年问世，用于保护网络电商流量。1995 年提出的 SSL 3.0 纠正了 SSLv2
的几个重大安全问题。例如，SSL 2.0 对密码和 MAC
使用相同的密钥。这是一种非常不好的做法，因为它会使对 MtE 和 EtM
的安全证明失效；与此同时，它还意味着，如果我们使用一个弱的密码密钥（比方说由于出口限制），那么
MAC 密钥也必须是弱的。SSL 2.0 只支持少量的算法，具体地说，它只支持基于
MD5 的 MAC。

此后，互联网工程任务组 (Internet Engineering Task Force, IETF)
创建了一个传输层安全工作组，目标是标准化一个类 SSL 协议。该工作组于 1999
年制定了 TLS 1.0 协议规范 [dierks1999rfc2246]。TLS 1.0 其实只是 SSL
3.0 的一个小升级，因此也常被称作 SSL 3.1。在此之后，TLS 又先后在 2006
年和 2008 年引入了若干小的更新，这将其升级到了 TLS 1.2 版本。TLS 1.2
由于其中存在的几个安全漏洞，于 2017 年被推翻，被一个更强的 TLS 1.3
取代。现在，TLS
已经变得无处不在，它被用于全世界的许多软件工程中。在本节中，我们主要关注
TLS 1.3 版本。

#note[
#strong[TLS 1.3 记录协议。]

抽象地讲，TLS 由两个部分组成。第一部分被称为 #strong[TLS 会话设置 (TLS
session
setup)]，它负责协商即将用于加密会话的密码套件，然后在浏览器和服务器之间建立一个共享秘密。第二部分被称为
#strong[TLS 记录协议 (TLS record
protocol)]，它使用上述共享秘密在双方之间安全地传输数据。TLS
会话设置会使用公钥密码学技术，我们会在第21章讨论这个部分。在本节中，我们主要关注
TLS 记录协议。

在 TLS 术语中，会话建立过程中所产生的共享秘密被称为#strong[主秘密
(master-secret)]。这个高熵的主秘密被用于推导出两个密钥 $k_(b arrow.r s)$
和 $k_(s arrow.r b)$。密钥 $k_(b arrow.r s)$
负责加密从浏览器到服务器的消息，而 $k_(s arrow.r b)$
则负责反方向的通信。TLS
使用主秘密和其他随机元作为种子来派生这两个密钥，这个密钥派生函数被称为
HKDF（见 8.10.5
小节），它能够派生出足够多的伪随机比特，用来构造这两个密钥。这一步骤由浏览器和服务器共同完成，因此，当协商结束时，双方都将持持有密钥
$k_(b arrow.r s)$ 和 $k_(s arrow.r b)$。

TLS 记录协议以记录形式发送数据，每条记录最长为 $2^14$
字节。如果一方需要传输超过 $2^14$
字节的数据，记录协议就会将数据分割成多个记录，每个的长度都不长于 $2^14$
字节。每一通信方都需要维护一个 $64$ 比特的#strong[写序列号 (write
sequence number)]，它的初始值是 $0$，每发送一条记录，它就会递增 $1$。

TLS 1.3 使用一个基于 nonce 的 AEAD 密码 $( E \, D )$
来加密所有记录。具体选择哪一个基于 nonce 的 AEAD 密码，需要由通信双方在
TLS 会话设置期间协商决定。AEAD 加密算法会被赋予以下参数：

- 密钥：$k_(b arrow.r s)$ 或
  $k_(s arrow.r b)$，取决于正在运行加密的是浏览器还是服务器。

- 明文数据：最长 $2^14$ 字节。

- 关联数据：空（长度为 $0$）。

- nonce（$8$ 字节或更长）：nonce 的计算方法是：(1) 在加密方的 $64$
  比特写序列号左侧填充 $0$，以达到预期的 nonce长度；(2)
  将这个填充后的序列号与一个随机序列（称为 `client_write_iv` 或
  `server_write_iv`，取决于谁正在加密）进行异或，该随机序列是在会话设置期间从主秘密中得到的，并且在会话期间是固定的。TLS
  1.3 本可以使用一个效果相同但更容易理解的方法：随机选择一个初始 nonce
  值，然后为每条记录依次递增。但 TLS 1.3
  所使用的方法相比来说更容易实现。

AEAD 密码会输出一条密文 $c$，它会被格式化成一条加密 TLS
记录，其格式如下：

#block[
]
其中，`type` 是一个 $1$
字节的记录类型（握手记录或应用数据记录），`version` 是一个历史遗留的 $2$
字节字段，总是会被置为 `0301`，`length` 是一个 $2$ 字节字段，表示 $c$
的长度，而 $c$
是密文本身。类型、版本和长度字段都以透明方式发送。请注意，nonce 不是加密
TLS 记录的一部分。接收方会自行计算 nonce。

为什么我们需要将 nonce 的初始值置为一个随机数，而不是简单地将其置为
$0$？原因在于，在网络协议中，通过 TLS
发送的第一个消息分组通常是一个固定的公共值。如果 nonce 被置为
$0$，那么第一条密文就是用 $c_0 arrow.l E ( k \, m_0 \, d \, 0 )$
计算得到的，而对手已经知道了 $m_0$ 和关联数据
$d$。这就意味着，对手可以针对密钥 $k$
进行#emph[时空权衡]的穷举搜索的攻击，后者将会在 18.7
节中讨论。这种攻击表明，依靠大量的预计算和足够的存储，攻击者能以不可忽略不计的优势迅速地从
$c_0$ 中恢复 $k$------对于 $128$
比特的密钥，这种攻击可能在不远的将来变得可行。将初始 nonce
随机化，就可以使 TLS “在未来也能”免受此类攻击。

当收到一条记录时，接收方运行 AEAD 解密算法来解密 $c$。如果解密的结果是
$sans(r e j e c t)$，接收方就会向对方发送一个 `bad_record_mac`
致命警报，然后关闭 TLS 会话。

]
#note[
#strong[长度字段。]

和早期版本的 TLS 一样，在 TLS 1.3
中，记录的长度是以透明方式发送的。一些基于流量分析的攻击会利用记录长度来推断关于记录内容的信息。比如说，如果一条加密
TLS
记录中包含了两张不同大小的图片其中的某一张，长度就会向窃听者泄露加密的是哪张图片。Chen
等人表明，加密记录的长度可以揭示用户提供给云应用程序的私人数据的大量信息
[chen2010side]。他们以一个在线报税系统作为例子。还有一些工作对许多其他系统发起了类似的攻击。由于尚无针对该问题的完整解决方案，它因此经常被大众忽视。

当加密一条 TLS
记录时，长度字段并不是关联数据的一部分，因此其完整性无法得到保护。原因在于，由于变长填充的存在，在加密算法终止之前，我们可能无法得知
$c$
的长度。因此，我们无法将长度作为加密算法的输入。但这并不影响安全性：一个安全的
AEAD 密码会拒绝一条长度字段被篡改的密文。

]
#note[
#strong[防止重放。]

攻击者可能会试图重放以前的记录，以促使接收方出现错误的举动。例如，攻击者可以简单地重放包含采购订单的记录，以试图让接收方重复处理同一张采购订单。TLS
使用 $64$ 比特的写序列号来拒绝这种重复的数据包。TLS
假定记录是按顺序传递的，这样，不需要记录中的任何额外信息，接收方也能对即将收到的序列号有一个正确的预期。重复或者失序的记录都会被丢弃，因为此时，AEAD
解密算法会以错误的 nonce 为输入，而这将导致它最终拒绝密文。

]
#note[
#strong[cookie 切割机攻击。]

TLS
提供了一个流式接口，在这种接口中，记录一准备好就会被发送出去。虽然对记录的重放、重排和流中的删除都会被
$64$
比特的序列号组织，但是对流中#emph[最后一条]记录的删除却没有任何防御措施。特别是，一个主动攻击者可以在一个会话的中途关闭网络连接，对另一个参与方来说，这看起来就像是对话正常结束了一样。这可能会导致一种被称为
#strong[cookie
切割机]的现实世界攻击。为了说明这种攻击是如何工作的，考虑一个受害网站和一个受害网络浏览器。受害浏览器访问了一个恶意网站，该网站会指示浏览器连接到
`victim.com`。假设受害网站的加密响应看起来是这样的：

`HTTP/1.1 302 Redirect` \
`Location: http://victim.com/path` \
`Set-Cookie: SID=[AuthenticationToken]; secure` \
`Content-Length: 0\r\n\r\n`

前两行表明了响应的类型。注意，第二行包含一个从浏览器请求中复制的“`path`”值。第三行设置了一个将被储存在浏览器上的
cookie。在这里，“`secure`”属性表明，这个 cookie 只能通过一个加密 TLS
会话被发送到 `victim.com`。第四行表示响应结束。

假设在最初的浏览器请求中，“`path`”值相当长，那么服务器的响应就会被切分到两个
TLS 帧中：

`frame 1:` `HTTP/1.1 302 Redirect` \
`Location: http://victim.com/path` \
`Set-Cookie: SID=[AuthenticationToken]`

`frame 2:` `; secure` \
`Content-Length: 0\r\n\r\n`

网络攻击者在发送第一帧后关闭了连接，因此第二帧永远不会到达浏览器。这导致浏览器将
cookie 标记为非安全的。现在，攻击者将浏览器引向 `victim.com` 的明文
(http) 版本，浏览器就会以明文方式发送 SID
cookie，攻击者就可以轻易地获取到它。

实际上，对手能够让浏览器收到并不是由服务器发出的消息：服务器发送了两个帧，但浏览器只收到了其中的一个，并将其作为有效消息接受。尽管每一帧都用上了适当的认证加密，但这种攻击仍然可能发生。

TLS 假设应用层会防御这种攻击。特别是，服务器响应当以一个形如 `\r\n\r\n`
的消息结束标志 (end-of-message, EOM) 来标记结束。浏览器在看到 EOM
之前不应当处理传入的消息。但是在实践中，浏览器总是会尝试一收到报头就开始处理请求，这就会导致上述漏洞。每个使用
TLS 的应用程序都必须意识到这个问题，并使用 EOM 或类似的机制来防御它。

]
== 案例研究：针对 SSH 中非原子性解密的一种攻击

SSH（安全
shell）是一种流行的命令行工具，用于与远程主机安全地交换信息。SSH
旨在取代（不安全的）UNIX 工具，比如 telnet、rlogin、rsh 和
rcp。在本节中，我们将描述 SSH
中所使用的一个旧密码套件的一个诱人的漏洞。这个漏洞是一个绝佳的例子，它能够说明，当解密不是原子性的时候，即当解密算法在验证完整条记录的完整性之前就开始释放解密记录的片段时，会出现什么问题。

首先，我们介绍一下历史。第一个版本的 SSH 被称为 SSHv1，它于 1995
年推出。不久之后，有人指出 SSHv1 存在严重的设计缺陷。

- 最显著的问题是，SSHv1 会计算明文的循环冗余校验 (Cyclic Redundancy
  Check,
  CRC)，并将产生的校验和明文附加到密文后，以此来提供数据完整性。CRC
  是一种简单的无密钥线性函数------所以，这不仅直接泄露了关于明文的信息，还使得破坏完整性变得相当容易。

- 另一个问题是对 CBC 模式加密的不正确使用。SSHv1 总是将 CBC 初始值 (IV)
  置为 $0$。因此，当两个 SSHv1
  数据包含有相同的前缀时，攻击者就能立即认识到这一点。回顾一下，为了确保
  CPA 安全性，IV 必须是随机选出的。

- 还有一个问题，在 SSHv1
  中，同一个加密密钥会被用于两个方向的加密（即用户到服务器和服务器到用户）。

为了纠正这些问题，一个修订后的不兼容协议 SSHv2 于 1996 年被发布出来。在
SSHv2 中，会话设置的结果是两个密钥：用于加密用户到服务器数据的
$k_(u arrow.r s)$，以及用于加密相反方向数据的
$k_(s arrow.r u)$。这里，我们只关注 SSHv2
是如何利用这些密钥进行消息传输的。

#fig("fig:9-3")[
一个 SSHv2 数据包
]
#note[
#strong[SSHv2 加密。]

下面，我们考察 SSHv2 中所使用的一个旧密码套件。SSHv2 使用先加密后 MAC
范式（见练习 9.10）来将一个 CPA 安全的密码和一个安全的 MAC
结合起来，以试图构建一个安全的 AEAD 密码。具体来说，SSHv2
加密工作如下（另见图 9.3）：

+ #strong[填充。]用#emph[随机]字节填充明文，使明文：
  $ mono("plaintext") := mono("packet-length") #h(0em) bar.v.double #h(0em) mono("pad-length") #h(0em) bar.v.double #h(0em) mono("message") #h(0em) bar.v.double #h(0em) mono("pad") $
  的总长度等于密文分组长度的整数倍（对于 AES 则为 $16$
  字节）。`pad-length` 可以是 $4$ 字节到 $255$
  字节之间的任何值。`packet-length`
  字段衡量的是数据包的长度，以字节为单位，不包括完整性标签或
  `packet-length` 字段本身。

+ #strong[加密。]使用随机 CBC 模式下的 AES 对图 9.3
  中的灰色区域进行加密，视加密方的身份，使用 $k_(u arrow.r s)$ 或者
  $k_(s arrow.r u)$。SSHv2 使用练习 5.13 中描述的随机化 CBC
  模式加密的缺陷版本。

+ #strong[MAC。]在一个 `sequence-number` 和图 9.3
  中粗框内的明文数据上计算 MAC。这里，`sequence-number` 是一个 $32$
  比特的序列号，它在第一个数据包中被初始化为 $0$，并在每个数据包后递增
  $1$。SSHv2 可以选用许多 MAC 算法，但必须至少支持 HMAC-SHA1-160。

当收到一个加密的数据包时，解密算法的工作原理如下：首先，它使用
$k_(u arrow.r s)$ 或 $k_(s arrow.r u)$ 解密 `packet-``length`
字段。接下来，它再从网络上读取与该字段值等长的数据包，再加上完整性标签所需的额外字节。然后，它解密密文的其他部分，并验证完整性标签的有效性。如果标签是有效的，它就移除填充并返回明文消息。

尽管 SSH 使用的先加密后 MAC 范式通常是不安全的，但我们会在练习 9.10
中表明，对于某些密码和 MAC 的组合，包括 SSHv2 中所要求的组合，先加密后
MAC 确实能够提供认证加密。

]
#note[
#strong[加密长度以隐藏 SSH 的边界。]

SSHv2 的一个有趣的方面在于，它的加密算法也会加密 `packet-length`
字段，如图 9.3 所示。这样做的动机是为了确保，如果将一系列加密 SSH
数据包作为字节流在不安全的网络上传输，那么窃听者应该无法确定发送的数据包的数量，或者它们的长度。这是为了挫败某些试图从明文长度推断其中所包含的信息的流量分析攻击。

在连续的加密消息之间隐藏消息边界超出了认证加密的要求范围。事实上，许多安全的
AEAD 模式都不能提供这种水平的机密性。例如，TLS 1.0
会将每条记录的长度以明文形式发送，这让连续的加密记录之间的边界很容易被发现。Boldyreva，Degabriele，Paterson
和 Stam
定义了一种能够确保边界隐藏的强化认证加密，并且提出了一些满足该定义的构造
[boldyreva2012security]。

]
#note[
#strong[针对非原子性解密的攻击。]

注意到，CBC 解密分为两步进行：首先解密 $32$ 比特的 `packet-length`
字段，并依此决定再从网络中读取多少字节。接下来，解密 CBC
密文的其余部分。

一般来说，AEAD
密码的设计并没有考虑这种使用方法：在整个密文解密过程完成之前，明文数据不应该被使用；然而在
SSHv2 中，在完整性被验证之前，长度字段已经被解密和使用了。

可以用它来攻击 SSHv2
吗？一种优雅的攻击揭示了如何利用这种非原子性解密来完全破坏机密性
[albrecht2009plaintext]。下面，我们只关注整体的想法，忽略具体的实现细节。假设一个攻击者截获了一个
$16$ 字节的密文分组 $c$，并且想要知道 $c$ 解密后的前 $4$
字节。它通过下面这种滥用解密过程的方式来实现这一目的：首先，它将密文分组
$c$
发送给服务器，#emph[就好像]它是一个新的加密数据包的第一个分组一样。服务器会解密
$c$，并将前四个字节解释为长度字段
$ell$。现在，在检查完整性标签之前，服务器期望先从网络上读取 $ell$
字节的数据。攻击者可以慢慢地向服务器发送任意的字节，一次一个，并在每个字节后都等待一段时间，看看服务器是否给出了响应。一旦服务器读取了
$ell$
个字节，它就会尝试验证它所收到的字节的完整性标签，这很可能会导致服务器发回一条报错消息。因此，一旦读取了
$ell$ 个字节，攻击者就能收到一条报错消息。这就等于告诉了攻击者 $ell$
的值，而这就是它想要的。

在实践中，发动这样的攻击可能会面临很多复杂的问题。然而，它仍然能够表明，在验证完整性之前使用解密数据（在本例中为长度字段）是极其危险的。如上所述，读者可以参考
[boldyreva2012security] 了解安全隐藏数据包长度的加密方法。

]
#note[
#strong[一种巧妙的 SSH 流量分析攻击。]

SSHv2 会为用户的每次击键发送一个网络数据包。这就带来了
[song2001timing]
中报告的一种有趣的流量分析攻击。假设一个网络窃听者知道用户正在他或她的键盘上输入口令。通过测量连续数据包之间的时间差，窃听者就能获得连续击键的计时信息。这就暴露了关于用户口令的信息：连续击键之间较长的时间差就能够暴露相关按键在键盘上的位置信息。作者表明，这种信息可以大大加快离线口令字典攻击的速度。更糟糕的是，口令数据包很容易被甄别出来，因为应用程序通常会在输入口令时关闭回声，这样，口令数据包就不会从服务器产生回声数据包。

一些 SSH
实现通过注入随机定时的“假”消息来防御这个问题，它能使流量分析更加困难。当消息的第一个字节被置为
`SSH_MSG_IGNORE`
时，该消息就是一条假消息，它会被接收方忽略掉。由于加密，窃听者是无法区分假记录和真实记录的。

]
== 案例研究：802.11b WEP，一个千疮百孔的系统

于 1999 年获批的 IEEE 802.11b 标准为短距离无线通信 (WiFi)
提供了一个协议。其安全性由 802.11b 数据帧封装的有线等效加密 (Wired
Equivalent Privacy, WEP) 协议提供。WEP
的设计目标是提供能够媲美有线网络的数据隐私性。然而，WEP
在这方面彻头彻尾地失败了，并且它为我们提供了一个极好的案例，展示了一个孱弱的设计是如何导致灾难性的后果的。

当启用 WEP 时，无线网络中的所有成员都会共享一个长期密钥 $k$。该标准支持
$40$ 或 $128$ 比特密钥。$40$
比特的版本符合标准起草时美国的出口限制。我们将使用以下符号来描述 WEP：

- WEP 加密使用 RC4 流密码。我们用 $upright(R C 4) ( s )$
  表示当给定种子 $s$ 时，RC4 所产生的伪随机序列。

- 我们用 $C R C ( m )$ 表示消息 $m in { 0 \, 1 }^(*)$ 的 $32$ 比特 CRC
  校验和。CRC 的实现细节与我们这里的讨论无关，读者只需将 CRC
  视为从任意比特序列映射到 ${ 0 \, 1 }^32$ 的某个特定函数。

令 $m$ 是一个 802.11b 明文帧。$m$ 的前几个比特编码了 $m$
的长度。为了加密一个 802.11b 帧 $m$，发送者选择一个 $24$ 比特的
IV，并计算：
$  & c arrow.l ( m thin bar.v.double thin upright(C R C) ( m ) ) xor upright(R C 4) ( upright(I V) thin bar.v.double thin k )\
 & c_(upright(f u l l)) arrow.l ( upright(I V) \, thin c ) $ WEP
的加密过程如图 9.4 所示。接收者首先计算
$c xor upright(R C 4) ( upright(I V) thin bar.v.double thin k )$
来解密得到数对 $( m \, s )$。如果
$s = upright(C R C) ( m )$，接收方就接受该帧，否则就拒绝它。

#note[
#strong[攻击 1：IV 碰撞。]

WEP 的设计者明白，流密码的密钥不应该被重复使用。因此，他们使用一个 $24$
比特的 IV 来派生出每一帧的密钥
$k_(upright(f)) := upright(I V) thin bar.v.double thin k$。然而，该标准并没有规定如何选择
IV，而许多实现都做得不够好。我们说，每当一个无线基站碰巧发送了两个帧，例如第
$i$ 帧和第 $j$ 帧，而它们都是由相同的 IV 加密得到的，IV
碰撞就会发生。由于 IV 是以透明方式发送的，所以窃听者很容易发现 IV
碰撞。此外，一旦 IV 碰撞发生，攻击者就可以使用 3.3.1
小节中讨论的两次性密码本攻击来解密 $i$ 和 $j$ 这两个帧。

那么，IV
碰撞发生的概率到底有多大？根据生日悖论，如果为每一帧选择一个随机
IV，那么预期每隔 $sqrt(2^24) = 2^12 = 4096$ 帧，就会发生一次 IV
碰撞。由于每帧最长是 $1156$ 字节，那么平均每传输大约 4 MB
的数据，就会发生一次碰撞。

除此之外，我们也可以使用一个计数器来生成 IV。该实现会在发送 $2^24$
帧后耗尽整个 IV
空间，对于一个满负荷工作的无线接入点来说，这只需要大约一天时间。更糟糕的是，一些使用计数器方法的无线网卡在开机时会将计数器重置为
$0$。因此，这些网卡会经常重复使用较小的
IV，而这会让流量极易遭受两次性密码本攻击。

]
#fig("fig:9-4")[
WEP 加密
]
#note[
#strong[攻击 2：相关密钥。]

对 WEP 加密的一种更具破坏性的攻击来自对相关 RC4
密钥的使用。在第3章中，我们曾经解释，必须为每条加密消息选择一个新的、#emph[随机的]流密码密钥。然而，WEP
所使用的密钥
$1 thin bar.v.double thin k$，$2 thin bar.v.double thin k$，$dots.h$
都是密切相关的------它们都有相同的后缀 $k$。RC4
从来就不是为这种目的而设计的，事实上，它在这些情况下是完全不安全的。Fluhrer、Mantin
和 Shamir 表明，在发送了大约一百万个 WEP
帧后，窃听者就可以恢复整个长期密钥 $k$
[fluhrer2001weaknesses]。该攻击由 Stubblefield、Ioannidis 和 Rubin
实现 [stubblefield2004key]，现在可被用于各种黑客工具，如
#smallcaps[WepCrack] 和 #smallcaps[AirSnort]。

应该使用一个 PRF 来生成每个帧的帧密钥，比如说将第 $i$ 帧的密钥设置为
$k_i := F ( k \, upright(I V) )$------所产生的密钥和随机独立的密钥是无法区分的。当然，虽然这种方法确实可以防止相关密钥问题，但无法解决上面讨论的
IV 碰撞问题，以及接下来讨论的可塑性问题。

]
#note[
#strong[攻击 3：易被控制性。]

回顾一下，WEP 试图使用 CRC 校验来为认证加密提供完整性。在某种意义上，WEP
使用的是先 MAC 后加密的方法，但它使用的是 CRC，而不是
MAC。我们表明，尽管包含加密步骤，但这种构造其实完全无法提供密文完整性。

针对它的攻击利用了 CRC 的线性特性。也就是说，对于某条消息 $m$，给定
$upright(C R C) ( m )$，我们很容易为任何的 $Delta$ 计算出
$upright(C R C) ( m xor delta )$。更确切地说，存在一个公共函数
$L$，对于任何的 $m$ 和 $Delta in { 0 \, 1 }^ell$，我们都有：
$ upright(C R C) ( m xor Delta ) = upright(C R C) ( m ) xor L ( Delta ) $
这一属性使攻击者可以对 WEP 密文进行任意的修改，而不会被接收方发现。令
$c$ 是一条 WEP 密文，即：
$ c = ( m \, upright(C R C) ( m ) ) xor upright(R C 4) ( upright(I V) thin bar.v.double thin k ) $
因此，$c'$ 可以完全无误地被解密为 $m xor Delta$。我们可以发现，给定对
$m$ 的加密，攻击者就可以为它所选择的任何一个 $Delta$ 创建一个对
$m xor Delta$ 的有效加密。我们已经在 3.3.2
小节解释过，这很有可能会导致严重的攻击。

]
#note[
#strong[攻击4：选择的密码文本攻击。]

该协议还容易受到一种被称为#strong[断续攻击
(chop-chop)]的选择密文攻击，这种攻击可以让攻击者解密由其选择的加密帧。我们会在练习
9.5 中描述这种攻击的一个简单版本。

]
#note[
#strong[攻击5: 拒绝服务。]

我们简单提一下，802.11b 曾遭受过许多严重的拒绝服务 (Denial of Service,
DoS) 攻击。比如说，在 802.11b
中，一旦客户端结束了网络调用，无线客户端就会向无线基站发送一条“断联”的消息。这是为了让无线基站能够释放分配给该客户端的内存资源。不幸的是，“断联”信息不会经过任何认证，也就是说，任何人都可以代表其他人发送断联消息。一旦断联，受害者将需要几秒钟才能和基站重新建立连接。因此，只要每隔几秒钟就向基站发送一次“断联”消息，攻击者就可以阻止任何由其选定的计算机连接到无线网络中。一些
802.11b 工具，比如 `Void11`，就实现了这种攻击。

]
#note[
#strong[802.11i。]

在 802.11b WEP 协议失败后，一个名为 802.11i 的新标准在 2004
年得到批准。802.11i 使用一种称作 CCM 的先加密后 MAC
模式来提供认证加密。具体地说，CCM 使用（原生）CBC-MAC 进行
MAC，并使用计数器模式进行加密。802.11i 使用 AES 作为底层的 PRF
来实现这两者。后来，CCM 被 NIST 采纳为联邦标准 [dworkin2004sp]。

]
== 案例研究：IPsec

IPsec 协议能够为互联网 IP 数据包提供机密性和完整性保证。该协议最初于
1998 年发布，随后在 2005 年进行了更新。IPsec
协议由许多子协议组成，但它们与我们这里的讨论无关。在本节中，我们将重点讨论最常用的
IPsec 协议，即隧道模式下的#strong[封装安全载荷 (encapsulated security
payload, ESP)]。

虚拟专用网 (virtual private network, VPN) 是 IPsec 的一个重要应用。VPN
让两个分支机构能够借由公网信道进行安全通信，如图 9.5
所示。在图示的例子中，来自机器 $1$，$2$，$3$ 的数据包会在西侧的网关被
IPsec
加密，然后在公共信道上传输。东侧网关会解密每个接收到的数据包，并将其转发到位于东侧分支内部的目的地址，即
$4$，$5$，$6$
中的某一个。我们可以注意到，所有从西侧发送到东侧的数据包都使用相同的密钥
$k_(w arrow.r e)$
加密。从东侧发往西侧的数据包也与此类似，只是会使用另一个密钥
$k_(e arrow.r w)$。我们使用这个 VPN 的案例作为一个理解 IPsec 的例子。

#fig("fig:9-5")[
东部和西部办公室分支机构之间的虚拟专用网
]
想要理解 IPsec，读者可能首先需要对 IP
协议有一个最基本的了解。这里，我们主要关注目前部署最广泛的 IP 版本 4
(IPv4)。图 9.6 的左侧展示了一个
IPv4（明文）数据包。这个数据包包含一个包头和一个载荷。包头中包含了一大堆字段，但只有几个与我们的讨论有关：

- 前 $4$ 比特表示#strong[版本号]，对于 IPv4，版本号被置为 $4$。

- $2$
  字节的#strong[数据包长度]字段揭示了整个数据包（包括包头）的字节长度。

- $1$ 字节的#strong[协议]字段描述了数据包的载荷，例如，协议 $= 6$
  表示一个 TCP 载荷。

- $2$
  字节的#strong[报头校验和]字段包含对所有报头字节的校验和（不包括校验和字段自身）。该校验和用于检测包头中的随机传输错误。校验和无效的数据包会被接收方丢弃。任何人都可以计算校验和，因此无法针对攻击者提供完整性。事实上，当数据包在路由器之间传输时，路由器经常会改变包头中字段的值，并重新计算校验和。

- #strong[源 IP] 和#strong[目的 IP] 字段表示数据包的源地址和目的地址。

- #strong[载荷]字段包含数据包内容，长度可变。

#note[
#strong[IPsec 封装安全载荷 (ESP)。]

图 9.6 的右侧展示了在隧道模式下用 ESP
加密一个数据包的结果。我们先描述加密数据包中的各个字段，再描述加密过程。

]
#fig("fig:9-6")[
明文 IPv4 数据包和 IPsec ESP 数据包
]
#note[
#strong[IPsec 密钥管理------SPI 字段。]

每个 ESP 端点都会维护一个#strong[安全关联数据库 (security association
database, SAD)]。SAD 中的记录被称为#strong[安全关联 (security
association, SA)]，由一个被称为#strong[安全参数索引 (security parameters
index, SPI)] 的 $32$ 比特标识符唯一识别。SAD 记录（即
SA）中包含许多与连接相关的参数，比如 ESP 加密算法（例如 3DES-CBC 或
AES-CBC），ESP 密钥（比如 $k_(w arrow.r e)$ 或者 $k_(e arrow.r w)$），源
IP 地址和目的 IP 地址，SPI，以及各种密钥交换参数。

当东侧分支网关发送数据包时，它使用数据包的目的 IP
地址和其他参数在其安全关联数据库 (SAD) 中选择一条安全关联
(SA)。网关将所选的 SA 的 $32$ 比特 SPI 嵌入到数据包头中，并使用 SA
中指定的密钥加密数据包。当数据包到达目的地址时，接收方使用以下算法在其
SAD 中找到一个合适的 SA：

+ 首先，寻找一个与收到的 (SPI，目的地址，源地址) 相匹配的 SA；

+ 如果没有找到匹配，接收方根据 (SPI，目的地址) 寻找匹配；

+ 否则，只根据 SPI 寻找匹配。

如果收到的数据包不存在 SA，则丢弃该数据包。否则，网关使用所选中的 SA
中指定的密密钥解密数据包。在大多数情况下，SA
只用于在一个方向上传输数据包，比如说从东到西。东西侧之间的双向 TCP
连接需要使用两个
SA------一个用于从东到西的数据包，另一个用于从西到东的数据包。一般来说，一个
ESP 端点会为每个对等实体维护两条 SAD 记录。

对特定主机来说，SAD
是半手动管理的。其中一些参数由人工管理，而另一些则由通信主机之间协商得到。具体地说，SA
密钥可以在两个端点上手动设置，也可以使用称为 IKE 的 IPsec
密钥交换协议进行协商 [kaufman2014internet]。在本节中，我们不会讨论 SAD
的管理。

]
#note[
#strong[ESP防重放------序列号字段。]

序列号让接收方能够检测并丢弃重复的数据包。重复可能是由网络错误造成的，也可能是由攻击者故意重放旧数据包造成的。每个
ESP
端点都会为每条安全关联维护一个#strong[序列号]。在默认情况下，序列号的长度为
$64$ 比特（称为扩展序列号），而旧版的 ESP 则使用较短的 $32$
比特序列号。序列号在创建安全关联时被初始化为
$0$，然后，每当使用安全协议发送一个新数据包时，就会被递增 $1$。整个 $64$
比特都会被包含在 MAC 的计算中。然而，只有 $32$ 个最小有效比特会被包含在
ESP 数据包头中。换言之，ESP 端点维护一个 $64$ 比特的计数器，其中 $32$ 个
MSB 在数据包头中是隐式的，而 $32$ 个 LSB 在包头中是显式的。

在我们讨论序列号时，我们假定，对于每条安全关联，最多都只有一台主机在发送数据包。因此，对于一条特定的
SA，不存在两个主机发送相同序列号的数据包的危险。请注意，多个主机可以为某一个特定的
SA 接收数据包，就像在组播的情况下一样。我们只是不允许多个主机使用一个 SA
发送数据包。

对于一条特定的 SA，接收方必须丢弃任何包含已经出现在之前的数据包中的 $32$
比特序列号的那些数据包。由于数据包可能不按顺序到达，接收方在验证序列号的单一性时，需要付出一些努力。RFC
4303 建议接收方维护一个大小为 $32$ 的窗口（比如比特向量）。窗口的
“右”侧代表在该 SA
上收到的最高的、经过验证的序列号值。如果一个新数据包中的序列号低于窗口的“左”侧边界，就将其丢弃。当收到的数据包落在窗口内，就将其与窗口内的所有数据包进行比对，如果其数据包已经出现在了窗口中，就将其丢弃。每当收到一个序列号高于当前窗口“右”侧的有效数据包，就右移窗口。这样，即使丢失了一长串数据包，接收方也能从中恢复状态。

如果连续丢失了超过 $2^32$ 个数据包，发送方和接收方的 $64$
比特序列号就会失去同步------两者的隐式 $32$ MSB
将会不同。因此，所有此后的数据包都将因为 MAC
验证失败而被拒绝。这就解释了为什么 ESP 的设计者选择只在数据包头中包含
$32$ 比特------连续丢失掉 $2^32$
个数据包是基本不可能的。但如果继续减少比特数（比如 $16$
比特），就会大大增加通信失败的可能性。

]
#note[
#strong[填充及下一包头字段。]

ESP
会附加一个填充字段，以确保待加密数据的长度是所选加密算法的分组长度的整数倍（例如，对于
AES-CBC 来说，是 $16$ 字节的整数倍）。它还能确保产生的密文长度是 $4$
字节的整数倍。填充的长度可以是 $0$ 到 $255$ 字节之间的任何值。此外，ESP
还会添加一个额外的填充长度字节，用于表明之前的填充字节数。最后，ESP
会添加一个下一包头 (`next-hdr`)
字段，用于指示载荷类型。在大多数情况下，载荷类型都是 IPv4
数据包，在这种情况下，`next-hdr`=$4$。

ESP 还支持一种可选服务，称为#strong[流量机密性 (traffic flow
confidentiality,
TFC)]，其中，发送方可以尝试隐藏明文数据包的长度。为了做到这一点，发送方可以在填充之前向载荷中添加假的（未指定的）字节。TFC
填充的长度是任意的。明文 IP 包头中的数据包长度字段能够揭示 TFC
填充的起点。TFC 填充会在解密后被移除。

ESP还支持使用“假”数据包来预防流量分析。其目的是防止观察者分辨出发送方传输数据的时机。比如说，我们可以指示发送方每隔一毫秒发送一个数据包，无论它是否真的有数据要发送。当没有数据时，发送方就会发送一个“假”数据包，它可以用
`next-hdr`=$59$ 来识别。由于 `next-hdr`
字段是加密的，观察者就无法分辨数据包是真的还是假的。尽管如此，当到达目的地址后，所有的假数据包都会在解密后被立即丢弃。

]
#note[
#strong[加密过程。]

ESP 通过四个步骤实现先加密后 MAC 方法。我们依次讨论每个步骤：

+ #strong[填充。]填充，以及可选的 TFC 填充和下一包头字段，会被附加到明文
  IP 数据包中。

+ #strong[加密。]图 9.6 中的灰色区域会被 SA 中指定的算法和密钥加密。ESP
  支持各种加密算法，但至少需要支持 3DES-CBC、AES-CBC 和 AES
  计数器模式。对于 CBC 模式，IV
  会被附加在加密载荷之前，并以明文方式发送。加密算法可以设置为
  NULL，数据包在这种情况下不会被加密。这在只需要 ESP
  提供完整性，而不需要机密性时使用。

+ #strong[MAC。]使用 SA
  中指定的算法和密钥计算完整性标签。该完整性标签覆盖以下数据：
  $ upright(S P I) #h(0em) bar.v.double #h(0em) upright("64 比特序列号") #h(0em) bar.v.double #h(0em) upright("密文") $
  其中的密文是第 $2$ 步的结果。请注意，尽管数据包中只嵌入了序列号的 $32$
  个比特，但标签仍然是基于 $64$
  比特序列号计算的。由此产生的标签被放置在密文之后的完整性标签字段中。ESP
  支持各种 MAC 算法，但至少需要支持 HMAC-SHA1-96、HMAC-MD5-96 和
  AES-XCBC-MAC-96（XCBC-MAC 是 CMAC
  的一个变体）。完整性标签字段是可选的，如果加密算法已经能够提供认证加密（比如
  GCM），也可以省略它。

+ #strong[封装。]最后，将 IPv4 包头添加到前面，得到一个 ESP 数据包，如图
  9.6 的右侧所示。IPv4 包头中的协议字段会被置为 $50$，表示 ESP 载荷。

解密也遵循类似的过程。接收方首先会检查 $32$
比特序列号。如果数值重复或超出允许的窗口范围，就丢弃该数据包。接下来，接收方检查标签字段，如果
MAC
验证失败，则拒绝该数据包。然后解密数据包并移除填充。如果该数据包是一个“假”数据包（即
`next-hdr`=$59$），也丢弃该数据包。最后，重建明文数据包，并将其发送到目的地址。请注意，原则上，序列号字段也是可以被加密的。ESP
的设计者选择以明文方式发送该字段，以缩短拒绝重复数据包的时间。

]
#note[
#strong[安全性。]

IP数据包可以以任何顺序到达，被重放，甚至被篡改。依靠先加密后 MAC
范式和序列号机制，ESP
能够确保接收方看到的数据流与发送方传输的数据流是完全相同的。困扰 ESP
的一个问题是，如何在不进行完整性检查的情况下提供 CPA 安全加密。RFC 4303
指出：

ESP 允许只加密的
SA，因为这可以提供相当优异的性能，并且仍能提供充分的安全性，比如，当上层能够独立提供认证/完整性保护时。

然而，依靠更高的应用层来提供完整性保证是相当危险的。在发送端，应用层会在将数据传递给
IP 层之前对其进行处理。因此，这事实上等于是实现了一个先 MAC
后加密范式，而从理论上看，我们已经知道，它可能是不安全的。更重要的是，在实践中，假定上层会保护整个
IP 数据包是很危险的。比如说，像 SSL
这样的上层完全可以只提供完整性而不进行任何加密。将仅有加密的 ESP
和仅有完整性保护的 SSL 结合起来将是完全不安全的，因为 SSL
层不会为加密的包头提供完整性保护。因此，攻击者就能够篡改加密数据包中的目的
IP 字段。这样，接收方的 IPsec
网关就会解密数据包，并将结果转发到非预期的目的地址，从而导致严重的隐私泄露。[bellovin1996problem;
paterson2006cryptography] 讨论了ESP
纯加密模式的这种隐患，以及其他的一些风险。

然而，我们注意到，当所使用的密码能够提供认证加密（比如 GCM
模式）时，使用没有完整性检查的加密也是完全可以的，因为密码已经提供了认证加密。

]
== 一个有趣的应用：隐私信息检索

待写。

== 笔记

对文献的引用有待补充。

== 练习

#exer("9.1")[

]
#exer("9.2")[

]
#exer("9.3")[

]
#exer("9.4")[

]
#exer("9.5")[

]
#exer("9.6")[

]
#exer("9.7")[

]
#exer("9.8")[

]
#exer("9.9")[

]
#exer("9.10")[

]
#exer("9.11")[

]
#exer("9.12")[

]
#exer("9.13")[

]
#exer("9.14")[

]
#exer("9.15")[

]
#exer("9.16")[

]
#exer("9.17")[

]
#exer("9.18")[

]
#exer("9.19")[

]
