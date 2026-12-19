#import "../template.typ": *
#import "../figures.typ": *

= 基于广义对抗界（Generalized Adversary Bound）的量子算法
== 广义对抗界
在前一章中，我们看到了针对给定函数 $f$ 量子查询复杂度的两种不同下界方法：多项式方法和对抗方法。 对于每一种可能的 $f$，这两种方法都不是最优的。例如，多项式方法无法为某些小函数 \[14\] 的迭代给出最优下界（参见 习题 12.1），而 第 11.3 节 的对抗界无法证明区分二对一输入和一对一输入等实例的最优下界。

在本章中，我们将研究一种更强的对抗界版本，事实证明它能为所有布尔函数提供 #emph[最优]量子查询复杂度下界。 一种最优下界方法的美妙之处在于，它还能产生算法：如果 $f$ 查询复杂度的最佳可能下界是 $T$，那么实际上一定存在一个 $T$-查询算法来计算 $f$！

假设 $f : cal(D) arrow.r { 0 \, 1 }$（其中 $cal(D) subset.eq { 0 \, 1 }^N$）是一个我们想要确定其量子查询复杂度的布尔函数。#footnote[如果定义域是 $cal(D) = { 0 \, 1 }^N$，则称 $f$ 为 #emph[全]函数，否则称为 #emph[部分]函数。] 考虑一个 $T$-查询量子算法 $cal(A) = U_T O_x U_(T - 1) dots.h.c U_1 O_x U_0$，其初始状态为 $\| 0^m chevron.r$，该算法以 $lt.eq epsilon < 1 \/ 2$ 的错误概率计算 $f$，且对每个 $x in cal(D)$ 均成立。令 $\| psi_x^t chevron.r$ 表示在给定输入 $x$ 的情况下，算法应用 $U_t$ 后的状态。注意 $\| psi_x^0 chevron.r = U_0 \| 0^m chevron.r$ 与 $x$ 无关。 一个关键性质（已在早期版本的对抗界中使用）是：在开始时（$t = 0$），$chevron.l psi_x^t \| psi_y^t chevron.r$ 为 1，但在结束时（$t = T$），对于每一对函数值不同的 $\( x \, y \)$-对，该值必须很小（$f \( x \) eq.not f \( y \)$）。

广义对抗矩阵在输入 $x in cal(D)$ 上赋予权重 $alpha_x in bb(C)$，并满足归一化约束 $sum_(x in cal(D)) \| alpha_x \|^2 = 1$。它还在函数值不同的 $\( x \, y \)$-对上赋予实数（可能是负数！）~权重 $Gamma_(x y)$。我们施加约束 $Gamma_(x y) = Gamma_(y x)$，且当 $f \( x \) = f \( y \)$ 时 $Gamma_(x y) = 0$。一个具有这些性质的 $\| cal(D) \| times \| cal(D) \|$ 矩阵 $Gamma$ 被称为 #emph[对抗矩阵]。

让我们利用这些权重来定义一个进展度量：#footnote[我们本可以将 $alpha_x^(*) alpha_y$ 吸收到 $Gamma_(x y)$ 中并完全省去 $alpha_x$，但将 $x$ 的权重与对的权重 $Gamma_(x y)$ 分开会更简洁。] $ S_t = sum_(x \, y in cal(D)) Gamma_(x y) alpha_x^(*) alpha_y chevron.l psi_x^t \| psi_y^t chevron.r . $ 秉承与 第 11.3 节 相同的精神，我们将证明 $\| S_0 \|$ 很大，$\| S_T \|$ 小得多，并且 $S_(t + 1)$ 不会比 $S_t$ 小太多（即如果我们多花费一次查询，$S_t$ 不会下降得太快）。这将给出 $T$ 的下界。

在算法开始时（$t = 0$），在进行任何查询之前，对于所有 $x \, y$ 我们都有 $chevron.l psi_x^0 \| psi_y^0 chevron.r = 1$，因此 $S_0 = sum_(x \, y) Gamma_(x y) alpha_x^(*) alpha_y = alpha^(*) Gamma alpha$。由于 $alpha$ 被限制为单位向量，我们能使 $\| S_0 \|$ 达到的最大值为 $ \| S_0 \| = ∥Gamma∥ \, $ 即 $Gamma$ 的算子范数（最大奇异值），这是通过选择 $alpha$ 为 $Gamma$ 对应于绝对值最大特征值的特征向量来实现的。

在算法结束时（$t = T$），最终状态 $\| psi_x^T chevron.r$ 和 $\| psi_y^T chevron.r$ 必须能以成功概率 $gt.eq 1 - epsilon$ 被区分， 只要 $f \( x \) eq.not f \( y \)$。在 习题 12.2 中证明的以下断言表明，这迫使 $\| S_T \|$ 显著小于 $\| S_0 \|$。

#thm-box("断言", 1, fill: rgb("#f1f7f1"), bar: rgb("#4e6f52"), [

$\| S_T \| lt.eq 2 sqrt(epsilon \( 1 - epsilon \)) thin ∥Gamma∥$。

])

例如，如果我们的算法错误概率为 $epsilon = 1 \/ 3$，那么 $\| S_T \| < 0.95 thin ∥Gamma∥$。 因此，在 $T$-查询算法的过程中，进展度量必须发生显著变化。多一次查询能改变 $S_t$ 多少？这由在 习题 12.3 中证明的以下断言给出了上界。

#thm-box("断言", 2, fill: rgb("#f1f7f1"), bar: rgb("#4e6f52"), [

令 $Gamma_i$ 表示通过在 $x_i = y_i$ 时将 $Gamma_(x y)$ 设为 0 而从 $Gamma$ 得到的 $\| cal(D) \| times \| cal(D) \|$ 矩阵。对于所有 $t in { 0 \, dots.h \, T - 1 }$，我们有 $\| S_t - S_(t + 1) \| lt.eq 2 max_(i in \[ N \]) ∥Gamma_i∥$。

])

这两个断言连同我们对初始 $\| S_0 \|$ 的值，蕴含了 $ (1 - 2 sqrt(epsilon \( 1 - epsilon \))) ∥Gamma∥ lt.eq \| S_0 \| - \| S_T \| lt.eq \| S_0 - S_T \| = \| sum_(t = 0)^(T - 1) S_t - S_(t + 1) \| lt.eq sum_(t = 0)^(T - 1) \| S_t - S_(t + 1) \| lt.eq 2 T max_(i in \[ N \]) ∥Gamma_i∥ . $ø 我们得到了由 Høyer、Lee 和 Š̌palek \[146\] 提出的关于量子查询复杂度的以下下界：

#thm-box("定理", 2, title: [Generalized adversary bound], [

令 $f : cal(D) arrow.r { 0 \, 1 }$（其中 $cal(D) subset.eq { 0 \, 1 }^N$）和 $Gamma$ 为 $f$ 的一个对抗矩阵。任何以最坏情况错误概率 $lt.eq epsilon$ 计算 $f$ 的量子算法，至少需要 $(1 / 2 - sqrt(epsilon \( 1 - epsilon \))) frac(∥Gamma∥, max_(i in \[ N \]) ∥Gamma_i∥)$ 次查询。

])

作为示例，让我们（再次）证明搜索问题的 $Omega \( sqrt(N) \)$ 下界。 考虑权重为 0 或 1 的输入定义域 $cal(D) = { 0^N \, e_1 \, dots.h \, e_N }$（$e_j$ 是仅在位置 $j$ 处为 1 的 $N$-位字符串）。定义 $\( N + 1 \) times \( N + 1 \)$ 对抗矩阵 $ Gamma = mat(delim: "(", 0, 1, dots.h.c, 1; 1, 0, dots.h.c, 0; dots.v, dots.v, dots.down, dots.v; 1, 0, dots.h.c, 0) . $ 则 $∥Gamma∥ gt.eq ∥Gamma \( 1 \, 0 \, dots.h \, 0 \)^T∥ = sqrt(N)$。每个 $Gamma_i$ 都是 $2 times 2$ $X$-矩阵，并填充了额外的 0 行和 0 列，因此 $∥Gamma_i∥ = 1$。 由此，我们得到了搜索问题熟悉的 $Omega \( sqrt(N) \)$ 次查询的下界。

更一般地，我们可以通过基于关系 $R$ 构建适当的对抗矩阵 $Gamma$ 来恢复 第 11.3 节 的下界。 $Gamma$ 的行和列由 $cal(D) = f^(- 1) \( 0 \) union f^(- 1) \( 1 \)$ 索引。 定义 $d_x = \| { y : \( x \, y \) in R } \|$，并类似地定义 $d_y$。如果 $\( x \, y \) in R$ 或 $\( y \, x \) in R$，则定义 $Gamma_(x y) = 1 \/ sqrt(d_x d_y)$，否则定义 $Gamma_(x y) = 0$。 令 $v$ 为条目为 $sqrt(d_x)$ 的向量，并注意 $∥v∥^2 = 2 \| R \|$。 我们有 $∥Gamma∥ gt.eq 1 / ∥v∥^2 v^T Gamma v = frac(1, 2 \| R \|) sum_(\( x \, y \) in R) 2 = 1$。 我们还可以证明 对于所有 $i$，$∥Gamma_i∥ lt.eq sqrt(frac(ell_0 ell_1, m_0 m_1))$。#footnote[定义两个 $\| cal(D) \| times \| cal(D) \|$ 矩阵 $A \, B$：如果 $x_i eq.not y_i$ 且（$\( x \, y \) in R$ 或 $\( y \, x \) in R$），则 $A_(x y) = 1 \/ sqrt(d_x)$，否则 $A_(x y) = 0$； 如果 $x_i eq.not y_i$ 且（$\( x \, y \) in R$ 或 $\( y \, x \) in R$），则 $B_(x y) = 1 \/ sqrt(d_y)$，否则 $B_(x y) = 0$。注意 $Gamma_i = A compose B$，其中"$compose$"表示逐项乘积。对于具有非负条目的矩阵，已知 \[244, 附录 A\]，$∥A compose B∥$ 至多是 $A$ 各行范数中的最大值（即 $lt.eq sqrt(ell_0 \/ m_0)$，因为 $A$ 的每一行至多有 $ell_0$ 个非零条目，每个条目至多为 $1 \/ sqrt(m_0)$）乘以 $B$ 各列范数中的最大值（即 $lt.eq sqrt(ell_1 \/ m_1)$）。 因此 $∥Gamma_i∥ lt.eq sqrt(frac(ell_0 ell_1, m_0 m_1))$。] 现在 定理 2 给出了 式 (11.1) 的 $Omega (sqrt(frac(m_0 m_1, ell_0 ell_1)))$ 下界。

== 广义对抗界的对偶
考虑通过优化对抗矩阵 $Gamma$ 所能获得的最优下界： $ max & ∥Gamma∥ & \
"满足" & ∥Gamma_i∥ lt.eq 1 & forall i in \[ N \]\
 & Gamma "是对称的" & \
 & Gamma_(x y) = 0 & forall x \, y in cal(D) "且" f \( x \) = f \( y \) $ 我们将该最优值称为 $f$ 的 #emph[广义对抗界]（又称 ~#emph[负权重对抗界]），并将其记为 $upright("ADV")^plus.minus \( f \)$。 由于陈述 $∥Gamma_i∥ lt.eq 1$ 等价于矩阵不等式 $- I prec.curly.eq Gamma_i prec.curly.eq I$，上述最大化问题可以写成所谓的 #emph[半正定规划（SDP）]形式：这是一个关于实值变量的优化问题，这些变量通常排列在一个或多个矩阵中，目标函数是变量的线性函数，且半正定（psd）约束也是变量的线性函数。每个最大化 SDP 都有一个关联的最小化 SDP，它（在我们的情况下成立的温和假设下）具有 #emph[相同的最优值]。第一个 SDP 称为 #emph[原问题（primal）] SDP，第二个称为 #emph[对偶（dual）] SDP。#footnote[严格来说，原问题中的最大值应该是上确界，对偶问题中的最小值应该是下确界，因为最优值不一定总能达到；可能只存在一个可行解序列，其目标值收敛于最优值但永远无法达到。] 这两个 SDP 最优值的相等性被称为 #emph[强对偶性]（参见 习题 12.4 以获取该等式简单部分的证明）。 这推广了线性规划中更为人所知的强对偶性，线性规划对应于对角矩阵的 SDP。

经过此处略去的一些努力，可以证明上述最大化 SDP 的对偶可以写成以下最小化 SDP： $ min & max_(x in cal(D)) max (sum_(j in \[ N \]) ∥u_(x j)∥^2 \, sum_(j in \[ N \]) ∥v_(x j)∥^2) & \
"满足" & sum_(j : x_j eq.not y_j) chevron.l u_(x j) \| v_(y j) chevron.r = \[ f \( x \) eq.not f \( y \) \] & forall x \, y in cal(D)\
 $ 如果 $f \( x \) eq.not f \( y \)$，则真值 $\[ f \( x \) eq.not f \( y \) \]$ 为 1，如果 $f \( x \) = f \( y \)$，则为 0。 该 SDP 将每个 $x in cal(D)$ 和每个 $j in \[ N \]$ 与两个向量 $u_(x j)$ 和 $v_(x j)$ 相关联（维度为 $d$，将被隐式优化）。我们可以通过为每个 $j in \[ N \]$ 定义一个 $2 \| cal(D) \| times 2 \| cal(D) \|$ 半正定矩阵 $Z_j$（其条目由 $2 \| cal(D) \|$ 向量 $u_(x j) \, v_(x j)$ 的两两内积给出，这些向量是 $Z_j$ 的"Gram 向量"）来将其更明确地写成关于半正定矩阵的优化问题。此时优化是在半正定矩阵 $Z_1 \, dots.h \, Z_N$ 上进行的，目标函数是矩阵 $sum_(j in \[ N \]) Z_j$ 的最大对角线条目，约束是 $Z_j$ 条目的线性函数。

根据强对偶性，该最小化 SDP 的最优值也是 $upright("ADV")^plus.minus \( f \)$。原问题的一个可行解 $Gamma$ 给出了 $upright("ADV")^plus.minus \( f \)$ 的下界，而对偶问题的一个可行解 ${ u_(x j) \, v_(x j) }_(x in cal(D) \, j in \[ N \])$ 给出了 $upright("ADV")^plus.minus \( f \)$ 的上界。本章的核心结果是，$upright("ADV")^plus.minus \( f \)$ 不仅是 $f$ 量子查询复杂度的下界（这由 定理 2 得出），而且正如我们将在下一节中看到的，它也是一个 #emph[上]界。 这意味着 #emph[对偶 SDP 的一个可行解实际上为我们提供了一个计算 $f$ 的算法]！

== $upright("ADV")^plus.minus$ 是量子查询复杂度的上界
在本节中，我们将构建一个用于计算 $f$ 的有界误差量子算法，该算法源自 $upright("ADV")^plus.minus \( f \)$ 对偶 SDP 的一个可行解 ${ u_(x j) \, v_(x j) }_(x in cal(D) \, j in \[ N \])$。#footnote[注意我们这里仅关注查询复杂度，而非门的总数。我们的陈述遵循 \[174\] 的方法，并针对计算布尔函数这一特殊情况进行了修改和简化，而非他们关于状态转换的更一般情况。关于对抗界在不同场景下的其他推广，请参见 \[46\]。Reichardt 关于广义对抗界最优性的第一个证明 \[218, 220\] 使用了所谓的"跨度程序"，但我们在此不需要这些。] 假设该可行解的目标值为 $A$；我们算法的查询复杂度将是 $O \( A \)$。 下文中 $x \, y$ 总是遍历 $cal(D)$，且 $j$ 总是遍历 $\[ N \]$。

我们的算法将在 3 个寄存器上运行。第一个寄存器由 $\| j chevron.r \, j in \[ N \]$ 和 $\| 0 chevron.r$ 张成，第二个寄存器是 1 个量子比特，第三个寄存器包含状态 $\| v_(x j) chevron.r in "张成" { \| 1 chevron.r \, dots.h \, \| d chevron.r }$ 和特殊状态 $\| 0 chevron.r$（因此第三个寄存器有 $ceil.l log \( d + 1 \) ceil.r$ 个量子比特）。 对于每个 $x$，定义以下两个 3 寄存器状态： $ \| t_x^(+) chevron.r = 1 / sqrt(2) \( \| 0 chevron.r \| 0 chevron.r \| 0 chevron.r + \| 1 chevron.r \| f \( x \) chevron.r \| 0 chevron.r \) "与" \| t_x^(-) chevron.r = 1 / sqrt(2) \( \| 0 chevron.r \| 0 chevron.r \| 0 chevron.r - \| 1 chevron.r \| f \( x \) chevron.r \| 0 chevron.r \) . $ 算法从全 0 状态开始 $ \| 0 chevron.r \| 0 chevron.r \| 0 chevron.r = 1 / sqrt(2) \( \| t_x^(+) chevron.r + \| t_x^(-) chevron.r \) . $ 算法的目标是（近似地）将 $\| t_x^(+) chevron.r$ 与 $+ 1$ 相乘，并将 $\| t_x^(-) chevron.r$ 与 $- 1$ 相乘，这神奇地产生了一个告诉我们 $f \( x \)$ 的最终状态： $ 1 / sqrt(2) \( \| t_x^(+) chevron.r - \| t_x^(-) chevron.r \) = \| 1 chevron.r \| f \( x \) chevron.r \| 0 chevron.r . $ 关键在于使用相位估计（第 4.6 节，配合一个精心选择的、依赖于 $x$ 的酉算子 $U_x$）来区分 $\| t_x^(+) chevron.r$ 和 $\| t_x^(-) chevron.r$。 定义 $U_x = \( 2 Pi_x - I \) \( 2 Lambda - I \)$ 为两个反射的乘积：

- 考虑（未归一化的）状态 $\| psi_y chevron.r = 0.01 / sqrt(A) \| t_y^(-) chevron.r - sum_j \| j chevron.r \| overline(y_j) chevron.r \| v_(y j) chevron.r$，其中 $overline(y_j) = 1 - y_j$。 \
  注意 $∥\| psi_y chevron.r∥ lt.eq 0.01 / sqrt(A) + sqrt(A)$，利用三角不等式以及 $sum_j ∥v_(y j)∥^2 lt.eq A$ 的事实。 令 $Lambda$ 为正交于这些 $\| psi_y chevron.r$ 张成空间的子空间的投影算子，令 $2 Lambda - I$ 为通过该子空间的反射。换句话说，酉算子 $2 Lambda - I$ 在所有 $\| psi_y chevron.r$ 前面加上一个 $-$，如果状态正交于所有 $\| psi_y chevron.r$，则保持状态不变。实现此反射不需要查询，因为它不依赖于实际输入 $x$。

- 令 $Pi_x$ 为在第一、二个寄存器中具有 $\| j chevron.r \| x_j chevron.r$（第三个寄存器中具有任意状态）以及在第三个寄存器中具有 $\| 0 chevron.r$ 的状态所张成空间的投影算子。那么通过该子空间的反射 $2 Pi_x - I$ 在状态 $\| j chevron.r \| overline(x_j) chevron.r \| v chevron.r$ 前面加上一个 $-$（如果 $chevron.l v \| 0 chevron.r = 0$），并保持处于 $Pi_x$ 子空间内的状态不变。 此反射可以通过对 $x$ 进行 1 次查询来实现（习题 12.5）。

我们现在将 $\| t_x^(+) chevron.r$ 和 $\| t_x^(-) chevron.r$ 与此酉算子 $U_x$ 的本征态联系起来。在接下来的两个断言中，非正式的"接近"应理解为"在较小的常数欧几里得距离内"。

#thm-box("断言", 3, fill: rgb("#f1f7f1"), bar: rgb("#4e6f52"), [

$\| t_x^(+) chevron.r$ 接近 $U_x$ 的一个本征态 $\| phi.alt chevron.r$，该本征态具有特征值 1（即相位 0）。

])

#proof-box[

定义 $ \| phi.alt chevron.r = \| t_x^(+) chevron.r + 0.01 / sqrt(A) sum_j \| j chevron.r \| x_j chevron.r \| u_(x j) chevron.r . $ 右侧第二项的范数为 $lt.eq 0.01$，因为 $sum_j ∥u_(x j)∥^2 lt.eq A$，所以 $\| t_x^(+) chevron.r$ 确实接近 $\| phi.alt chevron.r$（$\| phi.alt chevron.r$ 的范数接近但不等于 1，但这无关紧要）。

注意 $chevron.l phi.alt \| psi_y chevron.r = 0$ 对于所有 $y$ 均成立，因为 $chevron.l t_x^(+) \| t_y^(-) chevron.r = 1 / 2 \[ f \( x \) eq.not f \( y \) \]$ 以及 $ (sum_j \| j chevron.r \| x_j chevron.r \| u_(x j) chevron.r)^(*) sum_j \| j chevron.r \| overline(y_j) chevron.r \| v_(y j) chevron.r = sum_j chevron.l x_j \| overline(y_j) chevron.r dot.op chevron.l u_(x j) \| v_(y j) chevron.r = sum_(j : x_j eq.not y_j) chevron.l u_(x j) \| v_(y j) chevron.r = \[ f \( x \) eq.not f \( y \) \] \, $ 并且因为 $\| t_x^(+) chevron.r \, \| t_x^(-) chevron.r$ 在第三个寄存器中具有 $\| 0 chevron.r$，因此与所有 $\| j chevron.r \| b chevron.r \| u_(x j) chevron.r \, \| j chevron.r \| b chevron.r \| v_(x j) chevron.r$, $b in { 0 \, 1 }$ 正交。 这表明 $\| phi.alt chevron.r$ 位于 $Lambda$ 的子空间中，因此它是 $2 Lambda - I$ 的特征值为 1 的特征向量。 此外，$\| phi.alt chevron.r$ 是 $\| t_x^(+) chevron.r$（其第三个寄存器中具有 $\| 0 chevron.r$）与在前两个寄存器中具有 $\| j chevron.r \| x_j chevron.r$ 的态的线性组合，因此 $\| phi.alt chevron.r$ 位于 $Pi_x$ 的子空间中，从而也是 $2 Pi_x - I$ 的特征值为 1 的特征向量。因此 $\| phi.alt chevron.r$ 是 $U_x = \( 2 Pi_x - I \) \( 2 Lambda - I \)$ 的特征值为 1 的特征向量。

]

#thm-box("断言", 4, fill: rgb("#f1f7f1"), bar: rgb("#4e6f52"), [

$\| t_x^(-) chevron.r$ 接近于 $U_x$ 的特征态的叠加，其特征值形式为 $e^(i theta)$，其中 $theta in \( - pi \, pi \]$ 且 $\| theta \| > Theta = 1 \/ \( 1000 A \)$。

])

#proof-box[

令 ${ \| beta chevron.r }$ 为 $U_x$ 的一组完备正交特征向量集，对应的特征值为 $e^(i theta_beta)$, $theta_beta in \( - pi \, pi \]$。 令 $P_Theta = sum_(beta : \| theta_beta \| lt.eq Theta) \| beta chevron.r chevron.l beta \|$ 为在小特征相位特征向量上的投影算子。 定义向量 $w = 100 sqrt(A) \| psi_x chevron.r$ 和 $v = P_Theta Pi_x w = P_Theta \| t_x^(-) chevron.r$。我们的目标是证明 $v$ 的范数很小。

为此，定义 $v' = \( 2 Lambda - I \) v$ 和 $v'' = \( 2 Pi_x - I \) v' = U_x v$，并注意 $ ∥v - v''∥^2 = ∥sum_(beta : \| theta_beta \| lt.eq Theta) \( 1 - e^(i theta_beta) \) chevron.l beta \| v chevron.r \| beta chevron.r∥^2 = sum_(beta : \| theta_beta \| lt.eq Theta) \| 1 - e^(i theta_beta) \|^2 dot.op \| chevron.l beta \| v chevron.r \|^2 lt.eq 2 \( 1 - cos Theta \) ∥v∥^2 lt.eq Theta^2 ∥v∥^2 . $ 因为 $v + v' = 2 Lambda v$，向量 $v + v'$ 位于对应于 $Lambda$ 的子空间中，因此与 $\| psi_x chevron.r$ 和 $w = 100 sqrt(A) \| psi_x chevron.r$ 正交。 我们随后得到 $ 0 = chevron.l v + v' \| w chevron.r = chevron.l v + v' \| Pi_x \| w chevron.r + chevron.l v + v' \| \( I - Pi_x \) \| w chevron.r = chevron.l v + v'' \| Pi_x \| w chevron.r + chevron.l v - v'' \| \( I - Pi_x \) \| w chevron.r \, $ 其中最后一个等式利用了 $v' + v'' = 2 Pi_x v'$（因此 $Pi_x \( v' + v'' \) = 2 Pi_x v'$ 且 $Pi_x v' = Pi_x v''$）以及 $v' - v'' = 2 \( I - Pi_x \) v'$（因此 $\( I - Pi_x \) v' = - \( I - Pi_x \) v''$）。 我们现在可以将 $∥v∥$ 的上界表示为 $ ∥v∥^2 & = \| chevron.l v \| P_Theta Pi_x \| w chevron.r \| = \| chevron.l v \| Pi_x \| w chevron.r \|\
 & = 1 / 2 \| chevron.l v - v'' \| Pi_x \| w chevron.r + chevron.l v + v'' \| Pi_x \| w chevron.r \| = 1 / 2 \| chevron.l v - v'' \| \( 2 Pi_x - I \) \| w chevron.r \|\
 & lt.eq 1 / 2 ∥v - v''∥ dot.op ∥w∥ lt.eq 1 / 2 Theta ∥v∥ dot.op 100 sqrt(A) ∥psi_x∥\
 & lt.eq 1 / 2 frac(1, 1000 A) ∥v∥ dot.op 100 sqrt(A) (0.01 / sqrt(A) + sqrt(A)) = (1 / 20 + frac(1, 2000 A)) ∥v∥ \, $ 其中第一个不等式是 Cauchy-Schwarz 不等式。 这意味着 $∥v∥ lt.eq 1 \/ 20 + 1 \/ \( 2000 A \)$，该值很小（我们可以假设 $A gt.eq 1$）。

]

精度为 $Theta \/ 2$ 的相位估计可以区分这两种情况（特征相位 0 与 $gt.eq Theta$）。这允许我们在 $\| t_x^(+) chevron.r$ 前面放置一个 $+$，并在 $\| t_x^(-) chevron.r$ 前面放置一个 $-$：运行相位估计，每当相位估计的绝对值为 $> Theta \/ 2$ 时，就乘以 $- 1$， 然后对相位估计进行逆运算。 相位估计使用了 $O \( 1 \/ Theta \) = O \( A \)$ 次 $U_x$ 的应用，因此正如所承诺的那样，对 $x$ 进行了 $O \( A \)$ 次查询。 由于 断言 3 和 4 说的是"接近"而非"等于"，以及相位估计存在小的近似误差，该过程中存在微小误差。相应地，我们的最终态将接近 $\| 1 chevron.r \| f \( x \) chevron.r \| 0 chevron.r$ 但不一定等于它，最终我们得到了一个用于 $f$ 的 $O \( A \)$-查询量子算法，且具有较小的错误概率。

需要注意的是，该上界是针对算法的查询复杂度，而非门复杂度。该算法的门数是 $O \( A \)$ 乘以实现反射 $2 Lambda - I$ 所需的门数（反射 $2 Pi_x - I$ 相对容易实现，参见 习题 12.5）。通常情况下，这个门数可能非常大，但在某些情况下可以做得相当小，例如 \[18\]。

== 应用
让我们看看如何从对偶对抗（dual adversary）推导出用于 $N$-位 OR 函数的 $O \( sqrt(N) \)$-查询量子算法，针对 $N$-位输入 $x$ 被承诺至多包含一个 1-位的特殊情况。考虑所有可能输入的集合 $cal(D) = { 0^N \, e_1 \, dots.h \, e_N }$。对于对偶对抗界，我们需要为每个 $x in cal(D)$ 和 $j in \[ N \]$ 选择向量 $u_(x j) \, v_(x j)$。这里，维度为 1 的向量（即标量）已经足够：我们为所有 $j$ 定义 $u_(0^N j) = v_(0^N j) = 1 \/ N^(1 \/ 4)$， 若 $j = k$ 则 $u_(e_k j) = v_(e_k j) = N^(1 \/ 4)$，否则为 $u_(e_k j) = v_(e_k j) = 0$。 对于目标函数，注意对于每个 $x$，$sum_j u_(e_k j)^2 = sum_j v_(e_k j)^2 = sqrt(N)$；对于 $x = 0^N$，这是因为每个 $N$ $j$ 都对总和贡献了 $\( 1 \/ N^(1 \/ 4) \)^2 = 1 \/ sqrt(N)$，而对于 $x = e_k$，只有一个非零贡献，即 $j = k$ 的 $\( N^(1 \/ 4) \)^2 = sqrt(N)$。同样容易验证对于所有 $x \, y in cal(D)$ 都有 $sum_(j : x_j eq.not y_j) u_(x j) v_(y j) = \[ f \( x \) eq.not f \( y \) \]$。

许多新的量子算法已从 $upright("ADV")^plus.minus$ 的对偶 SDP 中推导出来，例如用于寻找 $k$-碰撞 \[42\]、学习和测试"juntas"（仅依赖于少量坐标的函数）\[45, 18\]、图中的 $s t$-连通性 \[48\] 以及公式求值 \[221, 19\]。 通常，为一个目标值较小的对偶 SDP 找到一个可行解 ${ u_(x j) \, v_(x j) }$ 是相当困难且不直观的，但 Belovs 的学习图（learning graphs）\[43\] 有时可以帮助构建更直观的可行解。

== 完美组合与 AND-OR 树
如果我们有两个布尔函数 $f : { 0 \, 1 }^n arrow.r { 0 \, 1 }$ 和 $g : { 0 \, 1 }^m arrow.r { 0 \, 1 }$，那么我们可以定义它们的组合函数 $F = f compose g^n$（在 $N = n m$ 位上），表示为 $ F \( x^1 \, dots.h \, x^n \) = f \( g \( x^1 \) \, dots.h \, g \( x^n \) \) $ 其中每个 $x^i in { 0 \, 1 }^m$。 对抗界的一个优美性质是 #emph[完美组合]： $ upright("ADV")^plus.minus \( F \) = upright("ADV")^plus.minus \( f \) upright("ADV")^plus.minus \( g \) . $ 这里没有隐藏的常数因子！ 该组合性质的上界 $upright("ADV")^plus.minus \( F \) lt.eq upright("ADV")^plus.minus \( f \) upright("ADV")^plus.minus \( g \)$ 可以通过将 $f$ 和 $g$ 的对偶 SDP 的可行解组合成 $F$ 的对偶 SDP 的可行解来证明。类似地，下界 $upright("ADV")^plus.minus \( F \) gt.eq upright("ADV")^plus.minus \( f \) upright("ADV")^plus.minus \( g \)$ 可以通过将 $f$ 和 $g$ 的原始 SDP 的可行解组合来证明。我们将跳过这些相当技术性的细节，参见 \[47\] 以获取更强、更一般结果的证明。

由于广义对抗界的最优性，根据组合性质可知，$F$ 的量子查询复杂度等于 $f$ 和 $g$ 查询复杂度的乘积（相差一个常数因子）。 例如，对于 第 11 章 末尾提到的 $N = k^2$ 位上的 2 层 AND-OR 树，我们立即得到一个最优的 $O \( sqrt(N) \)$-查询量子算法，事实是 $k$-位 AND 和 OR 函数各自的量子查询复杂度（因此 $upright("ADV")^plus.minus$）等于 $Theta \( sqrt(k) \)$$f$$g$。 注意，我们这里并非直接组合有界误差算法（例如，试图在另一个 Grover 之上叠加 Grover 来计算 AND-OR 树）： 在对抗界的层面上对组合函数进行推理，最后再转化为量子查询算法，可以巧妙地规避组合有界误差算法的错误概率如何影响 $F$ 最终算法错误概率的问题。

这种组合结果如果以更微妙的方式使用，也可以为评估 #emph[博弈树] 提供量子加速。想象一个双人游戏，例如国际象棋。首先白方选择若干可能走法中的一种，然后黑方选择若干走法中的一种，依此类推。我们可以将其想象成一棵树，根节点是初始位置，叶节点是最终位置（胜、负或平）。如果我们为每个叶节点分配一个二进制值来表示白方是否获胜，那么整个游戏的评估就是一个大型、多层、非平衡的 AND-OR 树。如果轮到白方且至少有一个子树评估为 1，则当前位置也为 1：白方存在获胜走法（这对应于 OR 函数）。 如果轮到黑方且当前位置的子树中有一个被标记为 0，则当前位置也被标记为 0，因为黑方有不输的走法（这是 AND 函数）。树根的值表示白方是否有一系列保证获胜的走法。利用对抗界进行更微妙的 AND-OR 组合，存在一种量子算法，使用大约 $sqrt(N)$ 次对叶节点二进制值的查询来评估该树 \[19, 219\]。相比之下，经典算法在最坏情况下必须评估几乎所有 $N$ 个叶节点，除非树的分支因子非常小 \[228\]。

#heading(level: 2, numbering: none)[习题]
#exercise-item("12.1", [

考虑 4-位布尔函数 $g \( x_0 \, x_1 \, x_2 \, x_3 \)$，当且仅当 4-位输入 $x$ 是递增或递减时为 1，即如果 $x in { 0000 \, 0001 \, 0011 \, 0111 \, 1111 \, 1110 \, 1100 \, 1000 }$。 令 $f$ 为通过将 $g$ 与自身组合 $d$ 次得到的 $N = 4^d$ 输入位上的函数，形成一棵深度为 $d$ 的树，其中每个内部节点的值是通过对其 4 个子节点的值应用 $g$ 得到的，输入位位于 $N$ 个叶节点上。

+ 证明 $d e g \( g \) lt.eq 2$ 和 $d e g \( f \) lt.eq 2^d$。

+ 证明多项式方法无法证明 $f$ 的有界误差量子查询复杂度存在优于 $O \( sqrt(N) \)$ 的下界。

+ 已知 $upright("ADV")^plus.minus \( g \) > 2.51 dots.h$（参见 \[44, Example 3.35\] 的证明，或者你可以使用 SDP 求解器）。利用这一点证明对于某些 $c > 1 \/ 2$ 有 $upright("ADV")^plus.minus \( f \) gt.eq N^c$。

注：本题表明广义对抗界有时能证明比多项式方法强得多的下界。顺便提一下，\[44, Example 3.3\] 也表明，如果我们限制对抗矩阵具有非负项，那么我们能为 $g$ 证明的最佳对抗下界是 2.5，因此对于具有此类限制 $Gamma$ 的量子查询复杂度 $f$，我们能证明的最佳下界至多为 $Omega \( 2.5^d \)$。所以这个例子也表明，"负权重" $upright("ADV")^plus.minus$ 可以给出比"非负权重"版本的对抗界好得多的界。

])

#exercise-item("12.2", [

\(H) 本题证明了 断言 1。 在下文中，$x \, y$ 总是遍历 $cal(D)$。

+ 令 $P_1 \, P_0$ 分别表示在输出为 1 和 0 的子空间上的投影算子。假设输入 $x \, y$ 具有 $f \( x \) eq.not f \( y \)$。 \
  证明 对于所有 $t \, x \, y$，$chevron.l psi_x^t \| psi_y^t chevron.r = chevron.l psi_x^t \| P_(f \( x \)) dot.op P_(1 - f \( y \)) \| psi_y^t chevron.r + chevron.l psi_x^t \| P_(1 - f \( x \)) dot.op P_(f \( y \)) \| psi_y^t chevron.r$。

+ 定义非归一化态 $\| phi.alt chevron.r = sum_x alpha_x P_(f \( x \)) \| psi_x^T chevron.r \| x chevron.r$ 和 $\| phi.alt^perp chevron.r = sum_x alpha_x P_(1 - f \( x \)) \| psi_x^T chevron.r \| x chevron.r$。 证明 $∥\| phi.alt chevron.r∥^2 + ∥\| phi.alt^perp chevron.r∥^2 = 1$, $∥\| phi.alt^perp chevron.r∥^2 lt.eq epsilon$ 和 $∥\| phi.alt chevron.r∥ dot.op ∥\| phi.alt^perp chevron.r∥ lt.eq sqrt(epsilon \( 1 - epsilon \))$。

+ 证明 $\| S_T \| lt.eq 2 \| chevron.l phi.alt \| \( I ⊗ Gamma \) \| phi.alt^perp chevron.r \|$。

+ 证明 $\| S_T \| lt.eq 2 sqrt(epsilon \( 1 - epsilon \)) thin ∥Gamma∥$。

])

#exercise-item("12.3", [

\(H) 本题证明了 断言 2。为了证明方便，假设存在相位预言机（phase-oracle），因此 $T$-查询算法将采用 $U_T O_(x \, plus.minus) U_(T - 1) dots.h.c U_1 O_(x \, plus.minus) U_0$ 的形式，应用于初始态 $\| 0^m chevron.r$，随后对第一个量子比特进行测量以产生输出位。在下文中，$x \, y$ 总是遍历 $cal(D)$，而 $i$ 遍历 $\[ N \]$。

+ 证明 $S_t - S_(t + 1) = sum_(x \, y) Gamma_(x y) alpha_x^(*) alpha_y chevron.l psi_x^t \| \( I - O_(x \, plus.minus) O_(y \, plus.minus) \) \| psi_y^t chevron.r$。

+ 令 $P_i = \| i chevron.r chevron.l i \| ⊗ I$ 为查询寄存器为 $\| i chevron.r$ 的子空间上的投影算子。定义 $\| phi.alt_i^t chevron.r = sum_x alpha_x P_i \| psi_x^t chevron.r \| x chevron.r$。 证明 $sum_i ∥\| phi.alt_i^t chevron.r∥^2 = 1$。

+ 证明 $S_t - S_(t + 1) = 2 sum_i chevron.l phi.alt_i^t \| \( I ⊗ Gamma_i \) \| phi.alt_i^t chevron.r$。

+ 证明 $\| S_t - S_(t + 1) \| lt.eq 2 max_i ∥Gamma_i∥$。

])

#exercise-item("12.4", [

\(H) 以下是所谓标准形式的原始-对偶 SDP 对： $ min & upright("Tr") \( C X \) &  & max & b^T y\
"满足" & upright("Tr") \( A_i X \) = b_i med med forall i in \[ m \] &  & "满足" & sum_(i = 1)^m y_i A_i prec.curly.eq C\
 & X succ.curly.eq 0 &  &  & \
 $ 此处的输入由 Hermitian $n times n$ 矩阵 $C \, A_1 \, dots.h \, A_m$ 和向量 $b in bb(R)^m$ 组成。 $n times n$ 矩阵 $X$ 是原始问题的变量，向量 $y in bb(R)^m$ 是对偶问题的变量。 证明"弱对偶性"始终成立：对于原始问题的每一个可行解 $X$ 和对偶问题的每一个可行解 $y$，我们有 $upright("Tr") \( C X \) gt.eq b^T y$。

])

#exercise-item("12.5", [

展示如何通过 1 次对 $x$ 的相位查询、一个 $Z$-门以及一个判断第三个寄存器是否为 $\| 0 chevron.r$ 的电路来实现反射 $2 Pi_x - I$。

])
