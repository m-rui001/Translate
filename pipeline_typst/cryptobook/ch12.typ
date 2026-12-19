#import "style.typ": *
// 由原书 PDF 分块翻译整理

= 选择密文安全的公钥加密

== 选择密文安全的公钥加密

在第 11 章中，我们介绍了公钥加密的概念，并定义了一种基本的安全性，称为语义安全（semantic security），它与对称密钥情形下相应的语义安全概念完全类似。我们观察到，在公钥情形下，语义安全蕴含针对选择明文攻击的安全性，即 CPA 安全。

在本章中，我们研究更强的安全性概念：针对选择密文攻击（chosen ciphertext attack）的安全性，即 CCA 安全。在 CPA 攻击游戏中，解密密钥从未被使用，因此在任何实际使用解密密钥来解密消息的现实场景中，CPA 安全都无法提供任何保证。CCA 安全的概念旨在刻画广泛的现实世界攻击，它被视为公钥情形下安全性的“金标准”。

我们在 9.2 节中简要介绍过对称密钥情形下的 CCA 安全概念，而公钥情形下的定义只是对称密钥情形下定义的直接翻译。然而，事实证明，CCA 安全在公钥情形中所起的作用比在对称密钥情形中更为根本。

== 基本定义

与往常一样，我们用攻击游戏来形式化这一安全概念，它是把对称情形下的 CCA 攻击游戏（攻击游戏 9.2）直接改造到公钥情形。

#game("12.1", title: "CCA 安全" )[对于定义在 $(M, C)$ 上的公钥加密方案 $E = (G, E, D)$ 以及给定的对手 $A$，我们定义两个实验。

实验 $b$（$b = 0, 1$）：

- 挑战者计算 $(upright("pk"), upright("sk")) arrow.l.r arrow.r G()$，并把 $upright("pk")$ 发送给对手。
- $A$ 随后向挑战者发起一系列询问。每个询问可以是以下两种类型之一：
  - 加密询问：对 $i = 1, 2, dots.h$，第 $i$ 个加密询问由一对消息 $(m_(upright("i0")), m_(upright("i1"))) in M^2$ 组成，二者长度相同。挑战者计算 $c_i arrow.l.r arrow.r E(upright("pk"), m_(upright("ib")))$，并把 $c_i$ 发送给 $A$。
  - 解密询问：对 $j = 1, 2, dots.h$，第 $j$ 个解密询问由一个密文 $hat(c)_j in C$ 组成，该密文不得是之前加密询问的响应之一，即 $hat(c)_j in.not {c_1, c_2, dots.h}$。挑战者计算 $hat(m)_j arrow.l D(upright("sk"), hat(c)_j)$，并把 $hat(m)_j$ 发送给 $A$。
- 在游戏结束时，对手输出一个比特 $hat(b) in {0, 1}$。

设 $W_b$ 为事件“$A$ 在实验 $b$ 中输出 1”，并定义 $A$ 相对于 $E$ 的优势为

$ upright("CCAadv")[A, E] := |Pr[W_0] - Pr[W_1]| / 2 . $]

#defn("12.1", title: "CCA 安全" )[如果对于所有有效对手 $A$，值 $upright("CCAadv")[A, E]$ 都可忽略不计，则称公钥加密方案 $E$ 是针对选择密文攻击语义安全的，或简称 CCA 安全。]

正如在对称密钥情形中所做的那样，我们可以考虑一个受限的攻击游戏，其中对手只发起一次加密询问：

#defn("12.2", title: "1CCA 安全" )[在攻击游戏 12.1 中，如果对手 $A$ 被限制只能发起一次加密询问，我们将其优势记为 $upright("1CCAadv")[A, E]$。如果对于所有有效对手 $A$，值 $upright("1CCAadv")[A, E]$ 都可忽略不计，则称公钥加密方案 $E$ 是针对选择密文攻击的一次性语义安全的，或简称 1CCA 安全。]

注意，如果去掉解密询问，1CCA 安全就对应于语义安全，而 CCA 安全对应于 CPA 安全。我们在定理 11.1 中证明了公钥加密方案的语义安全蕴含 CPA 安全。类似的结果在选择密文安全方面也成立，即 1CCA 安全蕴含 CCA 安全。

#thm("12.1")[如果公钥加密方案 $E$ 是 1CCA 安全的，那么它也是 CCA 安全的。特别地，对于每个相对于 $E$ 玩攻击游戏 12.1、且向其挑战者发起至多 $Q_e$ 次加密询问的 CCA 对手 $A$，存在一个如定义 12.2 中的 1CCA 对手 $B$，其中 $B$ 是围绕 $A$ 的一个简单包装器，使得

#eqn("12.1")[$ upright("CCAadv")[A, E] = Q_e dot upright("1CCAadv")[B, E] . $]]

该证明是一个简单的混合论证，与定理 11.1 的证明几乎完全相同，我们把细节留给读者作为一个简单的练习。再使用一层混合论证，还可以把这一结果推广到多密钥情形——见练习 12.6。

由于 1CCA 安全蕴含 CCA 安全，如果我们想证明某个特定的公钥加密方案是 CCA 安全的，通常只需证明 1CCA 安全即可。因此，更详细地研究 1CCA 攻击游戏会很有帮助。我们可以把 1CCA 攻击游戏看作按一系列阶段进行：

- 初始化阶段：挑战者生成 $(upright("pk"), upright("sk")) arrow.l.r arrow.r G()$，并把 $upright("pk")$ 发送给对手。
- 阶段 1：对手向挑战者提交一系列解密询问；每个这样的询问是一个密文 $hat(c) in C$，挑战者以 $hat(m) arrow.l D(upright("sk"), hat(c))$ 作为回应。
- 加密询问：对手向挑战者提交一次加密询问 $(m_0, m_1)$；在实验 $b$（其中 $b = 0, 1$）中，挑战者以 $c arrow.l.r arrow.r E(upright("pk"), m_b)$ 作为回应。
- 阶段 2：对手再次向挑战者提交一系列解密询问；每个这样的询问是一个密文 $hat(c) in C$，但受限于 $hat(c) != c$，挑战者以 $hat(m) arrow.l D(upright("sk"), hat(c))$ 作为回应。
- 结束：在游戏结束时，对手输出一个比特 $hat(b) in {0, 1}$。

与往常一样，如 2.2.5 节所讨论的，攻击游戏 12.1 可以改写为一个“猜比特”游戏：挑战者不再运行两个独立的实验，而是随机选取 $b in {0, 1}$，然后针对对手 $A$ 运行实验 $b$。在这个游戏中，我们把 $A$ 的猜比特优势 $upright("CCAadv")^*[A, E]$（以及 $upright("1CCAadv")^*[A, E]$）度量 为 $|Pr[hat(b) = b] - 1/2|$。2.2.5 节的一般性结论在这里同样适用：

#eqn("12.2")[$ upright("CCAadv")[A, E] = 2 dot upright("CCAadv")^*[A, E]. $]

类似地，对于被限制只能发起一次加密询问的对手，我们有：

#eqn("12.3")[$ upright("1CCAadv")[A, E] = 2 dot upright("1CCAadv")^*[A, E]. $]
== 理解 CCA 安全

CCA 安全的定义乍看之下可能相当不直观。事实上，人们可能会问：在攻击游戏中，为什么对手可以让除他真正想解密的消息之外的任何消息被解密？

一个回答是：如果没有这一限制，这个定义将不可能被满足。然而，这并不是一个令人满意的回答，而且它回避了一个问题，即整个定义框架是否有意义。

在本节中，我们从多个角度探讨 CCA 安全的定义。希望读者在读完本节后，能够理解为什么这个定义是有意义的，以及它有什么用处。

=== CCA 安全与密文可塑性

我们的第一个例子说明了 CCA 安全系统的一个重要性质：它们是不可塑的（non-malleable）。我们在此不给出其形式化定义，但粗略地说，不可塑性意味着：给定若干未知消息的加密结果，对手不可能创建出新的密文，使其解密后得到的消息与原始消息之间存在某种特定关系。

考虑一位通过电子邮件收取作业的教授 Bob。此外，假设 Bob 为某个公钥加密方案生成一对公钥/私钥 $(upright("pk"), upright("sk"))$，并把 $upright("pk")$ 发给他的所有学生。当学生 Alice 提交一封电子邮件时，她用 $upright("pk")$ 对其加密。

为了使问题具体化，假设该公钥加密方案是 11.4 节中介绍的语义安全方案 $E_"TDF"$，它基于一个陷门函数以及某个对称密码 $E_s$。对 $E_s$ 的唯一要求是它是语义安全的，因此我们不妨假设 $E_s$ 是一个流密码（例如计数器模式下的 AES）。

当 Alice 使用 $E_"TDF"$ 和 $upright("pk")$ 加密包含其作业的电子邮件消息 $m$ 时，得到的密文形如 $(y, c)$，其中 $y = F(upright("pk"), x)$，$c = G(H(x)) xor m$。这里 $H$ 是一个哈希函数，$G$ 是一个 PRG。

正如我们在 3.3.2 节中所看到的，任何流密码都是极易被塑性的，而公钥方案 $E_"TDF"$ 继承了这一弱点。特别地，攻击者 Molly 在这里基本上可以做她在 3.3.2 节中所做的同样的事情。也就是说，假设 Alice 的电子邮件消息 $m$ 以头部 `From:Alice` 开头，通过翻转对称密钥密文 $c$ 的几个比特，Molly 得到另一个密文 $c$，它（在同一个对称密钥下）解密为消息 $m$，该消息与 $m$ 完全相同，只是头部变成了 `From:Molly`。Molly 无需知道 Alice 电子邮件消息中除头部之外的任何内容，就可以做到这一点。

利用上述技术，Molly 可以按如下方式“窃取”Alice 的作业。她截获 Alice 的密文 $(y, c)$。然后她按上述方法修改对称密钥密文 $c$ 得到 $c$，并把公钥密文 $(y, c)$ 发送给 Bob。现在，当 Bob 教授解密 $(y, c)$ 时，他看到的实质上就是 Alice 的作业，但 Bob 会误以为这份作业是 Molly 提交的，并因此给 Molly 记分。

到目前为止所描述的攻击是选择密文攻击的一个很好的例子，如果该公钥加密方案真的是 CCA 安全的，这种攻击就不可能成功。事实上，如果给定 $(y, c)$，Molly 能够创建一个新的密文 $(y, c)$，其中头部 `From:Alice` 被改为 `From:Molly`，那么该系统就不可能是 CCA 安全的。对于这样的系统，我们可以设计一个简单的 CCA 对手 $A$，它在 CCA 安全游戏中具有优势 1。方法如下。

- 创建一对消息，二者具有相同的头部，但正文不同。我们的对手 $A$ 将这一对消息作为加密询问提交，得到 $(y, c)$。
- $A$ 然后使用 Molly 的算法创建一个密文 $(y, c)$，它应当加密的是一条头部不同但正文相同的消息。
- $A$ 然后把 $(y, c)$ 作为解密询问提交，并根据它看到的正文输出 0 或 1。

正如我们所展示的，如果 Alice 使用 CCA 安全的系统加密她的作业，她就可以确信没有人能通过修改她提交的密文来窃取她的作业。然而，CCA 安全并不能防止针对这个作业提交系统的所有攻击。攻击者可以恶意地以 Alice 的名义提交一份作业，从而可能损害她在课程中的成绩。事实上，任何人都可以向教授发送一份加密的作业，特别是一份以 `From:Alice` 开头的作业。防止这类攻击需要我们稍后开发的工具。我们将在 13.7 节中开发签密（signcryption）的概念，它是防止这种攻击的一种方法。

=== CCA 安全与认证

当我们在 9.2 节中首次接触对称密钥情形下的 CCA 安全概念时，我们看到 CCA 安全可由 AE 安全（即密文完整性加上 CPA 安全）推出。此外，我们还看到，使用先加密后 MAC（encrypt-then-MAC）的方法，可以很容易地为任何 CPA 安全的加密方案添加密文完整性。我们在这里要说明的是，这种方法在公钥情形下行不通：仅仅添加一个认证包装并不能使系统达到 CCA 安全。

再次考虑上一节中的作业提交系统例子。如果我们从一个本身不是 CCA 安全的方案（如 $E_"TDF"$）出发，我们或许希望通过先加密后 MAC 使其达到 CCA 安全：Alice 用由 $(y, c)$ 计算出的某种认证数据来包装密文 $(y, c)$。比如说，Alice 使用她与 Bob 共享的一个密钥，对 $(y, c)$ 计算一个 MAC 标签 $t$

并将 `(y, c, t)` 发送给 Bob（或者，她也可以不用 MAC，而是对 `(y, c)` 计算数字签名，这一概念将在第 13 章中讨论）。Bob 可以检查认证数据，以确保密文确实是由 Alice 生成的。然而，无论使用何种认证包装方式，Molly 仍然可以实施上一节所描述的攻击。方法如下。Molly 截获 Alice 的密文 `(y, c, t)`，并像之前一样计算出 `(y, c′)`。现在，由于 Molly 是 Bob 课程中的注册学生，她大概率使用与所有其他学生相同的认证机制，因此她只需对密文 `(y, c′)` 计算自己的认证标签 `t′`，并将 `(y, c′, t′)` 发送给 Bob。Bob 收到 `(y, c′, t′)` 后，便相信了该密文的真实性。当 Bob 解密 `(y, c′)` 时，报头 `From:Molly` 看起来与认证结果完全一致。

哪里出问题了？为什么认证密文的策略在对称密钥环境下能为我们提供 CCA 安全性，而在公钥环境下却不行？原因很简单：在公钥环境下，任何人都被允许使用 Bob 的公钥向 Bob 发送加密消息。公钥加密所提供的这种额外灵活性使得实现 CCA 安全性更具挑战性，而 CCA 安全性对于现实世界系统的安全至关重要。（当我们在 13.7 节讨论签密时，将详细讨论如何安全地组合 CCA 安全的公钥加密与数字签名。）

== CCA 安全性与密钥托管

再考虑 11.1.2 节讨论的密钥托管示例。回忆一下，在该示例中，Alice 使用对称密钥 `k` 加密文件 `f`。除此之外，Alice 还与加密文件一起存储该文件加密密钥的托管副本。这里，托管是在某个托管服务的公钥下对 `k` 的加密 `cES`。如果 Alice 为某家公司工作，那么在需要时，Alice 的经理或其他授权实体可以通过向托管服务出示 `cES` 请求解密来取回该文件的加密密钥。

如果托管服务使用 CCA 安全的加密方案，那么就可以实现一种能够防范潜在滥用的访问控制策略。可以按如下方式实现。假设在构造托管密文 `cES` 时，Alice 在托管服务的公钥下对二元组 `(k, h)` 进行加密，其中 `h` 是与文件 `f` 关联的元数据 `md` 的抗碰撞哈希：元数据可能包括文件所有者的身份（此处为 Alice）、文件名、文件的创建时间和/或修改时间。我们还假设所有这些元数据 `md` 都以明文形式与加密文件一起存储在文件系统上。

现在假设某个请求实体向托管服务出示托管密文 `cES` 以及相应的元数据 `md`。托管服务可以基于给定的元数据以及请求实体的身份或凭证，施加某种类型的访问控制策略。这样的策略可能非常针对特定的公司或组织。例如，请求实体可能是 Alice 的经理，而公司政策规定 Alice 的经理应当有权访问 Alice 拥有的所有文件。或者，请求实体可能是一名外部审计员，应有权访问某些员工在特定日期创建的所有文件。

要真正执行这一访问控制策略，托管服务不仅必须验证请求实体的凭证和所提供的元数据是否符合访问控制策略，还必须执行以下检查：在解密托管密文 `cES` 得到二元组 `(k, h)` 之后，必须检查 `h` 是否与请求实体所提供元数据的哈希值相匹配。只有当两者匹配时，托管服务才将密钥 `k` 释放给请求实体。

这种类型的访问控制可以防止某些滥用行为。例如，考虑有权访问某些员工在特定日期创建的所有文件的外部审计员。假设这位审计员本人有点过于多管闲事，想在审计期间探知 Alice 某个不属于审计目标文件的个人文件中的信息。上述托管服务实现与 CCA 安全性相结合，可确保这位好管闲事的审计员无法获取这一未经授权的信息。确实，假设 `cES` 是与 Alice 个人文件相关联的托管密文，该文件不属于审计范围，并且该文件具有元数据 `md`。假设审计员向托管服务提交了一个二元组 `(c′ES, md′)`。有几种情况需要考虑：

- 如果 `md′ = md`，那么托管服务将拒绝该请求，因为 Alice 个人文件的元数据 `md` 不符合审计的范围；
- 如果 `md′ ≠ md` 且 `c′ES = cES`，那么哈希函数的抗碰撞性确保托管服务将拒绝该请求，因为 `c′ES` 解密结果中内嵌的哈希值将与所提供元数据 `md′` 的哈希值不匹配；
- 如果 `md′ ≠ md` 且 `c′ES ≠ cES`，那么托管服务可能会接受也可能会拒绝该请求，但即使它接受了，CCA 安全性以及 `c′ES ≠ cES` 这一事实也确保不会泄露关于 Alice 个人文件加密密钥的任何信息。

这种托管服务的实现相当不错，但远非完美：

- 它假设 Alice 遵循协议，即确实对文件加密密钥连同正确的元数据进行加密。实际上，这一假设也许并不太不合理，因为这些任务将由文件系统代表 Alice 自动执行，所以行为不端的 Alice 想绕过这一协议可能并不容易。
- 它假设请求实体与托管服务之间不会串通。

将元数据视为关联数据。在 12.7 节中，我们将定义带关联数据的公钥加密，它是 9.5 节中带关联数据的对称加密在公钥情形下的对应物。在这里，公钥加密和解密算法接受第三个输入，称为关联数据。关键在于，如果解密时给定的关联数据与加密时使用的关联数据不同，则解密不会泄露任何有用信息。

上述托管系统中的元数据信息 `md` 可以作为关联数据来处理，而不必将其附加到明文中。这样可以在实现相同安全目标的同时得到更短的密文。事实上，出于上述目的将元数据关联到密文，是关联数据在公钥加密方案中非常典型的一种应用。

== 作为抽象接口的加密

为了结束我们关于 CCA 安全性的动机性讨论，我们将说明它从抽象层面刻画了一个“正确”且十分自然的安全性概念。我们的做法是将加密描述为一个抽象接口，正如 9.3 节在对称情形下所讨论的那样。

设定如下。我们有一个发送方 S 和一个接收方 R，他们参与某个协议，期间 S 将消息 `m1, m2, …` 投入其发件箱，而 R 从其收件箱中取出消息。虽然 S 与 R 并不共享秘密密钥，但我们假设 R 已经生成了公钥/私钥对 `(pk, sk)`，并且 S 知道 R 的公钥 `pk`。

这就是抽象接口。在一个真实实现中，当 `mi` 被放入 S 的发件箱时，它会在 `pk` 下被加密，得到相应的密文 `ci`，并通过线路发送给 R。在接收端，当密文 `c-hat` 到达 R 一端的线路时，它会使用 `sk` 进行解密，如果解密结果是消息 `m-hat ≠ reject`，则消息 `m-hat` 被放入 R 的收件箱。

请注意，虽然我们在语法上将自己限制为单个发送方 S，但这一限制是表面上的：在一个拥有众多用户的系统中，所有用户都可以访问 R 的公钥，因此我们可以通过允许所有用户向 S 的发件箱投放消息来对此类系统建模。

正如 9.3 节所述，攻击者可能尝试以多种方式破坏通信：

- 攻击者可能丢弃、重排或复制 S 发送的密文。
- 攻击者可能修改 S 发送的密文，或注入以某种任意方式计算得到的密文。
- 攻击者可能对 S 发送的消息具有部分了解——甚至可能影响消息的选择。
- 攻击者可以获取 R 所取回的某些消息的部分知识，并判断送达 R 的某个给定密文是否被拒绝。

现在我们描述该接口的一个理想实现。它与 9.3 节中的理想实现略有不同——在那一节中，我们处理的是 AE 安全性的概念，而这里我们处理的是 CCA 安全性的概念。当 S 将 `mi` 投入其发件箱时，理想实现并不加密 `mi`，而是通过加密一个与 `mi` 毫无关系的哑消息 `dummy-i` 来创建密文 `ci`（除了二者长度应当相同之外）。这样，`ci` 仅作为 `mi` 的一个“句柄”，但不包含关于 `mi` 的任何信息（长度除外）。当 `ci` 到达 R 时，相应的消息 `mi` 被神奇地从 S 的发件箱复制到 R 的收件箱。如果一个密文 `c-hat` 到达 R，但它并非之前生成的 `ci` 之一，则理想实现照常使用 `sk` 对 `c-hat` 进行解密。

CCA 安全性意味着该服务的理想实现在实际效果上与真实实现等价。在理想实现中，我们看到消息是从 S 神奇地“跳”到 R 的，尽管攻击者可以通过让 R 解密其他密文而搜集到任何信息——在理想实现中，由 S 生成的密文仅仅是相应消息的句柄，而不携带任何其他有用信息。希望利用这一理想实现，分析更高层协议的安全性质将会容易得多。

请注意，即使在理想实现中，攻击者仍然可以丢弃、重排或复制密文，而这会导致相应的消息被丢弃、重排或复制。更高层的协议可以轻松采取措施来应对这些问题。

现在我们非正式地论证：当 `E` 是 CCA 安全的时，真实世界实现与理想实现是不可区分的。论证类似于 9.3 节中的论证。它分两步进行，从真实实现出发，在每一步中我们做一个微小的修改。

- 首先，我们如下修改 R 收件箱的真实实现。当密文 `c-hat` 到达 R 一端时，扫描 S 之前生成的密文列表 `c1, c2, …`，如果 `c-hat = ci`，则相应的消息 `mi` 被神奇地从 S 的发件箱复制到 R 的收件箱，而不实际运行解密算法。

`E` 的正确性性质确保这一修改的行为与真实实现完全相同。请注意，在这一修改中，到达 R 一端但不属于 S 之前生成的密文之一的任何密文，仍将照常使用 `sk` 进行解密。

- 其次，我们修改 S 发件箱的实现，将 `mi` 的加密替换为 `dummy-i` 的加密。R 收件箱的实现保持与第一次修改中相同。

这里正是我们使用 CCA 安全性质的地方：如果攻击者能够区分第二次修改与第一次修改，我们就可以利用该攻击者攻破 `E` 的 CCA 安全性。

由于第二次修改与理想实现完全相同，我们看到从攻击者的角度来看，真实实现与理想实现是不可区分的。

正如 9.3 节所述，我们忽略了由 S 生成的各 `ci` 不唯一这种可能性。当然，如果我们要在理想实现中把各 `ci` 视为句柄，唯一性似乎是一项必不可少的性质。与对称情形一样，CPA 安全性（由 CCA 安全性所蕴含）保证各 `ci` 以压倒性概率是唯一的（读者可以验证练习 5.12 的结论在公钥情形下同样成立）。

== 由陷门函数方案构造 CCA 安全加密

现在我们转向构造 CCA 安全的公钥加密方案。我们首先给出一个基于满足某些性质的一般陷门函数方案的构造。我们用它来从 RSA 得到一个 CCA 安全的系统。稍后，在 12.6 节中，我们将展示如何（在随机预言机模型下）从任意的 CPA 安全公钥加密方案构造合适的陷门函数。利用本节的结果，所有这些陷门函数都能为我们提供 CCA 安全的加密方案。

再次考虑 11.4 节讨论的公钥加密方案 `ETDF = (G, E, D)`，它基于定义在 `(X, Y)` 上的任意陷门函数方案 `T = (G, F, I)`。让我们简要回顾一下该方案：它使用定义在 `(K, M, C)` 上的对称密码 `Es = (Es, Ds)`，以及一个哈希函数 `H : X → K`，我们将后者建模为随机预言机。`ETDF` 的消息空间为 `M`，密文空间为 `Y × C`。`ETDF` 的密钥生成算法与 `T` 的密钥生成算法相同，加密与解密的工作方式如下：

$ E(upright("pk"), m) := quad "取" x arrow.l.double R X, "取" y = F(upright("pk"), x), "取" k = H(x), "取" c arrow.l.double R upright("Es")(k, m) quad "输出" (y, c); $
$ D(upright("sk"), (y, c)) := quad "取" x = I(upright("sk"), y), "取" k = H(x), "取" m = upright("Ds")(k, c) quad "输出" m. $

如果 `X ≠ Y`，也就是说，如果 `T` 不是陷门置换方案，我们必须对该方案稍加修改才能得到一个 CCA 安全的方案。基本上，我们修改解密算法，显式检查给定的值 `y in Y` 是否确实位于 `F(pk, dot)` 的像中。因此，我们将分析的方案是 `ETDF = (G, E, D)`，其中

$ D(upright("sk"), (y, c)) := quad "取" x = I(upright("sk"), y) $
$ quad "若" F(upright("pk"), x) = y quad "则" "取" k = H(x), "取" m = upright("Ds")(k, c) quad "否则" "取" m = upright("reject") quad "输出" m. $

我们将证明：在把 $H$ 建模为随机预言机、并满足适当假设的条件下，$E^ prime\_("TDF")$ 是 CCA 安全的。我们要做的第一个假设是 $E_s$ 是 1CCA 安全的（见第 9.6 节）。我们还必须假设 $T$ 是单向的。然而，当 $X != Y$ 时，我们需要一个稍强的假设：即使可以访问“像预言机”（image oracle），$T$ 仍是单向的。本质上，这意味着给定 $upright("pk")$ 和 $y = F(upright("pk"), x)$（其中 $x in X$ 是随机选取的），即使可以访问一个能回答形如“给定的 $hat(y) in Y$ 是否属于 $F(upright("pk"), dot)$ 的像？”这类任意问题的预言机，计算 $x$ 仍然是困难的。我们通过给出一个类似于攻击游戏 10.2、但对手可以访问像预言机的攻击游戏来形式化这一概念。

#game("12.2", title: "即使有像预言机也单向的陷门函数方案" )[对于定义在 $(X, Y)$ 上、给定的陷门函数方案 $T = (G, F, I)$ 以及给定的对手 $A$，攻击游戏运行如下：

- 挑战者计算
  $ (upright("pk"), upright("sk")) arrow.l.double G(), quad x arrow.l.double X, quad y arrow.l F(upright("pk"), x) $
  并把 $(upright("pk"), y)$ 发送给对手。
- 对手向挑战者发起一系列像预言机查询。每个这样的查询形如 $hat(y) in Y$，挑战者若 $F(upright("pk"), I(upright("sk"), hat(y))) = hat(y)$ 则回答“是”，否则回答“否”。
- 对手输出 $hat(x) in X$。

我们把对手在可以访问像预言机的条件下求逆 $T$ 的优势，记为 $"IOW"upright("adv")[A, T]$，定义为 $hat(x) = x$ 的概率。]

#defn("12.3")[我们称陷门函数方案 $T$ 是_在像预言机下单向的_，如果对所有有效对手 $A$，量 $"IOW"upright("adv")[A, T]$ 都是可忽略不计的。]

在练习 12.15 中，我们将证明（在随机预言机模型下）每个单向陷门函数方案都可以容易地转换成一个在像预言机下单向的方案。

下面的定理证明 $E^ prime\_("TDF")$ 的 CCA 安全性，其假设是：$T$ 在像预言机下单向，$E_s$ 是 1CCA 安全的（见定义 9.6），并且 $H$ 被建模为随机预言机。在练习 12.14 中，我们将在不同假设下对该方案给出另一种分析。

在证明该定理时，我们只证明 $E^ prime\_("TDF")$ 是 1CCA 安全的（见定义 12.2）。根据定理 12.1，这就足够了。回顾一下，在随机预言机模型中（见第 8.10 节），函数 $H$ 被建模为从所有函数集合 $"Funs"[X, K]$ 中随机选取的一个随机函数 $O$。这意味着在 1CCA 攻击游戏的随机预言机版本中，挑战者随机选取 $O$。在挑战者通常需要计算 $H$ 的任何计算中，它改为计算 $O$。此外，允许对手向挑战者询问函数 $O$ 在其选择的任意点上的取值。对手可以在其选择的任意时刻发起任意多次这样的“随机预言机查询”，并与通常的加密和解密查询任意交错进行。

我们用 $upright("1CCAadv")[A, E^ prime\_("TDF")]$ 表示 $A$ 在 1CCA 攻击游戏的随机预言机版本中对 $E^ prime\_("TDF")$ 的优势。

#thm("12.2")[假设 $H : X arrow.r K$ 被建模为随机预言机。如果 $T$ 在像预言机下单向，且 $E_s$ 是 1CCA 安全的，那么 $E^ prime\_("TDF")$ 是 CCA 安全的。

特别地，对于每个按定义 12.2 的随机预言机版本攻击 $E^ prime\_("TDF")$ 的 1CCA 对手 $A$，存在一个按攻击游戏 12.2 破坏 $T$ 单向性假设的求逆对手 $B$，以及一个按定义 9.6 攻击 $E_s$ 的 1CCA 对手 $B_s$，其中 $B$ 和 $B_s$ 是围绕 $A$ 的初等包装器，使得
#eqn("12.3")[$ upright("1CCAadv")[A, E^ prime\_("TDF")] lt.eq 2 dot "IOW"upright("adv")[B, T] + upright("1CCAadv")[B_s, E_s]. $]]

对于本定理在后文中的应用，我们在此记录对手 $B$ 满足的一些进一步的技术性质。

如果 $A$ 发起至多 $Q_d$ 次解密查询，那么 $B$ 发起至多 $Q_d$ 次像预言机查询。此外，$B$ 对函数 $F$ 的唯一依赖是它至多 $Q_"ro"$ 次把 $F(upright("pk"), dot)$ 作为子程序调用，其中 $Q_"ro"$ 是 $A$ 发起的随机预言机查询次数的上界；而且，如果 $B$ 产生输出 $hat(x)$，它总是在 $hat(x)$ 处计算 $F(upright("pk"), dot)$。

#proof[证明思路。证明的关键在于表明对手的解密查询并不能以任何实质性的方式帮助他。这在技术上意味着我们必须修改挑战者，使其能够在不使用私钥 $upright("sk")$ 的情况下计算解密查询的响应。实现这一点的技巧是利用如下事实：我们的挑战者负责实现随机预言机，并维护一张记录所有输入/输出对的表。假设目标密文（即由加密查询得到的那个密文）是 $(y, c)$，其中 $y = F(upright("pk"), x)$，并假设挑战者收到一个解密查询 $(hat(y), hat(c))$，其中 $y != hat(y) = F(upright("pk"), hat(x))$。

- 如果对手此前已在 $hat(x)$ 处查询过随机预言机，且 $hat(k)$ 是随机预言机在 $hat(x)$ 处的输出，那么挑战者直接用 $hat(k)$ 解密 $hat(c)$。
- 否则，如果对手没有发起过这样的随机预言机查询，那么挑战者并不知道正确的对称密钥——但对手也不知道。此时挑战者可以随意随机选取一个密钥 $hat(k)$，并用它解密 $hat(c)$；不过，挑战者必须做一些额外的簿记以保证一致性：如果对手将来在点 $hat(x)$ 处查询随机预言机，那么挑战者将“回填”（back-patch）随机预言机，使其在 $hat(x)$ 处的输出被置为 $hat(k)$。

我们还必须处理形如 $(y, hat(c))$（其中 $hat(c) != c$）的解密查询。直观上，在 $T$ 的单向性假设下，对手永远不会在 $x$ 处查询随机预言机，因此从对手的角度看，加密查询中使用的对称密钥 $k$，以及形如 $(y, hat(c))$ 的解密查询中使用的对称密钥，与随机密钥无异，于是 $E^ prime\_("TDF")$ 的 CCA 安全性可由 $E_s$ 的 1CCA 安全性立即得到。

在上面，我们忽略了形如 $(hat(y), hat(c))$、其中 $hat(y)$ 在 $F(upright("pk"), dot)$ 下没有原像的密文查询。真实的解密算法会拒绝这样的查询。这正是我们需要假设 $T$ 在像预言机下单向的原因——在归约中，我们需要这个像预言机来拒绝这种形式的密文。]

#proof[使用 1CCA 攻击游戏的比特猜测版本来证明该定理会比较方便。我们证明：
#eqn("12.4")[$ upright("1CCAadv")^ast[A, E^ prime\_("TDF")] lt.eq "IOW"upright("adv")[B, T] + upright("1CCAadv")^ast[B_s, E_s]. $]
然后由 (12.2) 和 (9.2) 即得 (12.3)。

照例，我们把博弈 0 定义为 $A$ 与挑战者在 $E^ prime\_("TDF")$ 的 1CCA 攻击游戏比特猜测版本中所进行的博弈。然后我们修改挑战者得到博弈 1。在每个博弈中，$b$ 表示挑战者选取的随机比特，而 $hat(b)$ 表示 $A$ 输出的比特。此外，对 $j = 0, 1$，我们定义 $W_j$ 为博弈 $j$ 中 $hat(b) = b$ 的事件。

博弈 0。挑战者的逻辑如图 12.1 所示。除了加密和解密查询之外，挑战者还必须响应随机预言机查询。对手可以发起任意多次随机预言机查询和任意多次解密查询，但至多一次加密查询。回顾一下，除了通过显式的随机预言机查询直接访问随机预言机之外，对手还通过加密和解密查询间接访问随机预言机，此时挑战者也会使用随机预言机。在初始化步骤中，挑战者计算 $(upright("pk"), upright("sk")) arrow.l.double G()$；我们还让挑战者完成与加密查询相关的、那些在尚不知道挑战明文的情况下就能完成的计算。

为了便于证明，我们希望挑战者在处理解密查询时尽可能少地使用私钥 $upright("sk")$。这将促使我们采用一种 somewhat 非平凡的策略来实现解密查询和随机预言机查询。

照例，我们将使用关联数组来实现随机预言机。在分析 $E_("TDF")$ 语义安全的定理 11.2 的证明中，我们相当自然地通过使用关联数组 $"Map" : X arrow.r K$ 来做到这一点。这里我们本可以照搬同样的做法，但由于我们希望挑战者尽可能少地使用私钥，我们采用一种不同的策略。也就是说，我们将用关联数组 $upright("Map")^ prime : Y arrow.r K$ 来表示随机预言机，约定：若预言机在 $hat(x) in X$ 处的值等于 $hat(k) in K$，则 $upright("Map")^ prime [hat(y)] = hat(k)$，其中 $hat(y) = F(upright("pk"), hat(x))$。我们还将使用关联数组 $"Pre" : Y arrow.r X$ 来追踪对手发起的显式随机预言机查询：若 $"Pre"[hat(y)] = hat(x)$，这表示对手在点 $hat(x)$ 处查询了预言机，且 $hat(y) = F(upright("pk"), hat(x))$。注意，$upright("Map")^ prime$ 一般会在 $"Pre"$ 未定义的点上定义，因为挑战者自己也会发起随机预言机查询。

在为加密查询做准备时，挑战者在初始化步骤中预计算 $x arrow.l.double X$，$y arrow.l F(upright("pk"), x)$，$k arrow.l.double K$。它还置 $upright("Map")^ prime [y] arrow.l k$，这意味着随机预言机在 $x$ 处的值等于 $k$。另请注意，在初始化步骤中，挑战者置 $c arrow.l bot$，而在处理加密查询时，用 $C$ 中的一个密文覆盖 $c$。因此，在 $c = bot$ 时处理的解密查询是第 1 阶段查询，而在 $c != bot$ 时处理的解密查询是第 2 阶段查询。

为了处理解密查询 $(hat(y), hat(c))$ 并尽量少地使用私钥，挑战者采用如下策略。

- 若 $hat(y) = y$，挑战者直接使用准备好的密钥 $k$ 来解密 $hat(c)$。
- 否则，挑战者检查 $upright("Map")^ prime$ 是否在点 $hat(y)$ 处有定义，若没有，则给 $upright("Map")^ prime [hat(y)]$ 赋一个随机值 $hat(k)$。若 $hat(y)$ 有原像 $hat(x)$ 且 $upright("Map")^ prime$ 原本在 $hat(y)$ 处没有定义，这意味着对手和挑战者此前都没有在 $hat(x)$ 处查询过随机预言机，因此这个新的随机值 $hat(k)$ 就代表随机预言机在 $hat(x)$ 处的值；特别地，如果对手稍后在点 $hat(x)$ 处查询随机预言机，将使用同一个 $hat(k)$ 值。若 $hat(y)$ 没有原像，那么给 $upright("Map")^ prime [hat(y)]$ 赋一个随机值 $hat(k)$ 并没有实际作用——只是让逻辑更简洁一些。
- 接下来，挑战者检验 $hat(y)$ 是否在 $F(upright("pk"), dot)$ 的像中。若 $hat(y)$ 不在像中，挑战者直接拒绝该密文。在图 12.1 中，我们通过调用函数 $"Image"(upright("pk"), upright("sk"), hat(y))$ 来实现这一点。目前，我们可以把 $"Image"$ 想象成如下实现：
  $ "Image"(upright("pk"), upright("sk"), hat(y)) := cases("return "upright("yes")" 若" F(upright("pk"), I(upright("sk"), hat(y))) = hat(y), "否则" upright("return") upright("no")"") $
  这是我们的挑战者使用私钥的唯一地方。
- 最后，若 $hat(y)$ 在 $F(upright("pk"), dot)$ 的值域中，挑战者直接用对称密钥 $hat(k) = upright("Map")^ prime [hat(y)]$ 解密 $hat(c)$，此时 $hat(k)$ 保证已有定义，并且代表随机预言机在 $hat(y)$ 的原像 $hat(x)$ 处的值。注意，我们的挑战者可以在并不真正知道 $hat(x)$ 的情况下做到这一点。这正是证明的关键所在。

尽管有这些 somewhat 复杂的簿记，应该清楚我们的挑战者的行为与通常攻击游戏中的完全一致。

#fig("fig:12-1")[博弈 0 挑战者（定理 12.2 的证明）]

#boxed[
初始化：
$(upright("pk"), upright("sk")) arrow.l.double G(), quad x arrow.l.double X, quad y arrow.l F(upright("pk"), x)$
$c arrow.l bot$
初始化空的关联数组 $"Pre" : Y arrow.r X$ 和 $upright("Map")^ prime : Y arrow.r K$
$k arrow.l.double K, quad b arrow.l.double {0, 1}$
(1) $upright("Map")^ prime [y] arrow.l k$
把公钥 $upright("pk")$ 发送给 $A$；

收到加密查询 $(m_0, m_1) in M^2$ 时：
$c arrow.l.double E_s(k, m_b)$，把 $(y, c)$ 发送给 $A$；

收到解密查询 $(hat(y), hat(c)) in X times C$（其中 $(hat(y), hat(c)) != (y, c)$）时：
若 $hat(y) = y$ 则
$hat(m) arrow.l D_s(k, hat(c))$
否则
若 $hat(y) in.not "Domain"(upright("Map")^ prime)$ 则 $upright("Map")^ prime [hat(y)] arrow.l.double K$
(2) 若 $"Image"(upright("pk"), upright("sk"), hat(y)) = "no"$
 即 $hat(y)$ 不在 $F(upright("pk"), dot)$ 的像中
则 $hat(m) arrow.l "reject"$
否则 $hat(k) arrow.l upright("Map")^ prime [hat(y)]$，$hat(m) arrow.l D_s(hat(k), hat(c))$
把 $hat(m)$ 发送给 $A$；

收到随机预言机查询 $hat(x) in X$ 时：
$hat(y) arrow.l F(upright("pk"), hat(x))，"Pre"[hat(y)] arrow.l hat(x)$
若 $hat(y) in.not "Domain"(upright("Map")^ prime)$ 则 $upright("Map")^ prime [hat(y)] arrow.l.double K$
把 $upright("Map")^ prime [hat(y)]$ 发送给 $A$
]

博弈 1。该博弈与博弈 0 完全相同，只是删除了图 12.1 中标记 (1) 的那一行。

设 $Z$ 为博弈 1 中对手在 $x$ 处查询随机预言机的事件。显然，除非 $Z$ 发生，博弈 0 和博弈 1 的进行方式完全相同，因此由差分引理可得
#eqn("12.5")[$ |Pr[W_1] - Pr[W_0]| lt.eq Pr[Z]. $]]

如果事件 $Z$ 发生，那么在 Game 1 结束时，我们有 $upright("Pre")[y] = x$。因此，我们想要做的是利用 $A$ 构造一个有效对手 $B$，借助像预言机（image oracle），以等于 $Pr[Z]$ 的优势攻破 $T$ 的单向性假设。$B$ 的逻辑非常直接。基本上，在攻击游戏 12.2 中从其挑战者处获得公钥 $upright("pk")$ 和 $y in Y$ 之后，$B$ 按照 Game 1 的方式扮演 $A$ 的挑战者。在该游戏中，$x$ 的值从未被显式使用（除了用于计算 $y$），而密钥 $upright("sk")$ 的值也未被使用，除了在计算 $upright("Image")$ 函数时——而对此，$B$ 可以使用攻击游戏 12.2 中提供给它的像预言机。在游戏结束时，如果 $y in upright("Domain")(upright("Pre"))$，则 $B$ 输出 $x = upright("Pre")[y]$。由构造显然可知

#eqn("12.6")[$ Pr[Z] = "IOW"upright("adv")[B, T]. $]

最后，注意在 Game 1 中，密钥 $k$ 仅用于加密挑战明文，以及处理形如 $(y, hat(c))$（其中 $hat(c) != c$）的解密查询。因此，此时对手本质上就是在对 $E_s$ 进行 1CCA 攻击游戏。更精确地说，我们可以基于 Game 1 轻松构造一个有效 1CCA 对手 $B_s$，它以 $A$ 为子程序，使得

#eqn("12.7")[$ |Pr[W_1] - 1/2| = upright("1CCAadv")^*[B_s, E_s]. $]

该对手 $B_s$ 自己生成 $(upright("pk"), upright("sk"))$，并使用 $upright("sk")$ 来回答来自 $A$ 的查询。

结合 (12.5)、(12.6) 和 (12.7)，我们得到 (12.4)。定理证明完毕。

=== 用 RSA 实例化 $E_("TDF")$

假设我们像 11.4.1 节那样，用 RSA 来实例化 $E_("TDF")$。其底层的陷门函数实际上是 $ZZ_n$ 上的一个置换。这意味着两件事。第一，我们可以省略解密算法中检查 $y$ 是否在陷门函数像中的步骤，于是我们得到的方案与 11.4.1 节中给出的 $E_"RSA"$ 完全相同。第二，攻击游戏 12.2 中像预言机的实现是平凡的，于是我们又回到了攻击游戏 10.2。定理 12.2 可特化为如下形式：

#thm("12.3")[假设 $H : X arrow.r K$ 被建模为随机预言机。如果 RSA 假设对参数 $(ell, e)$ 成立，且 $E_s$ 是 1CCA 安全的，那么 $E_"RSA"$ 是 CCA 安全的。]

特别地，对于每一个按照定义 12.2 的随机预言机版本攻击 $E_"RSA"$ 的 1CCA 对手 $A$，存在一个如攻击游戏 10.3 中那样攻破 $(ell, e)$ 的 RSA 假设的 RSA 对手 $B$，以及一个如定义 9.6 中那样攻击 $E_s$ 的 1CCA 对手 $B_s$，其中 $B$ 和 $B_s$ 是围绕 $A$ 的简单包装，使得

$ upright("1CCAadv")[A, E_"RSA"] <= 2 dot upright("RSAadv")[B, ell, e] + upright("1CCAadv")[B_s, E_s]. $

== CCA 安全的 ElGamal 加密

我们已经看到，基本的 RSA 加密方案 $E_"RSA"$ 可以在随机预言机模型下、在 RSA 假设（并假设底层对称密码是 1CCA 安全的）下被证明是 CCA 安全的。一个自然的问题是：11.5 节中讨论的基本 ElGamal 加密方案 $E_"EG"$ 是否在随机预言机模型下、在 CDH 假设下是 CCA 安全的。遗憾的是，情况并非如此：事实证明，需要一个比 CDH 假设稍强的假设，它对于证明 $E_"EG"$ 的安全性既是必要的也是充分的。

回顾 11.5 节中引入的基本 ElGamal 加密方案 $E_"EG" = (G, E, D)$。它由一个由 $g in G$ 生成的素数阶 $q$ 循环群 $G$、一个定义在 $(K, M, C)$ 上的对称密码 $E_s = (E_s, D_s)$，以及一个哈希函数 $H : G^2 arrow.r K$ 来定义。$E_"EG"$ 的消息空间是 $M$，密文空间是 $G times C$。公钥形如 $u in G$，密钥形如 $alpha in ZZ_q$。算法 $G$、$E$ 和 $D$ 定义如下：

#boxed[
#table(
columns: (auto, auto),
[$G()$], [$alpha  arrow.l ^R ZZ_q, u  arrow.l  g^alpha, upright("pk")  arrow.l  u, upright("sk")  arrow.l  alpha$ \ 输出 $(upright("pk"), upright("sk"))$;],
[$E(u, m)$], [$beta  arrow.l ^R ZZ_q, v  arrow.l  g^beta, w  arrow.l  u^beta, k  arrow.l  H(v, w), c  arrow.l ^R E_s(k, m)$ \ 输出 $(v, c)$;],
[$D(alpha, (v, c))$], [$w  arrow.l  v^alpha, k  arrow.l  H(v, w), m  arrow.l  D_s(k, c)$ \ 输出 $m$.]
)
]

为了理解为什么仅有 CDH 假设不足以确立 $E_"EG"$ 抵抗选择密文攻击的安全性，假设公钥为 $u = g^alpha$。现在，假设对手以某种任意方式选取群元素 $hat(v)$ 和 $hat(w)$，并计算 $hat(k)  arrow.l  H(hat(v), hat(w))$ 以及 $hat(c)  arrow.l ^R E_s(hat(k), hat(m))$，其中 $hat(m)$ 是某个任意消息。进一步，假设对手能够获得密文 $(hat(v), hat(c))$ 的解密 $m^*$。那么，很可能当且仅当 $hat(w) = hat(v)^alpha$ 时 $hat(m) = m^*$，换句话说，当且仅当 $(u, hat(v), hat(w))$ 是一个 DH 三元组。因此，在选择密文攻击游戏中，对手可以有效地利用解密查询来回答形如“$(u, hat(v), hat(w))$ 是否为 DH 三元组？”的问题，其中 $hat(v)$ 和 $hat(w)$ 是对手自行选取的群元素。一般而言，对手自己无法有效地回答这类问题（这正是 DDH 假设），因此这些解密查询可能会泄露关于密钥 $alpha$ 的某些信息。基于我们目前的知识，这种泄露似乎不会危及方案的安全性；然而，我们确实需要将其表述为一个显式的假设。

直观上，交互式 CDH 假设（interactive CDH assumption）断言：给定 DH 问题的一个随机实例 $(g^alpha, g^beta)$，即使可以访问一个识别形如 $(g^alpha, dot, dot)$ 的 DH 三元组的“DH 判定预言机”，计算 $g^(alpha beta)$ 仍然是困难的。更正式地，该假设由以下攻击游戏定义。

#game("12.3", title: "交互式计算 Diffie-Hellman" )[$G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。对于给定的对手 $A$，攻击游戏按如下方式进行。

- 挑战者计算
  $ alpha, beta  arrow.l ^R ZZ_q, quad u  arrow.l  g^alpha, quad v  arrow.l  g^beta, quad w  arrow.l  g^(alpha beta) $
  并将 $(u, v)$ 给予对手。
- 对手向挑战者发起一系列 DH 判定预言机查询。每个查询形如 $(tilde(v), tilde(w)) in G^2$。收到这样的查询后，挑战者检验是否 $tilde(v)^alpha = tilde(w)$；若是，则向对手发送“是”，否则向对手发送“否”。
- 最后，对手输出某个 $hat(w) in G$。

我们将 $A$ 在求解交互式计算 Diffie-Hellman 问题中的优势，记为 $"ICDH"upright("adv")[A, G]$，定义为 $hat(w) = w$ 的概率。]

我们强调，在上述攻击游戏中，对手可以请求挑战者帮助判定某些三元组是否为 DH 三元组，但仅限于形如 $(u, dot, dot)$ 的三元组，其中 $u$ 是由挑战者生成的。

#defn("12.4", title: "交互式计算 Diffie-Hellman 假设" )[我们称交互式计算 Diffie-Hellman（ICDH）假设对 $G$ 成立，如果对所有有效对手 $A$，量 $"ICDH"upright("adv")[A, G]$ 都是可忽略不计的。]

由上述讨论可见（至少启发式地），ICDH 假设是确立 $E_"EG"$ 的 CCA 安全性所必需的。反过来，可以证明在随机预言机模型下、在 ICDH 假设下（并同样假设 $E_s$ 是 1CCA 安全的），$E_"EG"$ 是 CCA 安全的。

#rem("12.1", title: "群成员资格验证" )[为了证明 $E_"EG"$ 的 CCA 安全性，我们必须坚持：给定密文 $(v, c)$，解密算法要验证 $v in G$。例如，若 $G$ 是 $ZZ_p^*$ 的阶为 $q$ 的子群，其中 $p$ 是大素数，那么解密算法不仅应检查 $v in ZZ_p^*$（即作为整数它位于区间 $[1, p)$ 内），还应检查 $v^q = 1$（这需要再进行一次模幂运算）。若缺少这一检查，方案可能容易受到 CCA 攻击（见练习 12.3）。稍后在第 15 章中，我们将看到其他在密码学上有用的群（椭圆曲线），其中群成员资格验证的代价可以低得多。]

#rem("12.2", title: "对 $(v, w)$ 做哈希与仅对 $w$ 做哈希" )[与注记 11.1 类似，仅对 $w$ 而非 $(v, w)$ 做哈希的变体 $E_("EG")$ 在相同假设下也是 CCA 安全的；然而，$E_"EG"$ 的安全性归约更简单、更高效。]

#thm("12.4")[假设 $H : G^2 arrow.r K$ 被建模为随机预言机。如果 ICDH 假设对 $G$ 成立，且 $E_s$ 是 1CCA 安全的，那么 $E_"EG"$ 是 CCA 安全的。]

特别地，对于每一个按照定义 12.2 的随机预言机版本攻击 $E_"EG"$ 的 1CCA 对手 $A$，存在一个如攻击游戏 12.3 中那样针对 $G$ 的 ICDH 对手 $B$，以及一个如定义 9.6 中那样攻击 $E_s$ 的 1CCA 对手 $B_s$，其中 $B$ 和 $B_s$ 是围绕 $A$ 的简单包装，使得

#eqn("12.8")[$ upright("1CCAadv")[A, E_"EG"] <= 2 dot "ICDH"upright("adv")[B, G] + upright("1CCAadv")[B_s, E_s]. $]

此外，$B$ 发起的 DH 判定预言机查询的次数以 $A$ 发起的随机预言机查询的次数为上界。

#proof[证明的基本结构与定理 12.2 的证明非常相似。与该证明一样，使用 1CCA 攻击游戏的比特猜测版本会比较方便。我们证明

#eqn("12.9")[$ upright("1CCAadv")^*[A, E_"EG"] <= "ICDH"upright("adv")[B, G] + upright("1CCAadv")^*[B_s, E_s]. $]

然后由 (12.2) 和 (9.2) 即得 (12.8)。

我们定义 Game 0 和 Game 1。Game 0 是 $A$ 针对 $E_"EG"$ 进行的攻击游戏 12.1 的比特猜测版本。在每个游戏中，$b$ 表示挑战者选取的随机比特，而 $hat(b)$ 表示 $A$ 输出的比特。对于 $j = 0, 1$，我们定义 $W_j$ 为在 Game $j$ 中 $hat(b) = b$ 的事件。

Game 0。挑战者的逻辑如图 12.2 所示。对手可以发起任意多次随机预言机查询和任意多次解密查询，但至多一次加密查询。照例，除了通过显式随机预言机查询直接访问随机预言机之外，对手还可以通过加密和解密查询间接访问随机预言机，此时挑战者也会使用随机预言机。

在初始化步骤中，挑战者计算密钥 $alpha in ZZ_q$ 和公钥 $u = g^alpha$；它还完成与加密查询相关的、在尚不知道挑战明文的情况下就能完成的那些计算。与定理 12.2 的证明一样，我们希望挑战者在处理解密查询时尽可能少地使用密钥 $alpha$，并且我们再次采用一种略显非平凡的策略来实现解密查询和随机预言机查询。尽管表面上存在显著差异，这一实现在逻辑上仍等价于实际的攻击游戏。

照例，我们将使用关联数组 $upright("Map") : G^2 arrow.r K$ 来实现随机预言机。但我们还会使用一个辅助关联数组 $upright("Map")' : G arrow.r K$。约定是：如果 $(u, hat(v), hat(w))$ 是一个 DH 三元组，且随机预言机在点 $(hat(v), hat(w))$ 处的值为 $hat(k)$，则 $upright("Map")[hat(v), hat(w)] = upright("Map")'[hat(v)] = hat(k)$。然而，在处理解密查询 $(hat(v), hat(c))$ 时，我们可能会试探性地为 $upright("Map")'[hat(v)]$ 赋一个随机值 $hat(k)$，然后，如果对手稍后在点 $(hat(v), hat(w))$ 处查询随机预言机，且 $(u, hat(v), hat(w))$ 是一个 DH 三元组，我们就将值 $hat(k)$ 赋给 $upright("Map")[hat(v), hat(w)]$，以保持一致性。

下面是更多细节。为加密查询做准备，在初始化步骤中，挑战者预计算 $beta  arrow.l ^R ZZ_q$、$v  arrow.l  g^beta$、$w  arrow.l  g^(alpha beta)$、$k  arrow.l ^R K$。它还将 $upright("Map")[v, w]$ 和 $upright("Map")'[v]$ 设为 $k$，这意味着随机预言机在 $(v, w)$ 处的值等于 $k$。另请注意，在初始化步骤中，挑战者将 $c$ 设为 $bot$，而在处理加密查询时，会用 $C$ 中的一个密文覆盖 $c$。因此，在 $c = bot$ 时处理的解密查询是阶段 1 查询，而在 $c != bot$ 时处理的解密查询是阶段 2 查询。

处理随机预言机查询。在处理随机预言机查询 $(hat(v), hat(w))$ 时，如果 $upright("Map")[hat(v), hat(w)]$ 尚未定义，挑战者按如下方式进行。

- 首先，它检验 $(u, hat(v), hat(w))$ 是否为 DH 三元组。在图 12.2 中，我们通过调用函数 $"DHP"(alpha, hat(v), hat(w))$ 来实现这一点。目前，我们可以把 $"DHP"$ 想象成如下实现：
  #boxed[$ "DHP"(alpha, hat(v), hat(w)) := hat(v)^alpha = hat(w). $]
  这是我们的挑战者使用密钥的唯一地方。
- 如果 $(u, hat(v), hat(w))$ 是 DH 三元组，挑战者将 $upright("Map")'[hat(v)]$ 设为一个随机值（若尚未定义），然后设 $upright("Map")[hat(v), hat(w)]  arrow.l  upright("Map")'[hat(v)]$。它还设 $upright("Sol")[hat(v)]  arrow.l  hat(w)$，其中 $upright("Sol") : G arrow.r G$ 是另一个关联数组。其思想是，$upright("Sol")$ 记录在处理随机预言机查询过程中发现的 Diffie-Hellman 实例 $(u, hat(v))$ 的解。
- 如果 $(u, hat(v), hat(w))$ 不是 DH 三元组，则挑战者只是将 $upright("Map")[hat(v), hat(w)]$ 设为一个随机值。

随机预言机查询的结果总是 $upright("Map")[hat(v), hat(w)]$。

处理解密查询。在处理解密查询 $(hat(v), hat(c))$ 时，挑战者按如下方式进行。

- 如果 $hat(v) = v$，挑战者直接使用准备好的密钥 $k$ 来解密 $hat(c)$。
- 否则，挑战者检查 $upright("Map")'$ 是否在点 $hat(v)$ 处已定义，若未定义，则为 $upright("Map")'[hat(v)]$ 赋一个随机值。然后它直接使用值 $hat(k) = upright("Map")'[hat(v)]$ 来解密 $hat(c)$。注意，我们的挑战者在执行解密时并未使用实例 $(u, hat(v))$ 的解 $hat(w)$。]

初始化：
$alpha, beta arrow.l.r Z_q, quad u arrow.l.r g^alpha, quad v arrow.l.r g^beta, quad w arrow.l.r g^(alpha beta)$
$k arrow.l.r K, quad b arrow.l.r {0, 1}$
$c arrow.l.r bot$
初始化三个空的关联数组
$upright("Map") : G_2 -> K、upright("Map")' : G -> K "和" upright("Sol") : G -> G$
(1) $upright("Map")[v, w] arrow.l.r k, quad upright("Map")'[v] arrow.l.r k$
将公钥 $u$ 发送给 $A$；
收到加密询问 $(m_0, m_1) in M^2$ 时：
$c arrow.l.r E_s(k, m_b)$，将 $(v, c)$ 发送给 $A$；
收到解密询问 $(hat(v), hat(c)) in G times C$，其中 $(hat(v), hat(c)) eq.not (v, c)$ 时：
若 $hat(v) = v$，则
$hat(m) arrow.l.r D_s(k, hat(c))$
否则
若 $hat(v) in.not "Domain"(upright("Map")')$，则 $upright("Map")'[hat(v)] arrow.l.r K$
$hat(k) arrow.l.r upright("Map")'[hat(v)], quad hat(m) arrow.l.r D_s(hat(k), hat(c))$
将 $hat(m)$ 发送给 $A$；
收到随机预言机询问 $(hat(v), hat(w)) in G^2$ 时：
若 $(hat(v), hat(w)) in.not "Domain"(upright("Map"))$，则
若 $"DHP"(alpha, hat(v), hat(w))$，则
若 $hat(v) in.not "Domain"(upright("Map")')$，则 $upright("Map")'[hat(v)] arrow.l.r K$
$upright("Map")[hat(v), hat(w)] arrow.l.r upright("Map")'[hat(v)], quad upright("Sol")[hat(v)] arrow.l.r hat(w)$
否则
$upright("Map")[hat(v), hat(w)] arrow.l.r K$
将 $upright("Map")[hat(v), hat(w)]$ 发送给 $A$

#fig("fig:12-2")[定理 12.4 证明中的 Game 0 挑战者]

CDH 问题的实例 $(u, hat(v))$。然而，如果对手在点 $(hat(v), hat(w))$ 处查询随机预言机，对手将看到相同的值 $hat(k)$，因此一致性得以保持。

希望读者能够看出，尽管记账方式更为繁琐，我们的挑战者的行为与通常攻击游戏中的行为完全一致。

Game 1。该游戏与 Game 0 相同，只是我们删除了图 12.2 中的第 (1) 行。设 $Z$ 为 Game 1 中 $A$ 在 $(v, w)$ 处查询随机预言机的事件。不难看出，除非 $Z$ 发生，Game 0 与 Game 1 的进行过程完全相同。由差分引理（Difference Lemma），我们有

#eqn("12.10")[$ |Pr[W_1] - Pr[W_0]| <= Pr[Z]. $]

如果事件 $Z$ 发生，那么在 Game 1 结束时，我们有 $upright("Sol")[v] = w$。因此，我们想要做的是利用 $A$ 构造一个有效对手 $B$，在 DH 判定预言机的帮助下攻破 $G$ 的 CDH 假设，其优势等于 $Pr[Z]$。$B$ 的逻辑非常直接。基本上，在攻击游戏 12.3 中从其挑战者处获得 $u$ 和 $v$ 之后，$B$ 扮演 Game 1 中对 $A$ 的挑战者角色。除了 $u$ 的计算之外，$alpha$ 的值在该游戏中从未被显式使用，除了在计算 $"DHP"$ 函数时，而对此，$B$ 可以使用攻击游戏 12.3 中提供给它的 DH 判定预言机。在游戏结束时，若 $v in "Domain"(upright("Sol"))$，则 $B$ 输出 $w = upright("Sol")[v]$。

由构造可知，显然

#eqn("12.11")[$ Pr[Z] = upright("ICDH")^"adv"[B, G]. $]

最后，注意在 Game 1 中，密钥 $k$ 仅用于加密挑战明文，以及处理形如 $(v, hat(c))$（其中 $hat(c) eq.not c$）的解密询问。因此，此时对手本质上只是在针对 $E_s$ 玩 1CCA 攻击游戏。更精确地说，我们可以基于 Game 1 容易地构造一个有效 1CCA 对手 $B_s$，它以 $A$ 为子程序，满足

#eqn("12.12")[$ |Pr[W_1] - 1/2| = 1upright("CCA")^"adv"[*][B_s, E_s]. $]

我们把 $B_s$ 的细节留给读者。

结合 (12.10)、(12.11) 和 (12.12)，我们得到 (12.9)。这就完成了定理的证明。$square$

讨论。我们在随机预言机模型下、在 ICDH 假设下证明了 $E_"EG"$ 是 CCA 安全的。ICDH 假设合理吗？一方面，在第 15 章我们将看到 ICDH 假设与 CDH 假设等价的群 $G$。在这样的群中假设 ICDH 没有任何坏处。另一方面，ElGamal 体制最常实现于 ICDH 未知是否与 CDH 等价的群中。在这样的群中假设 ICDH 合理吗？目前，我们尚不知道任何 CDH 成立但 ICDH 不成立的群。因此，在构造密码方案时，这似乎是一个合理的假设。稍后，在 12.6.2 节中，我们将看到 ElGamal 加密的一个变体，它在随机预言机模型下、在通常的 CDH 假设下是 CCA 安全的。另见练习 12.31，其中我们基于一个称为交互式哈希 Diffie-Hellman（interactive hash Diffie-Hellman，IHDH）假设的新假设，对 $E_"EG"$ 给出了更模块化的分析，该假设本身由 ICDH 假设蕴含。

== 无需随机预言机的基于 DDH 的 CCA 安全性

在 11.5.2 节中，我们证明了 $E_"EG"$ 在不依赖随机预言机模型的情况下是语义安全的。确切地说，我们使用了 DDH 假设（以及其他一些假设）。遗憾的是，我们似乎不太可能在不依赖随机预言机的情况下证明 $E_"EG"$ 是 CCA 安全的。

在本节中，我们给出一个可以在不依赖随机预言机启发式方法的情况下证明其 CCA 安全性的公钥加密方案。该方案基于 DDH 假设（以及另外几个标准假设）。该方案是 Cramer 和 Shoup 设计的一个方案的变体，我们称之为 $E_"CS"$。

=== 通用投影哈希函数

我们在此介绍用于 $E_"CS"$ 设计与分析的工具。以完全一般性的方式定义这个工具会使我们偏离主题太远。因此，我们只给出该工具一般形式的直观描述，并在我们此处所需的具体形式中更严格地将其实例化。

这个工具称为投影哈希函数（projective hash function）。它或许最好被理解为一种函数委托的形式。假设 Alice 有一个秘密函数 $f : Y -> Z$。她想将计算 $f$ 的能力委托给 Bob——但不是完全委托。具体来说，她只想给 Bob 关于 $f$ 的足够信息，使他能够在某个特定子集 $L subset.eq Y$ 上计算 $f$，而在其他地方不能。我们用 $h$ 表示 Alice 给 Bob 的关于 $f$ 的信息。在我们的应用中，$L$ 总是某个函数 $theta : X -> Y$ 的像，而为了在点 $y in L$ 处有效计算 $f$，Bob 需要 $x in X$ 使得 $theta(x) = y$，以及 Alice 提供给他的辅助信息 $h$。这样的方案称为投影哈希函数。

给定辅助信息 $h$，$f$ 在 $L$ 上的行为被完全确定。然而，我们还要求 $h$ 不泄露关于 $f$ 在 $L$ 之外行为的任何信息。更精确地说，要求是：如果 $f$ 是（从某个函数族中）随机选取的，那么对每个 $y in Y thin space without thin space L$，值 $f(y)$ 与 $h$ 相互独立，且 $f(y)$ 在 $Z$ 上均匀分布。如果这个附加要求得到满足，我们就说该方案是通用投影哈希函数（universal projective hash function）。

==== 一个具体实例

我们现在给出上述思想的一个具体例子。设 $G$ 是素数阶 $q$ 的循环群，生成元为 $g in G$。再设 $u in G$ 是某个固定的群元素。上面的集合 $Y$ 将由所有对 $(v, w) in G^2$ 组成，而集合 $L = L_u$ 由那些使 $(u, v, w)$ 为 DH 三元组的对 $(v, w)$ 组成。注意，集合 $L_u$ 是函数

$ theta : Z_q -> G^2, quad beta arrow.r (g^beta, u^beta) $

的像。函数 $f := f_(sigma, tau)$ 由随机选取的 $sigma, tau in Z_q$ 索引，定义如下：

#eqn("12.13")[$ f_(sigma, tau) : thin quad G^2 -> G, quad (v, w) arrow.r v^sigma w^tau. $]

在 $L_u$ 上定义 $f$ 的辅助信息 $h$ 为

#eqn("12.14")[$ h := f(g, u) = g^sigma u^tau. $]

于是，如果 Alice 随机选取 $sigma, tau in Z_q$（这定义了 $f$），并把 $h$ 给 Bob，那么对任意 $(v, w) = (g^beta, u^beta) = theta(beta) in L_u$，Bob 可以将 $f(v, w)$ 计算为 $h^beta$，因为

$ f(v, w) = v^sigma w^tau = (g^beta)^sigma (u^beta)^tau = (g^sigma u^tau)^beta = h^beta. $

所以这是一个投影哈希函数。为证明它是通用的，只需证明：对所有 $(v, w) in G^2 thin space without thin space L_u$，$h$ 与 $f(v, w)$ 在 $G$ 上均匀且独立分布。

#lem("12.5")[设 $sigma$ 和 $tau$ 在 $Z_q$ 上均匀且独立分布。则对所有 $u, v, w, h, z in G$，若 $(u, v, w)$ 不是 DH 三元组，则

$ Pr[g^sigma u^tau = h and v^sigma w^tau = z] = 1/q^2. $]

#proof[设 $u, v, w, h, z in G$ 固定，并假设 $(u, v, w)$ 不是 DH 三元组。设 $u = g^alpha$，$v = g^beta$，$w = g^gamma$。由于 $(u, v, w)$ 不是 DH 三元组，我们有 $gamma eq.not alpha beta$。考虑事件

$ g^sigma u^tau = h and v^sigma w^tau = z. $

取离散对数，我们可以把它写成一个矩阵方程：

#eqn("12.15")[$ mat(upright("dlog")_g(h), upright("dlog")_g(z);) = mat(1, alpha; beta, gamma) underbrace(mat(sigma, tau;), "label") =: M. $]

我们断言矩阵 $M$ 是非奇异的。一种看出这一点的方法是计算其行列式 $det(M) = gamma - alpha beta eq.not 0$。另一种方法是观察到 $M$ 的第二行不可能是第一行的标量倍数：如果是的话，那么看 $M$ 的第一列，$M$ 的第二行必须等于第一行的 $beta$ 倍，而看 $M$ 的第二列，这将意味着 $gamma = alpha beta$，与事实不符。

由于 $M$ 非奇异，(12.15) 由唯一的一对 $(sigma, tau)$ 满足。此外，由于 $sigma$ 和 $tau$ 在 $Z_q$ 上均匀且独立分布，这发生的概率为 $1/q^2$。$square$]

我们在加密方案 $E_"CS"$ 的分析中使用上述性质的方式由以下游戏刻画：

#game("12.4", title: "通用区分游戏" )[给定对手 $A$，我们定义两个实验。

实验 $b$（$b = 0, 1$）：

- $A$ 选取 $u in G$ 和 $(v, w) in G^2 thin space without thin space L_u$，并将 $(u, v, w)$ 发送给挑战者。
- 挑战者随机选取 $sigma, tau in Z_q$，按 (12.13) 定义 $f := f_(sigma, tau)$，并按 (12.14) 计算在 $L_u$ 上定义 $f$ 的辅助信息 $h$。挑战者然后计算
  $ z_0 arrow.l.r f(v, w), quad z_1 arrow.l.r G, $
  并将 $h$ 和 $z_b$ 都发送给 $A$。
- $A$ 然后向挑战者发起一系列求值询问。每个这样的询问形如 $(tilde(v), tilde(w)) in L_u$，挑战者以 $tilde(z) arrow.l.r f(tilde(v), tilde(w))$ 回应。
- 在游戏结束时，对手输出一个比特 $hat(b) in {0, 1}$。

设 $W_b$ 为 $A$ 在实验 $b$ 中输出 1 的事件。$square$]

#lem("12.6")[在攻击游戏 12.4 中，对所有对手 $A$，$Pr[W_0] = Pr[W_1]$。]

#proof[证明几乎直接由引理 12.5 得出，该引理表明 $h$ 与 $z_0$ 相互独立，因此用随机的 $z_1$ 替换 $z_0$ 不会改变对手视图的分布。唯一需要补充的观察是，求值询问不会泄露关于 $f$ 的任何额外信息，因为若 $(tilde(v), tilde(w)) in L_u$，则值 $f(tilde(v), tilde(w))$ 由 $h$ 完全确定。$square$]

注意，在攻击游戏 12.4 中，挑战者并不显式检查求值询问是否满足 $(tilde(v), tilde(w)) in L_u$——我们只是假设对手遵守这一限制。无论如何，引理 12.6 的结果适用于计算能力无界的对手，所以这并不是真正的问题。此外，在我们最终应用引理 12.6 时，对手实际上将知道 $alpha = upright("dlog")_g(u)$。关于攻击游戏 12.4 的一个更强版本的分析，见练习 12.26。

== 通用#sub[2]投影哈希函数

在我们的加密方案中，需要一个比通用性稍强的独立性性质，称为通用#sub[2]（universal#sub[2]）性质。同样，我们用函数委托的直观概念来阐述。和之前一样，我们有一个函数 $theta : X arrow.r Y$，且 $L subset.eq Y$ 是 $theta$ 的像。在这个场景中，Alice 拥有一个函数 $f : Y times T arrow.r Z$，她想给 Bob 辅助信息 $h$，使他能够在 $L times T$ 上计算 $f$。集合 $T$ 中的值可以看作“标签”，用于区分函数的不同输入。我们想要的更强性质是：对所有 $y, hat(y) in Y \\ L$ 和所有 $t, hat(t) in T$ 且 $t != hat(t)$，值 $h$、$f(y, t)$ 与 $f(hat(y), hat(t))$ 相互独立，且 $f(y, t)$ 与 $f(hat(y), hat(t))$ 各自在 $Z$ 上均匀分布。特别地，给定 $h$ 和 $f(y, t)$，值 $f(hat(y), hat(t))$ 是完全不可预测的。

我们可以很容易地把 12.5.1 节中针对 $L_u subset.eq G^2$ 的通用投影哈希函数方案加以扩展，得到针对 $L_u$ 的通用#sub[2]投影哈希函数方案。在该方案中，我们的“标签”是 $ZZ_q$ 中的元素。对 $sigma, tau in ZZ_q$，令 $f_(sigma, tau) : G^2 arrow.r G$ 按 (12.16) 定义。我们定义一个新函数 $f := f_(sigma_1, tau_1, sigma_2, tau_2)$，由随机选取的 $sigma_1, tau_1, sigma_2, tau_2 in ZZ_q$ 索引，如下所示：

#eqn("12.16")[$
  f_(sigma_1, tau_1, sigma_2, tau_2) : G^2 times ZZ_q arrow.r G.
$]

定义 $f$ 在 $L_u times ZZ_q$ 上的辅助信息是 $h := (h_1, h_2)$，其中 $h_i$ 是定义 $f_(sigma_i, tau_i)$ 在 $L_u$ 上的辅助信息；即

#eqn("12.17")[$
h_i := f_(sigma_i, tau_i)(g, u) = g^(sigma_i) u^(tau_i) quad "对于" i = 1, 2.
$]

显然，如果 Alice 随机选取 $sigma_1, tau_1, sigma_2, tau_2 in ZZ_q$，从而定义了 $f$，并把 $h = (h_1, h_2)$ 交给 Bob，那么对任意 $(v, w) = (g^beta, u^beta) in L_u$ 和任意 $rho in ZZ_q$，Bob 可以把 $f(v, w)$ 计算为 $(h_1 h_2^rho)^beta$。通用#sub[2]独立性性质由下面的引理确立，该引理表明：对所有 $(v, w), (hat(v), hat(w)) in G^2 \\ L_u$ 和 $rho != hat(rho)$，值 $h_1, h_2, f(v, w, rho)$ 与 $f(hat(v), hat(w), hat(rho))$ 在 $G$ 上均匀且独立地分布。

#lem("12.7")[假设 $sigma_1, tau_1, sigma_2, tau_2$ 在 $ZZ_q$ 上均匀且独立地分布。那么对所有 $u, v, w, hat(v), hat(w), h_1, h_2, z, hat(z) in G$ 和所有 $rho, hat(rho) in ZZ_q$，如果 $(u, v, w)$ 和 $(u, hat(v), hat(w))$ 都不是 DH 三元组，且 $rho != hat(rho)$，则
$
$ Pr[g^(sigma_1) u^(tau_1) = h_1 and g^(sigma_2) u^(tau_2) = h_2 and v^(sigma_1 + rho_1 sigma_2) w^(tau_1 + rho_1 tau_2) = z and hat(v)^(sigma_1 + rho_2 sigma_2) hat(w)^(tau_1 + rho_2 tau_2) = hat(z)] = 1 / q^4. $
$]

#proof[证明思路。基本思想与引理 12.5 的证明相同。此时相关的矩阵方程为：
#eqn("12.18")[$
$ mat(upright("dlog")_g(h_1); upright("dlog")_g(h_2); upright("dlog")_g(z); upright("dlog")_g(hat(z))) = $
underbrace(mat(1, alpha, 0, 0; 0, 0, 1, alpha; beta, gamma, rho beta, rho gamma; hat(beta), hat(gamma), hat(rho) hat(beta), hat(rho) hat(gamma)), :M)
$ mat(sigma_1; tau_1; sigma_2; tau_2). $
$]
这里 $u = g^alpha$，$v = g^beta$，$w = g^gamma$，$hat(v) = g^hat(beta)$，$hat(w) = g^hat(gamma)$。关键事实是矩阵 $M$ 非奇异。事实上，我们同样可以直接计算行列式
$ det(M) = (rho - hat(rho))(gamma - alpha beta)(hat(gamma) - alpha hat(beta)), $
它在我们的假设下非零。]

下面我们说明在加密方案 upright("ECS") 的分析中如何使用上述性质，这由如下攻击游戏刻画：

#game("12.5", title: "通用#sub[2]猜测游戏" )[给定对手 $A$，游戏运行如下。

- $A$ 选取 $u in G$，$(v, w) in G^2 \\ L_u$，以及 $rho in ZZ_q$，并把 $(u, v, w, rho)$ 发送给挑战者。
- 挑战者随机选取 $sigma_1, tau_1, sigma_2, tau_2 in ZZ_q$，从而按 (12.16) 定义 $f := f_(sigma_1, tau_1, sigma_2, tau_2)$。此外，挑战者按 (12.17) 计算定义 $f$ 在 $L_u times ZZ_q$ 上的辅助信息 $(h_1, h_2)$。然后挑战者计算
$ z arrow.l f(v, w, rho) $
并把 $h_1, h_2$ 和 $z$ 发送给 $A$。
- $A$ 随后向挑战者发起一系列求值询问。每个询问形如 $(tilde(v), tilde(w), tilde(rho)) in G^2 times ZZ_q$，其中 $(tilde(v), tilde(w)) in L_u$，挑战者以 $tilde(z) arrow.l f(tilde(v), tilde(w), tilde(rho))$ 回应。
- 游戏结束时，$A$ 输出一个元组列表
$ (hat(z)_i, hat(v)_i, hat(w)_i, hat(rho)_i) in G^3 times ZZ_q quad (i = 1, dots.h, Q). $
如果存在某个 $i = 1, dots.h, Q$，使得
$
(hat(v)_i, hat(w)_i) in.not L_u, quad hat(rho)_i != rho, quad "且" quad hat(z)_i = f(hat(v)_i, hat(w)_i, hat(rho)_i),
$
则称 $A$ 赢得游戏。]

#lem("12.8")[在攻击游戏 12.5 中，对任何输出至多 $Q$ 个元组的对手 $A$，其获胜概率至多为 $Q / q$。]

#proof[证明思路。该证明几乎可以由联合界（Union Bound）以及引理 12.7 直接得到，后者表明对每个 $i = 1, dots.h, Q$，值 $h_1, h_2, z$ 与 $z_i$ 相互独立。正如我们在引理 12.6 的证明中所观察到的，求值询问不会泄露关于 $f$ 的任何额外信息，因为如果 $(tilde(v), tilde(w)) in L_u$，则值 $f(tilde(v), tilde(w), tilde(rho))$ 完全由 $(h_1, h_2)$ 决定。]

关于攻击游戏 12.5 的一个更强版本的分析，见练习 12.26。

=== upright("ECS") 方案

废话不多说，我们给出方案 upright("ECS")。它使用：

- 一个素数阶 $q$ 的循环群 $G$，生成元为 $g in G$；
- 一个定义在 $(cal(K), cal(M), cal(C))$ 上的对称密码 $E_s = (E_s, D_s)$；
- 一个哈希函数 $H : G^2 arrow.r cal(K)$；
- 一个哈希函数 $H : G^2 arrow.r ZZ_q$。

upright("ECS") 的消息空间为 $cal(M)$，密文空间为 $G^3 times cal(C)$。下面我们描述 upright("ECS") 的密钥生成、加密和解密算法。

#boxed[
- 密钥生成算法运行如下：
$
$ G() := $
upright("tab")(
$ alpha arrow.l^R ZZ_q, u arrow.l g^alpha; $
$ sigma, tau arrow.l^R ZZ_q, h arrow.l g^sigma u^tau; $
$ sigma_1, tau_1, sigma_2, tau_2 arrow.l^R ZZ_q, h_1 arrow.l g^(sigma_1) u^(tau_1), h_2 arrow.l g^(sigma_2) u^(tau_2); $
$ pk arrow.l (u, h, h_1, h_2), sk arrow.l (sigma, tau, sigma_1, tau_1, sigma_2, tau_2); $
"output" (upright("pk"), upright("sk")))
$
- 给定公钥 $upright("pk") = (u, h, h_1, h_2) in G^4$ 和消息 $m in cal(M)$，加密算法运行如下：
$
$ E(pk, m) := $
upright("tab")(
$ beta arrow.l^R ZZ_q, v arrow.l g^beta, w arrow.l u^beta, rho arrow.l H(v, w); $
$ z arrow.l h^beta, z arrow.l (h_1 h_2^rho)^beta; $
$ k arrow.l H(v, z), c arrow.l^R E_s(k, m); $
"output" (v, w, z, c))
$
- 给定私钥 $upright("sk") = (sigma, tau, sigma_1, tau_1, sigma_2, tau_2) in ZZ_q^6$ 和密文 $(v, w, z, c) in G^3 times cal(C)$，解密算法运行如下：
$
$ D(sk, (v, w, z, c)) := $
upright("tab")(
$ rho arrow.l H(v, w); $
$ "if" v^(sigma_1 + rho sigma_2) w^(tau_1 + rho tau_2) = z $
$ "then" z arrow.l v^sigma w^tau, k arrow.l H(v, z), m arrow.l D_s(k, c) $
$ "else" m arrow.l "reject"; $
"output" m)
$
]

要理解这个构造在做什么，最好从 12.5.1 节和 12.5.2 节定义的投影哈希函数的角度来看待它。

- 密钥生成算法随机选取 $u in G$，从而定义了 $L_u = {(g^beta, u^beta) : beta in ZZ_q}$。$sigma, tau$ 的选取按 (12.13) 定义了函数 $f = f_(sigma, tau)$，而值 $h$ 是按 (12.14) 定义 $f$ 在 $L_u$ 上的辅助信息。$sigma_1, tau_1, sigma_2, tau_2$ 的选取按 (12.16) 定义了函数 $f = f_(sigma_1, tau_1, sigma_2, tau_2)$，而值 $(h_1, h_2)$ 是按 (12.17) 定义 $f$ 在 $L_u times ZZ_q$ 上的辅助信息。
- 加密算法随机选取 $(v, w) in L_u$，并计算 $z = f(v, w)$ 和 $z = f(v, w, rho)$，其中 $rho = H(v, w)$。这些计算利用公钥中的辅助信息完成。然后由 $(v, z)$ 用 $H$ 导出一个对称密钥，并用 $E_s$ 以该密钥加密 $m$。
- 解密算法首先检查 $z = f(v, w, rho)$ 是否成立，其中 $rho = H(v, w)$。如果检查通过，算法接着计算 $z = f(v, w)$，由 $(v, z)$ 用 $H$ 导出对称密钥，并用 $D_s$ 以该密钥解密 $c$。

这些观察立即表明解密可以撤销加密，因此基本正确性要求得到满足。结合引理 12.6 和 12.8，这些观察还将使我们能够证明：在 DDH 假设下，upright("ECS") 是 CCA 安全的。

#thm("12.9")[如果 DDH 假设在 $G$ 中成立，$E_s$ 是 1CCA 安全的，$H$ 是安全 KDF，且 $H$ 是抗碰撞的，那么 upright("ECS") 是 CCA 安全的。]

特别地，对每个按定义 12.2 攻击 upright("ECS")、且发起至多 $Q_d$ 次解密询问的 1CCA 对手 $A$，存在一个按攻击游戏 10.6 攻击 $G$ 的 DDH 对手 $B$、一个按定义 9.6 攻击 $E_s$ 的 1CCA 对手 $B_s$、一个按攻击游戏 11.3 攻击 $H$ 的 KDF 对手 $B$，以及一个按攻击游戏 8.1 攻击 $H$ 的找碰撞对手 $B$，其中 $B$、$B_s$、$B$、$B$ 都是围绕 $A$ 的初等包装器，使得

#eqn("12.19")[$
$ upright("1CCAadv")[A, upright("upright("ECS")")] <= 2 ( upright("DDHadv")[B, G] + upright("KDFadv")[B, H] + upright("CRadv")[B, H] + (Q + 1) / q ) + upright("1CCAadv")[B_s, E_s]. $
$]

#proof[和通常一样，使用 1CCA 攻击游戏的猜比特版本会更方便。我们证明

#eqn("12.20")[$
$ upright("1CCAadv")^*[A, upright("ECS")] <= upright("DDHadv")[B, G] + upright("KDFadv")[B, H] + upright("CRadv")[B, H] + (Q_d + 1) / q + upright("1CCAadv")^*[B_s, E_s]. $
$]

然后由 (12.2) 和 (9.2) 即得 (12.19)。

我们定义一系列游戏，对 $j = 0, dots.h, 7$ 记为 Game $j$。Game 0 是 $A$ 针对 upright("ECS") 进行的攻击游戏 12.1 的猜比特版本。在每个游戏中，$b$ 表示挑战者选择的随机比特，$hat(b)$ 表示 $A$ 输出的比特。对 $j = 0, dots.h, 7$，我们定义 $W_j$ 为在 Game $j$ 中事件 $hat(b) = b$ 发生。

Game 0。挑战者的逻辑如图 12.3 所示。对手可以发起任意多次解密询问，但至多一次加密询问。注意，在初始化步骤中，挑战者预先完成了与加密询问相关的、在尚不知道挑战明文的情况下就能完成的那些计算。还要注意，在初始化步骤中，挑战者置 $c arrow.l bot$，而在处理加密询问时，用 $cal(C)$ 中的一个密文覆盖 $c$。因此，在 $c = bot$ 时处理的解密询问是第 1 阶段询问，而在 $c != bot$ 时处理的解密询问是第 2 阶段询问。该游戏使用上文讨论的投影哈希函数的术语来描述。

Game 1。我们把图 12.3 中标记为 (2) 和 (3) 的行替换为：
$ (2) quad z arrow.l f(v, w) $
$ (3) quad z arrow.l f(v, w, rho) $
这里，我们不再使用使我们能在 $L_u$ 上计算 $f$、在 $L_u times ZZ_q$ 上计算 $f$ 的辅助信息，而是直接用私钥 $upright("sk")$ 计算它们。这不会以任何方式改变计算结果。因此，

#eqn("12.21")[$
$ Pr[W_1] = Pr[W_0]. $
$]

做出这一改动的动机是：现在，我们使用指数 $alpha$、$beta$ 和 $gamma$ 的唯一地方是群元素 $u$、$v$ 和 $w$ 的定义，这使得我们能够在证明的下一步打出“DDH 这张牌”。

Game 2。我们把图 12.3 中标记为 (1) 的行替换为
$
$ (1) quad gamma arrow.l^R ZZ_q $
$]

初始化：
α, β ←
R Zq
(1)
γ ← αβ
$ u ← g^alpha, v ← g^beta, w ← g^gamma $
ρ ← H′(v, w)
σ, τ ←
R Zq, h ← g^σ u^τ, 令 f := $f_(sigma,tau)$（如 (12.13) 所示）
σ_1, τ_1, σ_2, τ_2 ←
$sigma_1, tau_1, sigma_2, tau_2 arrow.l.double^R ZZ_q$, $h_1 arrow.l g^(sigma_1) u^(tau_1)$, $h_2 arrow.l g^(sigma_2) u^(tau_2)$, 令 $f := f_(sigma_1, tau_1, sigma_2, tau_2)$（如 (12.16) 所示）
(2)
$ z ← h^beta $
(3)
$ z′ ← (h_1 h_2^rho)^beta $
(4)
k ← H(v, z)
b ←
R {0, 1}, c ← ⊥
将公钥 (u, h, $h_1$, $h_2$) 发送给 A；
收到加密询问 ($m_0$, $m_1$) ∈ $M^2$ 时：
c ←
R $E_s$(k, $m_b$)，将 (v, w, z′, c) 发送给 A；
收到解密询问 ($hat(v)$, $hat(w)$, $hat(z′)$, $hat(c)$) ∈ $G^3$ × C，且 ($hat(v)$, $hat(w)$, $hat(z′)$, $hat(c)$) ≠ (v, w, z′, c) 时：
若 ($hat(v)$, $hat(w)$, $hat(z′)$) = (v, w, z′) 则
$ hat(m) ← D_s(k, hat(c)) $
否则
$hat(rho)$ ← H′($hat(v)$, $hat(w)$)
(5)
若 $hat(z′)$ ≠ f′($hat(v)$, $hat(w)$, $hat(rho)$)
则 $hat(m)$ ← reject
否则
$ hat(z) ← f(hat(v), hat(w))，hat(k) ← H(hat(v), hat(z))，hat(m) ← D_s(hat(k), hat(c)) $
将 $hat(m)$ 发送给 A。

#fig("fig:12-3")[定理 12.9 证明中 Game 0 的挑战者]

容易看出

#eqn("12.22")[|
abs(Pr[$W_1$] - Pr[$W_2$]) <= $("DDH")_("adv")$[$cal(B)_"ddh"$, G]
|]

其中某个有效 DDH 对手 $cal(B)_"ddh"$ 的工作方式如下。在从其自身的挑战者处获得 DDH 问题实例 $(u, v, w)$ 之后，对手 $cal(B)_"ddh"$ 在 Game 1 中扮演 $A$ 的挑战者，但使用给定的值 $u, v, w$。如果 $(u, v, w)$ 是随机 DH 三元组，那么这等价于 Game 1；如果 $(u, v, w)$ 是随机三元组，那么这等价于 Game 2。在游戏结束时，若 $hat(b) = b$，则 $cal(B)_"ddh"$ 输出 1，否则输出 0。

Game 3。我们将图 12.3 中标记为 (1) 的行替换为

(1)
γ ←
R Zq \\ {αβ}

由于所有三元组上的均匀分布与所有非 DH 三元组上的均匀分布之间的统计距离为 $1/q$（见练习 10.7），因此可得：

#eqn("12.23")[|
$ abs(Pr[W_2] - Pr[W_3]) <= 1/q . $
|]

Game 4。现在我们打出“CR 牌”。定义 $upright("Coll")_(u,v)(hat(v), hat(w))$ 在 $(hat(v), hat(w)) ≠ (v, w)$ 且 $H′(hat(v), hat(w)) = H′(v, w)$ 时为真，否则为假。在这个游戏中，我们“放宽”第 (5) 行的拒绝规则，将其替换为

(5)
若 $upright("Coll")_(u,v)(hat(u), hat(v))$ 或 $z′ ≠ f′(hat(v), hat(w), hat(rho))$

设 $Z_4$ 是 Game 4 中某个解密询问触发了 Game 4 中更宽的拒绝规则、而在 Game 3 中本不会触发拒绝规则的事件。显然，除非事件 $Z_4$ 发生，Game 3 和 Game 4 的执行完全相同。由差分引理，我们有

#eqn("12.24")[|
$ abs(Pr[W_3] - Pr[W_4]) <= Pr[Z_4]. $
|]

应该清楚的是

#eqn("12.25")[|
Pr[$Z_4$] <= $("CR")_("adv")$[$cal(B)_"cr"$, H′].
|]

其中 $cal(B)_"cr"$ 是某个有效的碰撞查找对手。事实上，对手 $cal(B)_"cr"$ 只需运行 Game 4 并等待事件 $Z_4$ 发生。

Game 5。我们再次放宽第 (5) 行的拒绝规则，将其替换为：

(5)
若 $hat(v)^alpha ≠ hat(w)$ 或 $upright("Coll")_(u,v)(hat(u), hat(v))$ 或 $z′ ≠ f′(hat(v), hat(w), hat(rho))$

因此，若 $(hat(v), hat(w)) !in L_u$，该规则将拒绝该密文。

设 $Z_5$ 是 Game 5 中某个解密询问触发了 Game 5 中更宽的拒绝规则、而在 Game 4 中本不会触发拒绝规则的事件。显然，除非事件 $Z_5$ 发生，Game 4 和 Game 5 的执行完全相同。由差分引理，我们有

#eqn("12.26")[|
$ abs(Pr[W_4] - Pr[W_5]) <= Pr[Z_5]. $
|]

我们将论证

#eqn("12.27")[|
$ Pr[Z_5] <= Q_d/q . $
|]

假设 $Z_5$ 发生在某个特定的解密询问 $(hat(v), hat(w), hat(z′), hat(c))$ 上。我们断言，对于该密文，有 (i) $(hat(v), hat(w)) !in L_u$，(ii) $hat(rho) ≠ rho $，以及 (iii) $hat(z′) = f′(hat(v), hat(w), hat(rho))$。显然必有 (i)，否则该密文不可能触发 Game 5 中的拒绝规则。也必有 (iii)，否则该密文会在原始拒绝规则下被拒绝。假设 (ii) 不成立。那么必有 $(hat(v), hat(w)) = (v, w)$，否则该密文会在 Game 4 中加入的碰撞规则下被拒绝。于是有 $hat(z′) = f′(hat(v), hat(w), hat(rho)) = f(v, w, rho) = z$。但这样一来，这个解密询问根本不会到达第 (5) 行（它会在上面三行处直接被解密为 $D_s(k, hat(c))$）。

利用该断言，我们将展示如何设计一个以至少 $Pr[Z_5]$ 的概率赢得攻击游戏 12.5 的对手，然后利用引理 12.8 得到 $Pr[Z_5]$ 的上界。从现在起，我们将攻击游戏 12.5 称为“猜测游戏”。

我们可以通过运行 Game 5 来进行猜测游戏，并在需要时使用猜测游戏中的挑战者来求值 $f′$。该挑战者在猜测游戏开始时给我们 $f′(v, w, rho)$，以及 $h_1$ 和 $h_2$。现在，每当 $A$ 发出一个使我们到达第 (5) 行的解密询问 $(hat(v), hat(w), hat(z′), hat(c))$ 时，我们首先检查 $hat(v)^alpha = hat(w)$ 是否成立；若成立，我们通过在猜测游戏中发出求值询问 $(hat(v), hat(w), hat(rho))$ 来完成第 (5) 行其余的检验，得到值 $f′(hat(v), hat(w), hat(rho))$，并将其与 $hat(z′)$ 比较；否则，我们直接拒绝该解密询问，并将 $(hat(z′), hat(v), hat(w), hat(rho))$ 追加到我们在猜测游戏中的输出列表。读者可以验证，我们以至少 $Pr[Z_5]$ 的概率赢得猜测游戏。界 (12.27) 由引理 12.8 以及我们在猜测游戏中的输出列表至多包含 $Q_d$ 个猜测这一事实得出。

Game 6。我们此前所做的一切都是为了引出这一点，它是证明的关键。我们将图 12.3 中的第 (2) 行替换为

(2)
z ←
R G

我们断言

#eqn("12.28")[|
$ Pr[W_6] = Pr[W_5]. $
|]

这由引理 12.6 以及在 Game 5 中处理解密询问时，我们只需在点 $(hat(v), hat(w)) in L_u$ 处求值 $f(hat(v), hat(w))$ 这一事实得出。

Game 7。最后，打出“KDF 牌”和“1CCA 牌”的时机已经成熟。我们将标记为 (4) 的行替换为

(4)
k ←
R K

应该清楚的是

#eqn("12.29")[|
abs(Pr[$W_6$] - Pr[$W_7$]) <= $("KDF")_("adv")$[$cal(B)_"kdf"$, H]
|]

以及

#eqn("12.30")[|
$abs("Pr"[W_7] - 1/2) = ("1CCA")_"adv"^*[cal(B)_s, E_s],$
|]

其中 $cal(B)_"kdf"$ 是攻击作为 KDF 的 $H$ 的有效对手，$cal(B)_s$ 是攻击 $E_s$ 的 1CCA 对手。

界 (12.20) 现在直接由 (12.21)–(12.30) 得出。$square$

#rem("12.3", title: "群成员资格验证" )[
出于与注记 12.1 中所讨论的类似原因，给定密文 $(v, w, z′, c)$ 时，upright("ECS") 的解密算法必须验证 $v$ 和 $w$ 属于 $G$。无需显式检查 $z′$ 是否属于 $G$，因为检验 $v^(sigma_1 + rho sigma_2) w^(tau_1 + rho tau_2) = z′$ 已蕴含 $z′ in G$。$square$
]

== 通过通用变换实现 CCA 安全

我们已经给出了若干种 CCA 安全的公钥加密方案构造。在 12.3 节中，我们看到了如何在随机预言机模型下使用陷门函数方案实现 CCA 安全，特别是（在 12.3.1 节中）使用 RSA。在 12.4 节中，我们看到了如何在交互式 CDH 假设下在随机预言机模型中实现 CCA 安全；而多花一些功夫，我们在 12.5 节中无需借助随机预言机模型，在 DDH 假设下实现了 CCA 安全。

一个自然的问题是：是否存在一种通用变换，能将任意 CPA 安全的公钥加密方案转换为 CCA 安全的方案，就像我们在第 9 章中对对称加密所做的那样。答案是肯定的。在随机预言机模型下，可以给出一个从 CPA 安全到 CCA 安全的简单而有效的变换。这一变换称为 Fujisaki-Okamoto 变换，它允许人们高效地将任何满足一个非常弱的安全性质（弱于 CPA 安全）的公钥加密方案转换为在随机预言机模型下 CCA 安全的公钥加密方案。原则上，也可以给出不依赖随机预言机的类似变换；然而，已知的构造效率太低，无法在实践中使用 [56]。

=== 应用

我们在 12.6.2 节中证明，将 Fujisaki-Okamoto 变换应用于 ElGamal 加密的一个变体，可以得到一个在普通 CDH 假设（而非更强的交互式 CDH 假设）下、在随机预言机模型中 CCA 安全的公钥加密方案。（练习 12.33 给出了实现相同结果的另一种方法，其对 CDH 假设的归约更紧。）

除 ElGamal 之外，Fujisaki-Okamoto 变换还可应用于其他公钥加密方案，例如第 17 章讨论的 Regev 基于格的加密方案、McEliece 基于编码的方案 [111]，以及 NTRU 方案 [88]。所有这些系统都可以使用本节的技术，在随机预言机模型下做到 CCA 安全。

=== Fujisaki-Okamoto 变换

理解 Fujisaki-Okamoto 变换的最佳方式，是把它看作一种技术：从任意单向的、概率性的公钥加密方案 $E_a = (G_a, E_a, D_a)$ 出发，构造一个陷门函数方案 $T_"FO"$，它即使在给定像预言机（如定义 12.3 所述）的情况下也是单向的。然后，我们可以将 $T_"FO"$ 与一个 1CCA 对称密码一起代入 12.3 节给出的构造 $E′_"TDF"$，得到一个在随机预言机模型下 CCA 安全的公钥加密方案 $E_"FO"$。

设 $E_a = (G_a, E_a, D_a)$ 是任意一个消息空间为 $X$、密文空间为 $Y$ 的公钥加密方案。

- 加密算法 $E_a$ 可以是概率性的，在这种情况下，将其随机硬币抛掷显式表示会带来方便。为此，我们将 $E_a$ 视为一个确定性算法，它接受三个输入：公钥 $"pk"$、消息 $x in X$，以及随机化子 $r in R$，其中 $R$ 是某个有限的随机化子空间。要在公钥 $"pk"$ 下加密消息 $x in X$，需随机选取 $r in R$，然后计算密文 $E_a("pk", x; r)$。

- 一般而言，解密算法 $D_a$ 可能返回特殊符号 reject；不过，我们将假设情况并非如此。也就是说，我们将假设 $D_a$ 总是返回消息空间 $X$ 中的一个元素。这并不是一个严重的限制，因为我们总可以修改解密

算法改为返回某个默认消息而不是拒绝。这一假设将在一定程度上简化叙述。

将 Fujisaki-Okamoto 变换应用于 $E_a = (G_a, E_a, D_a)$ 的方式如下。我们还需要一个哈希函数 $U : X arrow.r R$，将消息映射到随机化子（randomizer），在安全性分析中它将被建模为随机预言机。陷门函数方案为 $upright("TFO") = (G_a, F, D_a)$，定义在 $(X, Y)$ 上，其中

#eqn("12.31")[$ F(upright("pk"), x) := E_a(upright("pk"), x; U(x)). $]

为了在给定像预言机（image oracle）的条件下证明 $upright("TFO")$ 是单向的，除了将 $U$ 建模为随机预言机之外，我们还需要以下假设，稍后会更精确地表述：

- $E_a$ 是单向的，这基本上意味着给定对随机消息 $x in X$ 的加密，很难计算出 $x$；
- $E_a$ 是不可预测的，这基本上意味着对任意密文 $y in Y$ 的随机重加密不太可能等于 $y$。

现在我们把上述假设表述得更精确一些。照例，单向性通过一个攻击游戏来定义。

#game("12.6", title: "单向加密" )[$E_a = (G_a, E_a, D_a)$ 是一个给定的公钥加密方案，消息空间为 $X$，密文空间为 $Y$，随机化子空间为 $R$，$A$ 是一个给定的对手，攻击游戏进行如下：

- 挑战者计算
  $(upright("pk"), upright("sk")) arrow.l.double^R G_a(), quad x arrow.l.double^R X, quad r arrow.l.double^R R, quad y arrow.l E_a(upright("pk"), x; r),$
  并将 $(upright("pk"), y)$ 发送给对手。
- 对手输出 $hat(x) in R$。

如果 $hat(x) = x$，则称 $A$ 赢得上述游戏，我们把 $A$ 的优势 $upright(upright("OWadv"))[A, E_a]$ 定义为 $A$ 赢得游戏的概率。]

#defn("12.5", title: "单向加密" )[$E_a$ 是一个公钥加密方案，如果对每个有效对手 $A$，值 $upright(upright("OWadv"))[A, E_a]$ 都可忽略不计，则称 $E_a$ 是单向的。]

注意，由于 $E_a$ 可能是概率性的，赢得攻击游戏 12.6 的对手甚至可能不知道自己赢得了游戏。

我们如下定义不可预测加密。

#defn("12.6", title: "不可预测加密" )[$E_a = (G_a, E_a, D_a)$ 是一个给定的公钥加密方案，消息空间为 $X$，密文空间为 $Y$，随机化子空间为 $R$。如果对 $G_a$ 的每个可能输出 $(upright("pk"), upright("sk"))$ 以及每个 $y in Y$，若随机选取 $r in R$，则有
$ Pr[E_a(upright("pk"), D_a(upright("sk"), y); r) = y] lt.eq epsilon, $
则称 $E_a$ 是 $epsilon$-不可预测的。如果 $E_a$ 对可忽略不计的 $epsilon$ 是 $epsilon$-不可预测的，则称 $E_a$ 是不可预测的。]

我们注意到，单向性假设可由语义安全推出（见练习 12.9）。我们还注意到，任何语义安全的公钥加密方案通常也是不可预测的，尽管这并不能由定义推出。此外，任何公钥加密方案都可以被容易地变换为满足该假设的方案，而不影响单向性假设（见练习 12.10）。

#thm("12.10")[若 $U$ 被建模为随机预言机，且 $E_a$ 是单向且不可预测的，则由 Fujisaki-Okamoto 变换 (12.31) 得到的陷门函数方案 $upright("TFO")$ 在给定像预言机的条件下是单向的。]

特别地，假设 $E_a$ 是 $epsilon$-不可预测的。还假设对手 $A$ 按照攻击游戏 12.2 的随机预言机版本攻击 $upright("TFO")$，并且至多进行 $Q_"io"$ 次像预言机查询和 $Q_"ro"$ 次随机预言机查询。此外，假设 $A$ 总是将其输出包含在其随机预言机查询之中。那么存在一个对手 $B$，如攻击游戏 12.6 那样破坏 $E_a$ 的单向性假设，其中 $B$ 是围绕 $A$ 的一个初等包装器，使得

#eqn("12.32")[$ ("IOW")_("ro")upright("adv")[A, upright("TFO")] lt.eq Q_"io" dot epsilon + Q_"ro" dot upright(upright("OWadv"))[B, E_a]. $]

#proof[我们将 Game 0 定义为 $A$ 与挑战者之间按攻击游戏 12.2 的随机预言机版本针对 $upright("TFO") = (G_a, F, D_a)$ 进行的游戏。然后我们对挑战者进行若干次修改，得到 Game 1、Game 2 等等。在每个游戏中，$x$ 表示挑战者选取的 $X$ 中的随机元素。对 $j = 0, 1, dots.h$，我们定义 $W_j$ 为在 Game $j$ 中 $x$ 出现在 $A$ 所做的随机预言机查询之中的事件。如上所述，我们假设 $A$ 总是会在其输出值处查询随机预言机：这是一个合理的假设，并且我们总可以通过对任意对手做平凡的修改来保证它以这种方式行事，至多增加 1 次随机预言机查询。显然，我们有

#eqn("12.33")[$ ("IOW")_("ro")upright("adv")[A, upright("TFO")] lt.eq Pr[W_0]. $]

_Game 0._ Game 0 中的挑战者除了要响应像预言机查询之外，还要响应随机预言机查询。我们利用一个关联数组 $upright("Map") : X arrow.r R$ 来实现表示哈希函数 $U$ 的随机预言机。挑战者的逻辑如图 12.4 所示。对手可以进行任意多次随机预言机查询和任意多次像查询。关联数组 $upright("Pre") : Y arrow.r X$ 用于记录对手的随机预言机查询。基本上，$upright("Pre")[hat(y)] = hat(x)$ 表示 $hat(y)$ 是 $hat(x)$ 在 $F(upright("pk"), dot)$ 下的像。

_Game 1._ 在这个游戏中，我们对挑战者做如下修改。处理解密查询的逻辑中标有 (2) 的那一行被修改为：
(2)  if $hat(y) in upright("Domain")(upright("Pre"))$

令 $Z_1$ 为在 Game 1 中对手提交某个像预言机查询 $hat(y)$ 的事件，其中 $hat(y) eq.not y$，$hat(y) in.not upright("Domain")(upright("Pre"))$，并且
$ E_a(upright("pk"), hat(x); hat(r)) = hat(y), $
其中 $hat(x)$ 和 $hat(r)$ 按挑战者中的方式计算。显然，除非 $Z_1$ 发生，Game 0 和 Game 1 的进行完全相同，因此由差分引理可得

#eqn("12.34")[$ |Pr[W_1] - Pr[W_0]| lt.eq Pr[Z_1]. $]

#fig("fig:12-4")[Game 0 挑战者（定理 12.10 的证明）：
initialization:
  $(upright("pk"), upright("sk")) arrow.l.double^R G_a(), quad x arrow.l.double^R X, quad r arrow.l.double^R R, quad y arrow.l E_a(upright("pk"), x; r)$
  initialize empty associative arrays $upright("Map") : X arrow.r R$ and $upright("Pre") : Y arrow.r X$
(1)  $upright("Map")[x] arrow.l r$
  send the public key $upright("pk")$ to $A$;
upon receiving an image oracle query $hat(y) in Y$:
  if $hat(y) = y$ then
    result $arrow.l$ "yes"
  else
    $hat(x) arrow.l D_a(upright("sk"), hat(y))$
    if $hat(x) in.not upright("Domain")(upright("Map"))$ then $upright("Map")[hat(x)] arrow.l.double^R R$
    $hat(r) arrow.l upright("Map")[hat(x)]$
(2)  if $E_a(upright("pk"), hat(x); hat(r)) = hat(y)$
    then result $arrow.l$ "yes"
    else result $arrow.l$ "no"
  send result to $A$;
upon receiving a random oracle query $hat(x) in X$:
  if $hat(x) in.not upright("Domain")(upright("Map"))$ then $upright("Map")[hat(x)] arrow.l.double^R R$
  $hat(r) arrow.l upright("Map")[hat(x)], hat(y) arrow.l E_a(upright("pk"), hat(x); hat(r)), upright("Pre")[hat(y)] arrow.l hat(x)$
  send $hat(r)$ to $A$]

我们论证
#eqn("12.35")[$ Pr[Z_1] lt.eq Q_"io" dot epsilon, $]
其中我们假设 $E_a$ 是 $epsilon$-不可预测的。确实，观察到在 Game 1 中，如果 $A$ 发起像查询 $hat(y)$ 满足 $hat(y) eq.not y$ 且 $hat(y) in.not upright("Domain")(upright("Pre"))$，那么要么

- $hat(x) = x$，于是必然有 $E_a(upright("pk"), hat(x); hat(r)) = y eq.not hat(y)$；要么
- $hat(x) eq.not x$，于是 $hat(r)$ 独立于 $A$ 的视图，由此可得 $E_a(upright("pk"), hat(x); hat(r)) = hat(y)$ 的概率至多为 $epsilon$。

于是由并集界即得不等式 (12.35)。

_Game 2._ 该游戏与 Game 1 相同，只是我们用图 12.5 中描述的逻辑来实现像预言机查询。其思想是：在 Game 1 中，我们其实并不需要用私钥来实现像预言机查询。显然

#eqn("12.36")[$ Pr[W_2] = Pr[W_1]. $]

由于在 Game 2 中我们完全不使用私钥，这使得我们容易打出“单向性”这张牌。

#fig("fig:12-5")[像预言机查询的修改逻辑：
upon receiving an image oracle query $hat(y) in Y$:
  if $hat(y) in {y} union upright("Domain")(upright("Pre"))$:
    then result $arrow.l$ "yes"
    else result $arrow.l$ "no"
  send result to $A$]

_Game 3._ 在这个游戏中，我们删除图 12.4 中标有 (1) 的那一行。我们断言

#eqn("12.37")[$ Pr[W_3] = Pr[W_2]. $]

确实，Game 2 和 Game 3 在 $A$ 于 $x$ 处查询随机预言机之前完全相同地进行。所以若 $W_2$ 不发生，则 $W_3$ 也不发生；若 $W_3$ 不发生，则 $W_2$ 也不发生。也就是说，$W_2$ 与 $W_3$ 是相同的事件。

我们概述一个有效对手 $B$ 的设计，使得

#eqn("12.38")[$ Pr[W_3] lt.eq Q_"ro" dot upright(upright("OWadv"))[B, E_a]. $]

基本思想照例是：$B$ 扮演 $A$ 的挑战者，如同 Game 3 中那样，只是值 $upright("pk"), upright("sk"), x, r$ 和 $y$ 由 $B$ 的 OW 挑战者生成，$B$ 从中获得值 $upright("pk")$ 和 $y$。对手 $B$ 与 $A$ 的交互方式与 Game 3 中的挑战者相同。关键观察是：$B$ 并不需要知道值 $upright("sk")$、$x$ 和 $r$ 就能完成其职责。在游戏结束时，如果 $A$ 曾在点 $x$ 处查询过随机预言机，那么值 $x$ 将包含在集合 $upright("Domain")(upright("Map"))$ 之中。一般而言，要确定该集合中哪个值是 $y$ 的正确解密可能并不容易，因此我们采用惯用的猜测策略：即 $B$ 简单地从 $upright("Domain")(upright("Map"))$ 中随机选取一个元素作为其对 $y$ 的解密的猜测。显然不等式 (12.38) 成立。

由 (12.33)–(12.38) 即得不等式 (12.32)。定理得证。]

=== 一个通用实例化

把所有部分组合起来，我们得到如下公钥加密方案 $E_"FO"$。其组成部分包括：

- 一个公钥加密方案 $E_a = (G_a, E_a, D_a)$，消息空间为 $X$，密文空间为 $Y$，随机化子空间为 $R$；
- 一个对称密码 $E_s = (E_s, D_s)$，密钥空间为 $K$，消息空间为 $M$；
- 哈希函数 $H : X arrow.r K$ 和 $U : X arrow.r R$。

方案 $E_"FO" = (G_a, E, D)$ 的消息空间为 $M$，密文空间为 $Y times C$。加密和解密工作如下：

#boxed[
$E(upright("pk"), m)$ :=
  $x arrow.l.double^R X, r arrow.l U(x), y arrow.l E_a(upright("pk"), x; r)$
  $k arrow.l H(x), c arrow.l.double^R E_s(k, m)$
  output $(y, c)$;

$D(upright("sk"), (y, c))$ :=
  $x arrow.l D_a(upright("sk"), y), r arrow.l U(x)$
  if $E_a(upright("pk"), x; r) eq.not y$
    then $m arrow.l$ reject
    else $k arrow.l H(x)$, $m arrow.l D_s(k, c)$
  output $m$.
]

结合定理 12.2 和定理 12.10，我们立即得到：

#thm("12.11")[若 $H$ 和 $U$ 被建模为随机预言机，$E_a$ 是单向且不可预测的，且 $E_s$ 是 1CCA 安全的，则上述公钥加密方案 $E_"FO"$ 是 CCA 安全的。]

特别地，假设 $E_a$ 是 $epsilon$-不可预测的。那么对每个按定义 12.2 的随机预言机版本攻击 $E_"FO"$ 的 1CCA 对手 $A$，其至多进行 $Q_d$ 次解密查询、$Q_H$ 次对 $H$ 的随机预言机查询和 $Q_U$ 次对 $U$ 的随机预言机查询，则存在一个如攻击游戏 12.6 那样破坏 $E_a$ 单向性假设的对手 $B$，以及一个如定义 9.6 那样攻击 $E_s$ 的 1CCA 对手 $B_s$，其中 $B$ 和 $B_s$ 都是围绕 $A$ 的初等包装器，使得

#eqn("12.39")[$ 1("CCA")_("ro")upright("adv")[A, E_"FO"] lt.eq 2(Q_H + Q_U) dot upright(upright("OWadv"))[B, E_a] + 2Q_d dot epsilon + 1"CCA"upright("adv")[B_s, E_s]. $]

=== 一个基于 ElGamal 的具体实例化

在 Fujisaki-Okamoto 变换中，我们可以很容易地用 ElGamal 加密的一个变体来充当 $E_a$。设 $G$ 是由 $g in G$ 生成的阶为素数 $q$ 的循环群。我们定义一个公钥加密方案 $E_a = (G_a, E_a, D_a)$，消息空间为 $G$，密文空间为 $G^2$，随机化子空间为 $ZZ_q$。公钥形如 $u in G$，私钥形如 $alpha in ZZ_q$。密钥生成、加密和解密工作如下：

#boxed[
$G_a()$ :=
  $alpha arrow.l.double^R ZZ_q, u arrow.l g^alpha, upright("pk") arrow.l u, upright("sk") arrow.l alpha$
  output $(upright("pk"), upright("sk"))$;

$E_a(u, x; beta)$ :=
  $v arrow.l g^beta, w arrow.l u^beta, y arrow.l w x$
  output $(v, y)$;

$D_a(alpha, (v, y))$ :=
  $w arrow.l v^alpha, x arrow.l y slash w$
  output $x$.
]

我们在练习 11.5 中称该方案为乘法 ElGamal（multiplicative ElGamal），并证明了它在 DDH 假设下是语义安全的。容易验证 $E_a$ 具有如下性质：

- 在 CDH 假设下 $E_a$ 是单向的。确实，一个破坏 $E_a$ 单向性假设的对手 $A$ 可以被容易地转换为以相同优势破坏 CDH 的对手 $B$。给定 CDH 问题的一个实例 $(u, v) in G^2$，对手 $B$ 按如下方式在攻击游戏 12.6 中扮演 $A$ 的挑战者：
  - $B$ 令 $y arrow.l.double^R G$，并把公钥 $u$ 和密文 $(v, y)$ 给予 $A$；
  - 当 $A$ 输出 $x in G$ 时，对手 $B$ 输出 $w arrow.l y slash x$。

  显然，如果 $x$ 是 $(v, y)$ 的解密，那么 $w = y slash x$ 就是给定的 CDH 问题实例 $(u, v)$ 的解。

- $E_a$ 是 $1 slash q$-不可预测的。此外，在 CDH 假设下，$1 slash q$ 必定是可忽略不计的。

把所有部分组合起来，我们得到如下公钥加密方案 $E_"FO"^(upright("EG")) = (G, E, D)$。其组成部分包括：

- 一个由 $g in G$ 生成的阶为素数 $q$ 的循环群 $G$；
- 一个对称密码 $E_s = (E_s, D_s)$，密钥空间为 $K$，消息空间为 $M$；
- 哈希函数 $H : G arrow.r K$ 和 $U : G arrow.r ZZ_q$。

$E_"FO"^(upright("EG"))$ 的消息空间为 $M$，密文空间为 $G^2 times C$。公钥形如 $u in G$，私钥形如 $alpha in ZZ_q$。密钥生成、加密和解密算法工作如下：

#boxed[
$G()$ :=
  $alpha arrow.l.double^R ZZ_q, u arrow.l g^alpha, upright("pk") arrow.l u, upright("sk") arrow.l alpha$
  output $(upright("pk"), upright("sk"))$;

$E(u, m)$ :=
  $x arrow.l.double^R G, beta arrow.l U(x), v arrow.l g^beta, w arrow.l u^beta, y arrow.l w dot x$
  $k arrow.l H(x), c arrow.l.double^R E_s(k, m)$
  output $(v, y, c)$;

$D(alpha, (v, y, c))$ :=
  $w arrow.l v^alpha, x arrow.l y slash w, beta arrow.l U(x)$
  if $g^beta = v$
    then $k arrow.l H(x)$, $m arrow.l D_s(k, c)$
    else $m arrow.l$ reject
  output $m$.
]

这里我们对解密算法做了一点优化：若 $v = g^beta$，则可得 $E_a(upright("pk"), x; beta) = (g^beta, u^beta x) = (v, y)$，因此无需执行算法 $E_a$ 的全部步骤。

作为定理 12.11 的特例，我们得到：

#thm("12.12")[若 $H$ 和 $U$ 被建模为随机预言机，CDH 假设对 $G$ 成立，且 $E_s$ 是 1CCA 安全的，则上述公钥加密方案 $E_"FO"^(upright("EG"))$ 是 CCA 安全的。]

特别地，对每个按定义 12.2 的随机预言机版本攻击 $E_"FO"^(upright("EG"))$ 的 1CCA 对手 $A$，其至多进行 $Q_d$ 次解密查询、$Q_H$ 次对 $H$ 的随机预言机查询和 $Q_U$ 次对 $U$ 的随机预言机查询，则存在一个如攻击游戏 10.5 那样破坏 $G$ 的 CDH 假设的对手 $B$，以及一个如定义 9.6 那样攻击 $E_s$ 的 1CCA 对手 $B_s$，其中 $B$ 和 $B_s$ 都是围绕 $A$ 的初等包装器，使得

#eqn("12.40")[$ 1("CCA")_("ro")upright("adv")[A, E_"FO"^(upright("EG"))] lt.eq 2(Q_H + Q_U) dot "CDH"upright("adv")[B, G] + 2Q_d slash q + 1"CCA"upright("adv")[B_s, E_s]. $]

将此结果与 12.4 节中的构造对比：为达到 CCA 安全，该方案需要的是更强的、交互式的 CDH 假设，而不是普通的 CDH 假设。关于另一个具有到 CDH 更紧归约的方案，见练习 12.33。

#rem("12.4", title: "群成员资格验证" )[基于注记 12.1 中的讨论，人们可能会认为，给定密文 $(v, y, c)$，$E_"FO"^(upright("EG"))$ 的解密算法应当验证 $v$ 和 $y$ 都在 $G$ 中。然而，检查 $g^beta = v$ 已经保证了 $v$ 在 $G$ 中。剩下的问题是解密算法是否需要检查 $y$ 在 $G$ 中。事实证明这一检查是不必要的（详见练习 12.13）。]

== 带关联数据的 CCA 安全公钥加密

在 9.6 节中，我们介绍了带关联数据的对称密码的 CCA 安全概念。本节简要概述如何将这一概念推广到公钥加密。

首先，我们必须处理语法上的变化。带关联数据的公钥加密方案（AD 公钥加密方案）$E = (G, E, D)$ 与普通公钥加密方案具有相同的基本结构，只是加密算法 $E$ 和解密算法 $D$ 各自额外接受一个输入 $d$，称为关联数据（associated data）。于是，$E$ 以 $c arrow.l.double^R E(upright("pk"), m, d)$ 的方式被调用，$D$ 以 $m arrow.l D(upright("sk"), c, d)$ 的方式被调用。照例，我们要求只要两者被给予相同的关联数据，$E$ 生成的密文就能被 $D$ 正确解密。也就是说，对 $G$ 的所有可能输出 $(upright("pk"), upright("sk"))$ 以及所有消息 $m$ 和关联数据 $d$，我们有
$ Pr[D(upright("sk"), E(upright("pk"), m, d), d) = m] = 1. $

消息属于某个有限消息空间 $M$，密文属于某个有限密文空间 $C$，关联数据属于某个有限空间 $D$。我们称 $E$ 定义在 $(M, D, C)$ 上。

#defn("12.7", title: "带关联数据的 CCA 与 1CCA 安全" )[普通公钥加密方案的 CCA 安全定义可以自然地推广到 AD 公钥加密方案。攻击游戏 12.1 被修改如下。对于加密查询，除了消息对 $(m_(i,0), m_(i,1))$ 之外，对手还提交关联数据 $d_i$，挑战者计算 $c_i arrow.l.double^R E(upright("pk"), m_(i,b), d_i)$。对于解密查询，除了密文 $hat(c)_j$ 之外，对手还提交关联数据 $hat(d)_j$，挑战者计算 $hat(m)_j arrow.l D(upright("sk"), hat(c)_j, hat(d)_j)$。限制条件是：$(hat(c)_j, hat(d)_j)$ 不得等于先前加密查询所对应的对 $(c_1, d_1), (c_2, d_2), dots.h$ 中的任何一个。对手 $A$ 在此游戏中的优势记为 $("CCA")_("ad")upright("adv")[A, E]$，若该优势对所有有效对手 $A$ 都可忽略不计，则称该方案是 CCA 安全的。如果我们像定义 12.2 那样把对手限制为单次加密查询，则优势记为 $1("CCA")_("ad")upright("adv")[A, E]$，若该优势对所有有效对手 $A$ 都可忽略不计，则称该方案是 1CCA 安全的。]

_观察._ 我们做几点简单的观察。

- 定理 12.1 可以推广到 AD 方案。也就是说，如果一个 AD 公钥加密方案是 1CCA 安全的，那么它也是 CCA 安全的。证明和具体安全性界无需实质改动即可成立。
- 本章给出的所有 CCA 安全公钥加密方案都可以被平凡地转换为 CCA 安全的 AD 公钥加密方案，只需把每个构造中使用的对称密码 $E_s$ 替换为一个 1CCA 安全的 AD 密码即可。AD 公钥方案的关联数据在加密和解密算法中都被直接传递给 AD 对称密码。见练习 12.5 的 (g) 部分；另见练习 12.17 中的另一种方法。

_应用._ CCA 安全的 AD 公钥加密有许多自然的应用。其中之一是密钥托管（key-escrow）应用，我们在 12.2.3 节中讨论过。在该应用中，我们通过在密钥托管服务的公钥下加密对 $(k, h)$ 来托管文件加密密钥 $k$。这里 $h$ 是与文件相关联的某些元数据 $upright("md")$ 的抗碰撞哈希，并且假设托管服务所使用的公钥加密方案是 CCA 安全的。通过加密对 $(k, h)$，托管服务可以基于元数据以及请求密钥 $k$ 的实体的身份或凭证来实施各种访问控制策略。然而，元数据本身被视为公开信息，其实并不真正需要被加密，只是我们希望它以某种不可延展的方式与密钥 $k$ 捆绑在一起。使用 CCA 安全的 AD 公钥加密方案可以更自然、更高效地达到同样的效果，如下所述。当密钥 $k$ 被托管时，托管密文通过以元数据 $upright("md")$ 作为关联数据加密 $k$ 而生成。当请求实体向托管服务出示对 $(c, upright("md"))$ 时，服务检查请求实体的凭证和所提供的元数据是否符合访问控制策略，若符合，则以所提供的元数据 $upright("md")$ 作为关联数据解密 $c$。访问控制策略由 CCA 安全性质来实施：试图以不匹配的元数据作为关联数据解密托管密文，将不会泄露关于相应文件加密密钥的任何信息。

我们还将利用 CCA 安全的 AD 公钥加密来构造签密（signcryption）方案（见 13.7.3 节）。

=== 仅 AD 的 CCA 安全

一个在许多应用中已经足够的、稍弱的安全性概念称为仅 AD 的 CCA 安全（AD-only CCA security）。这一安全概念是通过修改定义 12.7 得到的：对解密查询 $(hat(C)_j, hat(d)_j)$ 所施加的限制变为 $hat(d)_j$ 不得等于任何先前加密查询中作为其一部分提交的关联数据值 $d_i$。除此之外，仅 AD 的 CCA 安全的定义与 CCA 安全的定义完全相同，相应的

优势记为 CCAadoadv[A, E]。我们同样可以自然地定义 AD-only 1CCA 安全性，即将敌手限制为只能发起一次解密查询，对应的优势记为 1CCAadoadv[A, E]。

#heading(level: 2)[观察]

我们给出几点简单的观察。

- 相比于定义 12.7 中的 CCA 安全性，AD-only CCA 安全性对敌手发起解密查询的能力施加了限制。因此，AD-only CCA 安全性的概念并不强于 CCA 安全性。然而，如果关联数据空间 $D$ 足够大，那么在合理的假设下，可以将 AD-only CCA 安全的方案转换为 CCA 安全的方案。这将在习题 14.13 中探讨。
- AD-only CCA 安全方案可以产生比 CCA 安全方案稍微更紧凑的密文。相关结果及其他结论参见习题 12.19。
- 定理 12.1 可以推广到 AD-only 安全性。也就是说，如果一个 AD 公钥加密方案是 AD-only 1CCA 安全的，那么它也是 AD-only CCA 安全的。同样，其证明和具体安全界无需实质性修改即可成立。
- 在上文讨论的密钥托管应用中，我们使用关联数据来实施访问控制策略，此时通常只需使用 AD-only CCA 安全的加密方案就足以防止 12.2.3 节所讨论的那类滥用行为。

实际上，假设 Alice 加密一个文件加密密钥 $k$，其关联数据等于文件 $f$ 的元数据 $upright("md")$：元数据包括 Alice 的身份、文件名，以及文件创建和/或修改的时间。假设 Alice 使用 AD-only CCA 安全方案加密 $k$，则可以证明：若审计员要获得关于 $k$ 的任何信息，她必须向托管服务提交一个与 $upright("md")$ 一致的凭据的解密请求（但密文不必完全相同）。

== 案例研究：PKCS1、OAEP、OAEP+ 与 SAEP

使用 RSA 的公钥加密方案中应用最广泛的，是由 RSA Labs 在一项名为 PKCS1 的标准中描述的方案。该方案与我们在 12.3.1 节介绍的方案 ERSA 有很大不同。

为什么 PKCS1 标准不使用 ERSA？原因在于，当加密一条短消息——远短于 RSA 模数 $n$ 时——PKCS1 密文比 ERSA 密文更紧凑。ERSA 方案输出的密文 $(y, c)$ 中，$y$ 属于 $Z_n$，$c$ 是一个对称密文；而 PKCS1 密文只是 $Z_n$ 中的一个元素。

短消息的公钥加密在多种场景中被使用。例如，在某些密钥交换协议中，公钥加密只应用于短消息：一个对称密钥和一些元数据。类似地，在某些访问控制系统中，只需加密一个短的访问令牌。在这些场景下，像 PKCS1 这样的方案比 ERSA 更节省空间。不过值得一提的是，ElGamal 方案 $E_(upright("EG"))$ 可以产生更短的密文（尽管 ElGamal 的加密时间通常高于 RSA）。

本节的目标是研究 PKCS1，以及更一般地，基于定义在 $(X, Y)$ 上的陷门函数 $T = (G, F, I)$、且密文只是 $Y$ 中单个元素的公钥加密方案。

#heading(level: 2)[12.8.1 填充方案]

设 $T = (G, F, I)$ 是定义在 $(X, Y)$ 上的陷门函数，$M$ 是某个消息空间，且 $|M| upright("unbind")≪ |X|$。我们的目标是设计一个密文只是 $Y$ 中单个元素的公钥加密方案。为此，我们采用如下一般性范式：要加密消息 $m in M$，加密方将给定消息“编码”为 $X$ 中的一个元素，然后对编码后的元素应用陷门函数，得到密文 $c in Y$。解密方在 $c$ 处求陷门函数的逆，并对得到的值进行解码，从而恢复消息 $m$。

作为第一个朴素的尝试，假设 $X := {0, 1}^t$，$M := {0, 1}^s$，例如 $t = 2048$，$s = 256$。使用公钥 $upright("pk")$ 加密消息 $m in M$，做法是

$ E(upright("pk"), m) := F(upright("pk"), 0^(t-s) || m) $

这里我们用零填充 $M$ 中的消息 $m$，使其落入 $X$。解密密文 $c$ 时，通过计算 $I(upright("sk"), c)$ 求陷门函数的逆，并去掉左侧的 $(t - s)$ 个零。

这个朴素方案使用确定性加密，因此甚至不是 CPA 安全的，绝不应被使用。相反，要构建一个安全的公钥方案，我们需要一种更好的方式，将消息 $m in M$ 编码到陷门函数的定义域 $X$ 中。该编码必须是可逆的以便解密，并且应当是随机化的，以便有希望提供 CPA 安全性，更不用说 CCA 安全性了。为此，我们来定义填充方案的概念。

#block[
_定义 12.8（填充方案）。_ 定义在 $(M, R, X)$ 上的填充方案 $upright("PS") = (P, U)$ 是一对高效算法 $P$ 和 $U$，其中 $P : M times R -> X$，而 $U : X -> M union {upright("reject")}$ 是其逆，含义如下：只要 $x = P(m, r)$，其中 $(m, r) in M times R$，就有 $U(x) = m$；若 $x$ 不在 $P$ 的像中，则 $U(x) = upright("reject")$。
]

对于定义在 $(M, R, X)$ 上的给定填充方案 $(P, U)$，我们来定义由陷门函数 $T = (G, F, I)$ 导出的如下公钥加密方案 $E_(upright("pad")) = (G, E, D)$：

$ E(upright("pk"), m) := cases(r arrow.l.double^R R, "output" m) $

（式 12.41）

当陷门函数 $T$ 是 RSA 时，我们可以方便地将该方案称为 RSA-PS 加密。例如，将 RSA 与 PKCS1 填充结合，就得到 RSA-PKCS1 加密。

现在的挑战是设计一个填充方案 $upright("PS")$，使得在随机预言机模型下、在 $T$ 为单向的假设下，可以证明 $E_(upright("pad"))$ 是 CCA 安全的。人们已经开发了许多具有不同性质的此类填充方案。在接下来的几小节中，我们将介绍其中几种方案、它们的安全性性质以及局限性。

#heading(level: 2)[12.8.2 PKCS1 填充]

最古老的填充方案至今仍在使用，称为 PKCS1 填充。为了描述这一填充方案，从现在起我们假设陷门函数的定义域 $X$ 为 $0^8 times {0, 1}^(t-8)$，其中 $t$ 是 8 的倍数。也就是说，$X$ 由所有最左侧 8 位为零的 $t$ 位比特串组成。这些零位是为了适配 $t$ 位的 RSA 模数，使得所有这类比特串都是小于 RSA 模数的数的二进制编码。消息空间 $M$ 由所有长度为 8 的倍数、但不超过 $t - 88$ 的比特串组成。PKCS1 标准在很大程度上是面向字节的，这也是所有比特串长度都是 8 的倍数的原因。数字 88 是标准中规定的：待加密的消息必须比 RSA 模数至少短 11 字节（88 比特）。对于 2048 位的 RSA 模数，消息最多为 245 字节（1960 比特）。在实际中，消息往往只有 32 字节（256 比特）。

PKCS1 填充算法如图 12.6 所示。图中的两位数字，如 00 或 02，表示十六进制记法下的一个字节（8 位）的值。这里 $s$ 是消息 $m$ 的长度。图中所示的随机化因子 $r$ 是 $(t - s)/8 - 3$ 个随机非零字节组成的序列。

#figure(
  caption: [PKCS1 填充（模式 2）]
)[]

PKCS1 填充方案 $(P, U)$ 的工作方式如下。我们可以将随机化因子空间 $R$ 取为所有由非零字节组成的、长度为 $t/8 - 3$ 的字符串 $r$ 的集合；要填充某个特定消息 $m$，我们使用 $r$ 的适当长度的前缀 $r$，使得得到的字符串 $x$ 恰好为 $t$ 位。以下是算法 $P$ 和 $U$ 的细节。

#block[
*算法 $P(m, r)$：*
输出 $x := (00 || 02 || r || 00 || m) in {0, 1}^t$，其中 $r$ 是 $r$ 的适当前缀

*算法 $U(x)$：*
(1) 将 $x$ 解析为 $(00 || 02 || "非零字节" r || 00 || m)$；若 $x$ 无法按此方式解析，输出 reject；否则输出 $m$。
]

由于字符串 $r$ 只包含非零字节，在第 (1) 行中解析 $x$ 可以通过从左到右扫描字符串 $x$ 无歧义地完成。字符串左端表示 00 02 的 16 位，正是这种填充被称为 PKCS1 模式 2 的原因（模式 1 将在下一章讨论）。

将 PKCS1 填充与 RSA 结合，如式 (12.41) 所示，即得到 RSA-PKCS1 加密方案。关于 RSA-PKCS1 的安全性我们能说些什么呢？事实上，能说的不多。实际上，存在一个针对它的毁灭性选择密文攻击，我们接下来讨论这一攻击。

#heading(level: 2)[12.8.3 Bleichenbacher 对 RSA-PKCS1 加密方案的攻击]

RSA-PKCS1 加密对选择密文攻击是不安全的。我们来描述一个由 Bleichenbacher 提出的攻击，该攻击适用于用于在客户端与服务器之间建立安全会话的 SSL 3.0 协议。SSL 3.0 协议后来被一个能抵御此攻击的改进协议 TLS 1.0 所取代，如下所述。TLS 的最新版本 TLS 1.3 则已完全放弃了 RSA 加密（参见 21.10 节）。

与本题相关的 SSL 3.0 细节如下：

- 在会话建立期间，客户端选择一个随机的 48 字节（384 位）字符串，称为_预主密钥_（pre master secret），并使用服务器公钥以 RSA-PKCS1 对其加密。它将得到的密文 $c$ 在一条名为 client key exchange 的消息中发送给服务器。
- 当服务器收到 client key exchange 消息时，它提取密文 $c$ 并尝试解密。如果 PKCS1 解码返回 reject，服务器向客户端发送一条中止（abort）消息；否则，它正常继续会话建立。

我们来展示该系统的一个重大漏洞，它源于对 RSA-PKCS1 的选择密文攻击。假设攻击者截获了此前与服务器的一次 SSL 会话中的密文 $c$。这个 $c$ 是使用服务器的 RSA 公钥 $(n, e)$ 生成的加密结果，其中 RSA 模数为 $n$，加密指数为 $e$。攻击者的目标是解密 $c$。设 $x$ 为 $c$ 在 $Z_n$ 中的 $e$ 次方根，即 $x^e = c$（在 $Z_n$ 中）。我们将展示攻击者如何学到 $x$，这足以解密 $c$。


$ c = c dot r^e = (x dot r)^e in Z_n $

攻击者扮演客户端的角色，尝试与服务器建立 SSL 连接。攻击者构造一条包含 $c$ 作为加密预主密钥的 client key exchange 消息，并将其发送给服务器。服务器按照协议计算 $c$ 的 $e$ 次方根，得到 $x = x dot r$（在 $Z_n$ 中）。接着，服务器检查 $x$ 是否为合法的 PKCS1 编码：$x$ 是否以两个字节 00 02 开头，若是，其后是否为非零字节，然后是一个零字节，再然后是 48 个额外的（消息）字节？如果不是，服务器向攻击者发送一条中止消息；否则解密成功，服务器向攻击者发送下一条 SSL 消息。

因此，服务器对攻击者的 client key exchange 消息的响应揭示了关于 $x = x dot r$ 的某些信息。它告诉攻击者 $x$ 是否为合法的 PKCS1 编码。

攻击者可以用其选择的不同的 $r in Z_n$ 值反复执行这一过程。每次攻击者都能得知 $x dot r$ 是否为合法的 PKCS1 编码。实际上，服务器就变成了一个为攻击者实现如下谓词的预言机：

$ P_x(r) := cases(1\, "若" x dot r "（在" Z_n "中"）"是合法的" upright("PKCS1") "编码", 0\, "否则") $

攻击者可以对其选择的任意 $r in Z_n$ 查询该谓词，次数不限。

Bleichenbacher 证明，对于 2048 位的 RSA 模数，该预言机足以让攻击者通过向服务器发起数百万次查询来完全恢复 $x$。习题 12.21 给出了这一现象的一个简单例子。

这一攻击是现实世界中选择密文攻击的经典例子。敌手拥有一个想要解密的挑战密文 $c$。它通过构造若干相关的密文，并请服务器对这些密文进行“部分解密”（即计算谓词 $P_x$）来实现这一点。在足够多次查询之后，敌手便能获得 $c$ 的解密结果。显然，如果 RSA-PKCS1 是 CCA 安全的，这一攻击就不可能成立：CCA 安全意味着即使拥有完整的解密预言机，这类攻击也无法实施，更不用说像 $P_x$ 这样的部分解密预言机了。

这一毁灭性攻击使攻击者能够窃听其选择的任意 SSL 会话。鉴于 RSA-PKCS1 加密的广泛部署，问题在于如何最好地防御这一攻击。

== TLS 的防御

1998 年 Bleichenbacher 攻击被发现时，显然需要修复 SSL。完全放弃 PKCS1 而改用一种完全不同的填充方案会很困难，因为这需要同时更新客户端和服务器，而让所有人都完成更新可能需要数十年。挑战在于找到一种只需在服务器端进行修改的解决方案，使部署可以仅在服务器端完成。这样就能保护连接到已更新服务器的所有客户端，无论新旧。

在 TLS 1.0 中实现的解决方案将 RSA-PKCS1 的服务器端解密过程改为如下流程：

+ 生成一个由 48 个随机字节组成的字符串 $r$，
+ 解密 RSA-PKCS1 密文以恢复明文 $m$，
+ 如果 PKCS1 填充无效，或 $m$ 的长度不恰好是 48 字节：
+ 置 $m arrow.r r$
+ 返回 $m$

换言之，当 PKCS1 解析失败时，就随机选取一个明文 $r$，并将这个 $r$ 作为解密结果。显然，TLS 会话建立会在后续流程中失败并中止，但可以认为在这一时刻这样做不会泄露关于 $c$ 解密结果的有用信息。Jonsson 和 Kaliski [95] 对这一流程给出了一定的论证。TLS 1.2 标准更进一步，并针对这一解密过程包含了如下警告：

无论如何，如果处理 RSA 加密的预主密钥（pre-master secret）消息失败，TLS 服务器绝不能（MUST NOT）产生告警 [...] 相反，它必须（MUST）使用一个随机生成的预主密钥继续握手。为了排查故障，记录失败的真实原因可能是有用的；然而，必须小心避免将该信息泄露给攻击者（例如通过时间侧信道、日志文件或其他渠道。）

注意最后一句中关于侧信道（如时间攻击）的提醒。假设服务器在 PKCS1 填充有效时响应客户端密钥交换消息需要一定的时间，而在填充无效时需要不同的时间。那么通过测量服务器的响应时间，Bleichenbacher 攻击就又可以轻易实施了。

== DROWN 攻击

为了说明密码学错误所付出的代价，我们介绍一种名为 DROWN [9] 的有趣攻击。虽然 TLS 1.0 及以上版本的实现能够抵御 Bleichenbacher 攻击，但该协议一个非常古老的版本——SSL 2.0——仍然易受攻击。一些互联网服务器仍然支持 SSL 2.0，以便旧客户端能够连接。问题在于，在常见的 TLS 部署中，服务器只有一对 TLS 公私钥对。无论使用最新版本的 TLS 还是旧的 SSL 2.0，建立会话时使用的都是同一个公钥。其结果是，攻击者可以记录 TLS 1.2 会话中在服务器公钥下加密的密文 $c$，然后对 SSL 2.0 实现使用 Bleichenbacher 攻击来解密这个 $c$。这使得攻击者能够解密 TLS 会话，尽管 TLS 本身对 Bleichenbacher 攻击是免疫的。实际上，旧的 SSL 2.0 实现危害了现代的 TLS。

这一攻击表明，一旦一个存在密码学缺陷的协议被部署，就很难将其清除。更令人不安的是，协议中的缺陷可以被用来攻击该协议后来 supposedly 修正了这些缺陷的版本。教训是：务必第一次就把密码学做对。做到这一点的最好办法是只使用经过妥善分析的方案。

#fig("fig:12-7")[使用哈希函数 $H$ 和 $W$ 以及可选关联数据 $d$ 的 OAEP 填充]

=== 最优非对称加密填充（OAEP）

RSA-PKCS1 的失败使我们回到了最初的问题：是否存在一种填充方案 $(P, U)$，使得由 (12.41) 得到的加密方案 $E_"pad"$ 能够在随机预言机模型下、基于陷门函数的单向性被证明是 CCA 安全的？

答案是肯定的，Bellare 和 Rogaway 于 1994 年提出了第一个此类填充方案。这种填充被称为最优非对称加密填充（Optimal Asymmetric Encryption Padding，OAEP），由其导出的公钥加密方案在 PKCS1 2.0 版标准中被标准化。它之所以被称为“最优”，是因为密文只是 $Y$ 中的一个元素，此外没有别的冗余。

OAEP 填充方案 $(P, U)$ 定义在 $(M, R, X)$ 上，其中 $R := {0,1}^h$，$X := {0,1}^8 times {0,1}^(t-8)$。与往常一样，我们假设 $h$ 和 $t$ 都是 8 的倍数，以便长度可以按字节度量。与之前一样，为了适配 $t$ 比特的 RSA 模数，我们坚持要求 $X$ 中任何元素的最左边 8 比特为零。消息空间 $M$ 由所有长度为 8 的倍数、但至多为 $t - 2h - 16$ 的比特串组成。

该方案还使用两个哈希函数 $H$ 和 $W$，其中

#eqn("12.42")[$
$ H : {0,1}^(t-h-8) arrow.r R , quad $
$ W : R arrow.r {0,1}^(t-h-8). $
$]

集合 $R$ 应当足够大，以作为抗碰撞哈希的值域。通常使用 SHA256 作为函数 $H$，并取 $h := 256$。函数 $W$ 由 SHA256 导出（推荐的导出技术见 8.10.3 节）。

OAEP 填充用于构建带关联数据的公钥加密方案（如 12.7 节所讨论）。因此，填充算法 $P$ 接受一个可选的第三参数 $d in R = {0,1}^h$，表示关联数据。为了支持长度超过 $h$ 比特的关联数据，可以先用抗碰撞哈希对关联数据进行哈希，得到 $R$ 中的一个元素。如果没有向 $P$ 提供关联数据作为输入，则将 $d$ 设为一个标识哈希函数 $H$ 的常量，如标准中所规定。例如，对于 SHA256，将 $d$ 设为如下 256 比特的十六进制值：

$d := "E3B0C442 98FC1C14 9AFBF4C8 996FB924 27AE41E4 649B934C A495991B 7852B855".$

算法 $P(m, r, d)$ 如图 12.7 所示。图中每一对数字表示一个字节（8 比特）。$z$ 中变长的零串的选取使得 $z$ 的总长度恰好为 $(t - h - 8)$ 比特。该算法输出一个 $x in X$。

逆算法 $U$ 的输入为 $x in X$ 和 $d in R$，定义如下：

将 $x$ 解析为 $(00 thin || r thin || z)$，其中 $r in R$，$z in {0,1}^(t-h-8)$
(1) 如果 $x$ 无法按此方式解析，则置 $m arrow.r "reject"$
否则
quad $r arrow.r H(z) dot r$，$z arrow.r W(r) dot z$
将 $z$ 解析为 $(d thin || 00 dots.h.c 00 01 thin || m)$，其中 $d in R$，$m in M$
如果 $z$ 无法按此方式解析，则置 $m arrow.r "reject"$
输出 $m$

最后，将 RSA 陷门函数与 OAEP 填充方案按 (12.41) 组合，即得到公钥加密方案 RSA-OAEP。当论及 OAEP 与一般陷门函数 $T = (G, F, I)$ 相结合时，我们把得到的加密方案记为 $E_"OAEP" = (G, E, D)$。

== $E_"OAEP"$ 的安全性

人们或许希望仅凭 $T$ 是单向的这一假设，就能在随机预言机模型下证明 $E_"OAEP"$ 的 CCA 安全性。遗憾的是，由于一个反例的存在，这不太可能：存在一个看似合理的陷门函数 $T$，使得由此得到的 $E_"OAEP"$ 易受 CCA 攻击。见练习 12.23。

尽管如此，通过对 $T$ 做一个更强的单向性假设——称为部分单向性（partial one-wayness）——仍有可能证明 $E_"OAEP"$ 的安全性。回顾在定义单向函数的游戏中，对手被给予 $upright("pk")$ 和 $y arrow.r F(upright("pk"), x)$，其中 $upright("pk")$ 任意、$x$ 是 $X$ 中的随机元素，并被要求求出 $x$。在定义部分单向函数的游戏中，对手被给予 $upright("pk")$ 和 $y$，但只被要求求出，比如说，$x$ 的某些比特。如果没有有效对手能够完成哪怕这个更简单的任务，我们就说 $T$ 是部分单向的。更一般地，对手不是被要求求出 $x$ 的某些比特，而是被要求求出 $x$ 的某个特定函数 $f$ 的值。下面的游戏刻画了这一点。

#game("12.7", title: "部分单向陷门函数方案" )[
对于定义在 $(X, Y)$ 上的给定陷门函数方案 $T = (G, F, I)$、给定的有效可计算函数 $f : X arrow.r Z$ 以及给定的对手 $cal(A)$，攻击游戏运行如下：

- 挑战者计算
$
$ (pk, sk) arrow.r_R G(), quad $
$ x arrow.r X, quad $
$ y arrow.r F(pk, x) $
$
并将 $(upright("pk"), y)$ 发送给对手。
- 对手输出 $hat(z) in Z$。

我们将对手的优势记为 $upright(upright("POWadv"))[cal(A), T, f]$，定义为 $hat(z) = f(x)$ 的概率。
]

#defn("12.9")[
我们称定义在 $(X, Y)$ 上的陷门函数方案 $T$ 关于 $f : X arrow.r Z$ 是部分单向的，如果对于所有有效对手 $cal(A)$，量 $upright(upright("POWadv"))[cal(A), T, f]$ 都是可忽略不计的。
]

显然，部分单向陷门函数也是单向陷门函数：如果对手能够恢复 $x$，它也能恢复 $f(x)$。因此，假设陷门函数是部分单向的，其强度至少不低于假设陷门函数是单向的。

下面的定理归功于 Fujisaki、Okamoto、Pointcheval 和 Stern，它表明假设 $T$ 是部分单向的，则 $E_"OAEP"$ 在随机预言机模型下是 CCA 安全的。证明可在他们的论文 [66] 中找到。

#thm("12.13")[
设 $t$、$h$、$X$、$H$ 和 $W$ 如 OAEP 构造中所述。假设 $H$ 和 $W$ 被建模为随机预言机。设 $T = (G, F, I)$ 是定义在 $(X, Y)$ 上的陷门函数。设 $f : X arrow.r {0,1}^(t-h-8)$ 是返回其输入最右边 $(t - h - 8)$ 比特的函数。如果 $T$ 关于 $f$ 是部分单向的，且 $2^h$ 是超多项式（super-poly）的，则 $E_"OAEP"$ 是 CCA 安全的。
]

有了定理 12.13，问题就变成：RSA 是部分单向函数吗？我们通常假设 RSA 是单向的，但当对手只被要求计算原像的 $(t - h - 8)$ 比特时，它还是部分单向的吗？事实证明，如果 RSA 是单向的，那么它也是部分单向的。更准确地说，假设存在一个有效对手 $cal(A)$，给定 RSA 模数 $n$ 和加密指数 $e$，以及 $y arrow.r x^e in ZZ_n$ 作为输入，能够输出 $x$ 的超过一半的最低有效位。那么就存在一个有效对手 $cal(B)$，它利用 $cal(A)$ 并恢复 $x$ 的所有比特。见练习 12.24。

由于这一美妙的事实，我们得到定理 12.13 的一个推论：仅假设 RSA 是单向函数，RSA-OAEP 在随机预言机模型下就是 CCA 安全的。然而，基于 RSA 单向性证明 RSA-OAEP 的 CCA 安全性时所得到的具体安全界相当差。

== Manger 的时间攻击

RSA-OAEP 的安全实现颇为棘手。假设 OAEP 算法 $U(x, d)$ 的实现方式是：当输入因第 (1) 行的测试而被拒绝时耗时为某个值，而当测试通过时耗时为另一个不同的值。注意，第 (1) 行的拒绝发生在 $x$ 的最高 8 个有效比特不全为零时。现在，再次考虑 Bleichenbacher 对 PKCS1 攻击的场景。对手拥有一个使用服务器 RSA 公钥（模数 $n$、加密指数 $e$）生成的密文 $c$，并想解密 $c$。它可以反复与服务器交互，向其发送 $c arrow.r c dot r^e in ZZ_n$，其中 $r$ 取对手选择的各种值。通过测量服务器响应所需的时间，攻击者可以判断拒绝是否由第 (1) 行引起。因此，攻击者可以得知 $(c)^(1/e)$ 在 $ZZ_n$ 中的最高 8 个有效比特是否全为零。与 Bleichenbacher 攻击一样，这个部分解密预言机足以解密整个 $c$。完整细节见练习 12.21 或 Manger [106]。

=== OAEP+ 与 SAEP+

在上一节中我们看到，假设 RSA 是单向函数，则 RSA-OAEP 是 CCA 安全的。然而，对于其他单向陷门函数，由其导出的方案 $E_"OAEP"$ 可能不是 CCA 安全的。接下来的问题就是：是否存在一种填充方案 $(P, U)$，当它与一般陷门函数相结合时，能在随机预言机模型下给出 CCA 安全的方案？答案是肯定的，

一种能做到这一点的填充方案称为 OAEP+，它是 OAEP [147] 的一个变体。其区别本质上在于：图 12.7 中全零字节组成的块被替换为某个哈希函数 $H$ 计算的值 $H(m, r)$。在解密时，会根据恢复出的 $m$ 和 $r$ 重新计算 $H(m, r)$ 来验证该块。如果在该块中发现的值不正确，则拒绝该密文。

对于 RSA 而言，可以使用一种更简单的 CCA 安全填充方案。这种更简单的填充方案称为 SAEP+，它去掉了图 12.7 中的哈希函数 $H$ 以及 $H$ 左侧对应的异或运算。随机化因子 $r$ 需要比 OAEP 中的更长。具体来说，$r$ 必须略长于模数大小的一半，即略多于 $t/2$ 比特。在随机预言机模型下，假设 RSA 函数是单向的，RSA-SAEP+ 是 CCA 安全的 [28]。它为 RSA 提供了一种简单的替代填充方案。

== 一个有趣的应用：隐私集合求交

这个应用与 CCA 安全关系不大，而是上一章中那个有趣应用（见第 11.6 节）的延续。

Alice 和 Bob 都生病了：他们都得了流感。Alice 有一份她最近接触过的人的名单 $S_a = {u_1, dots.h, u_n} subset.eq "ID"$。类似地，Bob 也有一份他最近接触过的人的名单 $S_b subset.eq "ID"$。他们想找出他们两人都接触过的人的子集，即 $S_a inter S_b$ 中的人，这些人可能是流感的传染源。问题在于，Bob 不想把自己的接触者 $S_b$ 泄露给 Alice，同样，Alice 也不想把自己的接触者 $S_a$ 泄露给 Bob。他们如何计算这个交集？

这个问题称为隐私集合求交（private set intersection）：每一方应当得知 $S_a$ 与 $S_b$ 交集中的元素，但除此之外不应泄露关于这两个集合的任何信息。一种优雅的解决方案使用了一种称为不经意 PRF（oblivious PRF）的机制，我们在第 11.6.3 节中曾讨论过。设 $F$ 是定义在 $(K, "ID", Y)$ 上的安全 PRF，其中 $Y = {0, 1}^b$，比如 $b = 256$。假设 Alice 有某个 $u in "ID"$，而 Bob 有一个随机的 $k in K$。回顾一下，不经意 PRF 求值是 Alice 与 Bob 之间的一个协议，协议结束时 Alice 得知 $y := F(k, u)$，但 Bob 对 $u$ 一无所知，而 Alice 对 $k$ 也没有其他了解。在第 11.6.3 节中，我们看到了一个基于随机预言机模型下“多一次 Diffie-Hellman 假设”的不经意 PRF 的简单构造。

现在，假设 Alice 有 $S_a = {u_1, dots.h, u_n} subset.eq "ID"$，Bob 有 $S_b = {v_1, dots.h, v_m} subset.eq "ID"$。为了计算交集 $S_a inter S_b$，他们决定使用以下协议：

- 第 1 步：Bob 选择 $k arrow.l.r R K$。
- 第 2 步：Alice 和 Bob 运行不经意 PRF 协议 $n$ 次，对 $S_a$ 中的每个元素运行一次。Alice 得知 $hat(u)_i := F(k, u_i)$，$i = 1, dots.h, n$。
- 第 3 步：Bob 对所有 $j = 1, dots.h, m$ 计算 $hat(v)_j := F(k, v_j)$，并把 $hat(v)_1, dots.h, hat(v)_m in Y$ 发送给 Alice。
- 第 4 步：Alice 找出所有满足 $hat(u) := F(k, u)$ 属于 ${hat(v)_1, dots.h, hat(v)_m}$ 的 $u in S_a$。她输出所有这样的 $u$ 组成的集合作为交集 $S_a inter S_b$。

显然，如果 Alice 和 Bob 诚实地遵循该协议，那么协议终止后，Alice 就得知了交集 $S_a inter S_b$。随后 Alice 可以把交集发送给 Bob。每一方的运行时间以及总通信量都与 $|S_a| + |S_b|$ 呈线性关系。

注意，该协议会泄露集合的大小：Bob 得知 $S_a$ 的大小，Alice 得知 $S_b$ 的大小。如有需要，可以通过先用互不相同的未使用的哑元素把集合填充到最大尺寸来防止这种泄露。

我们来看看为什么该协议除了交集和集合大小之外不泄露任何信息。首先，得益于求值协议的不经意性质，Bob 除了 $S_a$ 的大小之外对其一无所知。其次，Alice 除了 $S_b$ 的大小和交集内的元素之外，对 $S_b$ 一无所知。原因在于：对于每个不在交集内的 $v in S_b$，Alice 得知 $hat(v) := F(k, v)$。由于 $F$ 是安全 PRF，而 Alice 对 $k$ 一无所知，这个 $hat(v)$ 与 $Y$ 中一个与 $v$ 无关的随机元素是不可区分的。因此，Alice 对交集中之外的元素 $v in S_b$ 一无所知。

#note[关于安全性的说明。上述协议只有在 Alice 和 Bob 双方都确实遵循协议时才是安全的——这就是所谓的“诚实但好奇”（honest but curious）模型。针对这个问题也存在即使参与方任意恶意仍保持安全的协议，但它们更为复杂。]

== 注记

文献引用待补充。

== 练习

#exer("12.1", title: "乘法 ElGamal 的不安全性" )[证明练习 11.5 中的乘法 ElGamal 不是 upright("CCA") 安全的。你的对手在 $upright("1CCA")$ 攻击游戏中的优势应为 1。]

#exer("12.2", title: "马虎的 CCA" )[设 $E = (G, E, D)$ 是定义在 $(M, C)$ 上的 CCA 安全公钥加密方案，其中 $C := {0, 1}^ell$。考虑定义在 $(M, C)$ 上的加密方案 $E = (G, E, D)$，其中 $C := {0, 1}^(ell+1)$，定义如下：
$ E(upright("pk"), m) := E(upright("pk"), m) thin op 0 $
以及
$ D(upright("sk"), c) := D(upright("sk"), c[0 dots.h ell - 1]). $
也就是说，密文的最后一个比特可以是 0 或 1，但解密算法忽略这个比特。证明 $E$ 不是 CCA 安全的。你的对手在 $upright("1CCA")$ 攻击游戏中的优势应为 1。

讨论：显然，在密文后附加一个比特在实践中并不会损害安全性，然而它却破坏了该方案的 CCA 安全性。这一问题表明，CCA 安全的定义可能过强。另一种称为广义 CCA（generalized CCA，gCCA）的概念弱化了 CCA 安全的定义，使得对密文的简单变换（如 $E$ 中的那种）不会破坏 gCCA 安全性。更正式地，我们假设对于每个密钥对 $(upright("pk"), upright("sk"))$，存在密文上的一个等价关系 $eq$，满足
$ c eq c arrow.r.double D(upright("sk"), c) = D(upright("sk"), c). $
此外，我们假设给定 $upright("pk"), c, c$，容易判断是否 $c eq c$。注意，关系 $eq$ 是特定于具体加密方案的。于是，在攻击游戏 12.1 中，我们要求每个解密询问不与（而不是不等于）之前任何加密询问产生的密文等价。]

#exer("12.3", title: "小子群攻击" )[我们在注记 12.1 中提到，$E_"EG"$ 的解密算法应当验证给定密文 $(v, c)$ 中的元素 $v$ 确实属于群 $G$。本练习说明为什么这一点很重要。假设 $G$ 是 $ZZ_p^*$ 的素数阶 $q$ 子群，其中 $p$ 是素数。我们假设 ICDH 假设对 $G$ 成立。假设解密算法检查 $v in ZZ_p^*$（这通常非常容易做到），但不检查 $v in G$（这可能代价更高）。特别地，解密算法只是计算 $w arrow.l.r v^alpha in ZZ_p^*$，并使用 $v, w, c$ 来解密给定密文。这里，我们把 $alpha$ 视为范围 $[0, q)$ 内的整数，而不是 $ZZ_q$ 中的元素。我们还将 $H$ 视为函数 $H : ZZ_p^* times ZZ_p^* arrow.r K$。

假设 $p - 1$ 可以写成乘积 $p - 1 = q dot t_1 dots.h t_r$，其中 $q, t_1, dots.h, t_r$ 是互不相同的素数，且每个 $t_i$ 都是多项式有界的。证明可以通过选择密文攻击完全恢复私钥。该攻击中解密询问的次数和对手的计算时间都是多项式有界的，其成功概率为 $1 - epsilon$，其中 $epsilon$ 可忽略不计。为简化对手成功概率的分析，你可以把 $H : ZZ_p^* times ZZ_p^* arrow.r K$ 建模为随机预言机，并假设对称密码提供一次性密文完整性。

提示：利用如下事实：对每个 $i = 1, dots.h, t$，你可以高效地找到一个阶为 $t_i$ 的元素 $g_i in ZZ_p^*$。利用这个 $g_i$ 来求出 $alpha mod t_i$。]

#exer("12.4", title: "扩展消息空间" )[继续练习 11.7。证明即使 $E$ 是 CCA 安全的，$E_2$ 也不是 CCA 安全的。为此，你应当假设 $M$ 是非平凡的（即包含至少两个相同长度的消息）。

注：下一练习给出了一种正确扩展 CCA 安全加密方案消息空间的方法。]

#exer("12.5", title: "模块化混合构造" )[本章介绍的所有公钥加密方案都可以看作练习 11.9 中引入的一般混合构造的特例。考虑定义在 $(K, C_"kem")$ 上的 KEM $E_"kem" = (G, E_"kem", D_"kem")$。我们通过一个在挑战者与对手 $A$ 之间进行的攻击游戏来定义 $E_"kem"$ 的 $upright("1CCA")$ 安全性，如下。在实验 $b$（$b = 0, 1$）中，挑战者首先计算
$ (upright("pk"), upright("sk")) arrow.l.r R G(), quad (k_0, c_"kem") arrow.l.r R E_"kem"(upright("pk")), quad k_1 arrow.l.r R K, $
并把 $(k_b, c_"kem")$ 发送给 $A$。接下来，对手向挑战者提交一系列解密询问。每个询问形如 $hat(c)_"kem" in C_"kem"$，约束条件是 $hat(c)_"kem" eq.not c_"kem"$，挑战者以 $D_"kem"(upright("sk"), hat(c)_"kem")$ 回应。最后，$A$ 输出 $hat(b) in {0, 1}$。照例，若 $W_b$ 是 $A$ 在实验 $b$ 中输出 1 的事件，我们把 $A$ 关于 $E_"kem"$ 的优势定义为 $upright("1CCAadv")[A, E_"kem"] := |Pr[W_0] - Pr[W_1]|$，如果该优势对所有有效对手都可忽略不计，则称 $E_"kem"$ 是 $upright("1CCA")$ 安全的。

若 $E_s$ 是定义在 $(K, M, C)$ 上的对称密码，则如练习 11.9 那样，我们也考虑由 $E_"kem"$ 和 $E_s$ 构造出的混合公钥加密方案 $E = (G, E, D)$，定义在 $(M, C_"kem" times C)$ 上。

+ 证明 $E$ 是 CCA 安全的，假设 $E_"kem"$ 和 $E_s$ 都是 $upright("1CCA")$ 安全的。你应当证明一个具体安全界，即对每个攻击 $E$ 的对手 $A$，存在对手 $B$ 和 $B_s$（它们是 $A$ 的初等包装），使得
#eqn("12.1")[$ upright("1CCAadv")[A, E] lt.eq 2 dot upright("1CCAadv")[B, E_"kem"] + upright("1CCAadv")[B_s, E_s]. $]

讨论：利用这一结果，可以任意扩展任何 CCA 安全加密方案的消息空间，只要其消息空间已经大到足以容纳一个 $upright("1CCA")$ 安全对称密码的密钥空间。例如在实践中，128 比特的消息空间就足够了。有趣的是，即使从一个针对 1 比特消息的 CCA 安全方案出发，也可以任意扩展消息空间 [118, 89]。

+ 描述对应于第 12.3 节中 $E_"TDF"$ 的 KEM，并证明它是 $upright("1CCA")$ 安全的（在随机预言机模型下，假设 $T$ 在给定像预言机时是单向的）。

+ 描述对应于第 12.4 节中 $E_"EG"$ 的 KEM，并证明它是 $upright("1CCA")$ 安全的（在随机预言机模型下，在 $G$ 的 ICDH 假设下）。

+ 描述对应于第 12.5 节中 $E_"CS"$ 的 KEM，并证明它是 $upright("1CCA")$ 安全的（假设 DDH 成立、$H$ 是安全 KDF、$H$ 是抗碰撞的）。

+ 给出例子说明：如果 $E_"kem"$ 和 $E_s$ 中一个是 $upright("1CCA")$ 安全的，而另一个只是语义安全的，那么 $E$ 未必是 CCA 安全的。

+ 设 $E_a$ 是一个公钥加密方案。考虑按练习 11.9 第 (e) 部分由 $E_a$ 构造出的 KEM $E_"kem"$。证明：假设 $E_a$ 是 $upright("1CCA")$ 安全的，则 $E_"kem"$ 是 $upright("1CCA")$ 安全的。

+ 假设 $E_"kem"$ 是一个 $upright("1CCA")$ 安全的 KEM。假设 $E_s$ 是一个 $upright("1CCA")$ 安全的 AD 密码（见第 9.6 节）。假设我们修改练习 11.9 中的混合公钥加密方案 $E$，使其支持关联数据，其中关联数据被直接传递给对称 AD 密码。证明所得方案是一个 $upright("1CCA")$ 安全的 AD 公钥加密方案。]

#exer("12.6", title: "多密钥 CCA 安全" )[把公钥加密方案的 CCA 安全定义推广到多密钥情形。在这个攻击游戏中，对手可以在许多公钥下获得许多消息的加密，并且可以针对其中任意密钥进行解密询问。证明 $upright("1CCA")$ 安全性蕴含多密钥 CCA 安全性。你应当证明安全性按 $Q_k Q_e$ 线性退化，其中 $Q_k$ 是密钥数量的界，$Q_e$ 是每个密钥加密询问数量的界。也就是说，任何破坏方案多密钥 CCA 安全性的对手 $A$ 的优势至多为 $Q_k Q_e dot epsilon$，其中 $epsilon$ 是破坏该方案 $upright("1CCA")$ 安全性的对手 $B$（它是 $A$ 的初等包装）的优势。]

#exer("12.7", title: "ElGamal 的多密钥 CCA 安全" )[考虑对第 12.4 节中给出并分析的公钥加密方案 $E_"EG"$ 的一个轻微修改。这个新方案记为 $x_"EG"$，与 $E_"EG"$ 完全相同，只是把对称密钥的导出方式从 $k = H(v, w)$ 改为 $k = H(u, v, w)$。考虑 $x_"EG"$ 在练习 12.6 中讨论的多密钥 CCA 攻击游戏中的安全性。在该攻击游戏中，假设 $Q_"te"$ 是加密总次数的界——显然 $Q_"te"$ 至多为 $Q_k Q_e$，但可能更小。设 $A$ 是攻击 $x_"EG"$ 多密钥 CCA 安全性的对手。证明 $A$ 的优势至多为
$ 2 epsilon_"icdh" + Q_"te" dot epsilon_s, $
其中 $epsilon_"icdh"$ 是攻击 $G$ 的 ICDH 对手 $B$ 的优势，$epsilon_s$ 是攻击 $E_s$ 的 $upright("1CCA")$ 对手 $B_s$ 的优势（$B$ 和 $B_s$ 都是 $A$ 的初等包装）。

提示：利用 CDH 的随机自归约（见练习 10.5）。]

#exer("12.8", title: "带可验证密文的 Fujisaki-Okamoto 变换" )[考虑 12.6 节介绍的 Fujisaki-Okamoto 变换。假设非对称密码 $E_a$ 具有可验证密文（verifiable ciphertexts），即存在一个有效算法，给定公钥 $upright("pk")$ 以及 $x in X$ 和 $y in Y$，能够判定 $y$ 是否是 $x$ 在 $upright("pk")$ 下的加密。在此假设下，将安全界 (12.32) 改进为

$ ("IOW")_("ro")upright("adv")[A, T_"FO"] <= Q_"io" dot epsilon + "OW"upright("adv")[B, E_a]. $

注意，该界不随 $Q_"ro"$ 的增大而退化。]

#exer("12.9")[证明任何具有超多项式大小消息空间的语义安全公钥加密方案都是单向的（如定义 12.5 所述）。]

#exer("12.10", title: "任何密码都可以变得不可预测" )[设 $(G_a, E_a, D_a)$ 是一个公钥加密方案，其消息空间为 $X$，密文空间为 $Y$，随机数空间为 $R$。设 $S$ 是某个超多项式大小的有限集合。考虑加密方案 $(G_a, E_a, D_a)$，其消息空间为 $X$，密文空间为 $Y times S$，随机数空间为 $R times S$，其中 $E_a(upright("pk"), x; (r, s)) := (E_a(upright("pk"), x; r), s)$ 且 $D_a(upright("sk"), (y, s)) := D_a(upright("sk"), y)$。证明 $(G_a, E_a, D_a)$ 是不可预测的（如定义 12.6 所述）。再证明：若 $(G_a, E_a, D_a)$ 是单向的（如定义 12.5 所述），则 $(G_a, E_a, D_a)$ 也是单向的。]

#exer("12.11", title: "带语义安全加密的 Fujisaki-Okamoto 变换" )[考虑 12.6 节介绍的 Fujisaki-Okamoto 变换。假设非对称密码 $E_a$ 是语义安全的。在此假设下，将安全界 (12.32) 改进为

$ ("IOW")_("ro")upright("adv")[A, T_"FO"] <= Q_"io" dot epsilon + "SS"upright("adv")[B, E_a] + Q_"ro" / |X|. $

]

#exer("12.12", title: "Fujisaki-Okamoto 更一般版本的分析" )[本练习对 Fujisaki-Okamoto 变换的一个略微更一般的版本进行分析，其中我们允许值 $x in X$ 从 $X$ 上的某个任意分布 $P$ 中选取。我们假设存在一个有效的概率算法，按照 $P$ 采样 $X$ 中的元素。

+ 假设在攻击游戏 12.2 中，值 $x in X$ 按照 $P$ 采样。证明定理 12.2 仍然成立。
+ 假设在攻击游戏 12.6 中，值 $x in X$ 按照 $P$ 采样。证明定理 12.10 仍然成立。]

#exer("12.13", title: "$E^(\"EG\")_(\"FO\")$ 的子群成员性检查" )[本练习为注记 12.4 中的论断提供依据。考虑使用由 $g in G$ 生成的素数阶 $q$ 群 $G$ 上的乘法 ElGamal 加密方案对 Fujisaki-Okamoto 变换的具体实例化 $E^("EG")_("FO")$。设 $G$ 是某个更大群 $G$ 的子群。例如，可能有 $G = upright("bb")(Z)_p^*$。关键在于，检查 $G$ 中的成员性可能比检查 $G$ 中的成员性便宜得多。现在考虑乘法 ElGamal 加密方案的一个变体，其明文空间为 $G$，密文空间为 $G times G$。

+ 证明：若明文 $x$ 在 $G$ 上均匀采样，则该 ElGamal 变体在 CDH 假设下是单向的，这里使用前一练习 (b) 部分讨论的广义单向性概念（使用 $G$ 上的均匀分布，而不是整个明文空间 $G$ 上的均匀分布）。
+ 证明该 ElGamal 变体仍然是 $1/q$-不可预测的。
+ 利用前一练习的 (b) 部分，证明：若用该 ElGamal 变体实例化 Fujisaki-Okamoto 变换，则定理 12.12 仍然成立。

讨论：本练习表明，$E^("EG")_("FO")$ 的解密应当检查 $v$ 和 $y$ 是否属于 $G$，但无需显式检查它们是否属于 $G subset.eq G$。如练习 15.1 所讨论的，检查 $v$ 和 $y$ 是否属于 $G$ 至关重要，否则 CCA 攻击可能导致密钥泄露。]

#exer("12.14", title: "无像预言机的 $E_\"TDF\"$ 分析" )[定理 12.2 表明，假设陷门函数方案 $T$ 在可访问像预言机的条件下是单向的，且 $E_s$ 是 1CCA 安全的，则 $E_"TDF"$ 是 CCA 安全的。实际上，可以仅假设 $T$ 是单向的（即不假设它在可访问像预言机的条件下是单向的）来证明 $E_"TDF"$ 的安全性，前提是 $E_s$ 是 1AE 安全的（见 9.1.1 节）。注意，我们对 $E_s$ 作了略强的假设（1AE 而非 1CCA），但对 $T$ 的假设更弱。证明如下命题：若 $H : X arrow.r K$ 被建模为随机预言机，$T$ 是单向的，且 $E_s$ 是 1AE 安全的，则 $E_"TDF"$ 是 CCA 安全的。

提示：证明类似于定理 12.2 的证明。设 $(hat(y), hat(c))$ 是对手的一个解密询问，其中 $hat(y) eq.not y$。若 $E_s$ 提供密文完整性，则在检验 $hat(y)$ 是否属于 $F(upright("pk"), dot)$ 的像时，我们可以改为检验对手是否曾在 $hat(y)$ 的某个原像 $hat(x)$ 处询问过随机预言机。若没有，我们就可以安全地拒绝该密文——密文完整性意味着，原始解密算法本来也会以压倒性的概率拒绝该密文。

讨论：本练习中的分析要求：当一个密文 $(y, c)$ 解密失败时，对手不能得知失败的原因。特别地，对手不得得知解密失败是因为 $y$ 的求逆失败，还是因为 $c$ 的对称解密失败。这意味着，例如，若两种情形下的解密时间不同，且对手能够检测到这种差异，则本练习中的分析不再适用。相比之下，定理 12.2 中的分析不受这种侧信道泄露的影响：对手被给予像预言机，可以自行确定解密失败的原因。就此而言，定理 12.2 的分析对侧信道攻击更为鲁棒，是思考该系统的更可取方式。]

#exer("12.15", title: "对像询问的免疫" )[设 $(G, F, I)$ 是定义在 $(X, Y)$ 上的陷门函数方案。设 $U : X arrow.r R$ 是一个哈希函数。考虑定义在 $(X, Y times R)$ 上的陷门函数方案 $(G, F, I)$，其中 $F(upright("pk"), x) := (F(upright("pk"), x), U(x))$ 且 $I(upright("sk"), (y, r)) := I(upright("sk"), y)$。证明：若 $U$ 被建模为随机预言机，$(G, F, I)$ 是单向的，且 $|R|$ 是超多项式的，则 $(G, F, I)$ 在给定像预言机的条件下是单向的。]

#exer("12.16", title: "一个错误的 CPA 到 CCA 变换" )[考虑如下将 CPA 安全方案变换为 CCA 安全方案的尝试。设 $(G, E, D)$ 是定义在 $(K times M, C)$ 上的 CPA 安全加密方案，设 $(S, V)$ 是密钥空间为 $K$ 的安全 MAC。我们构造一个新的加密方案 $(G, E, D)$，其消息空间为 $M$，如下所示：

$ E(upright("pk"), m) := cases(
  k arrow.l^R K, quad c arrow.l^R E(upright("pk"), (k, m)), quad t arrow.l^R S(k, c), quad "输出" (c, t)
) $

$ D(upright("sk"), (c, t)) := cases(
  (k, m) arrow.l D(upright("sk"), c), quad "若" V(k, c, t) = "accept" "则输出" m, quad "否则输出" "reject"
) $

人们可能期望该方案是 CCA 安全的，因为对密文 $(c, t)$ 的任何改动都会使 MAC 标签 $t$ 失效。证明这是错误的。也就是说，给出一个 CPA 安全的加密方案 $(G, E, D)$，使得 $(G, E, D)$ 不是 CCA 安全的（对于 MAC 的任意选择）。]

#exer("12.17", title: "带关联数据的公钥加密" )[在 12.7 节中我们定义了带关联数据的公钥加密。我们曾提到，本章中的 CCA 安全方案可以通过将其使用的对称密码替换为 AD 对称密码，改造成带关联数据的公钥加密方案。这里我们给出另一种方法。

+ 考虑 12.3 节中的方案 $E_"TDF"$。假设我们在加密和解密算法中增加一个额外输入 $d$，表示关联数据，并且在两个算法中都按 $k arrow.l H(x, d)$ 而非 $k arrow.l H(x)$ 计算 $k$。证明：在分析 $E_"TDF"$ 时所用的相同假设下，这个修改后的方案是带关联数据的 CCA 安全方案。
+ 考虑 12.4 节中的方案 $E^"EG"$。假设我们在加密和解密算法中增加一个额外输入 $d$，表示关联数据，并且在两个算法中都按 $k arrow.l H(v, w, d)$ 而非 $k arrow.l H(v, w)$ 计算 $k$。证明：在分析 $E^"EG"$ 时所用的相同假设下，这个修改后的方案是带关联数据的 CCA 安全方案。
+ 考虑 12.5 节中的方案 $E^"CS"$。假设我们在加密和解密算法中增加一个额外输入 $d$，表示关联数据，并且在两个算法中都按 $rho arrow.l H(v, w, d)$ 而非 $rho arrow.l H(v, w)$ 计算 $rho$。证明：在分析 $E^"CS"$ 时所用的相同假设下，这个修改后的方案是带关联数据的 CCA 安全方案。]

#exer("12.18", title: "带关联数据的 KEM" )[练习 12.5 引入了 CCA 安全密钥封装机制（KEM）的概念。我们也可以考虑带关联数据的 KEM（AD KEM），使加密和解密都以关联数据 $d$ 作为输入。由于输入 $d$ 可能由对手选取，我们必须修改练习 12.5 中的攻击游戏：对手首先获得 $upright("pk")$，然后进行一系列解密询问，接着进行一次加密询问，再进行一系列额外的解密询问。在加密询问中，对手提供 $d$，挑战者计算 $(k_0, c^"kem") arrow.l^R E^"kem"(upright("pk"), d)$ 和 $k_1 arrow.l^R K$，并将 $(k_0, c^"kem")$ 或 $(k_1, c^"kem")$ 之一发送给对手。解密询问的工作方式与练习 12.5 中相同，只是对手同时选择关联数据 $hat(d)$ 和密文 $hat(c)^"kem"$，并附加限制：在加密询问之后，$(hat(c)^"kem", hat(d)) eq.not (c^"kem", d)$。

+ 补全上述攻击游戏的细节，给出 1CCA 安全 AD KEM 的形式化定义。
+ 假设 $E_a$ 是 1CCA 安全的 AD KEM。假设 $E_s$ 是 1CCA 安全的密码。假设我们修改练习 12.5 中的混合公钥加密方案 $E$，使其支持关联数据，其中关联数据被直接传递给 AD KEM。证明所得方案是 1CCA 安全的 AD 公钥加密方案。
+ 描述对应于前一练习 (a) 部分构造的 AD KEM，并证明它是 1CCA 安全的。
+ 描述对应于前一练习 (b) 部分构造的 AD KEM，并证明它是 1CCA 安全的。
+ 描述对应于前一练习 (c) 部分构造的 AD KEM，并证明它是 1CCA 安全的。]

#exer("12.19", title: "仅 AD 的 CCA 安全" )[考虑 12.7.1 节讨论的仅 AD 的 CCA 安全概念。

+ 假设在上一练习中，我们修改攻击游戏，使解密询问的限制变为 $hat(d) eq.not d$（而不是 $(hat(c)^"kem", hat(d)) eq.not (c^"kem", d)$）。这就定义了仅 AD 的 1CCA 安全 KEM 的概念。（显然，任何 CCA 安全的 AD KEM 也是仅 AD 的 CCA 安全的。）

  假设 $E_a$ 是仅 AD 的 1CCA 安全 AD KEM。假设 $E_s$ 是语义安全的密码。假设我们修改练习 12.5 中的混合公钥加密方案 $E$，使其支持关联数据，其中关联数据被直接传递给 AD KEM。证明所得方案是仅 AD 的 1CCA 安全的。

  讨论：与上一练习的 (b) 部分相比，我们可以使用语义安全的对称密码，而不是 1CCA 安全的密码，从而得到一个更简单、密文更紧凑的方案。
+ 与练习 12.4 相对照，证明：若 $E$ 是仅 AD 的 CCA 安全的，则 $E_2$ 也是仅 AD 的 CCA 安全的。]

#exer("12.20", title: "一个仅 AD 的 CCA 安全方案" )[本练习探讨一个特定的仅 AD 的 CCA 安全方案 $E^"GS"$，它具有一些日后会证明有用的良好性质。该方案使用以下组件：

- 由 $g in G$ 生成的素数阶 $q$ 循环群 $G$；
- 定义在 $(K, M, C)$ 上的对称密码 $E_s = (E_s, D_s)$；
- 哈希函数 $H_K : G times G arrow.r K$；
- 哈希函数 $H_G : G times D arrow.r G$；
- 一个有效算法 $"ODDH"$，其输入为 $(g^alpha, g^beta, g^gamma)$，若 $gamma = alpha beta$ 则输出 accept，否则输出 reject。

加密方案 $E^"GS" = (G, E, D)$ 的消息空间为 $M$，关联数据空间为 $D$，定义如下：

- 密钥生成算法运行如下：

#boxed[
$ G() := cases(
  alpha in upright("bb")(Z)_q, quad u arrow.l g^alpha, quad "输出" (upright("pk"), upright("sk")) arrow.l (u, alpha)
) $
]

- 加密算法运行如下：

#boxed[
$ E(upright("pk") := u, m, d) := cases(
  beta arrow.l^R upright("bb")(Z)_q, quad v arrow.l g^beta, quad w arrow.l u^beta, quad k arrow.l H(v, w), quad c arrow.l^R E_s(k, m),
  u arrow.l H_G(v, d), quad w arrow.l u^beta, quad "输出" (v, c, w)
) $
]

- 解密算法运行如下：

#boxed[
$ D(upright("sk") := alpha, (v, c, w), d) := cases(
  u := H_G(v, d),
  "若" "ODDH"(u, v, w) = "reject" "则输出" "reject",
  "否则" w arrow.l v^alpha, quad k arrow.l H(v, w), quad m arrow.l D_s(k, c), quad "输出" m
) $
]

你的任务是证明：在 $G$ 的 CDH 假设下，假设 $E_s$ 是语义安全的，并将 $H_K$ 和 $H_G$ 建模为随机预言机，$E^"GS"$ 是仅 AD 的 CCA 安全的。你应当证明：即使在处理解密询问 $((hat(v), hat(c), hat(w)), hat(d))$ 时，对手获得的不只是 $hat(m)$，还有 $hat(w) := hat(v)^alpha$（由它当然可以计算出 $hat(m)$），上述结论仍然成立。特别地，证明任何对手 $A$ 在这个强化的仅 AD 的 CCA 攻击游戏中的优势以

$ 2 dot "CDH"upright("adv")[B^"cdh", G] + Q_e dot "SS"upright("adv")[B_s, E_s], $

为界，其中 $Q_e$ 是 $A$ 所做加密询问次数的界，而 $B^"cdh"$ 和 $B_s$ 是围绕 $A$ 的初等包装器。

提示：设 $(u^*, v^*)$ 是 $G times G$ 中的一个随机对。令公钥 $u := u^*$。对于对手显式地向 $H_G$ 发起的随机预言机询问 $(hat(v), hat(d))$，用随机生成的 $rho in upright("bb")(Z)_q$ 以 $hat(u) := u g^rho$ 作答。对于加密询问，用随机生成的 $sigma in upright("bb")(Z)_q$ 将随机预言机 $H_G$ 在输入 $(v, d)$ 处设为 $u := g^sigma$，并用随机生成的 $tau in upright("bb")(Z)_q$ 令 $v := v^* g^tau$。这样，你可以在不知道私钥的情况下处理所有解密询问，在不知道 $log_g v$ 的情况下处理所有加密询问，并确保对手无法得知任何关于被加密消息的信息，除非他能求解 CDH 问题的实例 $(u^*, v^*)$（这可以通过检查对手对随机预言机 $H_K$ 的询问来发现），或者打破 $E_s$ 的语义安全性。

讨论：该方案与 $E^"EG"$ 相同，只是加密算法在密文中额外放置了群元素 $w$，并且解密算法额外执行了检验 $"ODDH"(u, v, w) = "reject"$。正如我们将在 22.3.3 节看到的，该方案具有良好的性质，便于构建一个简单而安全的门限解密方案，其中解密密钥从不存储在单一位置，解密通过分布式计算完成。显然，对算法 $"ODDH"$ 的需求限制了该加密方案的适用范围。我们将在第 15 章看到如何在某些设置下高效实现 $"ODDH"$。我们还将在第 20 章看到如何完全消除对算法 $"ODDH"$ 的需求（见练习 20.19）。]

#exer("12.21", title: "Baby Bleichenbacher 攻击" )[考虑一个 RSA 公钥 $(n, e)$，其中 $n$ 是 RSA 模数，$e$ 是加密指数。对于 $x in upright("bb")(Z)_n$，考虑如下定义的谓词 $P_x : upright("bb")(Z)_n arrow.r {0, 1}$：

$ P_x(r) := cases(
  y arrow.l x dot r in upright("bb")(Z)_n, quad "将" y "视为区间" [0, n) "内的整数",
  "若" y > n/2 "则输出" 1, quad "否则输出" 0
) $

+ 证明：通过在大约 $log_2 n$ 个点上查询谓词 $P_x$，可以得知 $x$ 的值。
+ 假设攻击者获得了一个 RSA 公钥和一个元素 $c in upright("bb")(Z)_n$。它想计算 $c$ 在 $upright("bb")(Z)_n$ 中的 $e$ 次方根。为此，攻击者可以查询一个预言机，其输入为 $z in upright("bb")(Z)$，当 $[z^(1/e) mod n] > n/2$ 时输出 1，否则输出 0。这里 $[z^(1/e) mod n]$ 是区间 $[0, n)$ 内满足 $w^e equiv z mod n$ 的整数 $w$。利用 (a) 部分证明对手如何恢复 $c$ 的 $e$ 次方根。]

#exer("12.22", title: "OAEP 对任意陷门函数都是 CPA 安全的" )[设 $T = (G, F, I)$ 是定义在 $(X, Y)$ 上的陷门函数，其中 $X = {0^8} times {0, 1}^(t-8)$。考虑图 12.7 中的 OAEP 填充方案（省略关联数据输入 $d$），并设 $E^"OAEP"$ 是将 $T$ 与 OAEP 耦合（如 (12.41) 所示）得到的公钥加密方案。证明 $E^"OAEP"$ 在随机预言机模型中是 CPA 安全的。]

#exer("12.23", title: "OAEP 的 CCA 安全性反例" )[设 $T_0 = (G, F_0, I_0)$ 是定义在 $R := {0, 1}^h$ 上的单向陷门置换。假设 $T_0$ 在下述意义上是异或同态的：存在一个有效算法 $C$，使得对于 $G$ 输出的所有 $upright("pk")$ 以及所有 $r, Delta in R$，有 $C(F_0(upright("pk"), r)) = F_0(upright("pk"), r plus Delta)$。接下来，若 $t > 2h + 16$，令 $T = (G, F, I)$ 是定义在 ${0^8} times {0, 1}^(t-8)$ 上的陷门置换，如下所示：

$ F(upright("pk"), (0^0 \| r \| z)) = 0^0 \| F_0(upright("pk"), r) \| z. $

注意，从 $F(upright("pk"), (0^0 \| r \| z))$ 容易恢复 $z$，但不能恢复整个原像。考虑将此 $T$ 与 OAEP 耦合（如 (12.41) 所示）得到的公钥加密方案 $E^"OAEP"$。给出对该方案的一个 CCA 攻击，使其在 CCA 游戏中以优势 1 获胜。你的攻击表明，对于某些单向陷门函数，方案 $E^"OAEP"$ 可能不是 CCA 安全的。]

#exer("12.24", title: "RSA 是部分单向的" )[考虑一个 RSA 公钥 $(n, e)$，其中 $n$ 是 RSA 模数，$e$ 是加密指数。假设 $n$ 是一个 $t$ 比特整数且 $t$ 为偶数，并设 $T$ 是一个略小于 $2^(t/2)$ 的整数。设 $x$ 是区间 $[0, n)$ 内的一个随机整数，$y := (x^e mod n) in upright("bb")(Z)_n$。假设 $A$ 是一个算法，满足

$ "Pr" [A(n, e, y) = z "且" 0 <= x - z^T < T] > epsilon. $

整数 $z^T$ 与 $x$ 如此接近这一事实意味着 $z$ 泄露了 $x$ 的一半最高有效位。因此，$A$ 是针对最高有效位的 RSA 部分单向对手。

+ 构造一个算法 $B$，其输入为 $(n, e, y)$，并以概率 $epsilon^2$ 输出 $x$。为此，你应当确定参数 $T$ 的一个更精确的值。

  提示：算法 $B$ 的工作方式是：选取随机 $r in upright("bb")(Z)_n$，运行 $z_0 arrow.l A(n, e, y)$ 和 $z_1 arrow.l A(n, e, y dot r^e)$。若 $A$ 两次都输出有效的 $z_0$ 和 $z_1$——该事件以概率 $epsilon^2$ 发生（请解释原因）——则

  $ x equiv z_0^T + Delta_0 (mod n) quad quad x dot r equiv z_1^T + Delta_1 (mod n) $

  其中 $0 <= Delta_0, Delta_1 < T$。给出一个有效算法，给定这样的 $r, z_0, z_1$，以较高的概率输出 $x, Delta_0, Delta_1$。你的算法 $B$ 应当利用一个在二维格中寻找最短向量的算法（例如参见 [153]）。如果遇到困难，参见 [66]。

  讨论：这一结果表明，若 RSA 是单向的，则对手甚至无法计算原像的最高有效位。
+ 证明：若算法 $A$ 输出 $x$ 的超过一半的最低有效位，则类似的结果也成立。]

#exer("12.25", title: "简化的 Cramer-Shoup 解密" )[考虑 Cramer-Shoup 加密方案（见 12.5 节）的如下简化版本 $E^"SCS"$：

- 密钥生成算法运行如下：

#boxed[
$ G() := cases(
  alpha, delta, delta_1, delta_2 arrow.l^R upright("bb")(Z)_q, quad u arrow.l g^alpha, quad h arrow.l g^delta, quad h_1 arrow.l g^delta_1, quad h_2 arrow.l g^delta_2,
  upright("pk") arrow.l (u, h, h_1, h_2), quad upright("sk") arrow.l (alpha, delta, delta_1, delta_2), quad "输出" (upright("pk"), upright("sk"))
) $
]

- 对于给定的私钥 $upright("sk") = (alpha, delta, delta_1, delta_2) in upright("bb")(Z)_q^4$ 和密文 $(v, w, z, c) in G^3 times C$，解密算法运行如下：

#boxed[
$ D(upright("sk"), (v, w, z, c)) := cases(
  rho arrow.l H(v, w),
  "若" v^alpha = w "且" v^(delta_1 + rho delta_2) = z "则" z arrow.l v^delta, quad k arrow.l H(v, z), quad m arrow.l D_s(k, c),
  "否则" m arrow.l "reject", quad "输出" m
) $
]

加密与 $E^"CS"$ 中相同。

证明：对于每个至多进行 $Q_d$ 次解密询问的对手 $A$，有

$ abs(1"CCA"upright("adv")[A, E^"CS"] - 1"CCA"upright("adv")[A, E^"SCS"]) <= 2Q_d/q. $

由此得出结论：在与定理 12.9 相同的假设下，$E^"SCS"$ 是 CCA 安全的。]

#exer("12.26", title: "投影哈希函数的更强性质" )[我们可以强化攻击游戏 12.4 和 12.5，允许对手自适应地选择值 $(v, w)$（以及 $rho$）。

+ 考虑攻击游戏 12.4 的一个变体：对手首先向挑战者提交 $u in G$（这定义了 $L_u$），获得辅助信息 $h$；然后对手进行若干次求值询问；在某个时刻，对手向挑战者提交 $(v, w) in G^2 \\ L_u$，获得 $z_b$；最后，对手继续进行求值询问，并像通常那样输出一个比特。证明引理 12.6 对该变体仍然成立。
+ 考虑攻击游戏 12.5 的一个变体：对手首先向挑战者提交 $u in G$（这定义了 $L_u$），获得辅助信息 $(h_1, h_2)$；然后对手进行若干次求值询问；在某个时刻，对手向挑战者提交 $(v, w) in G^2 \\ L_u$ 和 $rho in upright("bb")(Z)_q$，获得 $z$；最后，对手继续进行求值询问，并像通常那样输出一个元组列表。证明引理 12.8 对该变体仍然成立。]

#exer("12.27", title: "乘法 Cramer-Shoup 加密" )[考虑 Cramer-Shoup 加密方案（见 12.5 节）的如下乘法版本，它支持来自集合 $D$ 的关联数据（见 12.7 节）。设 $G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。设 $H : G^3 times D arrow.r upright("bb")(Z)_q$ 是一个哈希函数。加密方案 $E^"MCS" = (G, E, D)$ 定义在 $(G, D, G^4)$ 上，如下所示。密钥生成与 $E^"CS"$ 中完全相同。对于给定的公钥 $upright("pk") = (u, h, h_1, h_2) in G^4$、消息 $m in G$ 和关联数据 $d in D$，加密算法运行如下：

#boxed[
$ E(upright("pk"), m, d) := cases(
  beta arrow.l^R upright("bb")(Z)_q, quad v arrow.l g^beta, quad w arrow.l u^beta, quad e arrow.l h^beta dot m,
  rho arrow.l H(v, w, e, d), quad z arrow.l (h_1 h_2^rho)^beta, quad "输出" (v, w, e, z)
) $
]

对于给定的私钥 $upright("sk") = (sigma, tau, sigma_1, tau_1, sigma_2, tau_2) in upright("bb")(Z)_q^6$、密文 $(v, w, e, z) in G^4$ 和关联数据 $d in D$，解密算法运行如下：

#boxed[
$ D(upright("sk"), (v, w, e, z, d)) := cases(
  rho arrow.l H(v, w, e, d),
  "若" v^(sigma_1 + rho sigma_2) w^(tau_1 + rho tau_2) = z "则输出" e/(v^sigma w^tau),
  "否则输出" "reject"
) $
]

证明：只要 $H$ 是抗碰撞的且 $G$ 满足 DDH 假设，$E^"MCS"$ 就是 CCA 安全的。

提示：上一练习的 (b) 部分可能有帮助。

注：该方案可以按照练习 12.25 中讨论的思路进行简化而不牺牲安全性，其中私钥为 $(alpha, delta, delta_1, delta_2) in upright("bb")(Z)_q^4$，$h = g^delta$，$h_1 = g^delta_1$，$h_2 = g^delta_2$，解密算法检验 $v^alpha = w$ 且 $v^(delta_1 + rho delta_2) = z$，若成立则输出 $e/v^delta$。]

#exer("12.28", title: "非自适应 CCA 安全与 Cramer-Shoup lite" )[我们可以定义一个较弱的 CCA 安全概念，对应于 CCA 攻击游戏的一个变体，其中对手必须在进行任何加密询问之前完成所有解密询问。此外，正如普通 CCA 安全那样，只需假设对手仅进行一次加密询问即可。我们把相应的安全概念称为非自适应 1CCA 安全。

现在考虑上一练习中加密方案的如下简化版本。同样，$G$ 是由 $g in G$ 生成的素数阶 $q$ 循环群。加密方案 $E^"MCSL" = (G, E, D)$ 定义在 $(G, G^4)$ 上，如下所示。密钥生成算法运行如下：

#boxed[
$ G() := cases(
  alpha arrow.l^R upright("bb")(Z)_q, quad u arrow.l g^alpha,
  "for" i = 0, 1: quad sigma_i, tau_i arrow.l^R upright("bb")(Z)_q, quad h_i arrow.l g^sigma_i u^tau_i,
  upright("pk") arrow.l (u, h_0, h_1), quad upright("sk") arrow.l (sigma_0, tau_0, sigma_1, tau_1), quad "输出" (upright("pk"), upright("sk"))
) $
]

对于给定的公钥 $upright("pk") = (u, h_0, h_1) in G^3$ 和消息 $m in G$，加密算法运行如下：

#boxed[
$ E(upright("pk"), m) := cases(
  beta arrow.l^R upright("bb")(Z)_q, quad v arrow.l g^beta, quad w arrow.l u^beta, quad e arrow.l h_0^beta dot m,
  z arrow.l h_1^beta, quad "输出" (v, w, z, e)
) $
]

对于给定的私钥 $upright("sk") = (sigma_0, tau_0, sigma_1, tau_1) in upright("bb")(Z)_q^4$ 和密文 $(v, w, z, e) in G^4$，解密算法运行如下：

#boxed[
$ D(upright("sk"), (v, w, z, e)) := cases(
  "若" v^sigma_1 w^tau_1 = z "则输出" e/(v^sigma_0 w^tau_0),
  "否则输出" "reject"
) $
]

+ 证明：只要 $G$ 满足 DDH 假设，$E^"MCSL"$ 就是非自适应 1CCA 安全的。
+ 证明 $E^"MCSL"$ 不是 CCA 安全的。]

注：本方案也可以按照习题 12.25 中讨论的思路进行简化，且相同的结果仍然成立。

=== 习题 12.29（泛化通用投影哈希函数）

本习题给出一个通用投影哈希函数的构造，它是 12.5.1 节中构造的推广。设 $G$ 是由 $g in G$ 生成的阶为素数 $q$ 的循环群。设 $G^(1 times n)$ 是元素取自 $G$ 的行向量构成的集合，$Z_q^(n times 1)$ 是元素取自 $Z_q$ 的列向量构成的集合。对于 $u = (u_1, dots.h, u_n) in G^(1 times n)$ 与 $beta in Z_q$，定义 $u^beta = (u_1^beta, dots.h, u_n^beta) in G^(1 times n)$。对于 $u = (u_1, dots.h, u_n) in G^(1 times n)$ 与 $v = (v_1, dots.h, v_n) in G^(1 times n)$，定义 $u dot v = (u_1 v_1, dots.h, u_n v_n) in G^(1 times n)$。最后，对于 $v = (v_1, dots.h, v_n) in G^(1 times n)$ 与 $sigma = (sigma_1, dots.h, sigma_n) in Z_q^(n times 1)$，定义 $v^sigma = v_1^(sigma_1) dots.v v_n^(sigma_n) in G$。

在本习题余下部分，设 $u_1, dots.h, u_k in G^(1 times n)$ 为固定元素，并定义 $L subset.eq G^(1 times n)$ 为 $G^(1 times n)$ 中所有可写成 $u_1^(beta_1) dots.v u_k^(beta_k)$（其中 $beta_1, dots.h, beta_k in Z_q$）的元素构成的集合。

+ 说明如何高效计算 $v^sigma$：给定满足 $v = u_1^(beta_1) dots.v u_k^(beta_k)$ 的 $beta_1, dots.h, beta_k in Z_q$，以及 $h_1, dots.h, h_k in G$，其中 $h_i = u_i^sigma$（$i = 1, dots.h, k$）。

+ 假设 $sigma in Z_q^(n times 1)$ 均匀随机选取。证明：对每个 $v in G^(1 times n) without L$，随机变量 $v^sigma$ 在 $G$ 上均匀分布，且独立于随机变量 $(u_1^sigma, dots.h, u_k^sigma)$。

=== 习题 12.30（EMCS 的通用投影哈希函数）

考虑习题 12.27 中的加密方案 $upright("EMCS")$。设公钥 $upright("pk") = (u, h, h_1, h_2)$、消息 $m$ 与关联数据 $d$ 均已固定。定义 $L subset.eq G^4$ 为加密算法在这些输入下所有可能的输出构成的集合：

$L := { (v, w, e, z) : v = g^beta, w = u^beta, e = h^beta dot m, z = (h_1 h_2^rho)^beta, rho = H(v, w, e, d)，"其中" $beta in $Z_q$$ }。

"为" $L$ "设计一个输出在" $G$ "中的通用投影哈希函数"。"在" $L$ "中的" $(v, w, e, z)$ "上求值该函数的算法以相应的" $beta$ "值以及为便于在" $L$ "上计算该函数而提供的任何辅助信息作为输入"。"对于不在" $L$ "中的输入"，"函数的输出应在" $G$ "上均匀分布"，"且独立于辅助信息"。

"提示"："利用上一习题的结果"。

=== "习题" 12.31（"交互式哈希" upright("Diffie")–upright("Hellman")）

"设" $G$ "是由" $g in G$ "生成的阶为素数" $q$ "的循环群"。"设" $H : $G^2$ -> K$ "为哈希函数"。"如果高效敌手无法区分以下两个实验"，"则称交互式哈希" upright("Diffie")–upright("Hellman")（upright("IHDH")）"假设对" $(G, H)$ "成立"。"在实验" 0 "中"，"挑战者计算"

$ alpha, beta  arrow.l ^R Z_q, quad u  arrow.l  g^alpha, quad v  arrow.l  g^beta, quad w  arrow.l  g^(alpha beta), quad k  arrow.l  H(v, w) $

"并将" $(u, v, k)$ "发送给敌手"。"此后"，"敌手可以进行一系列询问"。"每个询问形如" $tilde(v) in $G^2$$。"收到这样的询问后"，"挑战者计算"

$ tilde(w)  arrow.l  tilde(v)^beta, quad tilde(k)  arrow.l  H(tilde(v), tilde(w)) $

"并将" $tilde(k)$ "发送给敌手"。"实验" 1 "与实验" 0 "完全相同"，"只是挑战者计算" $k  arrow.l ^R K$。

+ "证明"："若" $H$ "被建模为随机预言机"，"且" upright("ICDH") "假设对" $G$ "成立"，"则" upright("IHDH") "假设对" $(G, H)$ "成立"。

+ "证明"："若" upright("IHDH") "假设对" $(G, H)$ "成立且" $$E_s$$ "是" upright("1CCA") "安全的"，"则" upright("ElGamal") "公钥加密方案" $$E_"EG"$$ "是" upright("CCA") "安全的"。

=== "习题" 12.32（"双生" upright("CDH") "问题"）

"在" 12.4 "节中我们看到"，"基本的" upright("ElGamal") "加密方案无法在普通" upright("CDH") "假设下证明其安全性"，"即使在随机预言机模型中也是如此"。"为了分析该方案"，"我们不得不引入一个新的"、"更强的假设"，"称为交互式" upright("CDH")（upright("ICDH")）"假设"（"见定义" 12.4）。"在本习题及下一习题中"，"我们将展示如何仅通过稍微复杂一点的加密方案来避免这一更强的假设"。

"设" $G$ "是由" $g in G$ "生成的阶为素数" $q$ "的循环群"。"双生" upright("CDH")（upright("2CDH")）"问题是"："给定"

$ g^(alpha_1), g^(alpha_2), g^beta $

"计算数对"

$ ($g^(alpha_1 beta)$, $g^(alpha_2 beta)$) $。

"形如"

$ (g^(alpha_1), g^(alpha_2), g^beta, g^(alpha_1 beta), g^(alpha_2 beta)) $

"的元组称为双生" upright("DH")（upright("2DH")）"元组"。"交互式双生" upright("CDH")（upright("I2CDH")）"假设是"："在可以访问一个能识别形如" $($g^(alpha_1)$, $g^(alpha_2)$, dot, dot, dot)$ "的" upright("2DH") "元组的预言机的情况下"，"求解" upright("2DH") "问题的随机实例" $($g^(alpha_1)$, $g^(alpha_2)$, $g^beta$)$ "是困难的"。

+ "通过给出一个与攻击游戏" 12.3 "类似的攻击游戏"，"充实" upright("I2CDH") "假设的细节"。"特别地"，"你应定义在此攻击游戏中敌手" $A$ "的类似优势" $I2CDHadv[A, G]$。

+ "利用习题" 10.15 "中的陷门测试"，"证明" upright("CDH") "假设蕴含" upright("I2CDH") "假设"。"特别地"，"证明对每个" upright("I2CDH") "敌手" $A$，"存在一个" upright("CDH") "敌手" $B$（"其中" $B$ "是围绕" $A$ "的初等包装器"），"使得"

$ I2CDHadv[A, G] <= CDHadv[B, G] + $Q_"ro"$ / q $，

"其中" $$Q_"ro"$$ "是" $A$ "所做预言机询问次数的上界"。

=== "习题" 12.33（"双生" upright("CDH") "加密"）

"双生" upright("CDH") "加密方案" $$E_"2cdh"$ = (G, E, D)$ "是一个公钥加密方案"，"其" upright("CCA") "安全性"（"在随机预言机模型中"）"基于" upright("I2CDH") "假设"（"见上一习题"）。"设" $G$ "是由" $g in G$ "生成的阶为素数" $q$ "的循环群"。"我们还需要定义在" $(K, M, C)$ "上的对称密码" $$E_s$ = ($E_s$, $D_s$)$，"以及哈希函数" $H : $G^3$ -> K$。"算法" $G$、$E$ "与" $D$ "定义如下"：

$ G() : quad & $alpha_1$  arrow.l ^R $Z_q$, $alpha_2$  arrow.l ^R $Z_q$, $u_1$  arrow.l  $g^(alpha_1)$, $u_2$  arrow.l  $g^(alpha_2)$ \
$ & upright("pk")  arrow.l  (u_1, u_2), upright("sk")  arrow.l  (alpha_1, alpha_2)  $
& "output" (pk, sk)

$ E(upright("pk"), m) : quad & beta  arrow.l ^R Z_q, v  arrow.l  g^beta, w_1  arrow.l  u_1^beta, w_2  arrow.l  u_2^beta \
$ & k  arrow.l  H(v, w_1, w_2), c  arrow.l ^R E_s(k, m)  $
& "output" (v, c)

$ D(sk, (v, c)) : quad & $w_1$  arrow.l  $v^(alpha_1)$, $w_2$  arrow.l  $v^(alpha_2)$, k  arrow.l  H(v, $w_1$, $w_2$), m  arrow.l  $D_s$(k, c) \
& "output" m

消息空间为 $M$，密文空间为 $G times C$。

+ 假设我们将哈希函数 $H$ 建模为随机预言机。证明：在 I2CDH 假设下（同时假设 $E_s$ 是 1CCA 安全的），$E_"2cdh"$ 是 CCA 安全的。特别地，证明对每个攻击 $E_"2cdh"$ 的 1CCA 敌手 $A$，存在 I2CDH 敌手 $B_"i2cdh"$ 与 1CCA 敌手 $B_s$（其中 $B_"i2cdh"$ 与 $B_s$ 都是围绕 $A$ 的初等包装器），使得

$ upright("1CCA")^"ro"upright("adv")[A, E_"2cdh"] <= 2 dot upright(upright("I2CDHadv"))[B_"i2cdh", G] + upright("1CCAadv")[B_s, E_s] $。

+ 现在利用上一习题第 (b) 部分的结果，证明：在随机预言机模型中，$E_"2cdh"$ 在 $G$ 的普通 CDH 假设下（连同 $E_s$ 是 1CCA 安全的假设）是安全的。特别地，证明对每个攻击 $E_"2cdh"$ 的 1CCA 敌手 $A$，存在 CDH 敌手 $B$ 与 1CCA 敌手 $B_s$（其中 $B$ 与 $B_s$ 都是围绕 $A$ 的初等包装器），使得

$ upright("1CCA")^"ro"upright("adv")[A, E_"2cdh"] <= 2 dot upright(upright("CDHadv"))[B, G] + (2 Q_"ro") / q + upright("1CCAadv")[B_s, E_s] $，

其中 $Q_"ro"$ 是 $A$ 所做随机预言机询问次数的一个界。

讨论：与我们 12.4 节中分析的 ElGamal 加密方案 $E_"EG"$ 相比，本方案在 CDH 假设（而非更强的 ICDH 假设）下实现了 CCA 安全。此外，与我们 12.6.2 节中分析的 ElGamal 与 Fujisaki–Okamoto 变换的实例化 $E_("EG")^("FO")$ 相比，这里到 CDH 的归约要紧凑得多，因为不像 (12.40) 中那样需要将 $upright(upright("CDHadv"))[B, G]$ 乘以因子 $Q_"ro"$。这一紧凑归约甚至可以扩展到更一般的多密钥 CCA 场景，正如下一习题所探讨的那样。

=== 习题 12.34（双生 CDH 的多密钥 CCA 安全性）

考虑上一习题中公钥加密方案 $E_"2cdh"$ 的一个轻微修改。这个新方案记作 $upright("xE")_"2cdh"$，它与 $E_"2cdh"$ 完全相同，只是不再以 $k = H(v, w_1, w_2)$ 导出对称密钥，而是以 $k = H(u_1, u_2, v, w_1, w_2)$ 导出。考虑 $upright("xE")_"2cdh"$ 在上文习题 12.6 中讨论的多密钥 CCA 攻击游戏中的安全性。在该攻击游戏中，设 $Q_"te"$ 是加密总次数的一个界，并设 $Q_"ro"$ 是随机预言机询问总次数的一个界。设 $A$ 是攻击 $upright("xE")_"2cdh"$ 多密钥 CCA 安全性的敌手。证明 $A$ 的优势至多为

$ 2 dot epsilon_"cdh" + (2 Q_"ro") / q + Q_"te" dot epsilon_s $，

其中 $epsilon_"cdh"$ 是攻击 $G$ 的 CDH 敌手 $B$ 的优势，$epsilon_s$ 是攻击 $E_s$ 的 1CCA 敌手 $B_s$ 的优势（其中 $B$ 与 $B_s$ 都是围绕 $A$ 的初等包装器）。

提示：利用 CDH 的随机自归约（见习题 10.5）。
