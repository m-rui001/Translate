// 附录 A 杂项概率论背景
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

#pagebreak(weak: true)
#counter(heading).step()
#heading(level: 1, numbering: none)[附录 A　杂项概率论背景]

设 $cal(F)_0 subset.eq cal(F)_1 subset.eq dots.c$ 是一列 $sigma$-代数。用 $EE[X | cal(F)_k]$ 表示随机变量 $X$ 关于 $cal(F)_k$ 的条件期望。

在本书中，$cal(F)_k$ 表示第 $k$ 次迭代之前的信息，Lyapunov 函数 $V^k$ 是 $cal(F)_k$-可测的。因此 $EE[V^k | cal(F)_k] = V^k$。不用测度论语言来说，$EE[dot | cal(F)_k]$ 表示以第 $k$ 次迭代之前的信息为条件的期望，而 $V^k$ 由第 $k$ 次之前的迭代随机性决定。例如，在 §5.1 的定理 2 中，我们（隐含地）使用 Lyapunov 函数 $V^k = norm(x^k - x^?)^2$。由于 $x^k$ 由（非随机的）起点 $x^0$ 与随机指标 $i(0), i(1), dots, i(k-1)$ 决定，有 $EE[V^k | cal(F)_k] = V^k$，因为一旦以第 $k$ 次迭代之前的信息为条件，$V^k$ 就没有随机性。

#theorem(title: [上鞅收敛定理])[
  设 $V^k$ 与 $S^k$ 是 $cal(F)_k$-可测随机变量，对 $k = 0, 1, dots$ 几乎必然满足 $V^k >= 0$、$S^k >= 0$。假设对 $k = 0, 1, dots$ 有

  #align(center, math.equation(block: true, numbering: none, $EE[V^(k+1) | cal(F)_k] <= V^k - S^k.$))

  则几乎必然有：
  1. $V^k -> V^infinity$；
  2. $sum_(k=0)^infinity S^k < infinity$。

  （注意极限 $V^infinity$ 是随机变量。）
]

这一上鞅收敛定理归功于 Doob [130]，其证明可在许多标准概率论教材中找到。（标准的上鞅收敛定理稍微更一般。）

#theorem[
  设 $V^k$、$S^k$、$U^k$ 是 $cal(F)_k$-可测随机变量，对 $k = 0, 1, dots$ 几乎必然满足 $V^k >= 0$、$S^k >= 0$、$U^k >= 0$。设 $beta_0, beta_1, dots$ 是非负（非随机）标量，满足 $sum_(k=0)^infinity beta_k < infinity$。假设几乎必然

  #align(center, math.equation(block: true, numbering: none, $EE[V^(k+1) | cal(F)_k] <= (1 + beta_k) V^k - S^k + U^k$))

  且 $sum_(i=1)^infinity U^i < infinity$。则几乎必然有：
  1. $V^k -> V^infinity$；
  2. $sum_(k=0)^infinity S^k < infinity$。

  （注意极限 $V^infinity$ 是随机变量。）
]

这一“几乎上鞅”收敛定理归功于 Robbins 与 Siegmund [370]。

#theorem[
  设 $M^k$ 对 $k = 0, 1, dots$ 是 $cal(F)_k$-可测随机变量。假设

  #align(center, math.equation(block: true, numbering: none, $EE[M^(k+1) | cal(F)_k] = M^k$))

  几乎必然，$EE[norm(M^k)^2] < infinity$ 对一切 $k = 0, 1, dots$ 成立，且

  #align(center, math.equation(block: true, numbering: none, $sum_(k=0)^infinity EE[norm(M^(k+1) - M^k)^2 | cal(F)_k] < infinity$))

  几乎必然。则几乎必然有 $M^k -> M^infinity$。（注意极限 $M^infinity$ 是随机变量。）
]

该结果的证明可见 Dembo 讲义 [127] 的定理 5.3.33。
