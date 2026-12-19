#import "../template.typ": *
#import "../figures.typ": *

= #strong[QMA]~与局域哈密顿量问题
== 量子Merlin-Arthur（#strong[QMA]）
我们可以将复杂性类 #strong[NP]~视为对高效可验证证明这一标准概念的形式化。 例如，为了证明给定的公式 $phi.alt$ 是可满足的，我们可以给出满足该公式的赋值：这很容易验证，但很难找到（除非 #strong[P]=#strong[NP]）。 #strong[NP]-完全性理论表明，许多截然不同的计算问题（可满足性、TSP、整数线性规划等）本质上是相同的计算问题，因为在确定性多项式时间内，其中一个问题的实例可以轻松转化为另一个问题的实例。

通过允许证明者和验证者使用随机性并允许一定的错误概率（比如 1/3），我们可以稍微放宽证明的概念。对于每个 $x in L$，证明者应该能够提供一个多项式大小的证明或"见证（witness）"，使得随机化验证者相信（概率为 $gt.eq 2 \/ 3$）$x in L$；而对于 $x in.not L$，无论证明者发送什么声称的"见证"，验证者接受的概率都最多为 $lt.eq 1 \/ 3$。 由于历史原因~\[35\]，对应于这种~$L$ 的复杂性类被称为 #emph[Merlin-Arthur]（#strong[MA]），其中 Merlin 指的是全知全能的证明者，Arthur 指的是理应验证 Merlin 证明的凡人国王（即采用随机化和多项式时间的国王）。

量子 Merlin-Arthur（#strong[QMA]）是 #strong[NP] 的严格量子对应物。 我们在上一章中已经提到过它，但让我们在这里正式定义 #strong[QMA]~。 与 #strong[NP] 不同（后者由语言~$L$ 组成，其中每个字符串 $x$ 要么属于、要么不属于 $L$），#strong[QMA]~是一类 #emph[承诺问题]。承诺问题 $L$ 将所有二进制字符串构成的集合 ${ 0 \, 1 }^(*)$ 划分为 $L_1$、$L_0$ 和 $L_(*)$。算法被"承诺"它永远不会接收来自 $L_(*)$ 的输入；如果它收到了来自 $L_b$ 对应 $b in { 0 \, 1 }$ 的输入，那么它必须判定~$b$。通常的语言则是满足 $L_(*) = nothing$ 的承诺问题。

#thm-box("定义", 1, fill: rgb("#f8f5ee"), bar: rgb("#8a6d3b"), [

如果存在一个由具有两个输入寄存器和一个输出量子比特的多项式大小量子电路组成的统一族 ${ C_n }$，以及一个多项式 $w$（代表"见证长度"），使得对于所有的 $x in { 0 \, 1 }^(*)$，承诺问题 $L = \( L_1 \, L_0 \, L_(*) \)$ 属于类 #strong[QMA]：

- 如果 $x in L_1 ∩ { 0 \, 1 }^n$，则存在一个 $w \( n \)$-量子比特 态 $\| psi chevron.r$（即"证明"或"见证"态），使得当在 $x \, \| psi chevron.r$ 上运行电路 $C_n$ 时，它以概率 $gt.eq 2 \/ 3$ 输出 1。

- 如果 $x in L_0 ∩ { 0 \, 1 }^n$，则对于每一个 $w \( n \)$-量子比特 态 $\| psi chevron.r$，当在 $x \, \| psi chevron.r$ 上运行电路 $C_n$ 时，它以概率 $lt.eq 1 \/ 3$ 输出 1。

])

如果我们强制 $\| psi chevron.r$ 是经典的，我们就会得到一个名为 #strong[QCMA] 的类。如果我们进一步强制验证者是经典的，我们就会得到 #strong[MA]。 如果我们再将成功概率 $2 \/ 3$ 替换为 1，我们就会得到 #strong[NP]。 #footnote[正如上一章所提到的，在 #strong[QMA]~中要求成功概率为 1 而不是 2/3（就像在 #strong[NP] 中那样）会导致一个令人不满意的复杂性类，因为它取决于所使用的基本门集合。] 因此，$bold("NP") subset.eq bold("MA") subset.eq bold("QCMA") subset.eq bold("QMA")$ 可以直接从定义中得出。 人们普遍认为 #strong[MA]=#strong[NP]~\[167\]，其原因与我们相信 #strong[BPP]=#strong[P]~\[147\] 的原因类似。 然而，人们强烈认为 #strong[QMA]~是一个比 #strong[NP] 更大的类，这意味着"量子证明"能够证明比经典证明更多的东西。此外，正如我们稍后将看到的，我们可以识别出重要的 #strong[QMA]-完全问题，它们没有一个在 #strong[NP]~中（除非 #strong[NP]=#strong[QMA]）。

我们在这里相当任意地将错误概率固定为 1/3。我们可以像对待随机化算法那样，轻松地将其缩小到更小的 $delta$：重复该协议 $O \( log \( 1 \/ delta \) \)$ 次，并输出这些运行结果中占多数的输出比特（见 附录 B.2）。 如果采用最朴素的做法，我们在每次运行中都需要一个新的见证态 $\| psi chevron.r$，因为在每次运行中产生验证者输出比特的测量会使状态坍缩。这里必须谨慎对待可靠性，因为证明者可以发送一个大的纠缠态，而不是各个运行的见证态的张量积；然而，证明这并不能帮助证明者并不是太难。 这种方法增加了验证者的运行时间，同时也使所需的见证大小 $w \( n \)$ 增加了 $O \( log \( 1 \/ delta \) \)$ 倍。 然而，Marriott 和 Watrous~\[197\] 提出了一种优美且相当令人惊讶的技术（我们在此不作解释），它使用相同的见证态实现了相同的错误缩减 #emph[！]在该放大协议中，验证者的运行时间仍会增加 $O \( log \( 1 \/ delta \) \)$ 倍，但见证大小保持 $w \( n \)$ 不变。

== 局域哈密顿量问题
最具代表性的 #strong[NP]-完全问题是可满足性问题（SAT）：给定一个包含 $n$ 个布尔变量 $x_1 \, dots.h \, x_n$ 的公式 $phi.alt \( x_1 \, dots.h \, x_n \)$，#footnote[为了与文献保持一致，我们现在用 $n$ 表示布尔变量的数量，而不是输入的实际长度（输入长度将是描述实例所需的比特数~$phi.alt$$n$，它会比现在的 $n$ 更大）。不过，输入长度应当至多是 $n$ 的多项式。] 判定是否存在对 $x_1 \, dots.h \, x_n$ 的真值赋值，使得该公式为真。著名的 Cook-Levin 定理~\[97, 177\] 表明这是 #strong[NP]-完全的。

其中的一个特殊情况是 $k$-SAT，我们限制公式 $phi.alt$ 是子句的合取（conjunction），其中每个子句是 $k$ 个文字的析取（disjunction）（文字是一个变量 $x_i$ 或其否定）。例如，以下是一个包含 4 个子句、作用于 $n = 5$ 个布尔变量的 3-SAT 实例：

#eqblock("(14.1)", $ \( x_1 or not x_2 or x_3 \) and \( not x_1 or x_2 or x_5 \) and \( not x_2 or not x_3 or not x_5 \) and \( x_3 or x_4 or not x_5 \) . $)

众所周知，当 $k gt.eq 3$ 时，$k$-SAT 仍然是 #strong[NP]-complete 的，而 $2$-SAT 实际上在 #strong[P] 中。

让我们尝试以一种"更具量子色彩"的方式重新表述 $k$-SAT，方法是将它与某个特定哈密顿量的最小特征值联系起来，该哈密顿量在计算基下是对角化的（回想自 第 9.1 节，物理系统的哈密顿量是对应于总能量的可观测量）。为具体起见，我们固定 $k = 3$。考虑一个子句 $C = x_1 or not x_2 or x_3$。它有一个不满足的赋值，即 $x_1 = 0$、$x_2 = 1$、$x_3 = 0$。让我们为该子句关联以下对角哈密顿量： $ H_C = mat(delim: "(", 0, , , , , , , ; #none, 0, , , , , , ; #none, , 1, , , , , ; #none, , , 0, , , , ; #none, , , , 0, , , ; #none, , , , , 0, , ; #none, , , , , , 0, ; #none, , , , , , , 0) $ 请注意，数字 1 位于由 $x_1 x_2 x_3 = 010$ 索引的位置上，而 $C$ 是该子句唯一的不满足赋值。可以把 $H_C$ 想像成：如果 $x$ 没有满足子句 $C$，就给 $x$ 赋予一个大小为 1 的"惩罚"。通过对其他 $n - 3$ 个量子比特的恒等算符做张量积，我们将 $H_C$ 隐式地视为一个 $n$-量子比特 哈密顿量。 通过这种方式，如果子句 $C$ 被赋值 $x$ 满足，我们有 $chevron.l x \| H_C \| x chevron.r = 0$，如果不满足，则有 $chevron.l x \| H_C \| x chevron.r = 1$。

现在假设我们有一个 3-SAT 公式 $phi.alt = C_1 and dots.h.c and C_m$，它是 $m$ 个子句的合取，每个子句包含 3 个文字。我们为它关联以下哈密顿量： $ H_phi.alt = sum_(j = 1)^m H_(C_j) . $ 请注意，$H_phi.alt$ 的特征值位于区间~$\[ 0 \, m \]$ 内，并且 $H_phi.alt$ 是一个 #emph[3-局域]哈密顿量：每一项都仅对其中的 3 个量子比特产生非平凡作用（更一般地，如果我们从一个 $k$-SAT 实例开始，那么 $H_phi.alt$ 就是 $k$-局域的）。还要注意，赋值 $x in { 0 \, 1 }^n$ 的"能量"为 $ chevron.l x \| H_phi.alt \| x chevron.r = sum_(j = 1)^m chevron.l x \| H_(C_j) \| x chevron.r \, $ 这恰好计算了在赋值 $x$ 下未满足子句的数量。$H_phi.alt$ 的"最小能量"（最低特征值 $lambda_min$）等于未满足子句的最小数量（$= m -$ 即满足子句的最大数量）。 特别是，$phi.alt$ 是可满足的，当且仅当 $lambda_min = 0$。

上述哈密顿量是对角化的，因此相当"经典"，因为它是对角 3-局域项的和。如果取而代之，我们允许这些项是任意的 3-局域（甚至 $k$-局域）哈密顿量，我们就来到了本章的核心问题。

#thm-box("定义", 2, fill: rgb("#f8f5ee"), bar: rgb("#8a6d3b"), [

#emph[$k$-局域哈密顿量问题] 如下：给定一个 $n$-量子比特 哈密顿量的经典描述

#eqblock("(14.2)", $ H = sum_(j = 1)^m H_j $)

其中每个 $H_j$ 都是 $k$-局域的（即它仅对 $n$ 个量子比特中的 $k$ 个产生非平凡作用）且 $0 prec.curly.eq H_j prec.curly.eq I$，并给定满足 $b - a gt.eq 1 \/ upright("poly") \( n \)$ 的参数 $a \, b in \[ 0 \, m \]$，承诺 $H$ 的最小特征值 $lambda_min$ 要么是 $lt.eq a$，要么是 $gt.eq b$，判定究竟属于哪一种情况。

])

请注意，这是一个承诺问题：形如 式 (14.2) 的某些 $H$ 其 $lambda_min$ 在 $\( a \, b \)$ 中，因此不满足承诺。这些实例将构成该承诺问题的集合 $L_(*)$，而"$lt.eq a$"实例将构成 $L_1$，"$gt.eq b$"实例将构成 $L_0$。 输入 $H$ 是一个 $2^n times 2^n$ 矩阵，但由于它是 $k$-局域的，我们不需要按字面意思完整描述它。相反，作为输入给出的 $H$ 的描述将仅由以下内容组成：作为 $2^k times 2^k$ 矩阵（包含 $m dot.op 2^(2 k)$ 个复数）的各个 $m$ 项，以及 $m ceil.l log binom(n, k) ceil.r$ 个比特，用于告知我们 $m$ 个项中的每一项分别作用于哪 $k$ 个量子比特上。 因此，如果 $m = upright("poly") \( n \)$、$k = O \( log n \)$ 并且每个复数条目都用 $upright("poly") \( n \)$ 个比特来表示，那么实际的输入长度就是 $upright("poly") \( n \)$ 比特。

假设每个 $H_j$（从而也包括 $H$）都是半正定的，这并非本质要求。如果我们转而从较弱的条件 $- I prec.curly.eq H_j prec.curly.eq I$ 开始，通过定义半正定矩阵 $H'_j = \( H_j + I \) \/ 2$，我们就可以得到一个实例，其中 $0 prec.curly.eq H'_j prec.curly.eq I$$lambda_min$ 且 $H = sum_j H_j$ 的最小特征值与 $H' = sum_j H'_j$ 的最小特征值 $lambda'_min$ 之间存在简单的关系，即 $lambda'_min = \( lambda_min + m \) \/ 2$。 这使我们能够对负能量进行建模。

最小特征值 $lambda_min$ 被称为哈密顿量的"基态能量"：如果我们把一个由 $H$ 控制的 $n$-量子比特 系统冷却到温度 0，这就是我们得到的一个或多个状态的能量。 区分 $lambda_min lt.eq a$ 和 $lambda_min gt.eq b$ 本质上等价于将 $lambda_min$ 近似到加性误差 $O \( b - a \)$ 以内（见 习题 14.3）。 获取关于 $lambda_min$ 的信息，以及更普遍地获取关于 ~$H$ 的最低特征值和"基态"（对应特征值 $lambda_min$ 的本征态）结构的信息，对于物理学和化学中的许多问题都至关重要，例如确定材料在低温下的性质（包括超导等理解尚不充分的现象）以及化学反应的反应速率。计算科学中的大量工作都致力于为对应于感兴趣物理系统的特定哈密顿量求解这类问题。 对于小的 $k$，此类哈密顿量通常确实是 $k$-局域的（至少近似如此），因为粒子往往只对其附近的粒子产生显著影响。

不幸的是，对于 $k gt.eq 2$ 且 $a$ 与 $b$ 之间具有非常大的间隙（gap）的情况，局域哈密顿量问题已经是 #strong[NP]-hard 的了。这可以从我们上面从 SAT 的转化中得出：我们可以将一个 2-SAT 实例 $phi.alt$ 转换为 2-局域哈密顿量 $H_phi.alt$，其中 $lambda_min = m -$ 代表满足子句的最大数量。计算满足子句的最大数量被称为 MAX-2-SAT 问题，并且已知在其取值相差 $Omega \( m \)$ 的不同值之间进行区分是一个 #strong[NP]-hard 问题~\[143\]。由于普遍认为 $bold("NP") subset.eq.not bold("BQP")$，量子计算机通常不太可能高效地求解局域哈密顿量问题。 更糟糕的是，正如我们接下来将看到的，事实证明 $k$-局域哈密顿量对于复杂性类 #strong[QMA]~是完全的（该类推测比 #strong[NP] 更大），即使对于 $k gt.eq 2$ 也是如此，但 $a$ 与 $b$ 之间的间隙是多项式级小的。

== 局域哈密顿量问题是 #strong[QMA]-complete 的
在本节中，我们将证明 $k$-局域哈密顿量是一个 #strong[QMA]-complete 问题，从而证明 Cook-Levin 定理的量子对应物。

首先，不难看出该问题属于 #strong[QMA]$\| psi chevron.r$。实例 $x in L_1$ 的见证 $lt.eq a$ 会是一个基态，并且有几种有效的方法来近似其能量，以验证它确实是 $lt.eq a$ 而不是 $gt.eq b$（见 习题 14.4）。

其次，我们需要证明 $k$-局部哈密顿量问题是 #strong[QMA]-困难的，这意味着 #strong[QMA]~中的任何其他问题都可以归约到它。因此，考虑如 定义 1 中所述的任意 $L = \( L_1 \, L_0 \, L_(*) \) in bold("QMA")$，并固定一个 $n$-比特的输入 $x in L_1 union L_0$。我们希望将电路 $C_n$ 转换为哈密顿量 $H$，使得当且仅当 $C_n$ 在某些状态 $\| psi chevron.r$ 上具有高接受概率时，$H$ 才具有较小的特征值。 我们假设错误概率为 $lt.eq 1 \/ 4 T$ 而非 $1 \/ 3$。

电路 $C_n$ 作用于 $n + s + w \( n \)$ 个量子比特，其中前 $n$ 个量子比特包含固定的经典输入 $x$（为简洁起见，下文将省略），电路使用 $s$ 个工作空间量子比特（初始状态为 $\| 0 chevron.r$），第三个寄存器包含所谓的 $w \( n \)$-量子比特见证状态。 由于 $C_n$ 由若干 $T = upright("poly") \( n \)$ 门组成，我们可以将其写成乘积 $C_n = U_T dots.h.c U_1$，其中每个 $U_t$ 是作用于 1 个或 2 个量子比特的基本门，并与其他量子比特上的恒等算符张量积。对于给定的 $w \( n \)$-量子比特状态 $\| psi chevron.r$，令 $\| psi_0 chevron.r = \| 0^s chevron.r \| psi chevron.r$ 和 $\| psi_t chevron.r = U_t \| psi_(t - 1) chevron.r$ 对于 $t in \[ T \]$ 分别为算法的初始状态、中间状态和最终状态。 电路的输出量子比特是通过在计算基下测量最终状态 $\| psi_T chevron.r$ 的第一个量子比特获得的。

现在我们将描述一个"跟踪"该状态的哈密顿量 $H$，它会对偏离状态序列 $\| psi_0 chevron.r \, dots.h \, \| psi_T chevron.r$ 的每一步给予"惩罚"，同时也会对最终测量中的 0 输出给予惩罚。 除了 $U$ 作用的寄存器外，我们还将增加另一个由 $log \( T + 1 \)$ 个量子比特组成的寄存器，其作用类似于"时钟"，范围从 $0$ 到 $T$（为简化起见，假设 $T + 1$ 是 2 的幂）。 我们将前 $s + w \( n \)$ 个量子比特的下标设为 ${ 1 \, dots.h \, s + w \( n \) }$ 中的整数，并将时钟寄存器的下标设为 '$C$'。

定义 $ H_("初始") & = & sum_(i = 1)^s \| 1 chevron.r chevron.l 1 \|_i ⊗ \| 0 chevron.r chevron.l 0 \|_C\
H_t & = & 1 / 2 (I ⊗ \( \| t - 1 chevron.r chevron.l t - 1 \|_C + \| t chevron.r chevron.l t \|_C \) - U_t ⊗ \| t chevron.r chevron.l t - 1 \|_C - U_t^(*) ⊗ \| t - 1 chevron.r chevron.l t \|_C) \, "对" t in \[ T \]\
H_("终止") & = & \| 0 chevron.r chevron.l 0 \|_1 ⊗ \| T chevron.r chevron.l T \|_C\
H & = & H_("初始") + sum_(t = 1)^T H_t + H_("终止") . $ $H$ 中的项数为 $m = s + T + 1$。 该哈密顿量 $H$ 背后的思想是：$H_("初始")$ 检查当且仅当时钟寄存器为 0 时，$s$ 个工作空间量子比特是否全为 0（如果这些工作空间量子比特中有 1，则给予"能量惩罚"）；$H_t$ 检查 $U_t$ 是否在第 $t$ 步被正确应用（因子 $1 \/ 2$ 是为了确保 $H_t prec.curly.eq 1$）；$H_("终止")$ 检查最终状态中的输出量子比特是否为 1（如果为 0，则给予惩罚）。 由于时钟寄存器使用 $ceil.l log \( T + 1 \) ceil.r$ 个比特，且每个门 $U_t$ 最多作用于 2 个量子比特，因此 $H$ 的局部性为 $k = ceil.l log \( T + 1 \) ceil.r + 2 = O \( log n \)$。我们稍后会将其归约到一个常数。

=== 完备性与可靠性
现在我们希望通过考虑上述哈密顿量 $H$ 的最小特征值 $lambda_min$ 来证明我们可以区分 $x in L_1$ 和 $x in L_0$。 首先，对于

我们想要证明如果 $x in L_1$，则存在一个具有较小特征值的状态。 由于 $x in L_1$，存在一个 $w \( n \)$-量子比特见证状态 $\| psi chevron.r$，它引导 $U$ 以初始状态 $\| psi_0 chevron.r = \| 0^s chevron.r \| psi chevron.r$ 接受（即输出 1）的概率为 $gt.eq 1 - 1 \/ 4 T$。 考虑以下状态： $ \| psi' chevron.r = 1 / sqrt(T + 1) sum_(t = 0)^T \| psi_t chevron.r \| t chevron.r . $ 该状态有时被称为电路 $U$ 的"历史状态"，你可以将其视为经典 SAT 中满足赋值的量子模拟。它忠实地"跟踪"了计算的中间状态。 这意味着 $\| psi' chevron.r$ 从 $H_("初始")$ 以及每个 $H_t$ 处获得的惩罚均为 0。由于获得（错误）测量结果 0 的概率为 $lt.eq 1 \/ 4 T$，我们有 $ lambda_min lt.eq chevron.l psi' \| H \| psi' chevron.r = frac(1, T + 1) chevron.l psi_T \| chevron.l T \| thin H_("终止") thin \| psi_T chevron.r \| T chevron.r = frac(1, T + 1) chevron.l psi_T \| (\| 0 chevron.r chevron.l 0 \|_1 ⊗ I) \| psi_T chevron.r lt.eq frac(1, 4 T \( T + 1 \)) := a . $ 其次，为了证明 ，我们将证明如果 $x in L_0$，则 $lambda_min$ 至少为 $b := 2 a$。 考虑任何所谓的见证状态 $\| psi' chevron.r$。我们可以将其写为 $ \| psi' chevron.r = sum_(t = 0)^T alpha_t \| phi.alt_t chevron.r \| t chevron.r $ 其中 $alpha_t$ 为非负实数，$\| phi.alt_t chevron.r$ 为归一化状态。 注意

#eqblock("(14.3)", $ chevron.l psi' \| H_t \| psi' chevron.r & = \( alpha_(t - 1) chevron.l phi.alt_(t - 1) \| chevron.l t - 1 \| + alpha_t chevron.l phi.alt_t \| chevron.l t \| \) thin H_t thin \( alpha_(t - 1) \| phi.alt_(t - 1) chevron.r \| t - 1 chevron.r + alpha_t \| phi.alt_t chevron.r \| t chevron.r \)\ & = 1 / 2 (alpha_(t - 1)^2 + alpha_t^2 - alpha_(t - 1) alpha_t chevron.l phi.alt_t \| U_t \| phi.alt_(t - 1) chevron.r - alpha_(t - 1) alpha_t chevron.l phi.alt_(t - 1) \| U_t^(*) \| phi.alt_t chevron.r)\ & = 1 / 2 ∥alpha_t \| phi.alt_t chevron.r - alpha_(t - 1) U_t \| phi.alt_(t - 1) chevron.r∥^2 . $)

因此直观上，假设 $alpha_t approx alpha_(t - 1)$，哈密顿量项 $H_t$ 给出的能量惩罚与 $\| phi.alt_t chevron.r$ 偏离 $U_t \| phi.alt_(t - 1) chevron.r$ 的程度成正比，即偏离了 $C_n$ 中第 $t$ 个门的正确应用。

为了便于陈述，我们现在做出以下三个简化假设。 #footnote[习题 14.5 表明这不失一般性，尽管如果我们放弃这三个假设并考虑下一节中的一元时钟，$b - a$ 的下界会变成一个更差的多项式（$1 \/ T^6$ 而非 $1 \/ T^2$）。]

- 所有 $alpha_t$ 都等于 $1 \/ sqrt(T + 1)$，正如它们在历史状态中那样。这个假设是合理的，因为 $\| phi.alt_t chevron.r$ 和 $U_t \| phi.alt_(t - 1) chevron.r$ 的范数均为 1，所以 $alpha_t$ 和 $alpha_(t - 1)$ 之间的差异只会使 式 (14.3) 的惩罚更大。

- $\| phi.alt_0 chevron.r$ 以 $s$ 个 0 开始，因此 $\| phi.alt_0 chevron.r = \| 0^s chevron.r \| psi chevron.r$ 对于某个 $w \( n \)$-量子比特状态 $\| psi chevron.r$ 成立。这是合理的，因为如果 $\| phi.alt_0 chevron.r$ 显著偏离这种形式，那么 $H_("初始")$ 将给出巨大的能量惩罚。

- $\| phi.alt_T chevron.r$ 的接受概率接近 1。这是合理的，因为如果 $\| phi.alt_T chevron.r$ 的接受概率较低，那么 $H_("终止")$ 将给出巨大的能量惩罚。

由于第二项以及 $x in L_0$ 的事实，状态 $C_n \| phi.alt_0 chevron.r$ 的接受概率必须接近 0。与第三项比较可知，$\| phi.alt_T chevron.r$ 和 $C_n \| phi.alt_0 chevron.r$ 必须几乎正交，因此它们的距离接近 $sqrt(2)$，特别是至少为 1。这意味着 $ 1 & lt.eq ∥\| phi.alt_T chevron.r - C_n \| phi.alt_0 chevron.r∥ = ∥sum_(t = 1)^T U_T dots.h.c U_(t + 1) \| phi.alt_t chevron.r - U_T dots.h.c U_t \| phi.alt_(t - 1) chevron.r∥\
 & lt.eq sum_(t = 1)^T ∥U_T dots.h.c U_(t + 1) \| phi.alt_t chevron.r - U_T dots.h.c U_t \| phi.alt_(t - 1) chevron.r∥ = sum_(t = 1)^T ∥\| phi.alt_t chevron.r - U_t \| phi.alt_(t - 1) chevron.r∥ . $ 这里第一个等号使用了伸缩和，第二个不等式是三角不等式，最后一个等号是因为算符范数是酉不变的（$∥U v - U w∥ = ∥v - w∥$）。

利用 式 (14.3) 和 $alpha_t = alpha_(t - 1) = 1 \/ sqrt(T + 1)$ 以及柯西-施瓦茨不等式，我们现在得到： $ chevron.l psi' \| H \| psi' chevron.r & gt.eq sum_(t = 1)^T chevron.l psi' \| H_t \| psi' chevron.r = frac(1, 2 \( T + 1 \)) sum_(t = 1)^T ∥\| phi.alt_t chevron.r - U_t \| phi.alt_(t - 1) chevron.r∥^2\
 & gt.eq frac(1, 2 T \( T + 1 \)) (sum_(t = 1)^T ∥\| phi.alt_t chevron.r - U_t \| phi.alt_(t - 1) chevron.r∥)^2 gt.eq frac(1, 2 T \( T + 1 \)) = b . $ 因此，如果 $x in L_0$，则 $lambda_min = min_(\| psi' chevron.r) chevron.l psi' \| H \| psi' chevron.r gt.eq b$。如果 $x in L_1$，则历史状态证明了 $lambda_min lt.eq a = 1 \/ \( 4 T \( T + 1 \) \)$。 我们还有 $b - a = a = 1 \/ \( 4 T \( T + 1 \) \) gt.eq 1 \/ upright("poly") \( n \)$，符合要求。

=== 降低局部性
上述 $H$ 的构造（以历史状态作为 $x in L_1$ 的见证）归功于 Kitaev \[165\]，他受到了 Feynman \[117\] 早期时钟构造的启发（我们的可靠性证明与 Kitaev 的略有不同）。他还证明了通过将时钟表示为 #emph[一元]，可以将局部性从 $O \( log n \)$ 降低到 5：$t = 0$ 现在表示为 $\| 0^T chevron.r_C$，$t = 1$ 表示为 $\| 10^(T - 1) chevron.r_C$，$t = 2$ 表示为 $\| 110^(T - 2) chevron.r_C$，等等。这现在需要 $T$ 个量子比特来表示时钟，而不是 $ceil.l log \( T + 1 \) ceil.r$。将时钟的第 $t$ 个量子比特记为 '$C_t$'，对于 $t in \[ T \]$，$H$ 中的先前项现在变为 $ H_("初始") & = & sum_(i = 1)^s \| 1 chevron.r chevron.l 1 \|_i ⊗ \| 0 chevron.r chevron.l 0 \|_(C_1)\
H_t & = & 1 / 2 \(I ⊗ \| 100 chevron.r chevron.l 100 \|_(C_(t - 1) \, C_t \, C_(t + 1)) + I ⊗ \| 110 chevron.r chevron.l 110 \|_(C_(t - 1) \, C_t \, C_(t + 1)) +\
 &  & med med - U_t ⊗ \| 110 chevron.r chevron.l 100 \|_(C_(t - 1) \, C_t \, C_(t + 1)) - U_t^(*) ⊗ \| 100 chevron.r chevron.l 110 \|_(C_(t - 1) \, C_t \, C_(t + 1))\)\
H_("终止") & = & \| 0 chevron.r chevron.l 0 \|_1 ⊗ \| 1 chevron.r chevron.l 1 \|_(C_T)\
 $ （$H_1$ 和 $H_T$ 的形式与上述 $H_t$~略有不同，因为时钟寄存器分别从那里开始和结束。） 我们还添加了以下内容，以惩罚不符合一元数"1 后跟 0"格式的 $T$-比特时钟寄存器： $ H_("时钟") & = & sum_(t = 1)^(T - 1) \| 01 chevron.r chevron.l 01 \|_(C_t \, C_(t + 1)) . $ 注意，哈密顿量中的项现在最多只"接触"5 个量子比特：特别是，每个 $H_t$ 接触 1 或 2 个量子比特用于门 $U_t$，以及 3 个时钟量子比特。 这表明 $k$-局部哈密顿量问题对于 $k gt.eq 5$ 是 #strong[QMA]-完备的。 随后，Kempe、Kitaev 和 Regev \[156\] 证明了 $k$-局部哈密顿量问题对于 $k = 2$ 已经是 #strong[QMA]-完备的（与 $2$-SAT 不同，后者属于 #strong[P]）。

所有这些结果都假设了一个多项式级小的间隙 $b - a$。 直观上，如果 $a$ 和 $b$ 之间的间隙变大，局部哈密顿量问题会变得更容易，因为 1-实例和 0-实例相距更远，应该更容易区分。人们可能会问，如果 $b - a gt.eq Omega \( m \)$ 而非 $gt.eq 1 \/ upright("poly") \( n \)$，$k$-局部哈密顿量问题是否仍然是 #strong[QMA]-完备的。由于与 第 14.2 节 末尾提到的 MAX-2-SAT 的联系，我们知道它对于所有 $k gt.eq 2$ 至少是 #strong[NP]-困难的，但它是否也是 #strong[QMA]-困难的，是哈密顿复杂性领域中一个长期未决的问题 \[124\]，被称为"量子 PCP 猜想" \[7\]。

== #strong[QMA] 中的其他有趣问题
#strong[NP]-完备性成为计算机科学中一个突出概念的主要原因是，许多有趣且具有实际意义的计算问题都是 #strong[NP]-完备的：可满足性问题、旅行商问题、调度问题、整数线性规划、蛋白质折叠等等。参见 \[122\] 中一份来自 70 年代末的非常详尽的列表。 类似地（尽管尚未如此广泛），存在一个不断增长的 #strong[QMA]-完备问题列表，通常来自物理学或化学。下面我们列出其中几个，而不证明它们的 #strong[QMA]-困难性；这些问题属于 #emph[在] #strong[QMA]~通常很容易证明。更多内容参见 \[9, 63\]。

- 的局部哈密顿量问题，例如具有 1-局部横向场和可调 2-局部横向耦合的 2-局部 Ising 模型 \[60\]、具有局部磁场的二维 Heisenberg哈密顿量\[233\]、具有局部磁场的二维 Hubbard哈密顿量\[233\] 以及 Bose-Hubbard 模型 \[89\]。

- \[151\]。 给定作用于 $n$ 个量子比特上的多项式规模量子电路 $U$，确定 $U$ 在全局相位意义下是否不接近恒等算符： \
  (1) 对于所有 $phi.alt in \[ 0 \, 2 pi \)$，我们有 $∥U - e^(i phi.alt) I∥ gt.eq b$ 或 \
  (0) 存在一个 $phi.alt in \[ 0 \, 2 pi \)$ 使得 $∥U - e^(i phi.alt) I∥ lt.eq a$， \
  承诺其中一种情况成立，且 $b - a gt.eq 1 \/ upright("poly") \( n \)$。

- \[180, 181, 71\]。#footnote[#emph[密度矩阵]是纯态的推广。参见 第 15 章 和 第 18 章 以了解此处使用的符号。] 给定 $m = upright("poly") \( n \)$ 个密度矩阵 $rho_1 \, dots.h \, rho_m$，其中 $rho_i$ 的状态仅作用于量子比特 $C_i subset.eq \[ n \]$，且 $\| C_i \| lt.eq k$，确定是否： \
  (1) 存在一个 $n$-量子比特密度矩阵 $rho$，使得对于所有 $i in \[ m \]$，$upright("Tr")_(\[ n \] without C_i) \( rho \) = rho_i$，或 \
  (0) 对于所有 $n$-量子比特密度矩阵 $rho$，存在一个 $i in \[ m \]$ 使得 $∥upright("Tr")_(\[ n \] without C_i) \( rho \) - rho_i∥_(t r) gt.eq b$， \
  承诺其中一种情况成立，且 $b gt.eq 1 \/ upright("poly") \( n \)$。

以下问题属于 #strong[QMA]，尚不清楚是否为 #strong[QMA]-完备，也不清楚是否属于 #strong[NP]~（相比之下，群 #emph[成员]资格问题已知属于 #strong[NP]）。

- \[257\]。 给定有限群 $G$、子群 $H lt.eq G$ 和元素 $g in G$，确定是否： \
  (1) $g in.not H$，或 \
  (0) $g in H$。

这里每个群可以例如作为元素的生成子集给出，连同这些元素的乘法表。情况 (1) 的见证状态是 $H$ 上的均匀叠加态。习题 14.9 要求你证明完备性；证明可靠性稍微困难一些。

== 量子交互式证明
#strong[QMA] 中的证明者-验证者协议，就像 #strong[NP]~和 #strong[MA] 一样，只允许证明者向验证者发送一条消息。这类似于向期刊提交论文，审稿人在不与证明者进一步交互的情况下验证证明的正确性。 人们也可以允许进行多轮交互，这形式化了数学家（证明者）在同事（验证者）面前证明复杂定理时经常出现的来回讨论情况：验证者可以提出异议或询问证明步骤，证明者在继续下一步之前回答这些问题（希望令验证者满意）。此处的"证明"是一个非常通用的概念：它是任何多项式交互，能够使验证者相信真实陈述，且不能使验证者相信任何虚假陈述。 （即，它不能使验证者以高概率接受 $x in.not L$）。

复杂性类 #strong[IP]~由那些可以通过无界证明者和多项式时间经典验证者之间的多项式交互来决定的语言组成。 同样，如果 $x in L_1$，则证明者应该成功说服验证者接受（概率为 $gt.eq 2 \/ 3$），如果 $x in L_0$，则无论证明者做什么，验证者都应该以概率 $gt.eq 2 \/ 3$ 拒绝。 一个基本的经典复杂性理论结果表明 #strong[IP] = #strong[PSPACE] \[191, 237, 238\]。

人们可以类似地定义 #emph[量子] #strong[IP]~(#strong[QIP])。 关于 #strong[QIP]~，已知的两个主要结果是：

+ 每一个 #strong[QIP]~协议都可以只用 3 条消息来实现，且由证明者先发消息~\[259, 163\]。粗略地说，该 3 消息协议是从针对某一个 $L in bold("QIP")$ 的 $upright("poly") \( n \)$ 消息协议出发，利用这 3 条消息在 $upright("poly") \( n \)$ 条消息中随机检查其中一条。这会产生一个 3 消息协议，其完整性参数和可靠性参数之间存在 $1 \/ upright("poly") \( n \)$ 的鸿沟，且对应于同一个~$L$。然后，通过并行重复该协议，可以将这个微小的鸿沟放大为一个常数鸿沟；这种重复增加了每条消息的通信量，但没有增加消息的数量，消息数仍然为 3。 相比之下，人们普遍认为，仅限于 3 消息协议的 #strong[IP]~是一个远小于完整类 #strong[IP] 的子类。

+ #strong[QIP]=#strong[IP]~\[150\]。粗略地说，这可以通过证明以下事实来得出：在 #strong[QIP] 协议中，证明者最优策略的接受概率可以用一个指数大小的半定规划隐式描述。其最优值（为 $gt.eq 2 \/ 3$ 或 $lt.eq 1 \/ 3$）随后可以用一个指数大小但多项式深度的电路来近似。此类电路可以在 #strong[PSPACE] 中实现，并且我们已知 #strong[IP]=#strong[PSPACE]。

因此，在交互证明模型中引入量子并没有改变能够被决定的语言类，但确实将验证者与证明者之间所需的消息数量从多项式降低到了常数。关于量子证明系统的更多内容，请参见 \[256\]。

#heading(level: 2, numbering: none)[习题]
#exercise-item("14.1", [

为 式 (14.1) 中的 3-SAT 实例给出一个满足赋值。

])

#exercise-item("14.2", [

证明 1-局域哈密顿量属于 #strong[P]。

])

#exercise-item("14.3", [

\(H) 假设针对满足 $b - a gt.eq 1 \/ n$ 的每一个 $a \, b$，你都有一个针对 $k$-局域哈密顿量问题的有效量子算法。请给出一个高效的量子算法，能够将 $lambda_min$ 近似到加性误差 $plus.minus 2 \/ n$ 以内。

])

#exercise-item("14.4", [

通过提供以下两个构思的细节，用两种不同的方法证明 $k$-局域哈密顿量属于 #strong[QMA]~：

+ 均匀随机选择一个 $j in \[ m \]$ 并对证人态测量可观测量 $H_j$。重复几次（每次使用新的证人态）以近似期望值。

+ 对给定证人态下的单一正交算符 $U = e^(i H \/ m)$ 应用相位估计（第 4.6 节）；其中 $U$ 可以通过哈密顿量模拟（第 9 章）来实现。

])

#exercise-item("14.5", [

这道长练习题补全了 第 14.3 节 中哈密顿量的可靠性证明，其中使用了单一时钟，且没有采用 第 14.3 节 中的三个简化假设。 完整性与可靠性之间的鸿沟 $b - a$ 现在将是 $Omega \( 1 \/ T^6 \)$，而不是 $Omega \( 1 \/ T^2 \)$。

+ 假设 $L$ 的 #strong[QMA] 协议的错误概率为 $lt.double 1 \/ T^5$。设 $\| psi''' chevron.r$ 为 第 14.3 节 中哈密顿量的任意基态（能量为 $lambda_min$）。证明：若 $x in L_1$，则 $lambda_min lt.double 1 \/ T^6$。

+ \(H) 在本练习的剩余部分，假设 $x in L_0$。设 $P_(b c)$ 是投影到坏时钟状态（即非单一时钟状态）子空间上的投影算符。证明 $∥P_(b c) \| psi''' chevron.r∥^2 lt.eq lambda_min$。

+ 证明 $∥H∥ lt.eq O \( T \)$。

+ \(H) 设 $\| psi'' chevron.r$ 是从 $\| psi''' chevron.r$ 中移除 $P_(b c) \| psi''' chevron.r$ 并重新归一化后得到的态。证明其能量 $lambda''$ 不会比 $lambda_min$ 大太多：$lambda'' lt.eq O \( T lambda_min \)$。

+ \(H) 将 $\| psi'' chevron.r = sum_(t = 0)^T alpha_t \| phi.alt_t chevron.r \| t chevron.r$ 写为非负实数 $alpha_t$ 和归一化态 $\| phi.alt_t chevron.r$ 的形式。证明 $sum_(t = 1)^T \| alpha_t - alpha_(t - 1) \|^2 lt.eq 2 lambda''$。

+ \(H) 证明对于所有 $t \, t'$，我们有 $\| alpha_(t') - alpha_t \|^2 lt.eq 2 lambda'' T$。

+ \(H) 设 $\| psi' chevron.r = 1 / sqrt(T + 1) sum_(t = 0)^T \| phi.alt_t chevron.r \| t chevron.r$ 是将 $\| psi'' chevron.r$ 中的所有振幅变得相等之后得到的态。 证明 $∥\| psi'' chevron.r - \| psi' chevron.r∥^2 lt.eq O \( T^2 lambda'' \)$。

+ 修改 $\| phi.alt_0 chevron.r$ 和 $\| phi.alt_T chevron.r$ 以满足第二和第三个简化假设。

+ 证明 $\| psi' chevron.r$ 的能量 $lambda'$ 不会比 $lambda''$ 大太多：$lambda' lt.eq O \( T^3 lambda'' \)$。

+ \(H) 证明 $lambda_min gt.eq Omega \( 1 \/ T^6 \)$。

])

#exercise-item("14.6", [

考虑一个承诺问题 $L = \( L_1 \, L_0 \, L_(*) \) in bold("QMA")$ 以及一个如 定义 1 中所述、带有 $w \( n \)$ 个量子比特的证人态的协议。

+ \(H) 证明存在一个针对 $L$ 的 #strong[QMA]~协议，其证人态有 $w \( n \)$ 个量子比特，错误概率为 $lt.eq 1 / 3 2^(- w \( n \))$。

+ 假设我们现在将 (a) 中协议的 $w \( n \)$ 个量子比特替换为一个均匀随机的 $w \( n \)$ 位基态。证明：若 $x in L_1$，则接受概率（即输出为 1 的概率）为 $gt.eq 2 / 3 2^(- w \( n \))$；而若 $x in L_0$，则为 $lt.eq 1 / 3 2^(- w \( n \))$。

+ 利用 (b) 证明：证人态受限于 $w \( n \) = O \( log n \)$ 个量子比特的类 #strong[QMA]~等于类 #strong[BQP]。

])

#exercise-item("14.7", [

\(H) 设 #strong[PP]~为能够被多项式时间经典算法以成功概率 $> 1 \/ 2$ 决定的承诺问题 $L = \( L_1 \, L_0 \, L_(*) \)$ 所构成的类（这意味着对于输入 $x in L_1$，算法以概率 $> 1 \/ 2$ 接受，而对于 $x in L_0$，算法以概率 $< 1 \/ 2$ 接受）。 证明 $bold("QMA") subset.eq bold("PP")$。

])

#exercise-item("14.8", [

考虑以下计算判定问题。给定一个形式为 前文所述 的哈密顿量~$H$，并具有附加性质 $w \( n \) = 0$。 我们被给予一个承诺：$H$ 的最小特征值 $lambda_min$ 要么是 $lt.eq 1 \/ \( 4 T \( T + 1 \) \)$（"肯定实例"），要么是 $gt.eq 1 \/ \( 2 T \( T + 1 \) \)$（"否定实例"）， 而问题是要判定我们处于这两种情况中的哪一种。

+ \(H) 证明该问题属于 #strong[BQP]。

+ 证明该问题是 #strong[BQP]-hard 的，这意味着对于 $bold("BQP")$ 中的每一个承诺问题 ~$L = \( L_1 \, L_0 \, L_(*) \)$，都存在一个经典确定性多项式时间算法，它能将每一个 $x in L_1$ 映射到上述问题的一个 肯定实例，并将每一个 $x in L_0$ 映射到一个 否定实例。

])

#exercise-item("14.9", [

假设我们（以某种形式）给定一个有限群 $G$、一个子群 $H lt.eq G$ 以及一个元素 $g in G$，并且我们能够高效地实现对应于与 $g$ 相乘的单一映射 $V$ （即映射 $V : \| h chevron.r mapsto \| h compose g chevron.r$）。设 $ \| psi chevron.r = 1 / sqrt(\| H \|) sum_(h in H) \| h chevron.r $ 为 $H$ 上的均匀叠加态。非成员判定问题的证明者可以构造这个态，尽管不一定是高效地。

+ 证明：若 $g in H$，则 $V \| psi chevron.r = \| psi chevron.r$。

+ 证明：若 $g in.not H$，则 $V \| psi chevron.r$ 与 $\| psi chevron.r$ 正交。

+ 考虑验证者可用于测试 $g in H$ 是否成立的以下过程： \
  (1) 准备一个处于状态 $H \| 0 chevron.r$ 的辅助量子比特， \
  (2) 以该量子比特为条件，对 $\| psi chevron.r$ 应用 $V$， \
  (3) 对辅助量子比特应用 $H$ 并对其进行测量。 \
  证明：当 $g in H$ 时，测量结果为 0 的概率为 1；而当 ~$g in.not H$ 时，该概率为 1/2。

])
