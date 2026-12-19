// 第 4 章 并行计算
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 并行计算

本章简要讨论计算复杂性与并行计算的基本概念。我们所考虑的计算复杂性概念在某种意义上是不完整的，因为它只计算算术运算的代价，而忽略了计算主体之间的协调与通信等其他代价。尽管如此，这一框架对于分析算法的运行时间仍是一个有用的近似。

== 通过浮点运算次数衡量计算复杂性

一次浮点运算或一个 flop 是用浮点数执行的单个算术运算。因此，一次加法、减法、乘法或除法都算作一个 flop。为简单起见，我们把诸如 $exp(x)$、$log(x)$ 或 $sqrt(x)$ 这样的非初等函数的单次求值也算作一个 flop。

例如，对于 $x in RR^n$，我们可以用 $n$ 次乘法、$n - 1$ 次加法和 1 次平方根求值来计算 $norm(x) = sqrt(x_1^2 + dots.c + x_n^2)$。总共，计算 $norm(x)$ 需要 $2n = O(n)$ 个 flops。

矩阵–向量乘积 $A x$（其中 $A in RR^(m times n)$、$x in RR^n$）需要 $O(m n)$ 个 flops。矩阵–矩阵乘积 $A B$（其中 $A in RR^(m times n)$、$B in RR^(n times p)$）需要 $O(m n p)$ 个 flops。在计算 $A B x$（其中 $A in RR^(m times n)$、$B in RR^(n times p)$、$x in RR^p$）时，更好的做法是使用公式 $A(B x)$（需要 $O(m n + n p)$ 个 flops），而不是公式 $(A B)x$（需要 $O(m n p)$ 个 flops）。给定方阵 $A in RR^(n times n)$，矩阵逆 $A^(-1)$ 需要 $O(n^3)$ 个 flops。

现代 CPU 的时钟速度约为 1 GHz 至 5 GHz，我们可以预期它们每秒大约计算 $10^9$ 个 flops，即 1 gigaflop。这一粗略估计在预测算法的运行时间以及分析算法的计算瓶颈可能位于何处时相当有用。另一方面，它只是一个非常粗略的估计：误差可能达到 10 倍甚至 100 倍。

*算法与方法。* 在本书中，“算法”与“方法”这两个词都指对如何计算某个量为目标的规范说明。然而它们有区别：方法是使用数学方程表达的高层次描述，而算法是更字面、逐步的程序，无歧义地描述计算机所执行的步骤。尽管这一区分并不精确，但它很有用。若算法实现了方法所描述的思想，我们就说该算法实现了该方法，并称该算法为该实现。

在严格的讨论中，只应当把 flop 次数归给算法，而不是方法。例如，考虑方法

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha A^top (A x^k - b),$))

其中 $A in RR^(m times n)$、$b in RR^m$。对应于公式 $A^top (A x^k - b)$ 的算法每次迭代需要 $O(m n)$ 个 flops，而对应于公式 $(A^top A) x^k - A^top b$ 的算法每次迭代需要 $O(n^2)$ 个 flops（假设 $A^top A in RR^(n times n)$ 与 $A^top b in RR^m$ 已经预先计算并存储）。实现一个用数学方程写出的方法往往不止一种方式。不过，当所考虑的实现在上下文中清楚时，我们非正式地把 flop 次数归给方法。

*flop 计数算子。* 定义 flop 计数算子

#align(center, math.equation(block: true, numbering: none, $F[{x_1, dots, x_n} |-> {y_1, dots, y_m} | A]$))

为给定 ${x_1, dots, x_n}$ 时算法 $A$ 计算 ${y_1, dots, y_m}$ 所处理的 flop 次数。再次强调，决定 flop 次数的是具体算法 $A$，而不是方法。当算法在上下文中清楚时，我们省略对 $A$ 的依赖，写作

#align(center, math.equation(block: true, numbering: none, $F[{x_1, dots, x_n} |-> {y_1, dots, y_m}].$))

当输入和/或输出是单个量时，我们省略花括号并写作 $F[x |-> y]$。

例如，我们写

#align(center, math.equation(block: true, numbering: none, $F[x |-> norm(x)] = 2n = O(n)$))

以及

#align(center, math.equation(block: true, numbering: none, $F[A |-> (I + alpha A^top A)^(-1)] = F[A |-> I + alpha A^top A] + F[I + alpha A^top A |-> (I + alpha A^top A)^(-1)] = O(m n^2) + O(n^3) = O((m + n)n^2).$))

再例如，考虑

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/2 norm(A x - b)^2 + lambda norm(x)_1,$))

其中 $A in RR^(m times n)$、$b in RR^m$、$lambda > 0$。如 §2.7.4 所讨论，采用 DRS 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = (I + alpha A^top A)^(-1)(z^k + alpha A^top b); quad x^(k+1) = S(2 x^(k+1\/2) - z^k; alpha lambda); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2),$))

其中 $S$ 是软阈值算子。直接而朴素的实现每次迭代需要

#align(center, math.equation(block: true, numbering: none, $F[z^k |-> z^(k+1)] = F[A |-> (I + alpha A^top A)^(-1)] + F[{z^k, (I + alpha A^top A)^(-1)} |-> x^(k+1\/2)] + F[{x^(k+1\/2), z^k} |-> x^(k+1)] + F[{z^k, x^(k+1\/2), x^(k+1)} |-> z^(k+1)] \
  = O((m + n)n^2) + O((n + m)n) + O(n) + O(n) = O((m + n)n^2)$))

个 flops。

可以降低这一代价。当 $m >= n$ 时，以代价

#align(center, math.equation(block: true, numbering: none, $F[A |-> (I + alpha A^top A)^(-1)] = O(m n^2)$))

预先计算 $(I + alpha A^top A)^(-1)$，并以代价

#align(center, math.equation(block: true, numbering: none, $F[{alpha, A, b} |-> alpha A^top b] = O(m n)$))

计算 $alpha A^top b$。在后续迭代中，使用预先计算的量把代价降低到

#align(center, math.equation(block: true, numbering: none, $F[{z^k, (I + alpha A^top A)^(-1), alpha A^top b} |-> z^(k+1)] = F[{z^k, (I + alpha A^top A)^(-1), alpha A^top b} |-> x^(k+1\/2)] + F[{x^(k+1\/2), z^k} |-> x^(k+1)] + F[{z^k, x^(k+1\/2), x^(k+1)} |-> z^(k+1)] \
  = O(n^2) + O(n) + O(n) = O(n^2)$))

个 flops 每次迭代。

== 并行计算

在并行计算中，计算由多个计算单元同时进行，例如 CPU 中的多个核心、GPU 中的多个核心，或通过互联网连接的多个计算机。并行计算的一个（过度）简化视角是：把一组计算主体看作在协调并共同完成单个任务。

假设有 $p$ 个处理器。若 $A, B in RR^(m times n)$ 且 $p <= m n$，则每个处理器用 $O(m n \/ p)$ 个 flops 就能算出 $C = A + B$。为看清原因，考虑如下算法：

#algo([并行加法])[
  ```text
  parallel for i=1,...,m, j=1,...,n {
    C[i,j] = A[i,j] + B[i,j]
  }
  ```
]

“parallel for”循环代表 $m n$ 个独立任务。若 $p$ 整除 $m n$，则 $p$ 个处理器中的每一个都可以恰好执行 $m n$ 个任务中的 $m n \/ p$ 个。否则，把 $m n$ 个任务划分为 $p$ 组，每组大小约为 $m n \/ p$，并分配给 $p$ 个处理器。

若一个计算任务几乎不费力就能划分为并行部分，则称它是极易并行的（embarrassingly parallel）。（极易并行是好事。）例如，$v = A x$ 的计算是极易并行的：

#algo([并行矩阵–向量乘积])[
  ```text
  parallel for i=1,...,m {
    v[i] = 0;
    for j=1,...,n
      v[i] += A[i,j]*x[j]
  }
  ```
]

并非所有计算任务都能从并行计算中受益。考虑 (2.18) 中采用 DRS 的 FPI：

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f)(z^k); quad x^(k+1) = Prox_(alpha g)(2 x^(k+1\/2) - z^k); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2).$))

由于 $Prox_(alpha g)$ 的求值依赖于 $Prox_(alpha f)$ 的求值，一般不可能同时计算 $Prox_(alpha g)$ 与 $Prox_(alpha f)$。当有 $p <= n$ 个处理器时，向量和 $z^k + x^(k+1) - x^(k+1\/2)$ 可以拆成 $p$ 个独立部分，每部分需要 $O(n\/p)$ 个 flops。然而计算瓶颈通常在于 $Prox_(alpha g)$ 或 $Prox_(alpha f)$ 的求值。可能无法用并行计算加速 $Prox_(alpha f)$ 与 $Prox_(alpha g)$ 的求值；若不能，该方法就不能从并行计算中获得显著好处。

*并行 flop 计数算子。* 设 $A$ 是利用 $p$ 个并行计算单元的算法。更具体地说，在 $p$ 个运算相互独立的前提下，$A$ 每步最多可以并行处理 $p$ 个 flops。在某些步骤中，$A$ 可能无法充分利用 $p$ 个计算单元，而只处理少于 $p$ 个 flops。定义并行 flop 计数算子

#align(center, math.equation(block: true, numbering: none, $F_p[{x_1, dots, x_n} |-> {y_1, dots, y_m} | A]$))

为给定 ${x_1, dots, x_n}$ 时 $A$ 计算 ${y_1, dots, y_m}$ 所需的这种步骤数。与前面一样，当算法在上下文中清楚时我们省略对 $A$ 的依赖，当输入和/或输出是单个量时我们省略花括号。

*可并行化的方法与算子。* 若算法利用多个计算单元，则称它是并行的，否则称为串行的。粗略地说，若一个方法有一个并行实现，使用许多处理器（$p >> 1$）能带来显著加速，则称该方法可并行化。若一个方法不可并行化，则称它是串行的。何为“显著”加速取决于具体设定。若存在可并行化的方法来求值某个算子，则称该算子可并行化。

利用并行 flop 计数算子，可以把给定 ${x_1, dots, x_n}$ 时计算 ${y_1, dots, y_m}$ 的方法的可并行化性表述为：对足够大的 $p$，

#align(center, math.equation(block: true, numbering: none, $F_p[{x_1, dots, x_n} |-> {y_1, dots, y_m}] << F[{x_1, dots, x_n} |-> {y_1, dots, y_m}].$))

同样，何为 $<<$ 取决于上下文；但当对某个不太大的 $C > 0$ 有

#align(center, math.equation(block: true, numbering: none, $F_p[{x_1, dots, x_n} |-> {y_1, dots, y_m}] tilde.op C/p F[{x_1, dots, x_n} |-> {y_1, dots, y_m}]$))

时，我们可以放心地说该方法可并行化。类似地，若

#align(center, math.equation(block: true, numbering: none, $F_p[x |-> bb(T)x] << F[x |-> bb(T)x],$))

则算子 $bb(T)$ 可并行化。

*并行归约。* 归约用一个满足结合律的二元运算把一组数合并为一个数。归约的一个常见实例是求和

#align(center, math.equation(block: true, numbering: none, $x_"sum" = sum_(i=1)^m x_i,$))

其中 $x_1, dots, x_n in RR$。用 $p = 1$ 个处理器时，归约需要 $O(n)$ 次运算。

用 $p >= floor(n\/2)$ 个处理器时，归约需要 $O(log n)$ 步。为看清原因，考虑 $n = 8$、$p = 4$ 的例子。下面的示意图所描述的算法需要 $F_p[{x_1, dots, x_8} |-> x_"sum"] = 3$ 步。

#align(center, fig-reduction8())

一般策略是让算法沿一棵二叉树进行：底部有 $floor(n\/2)$ 个并行运算，深度为 $log_2 n$。

用 $p < floor(n\/2)$ 个处理器时，归约需要 $O(n\/p + log p)$ 步。为看清原因，考虑 $n = 40$、$p = 4$ 的例子。下面的示意图所描述的算法需要 $F_p[{x_1, dots, x_40} |-> x_"sum"] = 40\/4 - 1 + log_2 4 = 11$ 步。

#align(center, fig-reduction40())

一般策略是把 $n$ 个数划分为 $p$ 组，每组大小约为 $n\/p$，在 $p$ 组上归约需要 $O(n\/p)$ 步，然后用额外的 $O(log p)$ 步归约 $p$ 个数。

总结如下：

#align(center, math.equation(block: true, numbering: none, $F_p[{x_1, dots, x_n} |-> x_"sum"] = cases(O(n) &"若" p = 1, O(n\/p + log p) &"若" 1 < p < floor(n\/2), O(log n) &"若" p >= floor(n\/2).)$))

用类似的策略，我们可以计算：

- $x_1, dots, x_n in RR$ 的最小值与最大值；
- $x_1, dots, x_n in RR$ 的算术平均、几何平均与乘积；
- 对 $x, y in RR^n$ 的 $⟨x, y⟩$；
- 对 $x in RR^n$ 的 $norm(x)_1$ 与 $norm(x)_infinity$。

*并行矩阵–向量乘法。* 设 $A in RR^(m times n)$、$x in RR^n$，考虑计算矩阵–向量乘积 $b = A x$ 的任务。则

#align(center, math.equation(block: true, numbering: none, $F_p[{A, x} |-> b] = cases(O(m n) &"若" p = 1, O(m n\/p) &"若" p <= m, O(m n\/p + log(p\/m)) &"若" m < p < m n\/2, O(log n) &"若" m n\/2 <= p.)$))

为看清原因：当 $p <= m$ 时，把 $m$ 个独立子任务 $b_i = sum_(j=1)^n A_(i,j) x_j$（$i = 1, dots, m$）大致各分配 $m\/p$ 个给每个处理器；当 $p > m$ 时，为每个 $b_i = sum_(j=1)^n A_(i,j) x_j$ 分配 $p\/m$ 个处理器，用与并行归约相同的策略在 $O(n\/(p\/m) + log(p\/m))$ 步内计算。

$m$ 个 $RR^n$ 中向量的归约的并行 flop 计数由同样的推理得出：当 $x_1, dots, x_m in RR^n$ 时，

#align(center, math.equation(block: true, numbering: none, $F_p[{x_1, dots, x_n} |-> x_1 + dots.c + x_n] = cases(O(m n) &"若" p = 1, O(m n\/p) &"若" p <= m, O(m n\/p + log(p\/m)) &"若" m < p < m n\/2, O(log n) &"若" m n\/2 <= p.)$))

*其他代价：协调与通信。* 对于多核 CPU 上的并行计算，用浮点运算次数分析算法的计算代价是一个有用的近似。然而对其他并行计算环境，这可能不够。

GPU 上的并行计算依赖成千上万个处理器，它们单独每个都比 CPU 的处理器慢，但总体上提供大得多的计算能力。在 GPU 上，协调与同步的代价可能很显著，因此应加以考虑。

在分布式与去中心化计算中（我们将在 §11 中进一步讨论），许多计算机并行运行并通过互联网等慢速通信信道通信。在这种设定下，通信的代价可能很显著，因此应加以考虑。

=== 例子：有限和优化

当方法依赖矩阵–向量乘法等线性代数运算时，可以对线性代数进行并行化。然而在某些情形下，方法本身在更高层次上就可以并行化。我们讨论几种有限和极小化问题的方法，并说明它们在多大程度上可以并行化。

*光滑函数之和。* 考虑优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + 1/m sum_(i=1)^m h_i (x),$))

其中 $f$ 是 CCP 函数，$h_1, dots, h_m$ 可微且是 CCP 函数。应用于此设定的采用 FBS 的 FPI（即邻近梯度法）为

#align(center, math.equation(block: true, numbering: none, $v^k = -alpha/m sum_(i=1)^m nabla h_i (x^k); quad x^(k+1) = Prox_(alpha f)(x^k + v^k).$))

假设计算 $Prox_(alpha f)$ 需要 $C_f$ 个 flops，计算 $nabla h_i$（$i = 1, dots, m$）需要 $C_h$ 个 flops（或更少）。则对 $p <= min{m, n}$，

#align(center, math.equation(block: true, numbering: none, $F_p[x^k |-> x^(k+1)] = F_p[x^k |-> {nabla h_i (x^k)}_(i=1)^m] + F_p[{nabla h_i (x^k)}_(i=1)^m |-> v^k] + F_p[{x^k, v^k} |-> x^(k+1)] \
  = O(m C_h \/ p) + O(m n \/ p) + O(n\/p + C_f) = O((C_h + n)m\/p + C_f).$))

因此，若 $C_f = O((C_h + n)m\/p)$，则该方法可并行化。

*可邻近化函数之和。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + 1/m sum_(i=1)^m g_i (x),$))

其中 $f, g_1, dots, g_m$ 是 CCP 且可邻近化的。利用我们在 §2.7.4 中见过的共识技巧，把该问题重新表述为

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_m in RR^n) f(x_1) + delta_C (x_1, dots, x_m) + 1/m sum_(i=1)^m g_i (x_i),$))

其中 $C = {(x_1, dots, x_m) | x_1 = dots.c = x_m}$。采用 DRS 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f)(1/m sum_(i=1)^m z_i^k); quad x_i^(k+1) = Prox_(alpha g_i)(2 x^(k+1\/2) - z_i^k); quad z_i^(k+1) = z_i^k + x_i^(k+1) - x^(k+1\/2) quad (i = 1, dots, m).$))

（见习题 2.29。）假设计算 $Prox_(alpha f)$ 需要 $C_f$ 个 flops，计算 $Prox_(alpha g_i)$ 需要 $C_g$ 个 flops（或更少）（$i = 1, dots, m$）。记 $z^k = (z_1^k, dots, z_m^k)$。则对 $p <= m$，

#align(center, math.equation(block: true, numbering: none, $F_p[z^k |-> z^(k+1)] = F_p[z^k |-> x^(k+1\/2)] + F_p[{z^k, x^(k+1\/2)} |-> z^(k+1)] = O(m n\/p + C_f + C_g m\/p).$))

*可邻近化函数与强凸函数之和。* 考虑原问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + sum_(i=1)^m g_i (a_i^top x - b_i)$))

与对偶问题

#align(center, math.equation(block: true, numbering: none, $argmax_(u_1, dots, u_m in RR) -f^*(-sum_(i=1)^m u_i a_i) - sum_(i=1)^m (g_i^*(u_i) + b_i u_i),$))

它们由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, u_1, dots, u_m) = f(x) + sum_(i=1)^m ⟨u_i, a_i^top x - b_i⟩ - sum_(i=1)^m g_i^*(u_i)$))

生成，其中 $a_1, dots, a_m in RR^n$、$b_1, dots, b_m in RR$，$f$ 是 $RR^n$ 上的强凸 CCP 函数，$g_1, dots, g_m$ 是 $RR$ 上的可邻近化 CCP 函数。应用于对偶问题的采用 FBS 的 FPI（即邻近梯度法）为

#align(center, math.equation(block: true, numbering: none, $x^k = nabla f^*(-sum_(i=1)^m u_i^k a_i); quad u_i^(k+1) = Prox_(alpha g_i^*)(u_i^k + alpha(a_i^top x^k - b_i)) quad (i = 1, dots, m).$))

（由于 $f$ 强凸，$f^*$ 光滑。）假设计算 $nabla f^*$ 需要 $C_f$ 个 flops，计算 $Prox_(alpha g_i^*)$ 需要 $C_g$ 个 flops（或更少）（$i = 1, dots, m$）。则对 $p <= m$ 且 $p <= n$，

#align(center, math.equation(block: true, numbering: none, $F_p[{u_1^k, dots, u_m^k} |-> {u_1^(k+1), dots, u_m^(k+1)}] = O((C_g + n)m\/p + C_f).$))

#example[
  在机器学习中广泛用于分类的支持向量机（SVM）设定下，我们求解

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) lambda/2 norm(x)^2 + sum_(i=1)^m max{1 - y_i a_i^top x, 0},$))

  其中 $a_1, dots, a_m in RR^n$、$y_1, dots, y_m in {-1, 1}$、$lambda > 0$。应用于对偶问题的采用 FBS 的 FPI 为

  #align(center, math.equation(block: true, numbering: none, $x^k = 1/(2 lambda)(-sum_(i=1)^m u_i^k y_i a_i); quad u_i^(k+1) = Pi_([-1, 0])(u_i^k - alpha(1 - y_i a_i^top x^k)) quad (i = 1, dots, m).$))

  于是该方法是可并行化的，因为对 $p <= min{m, n}$ 有

  #align(center, math.equation(block: true, numbering: none, $F_p[{u_1^k, dots, u_m^k} |-> {u_1^(k+1), dots, u_m^(k+1)}] = O(n m\/p).$))
]

=== Amdahl 定律

设想对某个具体问题实例，算法

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = x^k - alpha nabla f(x^k); quad x^(k+1) = Prox_(alpha g)(x^(k+1\/2))$))

计算 $x^(k+1\/2)$ 需要 6 ms，计算 $x^(k+1)$ 需要 3 ms。因此该算法每次迭代需要 9 ms。设想我们把 $x^(k+1\/2)$ 的计算时间从 6 ms 减少到 0 ms。加速比为

#align(center, math.equation(block: true, numbering: none, $9 / (3 + 0) = 3.$))

这一思想实验给出了通过减少 $x^(k+1\/2)$ 的计算时间所能达到的最大加速比的上界：加速比至多为 3。

Amdahl 定律形式化了这一思想。考虑一个任务，其中有一部分按比例占用时间 $eta in [0, 1]$ 来计算。若我们通过更好的数学与并行计算把这一部分的计算时间加速 $s$ 倍，则总加速比为

#align(center, math.equation(block: true, numbering: none, $S(s) = 1 / (1 - eta + eta\/s).$))

我们称这一公式为 Amdahl 定律。

作为推论，有

#align(center, math.equation(block: true, numbering: none, $S(s) <= 1/(1 - eta),$))

即 $1\/(1 - eta)$ 给出了通过加速该部分所能达到的加速比的上界。这蕴涵：一个算法的某一部分只有在它占据运行时间的显著部分时才值得加速。找出瓶颈应当是加速算法的第一步。

#unnumhead[文献注记]

通过计算浮点运算次数来衡量算法的计算复杂性是应用数学中的标准做法。虽然我们的 flop 计数算子 $F$ 并非标准，但它确实形式化了我们在 §5 与 §6 中讨论的随机化与异步坐标更新算法的标准考量。我们对“方法”与“算法”的定义也非标准；这两个词常常互换使用。我们指出，当 $A in RR^(n times n)$、$B in RR^(n times n)$ 时，计算 $A B$ 与 $A^(-1)$ 的所述复杂度 $O(n^3)$ 并非最优。Strassen 算法 [411] 需要 $O(n^2.807)$，Coppersmith–Winograd 算法 [119] 计算 $A B$ 与 $A^(-1)$ 需要 $O(n^2.375)$。Strassen 算法已找到一些实际应用，但不在凸优化中。Coppersmith–Winograd 算法只能对规模大到离谱的矩阵提供优势，因此没有实际用途。

Amdahl 定律由 Amdahl 于 1967 年形式化 [6]。支持向量机由 Cortes 与 Vapnik 于 1995 年提出 [116]。

#unnumhead[习题]

#exer("4.1")[矩阵求逆引理。矩阵求逆引理（或 Sherman–Woodbury–Morrison 公式）指出

  #align(center, math.equation(block: true, numbering: none, $(E + B C)^(-1) = E^(-1) - E^(-1) B(I + C E^(-1) B)^(-1) C E^(-1),$))

  只要 $E$ 可逆。设 $A in RR^(m times n)$ 且 $m <= n$。证明给定 $A$ 并经过 $O(m^2 n)$ flops 的预计算后，每次迭代

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = (I + alpha A^top A)^(-1)(x^k + alpha b)$))

  可用每次迭代 $O(m n)$ flops 计算。]

#exer("4.2")[并行 PDHG。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) sum_(i=1)^ell g_i (A_i x),$))

  其中 $A_1, dots, A_ell in RR^(m times n)$，$g_1, dots, g_ell$ 是 CCP 函数。假设计算 $Prox_(alpha g_i)$ 需要 $O(C_g)$ flops（或更少）（$i = 1, dots, ell$）。找出一个每次迭代用 $O(ell m n + ell C_g)$ flops 求解该问题的方法。该算法能否从并行计算中受益？]

#exer("4.3")[并行 Condat–Vũ。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + h(x) + sum_(i=1)^ell g_i (A_i x - b_i),$))

  其中 $A_1, dots, A_ell in RR^(m times n)$，$g_1, dots, g_ell$ 是 CCP 函数，$f$ 是 CCP 函数，$h$ 可微且是 CCP 函数。假设计算 $Prox_(alpha f)$ 与 $nabla h$ 分别需要 $C_f$ 与 $C_h$ 个 flops，计算 $Prox_(alpha g_i)$ 需要 $O(C_g)$ flops（或更少）（$i = 1, dots, ell$）。找出一个每次迭代用 $O(ell m n + ell C_g + C_f + C_h)$ flops 求解该问题的方法。该算法能否从并行计算中受益？]

#exer("4.4")[并行 PAPC/PDFP2O。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) h(x) + 1/m sum_(i=1)^ell g_i (A_i x),$))

  其中 $A_1, dots, A_ell in RR^(m times n)$，$g_1, dots, g_ell$ 是 CCP 函数，$h$ 可微且是 CCP 函数。假设 $F[x |-> nabla h] = C_h$ 个 flops，且对 $i = 1, dots, ell$，$F[y |-> Prox_(alpha g_i)(y)] <= C_g$。找出一个每次迭代用 $O(ell m n + ell C_g + C_h)$ flops 求解该问题的方法。该方法可并行化吗？]

#exer("4.5")[共识技巧与 DYS。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + 1/m sum_(i=1)^m (g_i (x) + h_i (x)),$))

  其中 $f$ 是 CCP 函数，$g_1, dots, g_m$ 是 CCP 函数，$h_1, dots, h_m$ 可微且是 CCP 函数。共识技巧给出等价问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_m in RR^n) m f(x_1) + delta_C (x_1, dots, x_m) + sum_(i=1)^m (g_i (x_i) + h_i (x_i)).$))

  证明采用 DYS 的 FPI 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f)(1/m sum_(i=1)^m z_i^k); quad x_i^(k+1) = Prox_(alpha g_i)(2 x^(k+1\/2) - z_i^k - alpha nabla h_i (x^(k+1\/2))); quad z_i^(k+1) = z_i^k + x_i^(k+1) - x^(k+1\/2) quad (i = 1, dots, m).$))

  假设计算 $Prox_(alpha f)$ 需要 $C_f$ 个 flops，计算 $Prox_(alpha g_i)$ 需要 $C_g$ 个 flops，计算 $nabla h_i$ 需要 $C_h$ 个 flops（$i = 1, dots, m$）。假设代价 $C_f$ 无法通过并行化进一步降低。对 $p <= min{m, n}$，并行 flop 计数 $F_p[{z_1^k, dots, z_m^k} |-> {z_1^(k+1), dots, z_m^(k+1)}]$ 是多少？为简单起见，可以假设 $m\/p$ 与 $n\/p$ 是整数。
  *提示。* 使用习题 2.29。
  *注记。* 该方法最早由 Raguet 以广义 forward-Douglas–Rachford 之名发表 [339]。]
