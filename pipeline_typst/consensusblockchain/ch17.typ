#import "style.typ": *

= 中本聪区块链的分析 ※

本章我们将给出极简版中本聪区块链协议的形式化分析。具体而言，我们将证明第 14 章的定理 17。

== 理想世界协议

中本聪区块链依赖一个 PoW 哈希函数。由于哈希函数的输出是随机的且足够长，应当有：除可忽略概率外，敌手永远无法预测未来的哈希值，也无法制造哈希碰撞。假设情况确实如此，我们就可以把哈希函数的细节抽象掉，想象挖矿是在一个理想化的世界中进行的。这个理想世界协议抓住了我们所关心的核心随机过程，我们的证明将针对这个理想世界协议给出。为方便起见，我们把第 14 章中的协议称为*现实世界协议*。

在理想世界中，我们假设每个区块只包含载荷字符串 $op("txs")$；其他字段 $h_(-1)$、$eta$ 和 $h$（见第 14 章）现在都抽象掉了。节点不再通过调用 PoW 哈希函数 $H$ 来挖矿，而是通过调用一个所谓“理想功能”（ideal functionality）来挖矿，此后记作 $cal(F)_"tree"$。可以把 $cal(F)_"tree"$ 看成一个可信方，它在内部维护一棵有效的区块树；初始时，树中只包含创世区块。$cal(F)_"tree"$ 响应节点的两类请求：

- 收到 $"mine"("chain", op("txs"))$ 时：$cal(F)_"tree"$ 检查 $"chain"$ 是否为树中的一条有效区块链。如果是，$cal(F)_"tree"$ 抛一枚以概率 $p$ 出现正面的硬币。如果抛币成功，$cal(F)_"tree"$ 就把 $"chain" || op("txs")$ 记录到集合 $"tree"$ 中，并返回 success。
- 收到 $"verify"("chain")$ 时：$cal(F)_"tree"$ 检查 $"chain"$ 是否为树中的一条有效区块链；如果是，返回 true；否则返回 false。

诚实节点在理想化协议中按以下规则行动。就像第 14 章的现实世界协议一样，这里我们也作一个隐含的回声假设：每当节点从网络听到一条以前未见过的新鲜消息，或收到一笔新交易作为输入时，它就把该消息或交易回声给其他所有人。这个假设确保：如果任何诚实节点在第 $r$ 轮看到某条消息，那么到第 $r + Delta$ 轮时所有诚实节点都已观察到它。

- 每个节点维护迄今见过的最长区块链，记作 $"chain"$。
- 在每一轮中，每个诚实节点首先接收网络上的所有传入消息。对于任何收到的消息 $"chain"'$：如果 $cal(F)_"tree".op("verify")("chain"') = 1$ 且 $"chain"'$ 比当前本地 $"chain"$ 更长，则令 $"chain" := "chain"'$ 并广播 $"chain"'$。
- 令 $op("txs")$ 为迄今观察到但尚未包含在 $"chain"$ 中的待处理交易。现在查询 $cal(F)_"tree".op("mine")("chain", op("txs"))$：如果这次挖矿查询成功，节点就向所有人传播 $"chain" || op("txs")$，并把它的 $"chain"$ 替换为 $"chain" := "chain" || op("txs")$。
- 任何时刻的最终日志都是 $"chain"$ 去掉最后 $K$ 个区块。

我们将为上述理想世界协议证明第 14 章的定理 17；并声称同样的保证也适用于第 14 章的现实世界协议。这一点应当成立并不令人意外；不过，形式化地证明这一陈述需要一些（略显繁琐的）工作——我们请读者参阅 Pass 等人 [47] 关于理想世界协议安全性与现实世界协议安全性之间关系的形式化陈述与证明。

Garay 等人 [25] 与 Pass 等人 [47] 最早给出了中本聪共识的形式化分析。Pass 与 Shi [43] 给出了一个面向教学的简化证明。我们下面的证明大体上忠实于 Pass 与 Shi [43]，但使用了更简单的记号。

== 记号

在下面的证明中，我们沿用第 14 章的记号，并且常用 $op("negl")(dot)$ 表示某个适当的可忽略函数。每当我们使用“以可忽略概率”这一说法时，除非另有说明，否则是指关于安全参数 $lambda$ 可忽略。

回想一下，$alpha := p dot (1 - rho) n$ 表示每轮诚实节点中挖出区块的期望节点数；我们将用 $beta := p dot rho n$ 表示每轮腐化节点中挖出区块的期望节点数。

== 汇聚机会

现在我们定义一个有用的模式，称为*汇聚机会*（convergence opportunity），稍后在链增长下界证明与一致性证明中都会用到它。直观地说，汇聚机会是一段 $Delta$ 周期的静默（期间没有诚实节点挖出区块），接着是一个单个诚实节点挖出区块的轮，然后再接着一段 $Delta$ 周期的静默（期间没有诚实节点挖出区块）。下面我们形式化这一概念。

*汇聚机会。* 给定一次执行，我们说 $[T - Delta, T + Delta]$ 是一个汇聚机会，当且仅当：

- 对任意 $t in [max(0, T - Delta), T)$，没有诚实节点在第 $t$ 轮挖出区块；
- 在第 $T$ 轮恰有一个诚实节点挖出区块；
- 对任意 $t in (T, T + Delta]$，没有在第 $t$ 轮诚实的节点挖出区块。

此后令 $N_H := (1 - rho)n$ 表示诚实节点的数量。令 $T$ 表示汇聚机会中那个单个诚实节点挖出区块的轮。为方便起见，我们常用 $T$ 来指代该汇聚机会。如果 $T in [t_0 : t]$，我们就说汇聚机会 $T$ 包含在窗口 $[t_0 : t]$ 内。

此后，令 $C[t_0 : t]$ 为一个随机变量，表示窗口 $[t_0 : t]$ 内包含的汇聚机会个数。

*足够多的汇聚机会。* 现在我们证明汇聚机会足够频繁地发生。

#lemma(20, title: [汇聚机会的个数])[对任意正常数 $eta$ 以及任意关于 $lambda$ 的超对数函数 $kappa$，除在执行的选择上以某个 $op("negl")(lambda)$ 概率外，以下结论成立：对任意 $t_0, t_1 >= 0$ 使得 $t := t_1 - t_0 > kappa \/ alpha$，有

  $ C[t_0 : t_1] > (1 - eta)(1 - 2 p n Delta) alpha t $

  其中 $alpha := p dot (1 - rho) n$ 表示每轮诚实节点中挖出区块的期望节点数。]

#proof[
  只需对任意固定的 $t_0$ 与 $t$ 选择证明该引理——如果能做到这一点，再对多项式多个 $t_0$ 与 $t$ 的选择取并集界，引理即成立。现在我们聚焦于 $cal(F)_"tree"$ 在诚实节点发出挖矿查询时为其抛的硬币——此后我们简称这些硬币为*诚实硬币*。

  - 令 $X$ 表示 $[t_0, t_1]$ 期间所有诚实硬币中出现正面的总数。由 Chernoff 界，对任意常数 $0 < epsilon < 1$，有

    $ Pr[X < (1 - epsilon) dot alpha t] <= exp(-Omega(alpha t)) $

    此后，对一个足够小的常数 $epsilon$，令 $L := (1 - epsilon) dot alpha t$。

  - 令 $Y_i = 1$，当且仅当在 $[t_0, t_1]$ 期间诚实硬币序列中的第 $i$ 次正面之后，接下来的 $N_H Delta$ 次抛币中存在一次正面。注意所有 $Y_i$ 都是独立的——换一种方式来理解 $Y_i$ 是：$Y_i = 0$ 当且仅当第 $i$ 次抛币与第 $(i + 1)$ 次抛币之间至少相隔 $N_H Delta$ 次抛币。

    令 $Y := sum_(i=1)^L Y_i$。我们有

    $ E[Y] <= (1 - (1 - p)^(N_H Delta)) dot L <= p N_H Delta dot L = alpha Delta L $

    由 Chernoff 界，对任意 $epsilon' > 0$，有

    $ Pr[Y > alpha Delta L + epsilon' L] <= exp(-Omega(L)) = exp(-Omega(alpha t)) $

    更具体地说，上面的不等式来自 Chernoff 界（见第 2 章 2.5 节）；分两种情形：

    - 如果 $delta := epsilon' \/ (alpha Delta) < 1$，我们有 $Pr[Y > alpha Delta L + epsilon' L] <= exp(-delta^2 alpha Delta L \/ 3) = exp(-epsilon'^2 L \/ (3 alpha Delta)) <= exp(-epsilon'^2 L \/ 3) = exp(-Omega(L))$。上面一步 $exp(-epsilon'^2 L \/ (3 alpha Delta)) <= exp(-epsilon'^2 L \/ 3)$ 成立，是因为由我们的假设有 $alpha Delta < 2 p n Delta < 1$。
    - 如果 $delta := epsilon' \/ (alpha Delta) >= 1$，我们有 $Pr[Y > alpha Delta L + epsilon' L] <= exp(-delta alpha Delta L \/ 3) = exp(-epsilon' L \/ 3)$。

  - 令 $Z_i = 1$，当且仅当在 $[t_0, t_1]$ 期间诚实硬币序列中的第 $i$ 次正面之前，前 $N_H Delta$ 次抛币中存在一次正面。与前面类似，所有 $Z_i$ 都是独立的。令 $Z := sum_(i=1)^L Z_i$。我们有

    $ E[Z] <= (1 - (1 - p)^(N_H Delta)) dot L <= p N_H Delta dot L = alpha Delta L $

    由 Chernoff 界，对任意 $epsilon' > 0$，有

    $ Pr[Z > alpha Delta L + epsilon' L] <= exp(-Omega(L)) = exp(-Omega(alpha t)) $

  - 观察到，对任意固定的执行，

    $ C[t_0 : t_1] >= X - Y - Z $

    回想我们的参数选择（见第 14 章 14.3 节）蕴含 $alpha Delta <= p n Delta < 1\/4$。对任意一个上述相关坏事件均未发生的执行，我们有：对任意 $eta > 0$，存在足够小的正常数 $epsilon'$ 与 $epsilon$，使得下面成立：

    $ X - Y - Z &>= (1 - 2 alpha Delta - 2 epsilon') L \
      &= (1 - 2 alpha Delta - 2 epsilon') dot (1 - epsilon) dot alpha t >= (1 - eta)(1 - 2 alpha Delta) dot alpha t \
      &>= (1 - eta)(1 - 2 p n Delta) dot alpha t $

  最后观察到，我们上面可能忽略的坏执行所占比例至多为 $exp(-Omega(alpha t)) = exp(-Omega(kappa))$，证明结束。
]

上面的引理对任意固定窗口给出了汇聚机会个数的界。通过取并集界，我们可以得出结论：除可忽略概率质量的坏执行之外，在所有好执行中，任何足够长的窗口都必定拥有许多汇聚机会。

== 链增长下界

为证明链增长下界，我们观察到：对任意固定执行，每当存在一个汇聚机会时，最短的诚实链必定至少增长 1（见事实 2）。由于前面我们已经证明，除在执行的选择上以可忽略概率外，存在许多汇聚机会，自然可以得出诚实链必定快速增长。现在我们形式化这一直觉。

#fact(2)[对任意固定执行、任意 $t_0$、任意 $t_1 >= t_0$，以及第 $t_0$ 轮与第 $t_1$ 轮中的任意诚实链 $"chain"^(t_0)$ 与 $"chain"^(t_1)$，有

  $ C[t_0 + Delta : t_1 - Delta] <= |"chain"^(t_1)| - |"chain"^(t_0)| $
]

#proof[
  按定义，如果 $t$ 是执行中的一个汇聚机会，那么到第 $t + Delta$ 轮结束时最短诚实链必定比第 $t - Delta$ 轮开始时最长诚实链更长。证明的其余部分很直接。
]

#lemma(21, title: [链增长下界])[对任意正常数 $epsilon'$ 以及任意关于 $lambda$ 的超对数函数 $kappa$，除在执行的选择上以某个 $op("negl")(lambda)$ 概率外，以下结论成立：对任意 $t_0$ 和任意 $t >= kappa \/ alpha$，令 $"chain"^(t_0)$ 为时刻 $t_0$ 的任意诚实链，令 $"chain"^(t_0 + t)$ 为时刻 $t_0 + t$ 的任意诚实链，则

  $ |"chain"^(t_0 + t)| - |"chain"^(t_0)| > (1 - epsilon')(1 - 2 p n Delta) alpha t $
]

#proof[
  只需对任意固定的 $t_0$ 与 $t$ 证明上述引理，因为若能如此，我们就可以对多项式多个 $t_0$ 与 $t$ 的选择取并集界。忽略与引理 20 相关的坏事件发生的可忽略概率质量执行。对每个剩余的好执行，由事实 2 与引理 20，对每个正常数 $epsilon'$，都存在足够小的正常数 $epsilon$，使得对足够大的 $lambda$（从而是足够大的 $kappa(lambda)$），有

$ |"chain"^(t_0 + t)| - |"chain"^(t_0)| &> (1 - epsilon)(1 - 2 p n Delta) alpha (t - 2 Delta) \
  &= (1 - epsilon)(1 - 2 p n Delta) alpha t - 2(1 - epsilon)(1 - 2 p n Delta) alpha Delta \
  &>= (1 - epsilon')(1 - 2 p n Delta) alpha t $

其中最后一个不等式成立，是因为 $alpha Delta < 2 p n Delta < 0.5$，并且 $alpha t = Theta(kappa)$。
]

== 链质量

直观上，我们将通过比较敌手挖出的区块数与诚实链增长下界来证明链质量。如果腐化节点挖出的区块数少于诚实链增长的最小值，我们就能得出结论：诚实节点的链中不可能有太多腐化区块。下面我们形式化这一直觉。下面，如果某个诚实节点调用了 $cal(F)_"tree".op("mine")("chain"[:-2], "chain"[-1])$ 且查询成功，我们就说 $"chain"[-1]$ 是由诚实节点挖出的（或称为诚实区块）。否则，我们说 $"chain"[-1]$ 是由敌手挖出的（或是敌手区块）。

#fact(3, title: [总区块数上界])[对任意正常数 $epsilon$ 以及任意关于 $lambda$ 的超对数函数 $kappa$，除在执行的选择上以某个 $op("negl")(lambda)$ 概率外，以下结论成立：对任意 $r$ 与 $t$ 使得 $n p (t - r) >= kappa$，在 $(r, t]$ 期间所有节点（诚实与腐化一视同仁）成功挖出的区块总数上界为 $(1 + epsilon) n p (t - r)$。]

#proof[
  对任意固定的 $r$ 与 $t$ 选择，只要 $n p (t - r) >= kappa$，上述陈述由 Chernoff 界的直接应用即成立。再对所有可能的 $r$ 与 $t$ 选择取并集界，即得该事实。
]

*敌手区块的上界。* 给定一次固定执行，令 $A[t_0 : t_1]$ 表示腐化节点在窗口 $[t_0 : t_1]$ 期间挖出的区块数；令 $A_t$ 表示任意大小为 $t$ 的窗口中被敌手挖出的最大区块数。

回想 $beta := p dot rho n$ 表示每轮腐化节点中挖出区块的期望节点数。

#fact(4, title: [敌手挖出区块数的上界])[对任意常数 $0 < epsilon < 1$，任意关于 $lambda$ 的超对数函数 $kappa$，除在执行的选择上以 $op("negl")(lambda)$ 概率外，以下结论成立：对任意 $t >= kappa \/ beta$，有 $A_t <= (1 + epsilon) beta t$。]

#proof[
  只需证明：对任意固定的 $t_0$ 与任意正常数 $epsilon$，除可忽略概率外，有 $A[t_0 : t_0 + t] <= (1 + epsilon) beta t$——若能证明这一点，则对其余的 $t_0$ 选择取并集界即可完成证明。对任意固定 $t_0$ 证明上述结论，只需直接应用 Chernoff 界。
]

#lemma(22, title: [链质量])[对任意正常数 $epsilon$ 以及任意关于 $lambda$ 的超对数函数 $kappa$，除在执行的选择上以 $op("negl")(lambda)$ 概率外，对 $mu := 1 - (1 + epsilon)\/(1 + phi)$ 以下结论成立：对任意诚实链以及 $"chain"$ 中任意连续 $K >= kappa$ 个区块 $"chain"[j + 1..j + K]$，这 $K$ 个区块中至少有 $mu$ 比例的区块由诚实节点挖出。]

#proof[
  考虑一次固定执行。令 $r$ 为任意轮，令 $i$ 为第 $r$ 轮中任意诚实节点。考虑第 $r$ 轮中属于 $i$ 的任意诚实链 $"chain" := "chain"_i^r$，以及任意 $K$ 个区块的序列 $"chain"[j + 1..j + K] subset "chain"_i^r$，使得 $"chain"[j]$ 不是敌手区块（要么是诚实区块，要么是创世区块）；并且 $"chain"[j + K + 1]$ 也不是敌手区块（要么是诚实区块，要么 $"chain"[j + K]$ 是 $"chain"_i^r$ 的末尾）。注意，如果一个区块序列不是夹在两个诚实区块（包括创世区块或链尾）之间，我们总可以向左和向右扩展该序列，找到夹在诚实区块（包括创世区块或链尾）之间的极大序列。这样的扩展只会使链质量变差。

  正如我们上面论证的，不失一般性，我们可以假设 $"chain"[j + 1..j + K]$ 夹在两个诚实区块（或创世区块/链尾）之间。由理想世界协议的定义，$"chain"[j + 1..j + K]$ 中的所有区块必定是在 $r_0$ 与 $r_0 + t$ 之间挖出的，其中 $r_0$ 表示诚实区块（或创世区块）$"chain"[j]$ 被挖出的轮，$r_0 + t$ 表示 $"chain"[j + K + 1]$ 被挖出的轮（或者如果 $"chain"[j + K]$ 是 $"chain"_i^r$ 的末尾，则令 $r_0 + t := r$）。

  我们忽略与链增长下界、敌手区块上界或总区块数上界相关的坏事件发生的可忽略概率质量执行。

  - 现在，由链增长下界，对任意正常数 $epsilon'$，有

    $ t < K / ((1 - epsilon')(1 - 2 p n Delta) alpha) $

  - 由总区块数上界（事实 3），有 $t >= Theta(kappa \/ (n p))$。由敌手区块上界（事实 4），对任意正常数 $epsilon'' > 0$，存在足够小的正常数 $epsilon'$ 与 $epsilon_1$，使得

    $ A[r : r + t] &<= A[r_0 : r_0 + K / ((1 - epsilon')(1 - 2 p n Delta) alpha)] \
      &<= ((1 + epsilon') beta K) / ((1 - epsilon')(1 - 2 p n Delta) alpha) \
      &<= ((1 + epsilon')(1 - 2 p n Delta) K) / ((1 - epsilon')(1 - 2 p n Delta)(1 + phi)) \
      &<= ((1 + epsilon'') K) / (1 + phi) $

  - 因此，这个长度为 $K$ 的序列中诚实区块的比例下界为

    $ 1 - (1 + epsilon'')/(1 + phi) $
]

== 一致性

#fact(5, title: [敌手必须付出工作才能阻止一个汇聚机会])[考虑一次固定执行：令 $t$ 表示一个汇聚机会，其中单个诚实节点在长度 $ell$ 处挖出一个区块，记作 $B^*$。那么对第 $t_0 >= t + Delta$ 轮中的任意诚实链 $"chain"$，$"chain"$ 的长度必定至少为 $ell$；此外，要么 $"chain"[ell]$ 由腐化节点挖出，要么 $"chain"[ell] = B^*$。]

#proof[
  由汇聚机会的定义，在 $t + Delta$ 之后没有诚实节点会在长度 $ell$ 处挖出区块；而在 $t - Delta$ 之前也没有诚实节点能够在长度 $ell$ 处挖出区块，否则在汇聚机会期间挖出的那个诚实区块必定位于至少 $ell + 1$ 的长度。最后，由于 $B^*$ 是在 $[t - Delta, t + Delta]$ 期间挖出的唯一诚实区块，因此在执行中不存在其他位于长度 $ell$ 的诚实区块。
]

#lemma(23, title: [一致性])[对任意关于 $lambda$ 的超对数函数 $kappa$，除在执行的选择上以可忽略概率外，以下结论成立：对任意第 $r$ 轮和任意第 $t >= r$ 轮，令 $"chain"^r$ 为第 $r$ 轮的任意诚实链，令 $"chain"^t$ 为第 $t$ 轮的任意诚实链，则必有

  $ "chain"^r [:-kappa] <= "chain"^t $
]

#proof[
  反设 $"chain"^r [:-kappa]$ 不是 $"chain"^t$ 的前缀。令 $"chain"^r [:-ell]$ 为 $"chain"^r$ 与 $"chain"^t$ 的最长公共前缀，其中 $ell > kappa$。令 $"chain"^r [:i] <= "chain"^r [:-ell]$ 为以诚实挖出的区块结尾的最长前缀，即 $"chain"^r [i]$ 是 $"chain"^r [-ell]$ 左边（且包括 $"chain"^r [-ell]$）的第一个诚实区块；并令 $s - 1$ 为 $"chain"^r [i]$ 被挖出的轮。于是 $"chain"^r [i + 1 :]$ 与 $"chain"^t [i + 1 :]$ 中的所有区块必定都是在第 $s$ 轮或之后挖出的。

  此后令 $tau := r - s$。由总区块数上界，必有 $tau > kappa \/ (2 p n)$，这足够大，可以确保我们后面的失败概率是可忽略的小。

  *情形 1：当 $t - r <= (phi\/2) tau$ 时。* 观察到，所有在第 $s$ 轮或之后到来的汇聚机会必定位于大于 $i$ 的长度处，而且它们必定位于不同的长度处。结合这一观察与事实 5，必有 $C[s : r - Delta] <= A[s : t]$，因为否则在 $[s, r - Delta]$ 之间的某个汇聚机会中必定挖出一个诚实区块 $B$，而 $B$ 必定同时出现在 $"chain"^r$ 与 $"chain"^t$ 中。下面我们证明：除在执行的选择上以可忽略概率外，必有 $C[s : r - Delta] > A[s : t]$——若能如此，我们就得到矛盾，从而完成证明。

  下面我们忽略相关坏事件发生的可忽略概率质量执行。由引理 20，对任意正常数 $epsilon_c$，有#footnote[$epsilon_c$ 的选择会影响可忽略函数的选取。]

  $ C[s : r - Delta] > (1 - epsilon_c)(1 - 2 p n Delta) alpha (tau - Delta) $

  由事实 4，对任意正常数 $epsilon_a$，有

  $ A[s : t] < (1 + epsilon_a) beta dot (1 + phi\/2) tau $

  因此，对任意正常数 $phi$，只要 $0 < 2 p n Delta < 0.5$，就存在足够小的常数 $epsilon_c, epsilon_a, epsilon_1$，使得对足够大的 $kappa$，下面成立：

$ C[s : r - Delta] &> (1 - epsilon_c)(1 - nu) alpha (tau - Delta) \
  &> (1 - epsilon_1)(1 - nu) alpha tau \
  &> (1 - epsilon_1)(1 + phi) beta tau \
  &> (1 + epsilon_a) beta dot (1 + phi\/2) tau > A[s : t] $

其中第二个不等号来自 $alpha tau = Theta(kappa)$ 且 $alpha Delta = O(1)$ 这一事实；第三个不等号来自我们的参数选择，即打了折扣的诚实挖矿能力以常数余量超过腐化挖矿能力（见第 14 章式 (14.1)）。

  *情形 2：当 $t - r > (phi\/2) tau$ 时。* 由事实 5，对每个对应于 $[s, r - Delta]$ 期间某个汇聚机会长度的长度 $ell'$，要么 $"chain"^r [ell']$，要么 $"chain"^t [ell']$ 必定由腐化节点挖出。另外，回想一下，除 $op("negl")(lambda)$ 概率外，

  $ C[s : r - Delta] > A[s : r + (phi\/2) tau] $

  这意味着，除可忽略概率外，必定存在某个 $ell^*$，它对应于 $[s, r - Delta]$ 期间某个汇聚机会的长度，使得如果 $"chain"^r [ell^*]$ 或 $"chain"^t [ell^*]$ 由腐化节点挖出，那么它必定是在 $r + (phi\/2) tau$ 之后挖出的。这意味着 $"chain"^r [ell^*]$ 不可能由腐化节点挖出。由事实 5，$"chain"^t [ell^*]$ 必定是在 $r + (phi\/2) tau$ 之后由腐化节点挖出的，因为否则必有 $"chain"^t [ell^*] = "chain"^r [ell^*]$。

  然而，由链增长下界，对任意小的常数 $epsilon$，除 $op("negl")(lambda)$ 概率外，在任意第 $r + (phi\/2) tau$ 轮或之后，即使最短的诚实链长度也必定超过

  $ tilde(ell) := ell^* + (1 - epsilon) dot (phi\/2) tau dot (1 - 2 p n Delta) alpha $

  注意这也意味着 $"chain"^t$ 的长度至少为 $tilde(ell)$，因为它是诚实节点在第 $t > r + (phi\/2) tau$ 轮的最长链。此外，由于诚实节点总是在最长链上挖矿，在第 $r + (phi\/2) tau$ 轮或之后，没有诚实节点会在长度小于 $tilde(ell)$ 的任何链上挖矿。这意味着 $"chain"^t [ell^* : tilde(ell)]$ 中的所有区块必定由腐化节点挖出。然而，由链质量，除可忽略概率外这不可能发生。
]
