#import "../template.typ": *
#import "../figures.typ": *

= 量子计算
== 引言
当今的计算机------无论是从理论上（图灵机）还是实践中（个人电脑、高性能计算、笔记本电脑、平板电脑、智能手机等，…）------都基于经典物理学。 它们受到局域性（操作仅具有局域效应）以及经典事实的限制，即系统在同一时间只能处于单一状态。 然而，现代量子物理学告诉我们，世界的行为方式大不相同。量子系统可以同时处于许多不同状态的#emph[叠加]之中，并且在其演化过程中能够表现出#emph[干涉]效应。 此外，空间上分离的量子系统可以彼此发生#emph[纠缠]，并且由于这一点，操作可能会产生"非局域"效应（尽管它们不会以超过光速的速度传递信号）。

#emph[量子计算] 这一领域研究基于量子力学原理的计算机的计算能力及其他属性。 它结合了20世纪科学最重要的两个分支：量子力学（由普朗克、爱因斯坦、玻尔、海森堡、薛定谔及其他人于1900年至1925年期间发展起来）和计算机科学（其诞生可以追溯到图灵1936年的论文~\[251\]）。 一个重要的目标是找到显著快于任何求解同类问题的经典算法的量子算法。

量子计算始于20世纪80年代初，当时尤里·马宁~\[195\]（及其~\[196\]的附录）、理查德·费曼~\[116, 117\]和保罗·贝尼奥夫~\[49\]提出了模拟量子计算机的设想，并在1985年戴维·多伊奇定义了通用量子图灵机~\[102\]之后，进入了更偏向数字化的领域。 关于这段早期历史，可参见普雷斯基尔~\[211\]的论述。 随后的几年里，进展相对稀疏，主要是多伊奇和若萨~\[104\]以及西蒙~\[243\]开发了第一批算法，以及伯恩斯坦和瓦兹拉尼~\[55\]发展了量子复杂性理论。 然而，在1994年彼得·秀尔受到西蒙工作的启发，极其惊人地发现了针对大整数分解和离散对数问题的有效量子算法~\[241\]之后，该领域的兴趣得到了巨大的增长。 由于大多数经典密码学都基于这两个问题在计算上是困难的这一假设，因此实际建造和使用量子计算机的能力将使我们能够破解当前大多数经典的密码系统，尤其是RSA系统~\[223, 224\]。 相比之下，由本尼特和布拉萨德~\[53\]提出的#emph[量子]密码学形式即使面对量子计算机也是无法破解的：在某些（理想化的）假设下，它是信息论安全的。

研究量子计算机有三个理由，从实用性到更具哲学意义：

+ 使当前经典计算机如此强大和廉价的小型化进程，已经达到了量子效应开始出现的微观尺度。芯片制造商往往会不遗余力地抑制这些量子效应，迫使它们的比特和逻辑操作表现得像经典系统一样，但人们也可以尝试利用它们，从而实现进一步的小型化。

+ 利用量子效应可以极大地加速某些计算（有时甚至是指数级的），甚至能够实现一些经典计算机根本无法办到的事情。 这些讲义的主要目的就是详细解释量子计算的这些优势（算法、密码学等）。

+ 最后，可以说理论计算机科学的主要目标是"研究自然允许我们拥有的最强计算设备的强大能力和局限性。" 既然我们对自然的当前理解是量子力学的，那么理论计算机科学可以说就应该去研究量子计算机的能力，而不是经典计算机的能力。

在我们将自己局限于理论之前，先谈谈实践方面的问题：#emph[大型量子计算机究竟在多大程度上能够被建造出来]？

就目前而言，现在下结论还为时过早。 第一个小型2比特量子计算机制造于1997年，而在2001年，一台5比特的量子计算机被用于成功对数字~15~\[254\]进行了因数分解。 自那以后，基于多种不同技术的实验进展虽然稳步但很缓慢。 目前最先进的实现方案使用的是超导量子比特和离子阱量子比特，通常作用于100到200个量子比特。 可以说，第一项真正超越当代经典计算机的实际量子计算，是谷歌的"量子优越性"实验~\[31\]。该实验在53个超导量子比特上执行了一个复杂但相当没有什么实际用处的采样任务。这个任务（特别是在实验的后期版本中拥有更多量子比特时）即使在现存最大的经典超级计算机上，似乎也不在合理的时间内可模拟了。

物理实现量子计算机所面临的实际问题似乎令人望而生畏。 通过发现量子纠错码和容错计算，噪声和退相干的问题在理论上已经得到了某种程度的解决（参见，例如，这些讲义中的第 21 章）。 在过去的几年里，人们也进行了小型容错量子计算的实验，其表现正如预测的那样，但将其扩展到成千上万甚至数百万个量子比特是一项极其巨大的任务。

另一方面，我们应该认识到，量子计算的物理实现领域仍处于起步阶段，经典计算机在几十年的发展历程中也必须面对并解决许多极其困难的技术问题------有趣的是，这些问题往往与量子计算现在面临的问题性质相同（例如，降噪和纠错）。 此外，虽然实现完整量子计算机所面临的困难可能令人望而生畏，但涉及#emph[量子通信]的更受限的应用已经取得了一些成功的实现，例如隐形传态（这是利用纠缠和#emph[经典]通信发送量子比特的过程），并且如今BB84量子密钥分发的版本甚至已经实现了商业化。

即使量子计算的理论最终没有 具体实现 为一台真正的大规模物理计算机，量子力学计算机仍然是一个极其有趣的想法，它将在实用快速计算之外的其他领域结出硕果。 在物理学方面，它可能会增进我们对量子力学的理解。 新兴的纠缠理论和哈密顿复杂性理论已经在某种程度上做到了这一点。 在计算机科学方面，量子计算理论推广并丰富了经典复杂性理论，并可能有助于解决其中的一些问题（参见第 15.3 节中的一个例子）。

== 量子力学
在这里，我们对量子力学做一个简短而抽象的介绍。 简而言之：量子状态是经典状态的#emph[叠加]，写成振幅向量的形式，我们可以对其应用#emph[测量]或#emph[幺正操作]。 关于所需的线性代数，请参阅附录 A。

=== 叠加
考虑某个物理系统，它处于$N$个不同的、互斥的经典状态中。因为在本讲义中我们通常从~0开始计数，所以我们把这些状态称为$\| 0 chevron.r \, \| 1 chevron.r \, dots.h \, \| N - 1 chevron.r$。 粗略地说，"经典"状态是指如果我们对系统进行观测时，系统所能处在的状态。 #emph[纯量子状态]（通常简称#emph[状态]） $\| phi.alt chevron.r$是经典状态的#emph[叠加]，写作 $ \| phi.alt chevron.r = alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r + dots.h.c + alpha_(N - 1) \| N - 1 chevron.r . $ 这里$alpha_i$是一个复数，被称为$\| i chevron.r$在$\| phi.alt chevron.r$中的#emph[振幅]。 直观地说，处于量子状态$\| phi.alt chevron.r$的系统"同时处于#emph[所有]经典状态"，每种状态都有一定的振幅。 它以振幅~$alpha_0$处于状态$\| 0 chevron.r$，以振幅~$alpha_1$处于状态$\| 1 chevron.r$，依此类推。 从数学上讲，状态$\| 0 chevron.r \, dots.h \, \| N - 1 chevron.r$构成了$N$维#emph[希尔伯特空间]的正交归一基（即配备了内积的$N$维向量空间）。 量子状态$\| phi.alt chevron.r$是该空间中的一个向量，通常写为其振幅构成的$N$维列向量： $ \| phi.alt chevron.r = vec(alpha_0, dots.v, alpha_(N - 1)) . $ 这样的向量有时被称为"右矢"（ket）。 它的共轭转置是以下行向量，有时被称为"左矢"（bra）： $ chevron.l phi.alt \| = (alpha_0^(*) \, dots.h \, alpha_(N - 1)^(*)) . $ 这种术语（因保罗·狄拉克而通常被称为"狄拉克符号"）的原因在于，两个状态之间的内积$chevron.l phi.alt \| psi chevron.r$对应于左矢向量和右矢向量之间的点积（“括号”）：$chevron.l phi.alt \| psi chevron.r = chevron.l phi.alt \| dot.op \| psi chevron.r$。

我们可以使用张量积来组合不同的希尔伯特空间：如果$\| 0 chevron.r \, dots.h \, \| N - 1 chevron.r$是空间$cal(H)_A$的正交归一基，而$\| 0 chevron.r \, dots.h \, \| M - 1 chevron.r$是空间$cal(H)_B$的正交归一基，那么张量积空间$cal(H) = cal(H)_A ⊗ cal(H)_B$是由状态集$N M$张成的${ \| i chevron.r ⊗ \| j chevron.r divides i in { 0 \, dots.h \, N - 1 } \, j in { 0 \, dots.h \, M - 1 } }$维空间。$cal(H)$中的任意状态形式为$sum_(i = 0)^(N - 1) sum_(j = 0)^(M - 1) alpha_(i j) \| i chevron.r ⊗ \| j chevron.r$。这样的状态被称为#emph[二分]状态。 类似地，我们可以拥有"生活"在三个较小希尔伯特空间的张量积所构成的希尔伯特空间中的#emph[三分]状态，以此类推。

对于量子状态，我们可以做两件事： 对其进行测量，或者在不进行测量的情况下让其按酉变换演化。 我们首先处理测量。

=== 测量
==== 计算基中的测量
假设我们测量状态$\| phi.alt chevron.r$。 我们无法"看到"叠加态本身，只能看到经典状态。 相应地，如果我们测量状态$\| phi.alt chevron.r$，我们将看到一个且仅一个经典状态$\| j chevron.r$。具体会看到哪个$\| j chevron.r$？ 这不是事先决定的；我们能说的唯一一件事是，我们将以概率$\| alpha_j \|^2$看到状态$\| j chevron.r$，该概率是相应振幅$alpha_j$的模平方。 这被称为"玻恩准则"。 因此，观测量子状态会在经典状态上诱导出一个概率分布，该分布由振幅的模平方给出。 这意味着$sum_(j = 0)^(N - 1) \| alpha_j \|^2 = 1$，因此振幅向量的（欧几里得）范数为~1。 如果我们测量$\| phi.alt chevron.r$并得到结果$j$#footnote[在这种情况下不要使用模棱两可的短语"我们测量$j$"，因为在这种表述中，不清楚$\| j chevron.r$是你要应用测量的状态，还是测量的结果。]，那么$\| phi.alt chevron.r$本身已经"消失"了，剩下的只有$\| j chevron.r$。 换句话说，观测$\| phi.alt chevron.r$将量子叠加$\| phi.alt chevron.r$"坍缩"到了我们所看到的经典状态$\| j chevron.r$，而可能包含在振幅$alpha_i$中的所有"信息"都消失了。 请注意，当我们测量状态$\| phi.alt chevron.r$或测量状态$e^(i theta) \| phi.alt chevron.r$时，各种测量结果的概率是完全相同的；正因为如此，有时我们说"全局位相"$e^(i theta)$没有物理意义。

==== 投影测量
对于本讲义中的大多数主题，上述"在计算（或标准）基中的测量"就足够了。然而，比上述更一般化的测量种类是可能的，有时也是有用的。 在初次阅读时，本小节的其余部分可以跳过，但从第 15 章开始，它将在本讲义的后半部分变得更加相关。

在某个空间上进行 #emph[投影] 测量（具有 $m$ 个可能的输出结果）是指一组投影算子 $P_1 \, dots.h \, P_m$，它们全部作用于同一个空间，且相加等于单位矩阵，即 $sum_(j = 1)^m P_j = I$。 #footnote[这 $m$ 个投影算子共同构成 #emph[一个] 测量；不要用"测量"这个词来指代单个 $P_j$。] 这些投影算子是两两正交的，这意味着 $P_i P_j = 0$，其中 $i eq.not j$。 投影算子 $P_j$ 将状态投影到总希尔伯特空间 $V$ 的某个子空间 $V_j$ 上，且每个状态 $\| phi.alt chevron.r in V$ 都可以唯一地分解为 $\| phi.alt chevron.r = sum_(j = 1)^m \| phi.alt_j chevron.r$，其中 $\| phi.alt_j chevron.r = P_j \| phi.alt chevron.r in V_j$。 由于这些投影算子是正交的，子空间 $V_j$ 也是正交的，状态 $\| phi.alt_j chevron.r$ 同样如此。 当我们对纯态 $\| phi.alt chevron.r$ 进行此测量时，将以 $∥\| phi.alt_j chevron.r∥^2 = upright("Tr") \( P_j \| phi.alt chevron.r chevron.l phi.alt \| \) = chevron.l phi.alt \| P_j \| phi.alt chevron.r$ 的概率得到结果 $j$，此时被测量的状态将"坍缩"为新状态 $\| phi.alt_j chevron.r \/ ∥\| phi.alt_j chevron.r∥ = P_j \| phi.alt chevron.r \/ ∥P_j \| phi.alt chevron.r∥$。#footnote[不要混淆测量的 #emph[结果]（即所施加的投影算子 $P_j$ 的标签 $j$）与 #emph[测量后状态]（即 $P_j \| phi.alt chevron.r \/ ∥P_j \| phi.alt chevron.r∥$）。] 由于我们假设 $sum_(j = 1)^m P_j = I$ 且迹是一个线性函数，这些概率之和为 1： $ sum_(j = 1)^m upright("Tr") \( P_j \| phi.alt chevron.r chevron.l phi.alt \| \) = upright("Tr") \( \( sum_(j = 1)^m P_j \) \| phi.alt chevron.r chevron.l phi.alt \| \) = upright("Tr") \( \| phi.alt chevron.r chevron.l phi.alt \| \) = chevron.l phi.alt \| phi.alt chevron.r = 1 . $ 请仔细注意，我们无法 #emph[选择] 哪个 $P_j$ 会作用于该状态，只能给出一个概率分布。 然而，如果我们测量的状态 $\| phi.alt chevron.r$ 完全位于其中一个子空间 $V_j$ 内，那么测量结果必然是 $j$。

例如，对 $N$ 维状态进行计算基测量，是一种特定的投影测量，其中 $m = N$ 且 $P_j = \| j chevron.r chevron.l j \|$。 也就是说，$P_j$ 投影到计算基状态 $\| j chevron.r$ 上，相应的子空间 $V_j subset.eq V$ 是由 $\| j chevron.r$ 张成的 1 维子空间。 考虑状态 $\| phi.alt chevron.r = sum_(j = 0)^(N - 1) alpha_j \| j chevron.r$。 注意 $P_j \| phi.alt chevron.r = alpha_j \| j chevron.r$，因此对 $\| phi.alt chevron.r$ 应用我们的测量将以 $∥alpha_j \| j chevron.r∥^2 = \| alpha_j \|^2$ 的概率得到结果 $j$，在这种情况下，状态坍缩为 $alpha_j \| j chevron.r \/ ∥alpha_j \| j chevron.r∥ = frac(alpha_j, \| alpha_j \|) \| j chevron.r$。 范数为 1 的因子 $frac(alpha_j, \| alpha_j \|)$ 可以忽略，因为它没有物理意义，所以我们最终得到如前所述的状态 $\| j chevron.r$。

除了标准正交基（基状态为 $\| 0 chevron.r \, dots.h \, \| N - 1 chevron.r$）外，我们还可以考虑由状态 $\| psi_0 chevron.r \, dots.h \, \| psi_(N - 1) chevron.r$ 组成的任何其他正交基 $B$，并考虑由投影算子 $P_j = \| psi_j chevron.r chevron.l psi_j \|$ 定义的投影测量。这被称为"在基 $B$ 下测量"。对状态 $\| phi.alt chevron.r$ 应用此测量，将以 $chevron.l phi.alt \| P_j \| phi.alt chevron.r = \| chevron.l phi.alt \| psi_j chevron.r \|^2$ 的概率得到结果 $j$。注意，如果 $\| phi.alt chevron.r$ 等于基向量 $\| psi_j chevron.r$ 之一，那么测量以概率 1 给出该结果 $j$。

在前两个例子中，投影算子的秩为 1（即投影到 1 维子空间），但这并非必须。例如，区分 $\| j chevron.r$（具有 $j < N \/ 2$）和 $\| j chevron.r$（具有 $j gt.eq N \/ 2$）的测量对应于两个投影算子 $P_1 = sum_(j < N \/ 2) \| j chevron.r chevron.l j \|$ 和 $P_2 = sum_(j gt.eq N \/ 2) \| j chevron.r chevron.l j \|$，每个算子的秩均为 $N \/ 2$（假设 $N$ 为偶数）。 对状态 $\| phi.alt chevron.r = 1 / sqrt(3) \| 0 chevron.r + sqrt(2 / 3) \| N - 1 chevron.r$ 应用此测量，以 $∥P_1 \| phi.alt chevron.r∥^2 = 1 \/ 3$ 的概率得到结果 1，此时状态坍缩为 $\| 0 chevron.r$。 以 $∥P_2 \| phi.alt chevron.r∥^2 = 2 \/ 3$ 的概率得到结果 2，此时状态坍缩为 $\| N - 1 chevron.r$。

==== 可观测量
具有投影算子 $P_1 \, dots.h \, P_m$ 和相关联的不同结果 $lambda_1 \, dots.h \, lambda_m in bb(R)$ 的投影测量，可以写成一个矩阵 $M = sum_(i = 1)^m lambda_i P_i$，称为 #emph[可观测量]。这是一种用单个矩阵简洁地写出投影测量的方法，并且具有一个额外优势，即可以轻松计算结果的 #emph[期望值]： 如果我们正在测量状态 $\| phi.alt chevron.r$，那么结果 $lambda_i$ 的概率为 $∥P_i \| phi.alt chevron.r∥^2 = upright("Tr") \( P_i \| phi.alt chevron.r chevron.l phi.alt \| \)$，因此结果的期望值为 $sum_(i = 1)^m lambda_i upright("Tr") \( P_i \| phi.alt chevron.r chevron.l phi.alt \| \) = upright("Tr") \( sum_(i = 1)^m lambda_i P_i \| phi.alt chevron.r chevron.l phi.alt \| \) = upright("Tr") \( M \| phi.alt chevron.r chevron.l phi.alt \| \)$。 注意 $M$ 是厄米矩阵：$M = M^(*)$。 反之，由于每个厄米矩阵 $M$ 都有谱分解 $M = sum_(i = 1)^m lambda_i P_i$，因此可观测量与厄米矩阵之间存在直接对应关系。

Pauli 矩阵 $I \, X \, Y \, Z$（参见 附录 A.9）是 2 维可观测量的例子，其特征值为 $plus.minus 1$。例如，$Z = \| 0 chevron.r chevron.l 0 \| - \| 1 chevron.r chevron.l 1 \|$ 对应于计算基测量（对于 $\| 0 chevron.r$ 和 $\| 1 chevron.r$，测量结果分别为 $+ 1$ 和 $- 1$）。

假设我们有一个双体状态。作用于状态第一部分的可观测量 $A$ 对应于双体状态上的可观测量 $A ⊗ I$。 类似地，作用于状态第二部分的可观测量 $B$ 对应于双体状态上的可观测量 $I ⊗ B$。 分别测量双体状态两个部分的可观测量 $A$ 和 $B$，与测量联合可观测量 $A ⊗ B$ 是不同的：分别测量时每个部分给出一个结果，而联合测量只给出一个结果，且测量后状态的分布可能不同。然而，真实情况是，结果乘积的测量统计与联合测量结果的测量统计是相同的。 例如，考虑 $A = B = Z$ 的情况（这些对应于计算基测量），且双体状态为 $\| phi.alt chevron.r = 1 / sqrt(2) \( \| 0 chevron.r ⊗ \| 0 chevron.r + \| 1 chevron.r ⊗ \| 1 chevron.r \)$。通过分别测量，结果将是 $+ +$ 或 $- -$（注意在这两种情况下，两个结果的乘积均为 $+ 1$），状态 $\| phi.alt chevron.r$ 将坍缩为 $\| 0 chevron.r ⊗ \| 0 chevron.r$ 或 $\| 1 chevron.r ⊗ \| 1 chevron.r$。然而，$\| phi.alt chevron.r$ 不会受到 $plus.minus 1$ 值可观测量 $Z ⊗ Z$ 联合测量的干扰，因为 $\| phi.alt chevron.r$ 是 $Z ⊗ Z$ 的 $+ 1$ 特征态。

==== POVM 测量
如果我们只关心 $m$ 个结果上的最终概率分布，而不关心测量后的结果状态，那么我们能做的最一般的测量类型就是所谓的 #emph[正算子值测度]（POVM）。 这由 $m$ 个半正定（psd）矩阵 $E_1 \, dots.h \, E_m$ 指定，它们相加等于单位矩阵。当测量状态 $\| phi.alt chevron.r$ 时，结果 $i$ 的概率由 $upright("Tr") \( E_i \| phi.alt chevron.r chevron.l phi.alt \| \)$ 给出。投影测量是 POVM 的一种特殊情况，其中测量元素 $E_i$ 是投影算子。#footnote[注意，如果 $E_i$ 是一个投影算子，则 $upright("Tr") \( E_i \| phi.alt chevron.r chevron.l phi.alt \| \) = upright("Tr") \( E_i^2 \| phi.alt chevron.r chevron.l phi.alt \| \) = upright("Tr") \( E_i \| phi.alt chevron.r chevron.l phi.alt \| E_i \) = ∥E_i \| phi.alt chevron.r∥^2$，利用 $E_i = E_i^2$ 以及迹的循环性质。如果 $E_i$ 是半正定矩阵但不是投影算子，这些等式可能不成立。]

在某些情况下，POVM 可以完成投影测量无法完成的事情。#footnote[尽管 POVM 严格推广了投影测量，但可以证明，每个 POVM 都可以通过在稍大的空间上进行投影测量来"模拟"，从而在测量结果上产生完全相同的概率分布（这遵循 Neumark 定理）。] 例如，假设你有一个 2 维空间中的状态，并且你知道它要么处于状态 $\| 0 chevron.r$，要么处于状态 $\| + chevron.r = 1 / sqrt(2) \( \| 0 chevron.r + \| 1 chevron.r \)$。这两个状态不是正交的，因此没有测量能完美区分它们。然而，存在一种从不出错的 POVM 测量，但有时会给出另一个结果 2，意思是"我不知道"。也就是说，你想要进行一种具有三个可能结果的测量：0、1 和 2，使得：

- 如果状态是 $\| 0 chevron.r$，那么你以 1/4 的概率得到正确结果 0，以 3/4 的概率得到结果 2，但永远不会得到错误结果 1。

- 如果状态是 $\| + chevron.r$，那么你以 1/4 的概率得到正确结果 1，以 3/4 的概率得到结果 2，但永远不会得到错误结果 0。

你无法通过对量子比特进行投影测量来实现这一点，但以下 3 结果 POVM 可以完成这项工作：

#quote-box[

$E_0 = 1 / 2 \| - chevron.r chevron.l - \|$（其中 $\| - chevron.r = 1 / sqrt(2) \( \| 0 chevron.r - \| 1 chevron.r \)$ 与 $\| + chevron.r$ 状态正交）； \
$E_1 = 1 / 2 \| 1 chevron.r chevron.l 1 \|$（注意这与 $\| 0 chevron.r$ 状态正交）； \
$E_2 = I - E_0 - E_1 .$

]

你可以验证 $E_0 \, E_1 \, E_2$ 是半正定的且相加等于单位矩阵，因此它们构成了一个有效的 POVM。这 3 个矩阵中没有一个是投影算子。 成功概率 1/4 可以进一步提高，参见 习题 1.11。

=== 幺正演化
除了测量 $\| phi.alt chevron.r$ 之外，我们还可以对其应用某种操作，即改变状态为某个 $ \| psi chevron.r = beta_0 \| 0 chevron.r + beta_1 \| 1 chevron.r + dots.h.c + beta_(N - 1) \| N - 1 chevron.r . $。 量子力学只允许对封闭系统中的量子态应用 #emph[线性] 操作。这意味着：如果我们把像 $\| phi.alt chevron.r$ 这样的状态看作一个 $N$ 维向量 $\( alpha_0 \, dots.h \, alpha_(N - 1) \)^T$，那么应用一个将 $\| phi.alt chevron.r$ 变为 $\| psi chevron.r$ 的操作，就相当于将 $\| phi.alt chevron.r$ 与一个 $N times N$ 复值矩阵 $U$ 相乘： $ U vec(alpha_0, dots.v, alpha_(N - 1)) = vec(beta_0, dots.v, beta_(N - 1)) . $ 注意，根据线性，我们有 $\| psi chevron.r = U \| phi.alt chevron.r = U (sum_i alpha_i \| i chevron.r) = sum_i alpha_i U \| i chevron.r$。

因为测量 $\| psi chevron.r$ 也应该给出概率分布，所以我们对新状态有约束 $sum_(j = 0)^(N - 1) \| beta_j \|^2 = 1$。 这意味着操作 $U$ 必须保持向量的范数，因此必须是一个 #emph[幺正] 变换（通常简称为"幺正算子"）。 如果矩阵 $U$ 的逆 $U^(- 1)$ 等于其共轭转置 $U^(*)$，则称其为 #emph[幺正]。这等同于说 $U$ 总是将范数为 1 的向量映射为范数为 1 的向量。 由于幺正变换总是可逆的，因此得出结论：对量子态的任何（非测量）操作都必须是可逆的：通过应用 $U^(- 1)$，我们总是可以"撤销" $U$ 的作用，并且在此过程中不会丢失任何信息。 另一方面，测量显然是不可逆的，因为我们无法从观测到的经典状态 $\| j chevron.r$ 重构 $\| phi.alt chevron.r$。

== 量子比特与量子存储
在经典计算中，信息单位是 #emph[比特]，它可以是 0 或 1。在 #emph[量子] 计算中，这个单位是 #emph[量子] 比特（#emph[量子比特]），它是 0 和 1 的叠加。 考虑一个具有 2 个基状态的系统，称它们为 $\| 0 chevron.r$ 和 $\| 1 chevron.r$。 我们将这些基状态分别标识为两个正交向量 $vec(1, 0)$ 和 $vec(0, 1)$。 单个量子比特可以处于任何叠加态 $ alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r \, med \| alpha_0 \|^2 + \| alpha_1 \|^2 = 1 . $。 相应地，单个量子比特"存在于"向量空间 $bb(C)^2$ 中。

同样，我们可以考虑超过 1 个量子比特的系统，它们"存在于"多个量子比特系统的张量积空间中。 例如，2 量子比特系统有 4 个基状态：$\| 0 chevron.r ⊗ \| 0 chevron.r$、$\| 0 chevron.r ⊗ \| 1 chevron.r$、$\| 1 chevron.r ⊗ \| 0 chevron.r$、$\| 1 chevron.r ⊗ \| 1 chevron.r$。 这里例如 $\| 1 chevron.r ⊗ \| 0 chevron.r$ 意味着第一个量子比特处于其基状态 $\| 1 chevron.r$，第二个量子比特处于其基状态 $\| 0 chevron.r$。 我们通常将其缩写为 $\| 1 chevron.r \| 0 chevron.r$、$\| 1 \, 0 chevron.r$，甚至 $\| 10 chevron.r$。

更一般地，一个 $n$ 量子比特的寄存器有 $2^n$ 个基状态，每个基状态的形式为 $\| b_1 chevron.r ⊗ \| b_2 chevron.r ⊗ dots.h ⊗ \| b_n chevron.r$，其中 $b_i in { 0 \, 1 }$。 我们可以将其缩写为 $\| b_1 b_2 dots.h b_n chevron.r$。 我们通常将 $0 dots.h 0$ 缩写为 $0^n$。 由于长度为 $n$ 的位串可以看作 0 到 $2^n - 1$ 之间的整数（参见 附录 B.2），我们也可以将基状态写成数字 $\| 0 chevron.r \, \| 1 chevron.r \, \| 2 chevron.r \, dots.h \, \| 2^n - 1 chevron.r$。 注意，对应于 $n$ 量子比特基状态 $\| x chevron.r$ 的向量是 $2^n$ 维向量，其在第 $x$ 个位置为 1，其余位置为 0（这里我们将 $x$ 看作 ${ 0 \, dots.h \, 2^n - 1 }$ 中的整数，并且从位置 0 开始计数向量中的位置）。这意味着两个 $n$ 量子比特基状态 $\| x chevron.r$ 和 $\| y chevron.r$ 正交，当且仅当 $x eq.not y$。观察这种正交性的另一种方法是使用张量积的规则（附录 A.6）： $ chevron.l x \| y chevron.r = chevron.l x_1 \| y_1 chevron.r ⊗ dots.h.c ⊗ chevron.l x_n \| y_n chevron.r = chevron.l x_1 \| y_1 chevron.r dots.h.c chevron.l x_n \| y_n chevron.r . $ 由于 $chevron.l x_k \| y_k chevron.r = delta_(x_k \, y_k)$，我们看到只要 $x$ 和 $y$ 的位在至少一个位置 $k$ 上不同，基状态 $\| x chevron.r$ 和 $\| y chevron.r$ 就是正交的。

一个 $n$ 量子比特的量子寄存器可以处于任何叠加态 #footnote[不要称这种多量子比特状态或寄存器为"量子比特"或" $n$ 量子比特"------术语"量子比特"仅指 2 维系统的状态。你可以将" $n$ 量子比特"用作形容词，但不能用作名词。] $ alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r + dots.h.c + alpha_(2^n - 1) \| 2^n - 1 chevron.r \, med sum_(j = 0)^(2^n - 1) \| alpha_j \|^2 = 1 . $ 在计算基下测量它，我们以 $\| alpha_j \|^2$ 的概率获得 $n$ 位状态 $\| j chevron.r$。

仅测量状态的第一个量子比特对应于具有两个投影算子 $P_0 = \| 0 chevron.r chevron.l 0 \| ⊗ I_(2^(n - 1))$ 和 $P_1 = \| 1 chevron.r chevron.l 1 \| ⊗ I_(2^(n - 1))$ 的投影测量。 例如，将此测量应用于状态 $1 / sqrt(3) \| 0 chevron.r \| phi.alt chevron.r + sqrt(2 / 3) \| 1 chevron.r \| psi chevron.r$，以 1/3 的概率得到结果 0；此时状态变为 $\| 0 chevron.r \| phi.alt chevron.r$。以 2/3 的概率得到结果 1；此时状态变为 $\| 1 chevron.r \| psi chevron.r$。 类似地，在计算基下测量 $\( n + m \)$ 量子比特状态的前 $n$ 个量子比特，对应于具有 $2^n$ 个投影算子 $P_j = \| j chevron.r chevron.l j \| ⊗ I_(2^m)$（对于 $j in { 0 \, 1 }^n$）的投影测量。

一个值得一提的重要性质是 #emph[纠缠]， 它指的是不同量子比特之间的量子关联。 例如，考虑一个处于以下状态的 2 量子比特寄存器： $ 1 / sqrt(2) \| 00 chevron.r + 1 / sqrt(2) \| 11 chevron.r . $ 这样的 2 量子比特状态有时被称为 #emph[EPR 对]， 这是为了纪念 Einstein、Podolsky 和 Rosen~\[111\]， 他们研究了此类状态及其看似悖论的性质。 起初，这两个量子比特都不具有经典的数值 $\| 0 chevron.r$ 或 $\| 1 chevron.r$。 然而，如果我们测量第一个量子比特并观测到比方说 一个 $\| 0 chevron.r$，那么整个状态就会坍缩到 $\| 00 chevron.r$。 因此，观测第一个量子比特会立即同时确定 第二个未被观测的量子比特的经典数值。 由于构成该寄存器的两个量子比特可能相距甚远，这个例子 说明了量子系统所能表现出的一些非局域效应。 通常，如果一个二分状态 $\| phi.alt chevron.r$ 不能写成张量积 #emph[纠缠] $\| phi.alt_A chevron.r ⊗ \| phi.alt_B chevron.r$， 其中 $\| phi.alt_A chevron.r$ 存在于第一个空间中，而 $\| phi.alt_B chevron.r$ 存在于 第二个空间中，则称该状态为 #footnote[对于此类未纠缠状态，我们经常省略张量积符号，将 $\| phi.alt_A chevron.r ⊗ \| phi.alt_B chevron.r$ 简写为 $\| phi.alt_A chevron.r \| phi.alt_B chevron.r$（不过你不应该将其进一步简写为 $\| phi.alt_A phi.alt_B chevron.r$，除非 $\| phi.alt_A chevron.r$ 和 $\| phi.alt_B chevron.r$ 都是计算基态）。请注意，在此简写中，张量积与通常的矩阵乘积之间不会产生歧义，因为 $\| phi.alt_A chevron.r$ 和 $\| phi.alt_B chevron.r$ 都是列向量，因此它们的矩阵乘积甚至都没有良好定义（维度"不匹配"）]。

此时，与经典概率分布进行对比可能会有所帮助。 假设我们有两个概率空间，$A$ 和 $B$， 第一个空间有 $2^n$ 个可能的结果，第二个空间有 $2^m$ 个可能的结果。 第一个空间上的概率分布可以用 $2^n$ 个 数字来描述（非负实数且和为 1；实际上这里只有 $2^n - 1$ 个自由度），而第二个空间上的分布可以用 $2^m$ 个数字来描述。因此，联合空间上的 #emph[乘积]分布 可以用 $2^n + 2^m$ 个数字来描述。 然而，联合空间上的任意（非乘积）分布需要 $2^(n + m)$ 个实数，因为总共有 $2^(n + m)$ 个可能的结果。 类似地，一个 $n$ 量子比特状态 $\| phi.alt_A chevron.r$ 可以用 $2^n$ 个数字（模平方和为 1 的复数）来描述，一个 $m$ 量子比特状态 $\| phi.alt_B chevron.r$ 可以用 $2^m$ 个数字来描述，它们的张量积 $\| phi.alt_A chevron.r ⊗ \| phi.alt_B chevron.r$ 可以用 $2^n + 2^m$ 个数字来描述。 然而，联合空间中的任意（可能纠缠的）状态 需要 $2^(n + m)$ 个数字，因为它存在于一个 $2^(n + m)$ 维的空间中。 我们看到，描述量子状态所需的参数数量与描述概率分布所需的参数数量是相同的。 同时请注意统计独立性#footnote[如果两个随机变量 $A$ 和 $B$ 的联合概率分布可以写成 $A$ 和 $B$ 各自独立分布的乘积：对于所有可能的值 $a \, b$ 均有 $Pr \[ A = a and B = b \] = Pr \[ A = a \] dot.op Pr \[ B = b \]$，则它们是 #emph[独立的]]与 两个随机变量 $A$ 和 $B$ 之间的对应关系，以及与乘积态 $\| phi.alt_A chevron.r ⊗ \| phi.alt_B chevron.r$ 的非纠缠性之间的类比。 然而，尽管概率和振幅之间存在相似性， 量子状态远比概率分布强大， 因为振幅可能具有负数（甚至复数）部分，这可以导致 #emph[干涉] 效应。 只有当我们对振幅求平方时，它们才会变成概率。 量子计算的艺术就在于利用这些特殊的性质来实现有趣的计算目的。

== 基本门
作用于少量量子比特（比方说最多 3 个）的单一纯化算子通常被称为 #emph[门]，这类似于 AND、OR 和 NOT 等经典逻辑门；下一章将详细介绍这一点。 泡利矩阵 $I \, X \, Y \, Z$（附录 A.9 是 1 量子比特门的例子。例如，位翻转门 $X$（又名 ~NOT 门）对计算基中的位取反，即它交换 $\| 0 chevron.r$ 和 $\| 1 chevron.r$。相位翻转门 $Z$ 在 $\| 1 chevron.r$ 前面加上一个 $-$。表示为 $2 times 2$ 酉矩阵，它们是 $ X = mat(delim: "(", 0, 1; 1, 0) upright(" , ") Z = mat(delim: "(", 1, 0; 0, - 1) . $ 另一个重要的 1 量子比特门是 #emph[相位门] $R_phi.alt$， 它仅仅将 $\| 1 chevron.r$ 态的相位旋转一个角度 $phi.alt$： $ R_phi.alt \| 0 chevron.r = \| 0 chevron.r\
R_phi.alt \| 1 chevron.r = e^(i phi.alt) \| 1 chevron.r $ 这对应于酉矩阵 $ R_phi.alt = mat(delim: "(", 1, 0; 0, e^(i phi.alt)) . $ 请注意，$Z$ 是该矩阵的一个特例：$Z = R_pi$，因为 $e^(i pi) = - 1$。 $R_(pi \/ 4)$ 门通常简称为 $T$ 门。

可能最重要的 1 量子比特门是 #emph[阿达玛] 变换，其规定为： $ H \| 0 chevron.r = 1 / sqrt(2) \| 0 chevron.r + 1 / sqrt(2) \| 1 chevron.r\
H \| 1 chevron.r = 1 / sqrt(2) \| 0 chevron.r - 1 / sqrt(2) \| 1 chevron.r $ 作为酉矩阵，它表示为 $ H = 1 / sqrt(2) mat(delim: "(", 1, 1; 1, - 1) . $ 如果我们对初始态 $\| 0 chevron.r$ 应用 $H$ 然后进行测量，我们有相等的 概率观测到 $\| 0 chevron.r$ 或 $\| 1 chevron.r$。类似地，对 $\| 1 chevron.r$ 应用 $H$ 并进行观测，得到的观测概率也相等，为 $\| 0 chevron.r$ 或 $\| 1 chevron.r$。 然而，如果我们对叠加态 $1 / sqrt(2) \| 0 chevron.r + 1 / sqrt(2) \| 1 chevron.r$ 应用 $H$， 那么我们得到 $ H \( 1 / sqrt(2) \| 0 chevron.r + 1 / sqrt(2) \| 1 chevron.r \) = 1 / sqrt(2) H \| 0 chevron.r + 1 / sqrt(2) H \| 1 chevron.r = 1 / 2 \( \| 0 chevron.r + \| 1 chevron.r \) + 1 / 2 \( \| 0 chevron.r - \| 1 chevron.r \) = \| 0 chevron.r . $ $\| 1 chevron.r$ 的正振幅和负振幅已经相互抵消了！ 这种效应称为 #emph[干涉]， 类似于光波或声波之间的干涉图样。

2 量子比特门的一个例子是 #emph[受控非] 门 $upright("CNOT")$。 如果第一位是 1，它就对其输入的第二位取反， 如果第一位是 0，则什么也不做： $ upright("CNOT") \| 0 chevron.r \| b chevron.r = \| 0 chevron.r \| b chevron.r\
upright("CNOT") \| 1 chevron.r \| b chevron.r = \| 1 chevron.r \| 1 - b chevron.r $ 第一个量子比特称为 #emph[控制] 量子比特，第二个称为 #emph[目标] 量子比特。 以矩阵形式表示，这是 $ upright("CNOT") = mat(delim: "(", 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0) . $ 更一般地，如果 $U$ 是某个 $n$ 量子比特酉矩阵，则受控 $U$ 操作对应于以下 $2^(n + 1) times 2^(n + 1)$ 酉矩阵： $ mat(delim: "(", I, 0; 0, U) \, $ 其中 $I$ 是 $2^n$ 维单位矩阵，两个 $0$ 表示 $2^n times 2^n$ 全 0 矩阵。

== 例：量子隐形传态
在下一章中，我们将更详细地探讨如何使用和组合这些基本门，但作为一个例子，我们在这里已经解释了 #emph[隐形传态]~\[50\]。 假设有两个参与者，Alice 和 Bob。 Alice 有一个量子比特 $alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r$， 她想通过 #emph[经典] 通道将其发送给 Bob。 如果没有额外的资源，这是不可能的，直观地说，是因为振幅 $alpha_0 \, alpha_1$ 可能需要无限多的精度位数才能准确写下来。 然而，假设 Alice 还与 Bob 共享一个 EPR 对 $ 1 / sqrt(2) \( \| 00 chevron.r + \| 11 chevron.r \) $ （比方说 Alice 持有左边的量子比特，Bob 持有右边的量子比特#footnote[有些学生在初次遇到 EPR 对时，认为 Alice 持有 $1 / sqrt(2) \| 00 chevron.r$，Bob 持有 $1 / sqrt(2) \| 11 chevron.r$。这种解释其实没有意义。为了获得正确的直观理解，可以想想类似的经典情况：存在一次随机抛硬币（值为 0 或 1），Alice 和 Bob 各自拥有该值的一个副本。那么概率联合状态是：概率为 1/2 时为 00（Alice 和 Bob 各自持有一个值为 0 的位），概率为 1/2 时为 11（各自持有一个值为 1 的位）。EPR 对与之类似，但现在的振幅是 $1 \/ sqrt(2)$，而不是概率 1/2]）。 最初，他们的联合状态是 $ \( alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r \) ⊗ 1 / sqrt(2) \( \| 00 chevron.r + \| 11 chevron.r \) . $ 前两个量子比特属于 Alice，第三个属于 Bob。 Alice 在她的两个量子比特上执行 CNOT，然后对她的第一个量子比特执行 Hadamard 变换。他们联合的 3 量子比特状态现在可以写为 $ 1 / 2 med \| 00 chevron.r \( alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r \) med +\
1 / 2 med \| 01 chevron.r \( alpha_0 \| 1 chevron.r + alpha_1 \| 0 chevron.r \) med +\
1 / 2 med \| 10 chevron.r \( alpha_0 \| 0 chevron.r - alpha_1 \| 1 chevron.r \) med +\
1 / 2 underbrace(\| 11 chevron.r, A l i c e) underbrace(\( alpha_0 \| 1 chevron.r - alpha_1 \| 0 chevron.r \), B o b) . $ 然后，Alice 在计算基中测量她的两个量子比特，并通过经典通道将结果（2 个随机经典位 $a b$）发送给 Bob。 Bob 现在知道他必须对自己的量子比特进行哪种变换 以便恢复出量子比特 $alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r$。 首先，如果 $b = 1$，则他对自己的量子比特应用位翻转（$X$ 门）；其次，如果 $a = 1$，则他应用相位翻转（$Z$ 门）。例如，如果 Alice 发送的是 $a b = 11$，那么 Bob 就会知道他的量子比特是 $alpha_0 \| 1 chevron.r - alpha_1 \| 0 chevron.r$。 位翻转接着相位翻转将为他提供 Alice 最初的量子比特 $alpha_0 \| 0 chevron.r + alpha_1 \| 1 chevron.r$。 事实上，如果 Alice 的量子比特曾与某些其他量子比特发生过 #emph[纠缠]， 那么隐形传态会保留这种纠缠：Bob 随后接收到的 是一个以与 Alice 最初的量子比特相同方式纠缠的量子比特。

请注意，Alice 这边的量子比特已被销毁： 隐形传态是将一个量子比特从 Alice 转移到 Bob，而不是复制它。 事实上，#emph[复制未知量子比特是不可能的]~\[265\]，见 习题 1.12。

#heading(level: 2, numbering: none)[习题]
#exercise-item("1.1", [

+ 实向量 $\( 0 \, 1 \, 0 \, 1 \)$ 和 $\( 0 \, 1 \, 1 \, 1 \)$ 之间的内积是多少？

+ 状态 $\| 0101 chevron.r$ 和 $\| 0111 chevron.r$ 之间的内积是多少？

])

#exercise-item("1.2", [

用两种方法计算对 $\| 0 chevron.r ⊗ \| 1 chevron.r$ 的两个量子比特都应用 Hadamard 变换的结果（第一种方法使用向量的张量积，第二种方法使用矩阵的张量积），并证明这两个结果是相等的： $ H \| 0 chevron.r ⊗ H \| 1 chevron.r = \( H ⊗ H \) \( \| 0 chevron.r ⊗ \| 1 chevron.r \) . $

])

#exercise-item("1.3", [

证明：一个位翻转操作，如果在其前后分别进行 Hadamard 变换，则等价于一个相位翻转操作：$H X H = Z$。

])

#exercise-item("1.4", [

证明：在 CNOT 门周围外接 Hadamard 门会交换 CNOT 的控制位和目标位的角色：$\( H ⊗ H \) upright("CNOT") \( H ⊗ H \)$ 是一个 2 量子比特门，其中第二个位控制第一个位是否被取反（即翻转）。

])

#exercise-item("1.5", [

让 $ R_theta = mat(delim: "(", cos theta, - sin theta; sin theta, cos theta) $ 成为单量子比特 #emph[旋转门]，它将振幅向量逆时针旋转一个角度 ~$theta$。证明 $H R_theta H = R_(- theta)$，因此通过 Hadamard 进行共轭会反转方向。

])

#exercise-item("1.6", [

+ 证明 $1 / 2 mat(delim: "(", 1 + i, 1 - i; 1 - i, 1 + i)$ 是酉矩阵。

+ 这个门 有时被称为"NOT 的平方根"。解释原因。

])

#exercise-item("1.7", [

简化以下表达式：$\( chevron.l 0 \| ⊗ I \) \( alpha_00 \| 00 chevron.r + alpha_01 \| 01 chevron.r + alpha_10 \| 10 chevron.r + alpha_11 \| 11 chevron.r \)$。

])

#exercise-item("1.8", [

证明 EPR 对 $1 / sqrt(2) (\| 00 chevron.r + \| 11 chevron.r)$ 是一个 #emph[纠缠] 状态， 即它不能写成两个独立量子比特的张量积。

])

#exercise-item("1.9", [

假设我们有状态 $1 / sqrt(2) \( \| 0 chevron.r \| phi.alt chevron.r + \| 1 chevron.r \| psi chevron.r \)$，其中 $\| phi.alt chevron.r$ 和 $\| psi chevron.r$ 是具有相同量子比特数的未知归一化量子状态。 假设我们对第一个量子比特应用 Hadamard 门，然后在计算基中测量该第一个量子比特。 给出测量结果为 1 的概率，作为状态 $\| phi.alt chevron.r$ 和 $\| psi chevron.r$ 之间内积的函数。

])

#exercise-item("1.10", [

给出 2 量子比特空间上的 2 结果投影测量，用于测量 2 位基态的宇称（即模 2 和）。同时给出相应的可观测量。

])

#exercise-item("1.11", [

\(H) 证明 第 1.2 节 末尾的 POVM 的成功概率可以从 1/4 提高到 $1 \/ \( 2 + sqrt(2) \)$。

])

#exercise-item("1.12", [

\(H) 证明 #emph[量子不可克隆定理]：不存在这样一个 2 量子比特酉算子 $U$，它能将 $ \| phi.alt chevron.r \| 0 chevron.r mapsto \| phi.alt chevron.r \| phi.alt chevron.r $ 对于每一个量子比特 $\| phi.alt chevron.r$ 映射成功。

])

#exercise-item("1.13", [

证明酉算子不能"删除"信息：不存在这样一个 1 量子比特酉算子 $U$，它能对每一个 1 量子比特状态 $\| phi.alt chevron.r$ 将其映射为 $\| phi.alt chevron.r mapsto \| 0 chevron.r$。

])

#exercise-item("1.14", [

假设 Alice 和 Bob 没有纠缠。如果 Alice 向 Bob 发送一个量子比特，那么这最多只能给 Bob 提供关于 Alice 的一比特信息。#footnote[这实际上是一个深刻的陈述，是 #emph[霍列沃定理] 的一个特例。有关这方面的更多信息可以在 第 15 章 中找到]。然而，如果他们共享一个 EPR 对 $\| psi chevron.r = 1 / sqrt(2) \( \| 00 chevron.r + \| 11 chevron.r \)$，他们就可以通过在通道上发送一个量子比特来传输 #emph[两] 个经典位；这被称为 #emph[超密编码]。本练习将展示其工作原理。

+ 他们从一个共享的 EPR 对 $1 / sqrt(2) \( \| 00 chevron.r + \| 11 chevron.r \)$ 开始。 Alice 拥有经典位 $a$ 和 $b$。假设如果 $X$，她对她那一半的 EPR 对执行 $a = 1$ 门，接着如果 $b = 1$ 则执行 $Z$ 门（如果 $a b = 11$，她两步都做；如果 $a b = 00$，她两步都不做）。 写出 $a b$ 可能取到的四种不同情况下所产生的 2 量子比特状态。

+ 假设 Alice 将她那一半的状态发送给 Bob，Bob 现在拥有两个量子比特。 证明 Bob 可以利用 Hadamard 门和 CNOT 门，并在计算基中进行测量，从他的状态中确定 $a$ 和 $b$。在他的最后一次测量之后，Bob 的第一个量子比特应该是 $\| a chevron.r$，他的第二个量子比特应该是 $\| b chevron.r$。

])

#exercise-item("1.15", [

Alice 和 Bob 共享一个 EPR 对，$\| psi chevron.r = 1 / sqrt(2) \( \| 00 chevron.r + \| 11 chevron.r \)$。

+ 设 $C$ 为一个 $2 times 2$ 矩阵。证明 $upright("Tr") \( \( C ⊗ I \) \| psi chevron.r chevron.l psi \| \) = 1 / 2 upright("Tr") \( C \)$。

+ \(H) Alice 可以对她的量子比特应用 4 个 Pauli 矩阵中的一个（$I \, X \, Y \, Z$）。利用第 (a) 部分证明这 4 个所得的 2 量子比特态构成一个正交归一集。

+ 假设 Alice 对她的量子比特应用了 4 个 Pauli 矩阵中的一个，然后将该量子比特发送给 Bob。请给出 Bob 对他的 2 个量子比特进行 4 结果投影测量时所用的 4 个投影算符，以便 Bob 找出 Alice 实际应用了哪个 Pauli 矩阵。

])

#exercise-item("1.16", [

设 $theta in \[ 0 \, 2 pi \)$、$U_theta = mat(delim: "(", cos theta, - sin theta; sin theta, cos theta)$、$\| phi.alt chevron.r = U_theta \| 0 chevron.r$ 和 $\| phi.alt^perp chevron.r = U_theta \| 1 chevron.r$。

+ 证明 $Z X \| phi.alt^perp chevron.r = \| phi.alt chevron.r$。

+ 证明一个 EPR 对，$1 / sqrt(2) \( \| 00 chevron.r + \| 11 chevron.r \)$，也可以写成 $1 / sqrt(2) \( \| phi.alt chevron.r \| phi.alt chevron.r + \| phi.alt^perp chevron.r \| phi.alt^perp chevron.r \)$。

+ 假设 Alice 和 Bob 从一个 EPR 对开始。Alice 对她的量子比特应用 $U_theta^(- 1)$，然后在计算基下对其进行测量。如果她的测量结果为 0，Bob 拥有什么纯态？如果她的测量结果为 1，他又拥有什么纯态？

+ 假设 Alice 知道数字 $theta$，但 Bob 不知道。请给出一个使用一个 EPR 对和 1 比特经典通信的协议，使得 Bob 最终得到量子比特 $\| phi.alt chevron.r$（这与传送未知量子比特的通用隐形传态不同，后者需要使用一个 EPR 对和 #emph[2] 比特的通信）。

])
