// 第 12 章 加速
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 加速

定理 1 建立了不动点残差平方范数上的 $O(1\/k)$ 速率，对定理 2、3 与 6 的设定也可以建立类似的 $O(1\/k)$ 速率。自然要问：这一速率能否改进？答案是肯定的，至少在最坏情形速率上可以。

在优化中，加速是对基本方法的一种修改，用以改进收敛速率；对一阶算法而言，从 $O(1\/k)$ 改进到 $O(1\/k^2)$ 最为常见。加速是一个活跃的研究主题。本章把讨论保持在最低限度，介绍最著名的 Nesterov AGM 以及与本书内容最相关的 APPM/OHM。

== 加速梯度法

考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x),$))

其中 $f$ 是凸且 $L$-光滑的。方法

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = y^k - 1/L nabla f(y^k); quad y^(k+1) = x^(k+1) + (k - 1)/(k + 2) (x^(k+1) - x^k),$))

其中 $x^0 = y^0$，称为 Nesterov 加速梯度法（AGM）。

#theorem[
  假设凸、$L$-光滑函数 $f$ 有极小点 $x^?$。则 AGM 以如下速率收敛：

  #align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) <= (2 L norm(x^0 - x^?)^2) / k^2$))

  对 $k = 1, 2, dots$ 成立。
]

我们可以把 AGM 等价地写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = y^k - 1/L nabla f(y^k); quad z^(k+1) = z^k - (k + 1)/(2 L) nabla f(y^k); quad y^(k+1) = (1 - 2/(k + 2)) x^(k+1) + 2/(k + 2) z^(k+1),$))

其中 $x^0 = y^0 = z^0$；两种形式在生成的 $x^k$- 与 $y^k$-序列相同的意义下等价。见习题 12.1。

#proof[
  *定理 17 的证明。* 首先作一些预备观察。对 $k = -1, 0, 1, dots$，定义 $theta_k = (k + 1)\/2$。容易验证

  $ theta_k^2 - theta_k = theta_(k-1)^2 $ <eq-agm-theta>

  对 $k = 0, 1, dots$ 成立。我们将使用不等式

  $ f(x^(k+1)) - f(y^k) + 1/(2 L) norm(nabla f(y^k))^2 <= 0 $ <eq-agm-1>

  $ f(y^k) - f(x^k) <= ⟨nabla f(y^k), y^k - x^k⟩ $ <eq-agm-2>

  $ f(y^k) - f(x^?) <= ⟨nabla f(y^k), y^k - x^?⟩. $ <eq-agm-3>

  第一个 (12.2) 来自 $L$-光滑性：它蕴涵 $f(x) - L\/2 norm(x - y^k)^2$ 作为 $x$ 的函数是凹的，进而蕴涵

  #align(center, math.equation(block: true, numbering: none, $f(x) - L/2 norm(x - y^k)^2 <= f(y^k) + ⟨nabla f(y^k), x - y^k⟩.$))

  代入 $x = x^(k+1) = y^k - 1\/L nabla f(y^k)$ 即得 (12.2)。第二与第三个不等式 (12.3) 与 (12.4) 来自 $f$ 的凸性。

  定义

  #align(center, math.equation(block: true, numbering: none, $V^k = theta_(k-1)^2 (f(x^k) - f(x^?)) + L/2 norm(z^k - x^?)^2,$))

  其中 $z^k$ 如 AGM 的等价形式所定义。则

  #align(center, math.equation(block: true, numbering: none, $V^(k+1) - V^k = theta_k^2 (f(x^(k+1)) - f(x^?)) + (1/(2 L)) norm(nabla f(y^k))^2 - theta_(k-1)^2 (f(x^k) - f(x^?)) - theta_k ⟨nabla f(y^k), z^k - x^?⟩ <= theta_k^2 (f(y^k) - f(x^?)) - theta_(k-1)^2 (f(x^k) - f(x^?)) - theta_k ⟨nabla f(y^k), z^k - x^?⟩ = (theta_k^2 - theta_k)(f(y^k) - f(x^k)) + theta_k(f(y^k) - f(x^k)) + (theta_k^2 - theta_(k-1)^2)(f(x^k) - f(x^?)) - theta_k ⟨nabla f(y^k), z^k - x^?⟩ <= (theta_k^2 - theta_k)(f(y^k) - f(x^k)) + theta_k(f(y^k) - f(x^?)) - theta_k ⟨nabla f(y^k), z^k - x^?⟩ <= (theta_k^2 - theta_k) ⟨nabla f(y^k), y^k - x^k⟩ + theta_k ⟨nabla f(y^k), y^k - x^?⟩ - theta_k ⟨nabla f(y^k), z^k - x^?⟩ = theta_k ⟨nabla f(y^k), (1 - theta_k) x^k + theta_k y^k - z^k⟩ = 0,$))

  其中第一个等式来自

  #align(center, math.equation(block: true, numbering: none, $L/2 norm(z^k - x^? - theta_k/L nabla f(y^k))^2 - L/2 norm(z^k - x^?)^2 = -theta_k ⟨nabla f(y^k), z^k - x^?⟩ + (theta_k^2)/(2 L) norm(nabla f(y^k))^2,$))

  第一个不等式来自 (12.2)，第二个不等式来自 (12.1)，第三个不等式来自 (12.3) 与 (12.4)，最后一个等式来自 $z^k$ 的定义。这建立了 $V^k <= V^(k-1) <= dots.c <= V^0$，而 $V^k <= V^0$ 蕴涵

  #align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) <= L / (2 theta_(k-1)^2) norm(z^0 - x^?)^2 = (2 L)/k^2 norm(z^0 - x^?)^2.$))
]

*与梯度下降的比较。* 步长为 $alpha = 1\/L$ 的梯度下降（GD）

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - 1/L nabla f(x^k)$))

在函数值上以较慢的速率 $O(1\/k)$ 收敛。为看清这一点，定义

#align(center, math.equation(block: true, numbering: none, $V^k = k(f(x^k) - f(x^?)) + L/2 norm(x^k - x^?)^2$))

并注意

#align(center, math.equation(block: true, numbering: none, $V^(k+1) - V^k = (k + 1)(f(x^(k+1)) - f(x^?)) + f(x^k) - f(x^?) + (L/2)(1/L^2) norm(nabla f(x^k))^2 - (1/L) ⟨nabla f(x^k), x^k - x^?⟩ <= -(k+1)/(2 L) norm(nabla f(x^k))^2 + ⟨nabla f(x^k), x^k - x^?⟩ + 1/(2 L) norm(nabla f(x^k))^2 - ⟨nabla f(x^k), x^k - x^?⟩ = -k/(2 L) norm(nabla f(x^k))^2 <= 0,$))

其中不等式来自 (12.2) 与 (12.4) 的类似物。$V^k <= V^0$ 蕴涵

#align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) <= L/(2 k) norm(x^0 - x^?)^2 - L/(2 k) norm(x^k - x^?)^2 <= L/(2 k) norm(x^0 - x^?)^2.$))

*构造 Lyapunov 函数。* AGM 与 GD（以及后面 APPM）证明中的非增 Lindley 量 $V^k$ 称为 Lyapunov 函数、能量函数或势函数，依赖此类量的证明风格称为 Lyapunov 分析。并非优化中所有收敛证明都使用 Lyapunov 函数，但使用的那些往往更简洁。构造 Lyapunov 函数是一门高度非平凡的艺术；我们简要概述 GD 与 AGM 的构造过程。

设想分析 GD，并猜测收敛速率是 $f(x^k) - f(x^?) = O(1\/k)$。定义 $W^k = k(f(x^k) - f(x^?))$，通过一些分析发现

#align(center, math.equation(block: true, numbering: none, $W^(k+1) - W^k <= L/2 norm(x^k - x^?)^2 - L/2 norm(x^(k+1) - x^?)^2.$))

于是定义 $V^k = k(f(x^k) - f(x^?)) + L\/2 norm(x^k - x^?)^2$ 并给出 Lyapunov 分析。

受此成功鼓舞，人们可能试图定义 $W^k = t_k^2 (f(x^k) - f(x^?))$（$t_k$-序列尚待确定）并分析 $W^(k+1) - W^k$，以证明 GD 更快的速率。若 $t_k$-序列以 $k$ 的量级增长，也许能建立 $O(1\/k^2)$ 速率。然而这样的努力并不能为 GD 导出快于 $O(1\/k)$ 的速率。

对 AGM，我们同样定义 $W^k = t_(k-1)^2 (f(x^k) - f(x^?))$ 并分析 $W^(k+1) - W^k$。用与前面类似的分析，我们得到对 $t_k^2 - t_k <= t_(k-1)^2$ 且 $t_k >= 0$，

#align(center, math.equation(block: true, numbering: none, $W^(k+1) - W^k <= L/2 norm(z^k - x^?)^2 - L/2 norm(z^(k+1) - x^?)^2.$))

一个可取序列是 $t_k = (k + 1)\/2$。于是定义 $V^k = t_k^2 (f(x^k) - f(x^?)) + L\/2 norm(z^k - x^?)^2$ 并给出 Lyapunov 分析。与 $k\/2$ 不同，我们也可以令 $t_0 = 1$，并由 $t_(k+1)^2 - t_(k+1) = t_k^2$ 逐次定义 $t_1, t_2, dots$，这给出略好的速率（参见习题 12.3）。

== 加速邻近点法与优化 Halpern 方法

考虑问题

#align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad 0 in bb(A)x,$))

其中 $bb(A)$ 极大单调。方法

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = bb(J)_(bb(A)) x^k; quad x^(k+1) = y^(k+1) + k/(k + 2) (y^(k+1) - y^k) - k/(k + 2)(y^k - x^(k-1)),$))

其中 $y^0 = x^0$，称为加速邻近点法（APPM）。

再考虑问题

#align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad x = bb(T)x,$))

其中 $bb(T) : RR^n -> RR^n$ 非扩张。我们称

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = 1/(k + 2) x^0 + (k + 1)/(k + 2) bb(T) x^k$))

为优化 Halpern 方法（OHM）。

取 $bb(T) = bb(R)_(bb(A))$，求 $Zer bb(A)$ 元素与求 $Fix bb(T)$ 元素这两个问题等价（参见习题 10.2），并且 APPM 与 OHM 在生成的 $x^k$-序列相同的意义下等价。（见习题 12.2。）

#theorem[
  假设极大单调算子 $bb(A)$ 有零点 $x^?$。则 APPM/OHM 以如下速率收敛：

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k-1) - bb(J)_(bb(A)) x^(k-1))^2 <= norm(x^0 - x^?)^2 / k^2$))

  对 $k = 1, 2, dots$ 成立。
]

注意我们可以等价地把这一结果陈述为

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)x^(k-1) - x^(k-1))^2 <= (4 norm(x^0 - x^?)^2) / k^2.$))

#proof[
  定义 $tilde(bb(A)) y^k = x^(k-1) - y^k$，它蕴涵 $tilde(bb(A)) y^k in bb(A) y^k$。定义

  #align(center, math.equation(block: true, numbering: none, $V^k = k^2 norm(tilde(bb(A)) y^k)^2 + k ⟨tilde(bb(A)) y^k, y^k - x^0⟩ + 1/2 norm(x^0 - x^?)^2 = (k^2)/2 norm(tilde(bb(A)) y^k)^2 + k ⟨tilde(bb(A)) y^k, y^k - x^?⟩ + 1/2 norm(k tilde(bb(A)) y^k - (x^0 - x^?))^2$))

  （$k = 0, 1, dots$）。注意由 $bb(A)$ 的单调性有 $⟨tilde(bb(A)) y^k, y^k - x^?⟩ >= 0$，故 $V^k >= 0$（$k = 0, 1, dots$）。由等价的 OHM 形式，我们有

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) + tilde(bb(A)) y^(k+1) = x^k = 1/(k+1) x^0 + k/(k+1)(2 bb(J)_(bb(A)) - bb(I)) x^(k-1) = k/(k+1)(2 y^k - (y^k + tilde(bb(A)) y^k)) + 1/(k+1) x^0,$))

  整理为

  #align(center, math.equation(block: true, numbering: none, $(k + 1) tilde(bb(A)) y^(k+1) + (k + 1)(y^(k+1) - x^0) + k tilde(bb(A)) y^k - k(y^k - x^0) = 0.$))

  于是

  #align(center, math.equation(block: true, numbering: none, $V^(k+1) - V^k = (k + 1)^2 norm(tilde(bb(A)) y^(k+1))^2 + (k + 1) ⟨tilde(bb(A)) y^(k+1), y^(k+1) - x^0⟩ - k^2 norm(tilde(bb(A)) y^k)^2 - k ⟨tilde(bb(A)) y^k, y^k - x^0⟩ = ⟨(k + 1) tilde(bb(A)) y^(k+1), (k + 1) tilde(bb(A)) y^(k+1) + (y^(k+1) - x^0)⟩ - ⟨k tilde(bb(A)) y^k, k tilde(bb(A)) y^k + (y^k - x^0)⟩ = k(k + 1) ⟨tilde(bb(A)) y^(k+1), y^k - y^(k+1) - tilde(bb(A)) y^k⟩ - k(k + 1) ⟨tilde(bb(A)) y^k, y^k - y^(k+1) - tilde(bb(A)) y^(k+1)⟩ = -k(k + 1) ⟨tilde(bb(A)) y^(k+1) - tilde(bb(A)) y^k, y^(k+1) - y^k⟩ <= 0,$))

  其中最后的不等式来自 $bb(A)$ 的单调性。最后得出结论

  #align(center, math.equation(block: true, numbering: none, $(k^2)/2 norm(tilde(bb(A)) y^k)^2 <= V^k <= V^0 = 1/2 norm(x^0 - x^?)^2.$))
]

== 加速何时能加速？

在优化中（更一般地在应用数学与计算机科学中），收敛速率通常在最坏情形下建立；若给定问题实例不代表最坏情形，实践中观察到的收敛可能快于这一保证。若未加速方法实际以 $O(1\/k)$ 速率收敛，则 $O(1\/k^2)$ 加速会加速收敛。然而，若观察到的收敛已经快于加速方法的保证 $O(1\/k^2)$，则加速并不保证速度提升，甚至可能拖慢收敛。见习题 12.9。

在实践中，加速是一种有时提供速度提升的技术。当存在某个方法的“加速”变体时，应当尝试它，并预期它可能改进或恶化收敛。

#unnumhead[文献注记]

Nesterov 加速梯度法最早于 1983 年提出 [286]。此后，优化中加速一阶方法的研究涌现了大量工作。

关于求非扩张映射不动点问题上不动点残差平方的加速 $O(1\/k^2)$ 速率最早由 Sabach 与 Shtern 于 2017 年建立 [403]。本章的“加速邻近点法”对 $O(1\/k^2)$ 速率有更好的常数，由 Lieder [234] 与 Kim [219] 独立发现。具体地，经典 Halpern 方法 [185] 具有形式

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = lambda_k x^0 + (1 - lambda_k) bb(T) x^k,$))

Lieder 证明取 $lambda_k = 1\/(k + 2)$ 产生所述的 $O(1\/k^2)$ 速率。Kim 使用计算机辅助工具“性能估计问题”[134, 216, 426, 374]，在某一类方法中生成具有最佳理论保证的加速邻近点法。

Nesterov 1983 年的原始论文使用了 Lyapunov 分析 [286]，但这一证明多少被遗忘了，因为 Nesterov 在后来分析并构造加速梯度方法的工作中使用了不同的“估计序列”技术 [287]。Tseng 为各种加速方法给出了统一的 Lyapunov 分析 [433]。本章给出的特定 Lyapunov 分析受到 Bansal 与 Gupta [39] 以及 Taylor 与 Bach [423] 的启发。

本章涵盖了最著名的 Nesterov AGM 以及与本书内容最相关的 APPM/OHM。然而优化文献中还考虑了许多其他加速：Güler 对应用于函数的邻近点法的加速 [183]，Chambolle–Pock 与 Davis–Yin 对 PDHG 与 DYS 的加速 [100, 140]，Nesterov 把其加速推广到涉及闭凸集或可邻近化函数的问题 [288, §2.2.3 与 2.2.4] 及 [291]，以及 Beck 与 Teboulle [73]，Nesterov 应用于结构化凸–凹优化问题的另一种加速 [289]，Auslender 与 Teboulle 把 Nesterov 加速推广到 Bregman 散度设定 [10]，应用于不动点迭代的 Anderson 加速 [8, 451]，Bubeck、Lee 与 Singh 作为 Nesterov 加速替代的几何下降 [52]，Drori、Teboulle、Kim 与 Fessler 作为 Nesterov AGM 改进的优化梯度法 [134, 216, 217]，Van Scoy、Freeman 与 Lynch 在强凸设定下作为 Nesterov AGM 改进的三重动量法 [442]，Lin、Mairal 与 Harchaoui 作为加速未加速方法的元算法的 catalyst 加速 [238, 239]，以及 Kim 与 Fessler 用于加速梯度幅度下降的 OGM-G [218]。对于极小化光滑凸函数的问题，可以建立梯度幅度平方上的 $O(1\/k^4)$ 速率 [292, 注记 2.1]，它显著快于 APPM/OHM 的 $O(1\/k^2)$ 速率。

#unnumhead[习题]

#exer("12.1")[证明 Nesterov AGM 的两种形式等价。]

#exer("12.2")[证明 APPM 与 OHM 在 $bb(T) = 2 bb(J)_(bb(A)) - bb(I)$ 时等价。]

#exer("12.3")[带最优参数的 AGM。考虑问题 $argmin_(x in RR^n) f(x)$，其中 $f$ 是凸、$L$-光滑且具有极小点的函数。证明方法

  #align(center, math.equation(block: true, numbering: none, $phi_(k+1) = (1 + sqrt(1 + 4 phi_k^2))/2; quad x^(k+1) = y^k - 1/L nabla f(y^k); quad y^(k+1) = x^(k+1) + (phi_k - 1)/phi_(k+1)(x^(k+1) - x^k),$))

  其中 $k = 0, 1, dots$，$x^0 = y^0$，$phi_0 = 1$，以如下速率收敛：

  #align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) <= (L norm(x^0 - x^?)^2) / (2 phi_(k-1)^2),$))

  其中 $phi_(k-1) >= (k + 1)\/2$。该方法也称为 Nesterov 加速梯度法。证明该变体的速率略好于 §12.1 给出的速率。
  *提示。* 使用 $V^k = phi_(k-1)^2 (f(x^k) - f(x^?)) + L\/2 norm(z^k - x^?)^2$。]

#exer("12.4")[回溯线搜索。假设光滑常数 $L > 0$ 存在但未知。考虑方法

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = y^k - 1/(2^i L_k) nabla f(x^k); quad "尝试" i = 0, 1, dots "直到" f(x^(k+1)) - f(y^k) + 1/(2^i L_k) norm(nabla f(x^k))^2 <= 0; quad L_(k+1) = 2 dot 2^i L_k; quad y^(k+1) = x^(k+1) + (k - 1)/(k + 2)(x^(k+1) - x^k),$))

  其中 $x^0 = y^0 in RR^n$，$L_0$ 是 $L$ 的估计。证明若 $L_0 <= L$，则

  #align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) <= (4 L norm(x^0 - x^?)^2) / k^2.$))

  *提示。* 步骤 $L_k = 2^i L_(k-1)$ 表示对 $L$ 的估计加倍。这一加倍只发生有限多次。]

#exer("12.5")[加速邻近梯度（FISTA）。考虑问题 $argmin_(x in RR^n) f(x) + g(x)$，其中 $f$ 凸且 $L$-光滑，$g$ 是 CCP 函数。假设 $f + g$ 有极小点。方法

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_((1\/L) g)(y^k - 1/L nabla f(y^k)); quad y^(k+1) = x^(k+1) + (k - 1)/(k + 2)(x^(k+1) - x^k),$))

  其中 $x^0 = y^0$，称为加速邻近梯度法，由 Nesterov 于 2004 年 [288, §2.2.3 与 2.2.4] 以及 Beck 与 Teboulle 于 2009 年 [73] 提出。$g(x) = norm(x)_1$ 的实例更常称为快速迭代收缩阈值算法（FISTA）。证明

  #align(center, math.equation(block: true, numbering: none, $f(x^k) + g(x^k) - f(x^?) - g(x^?) <= (2 norm(x^0 - x^?)^2) / (alpha (k + 1)^2).$))

  *提示。* 使用 $V^k = theta_(k-1)^2 (f(x^k) + g(x^k) - f(x^?) - g(x^?)) + L\/2 norm(z^k - x^?)^2$。]

#exer("12.6")[强凸加速梯度法。考虑问题 $argmin_(x in RR^n) f(x)$，其中 $f$ 是 $mu$-强凸且 $L$-光滑的。方法

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = y^k - 1/L nabla f(y^k); quad y^(k+1) = x^(k+1) + (sqrt(kappa) - 1)/(sqrt(kappa) + 1)(x^(k+1) - x^k),$))

  其中 $k = 0, 1, dots$，$x^0 = y^0$，$kappa = L\/mu$，称为强凸加速梯度法（SC-AGM）。证明

  #align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) <= (mu + L)/2 norm(x^0 - x^?)^2 e^(-k\/sqrt(kappa)).$))

  *提示。* 使用 $V^k = (1 + 1\/sqrt(kappa))^(2 k) (f(x^k) - f(x^?)) + mu\/2 norm(z^k - x^?)^2$，其中 $z^k = (1 + sqrt(kappa)) y^k - sqrt(kappa) x^k$。
  *注记。* （未加速的）梯度法应用于该问题设定以较慢的速率 $O(e^(-k\/kappa))$ 收敛。见习题 13.5。]

#exer("12.7")[梯度下降的梯度范数平方。考虑问题 $argmin_(x in RR^n) f(x)$，其中 $f$ 是凸、$L$-光滑且具有极小点的函数。证明对 GD $x^(k+1) = x^k - (1\/L) nabla f(x^k)$，量

  #align(center, math.equation(block: true, numbering: none, $V^k = (2 k + 1) L (f(x^k) - f(x^?)) + k(k + 2) norm(nabla f(x^k))^2 + L^2 norm(x^k - x^?)^2$))

  对 $k = 0, 1, dots$ 非增。
  *注记。* 该结果蕴涵速率 $norm(nabla f(x^k))^2 <= L\/(k(k+2)) (L norm(x^0 - x^?)^2 + f(x^0) - f(x^?))$，它与 APPM 同阶。因此当目标是减小 $L$-光滑凸函数的梯度幅度时，GD 与 APPM 具有相同速率。这一结果归功于 Taylor 与 Bach [423]。]

#exer("12.8")[梯度下降的步长。考虑问题 $argmin_(x in RR^n) f(x)$，其中 $f$ 是凸、$L$-光滑且具有极小点的函数。证明步长为 $alpha$ 的梯度下降 $x^(k+1) = x^k - alpha nabla f(x^k)$ 对 $alpha in (0, 2\/L)$ 在函数值上以速率 $O(1\/k)$ 收敛。]

#exer("12.9")[加速可能拖慢你。考虑具体问题实例

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^3) x_1^2 + 2 x_2^2 + 3 x_3^2.$))

  分别应用梯度下降、AGM 以及习题 12.6 的 SC-AGM。实验上，目标值上的收敛速率是多少？再应用邻近点法与 APPM。实验上，不动点残差平方上的收敛速率是多少？]

#exer("12.10")[求余强制算子零点的 APPM/OHM。考虑问题 $"求"_(x in RR^n) 0 in bb(A)x$，其中 $bb(A) : RR^n -> RR^n$ 是 $beta$-余强制的（$beta > 0$）。证明方法

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = 1/(k + 2) x^0 + (k + 1)/(k + 2)(bb(I) - 2 beta bb(A)) x^k$))

  以如下速率收敛：

  #align(center, math.equation(block: true, numbering: none, $norm(bb(A)x^k)^2 <= norm(x^0 - x^?)^2 / (beta^2 (k + 1)^2)$))

  对 $k = 0, 1, dots$ 成立。再证明该方法等价于

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) = (bb(I) - beta bb(A)) x^k; quad x^(k+1) = y^(k+1) + k/(k + 2)(y^(k+1) - y^k) - k/(k + 2)(y^k - x^(k-1)),$))

  对 $k = 0, 1, dots$ 成立。
  *提示。* 证明 $bb(I) - 2 beta bb(A)$ 非扩张，并使用定理 18。]
