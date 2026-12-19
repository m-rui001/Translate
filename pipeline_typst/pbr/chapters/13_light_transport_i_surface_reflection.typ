// 13 Light Transport I: Surface Reflection
#import "../cetz_figs.typ": *
= 第 13 章 光传输 I：表面反射

本章将前几章介绍的光线追踪算法、辐射度量学概念和蒙特卡洛采样算法结合起来，实现两种不同的积分器，用于计算场景中表面散射出的辐射亮度。这些积分器比第一章中的 #raw("RandomWalkIntegrator") 有效得多；借助它们，某些场景的渲染误差可降低数百倍。

我们首先推导光传输方程，该方程最早在第 1.2.6 节中引入。随后可以正式介绍路径追踪算法，该算法应用蒙特卡洛积分来求解这一方程。然后我们将描述 #raw("SimplePathIntegrator") 的实现，它提供了一个精简版的路径追踪实现，既有助于理解基本算法，也便于调试采样算法。本章最后介绍 #raw("PathIntegrator")，它是一个更完整的路径追踪实现。

这两种积分器都从相机出发寻找携带光的路径，并考虑物体表面处的散射。第 14 章将扩展路径追踪，以纳入参与介质的影响。（本书的在线版还包含一章，介绍同时从相机和光源出发构造光传输路径的双向方法。）

== 13.1 光传输方程

光传输方程（LTE）是描述场景中辐射亮度平衡分布的控制方程。它根据表面自身的发射、表面的 BSDF 以及到达该点的入射光照分布，给出表面某点处的总反射辐射亮度。目前我们仍只考虑场景中不存在参与介质的情况，这些复杂内容将留到第 14 章讨论。

使 LTE 难以求值的原因在于，某点处的入射辐射亮度会受到场景中所有物体的几何形状和散射特性的影响。例如，明亮的光照射在红色物体上，可能会使场景中附近的物体染上红色；玻璃也可能将光聚焦，在桌面上形成焦散图案。考虑这种复杂性的渲染算法通常称为#emph[全局光照]算法，以区别于在着色计算中仅使用局部表面信息的#emph[局部光照]算法。

在本节中，我们首先推导 LTE，并介绍几种对该方程进行变换、使其更易于数值求解的方法。随后我们将描述 LTE 的两种推广形式，它们能更清楚地展现 LTE 的一些关键性质，并为实现复杂光传输算法的积分器奠定基础。

=== 13.1.1 基本推导

光传输方程依赖于我们在选择使用辐射度量学描述光时已经作出的基本假设：波动光学效应可以忽略，并且场景中的辐射亮度分布处于平衡状态。

LTE 背后的关键原则是#emph[能量平衡]。能量的任何变化都必须归因于某个过程，而且我们必须追踪所有能量。由于我们假定光照是一个线性过程，因此离开系统的能量与进入系统的能量之差，也必然等于发射的能量与吸收的能量之差。这一思想在多个尺度上都成立。在宏观层面上，我们有功率守恒：

#align(center)[$ upright(Phi)_(upright(o)) - upright(Phi)_(upright(i)) = upright(Phi)_(upright(e)) - upright(Phi)_(upright(a)) . $]

离开物体的功率 $upright(Phi)_(upright(o))$ 与进入物体的功率 $upright(Phi)_(upright(i))$ 之差，等于物体发射的功率与吸收的功率之差 $upright(Phi)_(upright(e)) - upright(Phi)_(upright(a))$。

为了在表面处保证能量平衡，出射辐射亮度 $L_(upright(o))$ 必须等于发射辐射亮度与入射辐射亮度中被散射的部分之和。发射辐射亮度由 $L_(upright(e))$ 给出，而散射辐射亮度由散射方程给出，即

#align(center)[$ mat(delim: #none, align: #left, L_(upright(o)) (upright(p) , omega_(upright(o))), = L_(upright(e)) (upright(p) , omega_(upright(o))) + integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) .) $]

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f01.png", width: 455.0pt)
  ],
  caption: [图 13.1：沿光线穿过自由空间时，辐射亮度保持不变。因此，为了计算从点 $upright(p)$ 沿方向 $omega$ 传播的光线上的入射辐射亮度，我们可以找到该光线相交的第一个表面，并计算该表面处沿方向 $- omega$ 的出射辐射亮度。光线投射函数 $t (upright(p) , omega)$ 给出光线 $(upright(p) , omega)$ 与第一个表面相交处的点 $upright(p)'$。],
  numbering: none,
  gap: 8pt,
)

由于我们目前假定不存在参与介质，辐射亮度沿穿过场景的光线保持恒定。因此，如图 13.1 所示，可以将 $upright(p)$ 处的入射辐射亮度与另一点 $upright(p)'$ 处的出射辐射亮度联系起来。如果将#emph[光线投射函数] $t (upright(p) , omega)$ 定义为一个函数，用于计算从 $upright(p)$ 沿方向 $omega$ 发出的光线所相交的第一个表面点 $upright(p)'$，那么就可以用 $upright(p)'$ 处的出射辐射亮度来表示 $upright(p)$ 处的入射辐射亮度：

#align(center)[$ L_(upright(i)) (upright(p) , omega) = L_(upright(o)) (t (upright(p) , omega) , - omega) . $]

如果场景不是封闭的，我们将规定：当光线 $(upright(p) , omega)$ 没有与场景中的任何物体相交时，光线投射函数返回特殊值 $upright(Lambda)$，从而保证 $L_(upright(o)) (upright(Lambda) , omega)$ 始终为 0。

为简洁起见，去掉 $L_(upright(o))$ 中的下标后，这一关系使我们可以将 LTE 写成

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L (upright(p) , omega_(upright(o))) = L_(upright(e)) (upright(p) , omega_(upright(o))) + integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L (t (upright(p) , omega_(upright(i))) , - omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 13.1 )])

上述表示的关键在于，我们只关心#emph[一个]量，即表面上各点的出射辐射亮度。当然，它出现在方程的两侧，因此我们的任务依然不简单，但确实变得更容易了。需要牢记的是，我们只需在场景中施加能量平衡约束，就能够得到这个方程。

=== 13.1.2 LTE 的解析解

LTE 形式简洁，却掩盖了一个事实：除了极其简单的情形外，它无法通过解析方法求解。基于物理的 BSDF 模型、任意场景几何以及物体之间复杂的可见性关系，共同决定了必须采用数值求解技术。幸运的是，光线追踪算法与蒙特卡洛积分的结合提供了两种强大的工具，能够处理这种复杂性，而无需对 LTE 的各个组成部分施加限制（例如要求所有 BSDF 都是朗伯型的，或大幅限制所支持的几何表示）。

在非常简单的设定下，可以找到 LTE 的解析解。虽然这对通用渲染帮助不大，却可用于调试积分器的实现。如果一个本应求解完整 LTE 的积分器计算出的结果与解析解不符，那么积分器中显然存在错误。举个例子，考虑一个球体的内部，球面上所有点都具有朗伯 BRDF $f (upright(p) , omega_(upright(o)) , omega_(upright(i))) = c$，并且向所有方向发射恒定的辐射亮度。于是有

#align(center)[$ L (upright(p) , omega_(upright(o))) = L_(upright(e)) + c integral_(cal(H)^(2) (bold(n))) L (t (upright(p) , omega_(upright(i))) , - omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $]

球面内侧任意一点处的出射辐射亮度分布都必须与其他任意点相同；环境中没有任何因素会使不同点之间产生差异。因此，所有点处的入射辐射亮度分布也必须相同，入射辐射亮度的余弦加权积分在各处也必然相同。这样一来，我们可以用常数替代这些辐射亮度函数并进行化简，将 LTE 写为

#align(center)[$ L = L_(upright(e)) + c pi L . $]

虽然我们可以立即由这个方程解出 $L$，但考虑将右端逐次代入右端的 $L$ 项中也很有意思。如果再将 $pi c$ 替换为 $rho_(upright("hh"))$，即朗伯表面的反射率，则有

#align(center)[$ mat(delim: #none, align: #left, L, = L_(upright(e)) + rho_(upright("hh")) (L_(upright(e)) + rho_(upright("hh")) (L_(upright(e)) + ⋯)); , = sum_(i = 0)^(∞) L_(upright(e)) rho_(upright("hh"))^(i) .) $]

换句话说，出射辐射亮度等于该点处的发射辐射亮度，加上发射后经 BSDF 散射一次的光，再加上散射两次的光，依此类推。

由于能量守恒，$rho_(upright("hh")) < 1$，因此该级数收敛，并且所有点在所有方向上的反射辐射亮度为

#align(center)[$ L = frac(L_(upright(e)), 1 - rho_(upright("hh"))) . $]

（这个级数称为#emph[诺伊曼级数]。）

在更一般的情形下，这种反复将 LTE 右端代入积分中入射辐射亮度项的过程也很有启发性。#footnote[事实上，这种级数展开与求逆也可以用于一般情形，其中 BSDF 等量被表示为将入射辐射亮度函数映射到出射辐射亮度函数的一般算子。这一方法为将分析学中的高级工具应用于光传输问题奠定了基础。更多信息参见 Arvo 的学位论文（Arvo 1995a）和 Veach 的学位论文（Veach 1997）。]例如，只考虑直接光照，实际上就相当于计算进行一次代入后的结果：

#align(center)[$ L (upright(p) , omega_(upright(o))) = L_(upright(e)) (upright(p) , omega_(upright(o))) + integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(d)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) , $]

其中

#align(center)[$ L_(upright(d)) (upright(p) , omega_(upright(i))) = L_(upright(e)) (t (upright(p) , omega_(upright(i))) , - omega_(upright(i))) $]

进一步的散射则被忽略。

在接下来的几页中，我们将看到如何以这种方式进行逐次代入，然后重新整理结果，从而用一种更自然的形式表示 LTE，以便开发渲染算法。

=== 13.1.3 LTE 的表面形式

式（13.1）所写的 LTE 之所以复杂，一个原因在于场景中几何对象之间的关系隐含在光线追踪函数 $t (upright(p) , omega)$ 中。将这个函数的行为显式地写入被积函数，有助于揭示该方程的结构。为此，我们将式（13.1）改写为对#emph[面积]的积分，而不是对球面上方向的积分。

首先，我们将从一个点 $upright(p)'$ 到另一个点 $upright(p)$ 的出射辐射亮度定义为

#align(center)[$ L (upright(p)' → upright(p)) = L (upright(p)' , omega) $]

如果 $upright(p)'$ 和 $upright(p)$ 彼此可见，且 $omega = hat(upright(p) - upright(p)')$。我们还可以将 $upright(p)'$ 处的 BSDF 写为

#align(center)[$ f (upright(p)'' → upright(p)' → upright(p)) = f (upright(p)' , omega_(upright(o)) , omega_(upright(i))) , $]

其中 $omega_(upright(i)) = hat(upright(p)'' - upright(p)')$ 和 $omega_(upright(o)) = hat(upright(p) - upright(p)')$（图 13.2）。这有时称为 BSDF 的#emph[三点形式]。

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f02.svg", width: 257.0pt)
  ],
  caption: [图 13.2：光传输方程的三点形式将积分域从球面上的方向转换为场景中表面上的点。这是推导光传输方程路径积分形式的关键变换。],
  numbering: none,
  gap: 8pt,
)

不过，仅以这种方式改写 LTE 中的各项还不够。为了将 LTE 从方向积分转换为表面积积分，我们还需要乘以联系立体角与面积的雅可比因子。回顾一下，这个因子是 $abs(cos theta') / r^(2)$。

我们将这个变量替换项、LTE 中原有的 $abs(cos theta)$ 项，以及二值可见性函数 $V$（如果两个点彼此可见则为 $V = 1$，否则为 $V = 0$）合并为一个几何耦合项 $G (upright(p) ↔ upright(p)')$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ G (upright(p) ↔ upright(p)') = V (upright(p) ↔ upright(p)') frac(abs(cos theta) abs(cos theta'), ∥ upright(p) - upright(p)' ∥) . $, text(size: 8.5pt)[( 13.2 )])

将这些量代入光传输方程并转换为面积分，就得到 LTE 的三点形式，

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, L (upright(p)' → upright(p)) = L_(upright(e)) (upright(p)' → upright(p)) + integral_(A) f (upright(p)'' → upright(p)' → upright(p)) L (upright(p)'' → upright(p)') G (upright(p)'' ↔ upright(p)'), upright(d) A (upright(p)'') ,; , ) $, text(size: 8.5pt)[( 13.3 )])

其中 $A$ 表示场景中的所有表面。

尽管式（13.1）和式（13.3）是等价的，但它们代表了研究光传输的两种不同思路。若用蒙特卡洛方法计算式（13.1），我们会从球面上方向的某个分布中采样方向，并投射光线来计算被积函数。然而，对于式（13.3），我们会按照表面积上的某个分布对表面点进行采样，并计算这些点之间的耦合以求出被积函数，同时通过追踪光线来计算可见性项 $V (upright(p) ↔ upright(p)')$。

=== 13.1.4 对路径积分

借助式（13.3）的面积分形式，我们可以推导出 LTE 的一种更灵活的形式，即光传输的#emph[路径积分]形式。它将辐射亮度表示为对路径的积分，而这些路径本身是高维#emph[路径空间]中的点。使用路径空间的主要动机之一是，它把测量值显式地表示为对路径的积分，而不是采用由能量平衡方程（13.1）得到的、难以处理的递归定义。

这种显式形式使寻找路径的方式具有很大的自由度——从本质上说，几乎任何随机选择路径的技术都可以转化为一种可行的渲染算法，只要样本数量足够，它就能计算出正确结果。LTE 的这种形式为双向光传输算法奠定了基础。

要从面积积分转换为涉及不同长度光线路径的路径积分之和，我们可以从展开三点光传输方程开始，反复将方程的右侧代入积分内的 $L (upright(p)'' → upright(p)')$ 项。以下是从点 $upright(p)_(1)$ 到点 $upright(p)_(0)$ 的入射辐射亮度展开式的前几项，其中 $upright(p)_(1)$ 是沿从 $upright(p)_(0)$ 出发、方向为 $upright(p)_(1) - upright(p)_(0)$ 的光线在表面上遇到的第一个点：

#align(center)[$ mat(delim: #none, align: #left, L (upright(p)_(1) → upright(p)_(0)), = L_(upright(e)) (upright(p)_(1) → upright(p)_(0)); , + integral_(A) L_(upright(e)) (upright(p)_(2) → upright(p)_(1)) f (upright(p)_(2) → upright(p)_(1) → upright(p)_(0)) G (upright(p)_(2) ↔ upright(p)_(1)) upright(d) A (upright(p)_(2)); , + integral_(A) integral_(A) L_(upright(e)) (upright(p)_(3) → upright(p)_(2)) f (upright(p)_(3) → upright(p)_(2) → upright(p)_(1)) G (upright(p)_(3) ↔ upright(p)_(2)); , × f (upright(p)_(2) → upright(p)_(1) → upright(p)_(0)) G (upright(p)_(2) ↔ upright(p)_(1)) upright(d) A (upright(p)_(3)) upright(d) A (upright(p)_(2)) + ⋯) $]

该方程右侧的每一项都代表一条长度递增的路径。例如，第三项如图 13.3 所示。这条路径有四个顶点，由三段线段连接。所有此类长度为四的路径（即一个顶点在相机处，两个顶点在场景中表面上的点处，一个顶点在光源上）的总贡献由这一项给出。这里，路径的前两个顶点 $upright(p)_(0)$ 和 $upright(p)_(1)$ 由相机光线起点和相机光线求交点预先确定，但 $upright(p)_(2)$ 和 $upright(p)_(3)$ 可以在场景中表面上的所有点上变化。对所有这样的 $upright(p)_(2)$ 和 $upright(p)_(3)$ 的积分给出了长度为四的路径对到达相机的辐射亮度的总贡献。

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f03.png", width: 455.0pt)
  ],
  caption: [图 13.3：由光传输方程给出的对场景中表面上所有点 $upright(p)_(2)$ 和 $upright(p)_(3)$ 的积分，给出了两次弹射路径对沿 $upright(p)_(0)$ 方向离开 $upright(p)_(1)$ 的辐射亮度的总贡献。被积函数中乘积的各分量如下所示：光源发射的辐射亮度 $L_(upright(e))$；顶点之间的几何项 $G$；以及 BSDF 的散射项 $f$。],
  numbering: none,
  gap: 8pt,
)

这个无穷级数可以紧凑地写为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L (upright(p)_(1) → upright(p)_(0)) = sum_(n = 1)^(∞) P (overline(upright(p))_(n)) . $, text(size: 8.5pt)[( 13.4 )])

$P (overline(upright(p))_(n))$ 给出了沿具有 $n + 1$ 个顶点的路径 $overline(upright(p))_(n)$ 散射的辐射亮度大小，

#align(center)[$ overline(upright(p))_(n) = upright(p)_(0) , upright(p)_(1) , … , upright(p)_(n) , $]

其中 $upright(p)_(0)$ 位于胶片平面或前透镜元件上，$upright(p)_(n)$ 位于光源上，且

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, P (overline(upright(p))_(n)), = underbrace(integral_(A) integral_(A) ⋯ integral_(A), n - 1) L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)); , × (product_(i = 1)^(n - 1) f (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) G (upright(p)_(i + 1) ↔ upright(p)_(i))) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)) .) $, text(size: 8.5pt)[( 13.5 )])

在继续之前，我们将定义一个额外的术语，它对后续讨论很有帮助。路径的 BSDF 项与几何项的乘积称为路径的#emph[吞吐量]（throughput）；它描述了从光源出发、经过其间所有顶点的散射后到达相机的辐射亮度比例。我们将其记为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T (overline(upright(p))_(n)) = product_(i = 1)^(n - 1) f (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) G (upright(p)_(i + 1) ↔ upright(p)_(i)) , $, text(size: 8.5pt)[( 13.6 )])

因此

#align(center)[$ P (overline(upright(p))_(n)) = underbrace(integral_(A) integral_(A) ⋯ integral_(A), n - 1) L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)) T (overline(upright(p))_(n)) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)) . $]

给定方程 (13.4) 和特定长度 $n$，要计算由长度为 $n$ 的路径引起的到达 $upright(p)_(0)$ 的辐射亮度的蒙特卡洛估计，我们只需以适当的采样密度 $overline(upright(p))_(n) ∼ p$ 采样一组顶点来生成一条路径，然后使用这些顶点计算 $P (overline(upright(p))_(n))$ 的估计值：

#align(center)[$ L (upright(p)_(1) → upright(p)_(0)) ≈ sum_(n = 1)^(∞) frac(P (overline(upright(p))_(n)), p (overline(upright(p))_(n))) . $]

至于这些顶点是从相机出发生成路径、从光源出发、从两端同时出发，还是从中间某点出发，只是影响路径概率 $p (overline(upright(p))_(n))$ 如何计算的细节。在本章及后续章节中，我们将看到这一表述如何引出实用的光传输算法。

=== 13.1.5 被积函数中的 Delta 分布

$P (overline(upright(p))_(i))$ 项中可能存在 delta 函数，其原因不仅在于某些类型的光源（例如点光源和方向光），还在于由 delta 分布描述的 BSDF 分量。如果存在这些分布，光传输算法就需要显式地处理它们。例如，从表面上一点随机选择一个出射方向，使其恰好与点光源相交是不可能的；相反，如果我们想要包含点光源的贡献，就必须显式地选择从该点到光源的唯一方向。（对具有 delta 分量的 BSDF 进行采样时也是如此。）虽然处理这种情况给积分器带来了一些额外的复杂性，但这通常是受欢迎的，因为它降低了待求积分的维数，把其中一部分变成了简单的求和。

例如，考虑场景中位于点 $upright(p)_(upright("light"))$ 处、由 delta 分布描述的单个点光源的直接光照项 $P (overline(upright(p))_(2))$：

#align(center)[$ mat(delim: #none, align: #left, P (overline(upright(p))_(2)), = integral_(A) L_(upright(e)) (upright(p)_(2) → upright(p)_(1)) f (upright(p)_(2) → upright(p)_(1) → upright(p)_(0)) G (upright(p)_(2) ↔ upright(p)_(1)) upright(d) A (upright(p)_(2)); , = frac(delta (upright(p)_(upright("light")) - upright(p)_(2)) L_(upright(e)) (upright(p)_(upright("light")) → upright(p)_(1)), p (upright(p)_(upright("light")))) f (upright(p)_(2) → upright(p)_(1) → upright(p)_(0)) G (upright(p)_(2) ↔ upright(p)_(1)) .) $]

换言之，$upright(p)_(2)$ 必须是光源在场景中的位置；分子中的 delta 分布由于 $p (upright(p)_(upright("light")))$ 中隐含的 delta 分布而相互抵消（回忆 12.1 节中关于采样 Dirac delta 分布的讨论），剩下的项可以直接求值，无需蒙特卡洛。对于路径吞吐量 $T (overline(upright(p))_(n))$ 中含 delta 分布的 BSDF，也有类似的情况；每一个这样的分布都会从待计算的估计中消去一个面积积分。

=== 13.1.6 被积函数的划分

许多渲染算法在某些特定条件下特别擅长求解光传输方程，但在其他条件下却不能很好地工作（甚至完全失效）。例如，Whitted 最初的光线追踪算法只能处理来自 delta 分布 BSDF 的镜面反射，而忽略了来自漫反射和光泽 BSDF 的多次散射光。

由于我们希望推导出能够考虑所有可能散射模式、既不忽略任何贡献也不重复计算其他贡献的正确光传输算法，因此必须注意特定的求解方法究竟考虑了光传输方程的哪些部分。处理这个问题的一个好方法是以各种方式对光传输方程进行划分。例如，我们可以将路径求和展开为

#align(center)[$ L (upright(p)_(1) → upright(p)_(0)) = P (overline(upright(p))_(1)) + P (overline(upright(p))_(2)) + sum_(i = 3)^(∞) P (overline(upright(p))_(i)) , $]

其中第一项通过计算 $upright(p)_(1)$ 处的发射辐射亮度即可轻松求值，第二项用精确的直接光照求解技术处理，而求和中的其余项则用更快但精度较低的方法处理。如果对于所渲染的场景，这些额外项对总反射辐射亮度的贡献相对较小，那么这可能是一种合理的方法。唯一的细节是，必须注意让处理 $P (overline(upright(p))_(3))$ 及更长的算法忽略 $P (overline(upright(p))_(1))$ 和 $P (overline(upright(p))_(2))$（其他项的处理也类似）。

对单个 $P (overline(upright(p))_(n))$ 项进行划分也很有用。例如，我们可能想把发射项拆分为来自小光源的发射 $L_(upright(e) , upright(s))$ 和来自大光源的发射 $L_(upright(e) , upright(l))$，从而得到两个需要分别估计的积分：

#align(center)[$ mat(delim: #none, align: #left, P (overline(upright(p))_(n)), = integral_(A^(n - 1)) (L_(upright(e) , upright(s)) (upright(p)_(n) → upright(p)_(n - 1)) + L_(upright(e) , upright(l)) (upright(p)_(n) → upright(p)_(n - 1))) T (overline(upright(p))_(n)) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)); , = integral_(A^(n - 1)) L_(upright(e) , upright(s)) (upright(p)_(n) → upright(p)_(n - 1)) T (overline(upright(p))_(n)) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)); , + integral_(A^(n - 1)) L_(upright(e) , upright(l)) (upright(p)_(n) → upright(p)_(n - 1)) T (overline(upright(p))_(n)) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)) .) $]

这两个积分可以独立求值，可能使用完全不同的算法或不同数量的采样，并以能很好地处理各自不同条件的方式来选择。只要对 $L_(upright(e) , upright(s))$ 积分的估计忽略来自大光源的任何发射，对 $L_(upright(e) , upright(l))$ 积分的估计忽略来自小光源的发射，并且所有光源都被归类为“大”或“小”，最终就能计算出正确的结果。

最后，BSDF 项也可以进行划分（事实上，这正是 9.1.2 节引入以 #raw("BxDFFlags") 值对 BSDF 进行分类的原因）。例如，如果 $f_(upright(Delta))$ 表示由 delta 分布描述的 BSDF 分量，$f_(¬ upright(Delta))$ 表示其余分量，

#align(center)[$ mat(delim: #none, align: #left, P (overline(upright(p))_(n)) =, integral_(A^(n - 1)) L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)); , × product_(i = 1)^(n - 1) (f_(upright(Delta)) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) + f_(¬ upright(Delta)) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1))); , × G (upright(p)_(i + 1) ↔ upright(p)_(i)) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)) .) $]

注意，由于乘积中有 $n - 1$ 个 BSDF 项，因此必须小心，不要只统计仅含 $f_(upright(Delta))$ 分量或仅含 $f_(¬ upright(Delta))$ 分量的项；如果使用这样的划分方案，所有混合项（如 $f_(upright(Delta)) f_(¬ upright(Delta)) f_(¬ upright(Delta))$）也必须被考虑在内。

== 13.2 路径追踪

现在我们已经推导出了光传输方程的路径积分形式，接下来将说明如何用它推导#emph[路径追踪]光传输算法，并介绍一个路径追踪积分器。图 13.4 对比了使用路径追踪积分器、以不同每像素采样数渲染同一场景所得的图像。一般而言，要获得高质量结果，每像素可能需要数百甚至数千个样本。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__kroken-8192spp.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 每像素 8192 个样本])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__kroken-8spp.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 每像素 8 个样本])),
)
  ],
  caption: [图 13.4：使用路径追踪渲染的 #emph[Kroken] 场景。(a) 使用路径追踪渲染，每像素 8192 个样本。(b) 每像素仅使用 8 个样本渲染，呈现出方差所特有的颗粒状噪声。尽管第二幅图看起来更暗，但两幅图的平均像素值实际上相同；第二幅图中某些像素的数值非常大，无法在印刷品中显示。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

路径追踪是图形学中第一个通用的无偏蒙特卡洛光传输算法。Kajiya（1986）在首次描述光传输方程的同一篇论文中提出了这一算法。路径追踪从相机出发，逐步生成一系列散射事件组成的路径，直至场景中的光源。

尽管直接从基本光传输方程推导路径追踪稍微容易一些，但我们将改从路径积分形式入手。这有助于理解路径积分方程，也使后续推广到双向路径采样算法时更容易理解。

=== 13.2.1 概述

给定 LTE 的路径积分形式，我们希望估计相机光线与场景的交点 $upright(p)_(1)$ 处的出射辐射亮度，

#align(center)[$ L (upright(p)_(1) → upright(p)_(0)) = sum_(i = 1)^(∞) P (overline(upright(p))_(i)) , $]

对于一条从 $upright(p)_(0)$ 出发、首先在 $upright(p)_(1)$ 处与场景相交的光线。为了计算这一估计量，我们必须解决两个问题：

+ 如何用有限的计算量估计无穷多个 $P (overline(upright(p))_(i))$ 项之和的值？

+ 给定一个特定的 $P (overline(upright(p))_(i))$ 项，如何生成一条或多条路径 $overline(upright(p))$，以便计算其多维积分的蒙特卡洛估计？



对于路径追踪，我们可以利用这样一个事实：在物理上有效的场景中，从总体上看，顶点较多的路径比顶点较少的路径散射的光更少（对任意特定的一对路径而言，这一点不一定成立）。这是 BSDF 能量守恒的自然结果。因此，我们总是估计前几项 $P (overline(upright(p))_(i))$，随后开始应用俄罗斯轮盘赌，在不引入偏差的情况下于有限项之后停止采样。（回顾第 2.2.4 节，其中介绍了如何用俄罗斯轮盘赌按概率停止计算求和中的各项，只要对未被跳过的各项进行适当的重新加权即可。）例如，如果我们总是计算 $P (overline(upright(p))_(1))$、$P (overline(upright(p))_(2))$ 和 $P (overline(upright(p))_(3))$ 的估计值，但以概率 $q$ 停止而不计算更多项，那么该和的一个无偏估计为

#align(center)[$ P (overline(upright(p))_(1)) + P (overline(upright(p))_(2)) + P (overline(upright(p))_(3)) + frac(1, 1 - q) sum_(i = 4)^(∞) P (overline(upright(p))_(i)) . $]

以这种方式使用俄罗斯轮盘赌并没有解决必须计算无穷级数的问题，只是把这个问题稍微推后了一些。

如果我们将这一思路再推进一步，改为在计算每一项时都以概率 $q_(i)$ 随机考虑终止对该和的求值，

#align(center)[$ frac(1, 1 - q_(1)) (P (overline(upright(p))_(1)) + frac(1, 1 - q_(2)) (P (overline(upright(p))_(2)) + frac(1, 1 - q_(3)) (P (overline(upright(p))_(3)) + ⋯ ,))) $]

那么最终一定会停止继续计算这个和。然而，由于对于 $i$ 的任何特定取值，计算 $P (overline(upright(p))_(i))$ 这一项的概率都大于零，而且一旦计算该项就会赋予它适当的权重，因此最终结果仍是该和的无偏估计。

=== 13.2.2 路径采样

有了这种只计算无穷和中有限项的方法，我们还需要一种估计特定项 $P (overline(upright(p))_(i))$ 的贡献的方法。我们需要 $i + 1$ 个顶点来确定路径，其中最后一个顶点 $upright(p)_(i)$ 位于光源上，第一个顶点 $upright(p)_(0)$ 是相机胶片或镜头上的一个点（图 13.5）。从 $P (overline(upright(p))_(i))$ 的形式来看，它是在场景中各物体表面积上的多重积分，因此最自然的做法是按照场景中物体的表面积对顶点 $upright(p)_(i)$ 进行采样，使场景表面上的所有点都以相同概率被采样。（出于稍后将要说明的原因，本章的积分器实现实际上并未采用这种方法，但这种采样技术有可能提高基本实现的效率，并有助于阐明路径积分形式 LTE 的含义。）

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f05.png", width: 455.0pt)
  ],
  caption: [图 13.5：一条包含 $i + 1$ 个顶点的路径 $overline(upright(p))_(i)$，从位于 $upright(p)$ 的相机出发，依次与场景表面上的若干位置相交，最终到达光源上的点 $upright(p)_(i)$。在从 $upright(p)_(1)$ 到 $upright(p)_(i - 1)$ 的每个路径顶点处，都按照 BSDF 发生散射，因此该路径对相机处辐射亮度的估计等于路径吞吐量 $T (overline(upright(p))_(i))$ 与光源发射辐射亮度的乘积，再除以路径采样权重。],
  numbering: none,
  gap: 8pt,
)

采用这种采样方法时，我们可以在场景中的 $n$ 个物体上定义一个离散概率。如果每个物体的表面积为 $A_(i)$，那么在第 $i$ 个物体表面上采样路径顶点的概率应为

#align(center)[$ p_(i) = frac(A_(i), sum_(j) A_(j)) . $]

然后，给定一种以均匀概率在第 $i$ 个物体上采样点的方法，在物体 $i$ 上采样任意特定点的概率密度函数（PDF）为 $1 / A_(i)$。因此，采样该点的总体概率密度为

#align(center)[$ frac(A_(i), sum_(j) A_(j)) frac(1, A_(i)) , $]

并且所有样本 $upright(p)_(i)$ 都具有相同的 PDF 值：

#align(center)[$ p_(A) (upright(p)_(i)) = frac(1, sum_(j) A_(j)) . $]

它们具有相同的权重，这令人安心，因为我们的本意就是以相同概率从场景表面的所有点中进行选择。

给定以这种方式采样得到的顶点集合 $upright(p)_(0) , upright(p)_(1) , … , upright(p)_(i - 1)$，随后可以在场景中的光源上采样最后一个顶点 $upright(p)_(i)$，并以相同方式定义其 PDF。尽管我们可以使用与采样路径顶点相同的技术在光源上采样点，但这通常会导致很高的方差，因为对于所有 $upright(p)_(i)$ 不在发射体表面上的路径，其值都为零。期望值仍会是该积分的正确值，但收敛会极其缓慢。更好的方法是仅在发光物体的表面上进行采样，并相应地更新概率。给定一条完整路径后，我们就拥有了计算 $P (overline(upright(p))_(i))$ 的估计值所需的全部信息；剩下的只需计算其中每一项。

在这种通用方法下，我们可以更灵活地设置采样概率。例如，如果我们知道来自少数几个物体的间接光照贡献了场景中的大部分光照，就可以提高在这些物体上生成路径顶点 $upright(p)_(i)$ 的概率，并相应地更新样本权重。

然而，以这种方式采样路径存在两个相互关联的问题。第一个问题可能导致高方差，而第二个问题则可能导致错误结果。第一个问题是，如果路径中相邻顶点之间互不可见，那么许多路径都不会产生贡献。考虑在一个复杂的建筑模型中应用这种面积采样方法：路径中的相邻顶点之间几乎总会隔着一两堵墙，因此这些路径没有贡献，从而导致估计量产生高方差。

第二个问题是，如果被积函数中含有 δ 函数（例如点光源或完全镜面 BSDF），那么这种采样技术永远无法选出使 δ 分布非零的路径顶点。即使不存在 δ 分布，随着 BSDF 变得越来越光滑，几乎所有路径的贡献也会很低，因为 $f (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1))$ 中的点会使 BSDF 的值很小或为零，于是我们同样会遭遇高方差。

=== 13.2.3 增量式路径构建

一种能够同时解决这两个问题的方法是增量式地构建路径，从相机处的顶点 $upright(p)_(0)$ 开始。在每个顶点处，对 BSDF 进行采样以生成一个新方向；随后从 $upright(p)_(i)$ 沿采样方向追踪一条光线，并找到最近的交点，由此确定下一个顶点 $upright(p)_(i + 1)$。实际上，我们是在通过一系列选择来寻找局部贡献较大的方向，从而找到一条总体贡献较大的路径。虽然可以设想某些情况下这种方法可能效果不佳，但总体而言它是一个很好的策略。

由于这种方法通过按立体角采样 BSDF 来构建路径，而路径积分 LTE 是对场景中表面积的积分，因此我们需要进行修正，将按立体角定义的概率密度 $p_(omega)$ 转换为按面积定义的密度 $p_(A)$（第 4.2 节）。如果 $omega_(i - 1)$ 是在 $upright(p)_(i - 1)$ 处采样得到的归一化方向，则它为：

#align(center)[$ p_(A) (upright(p)_(i)) = p_(omega) (omega_(i - 1)) frac(abs(cos theta_(i)), ‖ upright(p)_(i - 1) - upright(p)_(i) ‖^(2)) . $]

这一修正使相应几何函数 $G (upright(p)_(i + 1) ↔ upright(p)_(i))$ 的所有因子都从 $P (overline(upright(p))_(i))$ 中相互抵消，只留下 $cos theta_(i + 1)$ 项。此外，我们已经知道 $upright(p)_(i - 1)$ 和 $upright(p)_(i)$ 必定相互可见，因为我们是追踪一条光线来找到 $upright(p)_(i)$ 的，所以可见性项显然等于 1。另一种理解方式是，光线追踪提供了一种对 $G$ 的可见性分量进行重要性采样的操作。

在路径追踪中，路径的最后一个顶点位于光源表面上，需要对它进行特殊处理。它不再通过增量方式采样，而是从一个仅定义在光源表面上的分布中采样。（以这种方式采样最后一个顶点通常称为#emph[下一事件估计]（NEE），该名称源自一种同名的蒙特卡洛技术。）目前我们先假设发光体上存在这样一个采样分布 $p_(upright(e))$，不过在第 13.4 节中，我们将看到可以利用多重重要性采样构造出更有效的估计量。

采用这种方法时，一条路径的蒙特卡洛估计值为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, P (overline(upright(p))_(i)) ≈, frac(L_(upright(e)) (upright(p)_(i) → upright(p)_(i - 1)) f (upright(p)_(i) → upright(p)_(i - 1) → upright(p)_(i - 2)) G (upright(p)_(i) ↔ upright(p)_(i - 1)), p_(upright(e)) (upright(p)_(i))); , × (product_(j = 1)^(i - 2) frac(f (upright(p)_(j + 1) → upright(p)_(j) → upright(p)_(j - 1)) abs(cos theta_(j)), p_(omega) (omega_(j)))) .) $, text(size: 8.5pt)[( 13.7 )])

由于这种采样方案在构造长度为 $i$ 的路径时复用了长度为 $i - 1$ 的路径中的顶点（发光体上的顶点除外），因此它确实会在各个 $P (overline(upright(p))_(i))$ 项之间引入相关性。不过，这不会影响蒙特卡洛估计量的无偏性。在实践中，与为了使各个 $P (overline(upright(p))_(i))$ 项相互独立而必须追踪更多光线相比，追踪更少光线所带来的效率提升足以弥补这种相关性，而且绰绰有余。

==== 与 RandomWalkIntegrator 的关系

至此，路径追踪基础的推导已经完成，现在可以更正式地理解第 1 章中 #raw("RandomWalkIntegrator") 的实现了：在每个路径顶点处，分布 $p_(omega)$ 都采用均匀球面采样，因此需要除以 $1 / (4 pi)$，它对应于均匀球面概率密度函数。式 (13.7) 中括号内的因子实际上是通过递归调用 #raw("RandomWalkIntegrator::LiRandomWalk()")，将各个 #raw("beta") 值相乘来计算的。只要随机采样的路径命中了具有非零 $L_(upright(e))$ 的表面，发光表面就会对辐射亮度估计产生贡献；由于方向是按立体角采样的，式 (13.7) 中的 $p_(upright(e)) (upright(p)_(i))$ 因子并不是针对发光几何体的，而是均匀方向概率 $p_(omega)$。随后，由于变量从面积积分转换为立体角积分，$G$ 因子中的大部分都会相互抵消。

== 13.3 一个简单的路径追踪器

式 (13.7) 中的路径追踪估计量使我们能够将第 9 章和第 12 章分别定义的 BSDF 采样技术与光源采样技术应用到渲染中。如图 13.6 所示，比 #raw("RandomWalkIntegrator") 中的均匀采样更有效的重要性采样方法可以显著降低误差。尽管在相同样本数下，#raw("SimplePathIntegrator") 渲染一幅图像所需的时间更长，但增加的时间主要是因为路径常常会因 #raw("RandomWalkIntegrator") 而提前终止；由于它在交点处对整个球面上的出射方向进行均匀采样，因此有一半的采样方向会在非透射表面处导致路径终止。#raw("SimplePathIntegrator") 带来的蒙特卡洛效率总体提升为 $12.8 ×$。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__watercolor-path-compare-randomwalk-image.jpg", width: 100%)), align(center, text(size: 8pt)[(a) RandomWalkIntegrator])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__watercolor-path-compare-simplepath-image.jpg", width: 100%)), align(center, text(size: 8pt)[(b) SimplePathIntegrator])),
)
  ],
  caption: [图 13.6：#raw("RandomWalkIntegrator") 与 #raw("SimplePathIntegrator") 的对比。(a) 使用 #raw("RandomWalkIntegrator") 以每像素 64 个样本渲染的场景。(b) 使用 #raw("SimplePathIntegrator") 以每像素 64 个样本渲染的场景。得益于更有效的 BSDF 和光源采样技术，#raw("SimplePathIntegrator") 生成的图像在视觉上有明显改善。这里，均方误差（MSE）降低为原来的 1/101。尽管渲染时间延长了 $7.8 ×$，蒙特卡洛效率的总体提升仍然达到 $12.8 ×$。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

该积分器名称中的“简单”并非虚名：稍后将介绍的 #raw("PathIntegrator") 增加了许多额外的采样改进，因此如果渲染效率很重要，应优先使用 #raw("SimplePathIntegrator")。不过，这个积分器的用途并不限于教学；它同样适合用于调试和验证采样算法的实现。例如，可以将它配置为使用 BSDF 的采样方法，或者使用均匀方向采样；在样本数足够多的情况下，两种方法应当收敛到相同的结果（假设 BSDF 不是完全镜面的）。如果它们没有收敛到相同结果，那么错误很可能出在 BSDF 采样代码中。光源采样技术也可以用类似方式进行测试。

```
<<SimplePathIntegrator Definition>>=
class SimplePathIntegrator : public RayIntegrator {
  public:
    <<SimplePathIntegrator Public Methods>>
  private:
    <<SimplePathIntegrator Private Members>>
};
```

构造函数根据传入的参数设置以下成员变量，因此这里不再列出。与 #raw("RandomWalkIntegrator") 类似，#raw("maxDepth") 会限制最大路径长度。#footnote[“深度”一词有些名不副实，因为该积分器构建路径的方式是迭代式的，而不是像 #raw("RandomWalkIntegrator") 那样采用递归方式。尽管如此，在这里以及后续的积分器中，我们仍将继续用这种方式描述路径长度。]

#raw("sampleLights") 成员变量决定是使用光源的 #raw("SampleLi()") 方法来采样直接光照，还是仅通过光线随机命中发射表面来获得光照，后者是 #raw("RandomWalkIntegrator") 中采用的方式。类似地，#raw("sampleBSDF") 决定是使用 BSDF 的 #raw("Sample_f()") 方法来采样方向，还是使用均匀方向采样。两者默认均为 #raw("true")。采样光源时总是使用 #raw("UniformLightSampler")；这也是本积分器为了简洁性和更低的出错概率而牺牲效率的一个例子。

```
<<SimplePathIntegrator Private Members>>=
int maxDepth;
bool sampleLights, sampleBSDF;
UniformLightSampler lightSampler;
```

作为一个 #raw("RayIntegrator")，本积分器提供了一个 #raw("Li()") 方法，返回沿给定光线的辐射亮度估计值。它不支持在首个交点处初始化 #raw("VisibleSurface")，因此相应的参数会被忽略。

```
<<SimplePathIntegrator Method Definitions>>=
SampledSpectrum SimplePathIntegrator::Li(RayDifferential ray,
        SampledWavelengths &lambda, Sampler sampler,
        ScratchBuffer &scratchBuffer, VisibleSurface *) const {
    <<Estimate radiance along ray using simple path tracing>>
}
```

若干变量记录了路径的当前状态。#raw("L") 是当前估计的散射辐射亮度，即 $sum P (overline(upright(p))_(i))$ 的累计总和；#raw("ray") 在每次表面求交后更新为下一条要追踪的光线。#raw("specularBounce") 记录上一次采样的出射路径方向是否由镜面反射产生；稍后会解释为何需要跟踪这一信息。

#raw("beta") 变量保存#emph[路径吞吐量权重]（path throughput weight），其定义为吞吐量函数 $T (overline(upright(p))_(i - 1))$ 的各因子——即到目前为止生成的各顶点处的 BSDF 值与余弦项的乘积，再除以它们各自的采样概率密度函数：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ beta = product_(j = 1)^(i - 2) frac(f (upright(p)_(j + 1) → upright(p)_(j) → upright(p)_(j - 1)) abs(cos theta_(j)), p_(omega) (omega_(j))) . $, text(size: 8.5pt)[( 13.8 )])

因此，#raw("beta") 与路径末端顶点处直接光照的散射光之积即为该路径的贡献。（这个量在接下来几章中会反复出现，我们将始终把它称为 #raw("beta")。）由于较早路径顶点的影响已按这种方式聚合，因此无需存储路径所有顶点的位置和 BSDF——只需保存最后一个即可。

```
<<Estimate radiance along ray using simple path tracing>>=
SampledSpectrum L(0.f), beta(1.f);
bool specularBounce = true;
int depth = 0;
while (beta) {
    <<Find next SimplePathIntegrator vertex and accumulate contribution>>
}
return L;
```

#raw("while") 循环的每次迭代处理路径的又一段，对应 $P (overline(upright(p))_(i))$ 求和式中的一项。

```
<<Find next SimplePathIntegrator vertex and accumulate contribution>>=
<<Intersect ray with scene>>
<<Account for infinite lights if ray has no intersection>>
<<Account for emissive surface if light was not sampled>>
<<End path if maximum depth reached>>
<<Get BSDF and skip over medium boundaries>>
<<Sample direct illumination if sampleLights is true>>
<<Sample outgoing direction at intersection to continue path>>
```

第一步是求当前段的光线与场景几何体的交点。

```
<<Intersect ray with scene>>=
pstd::optional<ShapeIntersection> si = Intersect(ray);
```

如果没有交点，光线路径就此终止。然而，在返回累计的路径辐射亮度估计之前，某些情况下需要将来自无穷远光源的辐射亮度加入路径的辐射亮度估计中，其贡献按累计的 #raw("beta") 因子缩放。

若 #raw("sampleLights") 为 false，则只有当光线恰好命中发射体时才会发现发射，此时必须把无穷远面积光的贡献加到未命中任何几何体的光线上。若为 true，则积分器会调用 #raw("Light") 的 #raw("SampleLi()") 方法来估计每个路径顶点处的直接光照。在这种情况下，无穷远光源已被计入，除非上一个顶点处是镜面 BSDF。此时 #raw("SampleLi()") 没有用处，因为只有镜面方向会散射光。因此，#raw("specularBounce") 记录上一个 BSDF 是否为完美镜面，若是，则无穷远面积光终究必须在此处计入。

```
<<Account for infinite lights if ray has no intersection>>=
if (!si) {
    if (!sampleLights || specularBounce)
        for (const auto &light : infiniteLights)
            L += beta * light.Le(ray, lambda);
    break;
}
```

如果光线命中了发射表面，则由类似的逻辑决定是否将其发射加入路径的辐射亮度估计。

```
<<Account for emissive surface if light was not sampled>>=
SurfaceInteraction &isect = si->intr;
if (!sampleLights || specularBounce)
    L += beta * isect.Le(-ray.d, lambda);
```

下一步是求交点处的 BSDF。当 #raw("SurfaceInteraction") 的 #raw("GetBSDF()") 方法返回一个未设置的 #raw("BSDF") 时，会出现一种特殊情况。此时当前表面对光不应有任何影响。#raw("pbrt") 使用这类表面来表示参与介质之间的过渡，其边界本身在光学上是不活跃的（即两侧折射率相同）。由于 #raw("SimplePathIntegrator") 忽略介质，它会直接跳过这类表面，而不在 #raw("depth") 计数器中将其计为散射事件。

```
<<Get BSDF and skip over medium boundaries>>=
BSDF bsdf = isect.GetBSDF(ray, lambda, camera, scratchBuffer, sampler);
if (!bsdf) {
    isect.SkipIntersection(&ray, si->tHit);
    continue;
}
```

否则，我们得到了一个有效的表面交点，可以继续递增 #raw("depth")。若路径已达到最大深度，则将其终止。

```
<<End path if maximum depth reached>>=
if (depth++ == maxDepth)
    break;
```

如果执行显式光源采样，第一步是使用 #raw("UniformLightSampler") 选择单个光源。（回顾 12.6 节，在合适的加权下，只采样场景光源之一仍能得到所有光源效果的有效估计。）

```
<<Sample direct illumination if sampleLights is true>>=
Vector3f wo = -ray.d;
if (sampleLights) {
    pstd::optional<SampledLight> sampledLight =
        lightSampler.Sample(sampler.Get1D());
    if (sampledLight) {
        <<Sample point on sampledLight to estimate direct illumination>>
    }
}
```

选定光源后，调用 #raw("SampleLi()") 在光源上生成一个采样点。若该光源采样有效，则执行直接光照计算。

```
<<Sample point on sampledLight to estimate direct illumination>>=
Point2f uLight = sampler.Get2D();
pstd::optional<LightLiSample> ls =
    sampledLight->light.SampleLi(isect, uLight, lambda);
if (ls && ls->L && ls->pdf > 0) {
    <<Evaluate BSDF for light and possibly add scattered radiance>>
}
```

回到式 (13.7) 中的路径追踪估计量，#raw("beta") 中保存着路径吞吐量权重，对应于该式括号中的项。调用 #raw("SampleLi()") 在光源上生成一个采样点。由于光源采样方法返回的采样是相对于立体角而非面积的，因此还需要另一个雅可比修正项，估计量变为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ P (overline(upright(p))_(i)) = frac(L_(upright(e)) (upright(p)_(i) → upright(p)_(i - 1)) f (upright(p)_(i) → upright(p)_(i - 1) → upright(p)_(i - 2)) abs(cos theta_(i)) V (upright(p)_(i) ↔ upright(p)_(i - 1)), p_(l) (omega_(i)) p (l)) beta , $, text(size: 8.5pt)[( 13.9 )])

其中 $p_(l)$ 是所选光源 $l$ 用于采样方向 $omega_(i)$ 的立体角密度，$p (l)$ 是采样光源 $l$ 的离散概率（回顾式 (12.2)）。二者的乘积即为光源采样的完整概率。

在追踪阴影光线以计算可见性因子 $V$ 之前，值得先检查 BSDF 在采样方向上是否为零，若是，则无需进行这一计算开销。

```
<<Evaluate BSDF for light and possibly add scattered radiance>>=
Vector3f wi = ls->wi;
SampledSpectrum f = bsdf.f(wo, wi) * AbsDot(wi, isect.shading.n);
if (f && Unoccluded(isect, ls->pLight))
    L += beta * f * ls->L / (sampledLight->p * ls->pdf);
```

#raw("Unoccluded()") 是 #raw("Integrator") 基类中提供的一个便捷方法。

```
<<Integrator Public Methods>>+=
bool Unoccluded(const Interaction &p0, const Interaction &p1) const {
    return !IntersectP(p0.SpawnRayTo(p1), 1 - ShadowEpsilon);
}
```

为了采样下一个路径顶点，离开表面的光线方向既可以通过调用 #raw("BSDF") 的采样方法获得，也可以通过均匀采样获得，具体取决于 #raw("sampleBSDF") 参数。

```
<<Sample outgoing direction at intersection to continue path>>=
if (sampleBSDF) {
    <<Sample BSDF for new path direction>>
} else {
    <<Uniformly sample sphere or hemisphere to get new path direction>>
}
```

如果使用 BSDF 采样来采样新方向，#raw("Sample_f()") 方法会给出一个方向以及相应的 BSDF 值和 PDF 值。随后即可根据式 (13.8) 更新 #raw("beta")。

```
<<Sample BSDF for new path direction>>=
Float u = sampler.Get1D();
pstd::optional<BSDFSample> bs = bsdf.Sample_f(wo, u, sampler.Get2D());
if (!bs)
    break;
beta *= bs->f * AbsDot(bs->wi, isect.shading.n) / bs->pdf;
specularBounce = bs->IsSpecular();
ray = isect.SpawnRay(bs->wi);
```

否则，代码片段 \<\<Uniformly sample sphere or hemisphere to get new path direction\>\> 会为离开表面的光线均匀采样一个新方向。它比 #raw("RandomWalkIntegrator") 考虑得更为周全：例如，若表面是反射性的但不透射，它会确保采样方向位于光被散射的半球内。我们不会在此包含该片段，因为它需要处理许多此类情况，但其做法并没有太多有趣之处。

== 13.4 更好的路径追踪器

#raw("PathIntegrator") 基于与 #raw("SimplePathIntegrator") 相同的路径追踪方法，但融入了多项改进，包括：

- 直接光照计算通过同时采样 BSDF 和所选光源，并使用多重重要性采样对两个采样进行加权来完成。与仅采样光源相比，这种方法可以显著降低方差。

- 可以使用任意 #raw("LightSampler")，这使得能够采用高效的光源采样算法，例如 #raw("BVHLightSampler") 中实现的算法来选择光源。

- 它在提供了 #raw("VisibleSurface") 时会对其进行初始化，从而向 #raw("Film") 实现（如 #raw("GBufferFilm")）提供首个交点处的几何信息。

- 使用俄罗斯轮盘赌来终止路径，这可以显著提升积分器的效率。

- 可以应用一种称为#emph[路径正则化]（path regularization）的技术，以降低难以采样的路径所带来的方差。



虽然这些改进使其实现更加复杂，但它们也显著提升了效率；两者的对比见图 13.7。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__sanmiguel-simplepath.jpg", width: 100%)), align(center, text(size: 8pt)[(a) SimplePathIntegrator])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__sanmiguel-path.jpg", width: 100%)), align(center, text(size: 8pt)[(b) PathIntegrator])),
)
  ],
  caption: [图 13.7：#raw("SimplePathIntegrator") 与 #raw("PathIntegrator") 的对比。(a) 使用 #raw("SimplePathIntegrator") 渲染，每像素 64 个样本。(b) 使用 #raw("PathIntegrator") 渲染，同样每像素 64 个样本。再次可见，改进底层采样算法能大幅降低误差。不仅 MSE 降低了 $1.97$ 倍，执行时间也快了 $4.44 ×$，整体效率提升了 $8.75 ×$。#emph[（场景由 Guillermo M. Leal Llaguno 提供。）]],
  numbering: none,
  gap: 8pt,
)

这些差异中最重要的一点是直接光照计算的方式。在 #raw("SimplePathIntegrator") 中，以均匀概率选择一个光源，然后由该光源采样一个方向；相应的估计量由式 (13.9) 给出。更一般地，路径贡献估计量可以用任意方向概率分布 $p$ 来表示，即

#align(center)[$ P (overline(upright(p))_(i)) ≈ frac(L_(upright(e)) (upright(p)_(i) → upright(p)_(i - 1)) f (upright(p)_(i) → upright(p)_(i - 1) → upright(p)_(i - 2)) abs(cos theta_(i)) V (upright(p)_(i) ↔ upright(p)_(i - 1)), p (omega_(i))) beta . $]

似乎只使用与 $L_(upright(e))$ 因子相匹配的采样概率密度函数来采样这些方向——正如 #raw("SimplePathIntegrator") 所做的那样——会是一种好策略；毕竟，这样采样到的方向的辐射亮度 $L_(upright(e))$ 可以预期是非零的。如果我们改用 BSDF 的采样分布来抽取样本，可能会选到完全不与光源相交的方向，在付出追踪一条光线以期命中光源的代价之后却找不到任何发射的辐射亮度。

然而，在某些情况下，采样 BSDF 反而可能是更有效的策略。对于非常光滑的表面，BSDF 仅在很小的方向集合上非零。采样光源不太可能找到对表面散射有显著影响的方向，尤其当光源又大又近时更是如此。更糟的是，当这样的光源样本恰好落在 BSDF 波瓣内时，由于分子贡献大而分母 PDF 值小，会得到一个数值很大的估计结果。该估计量的方差很高。

图 13.8 展示了多种情形，其中每种采样方法都远优于另一种。在这个场景中，四个矩形表面从非常光滑（顶部）到非常粗糙（底部），由尺寸递减的球形光源照亮。图 13.8(a) 和 (b) 分别单独展示了 BSDF 采样和光源采样策略。正如示例所示，当 BSDF 在一个远小于采样光源所得方向集合的狭窄方向集合上取较大值时，采样 BSDF 要有效得多。这种情况在左上角低粗糙度表面对大光源的反射中最为明显。另一方面，在相反的情形下——光源很小而 BSDF 波瓣不那么集中时（这种情况在右下角的反射中最为明显）——采样光源会有效得多。

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f08.svg", width: 414.0pt)
  ],
  caption: [图 13.8：四个表面从非常光滑（顶部）到非常粗糙（底部），由尺寸递减的球形光源照亮，并使用不同的采样技术渲染（仿照 Eric Veach 的场景建模）。(a) BSDF 采样，(b) 光源采样，(c) 使用 MIS 将两种技术结合。对于高度镜面的材质和大光源，采样 BSDF 通常更有效，因为光照来自许多方向，但 BSDF 仅在其中少数方向上取值较大（左上角的反射）。反之，对于小光源和粗糙材质（右下角的反射），采样光源更有效。],
  numbering: none,
  gap: 8pt,
)

对每种采样技术各取一个样本并对估计量求平均，收益有限。当其中一种采样策略无效且该策略恰好采样到一个贡献非零的方向时，所得估计量仍然会有很高的方差。

因此，这种情况正是应用多重重要性采样的天然场景——我们拥有多种采样技术，每种有时有效、有时无效。#raw("PathIntegrator") 采用了这种方法，使用一个光源样本 $omega_(upright(l)) ∼ p_(upright(l))$ 和一个 BSDF 样本 $omega_(upright(b)) ∼ p_(upright(b))$，得到估计量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, P (overline(upright(p))_(i)) ≈, w_(upright(l)) (omega_(upright(l))) frac(L_(upright(e)) (upright(p)_(upright(l)) → upright(p)_(i - 1)) f (upright(p)_(upright(l)) → upright(p)_(i - 1) → upright(p)_(i - 2)) abs(cos theta_(upright(l))) V (upright(p)_(upright(l)) ↔ upright(p)_(i - 1)), p_(upright(l)) (omega_(upright(l)))) beta +; , w_(upright(b)) (omega_(upright(b))) frac(L_(upright(e)) (upright(p)_(upright(b)) → upright(p)_(i - 1)) f (upright(p)_(upright(b)) → upright(p)_(i - 1) → upright(p)_(i - 2)) abs(cos theta_(upright(b))) V (upright(p)_(upright(b)) ↔ upright(p)_(i - 1)), p_(upright(b)) (omega_(upright(b)))) beta ,) $, text(size: 8.5pt)[( 13.10 )])

其中与两个采样方向对应的表面交点分别记为 $upright(p)_(upright(l))$ 和 $upright(p)_(upright(b))$，每一项都包含相应的多重重要性采样（MIS）权重 $w_(upright(l))$ 或 $w_(upright(b))$，例如可以用式 (2.14) 的平衡启发式或式 (2.15) 的幂启发式来计算。图 13.8(c) 展示了将这两种采样技术与多重重要性采样相结合的有效性。

有了这些背景，我们就可以开始实现 #raw("PathIntegrator") 了。它是另一个 #raw("RayIntegrator")。

```
<<PathIntegrator Definition>>=
class PathIntegrator : public RayIntegrator {
  public:
    <<PathIntegrator Public Methods>>
  private:
    <<PathIntegrator Private Methods>>
    <<PathIntegrator Private Members>>
};
```

三个成员变量影响 #raw("PathIntegrator") 的运行：最大路径深度；用于采样光源的 #raw("lightSampler")；以及 #raw("regularize")，它控制是否使用路径正则化。

```
<<PathIntegrator Private Members>>=
int maxDepth;
LightSampler lightSampler;
bool regularize;
```

#raw("Li()") 方法的形式与 #raw("SimplePathIntegrator::Li()") 类似。

```
<<PathIntegrator Method Definitions>>=
SampledSpectrum PathIntegrator::Li(RayDifferential ray,
        SampledWavelengths &lambda, Sampler sampler,
        ScratchBuffer &scratchBuffer, VisibleSurface *visibleSurf) const {
    <<Declare local variables for PathIntegrator::Li()>>
    <<Sample path from camera and accumulate radiance estimate>>
}
```

#raw("L")、#raw("beta") 和 #raw("depth") 变量所起的作用与 #raw("SimplePathIntegrator") 中对应变量的作用相同。

```
<<Declare local variables for PathIntegrator::Li()>>=
SampledSpectrum L(0.f), beta(1.f);
int depth = 0;
```

类似地，#raw("while") 循环的每次迭代都追踪一条光线以求得其最近交点及其 BSDF。注意，#raw("SimplePathIntegrator") 中的若干代码片段在此处及后文被复用，用于定义 #raw("while") 循环的主体。循环持续进行，直到达到最大路径长度，或路径经由俄罗斯轮盘赌被终止。

```
<<Sample path from camera and accumulate radiance estimate>>=
while (true) {
    <<Trace ray and find closest path vertex and its BSDF>>
    <<End path if maximum depth reached>>
    <<Sample direct illumination from the light sources>>
    <<Sample BSDF to get new path direction>>
    <<Possibly terminate the path with Russian roulette>>
}
return L;
```

我们将推迟讨论下面用到的第一个代码片段 \<\<Add emitted light at intersection point or from the environment\>\> 的实现，直到本节后面介绍完 MIS 直接光照计算的更多细节之后再进行。

```
<<Trace ray and find closest path vertex and its BSDF>>=
pstd::optional<ShapeIntersection> si = Intersect(ray);
<<Add emitted light at intersection point or from the environment>>
SurfaceInteraction &isect = si->intr;
<<Get BSDF and skip over medium boundaries>>
<<Initialize visibleSurf at first intersection>>
<<Possibly regularize the BSDF>>
```

如果所使用的 #raw("Film") 接受一个 #raw("VisibleSurface")，则会向 #raw("Li()") 方法传入一个非 #raw("nullptr") 的 #raw("VisibleSurface *")。它在第一次求交时被初始化。

```
<<Initialize visibleSurf at first intersection>>=
if (depth == 0 && visibleSurf) {
    <<Estimate BSDF’s albedo>>
    *visibleSurf = VisibleSurface(isect, albedo, lambda);
}
```

#raw("SurfaceInteraction") 中唯一不能直接得到的量是表面的反照率，这里将其计算为半球-方向反射率，即式 (4.12)。回想一下，#raw("BSDF::rho()") 方法使用蒙特卡洛积分来估计该值。此处使用数组 #raw("ucRho") 和 #raw("uRho") 中预先计算的 16 个经 Owen 置乱的 Halton 点来进行估计（这些数组未在正文中列出）。

使用这么多样本的蒙特卡洛方法多少有些不尽如人意。计算得到的反照率最常用于渲染之后的图像空间去噪算法；这类算法大多首先将每个像素的最终颜色除以第一个可见表面的反照率，以近似仅含入射光照的成分。因此，反照率值本身不能有太大误差就变得十分重要。然而，对于某些 BSDF（例如理想 Lambertian BRDF），反照率可以解析地计算出来。在这些情况下，反复执行 BSDF 采样和求值算法是浪费的。本章末尾的一道习题将进一步讨论这个问题。

```
<<Estimate BSDF’s albedo>>=
<<Define sample arrays ucRho and uRho for reflectance estimate>>
SampledSpectrum albedo = bsdf.rho(isect.wo, ucRho, uRho);
```

下一项任务是对光源进行采样，以找到一个方向 $omega_(upright(i))$，用于估计式 (13.10) 的第一项。不过，如果 BSDF 是纯镜面的，就没有必要做这项工作，因为对于在光源上采样得到的点，BSDF 的值必然为零。

```
<<Sample direct illumination from the light sources>>=
if (IsNonSpecular(bsdf.Flags())) {
    SampledSpectrum Ld = SampleLd(isect, &bsdf, lambda, sampler);
    L += beta * Ld;
}
```

尽管 #raw("SampleLd()") 只会被调用一次，因此可以内联展开到 #raw("Li()") 方法中，但整个过程中有多个位置可能提前返回。因此我们在这里更倾向于使用函数，否则就需要嵌套很深的 #raw("if") 语句。

```
<<PathIntegrator Method Definitions>>+=
SampledSpectrum PathIntegrator::SampleLd(
        const SurfaceInteraction &intr, const BSDF *bsdf,
        SampledWavelengths &lambda, Sampler sampler) const {
    <<Initialize LightSampleContext for light sampling>>
    <<Choose a light source for the direct lighting calculation>>
    <<Sample a point on the light source for direct lighting>>
    <<Evaluate BSDF for light sample and check light visibility>>
    <<Return light’s contribution to reflected radiance>>
}
```

无论是选择特定光源，还是在该光源上采样一个点，都需要 #raw("LightSampleContext")。其中一个使用接受 #raw("SurfaceInteraction") 的构造函数进行初始化。

```
<<Initialize LightSampleContext for light sampling>>=
LightSampleContext ctx(intr);
<<Try to nudge the light sampling position to correct side of the surface>>
```

如果表面是纯反射或纯透射的，那么用于采样 #raw("pi") 的参考点会略微偏移，使其位于表面上 outgoing 光线从交点射向光源时所经过的那一侧。这样做有助于避免一种微妙的错误：计算出的交点存在浮点舍入误差，同时光线又与一个 BSDF 并非完全吸收的发射体相交。该问题如图 13.9 所示。

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f09.svg", width: 103.1pt)
  ],
  caption: [图 13.9：#raw("LightSampleContext") 存储了计算所得交点 #raw("pi") 周围的误差范围。通常，这些范围的中心（实心圆）会被用作在光源上采样点的参考点。如果光线与单面光源的非发光面相交，而该光源的 BSDF 非零，并且 #raw("pi") 范围的中心位于光源的发光面一侧，那么交点就可能看似受到该光源的照明。其结果是在光源背面偶尔出现明亮的像素。将参考点偏移到 outgoing 光线离开表面时所经过的那一侧（空心圆），即可规避这个问题。],
  numbering: none,
  gap: 8pt,
)

```
<<Try to nudge the light sampling position to correct side of the surface>>=
BxDFFlags flags = bsdf->Flags();
if (IsReflective(flags) && !IsTransmissive(flags))
    ctx.pi = intr.OffsetRayOrigin(intr.wo);
else if (IsTransmissive(flags) && !IsReflective(flags))
    ctx.pi = intr.OffsetRayOrigin(-intr.wo);
```

接下来，#raw("LightSampler") 选择一个光源。这里实现中有一点需要注意：即使 #raw("LightSampler") 没有返回有效的光源，仍然会从 #raw("Sampler") 中再消耗两个维度。这样做是为了让所有像素样本对 #raw("Sampler") 维度的分配保持一致。（请回顾 8.3 节对这一问题的讨论。）

```
<<Choose a light source for the direct lighting calculation>>=
Float u = sampler.Get1D();
pstd::optional<SampledLight> sampledLight = lightSampler.Sample(ctx, u);
Point2f uLight = sampler.Get2D();
if (!sampledLight) return {};
```

使用光源采样方向时调用的是 #raw("Light::SampleLi()")，不过这里为它的 #raw("allowIncompletePDF") 参数传入了一个 #raw("true") 值。由于我们还会对式 (13.10) 的估计量使用第二种采样技术，即 BSDF 采样，而该技术对被积函数非零的所有方向 $omega_(upright(i))$ 都有非零的采样概率，因此光源采样分布可以不包含光源发射相对较低的方向。（其动机已在 2.2.3 节关于 MIS 补偿的讨论中说明。）

获得光源样本后，值得检查各种无需进一步处理的情况。例如，对于聚光灯，如果交点位于其发射锥之外，那么此时 #raw("LightLiSample") 的辐射亮度值将为零。在付出计算 BSDF 的代价之前，先确定不存在入射辐射亮度是值得的。

```
<<Sample a point on the light source for direct lighting>>=
Light light = sampledLight->light;
pstd::optional<LightLiSample> ls = light.SampleLi(ctx, uLight, lambda, true);
if (!ls || !ls->L || ls->pdf == 0)
    return {};
```

只有当采样方向对应的 BSDF 非零时，才会追踪阴影光线。这里的 BSDF 为零并不罕见：例如，对于一个只能反射而不能透射的表面，任何位于表面另一侧、且与入射光线分处两侧的采样方向，其贡献都为零。

```
<<Evaluate BSDF for light sample and check light visibility>>=
Vector3f wo = intr.wo, wi = ls->wi;
SampledSpectrum f = bsdf->f(wo, wi) * AbsDot(wi, intr.shading.n);
if (!f || !Unoccluded(intr, ls->pLight))
    return {};
```

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f10.svg", width: 322.0pt)
  ],
  caption: [图 13.10：直接光照中平衡启发式与幂启发式的比较。这里展示了图 13.8 中放大后的一个区域。(a) 在直接光照计算中使用平衡启发式对 BSDF 样本和光源样本进行加权后渲染得到的结果。(b) 使用幂启发式渲染得到的结果。光源后方的像素在噪声上有明显降低。],
  numbering: none,
  gap: 8pt,
)

现在可以计算光源样本的贡献；请注意，返回值对应于式 (13.10) 的第一项，但不包括 $beta$ 因子。这里需要特殊处理由 delta 分布描述的光源；回顾 12.1 节可知，在这种情况下，从 #raw("SampleLi()") 返回的发射辐射亮度值以及 PDF 中都隐含了一个 delta 分布，而在计算估计量时二者会相互抵消。此外，BSDF 采样无法生成这种光源的样本，因此不能尝试应用多重重要性采样，而应改用标准估计量，即式 (13.9)。如果光源不是 delta 分布光源，则通过调用 #raw("BSDF::PDF()") 求得 BSDF 采样方向 $omega_(upright(i))$ 时的 PDF 值，并使用幂启发式计算 MIS 权重。（关于该计算中平衡启发式与幂启发式的比较，见图 13.10。）

```
<<Return light’s contribution to reflected radiance>>=
Float p_l = sampledLight->p * ls->pdf;
if (IsDeltaLight(light.Type()))
    return ls->L * f / p_l;
else {
    Float p_b = bsdf->PDF(wo, wi);
    Float w_l = PowerHeuristic(1, p_l, 1, p_b);
    return w_l * ls->L * f  / p_l;
}
```

现在回到 #raw("Li()") 方法的实现，下一步是在交点处对 BSDF 进行采样，以获得下一条待追踪光线的出射方向。该光线既用于采样间接光照，也作为直接光照估计量中的 BSDF 样本。

```
<<Sample BSDF to get new path direction>>=
Vector3f wo = -ray.d;
Float u = sampler.Get1D();
pstd::optional<BSDFSample> bs = bsdf.Sample_f(wo, u, sampler.Get2D());
if (!bs)
    break;
<<Update path state variables after surface scattering>>
ray = isect.SpawnRay(ray, bsdf, bs->wi, bs->flags, bs->eta);
```

除了路径吞吐量权重 #raw("beta") 之外，还维护了若干与路径相关的其他值，具体如下：

- #raw("p_b") 是采样方向 #raw("bs->wi") 时的 PDF；基于 MIS 的直接光照估计需要该值。有一个细节来自诸如 #raw("LayeredBxDF") 这样的 BSDF：它们返回的 #raw("BSDFSample") 中，#raw("f") 和 #raw("pdf") 仅与真实值成比例。在这种情况下，需要显式调用 #raw("BSDF::PDF()") 来获得真实 PDF 的估计值。

- 与 #raw("SimplePathIntegrator") 中一样，#raw("specularBounce") 记录上一次散射事件是否来自完全镜面表面。

- #raw("anyNonSpecularBounces") 记录沿光线路径发生的任何散射事件是否并非完全镜面散射。如果启用了路径正则化，就会使用该值。

- #raw("etaScale") 是由于光线在不同折射率的介质之间透射而应用于 #raw("beta") 的各缩放因子的累积乘积，相关细节将在 9.5.2 节讨论。该值将用于俄罗斯轮盘赌计算。

- 最后，#raw("prevIntrCtx") 存储采样光线离开交点时该交点的几何信息。该值也会用于直接光照的 MIS 计算。



```
<<Update path state variables after surface scattering>>=
beta *= bs->f * AbsDot(bs->wi, isect.shading.n) / bs->pdf;
p_b = bs->pdfIsProportional ? bsdf.PDF(wo, bs->wi) : bs->pdf;
specularBounce = bs->IsSpecular();
anyNonSpecularBounces |= !bs->IsSpecular();
if (bs->IsTransmission())
    etaScale *= Sqr(bs->eta);
prevIntrCtx = si->intr;
```

```
<<Declare local variables for PathIntegrator::Li()>>+=
Float p_b, etaScale = 1;
bool specularBounce = false, anyNonSpecularBounces = false;
LightSampleContext prevIntrCtx;
```

在接下来执行 #raw("while") 循环时，新的光线将负责计算交点处的间接光照。

现在回到循环开头的 \<\<在交点处添加发射光或来自环境的光\>\> 片段，可以看到，上一次 #raw("while") 循环迭代产生的光线如何处理式 (13.10) 中的 BSDF 样本。该光线的方向是通过采样 BSDF 选择的，因此如果它恰好击中光源，那么除了 MIS 权重 $w_(upright(b)) (omega)$ 之外，计算估计值第二项所需的全部信息都已具备。如果光线没有击中光源，那么该 BSDF 样本对应的这一项为零，无需进一步处理。

需要处理两种情况：光线未与任何几何体相交时的无穷远光源，以及光线相交时的表面发射。在第一种情况下，一旦考虑了光源，光线路径即可终止。

```
<<Add emitted light at intersection point or from the environment>>=
if (!si) {
    <<Incorporate emission from infinite lights for escaped ray>>
    break;
}
<<Incorporate emission from surface hit by ray>>
```

对于从相机出发的初始光线，或在完美镜面散射事件之后，发射的辐射亮度应不加任何 MIS 权重地计入路径，因为在路径的上一个顶点处并未执行光源采样。在执行到此处时，#raw("beta") 已经包含了上一次散射事件的 BSDF、余弦因子和 PDF 值，因此将 #raw("beta") 乘以发射的辐射亮度即可得到正确的贡献。

```
<<Incorporate emission from infinite lights for escaped ray>>=
for (const auto &light : infiniteLights) {
    SampledSpectrum Le = light.Le(ray, lambda);
    if (depth == 0 || specularBounce)
        L += beta * Le;
    else {
        <<Compute MIS weight for infinite light>>
        L += beta * w_b * Le;
    }
}
```

否则，就需要计算 MIS 权重 $w_(upright(b))$。#raw("p_b") 给出了上一次散射事件中 BSDF 的 PDF，因此我们只需要从光源采样得到的光线方向的 PDF。该值等于采样到所考虑光源的概率与该光源返回的方向采样概率的乘积。

注意，这里传给 #raw("PDF_Li()") 方法的 #raw("true") 参数取值为 #raw("allowIncompletePDF")，这再次反映了这样一个事实：由于 BSDF 采样能够采样所有有效方向，因此并不要求光源采样也必须做到这一点。

```
<<Compute MIS weight for infinite light>>=
Float p_l = lightSampler.PMF(prevIntrCtx, light) *
    light.PDF_Li(prevIntrCtx, ray.d, true);
Float w_b = PowerHeuristic(1, p_b, 1, p_l);
```

光线命中发射表面的情况对应的代码位于片段 \<\<Incorporate emission from surface hit by ray\>\> 中。它与无穷远光源的情况几乎相同，因此此处不再列出。

最后一个问题是基于俄罗斯轮盘赌的路径终止。如第 13.2.1 节所述，这项任务很简单：我们以任意方式计算一个终止概率 $q$，随机决定是否终止路径；若不终止路径，则更新 #raw("beta")，使得后续所有 $P (overline(upright(p))_(i))$ 项都被适当地缩放。

然而，$q$ 的具体设置方式可能带来很大差异。#footnote[我们的意思是，这是当前版本的 #raw("pbrt") 明显优于以往版本的一个地方。] 一般来说，终止概率最好基于路径吞吐量权重；这样，如果 BSDF 的值较小，路径就更有可能被终止。此外，如果路径未被终止，缩放因子通常会使 #raw("beta") 的值保持在 1 左右。这样一来，所有被追踪的光线都倾向于对图像做出相同的贡献，从而提高效率。

另一个问题是，用于计算 $q$ 的 #raw("beta") 值最好不要包含由折射引起的辐射亮度缩放。考虑一条穿过相对折射率为 1.5 的玻璃物体的光线：当它进入物体时，#raw("beta") 会获得一个 $1 / 1.5^(2) ≈ 0.44$ 因子，但当它离开时，该因子会被抵消，#raw("beta") 又回到 1。对于本应穿出的光线路径，在第一次折射之后就将其终止是错误的决定。因此，#raw("etaScale") 在 #raw("beta") 中记录这些因子，以便将其去除。图 13.11 中的图像展示了若不校正这一效应所带来的噪声增加。

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__pha13f11.svg", width: 327.4pt)
  ],
  caption: [图 13.11：在俄罗斯轮盘赌概率中计入由透射引起的辐射亮度缩放的效果 $q$。(a) 若概率中未计入 #raw("etaScale")，则一些本可穿过玻璃物体的光线会被不必要地终止，导致图像相应区域出现噪声。(b) 在计算 $q$ 时计入 #raw("etaScale") 即可解决此问题。#emph[（Transparent Machines 场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

最后要注意，终止概率是根据 #raw("rrBeta") 的最大分量值来设定的，而不是例如其平均值。当表面反射率高度饱和、且部分波长样本的 #raw("beta") 值远低于其他样本时，这样做能给出更好的结果，因为它可以防止任何 #raw("beta") 分量因俄罗斯轮盘赌而超过 1。

```
<<Possibly terminate the path with Russian roulette>>=
SampledSpectrum rrBeta = beta * etaScale;
if (rrBeta.MaxComponentValue() < 1 && depth > 1) {
    Float q = std::max<Float>(0, 1 - rrBeta.MaxComponentValue());
    if (sampler.Get1D() < q)
        break;
    beta /= 1 - q;
}
```

回顾一下，俄罗斯轮盘赌只会增加方差。由于它会终止一些路径，这一点是必然的，因为应用它之后最终图像所包含的信息更少了。然而，它可以让渲染器把精力集中在追踪那些对最终图像贡献最大的光线上，从而提高效率。表 13.1 给出了若干场景中俄罗斯轮盘赌带来的效率提升的测量结果。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr, 1fr,),
  align: (left + horizon,)*4,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[场景]], [#strong[MSE]], [#strong[时间]], [#strong[效率]]),
  [#emph[Kroken]（图 13.4）], [$1.31$], [$0.261$], [$2.92$],
  [#emph[Watercolor]（图 13.6）], [$1.19$], [$0.187$], [$4.51$],
  [#emph[San Miguel]（图 13.7）], [$1.00$], [$0.239$], [$4.17$],
  [BMW M6（图 13.12）], [$1.00$], [$0.801$], [$1.25$],
)
]
  ],
  caption: [表 13.1：俄罗斯轮盘赌带来的蒙特卡洛效率收益。使用俄罗斯轮盘赌时的 MSE 与渲染时间测量值。所有数值均相对于不使用俄罗斯轮盘赌渲染同一场景的结果。正如预期，由于光线被终止，MSE 有不同程度的增加，但性能收益足以弥补这一点，从而使蒙特卡洛效率得到提升。],
  numbering: none,
  gap: 8pt,
)

=== 13.4.1 路径正则化

间接光照高度集中的场景可能给路径追踪算法带来挑战：问题在于，如果某点处的入射间接辐射亮度变化剧烈，而间接光线方向又是用 BSDF 采样生成的，那么采样分布可能与被积函数匹配不佳。当蒙特卡洛估计量中的比值 $f (x) / p (x)$ 较大时，就会出现方差尖峰。

#figure(
  [
#image("/figures/Light_Transport_I_Surface_Reflection__bmw-m6-no-regularize.jpg", width: 455.0pt)
  ],
  caption: [图 13.12：因难以采样的间接光照而导致高方差的图像。照亮该场景的环境贴图中包含太阳，它不仅非常明亮，而且只占据很小的立体角。当间接光照样本命中一个镜面表面并反射到太阳方向时，由于其贡献未被良好采样，图像中就会出现方差尖峰。#emph[（汽车模型由 tyrant monkey 通过 Blend Swap 提供。）]],
  numbering: none,
  gap: 8pt,
)

图 13.12 展示了这一问题的一个例子。汽车由一张天空环境贴图照亮，其中明亮的太阳只占据少数几个像素。考虑在某个车轮附近地面上的一个点采样间接光照：地面材质相当接近漫反射，因此任何方向都会以相同（余弦加权）的概率被采样。偶尔会采样到一个方向，它既命中了高度镜面的车轮，又反射到能看到太阳的方向。这就是地面上明亮像素的成因。（汽车内部的照明同样难以采样，因为玻璃阻碍了光源采样；那里的方差尖峰也随之而来。）

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__bmw-m6-regularize-all.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 全面增大粗糙度])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_I_Surface_Reflection__bmw-m6-regularize.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 散射后增大粗糙度])),
)
  ],
  caption: [图 13.13：图 13.12 中场景在 BSDF 粗糙化后的效果。(a) 增大所有 BSDF 的粗糙度可以消除方差尖峰，因为它允许在所有间接光线求交点处使用 MIS，尽管这会显著改变场景的外观。（注意车漆变得暗淡，车窗玻璃和前灯罩呈现出磨砂玻璃的外观。）(b) 仅在路径上第一次非镜面散射事件之后对 BSDF 进行粗糙化，则在保留视觉细节的同时降低了困难光路带来的误差。#emph[（汽车模型由 tyrant monkey 通过 Blend Swap 提供。）]],
  numbering: none,
  gap: 8pt,
)

非正式地说，路径正则化的思路是：当被积函数无法被有效采样（或者根本无法采样）时，就对它进行模糊。见图 13.13，其中展示了同一个场景，但所有 BSDF 都变得更粗糙：完美镜面表面变成了光泽镜面表面，而光泽镜面表面则变得更接近漫反射。尽管图像的整体特征有了很大不同，地面上的高方差却被消除了：当一条间接光照光线击中某个车轮时，现在可以用方差更低的、基于 MIS 的直接光照计算，来取代沿着镜面反射定律所决定的方向继续追踪。

以这种方式模糊所有 BSDF 并不是一个理想的解决方案，但对于相机光线，或只经历过完美镜面散射的光线，并没有必要这样做：在这些情况下，我们希望保持场景按原样指定的状态。我们可以把非镜面散射本身看作对入射光的一种模糊，因此，对散射之后遇到的场景进行模糊，就不太可能令人反感——这正是通过 #raw("anyNonSpecularBounces") 变量跟踪这种情况的动机。

```
<<Possibly regularize the BSDF>>=
if (regularize && anyNonSpecularBounces)
    bsdf.Regularize();
```

#raw("BSDF") 类提供了一个 #raw("Regularize()") 方法，该方法将请求转发给它的 #raw("BxDF")。

```
<<BSDF Public Methods>>+=
void Regularize() { bxdf.Regularize(); }
```

#raw("BxDF") 接口又要求实现一个 #raw("Regularize()") 方法。对于已经相当宽泛的 #raw("BxDF")（例如 #raw("DiffuseBxDF")），相应的方法实现为空。

```
<<BxDF Interface>>+=
void Regularize();
```

然而，#raw("DielectricBxDF") 和 #raw("ConductorBxDF") 都可以是近似镜面或完美镜面的，这取决于它们的微表面分布有多光滑。因此，它们的 #raw("Regularize()") 方法实现确实会调整其散射属性，方法是调用另一个名为 #raw("Regularize()") 的方法，而该方法由 #raw("TrowbridgeReitzDistribution") 实现。

```
<<DielectricBxDF Public Methods>>+=
void Regularize() { mfDistrib.Regularize(); }
```

除非表面已经相当粗糙，否则 #raw("TrowbridgeReitzDistribution") 的 #raw("Regularize()") 方法会将 $alpha$ 参数加倍，然后对其进行钳制——这样既可以确保粗糙度为零的完美镜面表面变成非完美镜面表面，也可以防止表面被过度粗糙化。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
void Regularize() {
    if (alpha_x < 0.3f) alpha_x = Clamp(2 * alpha_x, 0.1f, 0.3f);
    if (alpha_y < 0.3f) alpha_y = Clamp(2 * alpha_y, 0.1f, 0.3f);
}
```

== 延伸阅读

据我们所知，首次将蒙特卡洛应用于全局光照以生成合成图像的工作，是 Tregenza 关于照明设计的论文（Tregenza 1983）。Cook 的分布式光线追踪算法使用蒙特卡洛采样计算了光泽反射、面光源产生的软阴影、运动模糊和景深（Cook et al. 1984；Cook 1986），不过直到 Kajiya（1986）以及 Immel、Cohen 和 Greenberg（1986）的论文发表后，光传输方程的一般形式才被明确提出。

Kajiya（1986）提出了通用的路径追踪算法。渲染领域中使用蒙特卡洛的其他重要早期工作包括 Shirley 的博士论文（1990），以及 Kirk 和 Arvo（1991）关于渲染算法中偏差来源的论文。

Arvo（1993、1995a）对光传输进行了基础理论研究，考察了图形学中的渲染算法与#emph[输运理论]中已有工作的联系；输运理论运用经典物理学研究粒子及其相互作用，以预测它们的整体行为。我们对 LTE 路径积分形式的描述遵循 Veach 博士论文中的框架，该论文全面讨论了 LTE 的不同形式及其数学结构（Veach 1997）。

与路径追踪中的直接光照计算相对应的下一事件估计技术，最早由 Coveyou et al.（1967）在中子输运的背景下提出。

俄罗斯轮盘赌由 Arvo 和 Kirk（1990）引入图形学领域。Hall 和 Greenberg（1983）此前曾建议，通过不追踪贡献低于某个最小值的光线，来自适应地终止光线树。Arvo 和 Kirk 的技术是无偏的，尽管在某些情况下，偏差和更少的噪声可能是更可取的结果。

在 #raw("PathIntegrator") 中计算的俄罗斯轮盘赌终止概率，在很大程度上由最后一次散射事件处表面的反照率决定；这种方法最早由 Szesci et al.（2003）提出。这是一种设置终止概率的合理方式，但更好的做法是让终止概率同时考虑某一点处的入射光照：在场景较暗的区域更积极地终止路径，而在较亮的区域不那么积极地终止路径，会更好。Vorba 和 Křivánek 基于对场景光照的近似描述了一种实现这一点的方法（Vorba and Křivánek 2016）。他们还进一步将分裂应用于这一问题，从而增加重要区域中的路径数量。

#emph[控制变量]是一种蒙特卡洛技术，其基础是找到一个易于计算的被积函数近似，然后使用蒙特卡洛对近似与真实被积函数之间的差值进行积分。所得估计量的方差随后取决于这个差值。这种方法最早由 Lafortune 和 Willems（1994、1995）应用于渲染。该领域近期的工作包括 Rousselle et al.（2016），他们利用相邻像素之间的相关性来定义控制变量。（他们的论文还全面介绍了 Lafortune 和 Willems 之后控制变量在渲染中的其他应用。）Müller et al.（2020）展示了神经网络在计算渲染控制变量方面的有效性。Crespo et al.（2021）对每个像素中采集的样本拟合多项式，并将其用作控制变量，显示出在被积函数光滑的像素中误差有所降低。

提高路径追踪性能的一种方法，是在场景中相邻点之间复用计算。辐照度缓存（Ward et al. 1988；Ward 1994）就是这样一种技术。它基于在场景表面的一组稀疏点上存储间接光照产生的辐照度；由于间接光照通常变化缓慢，辐照度往往可以安全地进行插值。Tabellion 和 Lamorlette（2004）描述了辐照度缓存的若干进一步改进，使其能够用于电影制作的渲染。

Křivánek 及其合作者将辐照度缓存推广为#emph[辐射亮度缓存]，其中存储的是更复杂的入射辐射亮度方向分布，因此可以更准确地对光泽表面进行着色（Křivánek et al. 2005）。Schwarzhaupt et al. 提出了一种利用入射光照的二阶展开来评估缓存点有效性的更好方法（Schwarzhaupt et al. 2012），Zhao et al.（2019）则提出了一系列对光泽场景尤其有用的改进。Ren et al.（2013）首次应用神经网络来表示场景中的辐射亮度分布以进行渲染；最近，Müller et al.（2021）训练了一个全连接的 7 层网络，在渲染过程中表示辐射亮度，并同时展示了高性能和准确的间接光照。

==== 改进的估计量与采样算法

为直接光照从 BSDF 与光源的乘积分布中采样，已有多种方法被提出（Burke 等，2005；Cline 等，2006）。当光源采样和 BSF 采样这两种分布都不能很好地匹配真实的乘积分布时，乘积采样可以得到比 MIS 加权的光源与 BSDF 样本更好的结果。Clarberg、Rousselle 及其合作者开发了基于小波基表示 BSDF 与光照并从其乘积中高效采样的技术（Clarberg 等，2005；Rousselle 等，2008；Clarberg 和 Akenine-Möller，2008a）。通过从 BSDF、光照和可见性的#emph[三重乘积]分布中采样，可以进一步提高直接光照计算的效率；Ghosh 和 Heidrich（2006）以及 Clarberg 和 Akenine-Möller（2008b）研究了这一问题。Wang 和 Åkerlund（2009）在这些方法中引入了一种间接光照近似，用于光源采样分布。最近，Belcour 等（2018）推导了在多边形域上对球谐函数积分的方法，并展示了其在乘积采样中的应用。Hart 等（2020）展示了如何利用对均匀随机样本的简单扭曲来进行乘积采样。Peters（2021b）展示了使用线性变换余弦（Heitz 等，2016a）以及一种新的多边形光源采样算法来执行乘积采样。

Subr 等（2014）分析了多重重要性采样与抖动采样在直接光照计算中的组合，并提出了能够提升收敛速率的技术。

Heitz 等（2018）将比值估计量应用于直接光照计算，这使得可以先使用解析技术计算无阴影的直接光照，然后在追踪阴影光线后以期望意义得到正确结果。他们利用面光源解析光照的复杂模型（Heitz 等，2016a；Dupuy 等，2017）展示了该方法的有效性，并指出了这种表述方式相较于控制变量的诸多优点。另一种将解析技术应用于直接光照的方法由 Billen 和 Dutré（2016）以及 Salesin 和 Jarosz（2019）提出，他们对积分的一个维度进行了解析积分。

路径正则化由 Kaplanyan 和 Dachsbacher（2013）提出。我们的实现对所有非漫反射 BSDF 都施加了一种公认较为#emph[临时性]的粗糙化处理，而他们只对 Dirac delta 分布施加正则化，并用一个设计上不会损失能量的函数来替代它们，而我们的方法可能会损失能量。另见 Bouchard 等（2013），他们将正则化作为与 MIS 配合使用的采样策略之一。Jendersie 和 Grosch（2019）为基于微表面的 BSDF 开发了一种有原则的正则化方法。Weier 等（2021）最近开发了一种路径正则化方法，基于在多种场景下利用可微渲染学习正则化参数。

针对一些特别棘手的散射问题，已经开发出许多专门的采样技术。Wang 等（2020b）开发了渲染完全呈现镜面光传输的散射路径的方法，包括从针孔相机出发、终止于点光源的路径。这类携带光的路径无法使用 #raw("pbrt") 中所采用的增量式路径采样方法直接采样。Loubet 等（2020）展示了如何在路径追踪器中高效渲染焦散：构建一个数据结构来记录空间中某个区域内哪些三角形可能产生焦散，然后直接采样一条从光源到该三角形再到接收点的镜面光路径。Zeltner 等（2020）使用带随机初始化的方程求解迭代来寻找焦散路径，这在推演所生成样本的概率时需要采取一些预防措施。

==== 路径引导

#raw("PathIntegrator") 通过对 BSDF 采样来采样间接光照，但对于间接光照随方向变化显著的场景而言，这并不是理想的方法。为解决这一问题，一系列后来被称为#emph[路径引导]的方法被开发出来；它们的共同思想是构建一个表示场景中间接光照的数据结构，然后用它来抽取样本。这一领域的早期工作由 Lafortune 和 Willems（1995）完成，他们使用一棵 5D 树来表示场景的辐射亮度分布；Jensen（1995）则从光源追踪样本（“光子”）并利用它们实现同样的目的。Hey 和 Purgathofer（2002a）基于光子开发了一种改进方法，Pegoraro 等（2008a）将序贯蒙特卡洛理论应用于该问题。Cline 等（2008）描述了一种早期的路径引导技术，通过调整均匀随机样本的分布来更好地采样重要路径。

Vorba 等（2014）将基于高斯混合模型（GMM）的参数化表示应用于路径引导，并在渲染过程中进行学习；Herholz 等（2016）还将 BRDF 纳入 GMM，在具有非漫反射 BSDF 的场景中展现出更好的性能。Ruppert 等（2020）描述了若干进一步的改进：在参数模型中采用 von Mises–Fisher 分布、提升拟合算法的鲁棒性，并考虑视差效应——它使得入射辐射亮度的方向分布会随空间体积而变化。

由 Müller 及其合作者开发的路径引导技术（Müller 等，2017；Müller，2019）近来得到了广泛采用。它基于使用八叉树的自适应空间分解，其中每个八叉树叶节点存储入射辐射亮度的自适应方向分解。随着采样数量的增加，这两种分解都会被细化，并用于采样光线方向。Diolatzis 等（2020）将该方法推广为包含与 BSDF 的乘积采样，他们使用 Heitz 等（2016a）的线性变换余弦表示来实现这一点。

路径引导的一个挑战在于，蒙特卡洛估计量通常还包含路径引导算法未能考虑到的因素所带来的方差。Rath 等（2020）研究了这一问题，并开发了一种方法，在为引导而学习的函数中考虑这部分方差。

Reibold 等（2018）描述了一种路径引导方法：存储完整的光线路径，然后在路径空间中围绕这些路径使用高斯分布来定义路径引导的 PDF。

机器学习方法也被应用于路径引导：Dahm 和 Keller（2017）研究了光传输与强化学习之间的联系；Müller 等人以及 Zheng 和 Zwicker 都使用神经网络来学习场景中的光照，并将其应用于重要性采样（Müller et al. 2019；Zheng and Zwicker 2019）。Bako 等人（2019）描述了一种与场景无关的方法，他们训练神经网络接收局部邻域的采样值，并重建入射辐射亮度函数以用于路径引导。Huo 等人（2020）将深度强化学习应用于这一问题。Zhu 等人（2021）最近提出了一种路径引导方法，其基础是将方向采样存储在四叉树中，并应用神经网络从这类四叉树生成采样分布。他们还进一步利用来自相机和光源两个方向的路径来生成四叉树采样，并证明这样做能在具有挑战性的光照场景中进一步降低误差。

==== 光子映射

从光源出发追踪携带光的路径这一总体思路最早由 Arvo（1986）研究，他将光存储在表面的纹理贴图中并渲染焦散。Heckbert（1990b）在此方法基础上发展出一种通用的基于光线追踪的全局光照算法，Dutré 等人（1993）以及 Pattanaik 和 Mudur（1995）则发展了早期的粒子追踪技术。Christensen（2003）综述了伴随函数与重要性在求解光传输方程及相关问题中的应用。

Jensen（1995）发展了光子映射算法，其关键创新在于将光的贡献存储在一个通用的三维数据结构中。对光子映射方法的重要早期改进记录在 Jensen 的后续论文和著作中（1996, 1997, 2001）。

Herzog 等人（2007）描述了一种基于存储从相机可见的所有可见点、并将光子贡献溅射到这些点上的方法。Hachisuka 等人（2008）在该表示的基础上发展了渐进式光子映射算法；随后 Hachisuka 和 Jensen（2009）发展了随机渐进式光子映射（SPPM）。（本书的在线版包含 SPPM 算法的一个实现。）

如何为光子映射找到最有效的光子集合是一个重要问题：以光为驱动的粒子追踪算法并非对所有场景都有效（例如，考虑一个复杂的建筑模型，每个房间都有灯，但相机只能看到其中一个房间）。改进光子采样的近期技术包括 Grittmann 等人的工作，他们调整了主采样空间中的采样分布，以更有效地生成光子路径（Grittmann et al. 2018）。Conty Estevez 和 Kulla 描述了一种已在生产环境中使用的自适应光子发射算法（2020）。这两篇论文都综述了该领域的先前工作。

==== 双向路径追踪

双向路径追踪同时构建从相机出发和从光源出发的路径，然后在它们之间建立连接。这样做可以成为采样某些携带光的路径的有效方式。该技术由 Lafortune 和 Willems（1993）以及 Veach 和 Guibas（1994）独立发展。多重重要性采样的发展对双向路径追踪的有效性至关重要（Veach and Guibas 1995）。Lafortune 和 Willems（1996）展示了如何将双向路径追踪应用于参与介质的渲染。（本书在线版包含双向路径追踪的一个实现；其中还收录了许多相关工作的其他参考文献。）

Hachisuka 等人（2012）与 Georgiev 等人（2012）的同期工作为光子映射和双向路径追踪提供了一个统一框架。（这一方法通常被称为#emph[统一路径采样]（UPS）或#emph[顶点连接与合并]（VCM），分别取自这两篇论文中的术语。）他们的方法使光子映射得以纳入光传输方程的路径空间表述，进而使得推导同时使用两种方法生成路径、并用多重重要性采样加以组合的光传输算法成为可能。

==== Metropolis 采样

Veach 和 Guibas（1997）首次将 Metropolis 采样算法应用于求解光传输方程。他们演示了如何将该方法应用于图像合成，并证明所得到的光传输算法对传统上难以处理的光照配置（例如，光线透过一扇微微敞开的门）具有鲁棒性。Pauly、Kollig 和 Keller（2000）将 Metropolis 光传输（MLT）算法推广到包含体积散射的情形。Pauly 的博士论文（Pauly 1999）描述了用于体积光传输的双向算法和基于 Metropolis 的算法的理论与实现。

MLT 算法通常无法充分利用分布良好的采样值所带来的更优收敛速度。Bitterli 和 Jarosz 提出了一种混合光传输算法，默认使用路径追踪，但将被积函数加以划分，使得只有高方差的采样改由 Metropolis 采样处理（Bitterli and Jarosz 2019）。这样，两种算法的优点都能得到发挥：Metropolis 采样用于处理棘手的路径，而采用分布良好的采样点的路径追踪则高效地处理其余部分。

Kelemen 等人（2002）发展了 Metropolis 光传输的“主采样空间 MLT”表述，它比 Veach 和 Guibas 的原始表述更容易实现。本书在线版实现了该方法，其中包括 Hachisuka 等人（2014）发展的“多路复用 MLT”改进。

对将主采样空间采样值转换为光路径的采样函数求逆，使得发展同时在主采样空间和路径空间中运作的 MLT 算法成为可能，这也是 Veach 和 Guibas 原始 MLT 表述的基础。Pantaleoni（2017）利用这类逆函数来改进采样值的分布，并发展了新的光传输算法；Otsu 等人（2017）则提出了一种在这两个空间中同时施加变异的新颖方法。Bitterli 等人（2018a）利用这一方法将可逆跳转马尔可夫链蒙特卡洛应用于光传输，并发展了新的采样技术。

关于马尔可夫链采样算法在光传输中应用的全面综述，请参见 Šik 和 Křivánek 的文章（Šik and Křivánek 2018）。

==== 其他渲染方法

已经提出了许多算法，它们首先从光源出发追踪路径，创建所谓的虚拟光源，然后在第二阶段利用这些光源近似间接光照。这一方法的原理最早由 Keller 关于#emph[即时辐射度]（Keller 1997）的工作提出。更通用的#emph[即时全局光照]算法由 Wald、Benthin 及其合作者开发（Wald et al. 2002, 2003; Benthin et al. 2003）。有关这一领域工作的总结，参见 Dachsbacher 等人的综述（2014）。

在虚拟点光源概念的基础上，Walter 及其合作者（2005, 2006）开发了#emph[lightcuts]。该方法首先生成数千个虚拟点光源，然后通过逐步将彼此邻近的光源聚类来构建层次结构。对某个点进行着色时，通过计算使用聚类后的值照亮该点与继续向下遍历层次结构之间所产生误差的界，来遍历光源层次结构，从而得到一种既具有误差界保证又具有良好效率的方法。Yuksel 和 Yuksel（2017）使用类似的层次结构来确定体积发射体产生的照明。双向 lightcuts（Walter et al. 2012）从相机出发追踪更长的子路径，以获得一组光连接策略；利用多重重要性采样组合这些策略，可以消除虚拟点光源方法通常产生的偏差伪影。

Jakob 和 Marschner（2012）将涉及镜面材质的光传输表示为路径空间中嵌入的高维流形上的积分。一条光路径对应于该流形上的一个点，而邻近路径则通过一种类似于牛顿法的局部参数化来寻找；他们通过这种参数化应用了一种 Metropolis 型方法，以探索具有挑战性的镜面和近镜面配置的邻域。

Hanika 等人（2015a）在纯蒙特卡洛的背景下应用了改进版的局部路径参数化，以估计穿过一个或多个电介质边界的直接照明；在渲染被玻璃包围的物体或覆盖着水滴的表面时，这能显著改善收敛性。

Kaplanyan 等人（2014）观察到，当使用路径端点以及中间顶点处的半方向矢量对路径进行参数化时，路径贡献函数接近于可分离；在微表面反射率模型的背景下，这些半方向矢量等于微表面法线。在这个半矢量域中进行 Metropolis 采样，得到了一种特别适合渲染光泽互反射的方法。Hanika 等人（2015b）的扩展提高了这种方法的鲁棒性，并提出了一种优化方案来选择变异步长，以减少图像空间中的样本聚集。

Lehtinen 及其合作者提出了另一种有趣的方法，他们从计算图像梯度的角度来研究渲染（Lehtinen et al. 2013, Manzi et al. 2014）。他们的洞察是，理想情况下，路径空间中的大多数样本应当取在图像的不连续处附近，而不是平滑区域中。随后，他们为 Metropolis 采样设计了一种测量贡献函数，将样本集中到梯度上，然后根据水平和垂直梯度图像以及一幅粗糙且有噪声的图像重建高质量的最终图像。最近，Kettunen 等人（2015）展示了如何将这种方法应用于不采用 Metropolis 采样的常规路径追踪。Manzi 等人（2015）展示了它在双向路径追踪中的应用，Sun 等人（2017）则将其应用于顶点连接与合并。Petitjean 等人（2018）使用梯度域技术改进光谱渲染。Hua 等人（2019）对这一领域的工作作了全面综述。

毛发尤其难以渲染；它不仅在几何上极其复杂，而且毛发之间的多次散射也对其最终外观有重要贡献。传统的光传输算法往往难以很好地处理这种情况。有关毛发专用渲染算法的近期工作，参见 Moon 和 Marschner（2006）、Moon 等人（2008）以及 Zinke 等人（2008）的论文。Yan 等人（2017b）最近展示了基于扩散的模型在解决这一问题方面的有效性。

尽管目前讨论的渲染问题已经足够具有挑战性，Jarabo 等人（2014a）仍展示了如何扩展路径积分，使其不再采用稳态假设——也就是说，将光的有限传播速度考虑在内。时间最终会成为极高频量，这使渲染变得十分困难；他们展示了密度估计在解决这一问题上的成功应用。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Šik, M., and J. Křivánek. 2018. Survey of Markov chain Monte Carlo methods in light transport simulation. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[26] (4), 1821–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1986. Backward ray tracing. In #emph[Developments in Ray Tracing, SIGGRAPH ’86 Course Notes], 259–63.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1993. Transfer equations in global illumination. In #emph[Global Illumination, SIGGRAPH ’93 Course Notes], Volume 42, 1:1–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1995a. Analytic methods for simulated light transport. Ph.D. thesis, Yale University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J., and D. Kirk. 1990. Particle transport and image synthesis. #emph[Computer Graphics (SIGGRAPH ’90 Proceedings)] #emph[24] (4), 63–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bako, S., M. Meyer, T. DeRose, and P. Sen. 2019. Offline deep importance sampling for Monte Carlo path tracing. #emph[Computer Graphics Forum] #emph[38] (7), 527–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Belcour, L., G. Xie, C. Hery, M. Meyer, W. Jarosz, and D. Nowrouzezahrai. 2018. Integrating clipped spherical harmonics expansions. #emph[ACM Transactions on Graphics] #emph[37] (2), 19:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., I. Wald, and P. Slusallek. 2003. A scalable approach to interactive global illumination. In #emph[Computer Graphics Forum] #emph[22] (3), 621–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Billen, N., and P. Dutré. 2016. Line sampling for direct illumination. #emph[Computer Graphics Forum] #emph[35] (4), 45–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., and W. Jarosz. 2019. Selectively Metropolised Monte Carlo light transport simulation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 153:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., W. Jakob, J. Novák, and W. Jarosz. 2018a. Reversible jump Metropolis light transport using inverse mappings. #emph[ACM Transactions on Graphics] #emph[37] (1), 1:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bouchard, G., J.-C. Iehl, V. Ostromoukhov, and P. Poulin. 2013. Improving robustness of Monte-Carlo global illumination with directional regularization. In #emph[SIGGRAPH Asia 2013 Technical Briefs], 22:1–4.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Burke, D., A. Ghosh, and W. Heidrich. 2005. Bidirectional importance sampling for direct illumination. In #emph[Rendering Techniques 2005: 16th Eurographics Workshop on Rendering], 147–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Christensen, P. H. 2003. Adjoints and importance in rendering: An overview. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[9] (3), 329–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clarberg, P., and T. Akenine-Möller. 2008a. Practical product importance sampling for direct illumination. #emph[Computer Graphics Forum (Proceedings of Eurographics 2008)] #emph[27] (2), 681–90.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clarberg, P., and T. Akenine-Möller. 2008b. Exploiting visibility correlation in direct illumination. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1125–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clarberg, P., W. Jarosz, T. Akenine-Möller, and H. W. Jensen. 2005. Wavelet importance sampling: Efficiently evaluating products of complex functions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 1166–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cline, D., D. Adams, and P. Egbert. 2008. Table-driven adaptive importance sampling. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1115–23.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cline, D., P. Egbert, J. Talbot, and D. Cardon. 2006. Two stage importance sampling for direct lighting. #emph[Rendering Techniques 2006: 17th Eurographics Workshop on Rendering], 103–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Conty Estevez, A., and C. Kulla. 2020. Adaptive caustics rendering in production with photon guiding. #emph[EGSR Industry Track].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L. 1986. Stochastic sampling in computer graphics. #emph[ACM Transactions on Graphics] #emph[5] (1), 51–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., T. Porter, and L. Carpenter. 1984. Distributed ray tracing. #emph[Computer Graphics (SIGGRAPH ’84 Proceedings)] #emph[18], 137–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Coveyou, R. R., V. R. Cain, and K. J. Yost. 1967. Adjoint and importance in Monte Carlo application. #emph[Nuclear Science and Engineering] #emph[27] (2), 219–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Crespo, M., A. Jarabo, and A. Muñoz. 2021. Primary-space adaptive control variates using piecewise-polynomial approximations. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (3), 25:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dachsbacher, C., J. Křivánek, M. Hašan, A. Arbree, B. Walter, and J. Novák. 2014. Scalable realistic rendering with many-light methods. #emph[Computer Graphics Forum] #emph[33] (1), 88–104.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dahm, K., and A. Keller. 2017. Learning light transport the reinforced way. arXiv:1701.07403 \[cs.LG\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Diolatzis, S., A. Gruson, W. Jakob, D. Nowrouzezahrai, and G. Drettakis. 2020. Practical product path guiding using linearly transformed cosines. #emph[Computer Graphics Forum] #emph[39] (4), 23–33.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dupuy, J., E. Heitz, and L. Belcour. 2017. A spherical cap preserving parameterization for spherical distributions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 139:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dutré, P., E. P. Lafortune, and Y. D. Willems. 1993. Monte Carlo light tracing with direct computation of pixel intensities. #emph[3rd International Conference on Computational Graphics and Visualisation Techniques], 128–37.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Georgiev, I., J. Křivánek, T. Davidovič, and P. Slusallek. 2012. Light transport simulation with vertex connection and merging. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2012)] #emph[31] (6), 192:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ghosh, A., and W. Heidrich. 2006. Correlated visibility sampling for direct illumination. #emph[The Visual Computer] #emph[22] (9–10), 693–701.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Grittmann, P., A. Pérard-Gayot, P. Slusallek, and J. Křivánek. 2018. Efficient caustic rendering with lightweight photon mapping. #emph[Computer Graphics Forum] #emph[37] (4), 133–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hachisuka, T., A. S. Kaplanyan, and C. Dachsbacher. 2014. Multiplexed Metropolis light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 100:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hachisuka, T., and H. W. Jensen. 2009. Stochastic progressive photon mapping. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2009)] #emph[28] (5), 141:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hachisuka, T., J. Pantaleoni, and H. W. Jensen. 2012. A path space extension for robust light transport simulation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2012)] #emph[31] (6), 191:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hachisuka, T., S. Ogaki, and H. W. Jensen. 2008. Progressive photon mapping. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2008)] #emph[27] (5), 130:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hall, R. A., and D. P. Greenberg. 1983. A testbed for realistic image synthesis. #emph[IEEE Computer Graphics and Applications] #emph[3] (8), 10–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanika, J., A. Kaplanyan, and C. Dachsbacher. 2015b. Improved half vector space light transport. #emph[Computer Graphics Forum (Proceedings of the 2015 Eurographics Symposium on Rendering)] #emph[34] (4), 65–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanika, J., M. Droske, and L. Fascione. 2015a. Manifold next event estimation. #emph[Computer Graphics Forum (Proceedings of the 2015 Eurographics Symposium on Rendering)] #emph[34] (4), 87–97.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, D., M. Pharr, T. Müller, W. Lopes, M. McGuire, and P. Shirley. 2020. Practical product sampling by fitting and composing warps. #emph[Computer Graphics Forum] #emph[39] (4), 149–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heckbert, P. S. 1990b. Adaptive radiosity textures for bidirectional ray tracing. #emph[Computer Graphics (Proceedings of SIGGRAPH ’90)] #emph[24], 145–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., J. Dupuy, S. Hill, and D. Neubelt. 2016a. Real-time polygonal-light shading with linearly transformed cosines. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 41:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., S. Hill, and M. McGuire. 2018. Combining analytic direct illumination and stochastic shadows. #emph[Proceedings of the ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games], 2:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Herholz, S., O. Elek, J. Vorba, H. Lensch, and J. Křivánek. 2016. Product importance sampling for light transport path guiding. #emph[Computer Graphics Forum] #emph[35] (4), 67–77.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Herzog, R., V. Havran, S. Kinuwaki, K. Myszkowski, and H.-P. Seidel. 2007. Global illumination using photon ray splatting. #emph[Computer Graphics Forum (Proceedings of Eurographics 2007)] #emph[26] (3), 503–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hey, H., and P. Purgathofer. 2002a. Importance sampling with hemispherical particle footprints. In #emph[Spring Conference on Computer Graphics], 107–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hua, B.-S., A. Gruson, V. Petitjean, M. Zwicker, D. Nowrouzezahrai, E. Eisemann, and T. Hachisuka. 2019. A survey on gradient-domain rendering. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[38] (2), 455–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Huo, Y., R. Wang, R. Zheng, H. Xu, H. Bao, and S.-E. Yoon. 2020. Adaptive incident radiance field sampling and reconstruction using deep reinforcement learning. #emph[ACM Transactions on Graphics] #emph[39] (1), 6:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Immel, D. S., M. F. Cohen, and D. P. Greenberg. 1986. A radiosity method for non-diffuse environments. In #emph[Computer Graphics (SIGGRAPH ’86 Proceedings)], Volume 20, 133–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W., and S. Marschner. 2012. Manifold exploration: A Markov chain Monte Carlo technique for rendering scenes with difficult specular transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2012)] #emph[31] (4), 58:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarabo, A., J. Marco, A. Muñoz, R. Buisan, W. Jarosz, and D. Gutierrez. A framework for transient rendering. 2014a. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2014)] #emph[33] (6), 177:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jendersie, J., and T. Grosch. 2019. Microfacet model regularization for robust light transport. #emph[Computer Graphics Forum] #emph[38] (4), 39–47.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W. 1995. Importance driven path tracing using the photon map. In #emph[Eurographics Rendering Workshop 1995], 326–35.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W. 1996. Global illumination using photon maps. In #emph[Eurographics Rendering Workshop 1996], 21–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W. 1997. Rendering caustics on non-Lambertian surfaces. #emph[Computer Graphics Forum] #emph[16] (1), 57–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W. 2001. #emph[Realistic Image Synthesis Using Photon Mapping]. Natick, Massachusetts: A. K. Peters.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Křivánek, J., P. Gautron, S. Pattanaik, and K. Bouatouch. 2005. Radiance caching for efficient global illumination computation. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[11] (5), 550–61.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T. 1986. The rendering equation. In #emph[Computer Graphics (SIGGRAPH ’86 Proceedings)] #emph[20], 143–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kaplanyan, A. S., and C. Dachsbacher. 2013. Path space regularization for holistic and robust light transport. #emph[Computer Graphics Forum (Proceedings of Eurographics 2013)] #emph[32] (2), 63–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kaplanyan, A. S., J. Hanika, and C. Dachsbacher. 2014. The natural-constraint representation of the path space for efficient light transport simulation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 102:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kelemen, C., L. Szirmay-Kalos, G. Antal, and F. Csonka. 2002. A simple and robust mutation strategy for the Metropolis light transport algorithm. #emph[Computer Graphics Forum] #emph[21] (3), 531–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A. 1997. Instant radiosity. In #emph[Proceedings of SIGGRAPH ’97], Computer Graphics Proceedings, Annual Conference Series, 49–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kettunen, M., M. Manzi, M. Aittala, J. Lehtinen, F. Durand, and M. Zwicker. 2015. Gradient-domain path tracing. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2015)] #emph[34] (4), 123:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kirk, D. B., and J. Arvo. 1991. Unbiased sampling techniques for image synthesis. #emph[Computer Graphics (SIGGRAPH ’91 Proceedings)], Volume 25, 153–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lafortune, E. P., and Y. D. Willems. 1996. Rendering participating media with bidirectional path tracing. In #emph[Eurographics Rendering Workshop 1996], 91–100.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lafortune, E., and Y. Willems. 1993. Bi-directional path tracing. #emph[Proceedings of Compugraphics], 145–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lafortune, E., and Y. Willems. 1994. The ambient term as a variance reducing technique for Monte Carlo ray tracing. #emph[Rendering Techniques (Proceedings of the Eurographics Workshop on Rendering)], 163–71.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lafortune, E., and Y. Willems. 1995. A 5D tree to reduce the variance of Monte Carlo ray tracing. In #emph[Eurographics Workshop on Rendering Techniques 1995], 11–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lehtinen, J., T. Karras, S. Laine, M. Aittala, F. Durand, and T. Aila. 2013. Gradient-domain Metropolis light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2013)] #emph[32] (4), 95:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Loubet, G., T. Zeltner, N. Holzschuch, and W. Jakob. 2020. Slope-space integrals for specular next event estimation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 239:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T. 2019. “Practical Path Guiding” in production. #emph[Path Guiding in Production], #emph[ACM SIGGRAPH Courses].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., B. McWilliams, F. Rousselle, M. Gross, and J. Novák. 2019. Neural importance sampling. #emph[ACM Transaction on Graphics (presented at SIGGRAPH 2019)] #emph[38] (5), 145:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., F. Rousselle, A. Keller, and J. Novák. 2020. Neural control variates. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 243:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., F. Rousselle, J. Novák, and A. Keller. 2021. Real-time neural radiance caching for path tracing. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 36:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., M. Gross, and J. Novák. 2017. Practical path guiding for efficient light-transport simulation. #emph[Computer Graphics Forum (Proceedings of EGSR 2017)] #emph[36] (4), 91–100.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Manzi, M., F. Rousselle, M. Kettunen, J. Lehtinen, and M. Zwicker. 2014. Improved sampling for gradient-domain Metropolis light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2014)] #emph[33] (6), 178:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Manzi, M., M. Kettunen, M. Aittala, J. Lehtinen, F. Durand, and M. Zwicker. 2015. Gradient-domain bidirectional path tracing. #emph[Eurographics Symposium on Rendering—Experimental Ideas & Implementations].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moon, J., and S. Marschner. 2006. Simulating multiple scattering in hair using a photon mapping approach. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2006)] #emph[25] (3), 1067–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moon, J., B. Walter, and S. Marschner. 2008. Efficient multiple scattering in hair using spherical harmonics. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2008)] #emph[27] (3), 31:1–7.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Otsu, H., A. Kaplanyan, J. Hanika, C. Dachsbacher, and T. Hachisuka. 2017. Fusing state spaces for Markov chain Monte Carlo rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 74:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pantaleoni, J. 2017. Charted Metropolis light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 75:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pattanaik, S. N., and S. P. Mudur. 1995. Adjoint equations and random walks for illumination computation. #emph[ACM Transactions on Graphics] #emph[14] (1), 77–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pauly, M. 1999. Robust Monte Carlo methods for photorealistic rendering of volumetric effects. Master’s thesis, Universität Kaiserslautern.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pauly, M., T. Kollig, and A. Keller. 2000. Metropolis light transport for participating media. In #emph[Rendering Techniques 2000: 11th Eurographics Workshop on Rendering], 11–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pegoraro, V., C. Brownlee, P. Shirley, and S. Parker. 2008a. Towards interactive global illumination effects via sequential Monte Carlo adaptation. #emph[IEEE Symposium on Interactive Ray Tracing], 107–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peters, C. 2021b. BRDF importance sampling for polygonal lights. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (8), 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Petitjean, V., P. Bauszat, and E. Eisemann. 2018. Spectral gradient sampling for path tracing. #emph[Computer Graphics Forum] #emph[37] (4), 45–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Popov, S., I. Georgiev, P. Slusallek, and C. Dachsbacher. 2013. Adaptive quantization visibility caching. #emph[Computer Graphics Forum (Proceedings of Eurographics 2013)] #emph[32] (2), 399–408.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rath, A., P. Grittmann, S. Herholz, P. Vévoda, P. Slusallek, and J. Křivánek. 2020. Variance-aware path guiding. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 151:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reibold, R., J. Hanika, A. Jung, and C. Dachsbacher. 2018. Selective guided sampling with complete light transport paths. #emph[ACM Transactions on Graphics] #emph[37] (6), 223:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ren, P., J. Wang, M. Gong, S. Lin, X. Tong, and B. Guo. 2013. Global illumination with radiance regression functions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2013)] #emph[32] (4), 130:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rousselle, F., P. Clarberg, L. Leblank, V. Ostromoukhov, and P. Poulin. 2008. Efficient product sampling using hierarchical thresholding. #emph[The Visual Computer (Proceedings of CGI 2008)] #emph[24] (7–9), 465–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rousselle, F., W. Jarosz, J. Novák. 2016. Image-space control variates for rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[35] (6), 169:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ruppert, L., S. Herholz, and H. P. A. Lensch. 2020. Robust fitting of parallax-aware mixtures for path guiding. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 147:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Salesin, K., and W. Jarosz. 2019. Combining point and line samples for direct illumination. #emph[Computer Graphics Forum] #emph[38] (4), 159–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schwarzhaupt, J., H. W. Jensen, and W. Jarosz. 2012. Practical Hessian-based error control for irradiance caching. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[31] (6), 193:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P. 1990. Physically based lighting calculations for computer graphics. Ph.D. thesis, Department of Computer Science, University of Illinois, Urbana–Champaign.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Subr, K., D. Nowrouzezahrai, W. Jarosz, J. Kautz, and K. Mitchell. 2014. Error analysis of estimators that use combinations of stochastic sampling strategies for direct illumination. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 93–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sun, W., X. Sun, N. A. Carr, D. Nowrouzezahrai, and R. Ramamoorthi. 2017. Gradient-domain vertex connection and merging. #emph[Eurographics Symposium on Rendering—Experimental Ideas and Implementations].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szécsi, L., L. Szirmay-Kalos, and C. Kelemen. 2003. Variance reduction for Russian roulette. #emph[Journal of the World Society for Computer Graphics (WSCG)] #emph[11] (1).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tabellion, E., and A. Lamorlette. 2004. An approximate global illumination system for computer generated films. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2004)] #emph[23] (3), 469–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tregenza, P. R. 1983. The Monte Carlo method in lighting calculations. #emph[Lighting Research and Technology] #emph[15] (4), 163–70.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E. 1997. Robust Monte Carlo methods for light transport simulation. Ph.D. thesis, Stanford University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E., and L. Guibas. 1994. Bidirectional estimators for light transport. In #emph[Fifth Eurographics Workshop on Rendering], 147–62.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E., and L. J. Guibas. 1995. Optimally combining sampling techniques for Monte Carlo rendering. In #emph[Computer Graphics (SIGGRAPH ’95 Proceedings)], 419–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Veach, E., and L. J. Guibas. 1997. Metropolis light transport. In #emph[Computer Graphics (SIGGRAPH ’97 Proceedings)], 65–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vorba, J., and J. Křivánek. 2016. Adjoint-driven Russian roulette and splitting in light transport simulation. #emph[ACM Transactions on Graphics] #emph[35] (4), 42:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vorba, J., O. Karlík, M. Šik, T. Ritschel, and J. Křivánek. 2014. On-line learning of parametric mixture models for light transport simulation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 101:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., C. Benthin, and P. Slusallek. 2003. Interactive global illumination in complex and highly occluded environments. In #emph[Eurographics Symposium on Rendering: 14th Eurographics Workshop on Rendering], 74–81.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., T. Kollig, C. Benthin, A. Keller, and P. Slusallek. 2002. Interactive global illumination using fast ray tracing. In #emph[Rendering Techniques 2002: 13th Eurographics Workshop on Rendering], 15–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., A. Arbree, K. Bala, and D. Greenberg. 2006. Multidimensional lightcuts. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2006)] #emph[25] (3), 1081–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., P. Khungurn, and K. Bala. 2012. Bidirectional lightcuts. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2012)] #emph[31] (4), 59:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., S. Fernandez, A. Arbree, K. Bala, M. Donikian, and D. Greenberg. 2005. Lightcuts: A scalable approach to illumination. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 1098–107.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, B., M. Hašan, and L.-Q. Yan. 2020b. Path cuts: Efficient rendering of pure specular light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 238:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, R., and O. Åkerlund. 2009. Bidirectional importance sampling for unstructured illumination. #emph[Computer Graphics Forum (Proceedings of Eurographics 2009)] #emph[28] (2), 269–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G. J. 1994. The Radiance lighting simulation and rendering system. In #emph[Proceedings of SIGGRAPH ’94], 459–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G. J., F. M. Rubinstein, and R. D. Clear. 1988. A ray tracing solution for diffuse interreflection. #emph[Computer Graphics (SIGGRAPH ’88 Proceedings)], Volume 22, 85–92.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Weier, P., M. Droske, J. Hanika, A. Weidlich, and J. Vorba. 2021. Optimised path space regularisation. #emph[Computer Graphics Forum (Proceedings of EGSR 2021)] #emph[40] (4), 139–51.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yan, L.-Q., W. Sun, H. W. Jensen, and R. Ramamoorthi. 2017b. A BSSRDF model for efficient rendering of fur with global illumination. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[36] (6), 208:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yuksel, C., and C. Yuksel. 2017. Lighting grid hierarchy for self-illuminating explosions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 110:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zeltner, T., I. Georgiev, and W. Jakob. 2020. Specular manifold sampling for rendering high-frequency caustics and glints. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 149:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhao, Y., L. Belcour, and D. Nowrouzezahrai. 2019. View-dependent radiance caching. #emph[Proceedings of Graphics Interface 2019 (GI ’19)], 22:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zheng, Q., and M. Zwicker. 2019. Learning to importance sample in primary sample space. #emph[Computer Graphics Forum] #emph[38] (2), 169–79.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhu, S., Z. Xu, T. Sun, A. Kuznetsov, M. Meyer, H. W. Jensen, H. Su, and R. Ramamoorthi. 2021. Hierarchical neural reconstruction for path guiding using hybrid path and photon samples. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 35:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zinke, A., C. Yuksel, A. Weber, and J. Keyser. 2008. Dual scattering approximation for fast multiple scattering in hair. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2008)] #emph[27] (3), 32:1–10.]]

#v(0.25em)

== 习题

+ 为了进一步提高效率，可以应用俄罗斯轮盘赌来跳过追踪许多对最终图像贡献较小的阴影光线：实现这种方法时，在追踪光线之前，先预先计算每条阴影光线对最终总体辐射亮度值的潜在贡献。如果该贡献低于某个阈值，就应用俄罗斯轮盘赌，从而可能跳过对该光线的追踪。对于若干测试场景，衡量你的方案对蒙特卡洛效率的影响。

+ 阅读 Veach 对效率优化的俄罗斯轮盘赌的描述，该方法会自适应地选择应用俄罗斯轮盘赌的阈值（Veach 1997; Section 10.4.1）。在 #raw("pbrt") 中实现这一算法，并评估它相对于手动设置这些阈值的效果。

+ 如果场景中某个物体的材质会导致 #raw("SampledWavelengths") 中除一个波长之外的所有波长都被终止（例如由于色散），那么光线在击中该物体之前可能经常经历多次散射。在 #raw("pbrt") 当前的实现中，路径的辐射亮度估计量会在 #raw("PixelSensor::ToSensorRGB()") 方法中除以一次波长 PDF 值。这种设计意味着，路径上的所有光照计算都会受到波长终止的影响，而不仅仅是终止发生之后的那些计算。其结果是，这类图像中的颜色噪声会增加。请修改一个或多个积分器，使每次更新正在计算的辐射亮度估计量时，都改为除以当前的波长 PDF 集合，而不是在 #raw("PixelSensor::ToSensorRGB()") 中进行这一操作。验证对于不存在波长终止的场景，计算得到的图像保持不变（舍入误差造成的细微差异除外）。性能是否有变化？找出一个使这一修改改善结果的场景，并测量 MSE 的降低。

+ 测量当在 #raw("PathIntegrator") 中初始化 #raw("VisibleSurface") 时，#raw("BSDF::rho()") 方法在蒙特卡洛求值上花费了多少时间。请分别针对包含多种 BSDF 模型的简单场景和复杂场景进行测量。然后，改进 #raw("BSDF") 接口，使每个 #raw("BxDF") 都能提供自己的 #raw("rho()") 实现，可以返回近似值或闭式反射率。你的改动使性能提升了多少？

+ 实现一种从光源分布与 BSDF 分布的乘积中生成样本的技术；可参考 Burke 等人（2005）、Cline 等人（2006）、Clarberg 等人（2005）、Rousselle 等人（2008）以及 Hart 等人（2020）的论文。将你所实现方法的有效性与 #raw("pbrt") 中当前实现的直接光照计算进行比较。研究场景复杂度（即追踪阴影光线的开销）如何影响这两种技术的蒙特卡洛效率。

+ Clarberg 和 Akenine-Möller（2008b）以及 Popov 等人（2013）都描述了执行可见性缓存的算法——在场景中的各点计算并插值关于光源可见性的信息。实现其中一种方法，并用它来改进 #raw("pbrt") 中的直接光照计算。它对哪类场景特别有效？是否存在对它没有帮助的场景？

+ 修改 #raw("pbrt")，使用户能够将场景中的某些对象标记为重要的间接光照来源，并修改 #raw("PathIntegrator")，使其按照 $upright(d) A$ 在这些表面上采样点，以生成其路径中的部分顶点。使用多重重要性采样来计算路径样本的权重，同时纳入这些样本既通过 BSDF 采样、又通过这种面积采样被采样的概率。对于间接光照显著的场景，这种方法能将方差降低多少、效率提升多少？如果用户标记了贡献很小或没有贡献的表面，或者未使用多重重要性采样，会造成多大的负面影响？研究这一方法的推广形式：随着渲染的进行，自动学习哪些对象是重要的间接光照来源，从而用户无需提前提供这些信息。

+ 实现一种路径引导算法，例如 Müller 及其合作者（Müller 等人 2017；Müller 2019）或 Reibold 等人（2018）所开发的算法。对于间接光照变化剧烈的场景，你的方法能将误差降低多少？对于光照较为平滑的场景，它又有何影响？


