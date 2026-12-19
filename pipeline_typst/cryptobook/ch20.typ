#import "style.typ": *
// 依据参考中文译本整理（原书 v0.6 结构）
= 在零知识中证明属性

在上一章中，我们介绍了如何使用 Sigma
协议来构建身份识别和签名方案。在这些应用中，我们把 Sigma
协议作为“知识证明”：利用回溯和知识健全性，我们可以有效地从任何有说服力的证明者那里提取出一个见证。

在本章中，我们将介绍如何使用 Sigma
协议来证明某些事实是真实的（不需要披露太多其他信息）。在以这种方式使用
Sigma
协议的应用中，安全性取决于所谓事实的#emph[真实性]，而不是任何#emph[知识]的概念。例如，Chaum-Pedersen
协议（见 19.5.2
小节）允许证明者说服验证者相信一个给定的群元素构成的三元组是一个 DH
三元组。这种能力本身就是构建和分析有趣的加密协议的一个有用工具。

在 20.1
节中，我们首先会定义与有效关系相关的#emph[真实陈述的语言]：即存在相应见证的陈述的集合。然后，我们会为
Sigma
协议定义一个#emph[存在健全性]的概念，它意味着任何证明者想要使验证者接受一个不真实的陈述（即不存在对应的见证）是不可行的。这个概念与#emph[知识健全性]不同，因为我们不需要任何种类的见证提取器。然而，我们将会看到，知识健全性本身就意味着存在健全性。

在 20.2
节中，我们将提出一系列的例子来说明存在健全性。这些例子围绕着在加密数据上证明属性的想法而展开。

在 20.3 节中，然后我们会展示如何使用 Fiat-Shamir 变换（见 19.6.1
小节）的变体将 Sigma 协议变成非交互式证明。

在更后面的章节中，我们将研究构建证明系统的更高级的技术。

== 语言与存在健全性

让我们从一个定义开始。

#defn("20.4")[
令 $cal(R) subset.eq cal(X) times cal(Y)$ 是一个有效关系。如果对于某个
$x in cal(X)$ 有 $( x \, y ) in cal(R)$，那么我们就称陈述
$y in cal(Y)$ 是一个#strong[真实陈述 (true
statement)]，否则称其为#strong[虚假陈述 (false statement)]。我们称
$L_(cal(R))$ 为#strong[由 $cal(R)$ 定义的语言 (language defined by
$cal(R)$)]，即定义在 $cal(R)$
上的所有真实陈述，也就是说，$L_(cal(R)) := { y in cal(Y) : ( x \, y ) in cal(R) #h(0em) upright("for some") #h(0em) x in cal(X) }$。

]
上述定义中的“语言 (language)”
一词来自复杂性理论。在本章中，我们将研究一些有趣的关系 $cal(R)$
以及由它们所定义的语言集合
$L_(cal(R))$。举一个上一章的例子，回顾一下，Chaum-Pedersen
协议是一个定义在关系
$ cal(R) := #scale(x: 240%, y: 240%)[{] (] beta \, ( u \, v \, w ) )] in bb(Z)_q times bb(G)^3 : v = g^beta \, w = u^beta #scale(x: 240%, y: 240%)[}] $
上的 Sigma 协议。那么，由 $cal(R)$ 定义的语言 $L_(cal(R))$ 就是所有 DH
三元组 $( u \, v \, w ) in bb(G)^3$ 的集合。

于是，我们就可以用下面的攻击游戏来定义存在健全性的概念：

#game("20.1", title: "存在健全性")[
令 $Pi = ( P \, V )$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$
上的一个 Sigma 协议。对于一个给定对手
$cal(A)$，攻击游戏按照如下方式运行：

- 对手 $cal(A)$ 选择一个陈述 $y in cal(Y)$，并将其发送给挑战者。

- 对手 $cal(A)$ 与验证者 $V ( y )$
  进行交互，其中挑战者扮演验证者的角色，对手 $cal(A)$
  扮演“作弊的”证明者的角色。

如果 $V ( y )$ 在交互结束时输出 $sans(a c c e p t)$ 但
$y in.not L_(cal(R))$，我们就称对手 $cal(A)$ 赢得了该游戏。我们定义
$upright(E S) sans(a d v) [ cal(A) \, Pi ]$ 为对手 $cal(A)$ 对于 $Pi$
的优势，其值为对手 $cal(A)$ 赢得该游戏的概率。

]
#defn("20.4")[
如果对于所有的有效对手
$cal(A)$，$upright(E S) sans(a d v) [ cal(A) \, Pi ]$
的值都可以忽略不计，我们就称 Sigma 协议 $Pi$ 是#strong[存在健全
(existentially sound)] 的。

]
#thm("20.2")[
令 $Pi$ 是一个有大挑战空间的 Sigma 协议，如果 $Pi$ 提供知识健全性，那么
$Pi$ 一定是存在健全的。

特别地，对于所有对手 $cal(A)$，我们都有：

$ upright(E S) sans(a d v) [ cal(A) \, Pi ] lt.eq 1 / N $

其中 $N$ 是挑战空间的大小。

]
#proof[
我们只需证明，如果 $cal(A)$ 选择了一个虚假陈述 $y$ 和一个承诺
$t$，那么最多只能有一个挑战 $c$ 使得存在一个应答 $z$ 能够产生一个 $y$
的接受对话 $( t \, c \, z )$。观察到，如果有两个这样的挑战，那么 $y$
将有两个接受对话 $( t \, c \, z )$ 和 $( t \, c' \, z' )$，其中
$c eq.not c'$，而知识健全性意味着仅存在一个 $y$
的见证，这与事实相矛盾。

]
我们指出，对于任意强大的对手，上述定理都#emph[无条件]成立。我们在下一节将这些想法付诸实施。

== 证明加密数据的属性

在许多应用中，以下情况都会出现。Alice 用 Bob 的公钥加密一个消息
$m$，得到一个密文 $c$。此外，Alice 想向第三方，比如 Charlie（他可以看到
$c$，但看不到 $m$），证明加密后的明文 $m$ 满足某个属性，但不向 Charlie
透露任何关于 $m$ 的其他信息。

一个存在健全的、特殊 HVZK 的 Sigma
协议可以用来解决这类问题。然而，这样的协议并不是一个完整的解决方案。一个问题是，只有
Charlie 诚实地遵循验证协议时，HVZK 属性才能保证不泄露关于 $m$
的信息。解决这个问题的一个方法就是使用我们在 19.6.1
小节介绍想法，将交互式识别协议变成签名。也就是说，我们不使用实际的验证者来生成随机挑战，而是使用哈希函数来生成挑战。我们将在下一节中详细介绍这种方法。现在，让我们先来看几个有趣而重要的例子，看看我们如何使用
Sigma 协议来证明加密数据的特定属性。

在我们的例子中，简便起见，我们使用 ElGamal
加密方案的乘法变体，我们曾在练习 11.5 中讨论过。该方案利用由
$g in bb(G)$ 生成的素阶 $q$ 的循环群 $bb(G)$，私钥是随机选择的
$alpha in bb(Z)_q$，公钥是 $u := g^alpha in bb(G)$。明文 $m$ 的加密是
$( v \, e ) in bb(G)^2$，其中
$v := g^beta$，$e := u^beta dot.op m$，并且 $beta$ 也是从 $bb(Z)_q$
中随机选取的。要用私钥 $alpha$ 解密 $( v \, e )$，我们需要计算
$m := e \/ v^alpha$。正如我们曾在练习 11.5 中要求的那样，可以证明当
$bb(G)$ 满足 DDH 假设时，上述方案是语义安全的。

#exm("20.2", title: "明文相等2")[
假设 Alice 用 Bob 的公钥 $u_0$ 加密了消息 $m$，得到密文
$( v_0 \, e_0 )$。然后 Alice 又用 Bill 的公钥 $u_1$ 加密了同一个消息
$m$，得到了密文 $( v_1 \, e_1 )$。她想让 Charlie
相信两个密文对应的明文相同，但又不透露任何关于明文的信息。比如说，一些协议可能要求
Alice 向 Bob 和 Bill
广播相同的消息。针对这种场景的协议要求在保持消息加密的同时能够证明 Alice
所加密的明文消息确实是相同的。

因此，所以我们希望有一个关系： $ cal(R) := { ((beta_0, beta_1, m), (u_0, v_0, e_0, u_1, v_1, e_1)) : v_0 = g^(beta_0), quad e_0 = u_0^(beta_0) dot m, quad v_1 = g^(beta_1), quad e_1 = u_1^(beta_1) dot m } $ 上的 Sigma 协议。语言 $L_(cal(R))$ 是元组
$( u_0 \, v_0 \, e_0 \, thin u_1 \, v_1 \, e_1 )$，使得
$( v_0 \, e_0 )$ 和 $( v_1 \, e_1 )$ 对应在公钥 $u_0$ 和 $u_1$
下加密的同一消息 $m$。

为了设计一个关系 $cal(R)$ 上的有效 Sigma 协议，我们注意到
$( u_0 \, v_0 \, e_0 \, thin u_1 \, v_1 \, e_1 ) in L_(cal(R))$
就等价于：
$ v_0 = g^(beta_0) \, #h(0em) v_1 = g^(beta_1) \, #h(0em) e_0 \/ e_1 = u_0^(beta_0) u_1^(- beta_1) \, med upright(" for some ") med beta_0 \, beta_1 in bb(Z)_q $

基于这一观察，我们可以使用 19.5.3 小节中介绍的通用线性协议实现一个关系
$cal(R)$ 上的 Sigma 协议。具体来说，Alice 需要向 Charlie 证明存在
$beta_0$ 和 $beta_1$ 使得方程组：
$ v_0 = g^(beta_0) \, #h(0em) v_1 = g^(beta_1) \, #h(0em) e_0 \/ e_1 = u_0^(beta_0) u_1^(- beta_1) $
成立。这样就得到了一个关系 $cal(R)$ 上的存在健全的、特殊 HVZK 的 Sigma
协议。

请注意，尽管 Alice 在上述协议中没有显式地使用消息 $m$，但 Alice
还是需要知道它，因为她需要同时知道 $beta_0$ 和
$beta_1$，其中任何一个都决定了 $m$。

]
#exm("20.2", title: "明文相等2")[
考虑上个例子的一个变体。现在 Alice 有两个密文 $( v_0 \, e_0 )$ 和
$( v_1 \, e_1 )$，这两个密文均来自于 Bob 的公钥 $u$
所加密的相同的明文。不同的地方在于，现在两个密文均对应着使用#emph[相同]公钥加密的相同明文。同样的，Alice
想要向 Charlie 证明这一事实，但又不向他透露其他信息。注意到，如果
$( v_0 \, e_0 )$ 和 $( v_1 \, e_1 )$ 来自相同的明文，那么：
$ v_0 = g^(beta_0) \, med e_0 = u^(beta_0) dot.c m \, med v_1 = g^(beta_1) \, med e_1 = u^(beta_1) dot.c m $
其中
$beta_0 \, beta_1 in bb(Z)_q$，$m in bb(G)$。用第一式除以第三式，第二式除以第四式，我们可以得到：
#eqn("20.2")[$ v_0 \/ v_1 = g^beta \, #h(0em) #h(0em) e_0 \/ e_1 = u^beta $]
其中 $beta := beta_0 - beta_1$。此外，不难看出，如果式 (20.2) 对于某个
$beta in bb(Z)_q$ 成立，则 $( v_0 \, e_0 )$ 和 $( v_1 \, e_1 )$
必然来自对相同明文的加密。

因此，Alice 需要做的就是让 Charlie 相信存在满足式 (20.2) 的
$beta$。为此，她可以使用 19.5.3
小节介绍的通用线性协议。在本例的场景下，它其实就是证明
$( u \, v_0 \/ v_1 \, e_0 \/ e_1 )$ 是一个 DH 三元组的 Chaum-Pedersen
协议（见 19.5.2 小节）。

需要注意的是，为了证明 $( v_0 \, e_0 )$ 和 $( v_1 \, e_1 )$
加密了相同的消息，Alice 只需要知道满足上式的
$beta$，她并不需要知道明文消息 $m$ 本身。特别地，Alice
不需要是产生这些密文的一方。事实上，她可以从其他方收到密文
$( v_0 \, e_0 )$，然后通过计算 $v_1 := v_0 dot.op g^beta$ 和
$e_1 := e_0 dot.op u^beta$ 为她选择的 $beta$ 创建同一消息 $m$ 的新密文
$( v_1 \, e_1 )$。一些匿名服务就能执行类似的功能，他们能够利用这个协议对一个加密消息进行重加密。这个协议可以用来确保这一过程被正确完成。

]
#exm("20.3", title: "加密后的比特")[
为了加密一个比特 $b in { 0 \, 1 }$，比较方便的做法是将 $b$ 编码为群元素
$g^b in bb(G)$，然后用乘性 ElGamal 对 $g^b$ 进行加密。因此，假设 Alice
以这种方式用 Bob 的公钥 $u$ 对比特 $b$ 进行加密，产生一个密文
$( v \, e ) = ( g^beta \, u^beta dot.op g^b )$。她想让 Charlie 相信
$( v \, e )$ 确实是由 Bob
的公钥加密一个比特得到的（而不是加密其他的什么东西，比如
$g^17$），而又不向 Charlie 透露任何其他信息。

因此，我们希望有一个关系：
$ cal(R) := #scale(x: 240%, y: 240%)[{] #scale(x: 180%, y: 180%)[(] ( b \, beta ) \, ( u \, v \, e ) #scale(x: 180%, y: 180%)[)] : v = g^beta \, #h(0em) e = u^beta dot.op g^b \, #h(0em) b in { 0 \, 1 } #h(0em) #scale(x: 240%, y: 240%)[}] $
上的 Sigma 协议。与此关系相对应的语言 $L_(cal(R))$ 是一个元组
$( u \, v \, e )$，满足 $( v \, e )$ 是用公钥 $u$
加密一个比特得到的。

我们的 $cal(R)$ 上的 Sigma
协议基于下面的观察，即$( u \, v \, e ) in L_(cal(R))$等价于：
$ upright("either ") ( u \, v \, e ) upright(" or ") ( u \, v \, e \/ g ) upright(" is a DH-triple") $
19.5.2 中介绍的 Chaum-Pedersen 协议允许一方证明一个给定的三元组是 DH
三元组。我们把它与 19.7.2 中介绍的 OR
证明构造结合起来。这为我们提供了一个关系：
$ cal(R)' := #scale(x: 240%, y: 240%)[{] #scale(x: 180%, y: 180%)[(] ( b \, beta ) \, #h(0em) ( ( u_0 \, v_0 \, w_0 ) \, #h(0em) ( u_1 \, v_1 \, w_1 ) ) #scale(x: 180%, y: 180%)[)] : v_b = g^beta \, #h(0em) w_b = u_b^beta #h(0em) #scale(x: 240%, y: 240%)[}] $
上的 Sigma 协议。如果
$( u_0 \, v_0 \, w_0 )$，$( u_1 \, v_1 \, w_1 )$ 中至少有一个是 DH
三元组，则语句
$( ( u_0 \, v_0 \, w_0 ) \, ( u_1 \, v_1 \, w_1 ) )$ 就在
$L_(cal(R)')$ 中。于是，我们有：
$ ( u \, v \, e ) in L_(cal(R)) med arrow.l.r.double med #scale(x: 180%, y: 180%)[(] ( u \, v \, e ) \, ( u \, v \, e \/ g ) #scale(x: 180%, y: 180%)[)] in L_(cal(R)') $
因此，为了让 Alice 向 Charlie 证明
$( u \, v \, e ) in L_(cal(R))$，可以使用陈述
$( ( u \, v \, e ) \, ( u \, v \, e \/ g ) )$ 和见证
$( b \, beta )$ 运行一个 $cal(R)'$ 上的 Sigma 协议。完整起见，我们在图
20.1 中展示了完整的 $cal(R)$ 上的 Sigma
协议。在证明者逻辑的第一行，证明者为其知道的见证启动证明过程，第二和第三行为其不知道的见证运行
HVZK 模拟器。由此产生的 $cal(R)$ 上的 Sigma 协议是存在健全的，并且是特殊
HVZK 的。

#fig("fig:20-1")[
用于加密比特的 Sigma 协议
]
正如练习 20.6 将要说明的，该协议可以泛化为证明一个密文 $( v \, e )$ 在
$B > 2$ 的情况下加密了一个值 $0 lt.eq b < B$。该协议的交互记录随 $B$
的增大线性增长，因此只适用于相对较小的 $B$。我们会在 20.4.1
小节介绍如何处理 $B$ 较大的情况。

]
#exm("20.4", title: "加密后的 DH 三元组")[
假设 Alice 有一个 DH 三元组
$( g^(gamma_1) \, g^(gamma_2) \, g^(gamma_3) )$，其中
$gamma_3 = gamma_1 gamma_2$。她使用 Bob 的公钥 $u$
对每个元素进行加密，生成了三条密文
$( v_1 \, e_1 )$，$( v_2 \, e_2 )$，$( v_3 \, e_3 )$，其中：
#eqn("20.3")[$ v_i = g^(beta_i) \, #h(0em) e_i = u^(beta_i) g^(gamma_i) #h(0em) #h(0em) ( i = 1 \, 2 \, 3 ) $]
她把这些密文交给 Charlie，并想让他相信这些密文确实是对一个 DH
三元组的加密，但又不透露任何其他信息。

因此，我们希望有一个关系： $ cal(R) := { ((beta_1, beta_2, beta_3, gamma_1, gamma_2, gamma_3), (u, v_1, e_1, v_2, e_2, v_3, e_3)) : v_i = g^(beta_i), quad e_i = u^(beta_i) g^(gamma_i) (i = 1, 2, 3), quad gamma_3 = gamma_1 gamma_2 } $ 上的 Sigma 协议。相应的语言 $L_(cal(R))$ 是满足密文
$( v_1 \, e_1 )$，$( v_2 \, e_2 )$，$( v_3 \, e_3 )$ 是由公钥 $u$
加密一个 DH 三元组得到的元组
$( u \, #h(0em) v_1 \, e_1 \, #h(0em) v_2 \, e_2 \, #h(0em) v_3 \, e_3 )$。

虽然由于条件 $gamma_3 = gamma_1 gamma_2$，关系 $cal(R)$
本质上是非线性的，但我们还是可以使用 19.5.3 中介绍的通用线性协议为
$cal(R)$ 设计一个 Sigma 协议。其基本思想是，Alice 向 Charlie
证明，存在$beta_1$、$beta_3$、$gamma_1$ 和 $tau$满足方程组：
#eqn("20.4")[$ v_1 = g^(beta_1) \, quad e_1 = u^(beta_1) g^(gamma_1) \, quad v_3 = g^(beta_3) \, quad v_2^(gamma_1) = g^tau \, quad e^(gamma_1) u^(beta_3) = e_3 u^tau $]
为了证明这一点，我们声称
$( u \, v_1 \, e_1 \, v_2 \, e_2 \, v_3 \, e_3 ) in L_(cal(R))$
成立当且仅当存在能够满足式 (20.4) 的
$beta_1 \, beta_3 \, gamma_1 \, tau$。注意到，密文
$( v_1 \, e_1 )$，$( v_2 \, e_2 )$，$( v_3 \, e_3 )$ 唯一决定了
$beta_i$ 和满足式 (20.3) 的 $gamma_i$。$beta_1$，$beta_3$ 和 $gamma_1$
也是满足式 (20.4) 中前三个等式的唯一值。式 (20.4)
中的第四个方程可以通过令 $tau := gamma_1 beta_2$
而得到唯一的满足。因此，剩下的工作就是考虑式 (20.4)
中最后一个方程，其等号左边为：
$ e^(gamma_1) u^(beta_3) = ( u^(beta_2) g^(gamma_2) )^(gamma_1) u^(beta_3) = u^(beta_3 + tau) g^(gamma_1 gamma_2) $
而等号右边为：
$ e_3 u^tau = ( u^(beta_3) g^(gamma_3) ) u^tau = u^(beta_3 + tau) g^(gamma_3) $
因此，当且仅当 $gamma_1 gamma_2 = gamma_3$
时，该方程成立。这就证明了我们的声称。

这样，我们就得到了 $cal(R)$ 上的 Sigma 协议。为了运行该协议，Alice
使用见证 $( beta_1 \, beta_3 \, gamma_1 \, tau := gamma_1 beta_2 )$
运行式 (20.4) 的通用线性协议。该协议的正确性、存在健全性和特殊 HVZK
性都来自于通用线性协议的相应属性。

]
#exm("20.5", title: "加密后的比特 2")[
利用上一个例子的思路，我们可以得到用于例 20.3 中加密比特问题的另一个
Sigma 协议。

如果 Alice 想向 Charlie 证明密文 $( v \, e )$ 形如
$v = g^beta$，$e = u^beta g^b$，其中 $b = { 0 \, 1 }$，她只需要说明
$b^2 = b$，因为 $b in bb(Z)_q$ 中满足 $b^2 = b$ 的就只有 $b = 0$ 或者
$b = 1$。

因此，使用通用线性协议，Alice 只要向 Charlie 证明存在
$b \, beta \, tau ( = beta b )$ 满足方程组：
$ v = g^beta \, quad e = u^beta g^b \, quad v^b = g^tau \, quad e^b = u^tau g^b $
读者可以自行验证这是否能够产生针对例 20.3 中关系 $cal(R)$
的一个存在健全的、特殊 HVZK 的 Sigma 协议。所得到的协议与例 20.3
中的加密比特协议具有类似的性能表现。

这个协议可以推广到向 Charlie 证明，一个密文 $( v \, e )$ 来自对值
$0 lt.eq b < B$ 的加密，其中
$B > 2$。这种推广使用到了下一个例子中将要介绍的 Sigma 协议，用于向
Charlie 证明 $b$
满足多项式关系$b ( b - 1 ) ( b - 2 ) dots.h.c ( b - ( B - 1 ) ) = 0$。该关系意味着
$0 lt.eq b < B$。该协议的交互记录同样随 $B$
的增大而线性增长，因此也只适用于相对较小的 $B$。

]
#exm("20.6", title: "多项式关系")[
我们可以进一步扩展例 20.4 的想法。假设 Alice 用 Bob 的公钥 $u$
生成两个密文 $( v \, e )$ 和 $( v' \, e' )$，第一个密文来自对群元素
$g^gamma$ 的加密，第二个则来自 $g^(gamma')$。Alice 想让 Charlie
相信，对于某个特定的多项式 $f ( x ) = sum_(i = 0)^d lambda_i x^i$，有
$gamma' = f ( gamma )$。我们将假设多项式 $f ( x )$ 的阶 $d$ 和系数
$lambda_0 \, dots.h \, lambda_d$
都是固定且公开的值（即为常数或者系统参数）。

因此，我们想要一个关系：
$ cal(R) = #scale(x: 240%, y: 240%)[{] #scale(x: 180%, y: 180%)[(] ( beta \, gamma \, beta' \, gamma' ) \, ( u \, v \, e \, v' \, e' ) #scale(x: 180%, y: 180%)[)] : v = g^beta \, #h(0em) e = u^beta dot.op g^gamma \, #h(0em) v' = g^(beta') \, #h(0em) e' = u^(beta') dot.op g^(gamma') \, #h(0em) gamma' = f ( gamma ) #scale(x: 240%, y: 240%)[}] $
上的 Sigma 协议。

为了得到 $cal(R)$ 上的 Sigma 协议，Alice 和 Charlie
使用通用线性协议，其中 Alice 向 Charlie 证明，存在：
$ beta \, quad gamma_1 \, dots.h \, gamma_d \, quad tau_1 \, dots.h \, tau_(d - 1) \, quad beta' \, quad gamma' $
满足方程组：
$  & v = g^beta \, #h(0em) e = u^beta g^(gamma_1) \, #h(0em) v' = g^(beta') \, #h(0em) e' = u^(beta') g^(gamma') \, #h(0em) gamma' = lambda_0 + lambda_1 gamma_1 + dots.h.c + lambda_d gamma_d \,\
 & v^(gamma_i) = g^(tau_i) \, #h(0em) e^(gamma_i) = u^(tau_i) g^(gamma_(i + 1)) #h(0em) #h(0em) #h(0em) ( i = 1 \, dots.h \, d - 1 ) $
请注意，这里我们使用的是通用线性协议的推广版本，它能够处理 $bb(G)$ 和
$bb(Z)_q$ 上的方程（见定理 19.11 之后的讨论）。Alice 使用
$gamma_i := gamma^i \, #h(0em) #h(0em) i = 1 \, dots.h \, d$ 和
$tau_i := beta gamma^i \, #h(0em) #h(0em) i = 1 \, dots.h \, d - 1$
运行该协议。读者可以证明，这些实际上是满足这个方程组的唯一取值。通过一个简单的归纳论证可以很容易地证明这一点。由此可见，所得到的
Sigma 协议是一个关系 $cal(R)$ 上存在健全的，特殊 HVZK 的Sigma 协议。

]
以上的例子展示了#emph[语言归约]的概念。一般来说，这种从
$cal(R) subset.eq cal(X) times cal(Y)$ 到
$cal(R)' subset.eq cal(X)' times cal(Y)'$ 的归约是一对可有效计算的映射
$f : cal(X) times cal(Y) arrow.r cal(X)'$ 和
$g : cal(Y) arrow.r cal(Y)'$，使得：

#block[
#set enum(numbering: "(i)", start: 1)
+ 对于所有 $( x \, y ) in cal(R)$ 都有
  $( f ( x \, y ) \, g ( y ) ) in cal(R)'$ 成立，并且

+ 对于所有
  $y in cal(Y)$，$g ( y ) in L_(cal(R)') #h(0em) arrow.r.double #h(0em) y in L_(cal(R))$。
]

利用这样的归约，我们就可以利用 $cal(R)'$ 上的 Sigma 协议 $Pi'$
来构造一个 $cal(R)$ 上的 Sigma 协议 $Pi$。上面的第一个条件能够确保 $Pi$
能够从 $Pi'$ 处继承正确性和特殊 HVZK 性，第二个条件确保 $Pi$ 能够从
$Pi'$
处继承存在健全性。注意，知识可靠性不一定需要继承。也就是说，我们不要求可以从
$g ( y )$ 的见证中恢复 $y$ 的见证。在上述几乎所有的例子中，关系
$cal(R)'$ 都是通用线性关系的特例。唯一的例外是例 20.3，其关系 $cal(R)'$
来自 OR 证明构造。

=== 一种用于非线性关系的通用协议

在上面的几个例子中，我们可以看到，通用线性协议可以用于证明某些非线性关系。我们下面将展示更加通用的情况。正如我们将要看到的，例
20.6
中的多项式求值协议可以很容易地推导出这种构造的一个特例。同样的通用构造也可以用来推导出针对例
20.4 和例 20.4
中的问题的协议；然而，所得到的协议不会像这两个例子中的协议那样高效。

与往常一样，令 $bb(G)$ 是一个由 $g in bb(G)$ 生成的素阶 $q$
的循环群。考虑 19.5.3 小节中介绍的通用线性协议，该协议适用于形如式
(19.13) 所描述的公式 $phi.alt$。假设我们现在也允许 $phi.alt$ 中存在形如
$x_i = x_j dot.op x_k$
的非线性方程。为了这个构造仍然有效，我们要求对于每个这样的非线性方程，$phi.alt$
中还需要包含形如下面这样的两个辅助方程：
#eqn("20.5")[$ v = g^(x_ell) \, #h(0em) #h(0em) e = u^(x_ell) g^(x_j) $] 其中
$u$，$v$ 和 $e$ 都是群 $bb(G)$ 中的元素，而 $x_ell$
是某个变量。为了简单起见，我们假设在对 $phi.alt$
的描述中，存在从每个非线性方程到对应辅助方程的指针。

我们可以将这样的公式 $phi.alt$ 转化为可以使用通用线性协议处理的方程
$phi.alt'$，方法如下。对于 $phi.alt$ 中的每个非线性方程
$x_i = x_j dot.op x_k$ 以及式 (20.5)
中相应的辅助方程，我们引入一个临时变量 $t$，并将非线性方程
$x_i = x_j dot.op x_k$ 替换为下面的一对方程：
#eqn("20.6")[$ v^(x_k) = g^t \, quad e^(x_t) = u^t h^(x_i) $]
这种变换的结果就是一个可以用通用线性协议处理的方程 $phi.alt'$。用于
$phi.alt$ 的 Sigma 协议的工作原理如下。证明者和验证者都可以将 $phi.alt$
转化为 $phi.alt'$。假设证明者有变量 $( x_1 \, dots.h \, x_n )$
的一个赋值 $( alpha_1 \, dots.h \, alpha_n )$，该赋值能够使得
$phi.alt$ 的值为 $sans(t r u e)$。那么对于 $phi.alt$ 中的每个非线性方程
$x_i = x_j dot.op x_k$，证明者为式 (20.6) 中的临时变量 $t$ 赋值
$alpha_k alpha_ell$，然后用这个扩展赋值与验证者一起运行 $phi.alt'$
的通用线性协议。

读者可以验证，这种变换得到的 Sigma 协议是特殊 HVZK 的，并且为关系
(19.14) 提供知识健全性，其中方程 $phi.alt$
现在被允许具有上述的非线性形式。

#note[
#strong[多项式计算.]

例 20.6 中的协议可以用这种转换方式导出。Alice 向 Charlie 证明，存在：
$ beta \, quad gamma_1 \, dots.h \, gamma_d \, quad beta' \, quad gamma' $
满足方程组：
$  & v = g^beta \, quad e = u^beta g^(gamma_1) \, quad v' = g^(beta') \, quad e' = u^(beta') g^(gamma') \, quad gamma' = lambda_0 + lambda_1 gamma_1 + dots.h.c + lambda_d gamma_d \,\
 & gamma_(i + 1) = gamma_1 dot.op gamma_i #h(0em) #h(0em) ( i = 1 \, dots.h \, d - 1 ) $
读者可以自行验证，从非线性到线性的变换能够将每个方程
$gamma_(i + 1) = gamma_1 dot.op gamma_i$ 转换为一对方程
$v^(gamma_i) = g^(tau_i)$ 和
$e^(gamma_i) = u^(tau_i) g^(gamma_(i + 1))$。

]
#note[
#strong[加密后的比特.]

例 20.5 中的协议也可以用这种变换得出。Alice 向 Charlie 证明存在 $b$ 和
$beta$ 使得：
$ v = g^beta \, quad e = u^beta g^b \, quad b = b dot.op b $
成立。读者可以自行证明，从非线性到线性的变换能够得出例 20.5 中的协议。

]
#note[
#strong[加密后的 DH 三元组.]

我们也可以尝试使用这种技术来设计例 20.4 中的协议。最明显的方法是让 Alice
向 Charlie 证明，存在：
$ beta_1 \, beta_2 \, beta_3 \, quad gamma_1 \, gamma_2 \, gamma_3 $
使得：
$ v_i = g^(beta_i) \, quad e_i = u^(beta_i) g^(gamma_i) #h(0em) ( i = 1 \, 2 \, 3 ) \, quad gamma_3 = gamma_1 gamma_2 $
成立。我们可以将这个方程组插入上述从非线性到线性的变换中。这样做是可行的，但得到的协议不会像例
20.4 中的协议那样高效。

]
#note[
#strong[去除对非线性方程的约束.]

虽然我们的通用变换相当有用，但它仍然受到一定的限制。事实上，我们要求对于每个非线性方程
$x_i = x_j dot.op x_k$，方程组还必须包括描述使用乘性 ElGamal 加密 $x_j$
或 $x_k$ 的方程。稍后，在 20.4.3
小节中，我们将看到，如果我们愿意使用相对较弱（但仍然有用）的 HVZK
形式（或较弱的知识健全性形式，见练习 20.5），我们就可以去掉这一要求。

]
== 非交互式证明系统

在上一节中，我们介绍了存在健全的 Sigma
协议的概念。在这一节中，我们将展示如何使用 Fiat-Shamir 变换（见 19.6.1
小节）将任意 Sigma 协议转换为一个#emph[非交互式证明系统]。

基本思想非常简单：我们不依靠验证者来生成随机挑战，而是使用哈希函数 $H$
从陈述和承诺中推导出挑战。如果将 $H$
建模为一个随机预言机，那么我们可以证明以下事实：

#block[
#set enum(numbering: "(i)", start: 1)
+ 如果 Sigma
  协议是存在健全的，那么导出的非交互式证明系统也是存在健全的；

+ 如果 Sigma 协议是特殊 HVZK
  的，那么运行对应的非交互式证明系统不会透露关于证明者的见证的任何有用信息。
]

第一个属性是对存在健全性概念在非交互式环境中的一个相当直接的应用。第二个属性是一个新型的“零知识”属性，定义起来可能有点棘手。

=== 例子：一个投票协议

在给出正式定义之前，我们先通过展示一个投票协议来说明非交互式协议的功能。对投票协议进行正确建模需要相当大的努力，光是全面考虑安全要求就相当具有挑战性，我们不会在这里尝试这样做。相反，我们只会简要阐述基本的想法，并对其他的问题给出简单的提示。

现在假设我们有 $n$ 个投票者，每个投票者都可以投 $0$ 或 $1$
的票。在投票结束时，所有各方都应该知道票数的总和。当然，每个投票者都可以直接公布他们的投票内容。但是这并不是一个很好的解决方案，因为我们希望允许投票者保有他们的隐私。为此，一些投票协议会使用加密方案，使每个投票者公布其投票的加密信息。

一个方便的方案是 ElGamal 方案的乘性变体，我们已经在 20.2
节讨论过部分内容。同样，我们现在有一个由 $g in bb(G)$ 生成的素阶 $q$
的循环群 $bb(G)$。私钥 $alpha in bb(Z)_q$，公钥
$u := g^alpha in bb(G)$。对消息 $m in bb(G)$ 的加密能得到
$( v \, e )$，其中 $v := g^beta$，$e := u^beta dot.op m$。

我们下面介绍的设计是一个简单的尝试，它能够在一定程度上保护投票者的隐私。假设我们有一个可信服务器，称为#emph[投票统计中心]（VTC），它能够运行密钥生成算法并获得一个公钥
$p k = u$ 和一个私钥 $s k = alpha$。它向所有投票者公布
$p k$，然后自己保留 $s k$。

#emph[投票阶段。] 在投票阶段，第 $i$ 个投票者将它的投票
$b_i in { 0 \, 1 }$ 加密，即将 $b_i$ 编码为群元素
$g^(b_i) in bb(G)$，然后用 VTC 的公钥对 $g^(b_i)$ 进行加密，得到密文
$( v_i \, e_i )$。注意
$v_i = g^(beta_i)$，$e_i = u^(beta_i) dot.op g^(b_i)$，其中
$beta_i in bb(Z)_q$ 是随机选出的。所有密文都会被公开。

#emph[计票阶段。] VTC 将所有公布的密文聚合为一个单一的密文
$( v_(*) \, e_(*) )$，其中：
$ v_(*) := product_(i = 1)^n v_i \, quad e_(*) := product_(i = 1)^n e_i $
令 $beta_(*) := sum_i beta_i$，$sigma := sum_i b_i$，则有：
$ v_(*) = g^(beta_(*)) \, quad e_(*) = u^(beta_(*)) g^sigma $
因此，$( v_(*) \, e_(*) )$ 就相当于对 $g^sigma$ 的加密。所以，VTC
可以解密 $( v_(*) \, e_(*) )$ 并公布结果，这样所有投票者就都可以看到
$g^sigma$。由于 $sigma$ 本身是一个小数字，所以不难从 $g^sigma$ 还原出
$sigma$，只要通过暴力搜索或查表就可以了。

如果所有的投票者和 VTC 都正确地遵守协议，那么至少从直观上看，ElGamal
加密的语义安全能够确保在投票阶段结束时没有任何一个投票者能知道其他人的投票内容。此外，在计票阶段结束时，任何一个投票者都只能知道票数的总和，没有关于任何单独选票的额外信息会被披露。

上述协议不是很健壮，因为如果任何一个投票者或 VTC
被攻陷，选举结果的正确性和投票内容的隐私都可能受到影响。目前，我们先继续假设
VTC 是诚实的（本章后的一些练习会讨论防止 VTC
作弊的思路）。相对地，让我们把重点放在投票者作弊的可能性上。

投票者作弊的一种方式是将 $0$ 或 $1$
以外的内容作为投票进行加密。比如说，它可能加密的并不是 $g^0$ 或者
$g^1$，而是 $g^100$。这就相当于它投了 $100$ 张内容为 $1$
的票，这将使投票者能够不公平地影响选举的结果。

为了防止这种情况，当一个投票者投票时，我们应该坚持要求它#emph[证明]其加密的投票
$( v_i \, e_i )$ 是#emph[有效的]，即它形如
$( g^beta \, u^beta dot.op g^b )$，其中
$b in { 0 \, 1 }$。为了做到这一点，我们对例 20.3 中的 Sigma 协议应用
Fiat-Shamir 变换。投票者（使用见证 $( b \, beta )$）只需运行图 20.1
中证明者的逻辑，通过计算陈述和承诺的哈希来自行生成挑战。在此例中为：
#eqn("20.7")[$ c arrow.l H ( #h(0em) ( u \, v \, e ) \, #h(0em) ( v_(upright(t 0)) \, w_(upright(t 0)) \, v_(upright(t 1)) \, w_(upright(t 1)) ) #h(0em) ) $]
投票者随后公布证明：
#eqn("20.8")[$ pi = ( #h(0em) ( v_(upright(t 0)) \, w_(upright(t 0)) \, v_(upright(t 1)) \, w_(upright(t 1)) ) \, #h(0em) ( c_0 \, beta_(upright(z 0)) \, beta_(upright(z 1)) ) #h(0em) ) $]
和密文 $( v \, e )$。任何人（特别是 VTC）都可以检查证明 $pi$
的合法性，即检查 $pi$ 是否满足图 20.1
中验证者会验证的相应条件，区别只是现在 $c$ 是由哈希函数 $H$
计算出来的，如式 (20.7)。

正如我们将看到的，如果我们把哈希函数 $H$
建模为一个随机预言机，那么该证明就是健全的。也就是说，如果加密后的投票无效，那么构造出一个合法的证明在计算上是不可行的。此外，零知识属性将确保证明本身不会泄露任何关于投票内容的额外信息。事实上，如果我们定义一个新的、增强的加密方案，其中密文的形式为
$( v \, e \, pi )$，那么我们可以证明这个增强的加密方案是语义安全的（在DDH假设下，$H$被建模为一个随机预言机）。我们把这个问题留给读者作为练习。

我们可以按照 19.2.3 小节介绍的优化 Schnorr
签名的思路来优化这个证明系统。也就是说，我们可以使用形如：
$ pi^(*) = ( c_0 \, c_1 \, beta_(upright(z 0)) \, beta_(upright(z 1)) ) $
的证明来代替式 (20.8) 中的证明 $pi$。

为了验证该证明，我们可以从验证方程中推导出
$v_(upright(t 0)) \, w_(upright(t 0)) \, v_(upright(t 1)) \, w_(upright(t 1))$
的值（即计算
$v_(upright(t 0)) arrow.l g^(beta_(upright(z 0))) \/ v^(c_0)$，以此类推），然后检查
$c_0 xor c_1 = H ( ( u \, v \, e ) \, ( v_(upright(t 0)) \, w_(upright(t 0)) \, v_(upright(t 1)) \, w_(upright(t 1)) ) )$
是否成立。在实践中，人们会使用这个优化后的系统，因为其证明更加紧凑，并且提供与未优化系统相同的安全属性（包括健全性和零知识性）。读者可参见练习
20.14 以了解这类优化可能存在的更多一般条件。练习 20.26
探讨了如何加强这个投票协议以对抗恶意的 VTC。

=== 非交互式证明：基本语法

下面我们开始着手定义非交互式证明的一般情况及其安全属性，以及 Fiat-Shamir
变换的细节。

我们首先定义非交互式证明的基本语法。

#defn("20.4")[
令 $cal(R) subset.eq cal(X) times cal(Y)$
是一个有效关系。#strong[$cal(R)$ 上的非交互式证明系统 (non-interactive
proof system for $cal(R)$)] 是一对算法
$( G e n \, C h e c k )$，其中：

- $G e n$ 是一个有效概率性算法，它的调用方式为
  $pi arrow.l^(upright(R)) G e n ( x \, y )$，其中
  $( x \, y ) in cal(R)$，并且 $pi$ 属于某个#strong[证明空间 (proof
  space)] $cal(P S)$；

- $C h e c k$ 是一个有效确定性算法，它的调用方式为
  $C h e c k ( y \, pi )$，其中
  $y in cal(Y)$，$pi in cal(P S)$。$C h e c k$ 的输出为
  $sans(a c c e p t)$ 或 $sans(r e j e c t)$。如果
  $C h e c k ( y \, pi ) = sans(a c c e p t)$，我们就称 #strong[$pi$
  是 $y$ 的一个有效证明 (a valid proof for $y$)]。

我们要求对于所有 $( x \, y ) in cal(R)$，$G e n ( x \, y )$
的输出总是 $y$ 的有效证明。

]
=== Fiat-Shamir 变换

我们下面详细介绍将 Sigma 协议转换为非交互式证明系统的 Fiat-Shamir 变换。

令 $Pi = ( P \, V )$ 是一个关系 $cal(R) subset.eq cal(X) times cal(Y)$
上的 Sigma 协议。假设 $Pi$ 的对话 $( t \, c \, z )$ 属于
$cal(T) times cal(C) times cal(Z)$。令
$H : cal(Y) times cal(T) arrow.r cal(C)$ 是一个哈希函数。我们定义
Fiat-Shamir 非交互式证明系统
$upright(F S) upright("-") Pi = ( G e n \, C h e c k )$，其验证空间
$cal(P S) = cal(T) times cal(Z)$，如下所示：

- 对于输入 $( x \, y ) in cal(R)$，$G e n$ 首先运行 $P ( x \, y )$
  以获得承诺 $t in cal(T)$，然后将挑战 $c := H ( y \, t )$ 转发给
  $P ( x \, y )$ 获得应答 $z in cal(Z)$。$G e n$ 的输出为
  $( t \, z ) in cal(T) times cal(Z)$；

- 对于输入
  $( y \, ( t \, z ) ) in cal(Y) times ( cal(T) times cal(Z) )$，$C h e c k$
  验证 $( t \, c \, z )$ 是否是 $y$ 的一个接受对话，其中
  $c := H ( y \, t )$。

=== 非交互式存在健全性

我们接下来把存在健全性的定义应用到非交互式的环境中。从本质上说，该定义指为一个错误的陈述制造一个有效证明是很难的。

#game("20.2", title: "非交互式存在健全性")[
令 $Phi = ( G e n \, C h e c k )$ 是
$cal(R) subset.eq cal(X) times cal(Y)$
上的一个非交互式证明系统，其证明空间为 $cal(P S)$。为了攻击
$Phi$，对抗者 $cal(A)$ 输出一个陈述 $y in cal(Y)$ 和一个证明
$pi in cal(P S)$。

如果 $C h e c k ( y \, pi ) = sans(a c c e p t)$ 但
$y in.not L_(cal(R))$，我们就称对手 $cal(A)$ 赢得游戏。我们将 $cal(A)$
相对于 $Phi$ 的优势记为
$upright(n i E S sans(a d v)) [ cal(A) \, Phi ]$，其值为 $cal(A)$
赢得该游戏的概率。

]
#defn("20.4")[
如果对所有有效对手
$cal(A)$，$upright(n i E S sans(a d v)) [ cal(A) \, Phi ]$
的值都可忽略不计，我们就称 $Phi$ 是#strong[存在健全的 (existential
sound)]。

]
我们下面会说明，在适当的假设下，如果我们将哈希函数建模为随机预言机，那么
Fiat-Shamir 变换可以导出一个存在健全的非交互式证明系统。

#thm("20.2")[
设 $Pi$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的一个 Sigma
协议，令 $upright(F S) upright("-") Pi$ 是由 $Pi$ 派生的带有哈希函数 $H$
的 Fiat-Shamir 非交互式证明系统，如果 $Pi$ 是存在健全的，且 $H$
被建模为一个随机预言机，那么 $upright(F S) upright("-") Pi$
是存在健全的。

特别地，令 $cal(A)$ 是攻击游戏 20.2 的随机预言机版本中攻击
$upright(F S) upright("-") Pi$ 健全性的对手。此外，假设 $cal(A)$
最多发出 $Q_(upright(r o))$ 次随机预言机查询。那么必然存在一个攻击游戏
20.1 中攻击 $Pi$ 存在健全性的对手 $cal(B)$，其中 $cal(B)$ 是 $cal(A)$
的一个基本包装器，使得：

$ upright(n i E S^(r o) sans(a d v)) [ cal(A) \, upright(F S)_Pi ] lt.eq ( Q_(upright(r o)) + 1 ) dot.op upright(E S sans(a d v)) [ cal(B) \, Pi ] $

]
#proof[
基本思想类似于我们在证明 Schnorr 签名方案的安全性时的分析（见定理
19.7）。假设 $cal(A)$ 在一个错误的陈述 $y$ 上产生一个有效的证明
$( t \, z )$，这意味着 $( t \, c \, z )$ 是 $y$ 的一个有效对话，其中
$c$ 是随机预言机在 $( y \, t )$ 点的输出。不失一般性，我们可以假设
$cal(A)$
在这一点上查询了随机预言机（即使它没有这样做，我们也可以使其如此，即把随机预言机的查询次数增加到
$Q_(upright(r o)) + 1$）。然后，我们的对手 $cal(B)$ 开始（预先）猜测
$cal(A)$ 的随机预言机查询中的哪一个将是相关的。在 $cal(A)$
进行随机预言机查询的时候，$cal(B)$ 向自己的挑战者发起证明尝试，提供 $y$
作为陈述，$t$ 作为承诺；$cal(B)$ 的挑战者则以一个随机挑战 $c$
作为应答，$cal(B)$ 将其转发给 $cal(A)$，就好像它就是 $( y \, t )$
处随机预言机的值。如果 $cal(B)$ 的猜测是正确的，那么 $cal(A)$
的证明中的值 $z$ 将让 $cal(B)$ 在它的攻击游戏中获胜。安全约束中存在因子
$( Q_(upright(r o)) + 1 )$ 是由于 $cal(B)$ 猜中的概率恰好为
$1 \/ ( Q_(upright(r o)) + 1 )$。

]
=== 非交互式零知识

令 $Phi = ( G e n \, C h e c k )$ 是关系
$cal(R) subset.eq cal(X) times cal(Y)$
上的一个非交互式证明系统，其证明空间为
$cal(P S)$。我们希望定义一个有用的“零知识”的概念。直观地讲，我们希望这个概念能够反映出这样的想法，即
$G e n$ 在输入 $( x \, y )$ 上的输出，除了 $y in L_(cal(R))$
这一事实之外不会透露任何其他信息。

定义这样一个概念是相当棘手的。我们采取的方法类似于我们之前定义 HVZK
的方法。即我们想说，有一个#emph[模拟器]在输入 $y in L_(cal(R))$
时可以忠实地模拟出 $G e n ( x \, y )$
的输出分布。不幸的是，如果不给模拟器某种“内部优势”，这个想法基本上是不能奏效的。事实上，如果一个模拟器能够在输入
$y in L_(cal(R))$ 上产生一个有效证明，那么它很可能在输入
$y in.not L_(cal(R))$
时也同样能产生一个有效证明，这就违反了存在健全性；此外，如果模拟器未能在输入
$y in.not L_(cal(R))$
上输出一个有效证明，我们就可以仅依靠模拟器自身来区分 $L_(cal(R))$
中的元素和 $cal(Y) \\ L_(cal(R))$
中的元素，这对于大多数我们感兴趣的语言来说都是计算上不可行的。

我们将只会尝试在随机预言机模型基础上定义非交互式零知识，而我们赋予模拟器的“内部优势”是允许它同时管理
$G e n$ 的模拟输出和对随机预言机的访问。

假设 $Phi$ 使用一个哈希函数 $H : cal(U) arrow.r cal(C)$，并且 $H$
被建模为一个随机预言机。#strong[$Phi$ 的模拟器]是一个交互式机器
$S i m$#footnote[正式地说，一个模拟器应当是一个有效接口，如定义 2.12
所示。]
，它能够对一系列的查询作出响应，其中的每个查询都属于以下两类中的一类：

- #emph[不合理证明查询(unjustified proof query)]，形如
  $y in cal(Y)$，$S i m$ 的应答为 $pi in cal(P S)$；

- #emph[随机预言机查询]，形如 $u in cal(U)$，$S i m$ 的应答为
  $c in cal(C)$。

我们对非交互式零知识 (niZK)
的定义是，一个有效对手无法区分“真实世界”和“模拟世界”，其中前者要求获得真陈述的真实证明，后者只能获得由
$S i m$ 生成的模拟证明。在这两个世界中，哈希函数都 $H$
被建模为一个随机预言机，对手可以进行随机预言机查询，但在模拟世界中，$S i m$
也会处理这些查询。

#game("20.3", title: "非交互式零知识")[
令 $Phi = ( G e n \, C h e c k )$ 是关系
$cal(R) subset.eq cal(X) times cal(Y)$
上的一个非交互式证明系统，其证明空间为 $cal(P S)$。假设 $Phi$
使用一个哈希函数
$H : cal(U) arrow.r cal(C)$，它被建模为一个随机预言机。如上所述，令
$S i m$ 为 $Phi$ 的一个模拟器。对于一个给定对手
$cal(A)$，我们定义两个实验：实验 $0$ 和实验
$1$。在这两个实验中，对手会向挑战者提出一系列查询，形如：

- #emph[合理证明查询(unjustified proof query)]，形如
  $( x \, y ) in cal(R)$，挑战者的应答为 $pi in cal(P S)$；

- #emph[随机预言机查询]，形如 $u in cal(U)$，挑战者的应答为
  $c in cal(C)$。

在实验 0（“真实世界”）中，挑战者随机选择
$cal(O) in upright(F u n s) [ cal(U) \, cal(C) ]$，运行
$G e n ( x \, y ) in cal(R)$ 以应答每个合理证明查询
$( x \, y )$。它用 $cal(O)$ 来代替 $H$，用 $cal(O) ( u )$
应答每个随机预言机查询 $u in cal(U)$。

在实验 1（“模拟世界”）中，挑战者向 $S i m$ 转发#emph[不合理]证明查询
$y$ 以应答每个合理证明查询 $( x \, y ) in cal(R)$。它向 $S i m$
转发随机预言机查询 $u$ 以响应随机预言机查询 $u in cal(U)$。

对于$b = 0 \, 1$，令 $W_b$ 是对手 $cal(A)$ 在实验 $b$ 中输出 $1$
的事件。我们将对手 $cal(A)$ 对于 $Phi$ 和 $S i m$ 的优势定义为：
$ upright(n i Z K sans(a d v)) [ cal(A) \, Phi \, S i m ] := #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] $

]
#defn("20.5")[
如果存在一个 $Phi$ 的有效模拟器 $S i m$ 使得对于任意有效对手
$cal(A)$，$upright(n i Z K sans(a d v)) [ cal(A) \, Phi \, S i m ]$
的值都可忽略不计，我们就称 $Phi$
#strong[在随机预言机上提供了非交互式零知识]。

]
我们注意到，在攻击游戏 20.3
的模拟世界中，对于证明查询，对手必须提供一个见证，尽管这个见证不会被传递给模拟器。因此，模拟器只需要为真陈述生成模拟证明即可。

我们接下来表明，只要底层的 Sigma 协议是特殊 HVZK
的，并且有不可预测承诺（见定义 19.7），则 Fiat-Shamir 变换总是能导出一个
niZK。

#fig("fig:20-2")[
Fiat-Shamir 的 niZK 模拟器
]
#thm("20.3")[
令 $Pi = ( P \, V )$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$
上的一个特殊 HVZK 的 Sigma 协议，且其具有不可预测承诺，并令
$upright(F S) upright("-") Pi$ 是由 $Pi$ 导出的含有哈希函数 $H$ 的
Fiat-Shamir 非交互式证明系统，如果 $H$ 被建模为一个随机预言机，那么
$upright(F S) upright("-") Pi$ 是 niZK。

特别地，存在一个模拟器 $S i m$，如果 $cal(A)$ 是一个如攻击游戏 20.3
中那样攻击 $upright(F S) upright("-") Pi$ 和 $S i m$
的对手，如果它最多能够发起 $Q_(upright(p))$ 次合理证明查询和
$Q_(upright(r o))$ 次随机预言机查询，并且如果 $Pi$ 有
$delta$-不可预测承诺，则有：

$ upright(n i Z K sans(a d v)) [ cal(A) \, upright(F S)_Pi \, S i m ] lt.eq Q_(upright(p)) ( Q_(upright(p)) + Q_(upright(r o)) ) dot.op delta $

]
#proof[
基本思想类似于定理 19.7 中 Schnorr 签名方案的安全性证明。我们的 niZK
模拟器的原理见图 20.2。这里我们假设 $S i m_1$ 是由 $Pi$ 的特殊 HVZK
属性保证的模拟器。读者可以自行验证定理 20.3
中的不等式，具体的论证过程与定理 19.7
的证明非常相似。我们不要求模拟器#emph[总是]返回一个合法的证明（但是如果定义
20.5 得到满足的话，这应该以压倒性的概率发生）。

]
== 计算性零知识性及其应用

事实证明，对于某些关系，我们需要更宽松的零知识的概念，以便得到更有效的
Sigma 协议。我们下面先用一个例子来建立直观上的感受。

=== 例子：范围证明

如 20.2 节中那样，我们还是使用乘性 ElGamal 加密方案。现在，假设 Bob
的公钥是 $u = g^alpha in bb(G)$，私钥是
$alpha in bb(Z)_q$。像往常一样，$bb(G)$ 是一个素阶 $q$
的循环群，生成元为 $g in bb(G)$。

我们现在进一步推广例 20.3，假如 Alice 现在加密的不再是一个比特
$b$，而是一个 $d$ 比特的数字 $x$，因此有
$x in { 0 \, dots.h \, 2^(d - 1) }$。为了进行加密，Alice 将 $x$
编码为一个群元素 $g^x$，然后用 Bob 的公钥 $u$
对这个群元素进行加密。由此产生的密文形如 $( v \, e )$，其中
$v = g^beta$，$e = u^beta g^x$。我们假设 $2^d < q$，那么 $x$
的编码方案是一个双射。像之前一样，Alice 想让 Charlie 相信 $( v \, e )$
确实来自于 Bob 的公钥加密的一个 $d$ 比特数字，但又不透露任何其他信息。

因此，我们希望有一个关系：
$ cal(R) = #scale(x: 240%, y: 240%)[{] #scale(x: 180%, y: 180%)[(] ( beta \, gamma \, x ) \, ( u \, v \, e ) #scale(x: 180%, y: 180%)[)] #h(0em) : #h(0em) v = g^beta \, #h(0em) e = u^beta dot.op g^x \, #h(0em) x in { 0 \, dots.h \, 2^(d - 1) } #h(0em) #scale(x: 240%, y: 240%)[}] $
上的 Sigma 协议。这里我们假设 $d$ 是一个固定的公共值。

一个直接的方法就是使用我们在例 20.3 中所使用的 OR
证明构造。也就是说，Alice 可以分别证明
$x = 0$，$x = 1$，$dots.h.c$，或者
$x = 2^(d - 1)$。虽然这个想法可行，但由此产生的 Sigma
协议的通信和计算开销将与 $2^d$
成正比。事实上我们可以做得更好，我们可以构建一个复杂度与 $d$
成#emph[线性]关系的 Sigma 协议，而不是成#emph[指数]关系。

下面是具体的方法。Alice 首先用二进制表示 $x$，即令
$x = sum_(i = 0)^d 2^i b_i$，其中$b_i in { 0 \, 1 }$对于$i = 0 \, dots.h \, d - 1$成立。接下来
Alice 分别加密每一比特。为了得到一个更简单有效的协议，她使用我们在练习
11.8 中讨论的 ElGamal 加密方案的变体。具体地，Alice 会生成一个随机公钥
$( u_0 \, dots.h \, u_(d - 1) ) in bb(G)^d$，然后随机选择
$beta_0 in bb(Z)_q$ 并计算 $v_0 arrow.l g^(beta_0)$；最后，她对
$i = 0 \, dots.h \, d - 1$ 计算
$e_i arrow.l u_i^(beta_0) g^(b_i)$。因此，$( v_0 \, e_0 \, e_1 \, dots.h \, e_(d - 1) )$
就是用公钥 $( u_0 \, dots.h \, u_(d - 1) )$ 加密
$( b_0 \, dots.h \, b_(d - 1) )$ 的结果。然后 Alice 将
$v_0$，$( u_0 \, dots.h \, u_(d - 1) )$ 和
$( e_0 \, dots.h \, e_(d - 1) )$ 发送给
Charlie，并向他证明(i)每个被加密的 $b_i$ 都是一个比特；(ii)
$sum_i 2^i b_i = x$。为了证明(i)，Alice 会使用一个类似于例 20.5
中所使用的技术，利用 $b_i in { 0 \, 1 } arrow.l.r.double b_i^2 = b_i$
这一事实。

为了证明(i)和(ii)，Alice 和 Charlie 可以使用 19.5.3
小节中介绍的通用线性协议。因此，Alice 向 Charlie 证明存在：
$ beta \, x \, quad beta_0 \, quad b_0 \, dots.h \, b_(d - 1) \, quad tau_0 \, dots.h \, tau_(d - 1) $
使得： #eqn("20.11")[$  & v = g^beta \, quad e = u^beta g^x\
 & v_0 = g^(beta_0)\
 & e_i = u_i^(beta_0) g^(b_i) \, quad v_0^(b_i) = g^(tau_i) \, quad e_i^(b_i) = u_i^(tau_i) g^(b_i) #h(0em) #h(0em) ( i = 0 \, dots.h \, d - 1 )\
 & x = b_0 + 2 b_1 + dots.h.c + 2^(d - 1) b_(d - 1) quad quad} $]
式 (20.11) 中第一行表明 $( v \, e )$ 来自用 $u$ 加密的
$g^x$。第二行表明每个被加密的 $b_i$ 都是一个比特，使用例 20.5
中所展示的技术的一个变体，其中
$tau_i = beta_0 b_i$，第三行表明这些比特就是 $x$ 的二进制表示。

所以，该协议的整体结构如下：

+ Alice 生成 $v_0$，$( u_0 \, dots.h \, u_(d - 1) )$ 和
  $( e_0 \, dots.h \, e_(d - 1) )$，并将这些辅助群元素发送给 Charlie；

+ Alice 和 Charlie 共同运行式 (20.11) 所描述的通用线性 Sigma 协议。

我们首先就可以观察到，通过让 Alice 在通用线性 Sigma
协议的承诺信息之上“捎带”一些辅助群元素，这个协议在整体上仍然具有一般
Sigma 协议的基本结构。

读者可以自行证明该协议能够提供存在健全性。

在这里，我们感兴趣的问题是，这个协议在何种意义上是零知识的？问题在于，尽管通用线性协议是特殊
HVZK 的，但是整个协议并非如此，因为对 $x$ 的比特的加密仍然会向 Charlie
透露 $x$ 的一些信息。直观地说，在 DDH
假设下，这些加密是不应该透露任何信息的。因此该协议尽管仍然是零知识的，但只是#emph[计算上]的零知识。为了进一步增强零知识的概念，我们下面会定义特殊#emph[计算性]
HVZK 的概念。

=== 特殊计算性 HVZK

我们在定义 19.5 中定义了 Sigma 协议的特殊 HVZK
的概念。现在，我们放松定义 19.5，以定义一个较弱的特殊#emph[计算性] HVZK
的概念，简称为特殊
cHVZK。我们的想法是，我们不要求真实定义和模拟定义的分布是#emph[完全相同]的，而只要求它们在#emph[计算上不可区分]。

令 $Pi = ( P \, V )$ 是一个 $cal(R) subset.eq cal(X) times cal(Y)$
上的 Sigma 协议，其挑战空间为 $cal(C)$。如定义 19.5，$Pi$
的#emph[模拟器]是一个有效概率性算法 $S i m$，它接受
$( y \, c ) in cal(Y) times cal(C)$ 作为输入，并且总是输出数对
$( t \, z )$，使得 $( t \, c \, z )$ 是 $y$ 的一个接受对话。

#game("20.4", title: "特殊 cHVZK")[
令 $Pi = ( P \, V )$ 是 $cal(R) subset.eq cal(X) times cal(Y)$
上的一个 Sigma 协议，其挑战空间为 $cal(C)$。如上所述，令 $S i m$ 是 $Pi$
的一个模拟器。对于一个给定的对手 $cal(A)$，我们定义两个实验：实验 $0$
和实验 $1$。在这两个实验中，$cal(A)$ 一开始就计算
$( x \, y ) in cal(R)$，并将 $( x \, y )$ 提交给挑战者。

- 在实验 $0$ 中，挑战者运行 $P ( x \, y )$ 和 $V ( y )$
  之间的协议，并将得到的对话 $( t \, c \, z )$ 交给 $cal(A)$。

- 在实验 $1$ 中，挑战者计算：
  $ c arrow.l^(upright(R)) cal(C) \, quad ( t \, z ) arrow.l^(upright(R)) S i m ( y \, c ) $
  并将模拟的对话 $( t \, c \, z )$ 交给 $cal(A)$。

在游戏结束时，$cal(A)$ 计算并输出一个比特 $hat(b) in { 0 \, 1 }$。

对于 $b = 0 \, 1$，令 $W_b$ 是 $cal(A)$ 在实验 $b$ 中输出 $1$ 的事件。
我们定义 $cal(A)$ 对于 $Pi$ 和 $S i m$ 的优势为：
$ upright(c H V Z K sans(a d v)) [ cal(A) \, Pi \, S i m ] := #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] $

]
#defn("20.6")[
如果存在一个 $Pi$ 的模拟器 $S i m$，使得对于每个有效对手 $cal(A)$
来说，$upright(c H V Z K sans(a d v)) [ cal(A) \, Pi \, S i m ]$
的值都可忽略不计，我们就称 $Pi$ 是#strong[特殊计算性 HVZK]
的，简称为#strong[特殊 cHZVK] 的。

]
许多对特殊 HVZK 的 Sigma 协议成立的结论也对特殊 cHVZK 的 Sigma
协议成立：

- 如果使用一个 cHVZK 的协议代替 HVZK 的协议，定理 19.15
  仍然成立，但具体的安全边界变成了：
  $ upright(I D 2 sans(a d v)) [ cal(A) \, cal(I) ] lt.eq upright(I D 1 sans(a d v)) [ cal(B) \, cal(I) ] + Q dot.op upright(c H V Z K sans(a d v)) [ cal(B)' \, Pi \, S i m ] $
  其中 $Q$ 是在窃听攻击中获得的交互记录数量的上界。这个 $Q$
  的系数来自于应用一个标准混合论证，它允许我们用 $Q$ 次模拟对话代替 $Q$
  次真实对话。

- 引理 19.17 也可以被改编以适用于 cHVZK 的协议，此时，式 (19.20)
  中的安全边界变成了：
  $ epsilon.alt lt.eq r / N + sqrt(r epsilon.alt') + Q dot.op upright(c H V Z K sans(a d v)) [ cal(B)' \, Pi \, S i m ] $
  其中 $Q$ 仍是在窃听攻击中获得的交互记录数量的上界。

- 定理 20.3 对于 cHVZK 的 Sigma
  协议也仍然成立。同样地，具体的安全上界新增了一项
  $Q_(upright(p)) dot.op upright(c H V Z K sans(a d v)) [ cal(B) \, Pi \, S i m_1 ]$，其中
  $Q_(upright(p))$ 是证明查询的次数。

然而，我们注意到，定理 19.21（关于见证独立性）对于 cHVZK
#emph[并不]成立。

#note[
#strong[范围证明.]

读者可以自行证明，我们在 20.4.1 小节中介绍的证明加密数值在区间
$[ 0 \, 2^d )$ 中的 Sigma 协议是特殊 cHVZK 的。

]
=== 一种用于非线性关系的无约束通用协议

我们在 20.4.1 小节中所使用的技术可以被推广，以允许我们将形如
$x_i = x_j dot.op x_k$
的非线性关系添加到通用线性协议所处理的线性方程组中，就像我们在 20.2.1
小节中所做的那样。然而，与 20.2.1
小节不同，我们不需要引入任何辅助方程。我们需要为这种推广所付出的代价是，我们现在只能实现特殊
cHVZK，而不是 HVZK。

同样地，令 $bb(G)$ 是一个由 $g in bb(G)$ 生成的素阶 $q$ 的循环群，令
$phi.alt$ 是一个如式 (19.13) 的方程，但其中包含形如
$x_i = x_j dot.op x_k$ 的非线性方程。假设证明者和验证者都得到了
$phi.alt$，并且证明者还得到满足 $phi.alt$ 的变量
$( x_1 \, dots.h \, x_n )$ 的一组赋值
$( alpha_1 \, dots.h \, alpha_n )$。证明者采用如下方法构造一个新的方程
$phi.alt'$。证明者首先随机选择一个 $beta in bb(Z)_q$ 并计算
$v arrow.l g^beta$，然后将等式 $v = g^y$ 添加到 $phi.alt$ 中，其中 $y$
是一个新的变量。随后，对于 $phi.alt$ 中的每个非线性方程
$x_i = x_j dot.op x_k$，证明者随机选择 $u in bb(G)$ 并计算
$e arrow.l u^beta g^(alpha_j)$，然后将方程：
#eqn("20.12")[$ e = u^y g^(x_j) \, quad v^(x_k) = g^t \, quad e^(x_k) = u^t g^(x_i) $]
添加到 $phi.alt$ 中，其中 $t$
是另一个新的变量。这就产生了一个新的可由通用线性协议处理的公式
$phi.alt'$。然后证明者将由 $v$
组成的辅助群元素集合以及每个非线性方程所对应的群元素 $u$ 和 $e$
发送给验证者。

基于这些辅助群元素，验证者就可以重建公式
$phi.alt'$，这样证明者和验证者都可以对 $phi.alt'$
运行通用线性协议。验证者为变量 $y$ 赋值 $beta$，为每个非线性方程
$x_i = x_j dot.op x_k$ 所产生的变量 $t$ 赋值
$tau := beta alpha_k$。此外，验证者可以在通用线性协议的承诺信息之上“捎带”辅助群元素，从而使产生的协议具有正确的通信模式。

读者可以自行证明，上述转换所产生的 Sigma 协议是特殊 cHVZK 的（在 DDH
假设下，参见练习 11.8），并且能为关系 (19.14) 提供知识健全性，其中的公式
$phi.alt$ 现在可以是上面介绍的非线性形式。

在上述转换过程中，有几个地方还存在改善空间。比如 $u$ 和式 (20.12)
的第一个方程可以在所有 $x_j$
是第一个乘数的非线性方程中重复使用。同样地，$t$ 和式 (20.12)
的第二个方程也可以在所有 $x_k$ 是第二个乘数的非线性方程中重复使用。

#note[
#strong[范围证明2.]

不难看出，我们之前介绍的范围证明协议可以由上面的转换导出。Alice 想向
Charlie 证明存在：
$ beta \, x \, quad beta_0 \, quad b_0 \, dots.h \, b_(d - 1) $ 使得：
$ v = g^beta \, quad e = u^beta g^x \, quad x = sum_(i = 0)^(d - 1) 2^i b_i \, quad b_i = b_i^2 #h(0em) #h(0em) ( i = 0 \, dots.h \, d - 1 ) $
成立。读者可以自行证明，应用上面介绍的非线性到线性的转换，我们可以直接得到
20.4.1
小节中介绍的协议（在转换中，$v_0$和$beta_0$扮演$v$和$beta$的角色）。

]
== 有效多轮协议

待写。

== 零知识简洁非交互式知识论证(SNARK)

待写。

== 一个有趣的应用：一切能被证明的事情都可以被零知识证明

待写。

== 笔记

要添加的文献引用。

== 练习

#exer("20.1")[

]
#exer("20.2")[

]
#exer("20.3")[

]
#exer("20.4")[

]
#exer("20.5")[

]
#exer("20.6")[

]
#exer("20.7")[

]
#exer("20.8")[

]
#exer("20.9")[

]
#exer("20.10")[

]
#exer("20.11")[

]
#exer("20.12")[

]
#exer("20.13")[

]
#exer("20.14")[

]
#exer("20.15")[

]
#exer("20.16")[

]
#exer("20.17")[

]
#exer("20.18")[

]
#exer("20.19")[

]
#exer("20.20")[

]
#exer("20.21")[

]
#exer("20.22")[

]
#exer("20.23")[

]
#exer("20.24")[

]
#exer("20.25")[

]
#exer("20.26")[

]
