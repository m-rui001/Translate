#import "style.typ": *
// 由原书 PDF 分块翻译整理

= 公钥工具

== 公钥工具

我们开始讨论公钥密码学，首先介绍本书余下部分将用到的几个基本工具。这些工具的主要应用将在接下来几章中显现，我们将用它们实现公钥加密、数字签名和密钥交换。由于本章会用到一些基本的代数和数论知识，建议读者先大致浏览一遍附录 A。

我们从一个简单的玩具问题开始：在两方之间生成共享密钥，使得被动窃听的对手无法有效地猜出他们的共享密钥。对手可以监听网络流量，但不能在传输途中修改消息，也不能注入自己的消息。在后面的一章中，我们将发展出在主动攻击者（可能篡改网络流量）存在的情况下进行密钥交换所需的完整机制。

一开始我们要强调，仅抵抗窃听的安全性对于现实世界的应用通常是不够的，因为能够监听网络流量的攻击者往往也能篡改网络流量；尽管如此，这个玩具窃听模型是引入新的公钥工具的一个好方式。

== 一个玩具问题：匿名密钥交换

两个从未谋面的用户 Alice 和 Bob 在电话上交谈。他们担心有窃听者在监听他们的对话，因此希望对会话进行加密。由于 Alice 和 Bob 从未谋面，他们没有可用于加密会话的共享密钥。因此，他们的初始目标是生成一个对手不知道的共享秘密。之后他们可以将这个秘密用作安全通信的会话密钥。为此，Alice 和 Bob 执行一个协议，轮流相互发送消息。窃听对手可以听到所有这些消息，但不能修改它们或注入自己的消息。在协议结束时，Alice 和 Bob 应当拥有一个对手不知道的秘密。协议本身并不向 Alice 保证她真的在与 Bob 交谈，也不向 Bob 保证他在与 Alice 交谈——在这个意义上，该协议是“匿名的”。

更精确地说，我们将 Alice 和 Bob 建模为相互通信的机器。密钥交换协议 $P$ 是一对概率机器 $(A, B)$，它们轮流相互发送消息。在协议结束时，当两台机器都终止时，它们都得到相同的值 $k$。协议的转录（transcript）$T_P$ 是双方在一次协议执行中交换的消息序列。由于 $A$ 和 $B$ 是概率机器，每次运行协议都会得到不同的转录。形式上，协议 $P$ 的转录 $T_P$ 是一个随机变量，它是 $A$ 和 $B$ 生成的随机比特的函数。窃听对手 $A$ 看到整个转录 $T_P$，其目标是找出秘密 $k$。我们用以下攻击游戏来定义密钥交换协议的安全性。

#game("10.1", title: "匿名密钥交换" )[对于密钥交换协议 $P = (A, B)$ 和给定的对手 $A$，攻击游戏运行如下：

- 挑战者在 $A$ 和 $B$ 之间运行协议，生成共享密钥 $k$ 和转录 $T_P$。它将 $T_P$ 交给 $A$。
- $A$ 输出对 $k$ 的猜测 $hat(k)$。

我们将 $A$ 的优势记为 $upright(upright("AnonKEadv"))[A, P]$，定义为 $hat(k) = k$ 的概率。]

#defn("10.1")[我们称一个匿名密钥交换协议 $P$ 是抵抗窃听者安全的，如果对于所有有效对手 $A$，量 $upright(upright("AnonKEadv"))[A, P]$ 都可忽略不计。]

这个安全性定义极其薄弱，原因有三。第一，我们假设对手无法篡改消息。第二，我们只保证对手不能完整猜出 $k$。这并不排除对手能够猜出（比如说）$k$ 的一半比特的可能性。如果我们要将 $k$ 用作秘密会话密钥，我们真正想要的性质是 $k$ 与一个真正随机的密钥不可区分。第三，协议不提供对参与者身份的任何保证。我们将在第 21 章中加强定义 10.1 以满足这些更强的要求。

鉴于我们在第 1 部分中开发的所有工具，一个自然的问题是：匿名密钥交换能否用任意安全的对称密码来实现？答案是肯定的，正如我们在 10.8 节中所展示的，这是可以做到的，但得到的协议效率极低。要开发高效的协议，我们必须先引入几个新工具。

== 单向陷门函数

在本节中，我们介绍一个工具，它将使我们能够构建高效且安全的密钥交换协议。

在 8.11 节中，我们介绍了单向函数（one-way function）的概念。这是一个函数 $F : X arrow.r Y$，它易于计算，但难以求逆。正如我们在 8.11 节中看到的，存在许多很可能是单向的高效函数。然而，单向函数对我们的目的来说还不够。我们需要具有一种称为陷门（trapdoor）的特殊性质的单向函数。陷门是一个秘密，它允许人们高效地对函数求逆；然而，在不知道陷门的情况下，该函数仍然难以求逆。

让我们把这个概念说得更精确一些。

#defn("10.2", title: "陷门函数方案" )[设 $X$ 和 $Y$ 为有限集。定义在 $(X, Y)$ 上的陷门函数方案 $T$ 是一个由三个算法组成的三元组 $(G, F, I)$，其中

- $G$ 是一个概率密钥生成算法，调用方式为 $(upright("pk"), upright("sk")) arrow.l.r G()$，其中 $upright("pk")$ 称为公钥，$upright("sk")$ 称为私钥（秘密密钥）。
- $F$ 是一个确定性算法，调用方式为 $y arrow.l F(upright("pk"), x)$，其中 $upright("pk")$ 是公钥（由 $G$ 输出），$x$ 属于 $X$。输出 $y$ 是 $Y$ 中的元素。
- $I$ 是一个确定性算法，调用方式为 $x arrow.l I(upright("sk"), y)$，其中 $upright("sk")$ 是私钥（由 $G$ 输出），$y$ 属于 $Y$。输出 $x$ 是 $X$ 中的元素。

此外，还应满足如下正确性性质：对于 $G()$ 的所有可能输出 $(upright("pk"), upright("sk"))$ 以及所有 $x in X$，有 $I(upright("sk"), F(upright("pk"), x)) = x$。]

注意，对于每个 $upright("pk")$，函数 $F(upright("pk"), dot)$ 是一个从 $X$ 到 $Y$ 的函数。正确性性质表明 $upright("sk")$ 是对该函数求逆的陷门；注意这个性质也蕴含函数 $F(upright("pk"), dot)$ 是单射的。注意，我们并不要求 $F(upright("pk"), dot)$ 将 $X$ 映满 $Y$。也就是说，可能存在 $Y$ 中的元素 $y$ 在 $F(upright("pk"), dot)$ 下没有任何原像。对于这样的 $y$，我们对算法 $I$ 不做任何要求——它可以返回某个任意的元素 $x in X$（在这种情况下可以考虑返回一个特殊的拒绝符号，但不这样做会使事情稍微简化一些）。在 $X = Y$ 的特殊情况下，$F(upright("pk"), dot)$ 不仅是单射的，而且是满射的。也就是说，$F(upright("pk"), dot)$ 是集合 $X$ 上的一个置换。在这种情况下，我们可以将 $(G, F, I)$ 称为定义在 $X$ 上的陷门置换方案。

我们希望陷门置换方案具备的基本安全性性质是单向性（one-wayness）性质，它基本上是说：给定 $upright("pk")$ 和对随机 $x in X$ 的 $F(upright("pk"), x)$，在不知道陷门 $upright("sk")$ 的情况下难以计算 $x$。这由以下游戏形式化。

#game("10.2", title: "单向陷门函数方案" )[对于定义在 $(X, Y)$ 上的给定陷门函数方案 $T = (G, F, I)$ 和给定的对手 $A$，攻击游戏运行如下：

- 挑战者计算
$ (upright("pk"), upright("sk")) arrow.l.r G(), quad x arrow.l.r X, quad y arrow.l F(upright("pk"), x) $
并将 $(upright("pk"), y)$ 发送给对手。
- 对手输出 $hat(x) in X$。

我们将对手对 $T$ 求逆的优势记为 $upright(upright("OWadv"))[A, T]$，定义为 $hat(x) = x$ 的概率。]

#defn("10.3")[我们称陷门函数方案 $T$ 是单向的，如果对于所有有效对手 $A$，量 $upright(upright("OWadv"))[A, T]$ 都可忽略不计。]

注意，在攻击游戏 10.2 中，由于值 $x$ 在 $X$ 上均匀分布，且 $F(upright("pk"), dot)$ 是单射的，因此值 $y := F(upright("pk"), x)$ 在 $F(upright("pk"), dot)$ 的像上均匀分布。在陷门置换方案的情况下，即 $X = Y$ 时，$y$ 的值在 $X$ 上均匀分布。

=== 使用单向陷门函数方案的密钥交换

我们现在展示如何使用定义在 $(X, Y)$ 上的单向陷门函数方案 $T = (G, F, I)$ 来构建安全的匿名密钥交换协议。协议运行如下，如图 10.1 所示：

- Alice 计算 $(upright("pk"), upright("sk")) arrow.l.r G()$，并将 $upright("pk")$ 发送给 Bob。
- Bob 收到来自 Alice 的 $upright("pk")$ 后，计算 $x arrow.l.r X$，$y arrow.l F(upright("pk"), x)$，并将 $y$ 发送给 Alice。

#fig("fig:10-1")[使用陷门函数方案的密钥交换]

- Alice 收到来自 Bob 的 $y$ 后，计算 $x arrow.l I(upright("sk"), y)$。

陷门函数方案的正确性性质保证在协议结束时，Alice 和 Bob 拥有相同的值 $x$——这就是他们的共享秘密密钥。现在考虑该协议在定义 10.1 意义下的安全性。在攻击游戏 10.1 中，对手看到由两条消息 $upright("pk")$ 和 $y$ 组成的转录。如果对手能够以某种优势从这个转录计算出秘密 $x$，那么这同一个对手就可以直接用于攻破陷门函数方案，如攻击游戏 10.2 所示，且优势完全相同。

=== 数学细节

我们使用 2.3 节中定义的术语，给出陷门函数方案的一个数学上更精确的定义。

#defn("10.4", title: "陷门函数方案" )[陷门函数方案是一个由三个有效算法组成的三元组 $(G, F, I)$，连同带系统参数化的空间族 $P$：
$ X = {X_(lambda, Lambda)}_(lambda, Lambda), quad Y = {Y_(lambda, Lambda)}_(lambda, Lambda). $
照例，$lambda in ZZ_(>= 1)$ 是安全参数，$Lambda in "Supp"(P(lambda))$ 是域参数。我们要求：

+ $X$ 是可有效识别和可有效采样的。
+ $Y$ 是可有效识别的。
+ $G$ 是一个有效的概率算法，输入 $lambda, Lambda$，其中 $lambda in ZZ_(>= 1)$，$Lambda in "Supp"(P(lambda))$，输出一对 $(upright("pk"), upright("sk"))$，其中 $upright("pk")$ 和 $upright("sk")$ 是比特串，其长度始终以 $lambda$ 的多项式为界。
+ $F$ 是一个有效的确定性算法，输入 $lambda, Lambda, upright("pk"), x$，其中 $lambda in ZZ_(>= 1)$，$Lambda in "Supp"(P(lambda))$，$(upright("pk"), upright("sk")) in "Supp"(G(lambda, Lambda))$（对某个 $upright("sk")$），且 $x in X_(lambda, Lambda)$，输出 $Y_(lambda, Lambda)$ 中的一个元素。]

5. $I$ 是一个有效的确定性算法，其输入为 $lambda, Lambda, upright("sk"), y$，其中 $lambda in ZZ_(>=1)$，$Lambda in "Supp"(P(lambda))$，$(upright("pk"), upright("sk")) in "Supp"(G(lambda, Lambda))$（对某个 $upright("pk")$），且 $y in Y_(lambda, Lambda)$，输出 $X_(lambda, Lambda)$ 中的一个元素。

6. 对所有 $lambda in ZZ_(>=1)$、$Lambda in "Supp"(P(lambda))$、$(upright("pk"), upright("sk")) in "Supp"(G(lambda, Lambda))$ 以及 $x in X_(lambda, Lambda)$，我们有
$ I(lambda, Lambda; upright("sk"), F(lambda, Lambda; upright("pk"), x)) = x. $
照例，在定义单向性安全性质时，我们将攻击游戏 10.2 以安全参数 $lambda$ 参数化，优势 $upright(upright("OWadv"))[A, T]$ 实际上是 $lambda$ 的函数。定义 10.3 应理解为：$upright(upright("OWadv"))[A, T](lambda)$ 是一个可忽略不计的函数。

== 基于 RSA 的陷门置换方案

我们现在描述一个在合理假设下是单向的陷门置换方案。它以其发明者 Rivest、Shamir 和 Adleman 命名，称为 RSA。回顾一下，陷门置换是陷门函数的一种特殊情形，其定义域和值域是同一个集合。这意味着对每个公钥，该函数是其定义域上的一个置换，这也是我们称之为陷门置换的原因。尽管经过多年的研究，RSA 本质上仍是唯一已知的合理的陷门置换候选方案（还有其他几个，但它们都与 RSA 方案密切相关）。

下面介绍 RSA 的工作方式。首先，我们描述一个概率算法 $upright("RSAGen")$，它以一个整数 $ell > 2$ 和一个奇整数 $e > 2$ 作为输入。

#boxed[
$upright("RSAGen")(ell, e) :=$
- 生成一个随机 $ell$ 比特素数 $p$，使得 $gcd(e, p-1) = 1$
- 生成一个随机 $ell$ 比特素数 $q$，使得 $gcd(e, q-1) = 1$ 且 $q eq.not p$
- $n arrow.l upright("pq")$
- $d arrow.l e^(-1) mod (p-1)(q-1)$
- 输出 $(n, d)$。
]

为了有效实现上述算法，我们需要一个生成随机 $ell$ 比特素数的有效算法。这将在附录 A 中讨论。此外，我们使用扩展欧几里得算法（附录 A）来计算 $e^(-1) mod (p-1)(q-1)$。注意，由于 $gcd(e, p-1) = gcd(e, q-1) = 1$，可得 $gcd(e, (p-1)(q-1)) = 1$，因此 $e$ 在模 $(p-1)(q-1)$ 下有乘法逆元。

现在我们描述 RSA 陷门置换方案 $upright("TRSA") = (G, F, I)$。它由固定的 $ell$ 和 $e$ 值参数化。

- 密钥生成运行如下：
#boxed[
$G() :=$
- $(n, d) arrow.l^R upright("RSAGen")(ell, e),$
- $upright("pk") arrow.l (n, e),$
- $upright("sk") arrow.l (n, d)$
- 输出 $(upright("pk"), upright("sk"))$。
]
- 对给定的公钥 $upright("pk") = (n, e)$ 和 $x in ZZ_n$，我们定义 $F(upright("pk"), x) := x^e in ZZ_n$。
- 对给定的私钥 $upright("sk") = (n, d)$ 和 $y in ZZ_n$，我们定义 $I(upright("sk"), y) := y^d in ZZ_n$。

注意，尽管加密指数 $e$ 被视为固定的系统参数，我们也将其作为公钥 $upright("pk")$ 的一部分包含在内。

==== 一个技术细节

对每个固定的 $upright("pk") = (n, e)$，函数 $F(upright("pk"), dot)$ 将 $ZZ_n$ 映射到 $ZZ_n$；因此，该函数的定义域和值域实际上随 $upright("pk")$ 而变化。然而，在我们的陷门置换方案定义中，函数的定义域和值域是不允许随公钥变化的。所以事实上，该方案并不完全满足陷门置换方案的形式化语法要求。人们可以很容易地推广陷门置换方案的定义以允许这一点。但我们不打算这样做；相反，我们将基于如上定义的陷门置换方案来陈述和分析各种方案，然后展示如何用 RSA 来实例化这些方案。练习 10.27 探讨了一种基于 RSA 构造真正陷门置换方案的想法。

暂时忽略这个技术问题，我们先验证 $upright("TRSA")$ 满足陷门置换方案的正确性要求。这由以下定理保证：

#thm("10.1")[设 $n = upright("pq")$，其中 $p$ 和 $q$ 是不同的素数。设 $e$ 和 $d$ 是满足 $upright("ed") equiv 1 (mod (p-1)(q-1))$ 的整数。则对所有 $x in ZZ$，我们有 $x^(upright("ed")) equiv x (mod n)$。]

#proof[
假设 $upright("ed") equiv 1 (mod (p-1)(q-1))$ 只是意味着 $upright("ed") = 1 + k(p-1)(q-1)$ 对某个整数 $k$ 成立。当然，若 $x equiv 0 (mod p)$，则 $x^(upright("ed")) equiv 0 equiv x (mod p)$；否则，若 $x eq.not equiv 0 (mod p)$，则由费马小定理（附录 A），我们有
$ x^(p-1) equiv 1 (mod p), $
于是
$ x^(upright("ed")) equiv x^(1+k(p-1)(q-1)) equiv x dot (x^(p-1))^(k(q-1)) equiv x dot 1^(k(q-1)) equiv x (mod p). $
因此，
$ x^(upright("ed")) equiv x (mod p). $
由对称的论证，我们有
$ x^(upright("ed")) equiv x (mod q). $
于是 $x^(upright("ed")) - x$ 可被不同的素数 $p$ 和 $q$ 整除，因此必可被它们的乘积 $n$ 整除，这意味着
$ x^(upright("ed")) equiv x (mod n). $
]

所以现在我们知道 $upright("TRSA")$ 满足陷门置换方案的正确性性质。然而，它是否是单向的并不清楚。对 $upright("TRSA")$ 而言，单向性意味着：不存在这样的有效算法，给定 $n$ 和 $x^e$（其中 $x in ZZ_n$ 是随机选取的），能够有效地计算出 $x$。显然，如果 $upright("TRSA")$ 是单向的，那么分解 $n$ 必定是困难的；事实上，如果分解 $n$ 很容易，那么就可以按照算法 $upright("RSAGen")$ 中完全相同的方式计算 $d$，然后用 $d$ 计算 $x = y^d$。

人们普遍相信，只要 $ell$ 足够大，分解 $n$ 就是困难的——通常 $ell$ 选在 1000 到 1500 之间。此外，唯一已知的求逆 $upright("TRSA")$ 的有效算法是先分解 $n$，然后如上计算 $d$。然而，目前没有已知证明表明“分解 $n$ 是困难的”这一假设蕴含 $upright("TRSA")$ 是单向的。尽管如此，基于现有的证据，猜想 $upright("TRSA")$ 确实是单向的似乎是合理的。我们现在用攻击游戏的形式将这一猜想表述为一个明确的假设。

#game("10.3", title: "RSA" )[$quad$对于给定的整数 $ell > 2$ 和奇数 $e > 2$，以及给定的对手 $A$，攻击游戏运行如下：

- 挑战者和对手 $A$ 以 $(ell, e)$ 作为输入。
- 挑战者计算
$ (n, d) arrow.l^R upright("RSAGen")(ell, e), quad x arrow.l^R ZZ_n, quad y arrow.l x^e in ZZ_n $
并将 $(n, y)$ 发送给对手。
- 对手输出 $hat(x) in ZZ_n$。

我们将对手攻破 RSA 的优势记为 $upright(upright("RSAadv"))[A, ell, e]$，定义为 $hat(x) = x$ 的概率。]

#defn("10.5", title: "RSA 假设" )[$quad$我们称 RSA 假设对 $(ell, e)$ 成立，如果对所有有效对手 $A$，量 $upright(upright("RSAadv"))[A, ell, e]$ 是可忽略不计的。]

我们将在第 16 章后面分析 RSA 假设并介绍针对它的若干已知攻击。

接下来我们引入一些后面会有用的术语。设 $(n, d)$ 是 $upright("RSAGen")(ell, e)$ 的一个输出，设 $x in ZZ_n$，并令 $y := x^e$。数 $n$ 称为 RSA 模数（RSA modulus），数 $e$ 称为加密指数（encryption exponent），数 $d$ 称为解密指数（decryption exponent）。我们称 $(n, y)$ 为 RSA 问题的一个实例，并称 $x$ 为该 RSA 问题实例的一个解。RSA 假设断言：不存在能够有效求解 RSA 问题的有效算法。

=== 基于 RSA 假设的密钥交换

现在考虑用 $upright("TRSA")$ 实例化第 10.2.1 节中的密钥交换协议会发生什么。协议运行如下：

- Alice 计算 $(n, d) arrow.l^R upright("RSAGen")(ell, e)$，并将 $(n, e)$ 发送给 Bob。
- Bob 收到来自 Alice 的 $(n, e)$ 后，计算 $x arrow.l^R ZZ_n$，$y arrow.l x^e$，并将 $y$ 发送给 Alice。
- Alice 收到来自 Bob 的 $y$ 后，计算 $x arrow.l y^d$。

Alice 和 Bob 共享的秘密是 $x$。消息流与图 10.1 中相同。在 RSA 假设下，这是一个安全的匿名密钥交换协议。

=== 数学细节

我们使用第 2.3 节中定义的术语，给出 RSA 假设的一个数学上更精确的定义。

在攻击游戏 10.3 中，参数 $ell$ 和 $e$ 实际上是安全参数 $lambda$ 的多项式有界且可有效计算的函数。同样，$upright(upright("RSAadv"))[A, ell, e]$ 是 $lambda$ 的函数。照例，定义 10.5 应理解为：$upright(upright("RSAadv"))[A, ell, e](lambda)$ 是一个可忽略不计的函数。

还有几个细节问题需要指出。首先，如上所述，RSA 方案并不完全符合我们对陷门置换方案的定义，因为后者的定义不允许集合 $X$ 随公钥变化。修改陷门置换方案的定义以容纳这一推广并不太困难。其次，$upright("RSAGen")$ 的规范要求我们生成给定比特长度的随机素数。理论上，这可以在（期望）多项式时间内完成；然而，最实用的算法（见附录 A）可能会——以可忽略不计的概率——输出一个不是素数的数。如果发生这种情况，那么基本正确性要求——即对所有 $upright("pk"), upright("sk"), x$ 都有 $I(upright("sk"), F(upright("pk"), x)) = x$——可能不再被满足。修改陷门置换方案的定义以容纳这类推广同样不太困难。例如，我们可以将这一要求重新表述为一个攻击游戏（其中任何有效对手都以可忽略不计的概率获胜）：在该游戏中，挑战者生成 $(upright("pk"), upright("sk")) arrow.l^R G()$ 并将 $(upright("pk"), upright("sk"))$ 发送给对手；如果对手能够输出 $x in X$ 使得 $I(upright("sk"), F(upright("pk"), x)) eq.not = x$，则对手赢得游戏。虽然这是一个完全合理的定义，但使用它将要求我们修改更高层构造的安全定义。例如，如果在密钥交换的背景下使用这一放宽的正确性要求，我们就必须允许两方最终以某个可忽略不计的概率得到不同密钥的可能性。

== Diffie-Hellman 密钥交换

在本节中，我们探讨构造安全密钥交换协议的另一种方法，该方法由 Diffie 和 Hellman 发明。与基于 RSA 的协议一样，这个协议也需要一些代数和数论知识。然而，在深入细节之前，我们先提供一些动机和直观解释。

考虑下面这个使用两个函数 $E$ 和 $F$ 的“通用”密钥交换协议。Alice 选择一个随机秘密 $alpha$，计算 $E(alpha)$，并通过不安全信道将 $E(alpha)$ 发送给 Bob。同样，Bob 选择一个随机秘密 $beta$，计算 $E(beta)$，并通过不安全信道将 $E(beta)$ 发送给 Alice。Alice 和 Bob 各自以某种方式计算出一个共享密钥 $F(alpha, beta)$。在这个高层描述中，$E$ 和 $F$ 是应当满足以下性质的函数：

+ $E$ 应当易于计算；
+ 给定 $alpha$ 和 $E(beta)$，应当易于计算 $F(alpha, beta)$；
+ 给定 $E(alpha)$ 和 $beta$，应当易于计算 $F(alpha, beta)$；
+ 给定 $E(alpha)$ 和 $E(beta)$，应当难以计算 $F(alpha, beta)$。

性质 1–3 确保 Alice 和 Bob 能够有效地实现该协议：Alice 使用性质 2 中的算法以及她所掌握的数据 $alpha$ 和 $E(beta)$ 计算共享密钥 $F(alpha, beta)$。Bob 使用性质 3 中的算法以及他所掌握的数据 $E(alpha)$ 和 $beta$ 计算出相同的密钥 $F(alpha, beta)$。性质 4 确保协议是安全的：看到 $E(alpha)$ 和 $E(beta)$ 的窃听者应当无法计算共享密钥 $F(alpha, beta)$。

注意，性质 1–4 合在一起蕴含 $E$ 是难以求逆的；事实上，如果我们能够从 $E(alpha)$ 有效计算 $alpha$，那么由性质 2，我们就可以从 $E(alpha)$、$E(beta)$ 有效计算 $F(alpha, beta)$，这与性质 4 矛盾。

为了使这一通用方法可行，我们必须设计出合适的函数 $E$ 和 $F$。作为一阶近似，基本思想是用对某个固定底数 $g$ 的幂运算来实现 $E$，定义 $E(alpha) := g^alpha$ 和 $F(alpha, beta) := g^(alpha beta)$。于是注意到
$ E(alpha)^beta = (g^alpha)^beta = F(alpha, beta) = (g^beta)^alpha = E(beta)^alpha. $
因此，只要幂运算（exponentiation）是有效的，性质 1–3 就得到满足。此外，若要满足性质 4，那么至少要求取对数（即求 $E$ 的逆）是困难的。为了把它变成一个实用且看似安全的方案，我们不能简单地对普通整数做幂运算，因为数会变得过大。相反，我们必须在一个合适的有限代数域中工作，下面我们就来介绍这样的域。

=== 密钥交换协议

假设 $p$ 是一个大素数，$q$ 是整除 $p-1$ 的大素数（把 $p$ 想象成一个非常长的随机素数，比如 2048 比特长，把 $q$ 想象成大约 256 比特长）。

我们将进行模 $p$ 的算术运算，即在 $Z_p$ 中工作。回忆一下，$Z_p^*$ 是 $Z_p$ 中非零元素构成的集合。一个关键的事实是：由于 $q$ 整除 $p-1$，$Z_p^*$ 中存在一个阶为 $q$ 的元素 $g$（见附录 A）。这意味着 $g^q = 1$，并且所有的幂 $g^a$（$a = 0, dots.h, q-1$）互不相同。令 $G := {g^a : a = 0, dots.h, q-1}$，于是 $G$ 是 $Z_p^*$ 的一个基数为 $q$ 的子集。不难看出，$G$ 在乘法和求逆下封闭；也就是说，对所有 $u, v in G$，有 $u v in G$ 且 $u^(-1) in G$。事实上，$g^a dot g^b = g^(a+b) = g^c$，其中 $c := (a+b) mod q$；而 $(g^a)^(-1) = g^d$，其中 $d := (-a) mod q$。用代数的语言来说，$G$ 称为群 $Z_p^*$ 的一个子群。

对每个 $u in G$ 以及整数 $a$ 和 $b$，容易看出：若 $a equiv b mod q$，则 $u^a = u^b$。因此，$u^a$ 的值只依赖于 $a$ 模 $q$ 的剩余类。于是，若 $alpha = [a]_q in Z_q$ 是 $a$ 模 $q$ 的剩余类，我们可以定义 $u^alpha := u^a$，且这个定义是无歧义的。从现在起，我们会经常把 $Z_q$ 中的元素作为指数，作用于 $G$ 中的元素。

现在我们拥有了描述 Diffie-Hellman 密钥交换协议所需的一切。我们假设 $G$ 的描述（包括 $g in G$ 和 $q$）是一个系统参数，它在系统建立时一次性生成，并由所有参与方共享。协议运行如下，如图 10.2 所示：

+ Alice 计算 $alpha arrow.l.r.double Z_q$，$u arrow.l g^alpha$，并把 $u$ 发送给 Bob。
+ Bob 计算 $beta arrow.l.r.double Z_q$，$v arrow.l g^beta$，并把 $v$ 发送给 Alice。
+ Alice 收到来自 Bob 的 $v$ 后，计算 $w arrow.l v^alpha$。
+ Bob 收到来自 Alice 的 $u$ 后，计算 $w arrow.l u^beta$。

Alice 和 Bob 共享的秘密是
$ w = v^alpha = g^(alpha beta) = u^beta. $

#fig("fig:10-2")[Diffie-Hellman 密钥交换]

=== Diffie-Hellman 密钥交换的安全性

对于固定的元素 $g in G$（$g != 1$），把 $alpha in Z_q$ 映到 $g^alpha in G$ 的从 $Z_q$ 到 $G$ 的函数称为离散指数函数（discrete exponentiation function）。这个函数是一一对应且满射的，其反函数称为离散对数函数（discrete logarithm function），通常记为 $("Dlog")_g$；于是，对 $u in G$，$("Dlog")_g(u)$ 是满足 $u = g^alpha$ 的唯一的 $alpha in Z_q$。值 $g$ 称为离散对数的底。

如果 Diffie-Hellman 协议还有希望是安全的，那么从 $g^alpha$（其中 $alpha$ 是随机的）计算 $alpha$ 必须是困难的；换句话说，计算离散对数函数必须是困难的。

存在若干候选的群族 $G$，人们相信其中的离散对数函数是难以计算的。例如，当 $p$ 和 $q$ 是足够大的、适当选取的素数时，人们相信 $Z_p^*$ 的 $q$ 阶子群中的离散对数函数是难以计算的（$p$ 应至少为 2048 比特，$q$ 应至少为 256 比特）。这一假设称为离散对数假设（discrete logarithm assumption），将在下一节中正式定义。

遗憾的是，仅有离散对数假设本身还不足以保证 Diffie-Hellman 协议是安全的。注意到，该协议是安全的当且仅当下述条件成立：

给定 $g^alpha, g^beta in G$，其中 $alpha arrow.l.r.double Z_q$，$beta arrow.l.r.double Z_q$，计算 $g^(alpha beta) in G$ 是困难的。

这一安全性质称为计算性 Diffie-Hellman 假设（computational Diffie-Hellman assumption）。尽管计算性 Diffie-Hellman 假设强于离散对数假设，所有证据仍然表明，在离散对数假设成立的群中，这是一个合理的假设。

== 离散对数及相关假设

在本节中，我们将更精确、更具一般性地陈述离散对数假设及相关假设，并更深入地探讨它们之间的关系。

我们在 10.4 节中定义的 $Z_p^*$ 的子集 $G$，是一类被称为循环群（cyclic group）的一般数学对象的一个具体实例。事实上，还有其他在密码学中非常有用的循环群，最著名的是基于椭圆曲线（elliptic curve）的群——我们将在第 15 章研究椭圆曲线密码学。从现在起，我们将用由 $g in G$ 生成的、阶为素数 $q$ 的抽象循环群 $G$ 来陈述假设和算法。一般而言，这样的群可以通过随机化过程选取，同样地，$G$ 的描述（包括 $g in G$ 和 $q$）是一个系统参数，它在系统建立时一次性生成，并由所有参与方共享。

我们将只用到一点点群论的术语。不熟悉群这一概念的读者可以参阅附录 A；或者，暂时也可以完全忽略这一抽象：

- 每当我们提到“循环群”时，读者可以放心地认为它指的就是上面定义的作为 $Z_p^*$ 子群的那个具体的集合 $G$。
- “$G$ 的阶”只是集合 $G$ 的大小的雅称，即 $q$。
- “$G$ 的生成元”是指元素 $g in G$，它具有如下性质：$G$ 中的每个元素都可以表示为 $g$ 的幂。
- 按照惯例，我们假设 $G$ 的描述包括它的阶 $q$ 和某个生成元 $g in G$。

我们首先以更一般的语言正式陈述离散对数假设。照例，我们需要一个攻击游戏。

#game("10.4", title: "离散对数" )[设 $G$ 是由 $g in G$ 生成的、阶为素数 $q$ 的循环群。对于给定的对手 $cal(A)$，定义如下攻击游戏：

- 挑战者和对手 $cal(A)$ 以 $G$ 的一个描述作为输入。该描述包括阶 $q$ 和生成元 $g in G$。
- 挑战者计算
$ alpha arrow.l.r.double Z_q, quad u arrow.l g^alpha, $
并把 $u in G$ 发送给对手。
- 对手输出某个 $hat(alpha) in Z_q$。

我们把 $cal(A)$ 在求解 $G$ 的离散对数问题中的优势，记为 $upright("DLadv")[cal(A), G]$，定义为 $hat(alpha) = alpha$ 的概率。]

#defn("10.6", title: "离散对数假设" )[如果对所有有效对手 $cal(A)$，量 $upright("DLadv")[cal(A), G]$ 都可忽略不计，我们就说离散对数（DL）假设对 $G$ 成立。

我们称 $g^alpha$ 是离散对数（DL）问题（对 $G$ 而言）的一个实例，称 $alpha$ 是该问题实例的一个解。DL 假设断言：不存在能够有效求解 $G$ 的 DL 问题的有效算法。]

注意，DL 假设是针对一个群 $G$ 和生成元 $g in G$ 定义的。如前所述，群 $G$ 和生成元 $g$ 是在系统建立时通过一个可能是随机化的过程选定并固定的。还要注意，$G without {1}$ 中的所有元素实际上都是 $G$ 的生成元，但我们并不坚持要求 $g$ 是在这些元素中均匀选取的（但参见练习 10.19）。选取群和生成元的不同方法会产生不同的 DL 假设（下面定义的 CDH 假设和 DDH 假设也是如此）。

现在我们陈述计算性 Diffie-Hellman 假设。

#game("10.5", title: "计算性 Diffie-Hellman" )[设 $G$ 是由 $g in G$ 生成的、阶为素数 $q$ 的循环群。对于给定的对手 $cal(A)$，攻击游戏运行如下。

- 挑战者和对手 $cal(A)$ 以 $G$ 的一个描述作为输入。该描述包括阶 $q$ 和生成元 $g in G$。
- 挑战者计算
$ alpha, beta arrow.l.r.double Z_q, quad u arrow.l g^alpha, quad v arrow.l g^beta, quad w arrow.l g^(alpha beta) $
并把数对 $(u, v)$ 发送给对手。
- 对手输出某个 $hat(w) in G$。

我们把 $cal(A)$ 在求解 $G$ 的计算性 Diffie-Hellman 问题中的优势，记为 $upright("CDHadv")[cal(A), G]$，定义为 $hat(w) = w$ 的概率。]

#defn("10.7", title: "计算性 Diffie-Hellman 假设" )[如果对所有有效对手 $cal(A)$，量 $upright("CDHadv")[cal(A), G]$ 都可忽略不计，我们就说计算性 Diffie-Hellman（CDH）假设对 $G$ 成立。

我们称 $(g^alpha, g^beta)$ 是计算性 Diffie-Hellman（CDH）问题的一个实例，称 $g^(alpha beta)$ 是该问题实例的一个解。CDH 假设断言：不存在能够有效求解 $G$ 的 CDH 问题的有效算法。]

CDH 问题的一个有趣性质是：不存在一般且有效的算法，甚至无法识别 CDH 问题的正确解，也就是说，给定 CDH 问题的一个实例 $(u, v)$ 和一个群元素 $hat(w)$，无法判定 $hat(w)$ 是否是给定问题实例的解。这与 RSA 问题形成对比：给定 RSA 问题的一个实例 $(n, e, y)$ 和 $Z_n^*$ 中的一个元素 $hat(x)$，我们可以有效地检验 $hat(x)$ 是否是给定问题实例的解，只需检验 $hat(x)^e = y$ 是否成立。在某些密码学应用中，这种缺乏识别 CDH 问题解的有效算法的情况会带来技术上的困难。然而，这一表面上的局限也是一个机会：如果我们不仅假设求解 CDH 问题是困难的，还假设识别 CDH 问题的解也是困难的，那么有时我们可以为某些密码方案证明更强的安全性质。

现在我们将“识别 CDH 问题的解是困难的”这一假设形式化。事实上，我们将陈述一个更强的假设，即：即使把解与随机群元素区分开来也是困难的。结果表明，这个更强的假设与较弱的假设是等价的（见练习 10.10）。

#game("10.6", title: "判定性 Diffie-Hellman" )[设 $G$ 是由 $g in G$ 生成的、阶为素数 $q$ 的循环群。对于给定的对手 $cal(A)$，我们定义两个实验。

实验 $b$（$b = 0, 1$）：

- 挑战者和对手 $cal(A)$ 以 $G$ 的一个描述作为输入。
- 挑战者计算
$ alpha, beta, gamma arrow.l.r.double Z_q, quad u arrow.l g^alpha, quad v arrow.l g^beta, quad w_0 arrow.l g^(alpha beta), quad w_1 arrow.l g^gamma, $
并把三元组 $(u, v, w_b)$ 发送给对手。
- 对手输出一个比特 $hat(b) in {0, 1}$。

若 $W_b$ 是事件“$cal(A)$ 在实验 $b$ 中输出 1”，我们把 $cal(A)$ 在求解 $G$ 的判定性 Diffie-Hellman 问题中的优势定义为
$ upright("DDHadv")[cal(A), G] := |"Pr"[W_0] - "Pr"[W_1]|. $]

== 判定性 Diffie-Hellman 假设（续）

*定义 10.8（判定性 Diffie-Hellman 假设）*。如果对所有高效敌手 $A$，量 $upright(upright("DDHadv"))[A,G]$ 都是可忽略的，我们就称判定性 Diffie-Hellman（DDH）假设在 $G$ 上成立。

对 $alpha, beta, gamma in ZZ_q$，若 $gamma = alpha beta$，我们称 $(g^alpha, g^beta, g^gamma)$ 为一个 _DH 三元组_；否则称其为_非 DH 三元组_。DDH 假设说的是：不存在能够有效区分随机 DH 三元组与随机三元组的高效算法。更准确地说，用 3.11 节的语言来讲，DDH 假设说的是 DH 三元组上的均匀分布与 $G^3$ 上的均匀分布在计算上不可区分。不难证明，DDH 假设蕴含“难以区分随机 DH 三元组与随机非 DH 三元组”（见习题 10.7）。

显然，DDH 假设蕴含 CDH 假设：如果我们能有效求解 CDH 问题，那么就能轻易判定一个给定的三元组 $(u, v, hat(w))$ 是否为 DH 三元组——先计算 CDH 实例 $(u, v)$ 的正确解 $w$，然后检验是否 $w = hat(w)$ 即可。

在定义 DL、CDH 和 DDH 假设时，我们把注意力限制在素数阶群上。出于若干技术原因，这样做是便利的。例如参见 16.1.3 节，在那里我们证明偶数阶群上的 DDH 假设根本不成立。

== 随机自归约

群 $G$ 中离散对数函数的一个重要性质是：它要么在 $G$ 中几乎处处困难，要么在 $G$ 中处处容易。不存在“离散对数对某些输入容易、对另一些输入困难”的中间状态。我们通过证明离散对数函数具有_随机自归约_（random self reduction）来证明这一点。

考虑一个由 $g in G$ 生成的、阶为素数 $q$ 的特定循环群 $G$。假设 $A$ 是具有如下性质的高效算法：若 $u in G$ 是随机选取的，则 $Pr[A(u) = upright("Dlog")_g(u)] = epsilon$。也就是说，在随机输入 $u$ 上，算法 $A$ 以概率 $epsilon$ 计算出 $u$ 的离散对数。这里的概率既是对 $u$ 的随机选取，也是对 $A$ 自身所做的随机选择而言的。#footnote[技术说明：概率 $epsilon$ 与 $upright(upright("DLadv"))[A,G]$ 并不完全相同，因为后者还与系统建立时对群/生成元的随机选取有关；这里我们将这些视为真正固定的。]假设 $epsilon = 0.1$。那么群 $G$ 在密码学中几乎没有用处，因为窃听者可以利用 $A$ 攻破所有 Diffie-Hellman 密钥交换中的 10%。然而，这并不意味着 $A$ 能够对所有 $u in G$ 以非零概率计算 $upright("Dlog")_g(u)$。可能是这样的情况：对 10% 的输入 $u in G$，算法 $A$ 总能算出 $upright("Dlog")_g(u)$，而对其余 90% 的输入，它永远算不出来。

我们将展示如何把 $A$ 转换为一个具有如下性质的高效算法 $B$：对所有 $u in G$，算法 $B$ 在输入 $u$ 上以概率 $epsilon$ 成功计算 $upright("Dlog")_g(u)$。这里的概率仅对 $B$ 所做的随机选择而言。我们使用一种把给定的离散对数实例映射为随机离散对数实例的归约来实现这一点。这样的归约称为_随机自归约_。

*定理 10.2*。考虑一个由 $g in G$ 生成的、阶为素数 $q$ 的特定循环群 $G$。假设 $A$ 是具有如下性质的高效算法：若 $u in G$ 是随机选取的，则 $Pr[A(u) = upright("Dlog")_g(u)] = epsilon$，其中概率是对 $u$ 的随机选取和 $A$ 所做的随机选择而言的。那么存在一个具有如下性质的高效算法 $B$：对所有 $u in G$，算法 $B$ 要么输出 `fail`，要么输出 $upright("Dlog")_g(u)$，且它以后者的概率 $epsilon$ 输出，此时概率仅对 $B$ 所做的随机选择而言。

#figure[
  $G$、$G$、$A$ 对此处的输入有效 $==> B$ 处处有效
] <fig-random-self-reduction>

*图 10.3*：随机自归约的效果

定理 10.2 实现了图 10.3 所示的变换。关键在于，与 $A$ 不同，算法 $B$ 对所有输入都有效。要计算某个特定 $u in G$ 的离散对数，可以对同一输入 $u$ 多次迭代运行 $B$，比如说对某个 $n$ 迭代 $n ceil(1/epsilon)$ 次。利用一个实用的不等式 $1 + x <= exp(x)$（对所有 $x$ 成立），这一迭代将以概率 $1 - (1 - epsilon)^n ceil(1/epsilon) >= 1 - exp(-n)$ 产生离散对数。特别地，若 $1/epsilon$ 是多项式有界的，我们就能以可忽略的失败概率高效计算任意群元素的离散对数。相比之下，对同一输入 $u$ 多次迭代 $A$ 可能永远得不到正确答案。因此，如果离散对数对不可忽略比例的实例是容易的，那么它对所有实例都是容易的。

*定理 10.2 的证明*。算法 $B$ 工作如下：

#align(center)[
  #box(stroke: 0.5pt, inset: 8pt)[
    输入：$u in G$
    输出：$upright("Dlog")_g(u)$ 或 `fail`
    $sigma arrow.r.double^R ZZ_q$ \
    $u_1 arrow.l.double u dot g^sigma in G$ \
    $alpha_1 arrow.l.double A(u_1)$ \
    `if` $g^alpha_1 eq.not u_1$ `then output` `fail` \
    `else output` $alpha arrow.l.double alpha_1 - sigma$
  ]
]

假设 $u = g^alpha$。注意 $u_1 = g^(alpha + sigma)$。由于 $sigma$ 在 $ZZ_q$ 上均匀分布，群元素 $u_1$ 在 $G$ 上均匀分布。因此，在输入 $u_1$ 上，敌手 $A$ 将以概率 $epsilon$ 输出 $alpha_1 = alpha + sigma$。当这种情况发生时，$B$ 将输出 $alpha_1 - sigma = alpha$；否则，$B$ 输出 `fail`。∎

*随机自归约为何重要。* 任何困难问题都可能构成密码系统的基础。例如，一个被称为子集和（subset sum）的 NP 难问题多年来一直备受关注。遗憾的是，许多困难问题——包括子集和——只在最坏情形下困难。一般而言，这类问题在密码学中用处不大，因为我们需要的是不仅在最坏情形下困难、而且在平均情形下（即对随机选取的输入）也困难的问题。对一个具有随机自归约的问题而言，若它在最坏情形下困难，则它在平均情形下必然困难。这一蕴含关系使得此类问题对密码学颇具吸引力。

人们还可以给出 CDH 和 DDH 问题的随机自归约，以及 RSA 问题的（更有限意义上的）随机自归约。这些想法在章末习题中展开。

== 数学细节

与前面各节一样，我们给出与 DL、CDH 和 DDH 假设相关的数学细节。我们使用 2.3 节引入的术语。本节在初读时可以安全跳过，几乎不会有理解上的损失。

为了渐近地陈述这些假设，我们引入一个安全参数 $lambda$，用于标识 DL、CDH 和 DDH 游戏所处的群。我们将要求敌手攻破该假设的优势是 $lambda$ 的可忽略函数。随着 $lambda$ 增大，敌手在 $lambda$ 所定义的群中攻破离散对数的优势应当迅速趋于零。

为了使安全参数 $lambda$ 有意义，我们需要一列随 $lambda$ 增大而规模增大的群。与 2.3 节一样，这族群同时由 $lambda$ 和一个附加的系统参数 $Lambda$ 参数化。其思想是：一旦选定了 $lambda$，系统参数 $Lambda$ 就由系统参数化算法 $P$ 生成。数对 $(lambda, Lambda)$ 便完整标识了 DL、CDH 和 DDH 游戏所处的群 $G_(lambda, Lambda)$。偶尔我们会把 $Lambda$ 称为_群描述_。这个 $Lambda$ 是一个三元组

$ Lambda := (Lambda_1, q, g) $

其中 $Lambda_1$ 是任意串，$q$ 是表示群 $G_(lambda, Lambda)$ 阶的素数，而 $g$ 是 $G_(lambda, Lambda)$ 的生成元。

*定义 10.9（群族）*。一个群族 $G$ 由一个算法 `Mul` 连同一族空间

$ G = {G_(lambda, Lambda)}_(lambda, Lambda) $

以及系统参数化算法 $P$ 组成，且满足：

+ $G$ 是高效可识别的。
+ 算法 `Mul` 是一个高效确定性算法，在输入 $lambda in ZZ_(>=1)$、$Lambda in "Supp"(P(lambda))$、$u, v in G_(lambda, Lambda)$ 时，输出 $w in G_(lambda, Lambda)$。
+ 对所有 $lambda in ZZ_(>=1)$ 和 $Lambda = (Lambda_1, q, g) in "Supp"(P(lambda))$，算法 `Mul` 是 $G_(lambda, Lambda)$ 上的乘法运算，它定义了一个由 $g$ 生成的、阶为素数 $q$ 的循环群。

该定义蕴含所有空间 $G_(lambda, Lambda)$ 都是高效可采样的。由于 $Lambda = (Lambda_1, q, g)$，我们可以通过选取随机 $alpha arrow.r.double^R ZZ_q$ 并令 $u arrow.l.double g^alpha$ 来随机采样 $G_(lambda, Lambda)$ 的一个随机元素 $u$。特定的群族可能允许更高效的方法来生成随机群元素。群单位元总可以通过将 $g$ 自乘 $q$ 次得到，尽管对特定的群族而言，很可能存在更简单、更快捷的方法。

_一个例子。_ 我们定义 $ZZ_p^*$ 中阶为素数 $q$ 的子群的渐近版本，其中 $q$ 是整除 $p - 1$ 的素数，而 $p$ 本身也是素数。这里系统参数化算法 $P$ 以 $lambda$ 为输入，输出群描述 $Lambda := (p, q, g)$，其中 $p$ 是随机的 $ell(lambda)$ 比特素数（$ell$ 是某个多项式有界的长度函数），而 $g$ 是 $ZZ_p^*$ 中阶为 $q$ 的元素。群 $G_(lambda, Lambda)$ 是由 $g$ 生成的 $ZZ_p^*$ 的子群。$G_(lambda, Lambda)$ 的元素可以被高效识别如下：首先，可以检验给定的比特串是否正确编码了 $ZZ_p^*$ 的元素 $u$；其次，可以检验 $u^q = 1$。

有了群族的概念，我们现在用安全参数 $lambda$ 来参数化 DL 攻击游戏 10.4。在该游戏中，敌手被给定安全参数 $lambda$ 和群描述 $Lambda = (Lambda_1, q, g)$，其中 $g$ 是群 $G_(lambda, Lambda)$ 的生成元。它还被给定一个随机的 $u in G_(lambda, Lambda)$，若它计算出 $upright("Dlog")_g(u)$ 则赢得游戏。其优势 $upright(upright("DLadv"))[A,G]$ 现在是 $lambda$ 的函数，且对每个 $lambda$，该优势是一个既依赖于群和生成元的随机选取、又依赖于挑战者和敌手所做随机选择的概率。定义 10.6 应读作：$upright(upright("DLadv"))[A,G](lambda)$ 是可忽略函数。我们用同样的方法定义渐近的 CDH 和 DDH 假设。

== 基于数论原语的抗碰撞哈希函数

事实证明，RSA 和 DL 假设用途极为广泛，可用于许多密码学应用。作为例子，本节将展示如何基于 RSA 和 DL 假设构造抗碰撞哈希函数。

回顾 8.1 节，定义在 $(M, T)$ 上的哈希函数 $H$ 是一个从 $M$ 到 $T$ 的高效可计算函数。在大多数应用中，我们希望消息空间 $M$ 远大于摘要空间 $T$。我们还定义了抗碰撞的概念，即：对每个高效敌手 $A$，其找碰撞优势 $upright(upright("CRadv"))[A,H]$ 是可忽略的。这里 $upright(upright("CRadv"))[A,H]$ 定义为 $A$ 能产生碰撞的概率，即产生一对 $m_0, m_1 in M$ 使得 $m_0 eq.not m_1$ 但 $H(m_0) = H(m_1)$ 的概率。

== 基于 DL 的抗碰撞性

在给出基于 DL 的哈希函数之前，我们先引入一个简单却出奇有用的概念。设 $G$ 是由 $g in G$ 生成的、阶为素数 $q$ 的循环群。设 $h in G$ 是任意群元素。

对 $u in G$，$u$ 的一个_表示_（相对于 $g$ 和 $h$）是满足 $g^alpha h^beta = u$ 的数对 $(alpha, beta) in ZZ_q^2$。对给定的 $u in G$，存在许多表示。事实上，恰好有 $q$ 个：对每个 $beta in ZZ_q$，存在唯一的 $alpha in ZZ_q$ 使得 $g^alpha = u h^(-beta)$。

我们哈希函数设计的关键是如下事实：给定同一群元素的两个不同表示，我们可以高效计算 $upright("Dlog")_g h$。的确，假设 $(alpha, beta)$ 和 $(alpha, beta)$ 是同一群元素的两个不同表示，即

$ g^alpha h^beta = g^alpha h^beta quad "且" quad (alpha, beta) eq.not (alpha, beta). $

这意味着

$ g^(alpha - alpha) = h^(beta - beta). $ (10.1)

此外，必有 $beta - beta eq.not 0$；否则，式 (10.1)（以及 $g$ 是生成元这一事实）将蕴含 $alpha - alpha = 0$，与假设 $(alpha, beta) eq.not (alpha, beta)$ 矛盾。由此可知 $beta - beta$ 在 $ZZ_q$ 中有乘法逆元，而且我们实际上可以高效计算它（见附录 A）。将式 (10.1) 两边取 $1/(beta - beta)$ 次幂，得到

$ g^((alpha - alpha)/(beta - beta)) = h. $

换言之，$upright("Dlog")_g h = (alpha - alpha)/(beta - beta)$。

总结如下：

#fact("10.3", title: "由两个表示计算离散对数" )[]假设给定 $(alpha, beta)$ 和 $(alpha, beta)$，它们是同一个群元素的（相对于 $g$ 和 $h$ 的）两个不同的表示。那么我们可以按如下方式有效计算 $upright("Dlog")_(g h)$：
$ upright("Dlog")_(g h) = (alpha - alpha)/(beta - beta). $
这一事实启发我们定义如下哈希函数 $H_"dl"$，它定义在 $(ZZ_q times ZZ_q, G)$ 上。该哈希函数由群 $G$、生成元 $g$ 以及随机选取的 $h in G$ 参数化。也就是说，群 $G$ 连同群元素 $g$ 和 $h$ 一经选定便不再改变；这些系统参数共同定义了哈希函数 $H_"dl"$。对于 $alpha, beta in ZZ_q$，我们定义
$ H_"dl"(alpha, beta) := g^alpha h^beta. $
关键的观察是：$H_"dl"$ 上的碰撞就是同一群元素的两个不同表示，因此从任意碰撞出发，我们可以利用事实 10.3 计算出 $upright("Dlog")_(g h)$。

#thm("10.4")[在 DL 假设下，哈希函数 $H_"dl"$ 是抗碰撞的。特别地，对于每一个寻找碰撞的对手 $A$，存在一个 DL 对手 $B$，它是 $A$ 的一个简单包装，使得
#eqn("10.2")[$ upright(upright("CRadv"))[A, H_"dl"] = upright(upright("DLadv"))[B, G]. $]]

#proof[我们利用给定的寻找碰撞的对手 $A$ 来构造一个 DL 对手 $B$，方法如下。当 $B$ 从其 DL 挑战者那里收到挑战 $h in G$ 时，$B$ 使用 $H_"dl"$ 运行 $A$，其中 $H_"dl"$ 由 $G$、$g$ 以及给定的 $h$ 定义。假设 $A$ 找到了一个碰撞。这是一对不同的输入 $(alpha, beta) eq.not (alpha, beta)$，满足
$ g^alpha h^beta = g^(alpha) h^(beta). $
换言之，$(alpha, beta)$ 和 $(alpha, beta)$ 是同一群元素的（相对于 $g$ 和 $h$ 的）两个不同表示。由此，$B$ 可以像事实 10.3 中那样计算 $upright("Dlog")_(g h)$。]

函数 $H_"dl" : ZZ_q times ZZ_q arrow.r G$ 将大小为 $q^2$ 的消息空间映射到大小为 $q$ 的摘要空间。好消息是消息空间大于摘要空间，因此该哈希函数确实起到了压缩作用。坏消息是 $G$ 的编码集合可能远大于集合 $G$ 本身。事实上，如果按照 10.4 节的建议将 $G$ 构造为 $ZZ_p^*$ 的子集，那么 $G$ 的元素被编码为 2048 比特的字符串，尽管群 $G$ 本身的阶约为 $2^256$。因此，如果用编码集合代替集合 $G$，哈希函数 $H_"dl"$ 就完全没有压缩。这个问题可以通过使用具有更紧凑编码的其他类型的群来避免，例如椭圆曲线群（见第 15 章）。另见练习 10.21 和练习 10.22。

=== 基于 RSA 的抗碰撞

我们将使用素数形式的 RSA 加密指数 $e$。对于这一应用，$e$ 越大，得到的压缩效果越好。令 $I_e := {0, dots.h, e-1}$。令 $n$ 为一个 RSA 模数，按照 10.3 节所述使用适当的长度参数 $ell$ 生成。我们还随机选取 $y in ZZ_n^*$。值 $e$、$n$ 和 $y$ 一经选定便不再改变，它们共同确定一个定义在 $(ZZ_n^* times I_e, ZZ_n^*)$ 上的哈希函数 $H_"rsa"$，如下：对于 $a in ZZ_n^*$ 和 $b in I_e$，我们定义
$ H_"rsa"(a, b) := a^e y^b. $

我们将证明在 RSA 假设下 $H_"rsa"$ 是抗碰撞的。注意，$H_"rsa"$ 可以直接用作 Merkle-Damgård 范式（见 8.4 节）中的压缩函数，以构造适用于任意大消息空间的抗碰撞哈希函数。在应用定理 8.3 时，我们取 $X = ZZ_n^*$ 和 $Y = {0, 1}^(floor(log_2 e))$。

为了分析 $H_"rsa"$，我们需要几个技术性结果。第一个结果只是说，在 RSA 攻击游戏中，计算 $ZZ_n^*$ 中随机元素的 $e$ 次方根并不比计算 $ZZ_n$ 中随机元素的 $e$ 次方根更容易。为使这一点更精确，假设我们修改攻击游戏 10.3，使挑战者选取 $x arrow.l.r ZZ_n^*$，其余保持不变。注意，由于 $x$ 在 $ZZ_n^*$ 上均匀分布，值 $y := x^e$ 也在 $ZZ_n^*$ 上均匀分布。记 $upright(upright("uRSAadv"))[A, ell, e]$ 为对手 $A$ 在这个修改后的攻击游戏中的优势。

#thm("10.5")[设 $ell > 2$ 且奇数 $e > 2$ 为整数。对于每一个对手 $A$，存在一个对手 $B$，它是 $A$ 的一个简单包装，使得 $upright(upright("uRSAadv"))[A, ell, e] <= upright(upright("RSAadv"))[B, ell, e]$。]

#proof[设 $A$ 为给定的对手。$B$ 的工作方式如下。对手 $B$ 收到一个随机元素 $y in ZZ_n$。若 $y in ZZ_n^*$，则 $B$ 将 $y$ 交给 $A$，并输出 $A$ 的输出。否则，$B$ 按如下方式计算 $y$ 的一个 $e$ 次方根 $x$。若 $y = 0$，$B$ 置 $x := 0$；否则，通过计算 $y$ 与 $n$ 的最大公因数，$B$ 可以分解 $n$，计算 RSA 解密指数 $d$，然后计算 $x := y^d$。

设 $W$ 为 $B$ 成功的事件。我们有
$ Pr[W] = Pr[W | y in ZZ_n^*] Pr[y in ZZ_n^*] + Pr[W | y in.not ZZ_n^*] Pr[y in.not ZZ_n^*]. $
由以下观察即得结论：
$ Pr[W | y in ZZ_n^*] = upright(upright("uRSAadv"))[A, ell, e] $
以及
$ Pr[W | y in.not ZZ_n^*] = 1 >= upright(upright("uRSAadv"))[A, ell, e]. $]

上述定理表明，标准 RSA 假设蕴含一个 RSA 假设的变体，其中原像是从 $ZZ_n^*$ 而不是 $ZZ_n$ 中随机选取的。在练习 10.26 中，你需要证明其逆命题，即这一变体 RSA 假设蕴含标准 RSA 假设。

我们还需要以下技术性结果：给定 $y in ZZ_n^*$，以及一个与 $e$ 互素的整数 $f$ 和 $y^f$ 的一个 $e$ 次方根，我们可以容易地计算 $y$ 本身的 $e$ 次方根。为了直观感受这一结果，设 $e = 3$，$f = 2$。我们有 $w in ZZ_n^*$ 使得 $w^3 = y^2$。我们想计算 $x in ZZ_n^*$ 使得 $x^3 = y$。若置 $x := y/w$，则有
$ x^3 = y^3/w^3 = y^3/y^2 = y. $

#thm("10.6", title: "Shamir 技巧" )[存在一个有效算法，其输入为 $n, e, f, w, y$，其中 $n$ 是正整数，$e$ 和 $f$ 是互素的整数，$w$ 和 $y$ 是 $ZZ_n^*$ 中满足 $w^e = y^f$ 的元素，并输出 $x in ZZ_n^*$ 使得 $x^e = y$。]

#proof[利用扩展欧几里得算法（附录 A），我们计算整数 $s$ 和 $t$ 使得 $e s + f t = gcd(e, f)$，并输出 $x := y^s w^t$。若 $gcd(e, f) = 1$ 且 $w^e = y^f$，则
$ x^e = (y^s w^t)^e = y^(e s) w^(e t) = y^(e s) y^(f t) = y^(e s + f t) = y^1 = y. $]

#thm("10.7")[在 RSA 假设下，哈希函数 $H_"rsa"$ 是抗碰撞的。特别地，对于每一个寻找碰撞的对手 $A$，存在一个 RSA 对手 $B$，它是 $A$ 的一个简单包装，使得
#eqn("10.3")[$ upright(upright("CRadv"))[A, H_"rsa"] <= upright(upright("RSAadv"))[B, ell, e]. $]]

#proof[我们构造一个对手 $B$，它玩定理 10.5 中考虑的替代 RSA 攻击游戏。我们将证明 $upright(upright("CRadv"))[A, H_"rsa"] = upright(upright("uRSAadv"))[B, ell, e]$，于是定理便由定理 10.5 得出。

我们的 RSA 对手 $B$ 运行如下。它从其挑战者那里收到 $(n, y)$，其中 $n$ 是一个 RSA 模数，$y$ 是 $ZZ_n^*$ 中的随机元素。值 $e$、$n$、$y$ 定义了哈希函数 $H_"rsa"$，对手 $B$ 使用该哈希函数运行对手 $A$。假设 $A$ 找到了一个碰撞。这是一对输入 $(a, b) eq.not (a, b)$，满足
$ a^e y^b = (a)^e y^(b), $
我们可以将其改写为
$ (a/a)^e = y^(b - b). $
利用这个碰撞，$B$ 将计算 $y$ 的一个 $e$ 次方根。

注意 $b - b eq.not 0$，否则将有 $(a/a) = 1$，从而 $a = a$。还要注意，由于 $|b - b| < e$ 且 $e$ 是素数，必有 $gcd(e, b - b) = 1$。于是我们直接应用定理 10.6，取给定的 $n$、$e$、$y$，并令 $w := a/a$，$f := b - b$。]

== 对匿名 Diffie-Hellman 协议的攻击

Diffie-Hellman 密钥交换可以抵抗被动窃听者。然而，通常能够窃听流量的攻击者也能够注入自己的消息。在控制网络的主动对手面前，该协议会完全崩溃。主要原因是缺乏认证。Alice 建立了一个共享秘密，但她完全不知道这个秘密是与谁共享的。Bob 也是如此。主动攻击者可以利用这一点来暴露 Alice 和 Bob 之间的所有流量。这种攻击被称为中间人攻击（man in the middle attack），它对任何不包含认证的密钥交换协议都有效。其工作方式如下（见图 10.4）：

- Alice 向 Bob 发送 $(g, g^alpha)$。攻击者拦截该消息使其无法到达 Bob。他选取随机 $alpha arrow.l.r ZZ_n$ 并向 Bob 发送 $(g, g^(alpha))$。
- Bob 回复 $g^beta$。攻击者拦截该消息使其无法到达 Alice。他选取随机 $beta arrow.l.r ZZ_n$ 并向 Alice 发送 $g^(beta)$。
- 现在 Alice 计算密钥 $k_A := g^(alpha beta)$，Bob 计算密钥 $k_B := g^(alpha beta)$。攻击者同时知道 $k_A$ 和 $k_B$。

此时，Alice 以为 $k_A$ 是与 Bob 共享的密钥，并会用 $k_A$ 加密发给他的消息。Bob 对其密钥 $k_B$ 也一样。攻击者可以在两者之间充当代理。他截获 Alice 发来的每条消息 $c_i := E(k_A, m_i)$，将其重新加密为 $c_i arrow.l E(k_B, m_i)$ 并把 $c_i$ 转发给 Bob。他同样对 Bob 发给 Alice 的消息进行重新加密。通信信道对双方都正常工作，他们完全不知道这种代理转发的存在。然而，攻击者能够看到所有明文。

#fig("fig:10-4")[中间人攻击]

这种一般性攻击解释了为什么我们把抵抗窃听的密钥交换视为一个玩具问题。在这一模型下安全的协议，一旦对手能够篡改流量，就可能完全崩溃。我们将在第 21 章重新讨论这个问题，在那里我们设计抵抗主动攻击者的协议。

== Merkle 谜题：使用分组密码的密钥交换的部分解决方案

我们能用对称密钥原语构造安全的密钥交换协议吗？答案是可以，但所得协议非常低效。我们展示如何使用定义在 $(K, M)$ 上的分组密码 $E = (E, D)$ 进行密钥交换。Alice 和 Bob 想生成一个对手不知道的随机 $s in M$。他们使用一种称为 Merkle 谜题（Merkle puzzles，由 Merkle-Damgård 哈希范式中的同一位 Merkle 提出）的协议。该协议如图 10.5 所示，工作方式如下：

#prot("10.1", title: "Merkle 谜题" )[+ Alice 选取随机对 $(k_i, s_i) arrow.l.r K times M$，$i = 1, dots.h, L$。最优的 $L$ 值我们稍后确定。她构造 $L$ 个谜题，其中谜题 $P_i$ 定义为一个三元组：
$ P_i := (E(k_i, s_i), E(k_i, i), E(k_i, 0)). $
接着，她以随机顺序将这 $L$ 个谜题发送给 Bob。也就是说，她选取一个随机置换 $pi arrow.l.r "Perms"[{1, dots.h, L}]$ 并将 $(P_1, dots.h, P_L) := (P_(pi(1)), dots.h, P_(pi(L)))$ 发送给 Bob。

+ Bob 随机选取一个谜题 $P_j = (c_1, c_2, c_3)$，其中 $j arrow.l.r {1, dots.h, L}$。他通过暴力方式解谜，尝试所有密钥 $k in K$，直到找到一个满足
#eqn("10.4")[$ D(k, c_3) = 0. $]]

#fig("fig:10-5")[Merkle 谜题协议]

在极少数情况下，如果 Bob 找到两个不同的密钥都满足 (10.4)，他会向 Alice 表明协议失败，然后他们重新开始。否则，Bob 计算 $ell  arrow.l  D(k, c_2)$ 和 $s  arrow.l  D(k, c_1)$，并把 $ell$ 发回给 Alice。

3. Alice 找到谜题 $P_(ell)$ 并置 $s  arrow.l  s_(ell)$。此时双方都知道共享秘密 $s in M$。

显然，当协议成功终止时，双方就同一个秘密 $s in M$ 达成一致。此外，当 $|M|$ 远大于 $|K|$ 时，协议很可能成功终止，因为在这种情况下 (10.4) 很可能有唯一解。

该协议中各方的工作量如下：

$ "Alice 的工作量" = O(L), quad "Bob 的工作量" = O(|K|). $

因此，要使双方的工作量大致相同，需要取 $L approx |K|$。无论如何，$L$ 和 $K$ 的大小都必须在合理范围内，使双方能在合理时间内完成计算。例如，可以取 $L approx |K| approx 2^30$。使用 AES 时，可以通过将密钥的最高 98 位固定为零来强制 $K$ 的大小为 $2^30$。

_安全性。_ 对手能看到协议的完整记录，其中包括所有谜题以及 Bob 发送的量 $ell$。由于对手不知道 Bob 选了哪个谜题，直观上，他必须求解所有谜题，直到找到谜题 $P_(ell)$。因此，要恢复 $s in M$，对手必须求解 $L$ 个谜题，每个谜题需要 $O(|K|)$ 时间。总体而言，对手必须花费 $O(L|K|)$ 的时间。

通过把分组密码 $E$ 建模为理想密码（ideal cipher），就像我们在第 4.7 节中所做的那样，可以把这一论证严格化。我们可以假设 $|K|$ 是多项式有界的，而 $|M|$ 是超多项式的。那么分析表明，如果对手对理想密码最多进行 $Q$ 次询问，则其学到秘密 $s in M$ 的概率大约以 $Q/(L|K|)$ 为界。给出完整证明和精确界，是练习使用理想密码模型的一个很好的习题。

_性能。_ 假设我们取 $L approx |K|$。那么对手必须花费 $O(L^2)$ 的时间来攻破协议，而每个参与者只需花费 $O(L)$ 的时间。这在参与者的工作量与攻破协议的工作量之间给出了一个二次方的差距。严格来说，这并不满足我们的安全性定义——在常数工作量下，对手的优势约为 $1/L^2$，这是不可忽略不计的。更糟的是，在实际中，为了对坚定的攻击者达到合理的安全水平，必须把 $L$ 取得极大。这样得到的协议效率非常低。

尽管如此，Merkle 谜题协议非常优雅，展示了仅用分组密码能做什么。据说，Merkle 是在本科期间参加一个研讨班时想出这个巧妙协议的。教授给学生提供了选择：可以提交一篇研究论文来代替期末考试。Merkle 把他的密钥交换协议作为研究项目提交了。然而，这些想法超前于时代，教授拒绝了这篇论文。Merkle 仍然不得不参加期末考试。后来，在攻读博士学位时，Merkle 选择转到另一所学校，与 Martin Hellman 一起工作。

人们自然会问：基于分组密码的更好的密钥交换协议，能否在参与者与对手之间实现优于二次方的分离？遗憾的是，Impagliazzo 和 Rudich 的一个结果 [92] 表明，仅用分组密码无法实现更好的分离。

== 一个有趣的应用：累加器

在第 8.9 节中，我们看到 Alice 如何使用 Merkle 树对一个有序元组 $(x_1, dots.h, x_n) in X^n$ 做承诺。之后她可以向 Bob 证明 $x_i$ 是位置 $i$ 上的值，其中 $1 <= i <= n$ 由她任选，而每个这样的证明都是一串 $log_2 n$ 个哈希值。

本章开发的工具给出了一种截然不同的构造，它相对 Merkle 树有一些优势。这里我们的目标是展示 Alice 如何对一个无序集合 $S = {x_1, dots.h, x_n} subset.eq X$ 做承诺，使得她之后能向 Bob 证明某个特定的 $x in X$ 满足 $x in S$（成员证明，membership proof），或满足 $x in.not S$（非成员证明，non-membership proof）。这种同时支持成员证明和非成员证明的、针对无序集合的承诺方案称为累加器（accumulator）。如果向集合 $S$ 中添加元素很容易，则称该累加器为动态累加器（dynamic accumulator）。特别地，存在一个有效算法，其输入是对集合 $S$ 的承诺以及一个元素 $x in.not S$，输出对集合 $S := S union {x}$ 的承诺。

=== 未知阶群

我们使用一种称为未知阶群（group of unknown order）或 GUO 的代数工具来构造一个简单的动态累加器。GUO 是一个二元组 $(G, g)$，其中 $G$ 是一个有限阿贝尔群的描述，$g$ 是 $G$ 中的一个元素。顾名思义，从 $(G, g)$ 推出 $G$ 的大小应当是困难的。未知阶群由一个概率性群生成算法 $upright("GGen")$ 生成，调用方式为 $upright("GGen")() arrow.r (G, g)$。

如果从 $g$ 找到非平凡根是困难的，我们就说 $upright("GGen")$ 满足强 RSA 假设（strong RSA assumption）。特别地，应当难以找到一对 $(x, e) in G times ZZ$，使得 $x^e = g$ 且 $e in.not {plus.minus 1}$。对于对手 $A$，我们如下定义强 RSA 攻击游戏：游戏开始时运行 $(G, g)  arrow.l : upright("GGen")()$，并把 $(G, g)$ 发送给 $A$。然后 $A$ 输出 $(x, e)$，若 $x^e = g$ 且 $e in.not {plus.minus 1}$，则 $A$ 赢得游戏。如果没有有效对手能以不可忽略不计的优势赢得关于 $upright("GGen")$ 的强 RSA 攻击游戏，我们就说 $upright("GGen")$ 满足强 RSA 假设。

这个假设之所以称为强 RSA，是因为对手拿到 $g$ 后可以随意选择 $e$（只要 $e in.not {plus.minus 1}$）。在标准 RSA 假设（定义 10.5）中，对手拿到 $g$，必须对预先指定的 $e$ 求 $g$ 的 $e$ 次根。给对手选择 $e$ 的自由使对手的任务更容易。因此，假设这个看似更容易的问题是困难的，是一个比标准 RSA 更强的假设。

如果 $g$ 的阶是一个已知值 $u in ZZ$，那么强 RSA 假设显然不成立。对手可以选择某个与 $u$ 互素的整数 $v > 1$，计算 $x := g^(v^(-1) mod u)$，并输出二元组 $(x, v)$。于是 $x^v = g$，这就破坏了该假设。因此，要使强 RSA 成立，给定 $(G, g)$ 时，$g$ 在 $G$ 中的阶（甚至阶的某个倍数）必须是未知的。

有许多候选的未知阶群被认为满足强 RSA 假设。我们在第 10.3 节中见过一个例子：模 RSA 模数 $n = p q$ 的整数群 $ZZ_n^*$，其中 $n  arrow.l  "RSAGen"(ell, e)$，$ell$ 和 $e$ 为某些参数。特别地，$upright("GGen")$ 的运作方式如下：

$ upright("GGen")() = { n  arrow.l : "RSAGen"(ell, e), quad g  arrow.l : ZZ_n^*, quad "output" (n, g) }. $

$ZZ_n^*$ 的阶是 $phi(n) = (p-1)(q-1)$，据我们所知，仅给定 $n$ 时它是难以计算的。此外，强 RSA 假设被认为对这个 $upright("GGen")$ 成立。我们将在本节末尾讨论其他候选的未知阶群。

=== 一个累加器构造

假设未知阶群 $(G, g)$ 已经生成，并且为所有参与方所知。我们把 $(G, g)$ 作为该方案的公共参数。此外，累加器构造还需要一个抗碰撞哈希函数 $H : X arrow.r "Primes"(L)$，其中 $"Primes"(L)$ 是最小的 $L$ 个素数构成的集合：$"Primes"(L) := {2, 3, 5, dots.h, p_L}$，其中 $p_L$ 是第 $L$ 个素数。我们需要 $L$ 足够大，使得 $H$ 能够抗碰撞。取 $L = 2^256$ 就足够了。

GUO 累加器，即来自未知阶群的累加器，工作方式如下：

- Alice 如下对一个无序集合 $S = {x_1, dots.h, x_n} subset.eq X$ 做承诺：

#eqn("10.5")[
  $ C(S) := cases(
    e_i  arrow.l  H(x_i) quad "for" i in {1, dots.h, n},
    E  arrow.l  e_1 dot e_2 dots.h e_n in ZZ,
    "output" c := g^E,
  ) $
]

  她把 $c = C(S) in G$ 发送给 Bob，作为对整个集合 $S$ 的一个简短承诺。

  这个累加器显然是动态的：给定对集合 $S$ 的承诺 $c$ 以及一个元素 $x in.not S$，对 $S := S union {x}$ 的承诺就是 $c := c^(H(x))$。

- 关于 $c$ 的、针对 $x in X$ 的成员证明。Alice 持有 $(S, x)$，Bob 持有 $(c, x)$，Alice 想让 Bob 相信 $x$ 在 $S$ 中。注意，若 $x in S$，则 $beta := E/H(x)$ 是一个整数，其中 $E$ 在 (10.5) 中定义。

  - Alice 可以通过计算 $b  arrow.l  g^beta = g^(E/H(x)) in G$ 并输出简短证明 $pi_x := b$，向 Bob 证明 $x$ 在 $S$ 中。
  - Bob 通过检验 $b^(H(x)) = c$ 在 $G$ 中成立来验证证明 $pi_x = b$。

- 关于 $c$ 的、针对 $x in X$ 的非成员证明。Alice 持有 $(S, x)$，Bob 持有 $(c, x)$，Alice 想让 Bob 相信 $x$ 不在 $S$ 中。我们将在下面论证，若 $x in.not S$，则整数 $H(x)$ 和 $E$ 必定互素。于是可以用扩展欧几里得算法找到 $beta, gamma in ZZ$，使得

$ beta dot H(x) + gamma dot E = 1 quad "且" quad |gamma| <= H(x). $

  - Alice 通过计算 $b  arrow.l  g^beta$ 并输出简短证明 $pi_(¬x) := (b, gamma) in G times ZZ$，向 Bob 证明 $x$ 不在 $S$ 中。
  - Bob 通过检验 $b^(H(x)) dot c^gamma = g$ 来验证证明 $pi_(¬x) = (b, gamma)$。

这就是整个构造。如果对所有集合 $S subset.eq X$ 和所有 $x in X$，当 $x in S$ 时 Alice 能生成 $x$ 的成员证明，当 $x in.not S$ 时 Alice 能生成 $x$ 的非成员证明，我们就说该累加器是正确的（correct）。对于 GUO 累加器，若 $x in S$，Alice 总能生成 $x$ 的成员证明。然而，若 $x in.not S$，只有当 $gcd(H(x), E) = 1$ 时（其中 $E$ 在 (10.5) 中定义），Alice 才能生成非成员证明。让我们证明：要找到这样一个集合 $S$ 和 $x in.not S$ 使得 $gcd(H(x), E) > 1$ 是不可行的。论证分两步进行。第一，由于 $H(x)$ 是素数，这将意味着 $H(x)$ 必须是 $E$ 的某个素因子。第二，$H(x)$ 是 $E$ 的素因子的唯一可能是：存在某个 $y in S$ 使得 $H(x) = H(y)$。由于 $x in.not S$ 且 $y in S$，我们推出 $x in.not y$ 且 $H(x) = H(y)$。于是 $x$ 和 $y$ 构成 $H$ 的一个碰撞，这与 $H$ 的抗碰撞性矛盾。因此，若 $H$ 抗碰撞，则对任何显式的 $x in.not S$ 都有 $gcd(H(x), E) = 1$，且 Alice 能为这个 $x$ 生成非成员证明。我们得出结论：GUO 累加器是正确的，但其正确性依赖于 $H$ 的抗碰撞性。

=== GUO 累加器的安全性

如果一个正确的累加器满足：没有有效对手能对某个已承诺的集合 $S$ 和某个 $x in X$ 同时证明 $x in S$ 和 $x in.not S$，则称该累加器是安全的。更精确地说，没有有效对手能输出一个四元组 $(c, x, pi_x, pi_(¬x))$，使得 (i) $pi_x$ 是关于 $c$ 的、针对 $x$ 的有效成员证明，且 (ii) $pi_(¬x)$ 是关于 $c$ 的、针对 $x$ 的有效非成员证明。

对于 GUO 累加器，假设一个对手通过输出四元组 $(c, x, a, (b, gamma))$ 来攻破安全性，其中成员证明 $a$ 和非成员证明 $(b, gamma)$ 都是有效的。那么：

$ a^(H(x)) = c quad "且" quad b^(H(x)) dot c^gamma = g. $

左边的等式意味着 $(a^gamma)^(H(x)) = c^gamma$。把右边的等式中的 $c^gamma$ 替换为 $(a^gamma)^(H(x))$，得到 $(b dot a^gamma)^(H(x)) = g$，这就破坏了强 RSA 假设。由此可知，若强 RSA 假设对 $upright("GGen")$ 成立，则 GUO 累加器是安全的。

=== GUO 累加器的证明大小

GUO 累加器的成员证明和非成员证明都非常短；其大小与累加器中元素个数 $n$ 无关。这优于 Merkle 树证明，后者的证明大小随 $log_2 n$ 增长。在实际中，只要 $n > 256$，GUO 证明就比 Merkle 树证明更短。

GUO 累加器证明相对 Merkle 树证明还有另一个优势：Alice 可以把多个证明聚合成一个证明。假设 Alice 想证明 $x$ 和 $y$ 都在 $S$ 中，其中 $x in.not y$。Alice 可以通过产生单个证明 $pi_(x y) := b$ 来做到这一点，其中 $b  arrow.l  g^(E/(H(x) dot H(y))) in G$。Bob 通过检验 $b^(H(x) dot H(y)) = c$ 来验证该证明。因此，单个群元素就能让 Bob 相信 $x$ 和 $y$ 都在 $S$ 中。如有需要，Bob 可以从 $pi_(x y)$ 恢复单个证明 $pi_x$ 和 $pi_y$，只需计算 $pi_x  arrow.l  b^(H(y))$ 和 $pi_y  arrow.l  b^(H(x))$。因此，聚合证明 $b$ 纯粹是一种证明压缩机制，不会损害安全性。注意，Bob 验证聚合证明 $pi_(x y)$ 时需要做稍多一些的工作，因为指数 $H(x) dot H(y)$ 比通常情况稍大。

聚合证明的一个有趣性质是：任何人都可以聚合成员证明。假设 Carol 得到不同的 $x, y in S$，以及它们的成员证明 $pi_x = g^(E/H(x))$ 和 $pi_y = g^(E/H(y))$。Carol 可以利用定理 10.6 中描述的 Shamir 技巧，自己构造出简短的聚合证明 $pi_(x y) = g^(E/(H(x) dot H(y)))$。事实上，$pi_x^(H(x)) = pi_y^(H(y)) = g^E$，因此应用

定理 10.6 让 Carol 能够计算聚合证明 $pi_(x y) = g^E / (H(x) dot H(y))$。因此，任何人都可以把两个成员证明压缩成一个。
更一般地，Alice 可以只用一个群元素大小的证明来证明整个集合 $T$ 是 $S$ 的子集，即 $pi_T := g^E / (product_(x in T) H(x))$。朴素地看，由于验证证明所需的指数更大，Bob 验证证明的工作量会随 $|T|$ 线性增长。然而，借助额外的工具，Bob 验证证明的工作量可以降到与验证单个元素的成员证明大致相同（参见 [31, §4.2]）。非成员证明也可以类似地聚合：Alice 可以构造一个常数大小的证明来证明集合 T 与 S 不相交（即 T ∩ S = ∅）。这需要更复杂的技术，我们在此不展开（参见 [31, §4.2]）。
相比之下，Merkle 树证明无法聚合。对 t 个元素证明其属于或不属于某集合，所需的证明大小随 t 线性增长。

注记 10.1. 设 Alice 对一个大小为 n 的集合 S 作承诺，并希望为每个元素 x ∈ S 计算成员证明。朴素地看，这 n 个成员证明需要 O($n^2$) 的计算时间。然而，我们在习题 10.32 中将证明，Alice 可以在正比于 n log n 的时间内计算出全部 n 个成员证明。▮

_更多未知阶群。_ GUO 累加器需要一个未知阶群 $(G, g)$，其中没人知道群 $G$ 的阶。群 $ZZ_n^*$（其中 $n = p q$ 是 RSA 模数）是一个不错的候选。但它需要一个可信方生成两个素数 $p$ 和 $q$，发布 $n = p q$，然后销毁 $p$ 和 $q$。如果可信方没有销毁 $p$ 和 $q$，它就可以为 GUO 累加器伪造成员和非成员证明，如习题 10.31 所讨论的。
如果我们能有一个不需要可信初始化的未知阶群就更好了。一种选择是使用群 $ZZ_n$，其中 $n$ 是一个足够大的随机整数，大到没人能分解 $n$。这样，没人知道 $ZZ_n$ 的大小。遗憾的是，为确保随机整数 $n$ 以高概率难以分解，$n$ 需要超过六万比特长。这会使群运算非常慢，且群元素相当大。
更好的选择是使用代数数论中的一类群，称为理想类群。特别地，虚二次域的类群由一个称为判别式的负整数 $Delta$ 定义。一旦 $Delta$ 固定，类群（记作 $"Cl"(Delta)$）就完全确定了。在密码应用中，通常取 $Delta$ 为满足 $Delta equiv 1 (mod 4)$ 的负素数。此时群的大小约为 $|Delta|^(1\/2)$。已知的计算 $"Cl"(Delta)$ 大小的最好算法需要关于 $log |Delta|$ 的亚指数时间。实践中，选择判别式 $Delta$ 为一个随机的 2048 比特素数似乎足以得到一个未知阶群。关于在理想类群中做计算，参见 [43]。
使用 $"Cl"(Delta)$ 的一个注意事项是：该群中存在计算平方根的高效算法 [37]。因此，我们需要修改强 RSA 假设，要求敌手输出中的指数 $e$ 满足 $|e| > 2$。此外，还需把数 2 从 GUO 累加器所用哈希函数 $H$ 的取值范围中移除。

== 注记

== 习题

_10.1（计算无界敌手）._ 证明匿名密钥交换协议 P（如定义 10.1）不可能抵抗计算无界的敌手。这解释了为什么本章所有协议都必须依赖计算性假设。

_10.2（密钥交换需要双方都提供随机性）._ 考虑两个概率机器 A 与 B 之间的匿名密钥交换协议 P（如定义 10.1）。假设其中一台机器是确定性的，即参与协议时不使用任何随机比特。证明协议 P 不可能安全：存在敌手 A 使得 AnonKEadv[A, P] = 1。这解释了为什么本章所有协议中双方都必须随机化。

_10.3（DDH PRG）._ 设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。考虑如下定义在 $(Z_q^2, G^3)$ 上的 PRG：
#align(center)[$G(alpha, beta) := (g^alpha, g^beta, g^(alpha beta))$]
假设 G 中 DDH 成立，证明 G 是安全 PRG。

_10.4（Naor–Reingold PRF）._ 设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。我们来证明如下定义在 $(Z_q^(n+1), {0, 1}^n, G)$ 上的 PRF 在 DDH 成立于 $G$ 时是安全的：
#align(center)[$F_"NR"((alpha_0, alpha_1, dots.h, alpha_n), (x_1, dots.h, x_n)) := g^(alpha_0 dot alpha_1^(x_1) dots.h dot alpha_n^(x_n))$]
这个安全 PRF 称为 Naor–Reingold PRF。

(a) 我们借助习题 4.18 证明 $F_(upright("NR"))$ 的安全性。首先证明 $F_(upright("NR"))$ 是一个由 PRG $G_(upright("NR"))(alpha, g^beta) := (g^beta, g^(alpha beta))$ 构造出的增强树构造。

(b) 其次，在 DDH 成立于 G 的假设下，证明 $G_(upright("NR"))$ 满足习题 4.18 部分 的前提条件。使用习题 10.11 的结果。

$F_(upright("NR"))$ 的安全性由此由习题 4.18 部分 得出。

讨论：参见习题 11.2，它基于 DDH 假设给出了一个更简单的 PRF，但在随机预言机模型下。

_10.5（CDH 的随机自归约（一））._ 考虑由 $g in G$ 生成的素数阶 $q$ 的具体循环群 $G$。对 $u = g^alpha in G$ 和 $v = g^beta in G$，定义 $[u, v] = g^(alpha beta)$，即 CDH 问题实例的解。考虑从 G² 到 G² 的随机化映射，把 (u, v) 映到 (ũ, v)，其中
#align(center)[$rho arrow.l.r.double^R upright("bb")(Z)_q, quad u"~" arrow.l.r.double g^rho u$]
证明：

(a) ũ 在 G 上均匀分布；

$ (b) [ũ, v] = [u, v]  dot  v^rho。 $

_10.6（CDH 的随机自归约（二））._ 接上题，设 A 是在随机输入上以成功概率 ε 求解 CDH 问题的高效算法。也就是说，若 u, v ∈ G 随机选取，则 Pr[A(u, v) = [u, v]] = ε，其中概率取遍 u 与 v 的随机选取以及 A 所做的一切随机选择。利用 A 构造一个高效算法 B，使其对所有输入都以成功概率 ε 求解 CDH 问题。更准确地说，对所有 u, v ∈ G，有 Pr[B(u, v) = [u, v]] = ε，其中概率现在只取遍 B 所做的随机选择。

注记：如果我们对同一输入多次迭代 $B$，比如迭代 $n ceil(1\/epsilon)$ 次，那么至少有一次迭代以概率 $1 - (1 - epsilon)^(n ceil(1\/epsilon)) >= 1 - exp(-n)$ 输出正确结果 $[u, v]$。遗憾的是，在 DDH 成立的假设下，我们将无从知道这些输出中哪一个是正确结果。

_10.7（DDH 的另一种刻画）._ 设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。设 $P$ 为 $G^3$ 上的均匀分布。设 $P_(upright("dh"))$ 为所有 DH 三元组 $(g^alpha, g^beta, g^(alpha beta))$ 构成的集合上的均匀分布。设 $P_(upright("ndh"))$ 为所有非 DH 三元组 $(g^alpha, g^beta, g^gamma)$（$gamma != alpha beta$）构成的集合上的均匀分布。

(a) 证明 P 与 $P_(upright("ndh"))$ 之间的统计距离（如定义 3.5）为 1/q。

(b) 利用部分，在 DDH 假设下推导出 $P_(upright("dh"))$ 与 $P_(upright("ndh"))$ 是计算不可区分的（如定义 3.4）。特别地，证明对每个敌手 A，有 Distadv[A, $P_(upright("dh"))$, $P_(upright("ndh"))$] ≤ DDHadv[A, G] + 1/q。

_10.8（DDH 的随机自归约（一））._ 考虑由 g ∈ G 生成的素数阶 q 的具体循环群 G。设 DH 为所有 DH 三元组的集合，即
#align(center)[$"DH" := {(g^alpha, g^beta, g^(alpha beta)) ∈ upright("bb")(G)^3 : alpha, beta ∈ upright("bb")(Z)_q}$]
对固定的 u ∈ G，设 $T_u$ 为 G³ 中第一坐标为 u 的子集。考虑从 G³ 到 G³ 的随机化映射，把 (u, v, w) 映到 (u, v_, w_)，其中
#align(center)[$sigma arrow.l.r.double^R upright("bb")(Z)_q, quad tau arrow.l.r.double^R upright("bb")(Z)_q, quad v"*" arrow.l.r.double g^sigma v^tau, quad w"*" arrow.l.r.double u^sigma w^tau$]
证明：

(a) 若 (u, v, w) ∈ DH，则 (u, v_, w_) 在 DH ∩ $T_u$ 上均匀分布；

(b) 若 (u, v, w) ∉ DH，则 (u, v_, w_) 在 $T_u$ 上均匀分布。

_10.9（DDH 的随机自归约（二））._ 接上题，考虑从 G³ 到 G³ 的随机化映射，把 (u, v, w) 映到 (ũ, v, w̃)，其中
#align(center)[$rho arrow.l.r.double^R upright("bb")(Z)_q, quad u"~" arrow.l.r.double g^rho u, quad w"~" arrow.l.r.double v^rho w$]
证明：

(a) ũ 在 G 上均匀分布；

(b) (u, v, w) ∈ DH ⟺ (ũ, v, w̃) ∈ DH；

(c) 若把上题的随机化映射作用于 (ũ, v, w̃)，得到三元组 (ũ, v_, w̃_)，则：

- 若 (u, v, w) ∈ DH，则 (ũ, v_, w̃_) 在 DH 上均匀分布；
- 若 (u, v, w) ∉ DH，则 (ũ, v_, w̃_) 在 G³ 上均匀分布。

_10.10（DDH 的随机自归约（三））._ 接上题，证明如下结论。设 A 是一个以三个群元素为输入、输出一个比特的高效算法，且满足：若 α, β, γ ∈ $Z_q$ 随机选取，则
#align(center)[$abs(Pr[A(g^alpha, g^beta, g^(alpha beta)) = 1] - Pr[A(g^alpha, g^beta, g^gamma) = 1]) = epsilon$]
其中概率取遍 α, β, γ 的随机选取以及 A 所做的一切随机选择。假设 1/ε 是多项式有界的，证明如何利用 A 构造高效算法 B，使其对所有输入 都以可忽略的错误概率正确判定 (u, v, w) 是否属于 DH。也就是说，敌手 B 可以输出错误答案，但对所有输入，其答案错误的概率应是可忽略的。
提示：使用 Chernoff 界。

_10.11（Multi-DDH（一））._ 设 G 是由 g ∈ G 生成的素数阶 q 循环群。设 n 和 m 为正整数。定义 $G^(n + 2 n m)$ 上的如下两个分布：
#align(center)[$"D": quad g^(alpha_i) (i = 1, dots.h, n), quad g^(beta_(upright("ij"))), quad g^(alpha_i beta_(upright("ij"))) (i = 1, dots.h, n, j = 1, dots.h, m)$]
以及
#align(center)[$"R": quad g^(alpha_i) (i = 1, dots.h, n), quad g^(beta_(upright("ij"))), quad g^(gamma_(upright("ij"))) (i = 1, dots.h, n, j = 1, dots.h, m)$]
其中诸 $alpha_i$、$beta_j$、$gamma_(i j)$ 在 $Z_q$ 上独立均匀分布。证明在 DDH 假设下 D 与 R 是计算不可区分的（如定义 3.4）。特别地，证明对每个区分 D 与 R 的敌手 A，存在 DDH 敌手 B（它是 A 的一个初等包装）使得
#align(center)[$("Dist")^("adv")[A, "D", "R"] <= 1/q + ("DDH")^("adv")[B, upright("bb")(G)]$]
提示：应用习题 10.7、10.8 和 10.9。

_10.12（Multi-DDH（二））._ 设 G 是由 g ∈ G 生成的素数阶 q 循环群。设 n ≤ m 为正整数。定义 $G^(n dot m+n+m)$ 上的如下两个分布：
#align(center)[$"D": quad g^(alpha_i) (i = 1, dots.h, n), quad g^(beta_j) (j = 1, dots.h, m), quad g^(alpha_i beta_j) (i = 1, dots.h, n, j = 1, dots.h, m)$]
以及
#align(center)[$"R": quad g^(alpha_i) (i = 1, dots.h, n), quad g^(beta_j) (j = 1, dots.h, m), quad g^(gamma_(upright("ij"))) (i = 1, dots.h, n, j = 1, dots.h, m)$]
其中诸 $alpha_i$、$beta_j$、$gamma_(i j)$ 在 $Z_q$ 上独立均匀分布。证明在 DDH 假设下 D 与 R 是计算不可区分的（如定义 3.4）。特别地，证明对每个区分 D 与 R 的敌手 A，存在 DDH 敌手 B（它是 A 的一个初等包装）使得
#align(center)[$("Dist")^("adv")[A, "D", "R"] <= n dot (1/q + ("DDH")^("adv")[B, upright("bb")(G)])$]
提示：先用习题 10.7 与习题 10.8 的结果对 n = 1 的情形给出证明，然后用混合论证推广到任意 n。

讨论：该结果给出一个基于 DDH 的 PRG G，定义在 ($Z_q^(n+m)$, $G^(n dot m+n+m)$) 上，具有不错的扩展率：
#align(center)[$G({alpha_i}_(i=1)^n, {beta_j}_(j=1)^m) := ({g^(alpha_i)}_(i=1)^n, {g^(beta_j)}_(j=1)^m, {g^(alpha_i beta_j)}_(i=1,dots.h,n,j=1,dots.h,m))$]
读者还应将本题与上一题比较：本构造的安全性随 n 线性下降，而上一题构造的安全性随 n 增大完全不下降。

_10.13（矩阵 DDH）._ 设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。设 $n$ 和 $m$ 为正整数，且 $n <= m$。对 $A = alpha_(i j) in Z_q^(n times m)$（即 $A$ 是元素取自 $Z_q$ 的 $n times m$ 矩阵），令 $g^A$ 为第 $i$ 行第 $j$ 列为群元素 $g^(alpha_(i j))$ 的 $n times m$ 矩阵。对 $k = 1, dots.h, n$，定义随机变量 $R^((k))$ 为在 $Z_q$ 上所有秩至多为 $k$ 的 $n times m$ 矩阵上均匀分布的随机矩阵。设 $1 <= k_1 < k_2 <= n$。证明在 DDH 下 $g^(R^((k_1)))$ 与 $g^(R^((k_2)))$ 是计算不可区分的。特别地，证明对每个区分 $g^(R^((k_1)))$ 与 $g^(R^((k_2)))$ 的敌手 $A$，存在 DDH 敌手 $B$（它是 $A$ 的一个初等包装）使得
#align(center)[$("Dist")^("adv")[A, g^(R^((k_1))), g^(R^((k_2)))] <= (k_2 - k_1) dot (1/q + ("DDH")^("adv")[B, upright("bb")(G)])$]
提示：使用如下事实：若 $A in Z_q^(n times m)$ 是秩为 $k$ 的固定矩阵，且 $U in Z_q^(n times n)$ 与 $V in Z_q^(m times m)$ 是随机可逆矩阵，则矩阵 $U A V in Z_q^(n times m)$ 在所有秩为 $k$ 的 $n times m$ 矩阵上均匀分布。你也可以尝试证明这个事实，它并不太难。

讨论：取 k₁ = 1 与 k₂ = n 时，该结果与习题 10.12 几乎相同。从这个意义上说，本题是习题 10.12 的推广。

_10.14（基于 DDH 的陷门函数）._ 设 $q := |G|$ 且 $n >= 2 log_2 q$。在本习题中我们构造定义在 $(X, Y)$ 上的陷门函数方案 $(G, F, I)$，其中 $X := {0, 1}^n$ 且 $Y := G^n$。安全性由 $G$ 中的 DDH 得出。方案如下工作：

- 算法 $G$ 选择随机矩阵 $A arrow.l^R Z_q^(n times n)$，输出 $"pk" arrow.l g^A in G^(n times n)$ 以及 $"sk" arrow.l A^(-1) in Z_q^(n times n)$（记号 $g^A$ 见上题）。注意 $A$ 以压倒性概率可逆，因此 $"sk"$ 良定义。
- 对 $"pk" = g^A$ 和 $x in X$，定义 $F("pk", x) := g^(A dot x) in Y$。

(a) 说明如何用 $"sk"$ 求函数的逆：给定输入 $"sk"$ 与 $y := g^(A dot x) in Y$，说明如何计算 $x in X$。

(b) 证明若 DDH 在 G 中成立，则该函数在定义 10.3 的意义下是单向的。
提示：利用习题 10.13 和 DDH 假设论证：若把公钥矩阵 $A in Z_q^(n times n)$ 换成秩为 1 的随机矩阵 $A' in Z_q^(n times n)$，求逆敌手的优势只受到可忽略的影响。做完这个替换后，利用 $n >= 2 log_2 q$ 的假设论证：很可能存在多个 0/1 向量 $x' in X$ 使得 $F("pk", x) = F("pk", x')$，从而敌手很可能选错逆元。

讨论：这个陷门函数与 RSA 陷门置换颇为不同。特别地，目前尚不知道如何在不先采样原像的情况下从其像中随机采样。这使它无法用于某些关键应用，例如第 13.3 节讨论的全域哈希签名。

_10.15（陷门测试）._ 考虑由 $g in G$ 生成的素数阶 $q$ 的具体循环群 $G$。设 $u in G$，$f : G -> G^3$。令
#align(center)[$sigma arrow.l.r.double^R upright("bb")(Z)_q, quad tau arrow.l.r.double^R upright("bb")(Z)_q, quad u"bar" arrow.l.r.double g^sigma u^tau, quad (v, w, w"bar") arrow.l.r.double f(u"bar")$]
设 $S$ 为事件“$(u, v, w)$ 与 $(u"bar", v, w"bar")$ 都是 DH 三元组”。设 $T$ 为事件 $w"bar" = v^sigma w^tau$。证明：

(a) $u"bar"$ 在 $G$ 上均匀分布；

(b) $Pr[S and not T] = 0$；

(c) $Pr[not S and T] <= 1/q$。

注记：这一结果给出了一种陷门测试。设给定一个群元素 u ∈ G（它可以随机选取或由敌手选取）。那么我们可以生成随机元素 ū 以及一个“陷门”。利用该陷门，给定群元素 v, w, w̄ ∈ G（可能由敌手以依赖 ū 的方式选取），我们可以可靠地检验 与 (ū, v, w̄) 是否都是 DH 三元组——尽管我们既不知道 $upright("DLog")_g$(u) 也不知道 $upright("DLog")_g$(ū)，甚至无法判断 或 (ū, v, w̄) 各自是否是 DH 三元组。这一相当技术性的结果有若干漂亮的应用，其中一个将在下一题中展开。

_10.16（CDH 自纠错器）._ 考虑由 $g in G$ 生成的素数阶 $q$ 的具体循环群 $G$。设 $A$ 是具有如下性质的高效算法：若 $alpha, beta in Z_q$ 随机选取，则 $Pr[A(g^alpha, g^beta) = g^(alpha beta)] = epsilon$。这里的概率取遍 $alpha$ 与 $beta$ 的随机选取以及 $A$ 所做的一切随机选择。假设 $1\/epsilon$ 是多项式有界的且 $|G|$ 是超多项式的，证明如何利用 $A$ 构造高效算法 $B$，使其在所有输入上以可忽略的错误概率求解 CDH 问题；也就是说，在每一输入 $(g^alpha, g^beta)$ 上，算法 $B$ 输出单个群元素 $w$，且 $w != g^(alpha beta)$ 的概率可忽略（该概率只取遍 $B$ 所做的随机选择）。

下面是 B 在输入 上可能如何工作的一个高层概要：

以某种方式选取 ū ∈ G
以某种方式利用 A 生成群元素列表 L, L̄
对 L 中的每个 w 和 L̄ 中的每个 w̄：
    若 (u, v, w) 与 (ū, v, w̄) 都是 DH 三元组，则
        输出 w 并停止
输出任意一个群元素

如上所述，该算法并未完全指定。尽管如此，你可以利用这个粗略框架，结合习题 10.5 的 CDH 随机自归约和习题 10.15 的陷门测试来证明所需结论。

为完成下一题，我们需要如下来自复杂性理论的概念：

- 若存在确定性算法 R，通过对一个在所有输入上求解问题 B 的子例程的调用来在所有输入上求解问题 A，且 R 的运行时间（不计 B 的子例程的运行时间）是输入长度的多项式，则称问题 A 可确定性多项式时间归约到问题 B。
- 若 A 可确定性多项式时间归约到 B 且 B 可确定性多项式时间归约到 A，则称 A 与 B 是确定性多项式时间等价的。

_10.17（与 CDH 等价的问题）._ 考虑由 g ∈ G 生成的素数阶 q 的具体循环群 G。证明下列问题是确定性多项式时间等价的：

(a) 给定 $g^alpha$ 和 $g^beta$，计算 $g^(alpha beta)$（这就是计算性 Diffie–Hellman 问题）。

(b) 给定 $g^alpha$，计算 $g^(alpha^2)$。

(c) 给定 $g^alpha$（$alpha != 0$），计算 $g^(1\/alpha)$。

(d) 给定 $g^alpha$ 和 $g^beta$（$beta != 0$），计算 $g^(alpha\/beta)$。

注意所有问题实例都相对于同一个群 G 与生成元 g ∈ G 定义。

_10.18（系统参数）._ 在表述离散对数攻击博弈 10.4 时，我们假定 G 的描述（包括 g ∈ G 和 q）是系统参数，它在系统建立时一次性生成并被所有参与方共享。该参数可能通过某个随机化过程生成，此时优势 ε = DLadv[A, G] 是一个关于系统参数的选取、挑战者对 α ∈ $Z_q$ 的随机选取以及敌手一切随机选择的概率。于是我们可以把系统参数看作随机变量 Λ，而对任一具体系统参数 Λ₀，可考虑在 Λ = Λ₀ 条件下的条件优势 ε(Λ₀)，它只是关于挑战者对 α ∈ $Z_q$ 的随机选取以及敌手一切随机选择的概率。我们称 Λ₀ 为“脆弱”参数，若 ε(Λ₀) ≥ ε/2。

(a) 证明 Λ 是脆弱参数的概率至少为 ε/2。
注意，即使敌手能攻破关于随机生成的系统参数的 DL，也可能存在许多具体系统参数使敌手不能或不愿攻破 DL（不妨想象一个无所不能却反复无常的敌手，它干脆拒绝在他觉得不合意的某些群和生成元上攻破 DL）。然而本结果表明，仍然存在不可忽略比例的脆弱系统参数使敌手攻破 DL。

(b) 对 CDH 问题陈述并证明一个类似结果。

(c) 对 DDH 问题陈述并证明一个类似结果。

_10.19（生成元的选取）._ 在表述 DL、CDH 和 DDH 假设时，我们使用由 g ∈ G 生成的素数阶 q 循环群 G，但并不规定 g 如何选取。事实上，选取一个能带来更高效实现的特定 g 可能是人们所希望的。可以设想，这样的 g 可能是一个使敌手更容易攻破 DL、CDH 或 DDH 假设的“弱”生成元。因此为保险起见，我们可以坚持生成元 g 在 G\\{1} 上均匀分布。若这样做，我们就得到新的假设，分别称为 rDL、rCDH 与 rDDH 假设。证明：

(a) rDL 与 DL 假设等价；

(b) rCDH 与 CDH 假设等价；

(c) DDH 假设蕴含 rDDH 假设。

提示：一开始你可以先考虑使用一个具体群的情形，然后把结果推广以涵盖渐近攻击博弈（见第 10.5.2 节）的所有方面，包括安全参数与系统参数（群在系统建立时选取）。

注记：目前尚不知道 rDDH 假设是否蕴含 DDH 假设，因此对使用 DDH 假设的应用而言，使用随机生成元似乎最为稳妥。

_10.20（关系查找与离散对数同样困难）._ 设 $G$ 是素数阶 $q$ 的循环群，$n$ 是多项式有界的参数。关系查找算法 $A$ 以 $(g_1, dots.h, g_n) in G^n$ 为输入，输出 $alpha := (alpha_1, dots.h, alpha_n) in Z_q^n$ 使得 $g_1^(alpha_1) dots.h g_n^(alpha_n) = 1$，其中 $alpha != (0, dots.h, 0)$。这样的 $alpha in Z_q^n$ 称为 $g_1, dots.h, g_n in G$ 的一个关系。我们来证明：在随机一组群元素中找关系的难度不低于在 $G$ 中计算离散对数。对关系查找算法 $A$、随机生成元 $(g_1, dots.h, g_n) arrow.l^R G^n$ 以及 $(alpha_1, dots.h, alpha_n) arrow.l^R A(g_1, dots.h, g_n)$，定义
#align(center)[$("REL")^("adv")[A, upright("bb")(G)] := Pr[g_1^(alpha_1) dots.h dot g_n^(alpha_n) = 1]$]
证明：对每个关系查找算法 A，存在 DL 敌手 B（它是 A 的一个初等包装）使得
#align(center)[$("REL")^("adv")[A, upright("bb")(G)] <= ("DL")^("adv")[B, upright("bb")(G)] + 1/q$]
_10.21（由离散对数得到抗碰撞性）._ 设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群，$n$ 是多项式有界的参数。我们定义一个定义在 $(Z_q^n, G)$ 上的哈希函数 $H$。该哈希函数由群 $G$ 以及随机选取的 $n$ 个群元素 $g_1, dots.h, g_n in G$ 参数化。对 $(alpha_1, dots.h, alpha_n) in Z_q^n$，定义
#align(center)[$H(alpha_1, dots.h, alpha_n) := g_1^(alpha_1) dots.h dot g_n^(alpha_n)$]
我们的目标是证明：在 $G$ 的 DL 假设下 $H$ 是抗碰撞的。针对 $H$ 的碰撞查找敌手 $A$ 以 $(g_1, dots.h, g_n) in G^n$ 为输入并输出 $H$ 的一个碰撞。利用习题 10.20 证明：对每个针对 $H$ 的碰撞查找敌手 $A$，存在 DL 敌手 $B$（它是 $A$ 的一个初等包装）使得
#align(center)[$("CR")^("adv")[A, H] <= ("DL")^("adv")[B, upright("bb")(G)] + 1/q$]
注意该结果是第 10.6.1 节抗碰撞哈希函数的推广。

*10.22（$Z_p$ 中的抗碰撞性）.* 本习题要求你证明第 8.5.1 节给出的哈希函数在适当的 DL 假设下是抗碰撞的。我们把问题表述得更精确一些。设 p 是大素数且 q := (p − 1)/2 也是素数。

素数 $q$ 称为 Sophie Germain 素数，而 $p$ 有时被称为“强”素数。这类素数在密码学中常常非常便于使用。设 $x$ 是在范围 $[2, q]$ 中随机选取的整数，$y$ 是在范围 $[1, q]$ 中随机选取的整数。这些参数定义了一个哈希函数 $H$，它以 $[1, q]$ 中的两个整数为输入，输出 $[1, q]$ 中的一个整数，如式 (8.3) 所规定。设 $G$ 为 $ZZ_p^*$ 中阶为 $q$ 的子群，并考虑针对随机选取的生成元的 $G$ 上的离散对数（DL）假设。证明在该 DL 假设下 $H$ 是抗碰撞的。

提示：利用如下事实：把 $alpha in ZZ_p^*$ 映到 $alpha^2 in ZZ_p^*$ 的映射是一个群同态，其像为 $G$，核为 $plus.minus 1$；同时利用在 $ZZ_p^*$ 中存在求平方根的有效算法这一事实。

#exer("10.23", title: "一个被攻破的抗碰撞哈希函数（CRHF）" )[
  考虑上一练习中哈希构造的如下变体。设 $p$ 是一个大素数，使得 $q := (p-1)/2$ 也是素数。设 $x$ 和 $y$ 是在范围 $[2, p-2]$ 中随机选取的整数（因此它们都不能是 $plus.minus 1 (mod p)$）。这些参数定义了一个哈希函数 $H$，它以 $[1, p-1]$ 中的两个整数为输入，输出 $[1, p-1]$ 中的一个整数，如下所示：
  $ H(a, b) := x^a y^b mod p. $
  给出一个有效的确定性算法，它以上述 $p, x, y$ 为输入，并计算出相应的 $H$ 的一个碰撞。你的算法应当对所有输入 $p, x, y$ 都有效。
]

#exer("10.24", title: "偶数阶群中 DDH 是容易的" )[
  我们已将 DL、CDH 和 DDH 假设限制在素数阶群 $G$ 上。考虑阶为偶数 $q$ 的循环群 $G$（生成元 $g in G$）上的 DDH 假设。除了去掉 $q$ 为素数的限制之外，攻击游戏与攻击游戏 10.6 完全相同。给出一个有效对手，它在求解 $G$ 上的 DDH 时优势为 $1/2$。

  注记：对于素数 $p > 2$，群 $ZZ_p^*$ 是阶为偶数 $p-1$ 的循环群。本练习表明 DDH 假设在该群中不成立。练习 10.23 给出了将我们限制在素数阶群上的另一个理由。另见练习 16.2 中对该结果的一个推广。
]

#exer("10.25", title: "RSA 变体（I）" )[
  设 $n$ 是由 $upright("RSAGen")(l, e)$ 生成的 RSA 模数。设 $X$ 和 $X^*$ 为随机变量，其中 $X$ 在 $ZZ_n$ 上均匀分布，$X^*$ 在 $ZZ_n^*$ 上均匀分布。证明统计距离 $Delta[X, X^*]$ 小于 $2^(-(l-2))$。
]

#exer("10.26", title: "RSA 变体（II）" )[
  在定理 10.5 中，我们考虑了 RSA 假设的一个变体，其中挑战者从 $ZZ_n^*$ 而非 $ZZ_n$ 中随机选取原像 $x$。该定理表明标准 RSA 假设蕴含这一变体 RSA 假设。在本练习中，你要证明其逆命题。具体而言，证明对每个对手 $A$，有
  $ upright("RSAadv")[A, l, e] <= "uRSA"upright("adv")[B, l, e] + 2^(-(l-2)). $

  提示：利用上一练习的结果。
]

#exer("10.27", title: "一个基于 RSA 的正规陷门置换方案" )[
  如第 10.3 节所讨论的，我们基于 RSA 的陷门置换方案并不完全满足我们的定义，原因仅仅在于它作用的定义域随公钥而变化。本练习给出一种修补方法。设 $l$ 和 $e$ 是用于 RSA 密钥生成的参数，设 $G$ 为密钥生成算法，它输出一对 $(upright("pk"), upright("sk"))$。回忆 $upright("pk") = (n, e)$，其中 $n$ 是 RSA 模数，即两个 $l$ 比特素数的乘积，$e$ 是加密指数。私钥为 $upright("sk") = (n, d)$，其中 $d$ 是与加密指数 $e$ 相对应的解密指数。

  选取一个参数 $L$，它远大于 $2^l$，使得 $n/2^L$ 可忽略不计。设 $X$ 是范围 $[0, 2^L)$ 中的整数集合。我们将给出一个定义在 $X$ 上的陷门置换方案 $(G, F^*, I^*)$。函数 $F^*$ 接受两个输入：如上的公钥 $upright("pk")$ 和一个整数 $x in X$，并输出一个整数 $y in X$，计算如下。将 $x$ 除以 $n$，得到整数商 $Q$ 和余数 $R$，使得 $x = n Q + R$ 且 $0 <= R < n$。若 $Q > 2^L/n - 1$，则令 $S := R$；否则，令 $S := R^e mod n$。最后，令 $y := n Q + S$。

  + 证明 $F^*(upright("pk"), dot)$ 是 $X$ 上的一个置换，并给出一个有效的求逆函数 $I^*$，使得对所有 $x in X$ 满足 $I^*(upright("sk"), F^*(upright("pk"), x)) = x$。
  + 证明在 RSA 假设下，$(G, F^*, I^*)$ 是单向的。
]

#exer("10.28", title: "RSA 的随机自归约" )[
  假设我们运行 $(n, d) arrow.l.r.double upright("RSAGen")(l, e)$。可能存在“弱”RSA 模数 $n$，对手能以某个概率 $epsilon$ 攻破其 RSA 假设。更精确地说，假设存在一个有效算法 $A$，使得对任何这样的“弱”模数 $n$，若 $x in ZZ_n^*$ 是随机选取的，则 $Pr[A(x^e) = x] >= epsilon$，其中概率取遍 $x$ 的随机选取以及 $A$ 所做的任何随机选择。利用 $A$，构造一个有效算法 $B$，使得对每个“弱”模数 $n$ 和每个 $x in ZZ_n$，都有 $Pr[A(x^e) = x] >= epsilon$，其中现在的概率仅取自 $B$ 所做的随机选择。

  提示：利用从 $ZZ_n^*$ 到 $ZZ_n^*$ 的随机化映射，它把 $y$ 映到 $tilde(y)$，其中 $r arrow.l.r.double ZZ_n^*$，$tilde(y) arrow.l.r.double r^e y$。证明对每个 $y in ZZ_n^*$，值 $tilde(y)$ 在 $ZZ_n^*$ 上均匀分布。
]

#exer("10.29", title: [$n$-乘积 CDH])[
  设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 的循环群。下面的攻击游戏定义了 $n$-乘积 CDH 问题（这里 $n$ 是一个多项式有界的参数，不必是常数）。

  挑战者首先选取 $alpha_i arrow.l.r.double ZZ_q$，$i = 1, dots.h, n$。然后对手进行一系列查询。在每次查询中，对手提交一个真子集 $S subset.neq {1, dots.h, n}$，挑战者回应以
  $ g^(product_(i in S) alpha_i). $

  若对手输出
  $ g^(alpha_1 dots.h alpha_n), $
  则对手赢得该游戏。

  我们将求解 $n$-乘积 CDH 问题的困难性与另一个问题，即 $n$-幂 CDH 问题，联系起来。在该问题的攻击游戏中，挑战者首先选取 $alpha arrow.l.r.double ZZ_q^*$，并把
  $ g, g^alpha, dots.h, g^(alpha^(n-1)) $
  交给对手。若对手输出 $g^(alpha^n)$，则对手赢得该游戏。

  证明：如果存在一个有效对手 $A$ 以不可忽略的概率攻破 $n$-乘积 CDH，那么存在一个有效对手 $B$ 以不可忽略的概率攻破 $n$-幂 CDH。
]

#exer("10.30", title: "陷门抗碰撞性" )[
  我们来证明第 10.6 节中给出的抗碰撞哈希函数 $H_"dl"$ 和 $H_"rsa"$ 是陷门抗碰撞的。

  + 回忆 $H_"dl"$ 定义为 $H_"dl"(alpha, beta) := g^alpha h^beta in G$，其中 $g$ 和 $h$ 是在建立阶段选取的参数。证明任何知道 $h$ 以 $g$ 为底的离散对数（即陷门）的人都能攻破 $H_"dl"$ 的第二原像抗性。也就是说，给定 $(alpha, beta)$ 作为输入以及陷门，就可以有效地计算出一个 $(alpha, beta) eq.not (alpha, beta)$，使得 $H_"dl"(alpha, beta) = H_"dl"(alpha, beta)$。
  + 回忆 $H_"rsa"$ 定义为 $H_"rsa"(a, b) := a^e y^b in ZZ_n$，其中 $n, e$ 和 $y$ 是在建立阶段选取的参数。证明任何知道 $y$ 在 $ZZ_n$ 中的 $e$ 次方根（即陷门）的人都能攻破 $H_"rsa"$ 的第二原像抗性。
  + 继续第 (b) 部分，证明任何知道 $n$ 的因数分解（即陷门）的人都能对 $H_"rsa"$ 求逆。也就是说，给定 $z in ZZ_n$ 作为输入，可以找到 $(a, b)$ 使得 $H_"rsa"(a, b) = z$。

  讨论：第 (c) 部分表明，$n$ 的因数分解是 $H_"rsa"$ 的一个比 $y$ 的 $e$ 次方根“更强”的陷门。后者只能攻破 $H_"rsa"$ 的第二原像抗性，而前者能够实现完全求逆。两种陷门都能攻破抗碰撞性。
]

#exer("10.31", title: "对 GUO 累加器的一种攻击" )[
  再次考虑第 10.9 节中描述的累加器，它使用一个未知阶有限群 $(G, g)$ 和一个哈希函数 $H$。设 $d$ 是 $g$ 在 $G$ 中的未知阶，并假设 Mel 以某种方式发现了 $d in ZZ$ 的值。

  + 证明 Mel 可以利用 $d$ 伪造一个虚假的累加器成员证明。具体而言，证明 Mel 可以产生一个元组 $(S, c, x, b)$，其中 $S subset.eq X$ 是某个集合，$c = g^(product_(y in S) H(y)) in G$ 是对 $S$ 的累加器承诺，$x in X$ 不是 $S$ 的成员，但 $b in G$ 是关于 $c$ 的 $x$ 的有效成员证明，即 $b H(x) = c$。这个 $b$ 就是 $x$ 在 $S$ 中的虚假成员证明。证明 Mel 可以产生所需的元组 $(S, c, x, b)$。
  + 证明 Mel 可以利用 $d$ 伪造一个虚假的累加器非成员证明。具体而言，证明 Mel 可以产生一个元组 $(S, c, x, b, gamma)$，其中 $S$ 和 $c$ 如第 (a) 部分所述，$x in X$ 是 $S$ 的成员，但 $(b, gamma) in G times ZZ$ 是关于 $c$ 的 $x$ 的有效非成员证明。也就是说，$b H(x) dot c^gamma = g$。这个 $(b, gamma)$ 就是 $x$ 不在 $S$ 中的虚假非成员证明。证明 Mel 可以产生所需的元组 $(S, c, x, b, gamma)$。
]

#exer("10.32", title: "累加器证明的快速生成" )[
  设 $e_1 < dots.h < e_n$ 是一组互不相同的素数，并设 $E = e_1 dots.h e_n in ZZ$。设 $(G, g)$ 是一个未知阶群（GUO），如第 10.9 节所讨论的。证明如何仅用 $n log_2 n$ 次 $G$ 中的指数运算（且每次指数都不超过 $e_n$）来生成 $n$ 个群元素的集合 ${g^(E/e_i)}_(i=1)^n$。你的解法给出了注记 10.1 中提到的算法。
]