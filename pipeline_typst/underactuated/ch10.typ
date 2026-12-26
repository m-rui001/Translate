// 第 10 章 轨迹优化
#import "template.typ": *

#pagebreak(weak: true)

= 第 10 章 轨迹优化

我曾指出，最优控制是一个强大的框架，能够用简单的目标函数来刻画复杂行为，并让系统的动力学与约束共同塑造由此产生的反馈控制器（反之亦然！）。但到目前为止，我们所提供的计算工具在一些重要方面存在局限。通过在状态空间上铺设网格来求解动态规划的数值方法，对于状态维度超过四维或五维的系统，扩展性并不好。围绕标称工作点（或标称轨迹）进行线性化，使我们能够求解局部最优控制策略（例如使用 LQR），即使面对维度非常高的系统也是如此；但所得控制器的有效性仅限于线性化能够良好近似非线性动力学的状态空间区域。上一章用于李雅普诺夫分析的计算工具，除其他用途外，可以提供一种有效方法来估计这些区域，而基于平方和的动态规划方法仍处于早期发展阶段。对于高维系统，我们尚未提供在目标点线性化之外可用的、主流的近似最优控制计算工具。这正是本章的目标。

为了能够扩展到高维系统，我们将把优化问题表述为一个更简单的版本。我们不再试图求解整个状态空间上的最优反馈控制器，而是在本章中尝试寻找一种仅从单一初始条件出发有效的最优控制解。我们可以不将这个解表示为反馈控制函数，而是将其表示为一条#emph[轨迹] $upright(bold(x)) \( t \) \, upright(bold(u)) \( t \)$，通常定义在有限时间区间上。 \<\<

== 10.1 问题表述

给定状态空间模型 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$、初始条件 $upright(bold(x))_0$，以及定义在有限时间区间 $t in \[ t_0 \, t_f \] \,$ 上的输入轨迹 $upright(bold(u)) \( t \)$，我们可以向前仿真动力学，从而在同一区间上得到 $upright(bold(x)) \( t \)$。我们将使用标准的可加代价最优控制目标函数，定义执行该轨迹的长期（有限时域）代价：

#ueq($ J_(upright(bold(u)) \( dot.op \)) \( upright(bold(x))_0 \) = ell_f \( upright(bold(x)) \( t_f \) \) + integral_(t_0)^(t_f) ell \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t . $)

$ell_f$ 是#emph[终端代价]，在轨迹末端进行评价；在我们目前重点讨论的无限时域表述中，并没有这一项。我们将把轨迹优化问题写为

#ueq($ min_(upright(bold(u)) \( dot.op \)) quad & ell_f \( upright(bold(x)) \( t_f \) \) + integral_(t_0)^(t_f) ell \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t\
upright("subject to") quad & dot(upright(bold(x))) \( t \) = f \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) \, quad forall t in \[ t_0 \, t_f \]\
 & upright(bold(x)) \( t_0 \) = upright(bold(x))_0 . $)

许多轨迹优化问题还包含额外的约束，例如避碰（例如，约束条件要求机器人几何体与障碍物之间的带符号距离保持为正）或输入限制（例如 $upright(bold(u))_(m i n) lt.eq upright(bold(u)) lt.eq upright(bold(u))_(m a x)$ ）。约束可以定义在整个时间范围内，也可以只定义在轨迹的某个子集上。

按上述写法，该优化是对连续轨迹进行优化。为了将其表述为数值优化问题，我们必须用有限个数字对其进行参数化。或许并不令人意外，这种参数化有许多不同的写法，在速度、鲁棒性和结果精度方面各有不同的特性。下面我们只概述几种最常用的方法；若需了解更多细节，我推荐参阅 \[128, 129\]。

值得将这个参数化问题与我们在连续动态规划算法中遇到的问题进行对比。对于轨迹优化，我们只需要在时间这一维上建立有限维参数化；而在基于网格的价值迭代算法中，我们必须在状态空间维度上进行处理。我们采用的基于网格的离散化方法随状态维度增长而表现很差，并且导致了难以处理的数值误差。仅在时间这一维上进行离散化，在本质上是不同的。关于微分方程解在时间上的离散化，已有相对多得多的研究成果，包括误差受控积分方面的研究。而且，轨迹参数化所需的参数数量随状态维度线性增长，而不是像基于网格的价值迭代那样呈指数增长。

== 10.2 线性系统的凸表述

首先考虑线性系统的情况。事实上，如果我们从如下形式的离散时间状态空间模型 $upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \]$ 出发，甚至可以暂时搁置如何以最佳方式离散连续时间问题的问题。我们有几种不同的方法可以将这个优化问题“转录”为一个具体的数学规划。

=== 10.2.1 直接转录

例如，我们先将 $upright(bold(u)) \[ dot.op \]$ 和 $upright(bold(x)) \[ dot.op \]$ 都作为决策变量，然后可以写出：

#ueq($ min_(upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \]) quad & ell_f \( upright(bold(x)) \[ N \] \) + sum_(n = 0)^(N - 1) ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)\
upright("subject to") quad & upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] \, quad forall n in \[ 0 \, N - 1 \]\
 & upright(bold(x)) \[ 0 \] = upright(bold(x))_0\
 & + upright("additional constraints") . $)

我们将这种建模选择------把 $upright(bold(x)) \[ dot.op \]$ 作为决策变量，并将离散动力学建模为显式约束------称为“#emph[直接转录]”。重要的是，对于线性系统，动力学约束是这些决策变量的线性约束。因此，如果我们能把附加约束限制为线性不等式约束，并把目标函数限制为关于 $upright(bold(x))$ 和 $upright(bold(u))$ 的线性或二次函数，那么得到的轨迹优化就是一个凸优化问题（具体而言，根据目标函数的不同，是线性规划或二次规划）。我们能够可靠地在相当大的规模上全局最优地求解这些问题；如今，在高速反馈控制器中在线求解这些优化问题已很常见。

#ubox("例", [双积分器的轨迹优化])[
我们已经用价值迭代研究了双积分器的几个最优控制问题。对于其中一个问题------即对 $upright(bold(u))$ 没有约束的二次目标函数问题------我们现在知道，本可以用 LQR 来“精确”求解它。但我们还没有给出最小时间问题和受约束 LQR 问题的令人满意的数值解。

在轨迹表述下，我们可以精确求解离散时间双积分器的这些问题，并且对连续时间双积分器获得更高的精度。花点时间体会一下这一点吧！ Bang-bang 策略和代价函数是状态相当复杂的函数；我们能够用凸优化来求值它们，确实令人满意！当然，其局限性在于，我们每次只能针对一个初始条件求解。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/double_integrator.ipynb")[在 Colab 中打开笔记本]
]

如果你以前没有学习过凸优化，那么即使是这个框架，其建模能力也可能让你感到惊讶。例如，考虑如下形式的目标函数

#ueq($ ell \( upright(bold(x)) \, upright(bold(u)) \) = \| upright(bold(x)) \| + \| upright(bold(u)) \| . $)

这可以表述为一个线性规划。具体做法是，增加额外的决策变量 $upright(bold(s))_x \[ dot.op \]$ 和 $upright(bold(s))_u \[ dot.op \]$------它们通常被称为#emph[松弛变量]------并写成

#ueq($ min_(upright(bold(x)) \, upright(bold(u)) \, upright(bold(s))_x \, upright(bold(s))_u) sum_n^(N - 1) upright(bold(s))_x \[ n \] + upright(bold(s))_u \[ n \] \, quad upright("s.t.") quad upright(bold(s))_x \[ n \] gt.eq upright(bold(x)) \[ n \] \, quad upright(bold(s))_x \[ n \] gt.eq - upright(bold(x)) \[ n \] \, quad . . . $)

凸优化领域充满了这类技巧。了解并识别这些技巧，是优化从业者的技能。但也有许多相关约束，无论技巧多么高超，都无法在原始坐标下重写成凸约束。一个重要的例子是避障。设想一辆车辆必须决定从障碍物的左侧还是右侧通过。这在 $upright(bold(x))$ 中表示一个本质上的非凸约束；我们将在下文讨论使用非凸优化进行轨迹优化的影响。

=== 10.2.2 直接打靶法

敏锐的读者可能已经注意到，将 $upright(bold(x)) \[ dot.op \]$ 作为决策变量并非完全必要。如果我们知道 $upright(bold(x)) \[ 0 \]$，并且知道 $upright(bold(u)) \[ dot.op \]$，那么我们应该能够通过前向仿真求出 $upright(bold(x)) \[ n \]$。对于我们的离散时间线性系统，这一点尤其方便：

#ueq($ upright(bold(x)) \[ 1 \] = & upright(bold(A)) upright(bold(x)) \[ 0 \] + upright(bold(B)) upright(bold(u)) \[ 0 \]\
upright(bold(x)) \[ 2 \] = & upright(bold(A)) \( upright(bold(A)) upright(bold(x)) \[ 0 \] + upright(bold(B)) upright(bold(u)) \[ 0 \] \) + upright(bold(B)) upright(bold(u)) \[ 1 \]\
upright(bold(x)) \[ n \] = & upright(bold(A))^n upright(bold(x)) \[ 0 \] + sum_(k = 0)^(n - 1) upright(bold(A))^(n - 1 - k) upright(bold(B)) upright(bold(u)) \[ k \] . $)

更重要的是，解仍然是 $upright(bold(u)) \[ dot.op \]$ 的线性函数。这太棒了……我们可以去掉大量决策变量，并把一个带约束的优化问题转化为无约束优化问题（假设我们没有其他约束）。这种方法------以 $upright(bold(u)) \[ dot.op \]$ 而不是 $upright(bold(x)) \[ dot.op \]$ 作为决策变量，并通过前向仿真得到 $upright(bold(x)) \[ n \]$------称为#emph[直接打靶]转录。对于在 $upright(bold(x))$ 和 $upright(bold(u))$ 中具有线性/二次目标函数的线性系统，它仍然是凸优化，而且与直接转录相比，决策变量和约束都更少。

=== 10.2.3 计算方面的考虑

那么，直接打靶法是否一律优于直接转录方法？我认为并非如此。在某些情况下，人们可能更倾向于使用直接转录，原因有几个：

#list(
  [数值条件性。打靶法需要计算 $upright(bold(A))^n$，而 $n$ 可能很大，这可能导致约束中的系数取值范围很大。这个问题有时被称为“尾巴摇狗”，在非常深的神经网络中则称为“梯度消失”和/或“梯度爆炸”。在轨迹优化中，它并不只是打靶转录的产物，而是我们所构造问题的一个真实属性：控制输入 $upright(bold(u)) \[ 0 \]$ 确实比控制输入 $upright(bold(u)) \[ N - 1 \]$ 有更多机会对总代价产生重大影响。直接转录法通过将这种影响分散到大量均衡的约束上来应对数值问题。],
  [添加状态约束。将 $upright(bold(x)) \[ n \]$ 作为显式决策变量，使得添加额外的状态约束变得非常容易、自然；而且求解器可以有效地为每个约束复用 $upright(bold(A))^n$ 的计算结果。在打靶法中，每添加一个新约束，都必须将这些项展开计算。],
  [并行化。对于规模较大的问题，约束求值可能耗费大量计算。在直接转录中，可以并行计算动力学/约束（因为每次迭代都以给定的 $upright(bold(x)) \[ n \]$ 开始），而打靶法在本质上更偏向串行操作。]
)

对于线性凸问题，求解器已经足够成熟，因此这些差异往往并不重要。对于非线性优化问题，这些差异可能相当显著。如果你查看主流机器人学中的轨迹优化论文，会发现直接转录法和直接打靶法都有使用。（过去，仅凭论文采用的转录方法，往往就能猜出它出自哪个研究实验室！）

还值得注意的是，直接转录所生成的问题具有一种重要且可利用的“带状”稀疏模式------大多数约束只涉及少量变量。这实际上与我们在黎卡提方程中利用的模式相同。由于这些方法在实际应用中的重要性，人们已经编写了大量专用求解器来显式利用这种稀疏性（例如 \[130, 131\]）。

=== 10.2.4 连续时间

如果我们希望求解该问题的连续时间形式，那么可以对时间进行离散化，并使用上述 formulations。最重要的决策是离散化/数值积分方案。对于线性系统，如果我们假设控制输入在每个时间步内保持恒定（即#link("https://en.wikipedia.org/wiki/Zero-order_hold")[零阶保持器]），那么我们就可以精确积分动力学：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(x)) \[ n \] + integral_(t_n)^(t_n + h) \[ upright(bold(A)) upright(bold(x)) \( t \) + upright(bold(B)) upright(bold(u)) \[ n \] \] d t = e^(upright(bold(A)) h) upright(bold(x)) \[ n \] + upright(bold(A))^(- 1) \( e^(upright(bold(A)) h) - upright(bold(I)) \) upright(bold(B)) upright(bold(u)) \[ n \] \, $)

这是简单情形（当 $upright(bold(A))$ 可逆时）。这些 #link("https://web.mit.edu/2.14/www/Handouts/StateSpaceResponse.pdf")[MIT 2.14 讲义] 的第 2.1 节对推导过程有很好的讲解。

#udetails([点击展开，查看当 $upright(bold(u)) \( t \)$ 为多项式且/或 $upright(bold(A))$ 不可逆时的解。])[
更一般地，当 $upright(bold(A))$ 可逆时，$dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u))$ 在 $upright(bold(u)) \( t \)$ 由形如 $upright(bold(u)) \( t \) = sum_(i = 0)^k upright(bold(c))_i t^i$ 的多项式给出时的解具有以下形式：

#ueq($ upright(bold(x)) \( t \) = e^(upright(bold(A)) t) \( upright(bold(x))_0 - bold(beta)_0 \) + sum_(i = 0)^k bold(beta)_i t^i \, $)

其中我们可以递归求解 $bold(beta)_i$ \[58\]。为了理解这一点，将这种形式的 $upright(bold(x)) \( t \)$ 代入动力学，并使其等于解形式的时间导数：

#ueq($ dot(upright(bold(x))) \( t \) = upright(bold(A)) \( e^(upright(bold(A)) t) \( upright(bold(x))_0 - bold(beta)_0 \) + sum_(i = 0)^k bold(beta)_i t^i \) + upright(bold(B)) sum_(i = 0)^k upright(bold(c))_i t^i = upright(bold(A)) e^(upright(bold(A)) t) \( upright(bold(x))_0 - bold(beta)_0 \) + sum_(i = 1)^k i bold(beta)_i t^(i - 1) . $)

匹配多项式系数可得

#ueq($ upright(bold(A)) bold(beta)_i + upright(bold(B)) upright(bold(c))_i & = \( i + 1 \) bold(beta)_(i + 1) \, & forall i in \[ 0 \, k - 1 \] \,\
upright(bold(A)) bold(beta)_k + upright(bold(B)) upright(bold(c))_k & = 0 . $)

当 $upright(bold(A))$ 不可逆时，解由幂级数定义：

#ueq($ upright(bold(x)) \( t \) = e^(upright(bold(A)) t) upright(bold(x))_0 + sum_(i = 0)^k \( frac(t^(i + 1), i + 1) upright(bold(I)) + frac(t^(i + 2), i + 2) upright(bold(A)) + frac(t^(i + 3), 2 ! \( i + 3 \)) upright(bold(A))^2 + . . . \) upright(bold(B)) upright(bold(c))_i . $)

除了在某些 $upright(bold(A))^n$ 在较小的 $n$ 下收敛到零的情形（如下面的双积分器示例），这一形式并不能直接用于转化为优化问题。相反，我们可以使用数值积分近似；对于许多积分方案，优化在轨迹参数方面仍然是凸的。

#utodo[当详情关闭时，示例计数器不会递增。]

#ubox("例", [双积分器的精确解])[
作为合理性检查，让我们确认这些方程对双积分器确实能给出预期的结果。

#ueq($ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \; quad upright(bold(A)) = mat(delim: "[", 0, 1; 0, 0) \, upright(bold(B)) = mat(delim: "[", 0; 1) . $)

这里我们有 $upright(bold(A))^2 = 0$，因此 $e^(upright(bold(A)) t) = mat(delim: "[", 1, t; 0, 1)$。$u \( t \)$，从而 $c_i$ 都是标量。所有这些将解简化为：

#ueq($ upright(bold(x)) \( t \) = mat(delim: "[", q_0 + t dot(q)_0; dot(q)_0) + sum_(i = 0)^k \( frac(t^(i + 1), i + 1) mat(delim: "[", 0; c_i) + frac(t^(i + 2), i + 2) mat(delim: "[", c_i; 0) \) . $)

例如，当 $upright(bold(u)) = 1$ 时，bang-bang 解为

#ueq($ upright(bold(x)) \( t \) = mat(delim: "[", 1, t; 0, 1) mat(delim: "[", q_0; dot(q)_0) + t mat(delim: "[", 0; 1) + t^2 / 2 mat(delim: "[", 1; 0) = mat(delim: "[", q_0 + t dot(q)_0 + 1 / 2 t^2; dot(q)_0 + t) . $)
]
]

== 10.3 非凸轨迹优化

我强烈建议你学习凸轨迹优化的情形；它能带来思路上的清晰和目标感。但在实践中，轨迹优化经常被用于求解非凸问题。出于多种原因，我们的 formulation 可能变为非凸。例如，如果动力学是非线性的，那么动力学约束就变为非凸。你可能还希望使用非凸目标函数或额外的非凸约束（例如避碰）。通常，我们使用#link("optimization.html#nonlinear")[非线性规划]中的工具来 formulation 这些问题。

=== 10.3.1 直接转录与直接打靶

我们上面为直接转录和直接打靶写出的公式在动力学非线性时仍然成立，只是由此得到的问题变成了非凸问题。例如，离散时间系统的直接转录会变成更一般的形式：

#ueq($ min_(upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \]) quad & ell_f \( upright(bold(x)) \[ N \] \) + sum_(n = 0)^(N - 1) ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)\
upright("subject to") quad & upright(bold(x)) \[ n + 1 \] = upright(bold(f)) \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, quad forall n in \[ 0 \, N - 1 \]\
 & upright(bold(x)) \[ 0 \] = upright(bold(x))_0\
 & + upright("additional constraints") . $)

直接打靶同样适用，因为在算法的每次迭代中，我们都可以通过前向仿真，由 $upright(bold(x)) \[ 0 \]$ 和 $upright(bold(u)) \[ dot.op \]$ 计算出 $upright(bold(x)) \[ n \]$。不过，当我们考虑连续时间系统时，情况会变得更有意思。

对于非线性动力学，我们可以采用多种方式来近似离散动力学

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(x)) \[ n \] + integral_(t \[ n \])^(t \[ n + 1 \]) f \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t \, quad upright(bold(x)) \( t \[ n \] \) = upright(bold(x)) \[ n \] . $)

例如，在 Drake 中，我们有一整套#link("https://drake.mit.edu/doxygen_cxx/group__integrators.html")[数值积分器]，它们能够达到不同的仿真速度和/或精度，而这两方面都可能高度依赖于 $upright(bold(f)) \( upright(bold(x)) \, upright(bold(u)) \)$ 的具体细节。

#utodo[完成 DirectTransscription 对 IntegratorBase 的支持，并在这里编写一个示例来说明如何使用它。]

微分方程数值积分中一个非常重要的思想，是使用变步长积分来控制积分误差。\[Runge-Kutta-Fehlberg\]（https:\/\/en.wikipedia.org/wiki/Runge%E2%80%93Kutta\_methods\#Adaptive\_Runge%E2%80%93Kutta\_methods），也称为“RK45”，是最著名的变步长积分器之一。我们通常避免在约束内部使用变步长（它可能导致梯度不连续），但在轨迹优化中，可以通过允许采样时刻 $t \[ dot.op \]$ 本身作为决策变量，来实现类似的效果。这样，优化器就可以拉伸或压缩时间区间来求解问题；如果你事先不知道轨迹的总时长应该是多少，这种方法尤其有用。必须为这些时间变量添加一些约束，以避免出现平凡解（例如坍缩为零时长的轨迹）。甚至还可以添加约束来限制积分误差。

=== 10.3.2 直接配点法

如果我们的直接转录能够使用一套数值积分程序，那将会非常方便。但数值积分器被设计为沿时间向前求解，而这实际上给直接转录施加了一个我们并不需要的设计约束。如果我们的目标是以较少的函数求值、决策变量和约束，获得微分方程的精确解，那么就可以利用约束优化的形式，提出一些新的表述方式。这些方法包括所谓的#emph[配点法]。

在直接配点法中（参见 \[132\]），输入轨迹和状态轨迹都显式表示为分段多项式函数。具体而言，这种算法最适用的情形是取 $upright(bold(u)) \( t \)$ 为一次多项式，取 $upright(bold(x)) \( t \)$ 为三次多项式。

结果表明，在这种最适用的情形下，优化中唯一需要的决策变量是样条所谓“断点”处的采样值 $upright(bold(u)) \( t \)$ 和 $upright(bold(x)) \( t \)$。你可能以为需要三次样条的系数，但其实并不需要。对于 $upright(bold(u)) \( t \)$ 上的一次插值，给定 $upright(bold(u)) \( t_k \)$ 和 $upright(bold(u)) \( t_(k + 1) \)$，我们就可以求出区间 $t in \[ t_k \, t_(k + 1) \]$ 内每一个 $upright(bold(u)) \( t \)$ 的值。但三次样条所需的全部信息我们也已经具备：给定 $upright(bold(x)) \( t_k \)$ 和 $upright(bold(u)) \( t_k \) \,$，我们可以计算 $dot(upright(bold(x))) \( t_k \) = f \( upright(bold(x)) \( t_k \) \, upright(bold(u)) \( t_k \) \)$；而 $upright(bold(x)) \( t_k \) \, upright(bold(x)) \( t_(k + 1) \) \, dot(upright(bold(x))) \( t_k \) \, dot(upright(bold(x))) \( t_(k + 1) \)$ 这四个值完全确定了区间 $t in \[ t_k \, t_(k + 1) \]$ 上三次样条的所有参数。这非常方便，因为在采样点处对 $upright(bold(u))$ 和 $upright(bold(x))$ 写出约束是非常自然的（如果不得不把每个约束都转换成对样条系数的约束，就会相对困难得多）。

#ufig-box([#image("data/collocation.svg", width: 80%)], caption: [直接配点法中使用的三次样条参数。])

给定动力学以及决策变量的值（断点处的 $upright(bold(u)) \( t_k \)$ 和 $upright(bold(x)) \( t_k \)$），样条就被完全确定了，但我们还需要 dim$\( upright(bold(x)) \)$ 个额外约束，以约束 $upright(bold(x)) \( t_(k + 1) \)$（近似）等于 $upright(bold(x)) \( t_k \) + integral_(t_k)^(t_(k + 1)) f \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t .$。在直接配点法中，我们通过所谓的#emph[配点]处的导数约束来施加这一条件。具体而言，如果选择样条的中点作为配点时刻，那么有

#ueq($ t_(c \, k) = 1 / 2 \( t_k + t_(k + 1) \) \, #h(2em) h_k = t_(k + 1) - t_k \,\
upright(bold(u)) \( t_(c \, k) \) = 1 / 2 \( upright(bold(u)) \( t_k \) + upright(bold(u)) \( t_(k + 1) \) \) \,\
upright(bold(x)) \( t_(c \, k) \) = 1 / 2 \( upright(bold(x)) \( t_k \) + upright(bold(x)) \( t_(k + 1) \) \) + h / 8 \( dot(upright(bold(x))) \( t_k \) - dot(upright(bold(x))) \( t_(k + 1) \) \) \,\
dot(upright(bold(x))) \( t_(c \, k) \) = - frac(3, 2 h) \( upright(bold(x)) \( t_k \) - upright(bold(x)) \( t_(k + 1) \) \) - 1 / 4 \( dot(upright(bold(x))) \( t_k \) + dot(upright(bold(x))) \( t_(k + 1) \) \) . $)

这些方程直接来自将三次样条拟合到端点/导数、再在中点处插值的方程。它们恰好给出了我们所需的内容，以便在配点时刻将动力学约束加入优化：

#ueq($ min_(upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \]) quad & ell_f \( upright(bold(x)) \[ N \] \) + sum_(n = 0)^(N - 1) h_n ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)\
upright("subject to") quad & dot(upright(bold(x))) \( t_(c \, n) \) = f \( upright(bold(x)) \( t_(c \, n) \) \, upright(bold(u)) \( t_(c \, n) \) \) \, & forall n in \[ 0 \, N - 1 \]\
 & upright(bold(x)) \[ 0 \] = upright(bold(x))_0\
 & + upright("additional constraints") . $)

希望这种记法足够清楚------我将 $upright(bold(x)) \[ k \] = upright(bold(x)) \( t_k \)$ 用作决策变量，而 $t_(c \, k)$ 处的配点约束依赖于决策变量：$upright(bold(x)) \[ k \] \, upright(bold(x)) \[ k + 1 \] \, upright(bold(u)) \[ k \] \, upright(bold(u)) \[ k + 1 \]$。实际的运动方程会在断点 $t_k$ 和配点时刻 $t_(c \, k)$ 处求值，因为我们需要在断点处计算动力学，以便写出 $dot(upright(bold(x))) \( t_(c \, k) \) .$

同样，直接配点法通过满足优化的约束来有效地积分运动方程------这一次得到的动力学积分具有三阶精度，并且每个分段实际上只需对系统动力学求值两次（因为我们在两个区间上使用 $dot(upright(bold(x))) \( t_k \)$）。\[132\] 未经证明便断言：当各断点逐渐靠近时，轨迹将收敛到该微分方程的真实解。同样，在代价函数中添加额外项，或添加额外的输入/状态约束，都是非常自然的做法，而且计算目标函数和约束的梯度也非常容易。就我个人而言，我觉得在求解方法中显式地考虑轨迹的参数化编码非常好。

#ubox("例", [单摆、体操机器人和小车-摆的直接配点法])[
#ufig-box([#image("data/pend_trajopt_swingup.svg", width: 80%)], caption: [使用直接配点法优化的单摆起摆轨迹（转矩受到严格限制）。])

直接配点法也能轻松解决单摆、体操机器人和小车-摆系统的摆动上升问题。不妨亲自试一试：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/dircol.ipynb")[在 Colab 中打开笔记本]

一如既往，请务必查看代码！
]

=== 10.3.3 伪谱方法

\[132\] 中的直接配点法，是我们给出的第一个显式表示最优控制问题解的示例：它将解表示为参数化轨迹，并在一系列配点时刻对导数施加约束。在上述算法中，所选表示是#emph[分段多项式]，例如三次样条，而决策变量是轨迹在分段点的取值。一个密切相关的方法通常称为“伪谱”最优控制，它采用相同的配点思想，但改用#emph[全局多项式]基函数的线性组合来表示轨迹。这些方法通常使用次数高得多的多项式，但能够利用巧妙的参数化，写出稀疏的配点目标函数，并选取配点时刻 \[133, 134\]。有趣的是，由于这些方法中的表示具有连续可微的性质，相较于我们已见过的其他直接轨迹优化方法，围绕它们展开的定理和分析更多 \[134\]------不过，尽管这些文章使用了某些措辞，请记住，它们仍然是试图求解非凸优化问题的局部优化方法。对于上述直接配点法，可以预期，通过增加分段多项式的段数（并让每段表示更小的时间区间），它会收敛到真正的最优解；而在这里，我们预期收敛会随着多项式次数的提高而发生。

伪谱方法有时也称为“正交配点”，因为选取基多项式 $N$、$phi.alt_j \( t \)$ 时，会使得在第 $j$ 个配点时刻 $t_j$，有

#ueq($ phi.alt_i \( t_j \) = cases(delim: "{", 1 & i = j \,, 0 & upright("otherwise.")) $)

这可以通过使用拉格朗日多项式来实现，

#ueq($ phi.alt_i \( t \) = product_(j = 0 \, j eq.not i)^N frac(t - t_j, t_i - t_j) . $)

请注意，出于数值计算和分析两方面的原因，传统上会将时间从区间 $\[ t_0 \, t_f \]$ 重新缩放至 $\[ - 1 \, 1 \]$。配点时刻根据 #link("https://en.wikipedia.org/wiki/Gaussian_quadrature")[] 高斯求积的小幅变体来选取，这种变体称为“Gauss-Lobatto”，它在 $t = - 1$ 和 $t = 1$ 处包含配点时刻。

有趣的是，一些论文还通过将时间区间 $t in \[ 0 \, oo \)$ 非线性重新缩放为半开区间 $tau in \[ - 1 \, 1 \)$，映射关系为 $tau = frac(t - 1, t + 1)$ \[133, 134\]，从而考虑了无限时域伪谱优化。在这种情况下，人们选取配点时刻，使其包含 $tau = - 1$ 但不包含 $tau = 1$，使用的是所谓的“Gauss-Radau”点 \[133\]。

#utodo[添加一个例子。Acrobot 摆动上升？]

==== 10.3.3.1 隐式形式的动力学约束

如果我们主要关注具有显著多体动力学的系统优化，那么在若干上述转录方法中，还有一个看似细微但可能很重要的机会可以利用。在某些情况下，我们实际上可以直接以隐式形式写出动力学约束。我们已经在李雅普诺夫分析的背景下#link("lyapunov.html#implicit")[介绍过这一思想]。在许多情况下，以隐式形式 $upright(bold(g)) \( upright(bold(x)) \, upright(bold(u)) \, dot(upright(bold(x))) \) = 0$ 得到运动方程，并完全避免求解显式形式 $dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \, upright(bold(u)) \) .$，会更加简洁或高效。当我们考虑显式形式没有唯一解的系统时，这一点可能变得更加重要------在研究涉及接触的轨迹优化时，我们会看到这样的例子，因为库仑摩擦模型实际上导致的是微分包含，而不是微分方程。

直接在配点处对连续形式的动力学约束进行处理的配点法，可以直接使用隐式形式。也可以为直接转录写出基于隐式积分器的时间步进（离散时间近似）方法------同样提供隐式形式的约束。隐式形式在打靶法中较难利用。

#utodo[确实应该有更好的直接转录和配点法版本，专门针对二阶系统。我们应当只将 $upright(bold(q))$ 作为决策变量，并且只需对二阶导数施加动力学约束（一阶导数由构造方式自然保持一致）。这是 DMOC 的主要论点之一，尽管其重点在于离散力学。]

== 10.4 求解方法

上述不同的转录方法，代表了将（可能为连续时间的）最优控制问题映射为有限组决策变量、目标函数和约束的不同方式。但即使做出了这一选择，求解该优化问题的方法仍有很多。任何通用的#link("optimization.html#nonlinear")[非线性规划]方法都可以应用于此；在我们目前包含的 Python 示例中，问题被直接交给序列二次规划（SQP）求解器 SNOPT，或内点法求解器 IPOPT。

由于问题本身具有序贯性质，这些轨迹优化问题中还存在大量可利用的、针对具体问题的结构。因此，有一些思想相当依赖于最优控制的轨迹优化表述，定制求解器往往能够（有时是显著地）优于通用求解器。

这种轨迹优化结构在无约束表述中最容易讨论，也最容易实现，因此我们先从无约束问题开始。

=== 10.4.1 高效计算梯度

向求解器提供目标函数和约束的梯度并非绝对必要------大多数求解器在未获得梯度时会通过有限差分自行计算------但我坚信，对于光滑问题，提供精确梯度能使求解器运行得更快、更稳健（会经历接触建立与断裂的系统可能是另一种情况\[69\]）。为直接转录法提供梯度非常直接------我们只需分别提供每个约束的梯度即可。但在直接打靶方法中，我们已经从优化问题中消去了 $upright(bold(x))$ 决策变量，却仍用 $upright(bold(x))$ 来表示目标函数和约束，此时若独立计算每个目标函数或约束的梯度，效率会非常低。我们需要利用链式法则。

为简洁起见（并稍作推广），我们将 $upright(bold(x)) \[ n + 1 \] = f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)$ 定义为连续动力学的离散时间近似；例如，使用上述前向欧拉积分格式可得 $f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) = upright(bold(x)) \[ n \] + f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) d t .$ 于是有

#ueq($ frac(partial J, partial upright(bold(u))_k) = frac(partial ell_f \( upright(bold(x)) \[ N \] \), partial upright(bold(u))_k) + sum_(n = 0)^(N - 1) \( frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x)) \[ n \]) frac(partial upright(bold(x)) \[ n \], partial upright(bold(u))_k) + frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(u))_k) \) \, $)

其中，状态对输入的梯度可以在“前向仿真”过程中计算，

#ueq($ frac(partial upright(bold(x)) \[ n + 1 \], partial upright(bold(u))_k) = frac(partial f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x)) \[ n \]) frac(partial upright(bold(x)) \[ n \], partial upright(bold(u))_k) + frac(partial f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(u))_k) . $)

这些仿真梯度也可以用于链式法则，从而提供任意约束的梯度。注意，这里需要保存大量项，其数量级为（状态维数）$times$（控制维数）$times$（时间步数）。这可不轻松。还要注意，其中许多项为零；例如，在上述欧拉积分格式中，若 $k eq.not n$，则 $frac(partial upright(bold(u)) \[ n \], partial upright(bold(u))_k) = 0$。（如果这看起来像是我混用了两种记号，请记住，我用 $upright(bold(u))_k$ 表示决策变量，而用 $upright(bold(u)) \[ n \]$ 表示仿真中第 $n$ 步所使用的输入。）

=== 10.4.2 不含状态约束的直接打靶这一特殊情形

通过自行求解 $upright(bold(x)) \( dot.op \)$，我们从优化问题中消除了大量约束。如果不存在额外的状态约束，而且我们只需要计算目标函数的梯度，那么就会出现一种效率惊人的算法。这里先不推导而直接给出其步骤，具体推导将在下文的庞特里亚金部分给出：

#enum(numbering: "1.",
  [前向仿真：从 $upright(bold(x)) \[ 0 \] = upright(bold(x))_0$ 计算 $ upright(bold(x)) \[ n + 1 \] = f_d \( upright(bold(x)) \[ n \] \, upright(bold(u))_n \) \, $。],
  [反向计算：从 $lambda \[ N - 1 \] = frac(partial ell_f \( upright(bold(x)) \[ N \] \), partial upright(bold(x)) \[ N \])$ 计算 $ lambda \[ n - 1 \] = frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x)) \[ n \])^T + frac(partial f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x)) \[ n \])^T lambda \[ n \] \, $。],
  [提取梯度：利用 $frac(partial J, partial upright(bold(u))_k) = sum_n frac(partial J, partial upright(bold(u)) \[ n \]) frac(partial upright(bold(u)) \[ n \], partial upright(bold(u))_k)$ 计算 $ frac(partial J, partial upright(bold(u)) \[ n \]) = frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(u)) \[ n \]) + lambda \[ n \]^T frac(partial f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(u)) \[ n \]) \, $。]
)

这里，$lambda \[ n \]$ 是一个与 $upright(bold(x)) \[ n \]$ 大小相同的向量，可解释为 $lambda \[ n \] = frac(partial J, partial upright(bold(x)) \[ n + 1 \])^T$。控制 $lambda$ 的方程称为#emph[伴随方程]，与计算上文所述的大量仿真梯度相比，它带来了显著的效率提升。如果你感兴趣的话，没错，伴随方程正是神经网络领域中著名的#emph[反向传播算法]，或者更一般地说，是专门定制的反向模式#link("https://en.wikipedia.org/wiki/Automatic_differentiation")[自动微分]。（上一节对应的是前向模式自动微分。）

=== 10.4.3 罚函数法与增广拉格朗日法

事实上，近年来，在机器人领域，使用（通常是专用的）无约束轨迹优化求解器进行轨迹优化已日益流行：通过罚函数法，将带约束的问题转化为无约束问题。

手动在代价函数中加入罚项，并由用户指定各项的代价权重，可能是件很棘手的事。这往往需要在“代价函数调参”上投入大量精力；权重设得过大可能使问题在数值上病态，而设得过小又可能容许不期望的约束违例。#link("https://en.wikipedia.org/wiki/Augmented_Lagrangian_method")[#emph[增广拉格朗日]]方法为这一问题提供了有原则的解决方案：通过自动安排权重，在有限罚参数下实现“基本精确”地满足约束 \[135\]、\[136\]，第 17 章。

如今，基于增广拉格朗日法的方法在轨迹优化中尤其流行 \[137, 138\]。

=== 10.4.4 零阶优化

交叉熵方法（CEM）\[139\] 与模型预测路径积分控制（MPPI）\[140\]。

过去几年，我们看到轨迹优化在“基于模型的强化学习”中发挥了重要作用，尤其是在模型由深度神经网络表示时（例如 \[141, 142\]）。尽管神经网络工具箱能够提供高效的梯度，但这里介绍的无梯度轨迹优化方法通常仍是首选工具。对此有几种可能的解释。轨迹优化问题存在局部极小值，而零阶优化器确实具备某种“全局优化”的特性（至少它们往往会在收敛前探索多个可能的极小值）。用有限数据拟合的神经网络模型，其局部极小值甚至可能比直接使用原始物理模型时更多------即使神经网络对函数的表示局部凹凸不平或不光滑，标准回归损失仍可能很小。但我认为，零阶方法受欢迎的最大原因是它们极易并行化，而且与现有的 GPU 神经网络工作流非常契合。当并行推出 10,000 个样本的成本与推出 1 个样本大致相同时，这无疑使零阶方法更具吸引力。

=== 10.4.5 在实践中获得好的解……

当你开始在自己的问题上尝试这些算法时，可能会感觉像坐上了情绪过山车。你会有非常开心的时刻------求解器可能会为高度非平凡的问题找到令人印象深刻的解。但你也会有沮丧的时刻：求解器返回一个糟糕的解，或者干脆拒绝返回解（声称“不可行”）。令人沮丧的是，你无法区分问题确实不可行，还是求解器只是陷入了局部极小值。

因此，你接下来要做的，是开始尝试“帮助”求解器。有两种常见的方法。

第一种是调整你的代价函数------有些人会花很多时间向目标函数中添加新项，或调整目标函数各组成部分的相对权重。这是一个危险的滑坡，我往往会尽量避免这样做（可能有时避免得过头了；其他研究组往往能发布更引人注目的视频！）。

第二种方法是给求解器一个更好的初始猜测，使其靠近“正确的”局部极小值。我更偏爱这种方法，因为对大多数问题而言，我认为目标和约束确实存在一种“正确的”表述，我们应当致力于找到最优解。这里，直接打靶算法与直接转录／配点算法之间再次表现出差异。对于打靶法，我们只能为求解器提供 $upright(bold(u)) \( dot.op \)$ 的初始猜测；而其他方法还允许我们直接指定 $upright(bold(x)) \( dot.op \)$ 的初始猜测。我发现这能带来很大帮助，即使初始猜测非常简单。在体操机器人（Acrobot）和小车-摆（cart-pole）摆动问题的直接配点示例中，只需将 $upright(bold(x)) \( dot.op \)$ 的初始猜测设为起点与目标之间的一条直线轨迹，就足以帮助求解器找到好的解；事实上，这是必要的。

不过，我已经上了年纪，厌倦了与那些需要悉心照料的挑剔求解器打交道。在近期的工作中，我的团队一直在研究运动规划问题更鲁棒的“全局”解法，其基础是一种称为凸集图（Graphs of Convex Sets，GCS）的思想 \[63\]。最初将运动规划转录为 GCS 的工作侧重于运动学轨迹优化（机器人操作中需要这种优化）\[143\]，但我们正在将这一能力拓展到动力学（欠驱动）轨迹优化。#link("https://manipulation.mit.edu/trajectories.html#gcs")[你可以在这里了解更多]。

== 10.5 局部轨迹反馈设计

通过轨迹优化得到一条局部最优轨迹后，我们便得到了一条开环轨迹，它（至少在局部）使最优控制代价最小。在数值误差容限范围内，这一对 $upright(bold(u))_0 \( t \) \, upright(bold(x))_0 \( t \)$ 代表了系统的一条可行解轨迹。但我们尚未采取任何措施来确保这条轨迹是局部稳定的。

事实上，到目前为止我们已经做出了一些值得注意的近似：我们的轨迹优化中积分精度通常远低于前向仿真时所用的精度（我们倾向于在优化过程中采用更大的时间步长，以避免引入过多决策变量），并且优化工具箱的默认收敛容差通常只能使动力学约束满足到约 $10^(- 6)$。因此，如果你直接#emph[即使从轨迹优化中使用的/得到的精确初始条件出发]仿真优化得到的控制轨迹，你可能会发现状态轨迹偏离了计划轨迹。

我们可以做很多事情来应对这一点。可以在轨迹优化过程中评估轨迹的局部稳定性，并添加一个奖励开环稳定性的代价或约束（例如 \[144, 145\]）。这可能非常有效（尽管通常也很昂贵）。但开环稳定性是一个相当受限的概念。一个可能更具一般用途的方法是设计一个反馈控制器，将系统调节回计划轨迹。

=== 10.5.1 有限时域 LQR

我们已经在 #link("lqr.html#finite_horizon_nonlinear")[LQR 章节中的轨迹稳定化] 中开发了一种方法。这是我最喜欢的轨迹反馈方法之一，因为它为控制器提供了（数值上）闭式解，$upright(bold(K)) \( t \) \,$，并且还带有一个时变二次代价函数 $S \( t \) \,$，可用于李雅普诺夫分析。

基本步骤是在误差坐标中沿轨迹创建一个时变线性化：$macron(upright(bold(x))) \( t \) = upright(bold(x)) \( t \) - upright(bold(x))_0 \( t \)$、$macron(upright(bold(u))) \( t \) = upright(bold(u)) \( t \) - upright(bold(u))_0 \( t \)$ 和 $dot(macron(upright(bold(x)))) \( t \) = upright(bold(A)) \( t \) macron(upright(bold(x))) \( t \) + upright(bold(B)) \( t \) macron(upright(bold(u))) \( t \) .$。这一线性化使用了我们在轨迹优化算法中一直使用的全部动力学梯度。一旦得到时变线性化，就可以应用有限时域 LQR（详见 #link("lqr.html#finite_horizon_nonlinear")[LQR 章节]）。

这种方法的一个重要优点是，我们可以立即验证在 LQR 策略下闭环系统的性能。具体而言，我们可以应用有限时间可达性分析，得到“漏斗”，用以证明所需的不变性概念------保证从计划轨迹附近出发的轨迹将保持在计划轨迹附近。有关细节，请参见#link("lyapunov.html#finite-time")[有限时间可达性分析]一节。我们将在下方的栖息案例研究中把这些思想整合起来。

=== 10.5.2 模型预测控制（MPC）

使用凸优化求解轨迹优化的成熟度、鲁棒性和速度，带来了一个优美的想法：如果我们能够足够快地优化轨迹，那么就可以把轨迹优化用作反馈策略。配方很简单：(1) 测量当前状态，(2) 从当前状态优化一条轨迹，(3) 执行优化轨迹中的第一个动作，(4) 让动力学演化一个步长并重复。这套配方被称为#emph[模型预测控制]（MPC）。

尽管该控制器具有非常计算性的本质（该策略没有闭式表示；它仅以优化问题的解的形式隐式表示），但关于 MPC \[146, 147\] 仍有大量理论和算法结果。线性 MPC 的理论与实践方面今天已被充分理解，以至于它被视为在线性约束下控制线性系统的 LQR 的事实标准推广。而且有几个核心思想，实践者真正应该理解。

==== 10.5.2.1 滚动时域 MPC

一个核心思想是#emph[滚动时域] MPC 的概念。由于我们的轨迹优化问题是在有限时域上构造的，我们可以把每次优化看作对接下来 $N$ 个时间步的推理。如果我们的真实目标是优化比 $N$ 更长的时域上的性能（例如无限时域），那么在每次控制器评估时继续求解一个 $N$ 步时域是标准做法。在这种意义上，所考虑的总时域会继续向前推进（例如向后退）。

==== 10.5.2.2 递归可行性

在滚动时域 formulations 中必须谨慎，因为每一步我们都会向问题中引入新的代价和约束（即在上一轮求解中本应与时间 $N + 1$ 相关联的那些代价和约束）------如果只是一味地推进时间、求解凸优化问题，最后却突然遇到求解器返回“不可行！”的情况，那就非常糟糕。我们可以设计出能够保证#emph[递归可行性]的 MPC formulations------例如，保证如果在时间 $n$ 找到了可行解，那么求解器在时间 $n + 1$ 也会找到可行解。

也许，在用于稳定不动点 $\( upright(bold(x))^(*) \, upright(bold(u))^(*) \)$ 的优化问题中，保证递归可行性的最简单机制，是向滚动时域中添加一个终值约束 $upright(bold(x)) \[ N \] = upright(bold(x))^(*)$。这个思路简单但重要。从绝对时间考虑轨迹和约束，那么在算法的第 $k$ 步，我们正在优化 $upright(bold(x)) \[ k \] \, . . . \, upright(bold(x)) \[ k + N \] \,$ 和 $upright(bold(u)) \[ k \] \, . . . \, upright(bold(u)) \[ k + N - 1 \]$；假设我们已经为这个问题找到了一个可行解。滚动时域控制的危险在于，当我们推进到下一步（$k + 1$）时，我们首次引入了系统在 $upright(bold(x)) \[ k + N + 1 \]$ 处的约束。但是，如果我们在第 $k$ 步得到的可行解满足 $upright(bold(x)) \[ k + N \] = upright(bold(x))^(*)$，那么我们知道，取 $upright(bold(x)) \[ k + N + 1 \] = upright(bold(x))^(*) \, upright(bold(u)) \[ k + N \] = upright(bold(u))^(*)$ 必定能为第 $k + 1$ 步的新优化问题提供一个可行解。既然可行性有了保证，求解器就可以自由地搜索代价更低的解（由于我们将终值约束推到了更远的未来，现在可能已经存在这样的解）。即使存在建模误差和扰动，也可以构造出能够保证递归可行性的 MPC 问题（参见 \[148\]）。

==== 10.5.2.3 MPC 与李雅普诺夫函数

尽管 MPC 策略只是隐式地定义为一个优化问题的结果，但我们仍然可以进行李雅普诺夫稳定性论证。如果在滚动时域 MPC 中，除了递归可行性（即#emph[约束]的递归可行性）之外，还具有如下性质：在第 $k + N + 1$ 步加入的#emph[代价]小于或等于在第 $k$ 步移除的相应代价。那么，轨迹优化的最优代价 $J \( upright(bold(x)) \, k \)$ 就是一个李雅普诺夫函数：

#ueq($ forall upright(bold(x)) \, k \, quad J^(*) \( upright(bold(f)) \( upright(bold(x)) \, upright(bold(u))^(*) \) \, k + 1 \) lt.eq J^(*) \( upright(bold(x)) \, k \) . $)

同样，实现这一点的一种特别简单的方法，是在每次优化的第 $N$ 步设置一个终值约束，使系统以零代价到达平衡构型。但同样，即使存在建模误差和扰动，也有办法扩展这一李雅普诺夫论证（参见 \[148\]）。

与有限时域 LQR 给出的形式简洁、显式的时变二次型李雅普诺夫函数不同，这个李雅普诺夫函数通常没有紧凑的表示方式（这正是显式 MPC 的研究对象），因此也更难用于例如平方和优化等方法。

== 10.6 案例研究：一架能像鸟一样落在栖木上的滑翔机

从 2008 年到 2014 年，我的研究小组开展了一系列日益复杂的研究 \[149, 150, 151, 152, 153, 154\]，探讨了这样一个问题：固定翼无人机能否像鸟一样落在栖木上？

#ufig-box([#image("figures/perch-sequence.jpg", width: 80%)], caption: [滑翔机降落到栖木上的基本实验装置。])

起初，这是一项令人生畏的任务。鸟落在栖木上时，会抬头仰起，使机翼迎向一个远超典型飞行包线的“攻角”。传统上，飞机会极力避免进入这一状态，因为它会导致气动“失速”------气流从机翼分离后，升力突然丧失。但升力丧失的同时，阻力也会显著增加，鸟在迅速减速以落在栖木上时，正是利用了这一点。失速后空气动力学对控制而言是一个挑战，因为：(1) 空气动力学具有时变性（以周期性涡脱落为特征）并且是非线性的；(2) 至少要在风洞中为这一飞行状态建立精确模型要困难得多；(3) 失速意味着机翼上的附着气流丧失，因此控制面上的附着气流也会丧失，从而可能大幅降低控制效能。

我们最初选择这个项目，是觉得它可以作为无模型控制（如强化学习，因为模型未知）的一个很好的例子。然而，最终它却成了真正让我认识到基于模型的轨迹优化和线性最优控制之强大威力的项目。通过在动作捕捉环境中开展动态系统辨识实验，我们既得以基于平板理论拟合出惊人地简单的动力学模型\[149\]，也使用“类神经网络”项来刻画模型与数据之间的残差，从而建立了更精确的模型\[154\]。这使得基于模型的控制成为可能，但动力学仍然很复杂------虽然轨迹优化应该能奏效，我却很怀疑仅靠线性反馈是否有可能让系统跟踪这些轨迹。

我想错了。一次又一次，我看到时变线性二次型调节器采取高度非平凡的修正动作------例如，在轨迹早期先俯冲以获得动能，或者抬头将能量排出系统------以便在最终时刻落在栖木上。虽然我们离标称轨迹越远，动力学线性近似的质量就越差，但控制器的有效性下降得要慢得多（即使向量场发生了变化，控制器需要施加作用的方向并没有改变）。这也正是我最初对理解非线性系统中线性控制的吸引域产生浓厚兴趣的原因。

最终，这些实验非常成功。我们开始寻找能够构建的“最简单”的飞行器，既要抓住本质的控制动力学、降低复杂度，又要仍能完成任务。我们最终制造了一系列平板泡沫滑翔机（没有螺旋桨），仅用一个执行器控制升降舵。我们给机翼加了上反角，以帮助飞行器保持在纵向平面内。这些飞行器的简单性，加上它们可以通过相当简单的模型来理解，使它们成为我最喜爱的典型欠驱动系统之一。

#ufig-box([#image("data/yt_syJF8js9aEU.jpg", width: 68%)], caption: [最初的栖息实验（Cory08）：在动作捕捉场地中以一根简单的绳子作为栖木。主要视频由高速相机拍摄，一次完整的栖息轨迹约需 0.8 秒。])

=== 10.6.1 平板滑翔机模型

#ufig-box([#image("figures/glider.svg", width: 50%)], caption: [平板滑翔机模型。注意传统上飞行器坐标系的选取使正俯仰使机头上仰，这意味着正 $z$ 方向向下（以构成右手系）。为保持一致，我沿用了全书使用的机体坐标系——正 $z$ 方向向上，而正俯仰向下。])

在我们的实验中，我们发现，所谓“平板模型” \[155\] 第 4 章第 6 节能很好地描述我们的飞行器 \[149\] 的动力学。在平板理论中，机翼的升力和阻力被归结为作用在机翼压力中心、垂直于机翼的单个力，其大小为：

#ueq($ f_n \( S \, upright(bold(n)) \, upright(bold(v)) \) = rho S sin alpha \| upright(bold(v)) \|^2 = - rho S \( upright(bold(n)) dot.op upright(bold(v)) \) \| upright(bold(v)) \| \, $)

其中，$rho$ 是空气密度，$S$ 是机翼面积，$alpha$ 是表面的迎角，$upright(bold(n))$ 是升力面的法向量，$upright(bold(v))$ 是压力中心相对于空气的速度。这对应于升力和阻力系数

#ueq($ c_(upright("lift")) = 2 sin alpha cos alpha \, quad c_(upright("drag")) = 2 sin^2 alpha . $)

在我们的滑翔机模型中，我们将所有气动力归结为两个升力面的贡献：机翼（包括机身水平部分的一定贡献），下标记为 $w$；以及升降舵，下标记为 $e$。它们的中心位于 $upright(bold(p))_w = \[ x_w \, z_w \]^T$ 和 $upright(bold(p))_e = \[ x_e \, z_e \]^T$，由运动学关系给出：

#ueq($ upright(bold(p))_w = upright(bold(p)) - l_w mat(delim: "[", c_theta; - s_theta) \, quad upright(bold(p))_e = upright(bold(p)) - l_h mat(delim: "[", c_theta; - s_theta) - l_e mat(delim: "[", c_(theta + phi.alt); - s_(theta + phi.alt)) \, $)

其中，飞行器坐标系的原点 $upright(bold(p)) = \[ x \, z \]^T$ 选在质心处。我们假设空气静止，因此对机翼和升降舵都有 $upright(bold(v)) = dot(upright(bold(p)))$。我们假设升降舵无质量，且执行器直接控制速度（请注意，这打破了我们的“控制仿射”结构，但对于我们使用的这些微型 hobby 舵机来说更符合实际）。这样，我们共有 7 个状态变量 $upright(bold(x)) = \[ x \, z \, theta \, phi.alt \, dot(x) \, dot(z) \, dot(theta) \]^T$ 和一个控制输入 $upright(bold(u)) = dot(phi.alt) .$。由此得到的运动方程为：

#ueq($ upright(bold(n))_w = mat(delim: "[", s_theta; c_theta) \, quad upright(bold(n))_e = mat(delim: "[", s_(theta + phi.alt); c_(theta + phi.alt)) \,\
f_w = f_n \( S_w \, upright(bold(n))_w \, dot(upright(bold(p)))_w \) \, quad f_e = f_n \( S_e \, upright(bold(n))_e \, dot(upright(bold(p)))_e \) \,\
dot.double(x) = 1 / m \( f_w s_theta + f_e s_(theta + phi.alt) \) \,\
dot.double(z) = 1 / m \( f_w c_theta + f_e c_(theta + phi.alt) \) - g \,\
dot.double(theta) = 1 / I \( l_w f_w + \( l_h c_phi.alt + l_e \) f_e \) . $)

=== 10.6.2 轨迹优化

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/perching.ipynb")[在 Colab 中打开笔记本]

=== 10.6.3 轨迹稳定化

#ufig-box([#image("figures/perching_lqr.svg", width: 100%)], caption: [有限时域 LQR 调节器的多次仿真轨迹。])

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/perching.ipynb")[在 Colab 中打开笔记本]

#ufig-box([#image("figures/perching_controllability.svg", width: 100%)], caption: [栖息轨迹上叠加的 $bold(S)(t)$ 最大特征值倒数渲染图，展示了飞行器速度趋近零时可控性较差的区域 \[Roberts09\]。])

=== 10.6.4 轨迹漏斗

#ufig-box([#image("figures/perching_funnels_xz_trajs.svg", width: 100%)], caption: [栖息轨迹周围 LQR 控制器的有限时间不变集（通过平方和优化得到）。])

=== 10.6.5 超越单条轨迹

围绕标称轨迹的线性控制器效果出人意料地好，但这还不够。当我们讨论“反馈运动规划”时，会再次回到这个例子，以探讨如何找到一个能够适用于更多初始条件的控制器------理想情况下，应覆盖飞行器有能力到达目标的所有相关初始条件。

#utodo[加入 Joe 的栖停漏斗图。]

== 10.7 庞特里亚金极小值原理

我们一直在发展的数值轨迹优化工具，与（分析）最优控制中的定理密切相关。让我们用一节篇幅来理解这些联系。

一条轨迹 $upright(bold(x)) \( dot.op \) \, upright(bold(u)) \( dot.op \)$ 局部最优，其确切含义是什么？这意味着，如果我以任何方式扰动这条轨迹（例如，将 $upright(bold(u))_3$ 改变 $epsilon.alt$），那么我要么在目标函数中付出更高的代价，要么违反某个约束。对于无约束优化，局部最优的一个#emph[必要条件]是目标函数在解处的梯度恰好为零。当然，梯度在局部极大点或鞍点处也可能为零，但在局部极小点处它必然为零。我们可以利用#emph[拉格朗日乘子]将这一论证推广到约束优化。

#utodo[在这里的某处解释“直接法”与“间接法”的区别。]

=== 10.7.1 伴随方程的拉格朗日乘子推导

让我们使用拉格朗日乘子，推导离散时间下受约束轨迹优化问题的必要条件。

#ueq($ min_(upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \]) & ell_f \( upright(bold(x)) \[ N \] \) + sum_(n = 0)^(N - 1) ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \,\
upright("subject to") quad & upright(bold(x)) \[ n + 1 \] = f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) . $)

构造拉格朗日函数，

#ueq($ L \( upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \] \, lambda \[ dot.op \] \) = ell_f \( upright(bold(x)) \[ N \] \) + sum_(n = 0)^(N - 1) ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) + sum_(n = 0)^(N - 1) lambda^T \[ n \] \( f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) - upright(bold(x)) \[ n + 1 \] \) \, $)

并令各导数等于零，从而得到上述打靶算法所描述的伴随方程方法：

#ueq($ forall n in \[ 0 \, N - 1 \] \, frac(partial L, partial lambda \[ n \]) = f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) - upright(bold(x)) \[ n + 1 \] = 0 arrow.r.double upright(bold(x)) \[ n + 1 \] = f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)\
forall n in \[ 0 \, N - 1 \] \, frac(partial L, partial upright(bold(x)) \[ n \]) = frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x))) + lambda^T \[ n \] frac(partial f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x))) - lambda^T \[ n - 1 \] = 0\
quad arrow.r.double lambda \[ n - 1 \] = frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x)))^T + frac(partial f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(x)))^T lambda \[ n \] .\
frac(partial L, partial upright(bold(x)) \[ N \]) = frac(partial ell_f, partial upright(bold(x)))^T - lambda^T \[ N - 1 \] = 0 arrow.r.double lambda \[ N - 1 \] = frac(partial ell_f, partial upright(bold(x)))\
forall n in \[ 0 \, N - 1 \] \, frac(partial L, partial upright(bold(u)) \[ n \]) = frac(partial ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(u))) + lambda^T \[ n \] frac(partial f_d \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \), partial upright(bold(u))) = 0 . $)

因此，若给定初始条件 $upright(bold(x))_0$ 和输入轨迹 $upright(bold(u)) \[ dot.op \]$，我们可以通过以下方式验证它是否满足最优性的必要条件：沿时间正向仿真系统以求解 $upright(bold(x)) \[ dot.op \]$，沿时间逆向求解伴随方程以得到 $lambda \[ dot.op \]$，并验证对所有 $n$ 都有 $frac(partial L, partial upright(bold(u)) \[ n \]) = 0$。当 $frac(partial L, partial upright(bold(x))) = 0$ 且 $frac(partial L, partial lambda) = 0$ 时，$frac(partial J, partial upright(bold(u))) = frac(partial L, partial upright(bold(u)))$ 这一事实源于变分法中的一些基本结论。

=== 10.7.2 连续时间下最优性的必要条件

你听到这些必要条件在连续时间下也有对应的形式，大概不会感到意外。这里我直接给出结论，不做推导。给定初始条件 $upright(bold(x))_0$、连续动力学 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$ 以及瞬时代价 $ell \( upright(bold(x)) \, upright(bold(u)) \)$，对于定义在 $t in \[ t_0 \, t_f \]$ 上的轨迹 $upright(bold(x)) \( dot.op \) \, upright(bold(u)) \( dot.op \)$，若它是最优的，则必须满足以下条件

#ueq($ forall t in \[ t_0 \, t_f \] \, quad & dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \) \, quad & upright(bold(x)) \( 0 \) = upright(bold(x))_0\
forall t in \[ t_0 \, t_f \] \, quad & - dot(lambda) = frac(partial ell, partial upright(bold(x)))^T + frac(partial f, partial upright(bold(x)))^T lambda \, quad & lambda \( T \) = frac(partial ell_f, partial upright(bold(x)))^T\
forall t in \[ t_0 \, t_f \] \, quad & frac(partial ell, partial upright(bold(u))) + lambda^T frac(partial f, partial upright(bold(u))) = 0 . &  $)

事实上，这一结论还可以进一步推广到 $upright(bold(u))$ 带有约束的情形。该结果称为庞特里亚金极小值原理（Pontryagin's minimum principle）------它给出了轨迹最优的#emph[必要条件]。

#ubox("定理", [庞特里亚金极小值原理])[
改编自 \[70\]。给定初始条件 $upright(bold(x))_0$、连续动力学 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$ 以及瞬时代价 $ell \( upright(bold(x)) \, upright(bold(u)) \)$，对于定义在 $t in \[ t_0 \, t_f \]$ 上的轨迹 $upright(bold(x))^(*) \( dot.op \) \, upright(bold(u))^(*) \( dot.op \)$，若它是最优的，则必须满足以下条件

#ueq($ forall t in \[ t_0 \, t_f \] \, quad & dot(upright(bold(x)))^(*) = f \( upright(bold(x))^(*) \, upright(bold(u))^(*) \) \, quad & upright(bold(x))^(*) \( 0 \) = upright(bold(x))_0\
forall t in \[ t_0 \, t_f \] \, quad & - dot(lambda)^(*) = frac(partial ell, partial upright(bold(x)))^T + frac(partial f, partial upright(bold(x)))^T lambda^(*) \, quad & lambda^(*) \( T \) = frac(partial ell_f, partial upright(bold(x)))^T\
forall t in \[ t_0 \, t_f \] \, quad & u^(*) = "argmin"_(upright(bold(u)) in cal(U)) \[ ell \( upright(bold(x))^(*) \, upright(bold(u)) \) + \( lambda^(*) \)^T f \( upright(bold(x))^(*) \, upright(bold(u)) \) \] . &  $)
]

注意，定理最后一行中被极小化的那些项，通常被称为该最优控制问题的哈密顿量（Hamiltonian），

#ueq($ H \( upright(bold(x)) \, upright(bold(u)) \, lambda \, t \) = ell \( upright(bold(x)) \, upright(bold(u)) \) + lambda^T f \( upright(bold(x)) \, upright(bold(u)) \) . $)

它与经典力学中的哈密顿量并不相同，但其灵感来源于此。记住 $lambda$ 可以解释为 $frac(partial J, partial upright(bold(x)))^T$，你也应该能从 HJB 中认出它。

== 10.8 变体与扩展

#utodo[多重打靶（Multiple Shooting）：直接转录是多重打靶的极限情形，其中每一个时间步都是一次不同的“打靶”。]

=== 10.8.1 微分平坦性

在某些非常重要的情形下，借助巧妙的变量替换，非凸轨迹优化可以重新转化为凸轨迹优化。这一领域的一个核心思想是“微分平坦性”（differential flatness）的概念，它在理念上与我们针对体操机器人（Acrobot）和小车-摆系统讨论过的#link("acrobot.html#partial_feedback_linearization")[部分反馈线性化]相当接近。不过，微分平坦性最著名的应用------也是这里要探讨的内容------其实是四旋翼。

部分反馈线性化带给我们的最重要启示之一是：如果你有 $m$ 个执行器，那么你就基本上恰好能控制系统的 $m$ 个量。微分平坦性利用了同样的思想（选取 $m$ 个输出），但方向相反。其思想是，对某些系统而言，如果你给我这 $m$ 个坐标上的一条轨迹，它实际上就可能决定了所有状态/执行器必须如何变化。在这种情况下，你只能执行所有可能轨迹中的一个子集，这一事实反而能让轨迹规划变得容易得多！

让我们从一个例子开始……

#ubox("例", [平面四旋翼的微分平坦性])[
#link("acrobot.html#planar_quadrotor")[前面描述过的]平面四旋翼模型有 3 个自由度（$x \, y \, theta$），但只有两个执行器（每个螺旋桨一个）。我的主张是：如果你给我一条仅描述质心位置 $x \( t \) \, y \( t \) \, forall t in \[ t_0 \, t_f \] \,$ 的轨迹，那么我就能够推断出，在同一时间区间内，$theta \( t \)$ 必须取什么值才能使轨迹可行。此外，我甚至还能推断出 $upright(bold(u)) \( t \)$。这需要一个技术条件：你给出的 $x \( t \)$ 和 $y \( t \)$ 轨迹必须（四阶）连续可微。

为了理解这一点，回顾一下该系统的运动方程：

#ueqno($ m dot.double(x) = - \( u_1 + u_2 \) sin theta \, $, "(10.1)")

#ueqno($ m dot.double(y) = \( u_1 + u_2 \) cos theta - m g \, $, "(10.2)")

#ueqno($ I dot.double(theta) = r \( u_1 - u_2 \) $, "(10.3)")

由 ($10.1$) 和 ($10.2$) 可得

#ueq($ frac(- m dot.double(x), m dot.double(y) + m g) = frac(\( u_1 + u_2 \) sin theta, \( u_1 + u_2 \) cos theta) = tan theta . $)

换句话说，给定 $dot.double(x) \( t \)$ 和 $dot.double(y) \( t \)$，我可以求解 $theta$\(t)。我可以再对时间求两次导数，得到 $dot.double(theta)$。将 ($10.3$) 与 ($10.1$) 或 ($10.2$) 联用，可得到关于 $u_1$ 和 $u_2$ 的两个线性方程，很容易求解。

现在你可以看出为什么原始轨迹需要光滑------$upright(bold(u)) \( t \)$ 的解依赖于 $dot.double(theta) \( t \)$，而后者又依赖于 $frac(d^4 x \( t \), d t^4)$ 和 $frac(d^4 y \( t \), d t^4)$；这些导数必须沿整条轨迹存在。

更重要的是------如果暂时忽略输入限制------$x \( t \) \, y \( t \)$ 的#emph[任意]足够光滑的轨迹都是可行的，因此只要我能找到一条避开障碍物的轨迹，就设计出了状态轨迹。正如我们将看到的，优化高次分段多项式实际上是一个容易的问题（可归结为二次规划），前提是约束是凸的。在实践中，这意味着一旦确定了从障碍物左侧还是右侧通过，轨迹设计就既容易又快速。

我在这里为你编写了一个简单的例子：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/acrobot.ipynb")[在 Colab 中打开笔记本]

#ufig-box([#image("figures/differential_flatness.png", width: 100%)], caption: [平面四旋翼的微分平坦性：通过求解一个简单优化问题找到 $x(t)$ 与 $y(t)$ 的光滑轨迹，即可反推出 $theta(t)$ 乃至 $bold(u)(t)$。])
]

上述例子表明，平面四旋翼系统在输出 $x \( t \)$、$y \( t \)$ 上是微分平坦的。更一般地，如果我们有一个动力学系统

#ueq($ dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \) \, $)

并设计一些输出坐标（本质上就是“任务空间”）：

#ueq($ upright(bold(z)) \( t \) = h \( upright(bold(x)) \, upright(bold(u)) \, frac(d upright(bold(u)), d t) \, . . . \, frac(d^k upright(bold(u)), d t^k) \) \, $)

使得我们可以将 $upright(bold(x))$ 和 $upright(bold(u))$ 完全写成输出及其时间导数的函数，

#ueq($ upright(bold(x)) \( t \) = upright(bold(x)) \( upright(bold(z)) \, frac(d upright(bold(z)), d t) \, . . . \, frac(d^k upright(bold(z)), d t^k) \) \,\
upright(bold(u)) \( t \) = upright(bold(u)) \( upright(bold(z)) \, frac(d upright(bold(z)), d t) \, . . \, frac(d^k upright(bold(z)), d t^k) \) \, $)

则称系统 $f$ 在输出 $upright(bold(z))$ 意义下是微分平坦的 \[156\]。要证明一个系统在这些输出意义下是微分平坦的，就需要写出一个函数，仅用 $upright(bold(z)) \( t \)$ 及其时间导数来求解 $upright(bold(x)) \( t \)$ 和 $upright(bold(u)) \( t \)$。

据我所知，目前没有用于证明系统微分平坦或寻找潜在平坦输出的数值方法，但我承认，我既没有研究过这一点，也没有去寻找这类方法。研究会很有意思！我认为，微分平坦性是需要针对具体系统去发现的一种性质------通常需要一点力学直觉和大量代数运算。一旦找到，它就会非常有用。

#ubox("例", [三维四旋翼的微分平坦性])[
微分平坦性最著名的例子可能来自完整的三维四旋翼。\[157\] 表明，三维四旋翼在输出 ${ x \, y \, z \, theta_(y a w) }$ 意义下是微分平坦的。他们利用这一性质，以惊人的效果实现了各种特技飞行。由此产生的视频非常精彩（四旋翼在随后几年于学术界和工业界广泛流行，这些视频很可能功不可没）。

#ufig-box([#grid(columns: (1fr, 1fr), column-gutter: 1em, [#image("data/yt_MvRTALJp8DM.jpg", width: 100%)], [#image("data/yt_geqip_0Vjec.jpg", width: 100%)])], caption: [利用微分平坦性得到的四旋翼激进轨迹 \[Mellinger11\]。])

关于这些例子，有几点需要注意，以便我们同时理解其局限性。首先，上述方法非常适合设计轨迹，但要使这些轨迹稳定，还需要额外的工作（我们将在本笔记后面更详细地讨论这一主题）。轨迹稳定极大地受益于良好的状态估计，而上述所有例子都是在动作捕捉场地中完成的。此外，速度足以用于穿越移动圆环的“简单”轨迹设计版本仅限于凸优化形式------这意味着必须事先硬编码决策，确定绕过每个障碍物时向左还是向右、向上还是向下。
]

=== 10.8.2 迭代 LQR 与微分动态规划

还有一种轨迹优化方法（至少对于初值问题）近来相当流行。迭代 LQR（iLQR）\[158\]，也称为序列线性二次最优控制 \[159\]。其思想相当简单：给定输入轨迹和状态轨迹的初始猜测，对动力学作线性近似，对代价函数作二次近似。然后计算并仿真时变 LQR 控制器，以得到新的输入轨迹和状态轨迹。重复这一过程，直至收敛。

迭代 LQR 背后的动机颇具吸引力------它利用黎卡提方程出人意料的结构，只需对黎卡提方程进行一次反向递推，再进行一次前向仿真，就能得到轨迹的二阶更新。根据经验，其收敛速度快且鲁棒。已有大量应用……\[160, 161\]。

iLQR 的一个关键局限是，它仅支持无约束轨迹优化------至少通过黎卡提方程求解时是如此。对于约束优化，自然的扩展是用迭代线性模型预测控制（MPC）优化来替代黎卡提方程求解；这将形成一个二次规划，与 SQP 中的做法非常接近。但在当前的机器人学文献中，更常见的做法是通过#link("https://en.wikipedia.org/wiki/Penalty_method")[惩罚方法]将各种约束加入目标函数，尤其是使用#link("https://en.wikipedia.org/wiki/Augmented_Lagrangian_method")[增广拉格朗日方法]。

微分动态规划（DDP）\[76\]的灵感来自局部求解 HJB 方程的#emph[二次]近似。所得算法与 iLQR 几乎完全相同；唯一区别在于，DDP 对被控对象动力学采用二阶近似，而不是一阶（线性）近似。通常的观点是，额外计算这些被控对象导数很可能不值得；在大多数情况下，iLQR 的收敛速度与 DDP 相当（尽管具体情况会因问题而异）。遗憾的是，尽管这些算法之间的区别明确且毫无争议，你仍会发现许多论文在实际使用的是 iLQR 时，却错误地写成 DDP。

#utodo[DMOC]

=== 10.8.3 利用组合优化

我们一直在处理（或回避！）的许多非凸代价和约束，都可以自然地表示为“析取”约束（例如 $x in A$ #emph[或] $x in B$）。一系列重要工作展示了如何利用混合整数规划，例如在障碍物周围进行轨迹优化 \[162, 163, 164, 165\]。这些方法清晰地将优化问题的离散/组合方面（例如，我应该从树的左边还是右边飞过）与连续方面（例如，假设决定从树的左边飞过，我应该采用怎样的平滑路径/轨迹）区分开来，并主要利用#link("optimization.html#combinatorial")[基于“分支定界”的混合整数规划求解器]求解转录后的问题，以获得全局最优解。然而，这些转录方式效率不高，可能导致分支定界求解器的求解时间非常长。

最近，借助一个名为#link("optimization.html#gcs")[“凸集图”]（GCS）的新框架，这种轨迹优化方法变得极为有效。对于许多离散加连续的轨迹优化问题，GCS 提供了效率高得多的转录方式。在许多情况下，混合整数问题的凸松弛足够紧，以至于只需求解凸松弛（随后进行少量“取整”），就能获得问题的全局最优解。

#ubox("例", [最小时间线性最优控制])[
回想一下，本章的第一个例子是对双积分器进行轨迹优化。在固定时域上优化凸目标函数，可以自然地转录为凸优化问题。但为了求解最小时间问题（其中时域未知），我们不得不求解多个优化问题，才能找到正确的时域。

这种对时域的搜索可以自然地编码为混合整数问题，而 GCS 为此提供了一个自然且高效的框架。首先，我们注意到，原始的固定时域问题可以自然地描述为一个 GCS：取这些集合为 $x$ 的定义域（为了使这些定义域有界，只需选取一个保守的包围盒即可）。我们的图将简单地由一条串联链构成，每个时间步都包含该集合的一个副本，而边约束则用于施加动力学约束：

#ueq($ upright(bold(x)) \[ n + 1 \] - upright(bold(A)) upright(bold(x)) \[ n \] in upright(bold(B)) upright(bold(U)) \, #h(2em) upright(bold(U)) = { mat(delim: "[", u) thin \| thin u in \[ - 1 \, 1 \] } . $)

非常棒的是，一旦我们完成目前正在为 Drake 的 GCS 实现开发的所有代码优化，以这种方式建立问题，就会得到与我们上面求解的#emph[完全]相同的线性规划。

现在，我们可以通过定义带约束的边，使每个时间步直接连接到目标，从而将时间持续时间设为可选：

#ufig-box([#image("figures/min_time_gcs.svg", width: 80%)], caption: [用带约束的边将每个时间步直接连接到目标、从而将时间持续时间设为可选的 GCS 构造。])

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/double_integrator.ipynb")[在 Colab 中打开笔记本]

请注意，对于这个例子，GCS 凸松弛并不紧（目前还不紧；我仍有一些想法），但如果你有 MIP 求解器可用，`convex_relaxation = False` 版本求解得非常漂亮。

最小时间双积分器问题过于简单，不值得使用 GCS。毕竟，我们上面推荐的线搜索可以足够高效地工作。但这是一个很好的简单示例，展示了如何将轨迹优化表述为 GCS，而且这种方法可以扩展到复杂得多的 formulations。
]

#ubox("例", [分段仿射系统的 MPC（PWAMPC）])[

]

#ubox("例", [绕过障碍物的运动规划])[
让我们考虑一个简单问题：为一个点机器人规划绕过障碍物的路径（甚至不涉及任何动力学）。这是我们在轨迹优化表述中可能遇到的一种典型的非凸约束。

#ufig-box([#image("figures/planning_around_obstacles.png", width: 80%)], caption: [点机器人绕过障碍物从起点到目标的路径规划示意。])

在下面的笔记本中，我实现了多种不同的方法，将这个问题转录为优化问题。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/mi_convex.ipynb")[在 Colab 中打开笔记本]

#utodo[请根据幻灯片中的全部细节补充完整本节内容，例如我在哥伦比亚大学的 GCS 研讨会上的幻灯片。]
]

#ubox("例", [四旋翼飞行器绕过障碍物的最小加加速度轨迹])[
\[157\] 利用微分平坦性证明了最小加加速度是凸的（只要规划中的每个时间步都被限制在#emph[单个]凸区域内）。\[163\] 使用了一种较早的 MIP 表述，允许由优化器选择时间步到凸区域的分配。但在这两种表述中，轨迹的总持续时间都必须固定。在我看来，要求固定持续时间是一个非常令人遗憾的限制。

\[143\] 表明，四旋翼运动规划问题可以使用 GCS 转录。此外，该论文考虑了问题的一个更丰富版本，其中每个凸集合中的持续时间并非预先指定，而是联合优化的。遗憾的是，对加速度、加加速度和加加加速度的约束是非凸的，因此无法整齐地纳入这种转录。

最近，\[166\] 表明，我们可以在（全局）GCS 搜索中使用约束的凸近似，有效处理导数约束（含时间缩放）的非凸性，然后在最终取整步骤中使用这些约束的精确非凸形式。

亲自试一试：#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/gcs_quadrotor.ipynb")[在 Colab 中打开笔记本]

#ufig-box([#image("data/drones.png", width: 90%)], caption: [四旋翼从建筑左下角飞向右上角房间的三条候选轨迹。蓝色轨迹（凸 GCS 轨迹优化）速度快但不够平滑，且因初始加速度过大而出现不现实的滚转。黄色与红色轨迹（所提方法）强制高阶连续性、限制加速度，从而得到更平滑的路径，其中黄色轨迹还最小化了加加速度（snap）。（改编自 \[Wrangel24\]）])

你可以在 #link("data/drones_crazy.html")[meshcat 动画] 中查看这些轨迹。
]

=== 10.8.4 显式模型预测控制

得益于“显式 MPC”方面的研究 \[167\]，我们确实了解带不等式约束的 LQR 问题的最优策略是什么样子------最优策略现在是分段线性的（但仍然是连续的），每一段由一个多面体描述，而同一组多面体上的最优代价函数是分段二次的。不幸的是，分段数量随约束数量和问题时域呈指数增长，因此除了非常小的问题之外，计算它都不切实际。不过，已有若干有前景的方法来近似显式 MPC（参见 \[168\]）。

== 10.9 习题

#ubox("习题 1", [直接打靶法与直接转录法])[
在本编程习题中，我们详细探讨直接转录法相对于直接打靶法的计算优势。本习题可以完全在 #link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/exercises/shooting_vs_transcription.ipynb")[这个 Python 笔记本] 中完成。为简化分析，我们将把这两种方法应用于一个有限时域 LQR 问题。你需要完成四段代码：

#enum(numbering: "(a)",
  [使用给定的直接打靶法实现，分析这种方法的数值条件性。],
  [补全给定的直接转录法实现。],
  [验证直接转录法得到的代价函数随时域增长而逼近 LQR 代价函数。],
  [分析直接转录法的数值条件性。],
  [实现动态规划递推（又称“黎卡提递推”），以高效求解直接转录法背后的线性代数问题。]
)
]

#ubox("习题 2", [通过轨迹优化实现轨道转移])[
本习题将完全在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/exercises/orbital_transfer.ipynb")[这个笔记本]中完成。你需要通过非线性轨迹优化，找到一条能让火箭高效地从地球转移到火星、同时避开小行星群的路径。优化问题的框架已经给出，但缺少几个重要部分。更多细节见笔记本，你需要：

#enum(numbering: "(a)",
  [施加最大推力约束。],
  [施加最大速度约束。],
  [确保火箭不与任何小行星发生碰撞。],
  [添加一个以最小化燃料消耗为目标的目标函数。]
)
]

#ubox("习题 3", [迭代线性二次型调节器：理论])[
请阅读这篇论文 \[169\] 的第 1 节和第 2 节，尤其要仔细阅读第 2 节。然后用自己的话回答以下问题；每部分用 1--3 句话即可。

#enum(numbering: "(a)",
  [iLQR 求解的是什么优化问题？该算法的输出是什么？],
  [解释反向遍历做什么，以及它的目的是什么。],
  [解释前向遍历做什么，以及它的目的是什么。],
  [解释两者如何以迭代方式相互作用。你预期该算法会收敛吗？为什么？],
  [解释 DDP 与 iLQR 的区别。],
  [假设系统动力学不光滑（即不是连续可微的），但仍能以闭式形式获得。你还能应用该算法吗？反向遍历还能正常工作吗？前向遍历呢？]
)
]

#ubox("习题 4", [迭代线性二次型调节器：实现])[
本习题的内容都包含在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/trajopt/exercises/ilqr_driving.ipynb")[这个笔记本]中。在本习题中，你将推导并实现迭代线性二次型调节器（iLQR）。你将通过为自主车辆规划轨迹来评估它的功能。你需要：

#enum(numbering: "(a)",
  [为连续动力学定义一个积分器。],
  [给定初始状态和控制轨迹，计算一条轨迹。],
  [求该轨迹的总代价。],
  [推导二次 Q 函数的系数。],
  [优化以求得最优控制律。],
  [推导价值函数沿时间反向的更新公式。],
  [实现 iLQR 的前向遍历。],
  [实现 iLQR 的反向遍历。]
)
]

#ubox("习题 5", [微分平坦性])[
考虑一个平面刚体，其质量为 $m$，转动惯量为 $I$，在重力以及作用于刚体上 $P$ 点的力 $F_1$ 和 $F_2$ 的作用下运动（如图所示）。刚体在任意时刻的状态由 $upright(bold(x)) = \( x \, y \, theta \)$ 定义，其中 $x$ 和 $y$ 分别为质心位置，$theta$ 为刚体的姿态角。运动方程为：

#ueq($ m dot.double(x) & = F_1 cos theta + F_2 sin theta\
m dot.double(y) & = F_1 sin theta - F_2 cos theta - m g\
I dot.double(theta) & = r F_1 $)

#ufig-box([#image("figures/differential_flatness.png", width: 60%)], caption: [受机体固连力控制的平面刚体。])

#enum(numbering: "(a)",
  [证明该系统在输出 $Z$（即振荡中心）下是微分平坦的，其中 $upright(bold(z)) = \( z_1 \, z_2 \)$ $ z_1 = x - frac(I, m r) sin theta quad quad z_2 = y + frac(I, m r) cos theta $。换句话说，你必须证明：给定一条足够光滑的轨迹 $upright(bold(z)) \( t \)$，可以唯一确定轨迹 $upright(bold(x)) \( t \)$（除了 $theta$ 中存在 $pi$ 的歧义）。~#emph[提示：] 证明 $theta$ 由 $z_1$ 和 $z_2$ 的某些高阶导数唯一确定。然后证明 $dot.double(x)_1$ 和 $dot.double(x)_2$ 由 $z_1$ 和 $z_2$ 的某些高阶导数唯一确定。~#emph[提示：] 第 10.8.1 节和例 10.3 是很好的参考。将 $dot.double(z)_1$、$dot.double(z)_2$ 代入 $dot.double(x)$ 和 $dot.double(y)$ 的表达式。],
  [假设我们可以控制作用于 $P$ 点的力 $F_1$ 和 $F_2$ 的大小，并且 $F_1$ 和 $F_2$ 没有约束。我们希望找到一条轨迹（控制与状态），使刚体经过某些特定路点 $\( x_k \, y_k \, theta_k \)$。解释我们如何利用微分平坦坐标来生成这样的轨迹。解释原始坐标 $upright(bold(x))$ 下的轨迹规划表述与微分平坦坐标 $upright(bold(z))$ 下的轨迹规划表述之间的区别。它们是凸的吗？哪一种更容易求解，为什么？#emph[提示：] 第 10.8.1 节和例 10.3 是很好的参考。],
  [假设力 $F_1$ 和 $F_2$ 的大小被限制为小于 $F_(m a x)$。这将如何影响微分平坦坐标下的轨迹优化？特别是，最终得到的优化问题是凸的吗？]
)
]

