// 第 6 章 异步坐标更新方法
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 异步坐标更新方法

设 $bb(T) : RR^n -> RR^n$ 是 $theta$-平均算子，定义 $bb(S) : RR^n -> RR^n$ 使 $bb(T) = bb(I) - theta bb(S)$。把 $x in RR^n$ 划分为 $m$ 块 $(x_1, dots, x_m)$，并按 §5.1 定义 $bb(T)_1, dots, bb(T)_m$。定义 $bb(S)_i : RR^n -> RR^n$ 使 $bb(T)_i = bb(I) - theta bb(S)_i$（$i = 1, dots, m$）。我们可以用多个计算主体同时运行以下代码来实现 $x^(k+1) = x^k - eta bb(S) x^k$（其中 $eta > 0$）：

#algo([同步并行实现])[
  #set par(first-line-indent: 0em)
  ```text
  // p 个主体同时运行 while 循环
  // x 与 s 是共享内存中的向量
  WHILE (未收敛) {
    1. WHILE (并非所有指标都已处理) {
         选择一个尚未处理的指标 i
         读取 x
         写 s[i] = eta*S[i](x)
       }
    2. 同步：等待所有主体
    -------------------------------------------------------
    3. WHILE (并非所有指标都已处理) {
         选择一个尚未处理的指标 i
         写 x[i] = x[i] - s[i]
       }
    4. 同步：等待所有主体
    -------------------------------------------------------
  }
  ```
]

该算法（确定性地）计算迭代 $x^(k+1) = x^k - eta bb(S) x^k$。我们称步骤 2 与步骤 4 为同步屏障，并称该算法是同步并行的。

步骤 1 读取变量 $x$ 但不写入。步骤 3 读取并写入变量 $x$。步骤 2 防止完成步骤 1 的主体在其他主体仍在步骤 1 中使用 $x$ 时进入步骤 3 并改动 $x$。类似地，步骤 4 防止完成步骤 3 的主体在其他主体仍在改动 $x$ 时进入步骤 1 读取 $x$。步骤 2 与 4 的同步屏障把外层 while 循环分为两部分；在任一时刻，要么所有主体都在步骤 1–2，要么所有主体都在步骤 3–4。

*同步的代价。* 同步屏障可能是显著的计算开销。当计算主体数量很大时，很难确保所有并行任务同时开始和结束。在分布式计算中，各主体的能力往往不相等。在现代多任务系统中，各主体的可用性可能不相等。当存在快主体与慢主体时，快主体会空等慢主体。此外，同步屏障本身也是一个有代价的算法。

通信拥塞是同步的另一种代价。在开篇算法中，多个主体在步骤 1 与 3 同时写数据。写需要访问内存，在分布式系统中还需要经网络通信。尽管现代系统允许多个主体共享内存与网络的带宽，同时通信仍可能造成拥塞与降速。

随着计算主体数量的增加，同步的代价迅速成为获得可扩展并行方法的重要因素。

*异步并行。* 若算法避免同步屏障，则称它是异步并行的。我们只需删去前述算法的同步屏障：

#algo([不带同步屏障的朴素实现])[
  #set par(first-line-indent: 0em)
  ```text
  // p 个主体异步运行 while 循环
  // x 与 s 是共享内存中的向量
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. 读取 x
    3. 计算 s[i] = eta*S[i](x)
    4. 写 x[i] = x[i] - s[i]   // 不正确！
  }
  ```
]

现在各主体以完全不协调的方式运行，同步的计算代价与低效性被消除。（各主体的计算仍通过共享变量 $x$ 相互关联。）现在，更新次数由总计算能力与带宽决定，而不是由最慢的主体与最差的瓶颈决定。

然而，这个算法有效吗？一般地，仅仅删去同步屏障并不能得到可用的异步方法。必须仔细考虑并围绕异步性进行设计。

该算法既没有实现 FPI $x^(k+1) = (bb(I) - eta bb(S)) x^k$，也没有实现 RC-FPI $x^(k+1) = (bb(I) - eta bb(S)_(i(k))) x^k$。当一个主体准备执行步骤 4 时，其他主体可能已经更新了 $x$，使计算步骤 3 时所用的 $x$ 值过时。这种情形下，我们说信息是陈旧的。

我们很快会看到，当在步骤 4 中强制独占访问时，我们可以在收敛分析中考虑陈旧信息的影响。若没有其他主体能同时读写某个存储在共享内存中的变量，则称主体对该变量有独占访问权。

== 异步不动点迭代

我们首先给出异步坐标更新不动点迭代（AC-FPI）的操作性定义：

#algo([AC-FPI])[
  #set par(first-line-indent: 0em)
  ```text
  // p 个主体异步运行 while 循环
  // x 与 s 是共享内存中的向量
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. 读取 x
    3. 计算 s[i] = eta*S[i](x)
    4. 独占地读取 x[i] 并写 x[i] = x[i] - s[i]
  }
  ```
]

当一个主体在步骤 4 更新块 $x[i]$ 时，其他主体不能访问 $x[i]$。独占访问可以用标准的并行计算技术实现，如原子操作、互斥锁或信号量。若 $(bb(S)x)_i$ 只依赖于 $x$ 的某些分量，步骤 2 只需读取 $x$ 的必要部分。

AC-FPI 去掉了显式同步屏障，尽管它在写入 $x^k$ 的各个块时仍要求独占访问。当块数远多于主体数（即 $p << m$）时，主体很少需要等待某个块独占访问的释放，因此大部分（尽管不是全部）空闲时间被消除。

为了对 AC-FPI 作数学分析，我们需要一个数学定义。对异步算法，定义“迭代点”的有效方式不止一种。这里给出一种，习题 6.5 给出另一种。

定义 $x^0$ 为算法开始前 $x$ 的状态。写 $x^k = (x_1^k, dots, x_m^k)$ 为第 $k$ 个迭代点，并定义当某个主体完成对全局内存中 $x$ 的一次更新（即完成步骤 4）时迭代计数加 1。当迭代计数器增加到 $k$ 时，若没有主体正在更新（即写入）$x[j]$，则 $x_j^k$ 是此时 $x[j]$ 的状态；若某主体正在更新 $x[j]$，则 $x_j^k$ 是当前写入该块的主体开始更新之前 $x[j]$ 的值。见图 6.1。若两个或更多主体同时完成对不同块的更新，我们任意打破平局。（步骤 4 的独占访问防止多个主体同时更新同一块，但不同主体可以同时更新不同块。）

写 $i(k)$ 为第 $k$ 次更新的指标。与 §5 一样，我们考虑 IID 随机坐标选择规则，因为它导致最简单的理论分析。

正如我们讨论过的，步骤 2 中读取的 $x$ 值在主体执行步骤 4 时可能已变陈旧。写 $hat(x)^k$ 为用于把 $x^k$ 更新为 $x^(k+1)$ 的陈旧 $x$ 值。换言之，$x^(k+1) = x^k - eta bb(S)_(i(k)) hat(x)^k$。由于在步骤 2 逐块读取 $hat(x)^k$ 时其他主体可能更新块，可能出现对任何 $ell = 0, dots, k$ 都有 $hat(x)^k != x^ell$。我们在 §6.2 中进一步讨论这一问题，并在图 6.2 中示意。在步骤 4 中，每个块被独占访问，但整个 $x$ 不是。因此，我们考虑逐坐标的陈旧性概念。写

#align(center, math.equation(block: true, numbering: none, $hat(x)^k = (x_1^(k-d_1 (k)), dots, x_m^(k-d_m (k))),$))

表示 $hat(x)^k$ 的第 $i$ 块过时了 $d_i (k) >= 0$ 次迭代（$i = 1, dots, m$）。我们称 $d_1 (k), dots, d_m (k)$ 为块延迟。称

#align(center, math.equation(block: true, numbering: none, $d(k) = (d_1 (k), dots, d_m (k)) in NN_+^m$))

为向量延迟，并写 $hat(x)^k = x^(k-d(k))$。

最后，写出 AC-FPI 的数学定义：

$ x^(k+1) = x^k - eta bb(S)_(i(k)) x^(k-d(k)). $ <eq-acfpi>

AC-FPI 是由随机变量 $i(0), i(1), dots$ 与 $d(0), d(1), dots$ 实现的随机算法。指标 $i(0), i(1), dots$ 的随机性由设计注入，来自步骤 1 的随机选择。延迟 $d(0), d(1), dots$ 的随机性来自 $i(0), i(1), dots$ 的随机性以及各主体计算时间的随机性。

*ARock 与 AC-FPI 的收敛性。* AC-FPI 非常一般。更新 $x^(k+1) = x^k - eta bb(S)_(i(k)) x^(k-d(k))$ 以一致的读写建模了文献中考虑的许多异步算法，我们将在 §6.2 中进一步讨论。我们宽泛地把所有这些方法称为 AC-FPI 的实例。

我们分析 AC-FPI 的一个特定实例，称为 ARock。我们称以下假设为 ARock 假设：

- $i(0), i(1), dots$ 独立同分布且具有均匀概率；
- 对 $k = 0, 1, dots$ 与 $ell <= k$，$i(k)$ 与 $d(ell)$ 相互独立；
- $d(0), d(1), dots$ 是随机过程，存在不增的 $Q_0, Q_1, dots in [0, 1]$，使得对每个 $k = 0, 1, dots$，

  $ cases(Pr[max_(i=1,...,m) d_i (k) >= ell | d(k-1), dots, d(0), i(k-1), dots, i(0)] <= Q_ell, sum_(ell=1)^infinity ell (Q_ell)^(1\/2) < infinity.) $ <eq-arock-delay>

这一可和性假设非常温和。见习题 6.2。

#theorem[
  假设 $bb(S) : RR^n -> RR^n$ 是 $(1\/2)$-余强制的，或等价地，$bb(T) = bb(I) - theta bb(S)$ 是 $theta$-平均的，其中 $theta in (0, 1)$。假设 $Fix bb(T) != emptyset$。在 ARock 假设下，对任意起点 $x^0 in RR^n$ 与满足

  #align(center, math.equation(block: true, numbering: none, $0 < eta < (1 + (2/√m) sum_(ell=1)^infinity Q_ell^(1\/2))^(-1)$))

  的步长 $eta$，AC-FPI $x^(k+1) = x^k - eta bb(S)_(i(k)) x^(k-d(k))$ 以概率 1 收敛到某一个不动点，即

  #align(center, math.equation(block: true, numbering: none, $x^k -> x^?$))

  以概率 1 对某个 $x^? in Fix bb(T)$ 成立。此外，以概率 1 有 $dist(x^k, Fix bb(T)) -> 0$。
]

给定固定的延迟分布（即固定的 $Q_0, Q_1, dots$），更大的 $m$ 更有利。其解释是：随着块数增加，陈旧性的危害减小。事实上，若固定 $Q_0, Q_1, dots$ 并令 $m -> infinity$，定理 3 的步长要求变得与定理 2 相同。

在实践中，陈旧性可能导致 AC-FPI 每次迭代取得更少进展，尽管定理 3 保证了收敛。因此，同步与异步并行方法代表着“更好的迭代”与“更快的迭代”之间的权衡。

=== 假设的讨论

*独占访问。* 在 AC-FPI 的操作性定义中，步骤 4 要求独占访问。否则，我们就不能使用记号 $hat(x)^k = x^(k-d(k)) = (x_1^(k-d_1 (k)), dots, x_m^(k-d_m (k)))$，因为一个主体可能在读取一个块时另一个主体正写到一半。

*独立性。* 我们不假设 $d(0), d(1), dots$ 是独立序列；它通常是相关序列。例如，$hat(x)^k$ 与 $hat(x)^(k+1)$ 很可能在相近的时间点被读取，这使 $d(k)$ 与 $d(k+1)$ 高度相关。

我们也不假设对 $k < ell$ 有 $i(k)$ 与 $d(ell)$ 独立；它们通常是相关的。例如，若 $i(k) = j$，则 $d_j (k+1) > 0$ 非常可能。

我们确实假设序列 $i(0), i(1), dots$ 是 IID 的。当在 AC-FPI 步骤 1 中抽样指标 $i$ 时，我们还不知道该指标会关联到哪个迭代计数 $k$。若各块的计算代价不均匀，指标的选择会影响该更新被分配到的迭代计数，IID 假设会被破坏。例如，若第 $j$ 块计算更久，则 $i(0) = j$ 的概率会比比如 $i(1000) = j$ 更低。当各块计算代价相等时，步骤 1 的 IID 抽样使 $i(0), i(1), dots$ 成为 IID 序列。

我们确实假设对 $k = 0, 1, dots$ 有 $i(k)$ 与 $d(k)$ 独立。当各块计算代价均匀时，这是合乎实际的。另一方面，例如若第 $j$ 块计算代价远高于其他块且 $i(k) = j$，则 $d(k)$ 很可能包含大延迟。

*延迟。* 文献中一个常见假设是延迟有界：对某个 $D < infinity$，$max{d_1 (k), dots, d_m (k)} <= D$（$k = 0, 1, dots$）。虽然有界延迟假设会简化定理 3 证明的第二步，但它并非必要，因此我们不作此假设。

=== 定理 3 的证明

#proof[
  写 $EE$ 为全期望。写 $EE_(i(k))$ 为在给定 $d(k), dots, d(0), i(k-1), dots, i(0)$ 的条件下关于 $i(k)$ 的期望。写 $EE_(d(k))$ 为在给定 $d(k-1), dots, d(0), i(k-1), dots, i(0)$ 的条件下关于 $d(k)$ 的期望。写 $EE_(i(k), d(k))$ 为在给定 $d(k-1), dots, d(0), i(k-1), dots, i(0)$ 的条件下关于 $i(k)$ 与 $d(k)$ 的期望。注意随机变量 $d(k-1), dots, d(0), i(k-1), dots, i(0)$ 完全确定 $x^k, dots, x^1$。

  *第一步。* 定义 Lyapunov 函数

  #align(center, math.equation(block: true, numbering: none, $V^k = norm(x^k - x^?)^2 + 1/m sum_(d=1)^infinity c_d norm(x^(k-d+1) - x^(k-d))^2,$))

  其中 $x^? in Fix bb(T)$。我们令 $x^0 = x^(-1) = x^(-2) = dots$，这有效地把求和截断为有限和。系数 $c_d >= 0$（$d = 0, 1, dots$）将在后面确定。显然 $V^k >= 0$。对固定的 $k < infinity$，无穷和只有有限多个非零项，故 $V^k < infinity$。顺便指出，若假设延迟有界，可将无穷和替换为有限和。证明的第一步是建立关键不等式

  $ EE_(i(k), d(k)) V^(k+1) <= V^k - eta/m (1 - eta(1 + 2/√m sum_(d=1)^infinity Q_d^(1\/2))) EE_(d(k)) norm(bb(S) x^(k-d(k)))^2. $ <eq-arock-key>

  利用 AC-FPI 的数学定义，有

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^?)^2 = norm(x^k - eta bb(S)_(i(k)) x^(k-d(k)) - x^?)^2 = norm(x^k - x^?)^2 - 2 eta ⟨bb(S)_(i(k)) x^(k-d(k)), x^k - x^?⟩ + eta^2 norm(bb(S)_(i(k)) x^(k-d(k)))^2.$))

  $i(k)$ 与 $d(k)$ 的独立性给出

  #align(center, math.equation(block: true, numbering: none, $EE_(i(k)) bb(S)_(i(k)) x^(k-d(k)) = 1/m bb(S) x^(k-d(k)), quad EE_(i(k)) norm(bb(S)_(i(k)) x^(k-d(k)))^2 = 1/m norm(bb(S) x^(k-d(k)))^2.$))

  因此

  $ EE_(i(k)) norm(x^(k+1) - x^?)^2 = norm(x^k - x^?)^2 - (2 eta)/m ⟨bb(S) x^(k-d(k)), x^k - x^?⟩ + (eta^2)/m norm(bb(S) x^(k-d(k)))^2. $ <eq-arock-6-4>

  利用 $bb(S)$ 的 $(1\/2)$-余强制性，对内积项作界：

  $ -2 ⟨bb(S) x^(k-d(k)), x^k - x^?⟩ = -2 ⟨bb(S) x^(k-d(k)), x^(k-d(k)) - x^?⟩ - 2 ⟨bb(S) x^(k-d(k)), x^k - x^(k-d(k))⟩ <= -norm(bb(S) x^(k-d(k)))^2 - 2 ⟨bb(S) x^(k-d(k)), x^k - x^(k-d(k))⟩. $ <eq-arock-6-5>

  由于各块延迟不同，把 (6.5) 的第二项按块分解：

  #align(center, math.equation(block: true, numbering: none, $-2 ⟨bb(S) x^(k-d(k)), x^k - x^(k-d(k))⟩ = 2 sum_(i=1)^m ⟨(-bb(S) x^(k-d(k)))_i, x_i^k - x_i^(k-d_i(k))⟩ = sum_(i=1)^m sum_(d=1)^(d_i(k)) 2 ⟨(-bb(S) x^(k-d(k)))_i, x_i^(k-d+1) - x_i^(k-d)⟩.$))

  对求和中的每一项，应用 Young 不等式

  #align(center, math.equation(block: true, numbering: none, $-2 ⟨u, v⟩ <= 1/epsilon norm(u)^2 + epsilon norm(v)^2 quad forall epsilon > 0$))

  得

  #align(center, math.equation(block: true, numbering: none, $2 ⟨(-bb(S) x^(k-d(k)))_i, x_i^(k-d+1) - x_i^(k-d)⟩ <= eta/epsilon_d norm((bb(S) x^(k-d(k)))_i)^2 + epsilon_d/eta norm(x_i^(k-d+1) - x_i^(k-d))^2,$))

  其中 $epsilon_d > 0$ 稍后选取。定义 $tau(k) = max_(i=1,...,m) d_i (k)$。利用 $d_i (k) <= tau(k)$ 并交换求和次序，得

  $ -2 ⟨bb(S) x^(k-d(k)), x^k - x^(k-d(k))⟩ <= sum_(i=1)^m sum_(d=1)^(tau(k)) (eta/epsilon_d norm((bb(S) x^(k-d(k)))_i)^2 + epsilon_d/eta norm(x_i^(k-d+1) - x_i^(k-d))^2) = eta (sum_(d=1)^(tau(k)) epsilon_d^(-1)) norm(bb(S) x^(k-d(k)))^2 + 1/eta (sum_(d=1)^(tau(k)) epsilon_d norm(x^(k-d+1) - x^(k-d))^2). $ <eq-arock-6-6>

  把 (6.6) 代入 (6.5)，再把 (6.5) 代入 (6.4)，得

  $ EE_(i(k)) norm(x^(k+1) - x^?)^2 <= norm(x^k - x^?)^2 - eta/m (1 - eta - eta sum_(d=1)^(tau(k)) epsilon_d^(-1)) norm(bb(S) x^(k-d(k)))^2 + 1/m sum_(d=1)^(tau(k)) epsilon_d norm(x^(k-d+1) - x^(k-d))^2. $ <eq-arock-6-7>

  由 $V^k$ 的定义，

  #align(center, math.equation(block: true, numbering: none, $EE_(i(k)) V^(k+1) = EE_(i(k)) norm(x^(k+1) - x^?)^2 + 1/m EE_(i(k)) sum_(d=1)^infinity c_d norm(x^(k-d+2) - x^(k-d+1))^2 = EE_(i(k)) norm(x^(k+1) - x^?)^2 + c_1/m EE_(i(k)) norm(x^(k+1) - x^k)^2 + 1/m sum_(d=2)^infinity c_d norm(x^(k-d+2) - x^(k-d+1))^2.$))

  用 (6.7) 界定 $EE_(i(k)) norm(x^(k+1) - x^?)^2$，代入

  #align(center, math.equation(block: true, numbering: none, $EE_(i(k)) norm(x^(k+1) - x^k)^2 = EE_(i(k)) norm(eta bb(S)_(i(k)) x^(k-d(k)))^2 = (eta^2)/m norm(bb(S) x^(k-d(k)))^2,$))

  并平移求和指标，得

  #align(center, math.equation(block: true, numbering: none, $EE_(i(k)) V^(k+1) <= norm(x^k - x^?)^2 - eta/m (1 - eta - (c_1 eta)/m - eta sum_(d=1)^(tau(k)) epsilon_d^(-1)) norm(bb(S) x^(k-d(k)))^2 + 1/m (sum_(d=1)^(tau(k)) epsilon_d norm(x^(k-d+1) - x^(k-d))^2 + sum_(d=1)^infinity c_(d+1) norm(x^(k-d+1) - x^(k-d))^2).$))

  现在选择

  #align(center, math.equation(block: true, numbering: none, $epsilon_d = m^(1\/2) / Q_d^(1\/2), quad c_d = sum_(ell=d)^infinity epsilon_ell Q_ell = m^(1\/2) sum_(ell=d)^infinity Q_ell^(1\/2), quad d = 1, 2, dots.$))

  由假设 (6.2)，对一切 $d$ 有 $c_d < infinity$。由于

  #align(center, math.equation(block: true, numbering: none, $EE_(d(k)) sum_(d=1)^(tau(k)) epsilon_d norm(x^(k-d+1) - x^(k-d))^2 = sum_(ell=1)^infinity (sum_(d=1)^ell epsilon_d norm(x^(k-d+1) - x^(k-d))^2) Pr[tau(k) = ell] = sum_(d=1)^infinity epsilon_d Pr[tau(k) >= d] norm(x^(k-d+1) - x^(k-d))^2 <= sum_(d=1)^infinity epsilon_d Q_d norm(x^(k-d+1) - x^(k-d))^2,$))

  且 $c_d = epsilon_d Q_d + c_(d+1)$，我们得到

  #align(center, math.equation(block: true, numbering: none, $EE_(i(k), d(k)) V^(k+1) <= V^k - eta/m (1 - eta - (c_1 eta)/m - eta sum_(d=1)^infinity epsilon_d^(-1)) EE_(d(k)) norm(bb(S) x^(k-d(k)))^2 = V^k - eta/m (1 - eta(1 + 2/√m sum_(d=1)^infinity Q_d^(1\/2))) EE_(d(k)) norm(bb(S) x^(k-d(k)))^2,$))

  其中括号内由定理 3 关于 $eta$ 的假设为正。这就是 (6.3)。顺便指出，系数 $c_d$ 与 $epsilon_d$ 是为构造 Lyapunov 函数而精心选取的，并非由算法或假设给出。

  *第二步。* 为显式表示对 $x^? in Fix bb(T)$ 的依赖，写

  #align(center, math.equation(block: true, numbering: none, $V^k (x^?) = norm(x^k - x^?)^2 + 1/m sum_(d=1)^infinity c_d norm(x^(k-d+1) - x^(k-d))^2.$))

  对 (6.3) 应用定理 29（上鞅收敛定理），应用命题 1 的论证，并利用 $norm(x^k - x^?)^2 <= V^k$，得

  (i) $EE_(d(k)) norm(bb(S) x^(k-d(k)))^2 -> 0$；
  (ii) 对一切 $x^? in Fix bb(T)$，$V^k (x^?) -> V^infinity (x^?)$；
  (iii) 对一切 $k = 0, 1, dots$，$norm(x^k) < B$（对某个 $B < infinity$），

  以上均以概率 1 成立。

  写 $cal(F)_k$ 为 $d(k), dots, d(0), i(k), dots, i(0)$ 生成的 $sigma$-代数。取 $L > 0$ 足够大使得 $1 - Q_L > 0$，由假设 (6.2) 这样的 $L$ 存在。这蕴涵对一切 $k = 0, 1, dots$ 有 $Pr[max_(i=1,...,m) d_i (k) < L | cal(F)_(k-1)] >= 1 - Q_L > 0$。令 $b(k)$ 为 $cal(F)_(k-1)$-可测随机变量，定义为

  #align(center, math.equation(block: true, numbering: none, $b(k) = argmax_(b < L) Pr[d(k) = b | cal(F)_(k-1)],$))

  其中 $argmax_(b < L)$ 取遍所有满足 $max_(i=1,...,m) b_i < L$ 的 $b = (b_1, dots, b_m) in NN_+^m$。当 argmax 不唯一时，我们以某种确定性方式打破平局，比如按 $NN_+^m$ 上的字典序。于是

  #align(center, math.equation(block: true, numbering: none, $Pr[d(k) = b(k) | cal(F)_(k-1)] >= (1 - Q_L) / L^m > 0,$))

  因为事件 $max_(i=1,...,m) d_i (k) < L$ 的概率至少为 $1 - Q_L$，且 $d(k)$ 有 $L^m$ 种可能实现，而 $b(k)$ 被定义为其中最可能的实现。由第二 Borel–Cantelli 引理（版本 II）[135, 定理 5.3.2]，对每个 $D in NN_+$，存在子列 $k_j -> infinity$ 使得对 $ell = 0, 1, dots, D-1$ 有 $d(k_j + ell) = b(k_j + ell)$。由于由 (iii) $x^(k_j)$ 有界，存在进一步子列 $k_j' -> infinity$ 使得 $x^(k_j') -> overline(x)$。

  由 (i)，当 $k -> infinity$ 时

  #align(center, math.equation(block: true, numbering: none, $underbrace(EE_(d(k)) norm(bb(S) x^(k-d(k)))^2, -> 0) = EE[EE[norm(bb(S) x^(k-d(k)))^2 | cal(F)_(k-1)]] >= EE[1_({d(k) = b(k)}) norm(bb(S) x^(k-b(k)))^2 | cal(F)_(k-1)] >= (1 - Q_L)/L^m norm(bb(S) x^(k-b(k)))^2 -> 0,$))

  故 $norm(bb(S) x^(k-b(k)))^2 -> 0$。由于对 $ell = 0, 1, dots, D-1$，

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k_j' + ell + 1) - x^(k_j' + ell))^2 = eta^2 norm(bb(S)_(i(k_j' + ell)) x^(k_j' + ell - b(k_j' + ell)))^2 <= eta^2 norm(bb(S) x^(k_j' + ell - b(k_j' + ell)))^2 -> 0,$))

  所以

  #align(center, math.equation(block: true, numbering: none, $(x^(k_j'), x^(k_j' + 1), dots, x^(k_j' + D - 1)) -> (overline(x), overline(x), dots, overline(x)) in (RR^n)^D.$))

  若 $D > L$，则 $x^(k_j' + D - 1 - b(k_j' + D - 1)) -> overline(x)$，且 $bb(S) x^(k_j' + D - 1 - b(k_j' + D - 1)) -> 0$，由 $bb(S)$ 的连续性蕴涵 $bb(S) overline(x) = 0$。

  *第三步。* 给定 $D in NN_+$ 使 $D > L$，考虑子列 $k_j -> infinity$ 使得

  #align(center, math.equation(block: true, numbering: none, $(x^(k_j), x^(k_j + 1), dots, x^(k_j + D - 1)) -> (overline(x)_D, overline(x)_D, dots, overline(x)_D) in (RR^n)^D.$))

  写 $overline(x)_D$ 以显式表明极限可能依赖于 $D$ 的选择。由 (ii) 有 $V^(k_j)(overline(x)_D) -> V^infinity (overline(x)_D)$，故

  #align(center, math.equation(block: true, numbering: none, $V^infinity (overline(x)_D) = lim_(k_j -> infinity) 1/m sum_(d=D)^infinity c_d norm(x^(k_j - d + D + 1) - x^(k_j - d + D))^2 <= (2 B^2)/m sum_(d=D)^infinity c_d.$))

  因此

  $ lim sup_(k -> infinity) norm(x^k - overline(x)_D)^2 <= lim_(k -> infinity) V^k (overline(x)_D) <= (2 B^2)/m sum_(d=D)^infinity c_d. $ <eq-arock-limsup>

  由 (6.2) 有

  #align(center, math.equation(block: true, numbering: none, $sum_(d=1)^infinity c_d = m^(1\/2) sum_(d=1)^infinity sum_(ell=d)^infinity Q_ell^(1\/2) = m^(1\/2) sum_(ell=1)^infinity ell Q_ell^(1\/2) < infinity.$))

  因此当 $D -> infinity$ 时 $sum_(d=D)^infinity c_d -> 0$。

  对任意 $D in NN_+$，(6.8) 蕴涵 $x^k$ 的聚点位于以 $overline(x)_D$ 为心、半径随 $D -> infinity$ 趋于 0 的闭球中。这些球的交包含唯一聚点 $x^infinity$。（交不能为空，因为有界序列 $x^k$ 至少有一个聚点。）
]

== 扩展坐标友好算子与独占内存访问

设 $bb(T) : RR^n -> RR^n$ 是扩展坐标友好算子，辅助量为 $y(x)$。本节始终考虑 $y(x) = A x$ 这一特定情形。我们可以用如下并行同步算法计算 $x^(k+1) = bb(T) x^k$：

#algo([带辅助量 y = Ax 的同步实现])[
  #set par(first-line-indent: 0em)
  ```text
  // 多个主体同时运行 while 循环
  // x, y, s 在共享内存中
  // S = (1/theta)*(I - T)
  WHILE (未收敛) {
    1. WHILE (并非所有指标都已处理) {
         选择一个尚未处理的指标 i
         读取 x, y
         利用 y 计算 s[i] = eta*S[i](x)
       }
    2. 同步：等待所有主体完成
    -------------------------------------------------------
    3. WHILE (并非所有指标都已处理) {
         a. 选择一个尚未处理的指标 i
         b. y = y - A[:,i]*s[i]（顺序执行，任意次序）
         c. x[i] = x[i] - s[i]
       }
    4. 同步：等待所有主体完成
    -------------------------------------------------------
  }
  ```
]

我们要求步骤 3b 顺序执行，以免两个或更多主体互相覆盖更新。步骤 3b 可以通过并发更新 $y$ 的不同坐标来并行化；只要每个分量顺序更新，算法就是正确的。

现在考虑去掉同步屏障：

#algo([存在竞争条件的异步实现])[
  #set par(first-line-indent: 0em)
  ```text
  // p 个主体异步运行 while 循环
  // x, y, s 在共享内存中
  WHILE (未收敛) {
    从 Uniform{1,2,...,m} 中选择 i
    读取 x, y
    利用 y 计算 s[i] = eta*S[i](x)
    读取 y 并写 y = y - A[:,i]*s[i]   // 不正确！
    独占地读取 x[i] 并写 x[i] = x[i] - s[i]
  }
  ```
]

由于竞争条件，该方法不是 ARock 的实例。竞争条件是指并行方法的一种负面行为：其结果依赖于各主体完成任务的次序。

特别地，对 $y$ 的读写可能不一致。若一个主体在读取某块内存时另一个主体正在写它，读取可能得到部分旧、部分新的数据。这种竞争条件称为不一致读。见图 6.2。当两个主体写同一块内存时，它们可能互相覆盖，导致数据部分来自一个主体、部分来自另一个主体。这种竞争条件称为不一致写。见图 6.3。我们可以通过强制主体写入内存块的独占访问来防止不一致读与不一致写。当多个主体读同一块内存但没有主体写它时，无需独占访问。在该算法中，对 $y$ 的独占访问可以防止不一致读与写。

$x$ 与 $y$ 之间的不一致是另一种可能的竞争条件。为使该方法成为 ARock 的实例，主体读取的 $x$ 与 $y$ 必须通过关系 $y = A x$ 相关联。若 $x$ 与 $y$ 分别更新，这可能不成立。我们可以通过强制对整个 $(x, y)$ 对的独占访问来防止这一点：

#algo([对 (x, y) 独占访问的异步实现])[
  #set par(first-line-indent: 0em)
  ```text
  // p 个主体异步运行 while 循环
  // x, y, s 在共享内存中
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. 读取 x, y
    3. 利用 y 计算 s[i] = eta*S[i](x)
    4. dy[i] = A[:,i]*s[i]
    5. 获取对 (x, y) 的独占访问
    6. 读取 y 并写 y = y - dy[i]
       读取 x[i] 并写 x[i] = x[i] - s[i]
    7. 释放对 (x, y) 的独占访问
  }
  ```
]

在某些设定中，步骤 5 至 7 的独占访问可能成为瓶颈。逐案分析时，可能可以进行专门的分析以允许 $x$ 与 $y$ 之间的不一致。

#fig("6.1", [迭代点 $x^k$ 定义为主体 2 完成对块 1 的写入的时刻。由于此时块 3 与 4 未被更新，$x_3^k$ 与 $x_4^k$ 是当时 $x[3]$ 与 $x[4]$ 的状态。由于此时块 2 与 5 正在被更新，$x_2^k$ 与 $x_5^k$ 是写入开始前 $x[2]$ 与 $x[5]$ 的状态。], fig-async-timeline())

#fig("6.2", [不一致读的例子。主体 2 读到 $y = [1, 1, 0, 1]$，这从来不是内存中 $y$ 的实际状态。AC-FPI 要求单个块内的一致读，但确实允许跨不同块对 $x$ 的不一致读。（单个块内的延迟必须相同，但不同块可以有不同的延迟。）], fig-inconsistent-read())

#fig("6.3", [不一致写的例子。主体 1 与 2 的两次写部分互相覆盖，结果状态为 $y = [2, 1, 1]$。当多个主体试图并发写同一块时可能发生不一致写。我们强制独占访问以防止不一致写。], fig-inconsistent-write())

== 服务器–工作者框架

到目前为止的讨论基于共享内存系统，其中多个主体自由访问存储在共享内存中的变量。带多核 CPU 的单台计算机可以用共享内存系统很好地建模。

在服务器–工作者框架中，服务器（或参数服务器）是一个专用主体，它通过网络收集、更新并分发变量给与之相连的工作者（并行工作的计算主体）。只要服务器能跟上工作者的总吞吐量，参数服务器也可以执行最少的计算。通过网络连接到一个中心服务器节点的多台计算机集群，可以用参数服务器框架很好地建模。

我们可以用一个服务器与 $m$ 个工作者同步地计算 $x^(k+1) = x^k - eta bb(S) x^k$：服务器运行

#algo([同步服务器代码])[
  #set par(first-line-indent: 0em)
  ```text
  // 服务器代码
  WHILE (未收敛) {
    向工作者广播 x
    WHILE (并非所有指标都已处理) {
      任取一个已到达且未处理的 s_i
      x[i] = x[i] - s_i
    }
  }
  ```
]

工作者运行

#algo([同步工作者代码])[
  #set par(first-line-indent: 0em)
  ```text
  // 工作者代码，i = 主体编号
  WHILE (未收敛) {
    x << 从服务器接收（等待直到收到）
    s_i = eta*S[i](x)
    s_i >> 服务器
  }
  ```
]

每次迭代开始于服务器向所有工作者广播 $x$。然后服务器等待接收 $s_i$，并在 $s_i$ 到达时更新 $x[i]$。一旦所有指标都被处理，服务器开始新的迭代。

该同步并行算法有几个潜在的低效来源。从广播到 $s_i$ 首次到达之间，服务器空闲。然后由于同步，工作者几乎同时上传各自的 $s_i$，可能造成计算与通信瓶颈。此外，单个掉队者（处理其工作明显更久的工作者）会拖慢整个算法。

服务器–工作者框架中的异步实现可以避免同步的低效。服务器以一定间隔广播 $x$，并运行

#algo([异步服务器代码])[
  #set par(first-line-indent: 0em)
  ```text
  // 异步服务器代码
  // Queue 保存 s_i。Queue 先进先出
  WHILE (未收敛) {
    WHILE (在下一次广播计划之前)
      s_i = Queue.pop()（若为空则等待直到非空）
      x[i] = x[i] - s_i
    广播 (x)
  }
  ```
]

工作者运行

#algo([异步工作者代码])[
  #set par(first-line-indent: 0em)
  ```text
  // 异步工作者代码，i = 主体编号
  // Buffer 只保存从服务器收到的最新 x
  WHILE (未收敛) {
    x << Buffer.read()
    s_i = eta*S[i](x)
    s_i >> 服务器的 Queue
  }
  ```
]

Queue 存储来自工作者的 $s_i$。在两次广播之间，服务器按先进先出次序处理 Queue 中的更新。每个工作者有自己的 Buffer，保存从服务器收到的最新 $x$ 副本，并用它计算 $s_i$。服务器必须足够快地处理收到的 $s_i$，否则服务器跟不上工作者，Queue 会溢出。广播应当足够频繁，以免工作者过于频繁地处理同一个 $x$。在这种设定下不会出现不一致读写，因此无需独占内存访问。

我们仍可以用 AC-FPI (6.1) 为该异步算法建模。具体地，每当服务器更新一个块时 $k$ 加 1，$x^k$ 是第 $k$ 次更新后服务器内存中的 $x$ 副本。若 $s_1, dots, s_m$ 的到达时间是 $m$ 个独立同分布的 Poisson 过程，则 $i(0), i(1), dots$ 是 IID 随机序列。此时该算法是 ARock 的实例，可以应用定理 3。一般地，$i(0), i(1), dots$ 不是 IID 随机序列，定理 3 不适用。

== 方法

现在给出共享内存系统与参数服务器框架上 AC-FPI 的实例。这些算法近似地（但不完全）满足 ARock 假设。

=== 异步坐标梯度下降

考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(sum_(i=1)^m A_(:,i) x_i - b) + sum_(i=1)^m g_i (x_i),$))

其中 $g_1, dots, g_m$ 是 $RR^(n_1), dots, RR^(n_m)$ 上的 CCP 函数，$f$ 是 $RR^r$ 上的 CCP 函数，$b in RR^r$，且 $A = mat(A_(:,1), A_(:,2), dots.c, A_(:,m)) in RR^(r times n)$。

为简单起见，假设有 $p = m$ 个主体。（若块数多于主体数，可以把 $m$ 块合并为 $p$ 组。）假设第 $i$ 个主体可以访问 $x_i^k$、$Prox_(alpha g_i)$、$A_(:,i)$、$nabla f$（$i = 1, dots, m$）。

采用 FBS 算子的 RC-FPI 为

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = Prox_(alpha g_(i(k)))(x_(i(k))^k - alpha A^top_(:,i(k)) nabla f(y^k)); quad y^(k+1) = y^k + A_(:,i(k))(x_(i(k))^(k+1) - x_(i(k))^k),$))

其中初始化 $y^0 = A x^0 - b$。相应的 AC-FPI 为

#align(center, math.equation(block: true, numbering: none, $s_(i(k))^k = eta(x_(i(k))^(hat(k)) - Prox_(alpha g_(i(k)))(x_(i(k))^(hat(k)) - alpha A^top_(:,i(k)) nabla f(hat(y)^k))); quad x_(i(k))^(k+1) = x_(i(k))^k - s_(i(k))^k; quad y^(k+1) = y^k - A_(:,i(k)) s_(i(k))^k,$))

其中

#align(center, math.equation(block: true, numbering: none, $hat(x)_(i(k))^k = x_(i(k))^(k-d_(i(k))(k)), quad hat(y)^k = A_(:,1) x_1^(k-d_1(k)) + dots.c + A_(:,m) x_m^(k-d_m(k)).$))

在共享内存系统中，我们可以用如下代码实现 AC-FPI：

#algo([共享内存异步坐标梯度下降])[
  #set par(first-line-indent: 0em)
  ```text
  // 共享内存代码
  // 初始化 x=0, y=-b
  // Pr_i = prox_{alpha*g_i}, G_f = f 的梯度
  WHILE (未收敛) {
    // i = 主体编号
    读取 y
    s[i] = eta*(x[i] - Pr_i(x[i] - alpha*A[:,i]'*G_f(y)))
    del[i] = -A[:,i]*s[i]
    获取对 y 的独占访问
    y = y + del[i]
    释放对 y 的独占访问
    x[i] = x[i] - s[i]
  }
  ```
]

尽管 $y$ 与 $x[i]$ 之间存在瞬时的不一致（在 $y$ 更新之后、$x[i]$ 更新之前），但这一不一致无关紧要，因为每个 $x[i]$ 只由主体 $i$ 读取和更新，所以对其他主体而言，$y$ 与 $x[i]$ 实际上是同时更新的。

在参数服务器框架中，我们可以用服务器运行以下代码实现 AC-FPI：

#algo([参数服务器代码：异步坐标梯度下降])[
  #set par(first-line-indent: 0em)
  ```text
  // 服务器代码
  // 初始化 y=-b
  WHILE (未收敛) {
    WHILE (在下一次广播计划之前)
      y = y + Queue.pop()（若为空则等待直到非空）
    广播 (y)
  }
  ```
]

$m$ 个主体运行：

#algo([工作者代码：异步坐标梯度下降])[
  #set par(first-line-indent: 0em)
  ```text
  // 工作者代码
  // 初始化 x(1)=...=x(m)=0
  // Pr_i = Prox_{alpha*g_i}, G_f = f 的梯度
  WHILE (未收敛) {
    // i = 主体编号
    y << 从服务器收到的最新值
    s_i = eta*(x_i - Pr_i(x_i - alpha*A[:,i]'*G_f(y)))
    (-A[:,i]*s_i) >> 服务器的 Queue
    x_i = x_i - s_i
  }
  ```
]

若参数服务器尚未处理该工作者上一次上传到缓冲区的数据，则从参数服务器收到的 $y$ 值可能与 $x$ 不一致。为确保一致性，工作者可以等待直到收到一个带时间戳的 $y$，该时间戳证明该工作者上一次上传到缓冲区的数据已被纳入。见习题 6.3。

在每个主体总是更新同一块的计算模型中，即使所有主体能力相等且所有块的计算代价相同，独立性假设也不成立。见习题 6.1。

=== 异步 ADMM

考虑优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/m sum_(i=1)^m f_i (x) + g(x).$))

我们把该问题改写为

$ argmin_(x_1, dots, x_m, y in RR^n) 1/m sum_(i=1)^m f_i (x_i) + g(y) quad "s.t." quad underbrace(mat(I, 0, dots.c, 0; 0, I, dots.c, 0; dots.v, , dots.down, , ; 0, 0, dots.c, I), = A) mat(x_1; x_2; dots.v; x_m) - underbrace(mat(I; I; dots.v; I), = B) y = 0. $ <eq-async-admm-problem>

定义 $f(x_1, dots, x_m) = (1\/m)(f_1 (x_1) + dots.c + f_m (x_m))$。与 §3.2 一样，考虑对偶问题 $argmin_nu tilde(f)(nu) + tilde(g)(nu)$，其中 $tilde(f)(nu) = f^*(-A^top nu)$，$tilde(g)(nu) = g^*(-B^top nu)$。应用于对偶问题的 PRS 算子 (2.14) 为

#align(center, math.equation(block: true, numbering: none, $w^(k+1) = (2 Prox_(alpha tilde(f)) - bb(I))(2 Prox_(alpha tilde(g)) - bb(I)) w^k.$))

用 $eta in (0, 1)$ 对 PRS 算子取平均后的 FPI 为

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = argmin_(y in RR^n) {g(y) - ⟨sum_(j=1)^m w_j^k, y⟩ + (alpha m)/2 norm(y)^2}; \
  x_i^(k+1) = argmin_(x in RR^n) {1/m f_i (x) + ⟨x, w_i^k - 2 alpha y^(k+1)⟩ + alpha/2 norm(x)^2} quad (i = 1, dots, m); \
  w_i^(k+1) = w_i^k + 2 eta alpha(x_i^(k+1) - y^(k+1)) quad (i = 1, dots, m).$))

作变量替换 $w^k = alpha u^k$、$rho = 1\/(alpha m)$，得

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = Prox_(rho g)(1/m sum_(j=1)^m u_j^k); quad x_i^(k+1) = Prox_(rho f_i)(2 y^(k+1) - u_i^k) quad (i = 1, dots, m); quad u_i^(k+1) = u_i^k + 2 eta(x_i^(k+1) - y^(k+1)) quad (i = 1, dots, m).$))

相应的 AC-FPI 为

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = Prox_(rho g)((1\/m) hat(u)_"sum"^k); quad x_(i(k))^(k+1) = Prox_(rho f_(i(k)))(2 y^(k+1) - hat(u)_(i(k))^k); quad u_(i(k))^(k+1) = u_(i(k))^k + 2 eta(x_(i(k))^(k+1) - y^(k+1)),$))

其中

#align(center, math.equation(block: true, numbering: none, $hat(u)_(i(k))^k = u_(i(k))^(k-d_(i(k))(k)), quad hat(u)_"sum"^k = u_1^(k-d_1(k)) + dots.c + u_m^(k-d_m(k)).$))

考虑参数服务器框架。为简单起见，假设有 $p = m$ 个工作者。假设参数服务器可以访问 $Prox_(g\/(alpha m))$，第 $i$ 个主体可以访问 $u_i^k$ 与 $Prox_(f_i\/alpha)$（$i = 1, dots, m$）。我们可以用服务器运行以下代码实现 ARock：

#algo([参数服务器代码：异步 ADMM])[
  #set par(first-line-indent: 0em)
  ```text
  // 参数服务器代码
  // 初始化 u_sum=0
  WHILE (未收敛) {
    WHILE (在下一次广播计划之前)
      s = Queue.pop()（若为空则等待直到非空）
      u_sum = u_sum + s
    y = Prox_{rho*g}(u_sum/m)
    广播 (y)
  }
  ```
]

$m$ 个主体运行：

#algo([工作者代码：异步 ADMM])[
  #set par(first-line-indent: 0em)
  ```text
  // 工作者代码
  // 初始化 u[1]=...=u[m]=0
  WHILE (未收敛) {
    // i = 主体编号
    y << 从服务器收到的最新值
    x_i = Prox_{rho*f_i}(2*y - u_i)
    2*eta*(x_i - y) >> 服务器的 Queue
    u_i = u_i + 2*eta*(x_i - y)
  }
  ```
]

== 独占内存访问

现在讨论如何用原子操作与互斥锁实现独占内存访问。我们把讨论限制在浅显的层面，仅足以说明 AC-FPI 的行为与实现。关于并发编程更低层次考虑的更透彻讨论，请读者参考 [340] 等标准资源。

=== 原子操作

若在来自其他主体的竞争下，一个计算主体的整个操作保证不中断地完成（或从不开始），则称该操作是原子的；若原子操作包含多个步骤，其他主体不会观察到中间结果。在大多数现代系统中，读写单个数字（表示为 32 位或 64 位浮点数）是原子操作。

考虑所有块都是单坐标的情形，即 $m = n$ 且 $n_1 = dots.c = n_m = 1$。则我们可以如下实现 AC-FPI：

#algo([用原子操作实现 AC-FPI])[
  #set par(first-line-indent: 0em)
  ```text
  // p 个主体异步运行 while 循环
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. for j = 1,...,m
         读取 x[j]
    3. 计算 s[i] = -eta*S[i](x)
    4. x[i] += s[i]（用 compare-and-swap 实现原子性）
  }
  ```
]

在步骤 2 中，每个坐标 $x[j]$ 被一致地读取，尽管不同坐标可能有不同的延迟。

步骤 4 使用增量运算符 `+=`，定义为 `a += b` 等价于 `a = a + b`。增量运算符读取 `a` 与 `b`，计算和，并写入 `a`。尽管异步优化文献中有若干错误断言，但在许多 CPU 与 GPU 上 `+=` 往往不是原子的；当多个主体同时增量同一变量时，一个主体可能覆盖另一个主体的增量。

原子增量可以用比较并交换（compare-and-swap）实现：

#algo([原子增量])[
  #set par(first-line-indent: 0em)
  ```text
  // 原子 a += b
  do {
    old <- a
  } while (!compare_and_swap(a, old, old+b))
  ```
]

大多数现代 CPU 与 GPU 支持把比较并交换指令作为原子操作。它对应于：

#algo([compare-and-swap])[
  #set par(first-line-indent: 0em)
  ```text
  // 原子执行
  // 输入 num 按引用传递且可修改
  function compare_and_swap(num, old, new) {
    if num != old
      return false
    num <- new
    return true
  }
  ```
]

换言之，若 `num` 等于 `old`，则把 `new` 写入 `num` 并返回 `true`；否则什么都不做并返回 `false`。

在块表示多于一个坐标的一般情形中，这一做法不再有效。步骤 2 的读取不再保证一致，因为 `x[j]` 可能在读取过程中被另一个主体更新。而且通过比较并交换实现的原子增量也不再可行，因为比较并交换通常只支持大小不超过 64 位的数据类型。

=== 互斥锁

互斥锁（mutex）是用于并发编程的同步对象，具有 `lock` 与 `unlock` 两个方法。任一时刻至多有一个主体持有互斥锁。主体用 `lock()` 方法获取互斥锁。若互斥锁可用，`lock()` 立即返回并获取它。否则（若另一个主体已锁住它且尚未解锁），`lock()` 等待直到互斥锁可用，然后获取它。主体用 `unlock()` 方法释放互斥锁。`unlock()` 方法立即返回。若其他主体正在等待获取互斥锁，则其中一个等待者在解锁时获得它。互斥锁可以用比较并交换操作实现，不过通常最好依赖标准库提供的实现。

在 AC-FPI 中实现独占访问的一种低效方式如下：

#algo([用单个互斥锁实现 AC-FPI（低效）])[
  #set par(first-line-indent: 0em)
  ```text
  // 带一个互斥锁的 AC-FPI。低效！
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. mutex.lock()
       读取 x
       mutex.unlock()
    3. 计算 s[i] = eta*S[i](x)
    4. mutex.lock()
       x[i] = x[i] - s[i]
       mutex.unlock()
  }
  ```
]

用这种加锁机制，对共享变量 $x$ 的访问可能成为显著瓶颈，因为任一时刻至多允许一个主体访问 $x$。

更有效的做法是为所有块分别使用互斥锁：

#algo([每块一个互斥锁])[
  #set par(first-line-indent: 0em)
  ```text
  // 带每块互斥锁的 AC-FPI
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. for j = 1,...,m
         mutex[j].lock()
         读取 x[j]
         mutex[j].unlock()
    3. 计算 s[i] = eta*S[i](x)
    4. mutex[i].lock()
       x[i] = x[i] - s[i]
       mutex[i].unlock()
  }
  ```
]

该机制确保所有块的读写一致，同时允许多个主体并发操作不同块。然而步骤 2 仍低效，因为它阻止多个主体并发读取同一块。

=== 读者–写者锁

读者–写者锁允许并发读访问，同时强制写访问独占。下面这个类实现读者–写者锁。

#algo([读者–写者锁的实现])[
  #set par(first-line-indent: 0em)
  ```text
  class rw_lock {
    private:
      int b
      mutex MUTEX_b, MUTEX_W
    public:
      // 构造函数
      rw_lock() {
        b = 0
      }
      // 成员函数
      function read_lock() {
        MUTEX_b.lock()
        b++
        If b==1, MUTEX_W.lock()
        MUTEX_b.unlock()
      }
      function read_unlock() {
        MUTEX_b.lock()
        b--
        If b==0, MUTEX_W.unlock()
        MUTEX_b.unlock()
      }
      function write_lock() {
        MUTEX_W.lock()
      }
      function write_unlock() {
        MUTEX_W.unlock()
      }
  }
  ```
]

现在我们可以用读者–写者锁实现 AC-FPI：

#algo([用读者–写者锁实现 AC-FPI])[
  #set par(first-line-indent: 0em)
  ```text
  // 带读者–写者锁的 AC-FPI
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. for j = 1,...,m
         rw_lock[j].read_lock()
         读取 x[j]
         rw_lock[j].read_unlock()
    3. 计算 s[i] = eta*S[i](x)
    4. rw_lock[i].write_lock()
       x[i] = x[i] - s[i]
       rw_lock[i].write_unlock()
  }
  ```
]

该机制确保所有块的读写一致，允许多个主体并发操作不同块，并允许多个主体并发读取同一块。

这一读者–写者锁实现优先考虑读者：若有许多读者，写者必须等到没有读者；而若有许多写者，读者可以在其他写者等待时获取锁。为尽可能减少陈旧性，可以使用优先考虑写者的读者–写者锁。然而这种锁更复杂，允许的并发度更低。

#unnumhead[文献注记]

主证明的第一步依赖于 Lyapunov 函数的构造。该构造的主要洞见最早由 Peng、Xu、Yan 与 Yin 在 2016 年的 ARock 论文中给出 [331]。具体构造遵循 Hannah 与 Yin 2016 年的工作 [206]。建立几乎必然收敛的第二步与第三步的论证是新的。

*经典异步方法。* 求解线性方程组的异步方法最早由 Rosenfeld 于 1969 年 [367] 与 Chazan 和 Miranker 于 1969 年 [96] 提出。1983 年，Bertsekas 分析了对所有坐标与延迟选择都（几乎必然）非扩张的 FPI [35]，这一分析路线由 Tseng、Bertsekas 与 Tsitsiklis 于 1990 年推广到“伪非扩张”的 FPI [424]。然而这一设定相对严格得多，因为 ARock 假设下的 AC-FPI 是在期望意义下非扩张的。Frommer 与 Szyld 对 2000 年以前的经典异步方法作了全面综述 [162]。

*现代异步优化方法。* 可以说，异步优化方面最有影响的现代工作是 Recht、Re、Wright 与 Niu 2011 年那篇标题独特的论文“Hogwild”[368]。该文使用异步 SGD 获得实际加速，从理论上分析了收敛性，并使异步方法在机器学习中流行起来。异步 SGD 的理论收敛性质由 Chaturapruek、Duchi 与 Ré 于 2015 年进一步分析 [82]。在 Hogwild 之后，许多其他异步优化方法的研究随之展开：异步 ADMM 由 Wei 与 Ozdaglar 于 2013 年 [452] 以及 Zhang 与 Kwok 于 2014 年 [491] 研究；异步坐标下降由 Liu 等人于 2015 年 [262, 263]、Liu 与 Wright 于 2015 年 [260]、Lian、Huang、Li 与 Liu 于 2015 年 [233] 以及 Hsieh、Yu 与 Dhillon 于 2015 年 [207] 研究；异步 SAGA 由 Leblond、Pedregosa 与 Lacoste-Julien 于 2017 年 [249, 320] 研究；非凸异步方法由 Cannelli、Scutari、Facchinei 与 Kungurtsev 于 2016 年和 2017 年 [108, 83] 研究；异步邻近交替线性化极小化由 Davis 于 2016 年 [123] 研究；最后，异步不动点迭代与单调算子方法由 Peng、Xu、Yan 与 Yin 在 2016 年的“ARock 论文”中研究 [331]。这些工作都依赖有界延迟假设。带无界延迟的 ARock 由 Hannah 与 Yin 于 2018 年研究 [206]。无界延迟假设的部分合理性来自 Peng、Xu、Yan 与 Yin 2019 年的工作，他们报告在某些设定下异步延迟经验上服从 Poisson 分布 [332]。Hannah 与 Yin 于 2017 年证明，在 ARock 假设与某种计算模型下，AC-FPI 在理论上通过执行更多迭代提供加速，每次迭代单独带来的改进并不比同步迭代差太多 [205]。带无界延迟的异步优化也在机器学习背景下由 Zhou 等人于 2018 年研究 [495]。

我们的分析关键依赖于对 $k = 0, 1, dots$ 的 $i(k)$ 与 $d(k)$ 之间的独立性假设；但正如 §6.1.1 所讨论的，这一假设并不总是现实。若干先前工作放宽了这一假设，但只能证明较弱的结果 [390, 84, 249]。

*系统层面的讨论。* 如 §6.3 与 §6.5 所讨论，异步方法的分析与算法如何实现和执行这一更低层面的考量密不可分。参数服务器框架由机器学习社区引入，Smola 与 Narayanamurthy 2010 年的论文 [398] 以及 Li 等人 2014 年的论文 [226] 是早期文献。对经典并发（异步）编程透彻处理感兴趣的读者可参考 Raynal 的书 [340]。事实上，§6.5.3 的伪代码取自 [340, 第 76 页]。

#unnumhead[习题]

#exer("6.1")[独立性的破坏。考虑在参数服务器框架上实现的 §6.4.1 异步坐标梯度下降。在该设定中，$m$ 个主体或工作者被分配给 $m$ 个块，没有块的随机选择。为什么 $i(k)$ 与 $d(k)$ 不独立？为什么 $i(0), i(1), dots$ 不是独立序列？]

#exer("6.2")[延迟可和性条件。定义 $tau(k) = max_(i=1,...,m) d_i (k)$。设 $epsilon > 0$。假设对一切 $k = 0, 1, dots$，

  #align(center, math.equation(block: true, numbering: none, $EE[tau(k)^(5 + epsilon) | d(k-1), dots, d(0), i(k-1), dots, i(0)] < C < infinity,$))

  其中 $C$ 是不依赖于 $k$ 的常数。证明存在不增序列 $Q_ell in [0, 1]$（$ell = 0, 1, dots$）满足 (6.2)。]

#exer("6.3")[用于一致性的时间戳。考虑在参数服务器框架上实现的 §6.4.1 异步坐标梯度下降。$y$ 与 $x$ 之间的不一致何时会出现？假设参数服务器在广播 $y$ 的同时广播一个时间戳，指明服务器收到最后一次被纳入 $y$ 的更新的时间。工作者如何利用这一信息确保 $y$ 与 $x$ 之间的一致性？]

#exer("6.4")[非均匀选择概率。假设 ARock 假设作如下修改：$i(0), i(1), dots$ 独立同分布，且 $Pr[i(k) = j] = p_j$（$j = 1, dots, m$），其中 $p_1, dots, p_m >= 0$ 且 $sum_(i=1)^m p_i = 1$。证明 AC-FPI

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - eta/p_(i(k)) bb(S)_(i(k)) x^(k-d(k))$))

  收敛。]

#exer("6.5")[迭代点的读后标记。我们曾定义当主体完成对 $x$ 变量的写入时迭代计数加 1，称这一迭代点定义为写后标记。若各块的计算代价不相等，则在写后标记下 $i(k)$ 与 $d(k)$ 可能相关。考虑 AC-FPI

  ```text
  // p 个主体异步运行 while 循环
  // x 与 s 是共享内存中的向量
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. 读取 x
    3. 计算 s[i] = eta*S[i](x)
    4. 独占地读取 x[i] 并写 x[i] = x[i] - s[i]
  }
  ```

  采用读后标记：从 $k = 0$ 开始，当主体完成步骤 1 时迭代计数从 $k$ 加到 $k+1$，令 $hat(x)^k$ 为此次增量之前读取的 $x$ 副本。从 $x^0$ 开始，通过 $x^(k+1) = x^k - eta bb(S)_(i(k)) hat(x)^k$ 顺序定义 $x^1, x^2, dots$。

  (a) 即使主体不并发执行步骤 4，“迭代点” $x^0, x^1, dots$ 也未必表示共享内存中 $x$ 在某些时刻的状态。解释原因。
  (b) 我们不再能定义延迟向量 $d(k)$ 使 $hat(x)^k = x^(k-d(k))$。为什么？
  *提示。* 考虑 $x^k = x^0 + sum_("前 k 次更新")$，$hat(x)^k = x^0 + sum_("第 k 次读取之前完成的更新")$。
  (c) 默认情况下步骤 2 读取整个向量 $x$。若 $S[i](x)$ 并不依赖全部 $x$，而我们只读取计算 $S[i](x)$ 所需的 $x$ 分量，则 $i(k)$ 与 $hat(x)^k$ 可能不再条件独立。解释原因。
  *注记。* 这种“读后”标记技术由 Leblond、Pedregosa 与 Lacoste-Julien 引入 [249]。]

#exer("6.6")[读后标记的收敛分析。考虑习题 6.5 的读后标记。为分析在 ARock 假设下由读后标记数学描述的 AC-FPI 的收敛性，应如何修改定理 3 证明的第一步？]

#exer("6.7")[带读后标记的扩展坐标友好算子。设 $bb(T) : RR^n -> RR^n$ 是扩展坐标友好算子，辅助量 $y(x) = A x$。考虑习题 6.5 的写后与读后标记。考虑如下代码，它与 §6.2 的代码几乎相同，但在强制独占访问的方式上不同。

  ```text
  // p 个主体异步运行 while 循环
  // x, y, s 在共享内存中
  WHILE (未收敛) {
    1. 从 Uniform{1,2,...,m} 中选择 i
    2. 读取 x, y
    3. 利用 y 计算 s[i] = eta*S[i](x)
    4. dy[i] = A[:,i]*s[i]
    5. 获取对 y 的独占访问
       读取 y 并写 y = y - dy[i]
       释放对 y 的独占访问
    6. 获取对 x[i] 的独占访问
       读取 x[i] 并写 x[i] = x[i] - s[i]
       释放对 x[i] 的独占访问
  }
  ```

  “获取”与“释放”可以通过为 $y, x[1], dots, x[m]$ 各创建一个互斥锁并加锁/解锁来实现。
  (a) 在写后标记下，为什么 $x$ 与 $y$ 不一致？
  (b) 在读后标记下，为什么不一致被消除？]
