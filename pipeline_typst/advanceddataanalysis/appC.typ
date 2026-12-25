// 自动生成：appC
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 附录 C　误差传播与导出量的标准误

回顾一下，对于由本身带有估计误差的量所构成的函数，我们如何求其近似标准误。

假设我们想估计某个量 $theta$。我们基于数据计算出一个估计 $hat(theta)$，由于数据或多或少带有随机性，$hat(theta)$ 也是如此。衡量 $hat(theta)$ 中纯统计噪声或不确定性的一种便捷方式，就是它的标准差。这就是我们对 $theta$ 的估计的标准误。标准误并不是概括这种噪声的唯一方式，也不是完全充分的方式，但它往往很有用。

假设我们的估计 $hat(theta)$ 是某些同样被估计的中间量 $hat(psi)_1, hat(psi)_2, dots, hat(psi)_p$ 的函数：

#deq("C.1")[$hat(theta) = f(hat(psi)_1, hat(psi)_2, dots, hat(psi)_p)$]

例如，$theta$ 可能是两组期望值之差，其中 $psi_1$ 和 $psi_2$ 分别是两组的期望值，而 $f(psi_1, psi_2) = psi_1 - psi_2$。如果我们对每个原始量 $hat(psi)_i$ 都有标准误，那么似乎我们应该能够得到导出量 $hat(theta)$ 的标准误。事实上确实有一种简单（尽管是近似的）方法可以做到这一点，称为#strong[误差传播]#footnote[有时也称为 delta 方法。]。

我们从（还能是什么呢？）泰勒展开（附录 B）开始。我们用 $psi_i^*$ 表示由 $hat(psi)_i$ 所估计的真值（总体值或系综值）。

#deq("C.4")[$
  f(psi_1^*, dots, psi_p^*) ≈ f(hat(psi)_1, dots, hat(psi)_p) + sum_(i=1)^(p) (psi_i^* - hat(psi)_i) frac(∂f, ∂psi_i)|_(psi=hat(psi)) \
  f(hat(psi)_1, dots, hat(psi)_p) ≈ f(psi_1^*, dots, psi_p^*) + sum_(i=1)^(p) (hat(psi)_i - psi_i^*) frac(∂f, ∂psi_i)|_(psi=psi^*) \
  hat(theta) ≈ theta^* + sum_(i=1)^(p) (hat(psi)_i - psi_i^*) f'_i(hat(psi))
$]

引入 $f_i^'$ 作为 $frac(∂f, ∂psi_i)|_(psi=hat(psi))$ 的缩写。此时等式左边就是我们要求标准误的那个量。

我之所以做这一变换，是因为现在 $theta$ 是一些随机量的（近似！）线性函数，这些随机量的方差我们已知，而所需的导数我们也能计算。

回忆一下方差的运算规则：若 $X$ 和 $Y$ 是随机变量，$a, b$ 和 $c$ 是常数，则

#deq("C.7")[$bb(V)[a] = 0,$]
#deq(none)[$bb(V)[a + b X] = b^2 bb(V)[X],$]
#deq(none)[$bb(V)[a + b X + c Y] = b^2 bb(V)[X] + c^2 bb(V)[Y] + 2 b c "Cov"[X, Y].$]

虽然我们不知道 $f(psi_1^*, psi_2^*, dots, psi_p^*)$，但它是常数，因此方差为 0。类似地，$bb(V)[hat(psi)_i - psi_i^*] = bb(V)[hat(psi)_i]$。反复将这些规则应用于式 C.4，可得

#deq("C.8")[$bb(V)[hat(theta)] ≈ sum_(i=1)^(p) (f'_i(hat(psi)))^2 bb(V)[hat(psi)_i] + 2 sum_(i=1)^(p-1) sum_(j=i+1)^(p) f'_i(hat(psi)) f'_j(hat(psi)) "Cov"[hat(psi)_i, hat(psi)_j]$]

于是 $hat(theta)$ 的标准误就是上式的平方根。

如果我们对组间差异这一简单情形套用这条规则，$f(psi_1, psi_2) = psi_1 - psi_2$，就会发现

#deq("C.9")[$bb(V)[hat(theta)] = bb(V)[hat(psi)_1] + bb(V)[hat(psi)_2] - 2 "Cov"[hat(psi)_1, hat(psi)_2]$]

这与我们用方差运算的基本规则所得的结果一致。式 C.8 中的近似来自 $f$ 中的非线性。

如果初始量的估计量互不相关，式 C.8 就简化为

#deq("C.10")[$bb(V)[hat(theta)] ≈ sum_(i=1)^(p) (f'_i(hat(psi)))^2 bb(V)[hat(psi)_i]$]

同样，$hat(theta)$ 的标准误就是它的平方根。式 C.10 这一特例有时被称为误差传播公式，但我认为这个名称更适合用来称呼更一般的式 C.8。
