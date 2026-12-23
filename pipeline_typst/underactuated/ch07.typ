// 第 7 章 动态规划
#import "template.typ": *

#pagebreak(weak: true)

= 第 7 章 动态规划

在第 2 章中，我们花了一些时间思考简单摆的相图，并提出了一个挑战：能否设计一种非线性控制器来#emph[重塑]相图，只用非常有限的驱动，使直立不动点达到全局稳定？如果有足够的执行器且转矩不受限制，基于反馈抵消的解决方案（例如反转重力）可以取得很好的效果，但也可能需要不必要的巨大控制量。针对体操机器人和小车-摆系统给出的基于能量的起摆控制解决方案要有吸引力得多，但需要一些巧思，而且可能无法推广到更复杂的系统。这里，我们探讨另一种方法：利用计算最优控制直接综合反馈控制器。

== 7.1 将控制器设计表述为优化问题

本章将介绍最优控制。#emph[强化学习]是机器学习中对最优控制的称呼；我们将在本笔记的后面的内容中讨论机器学习的视角。最优控制之所以强大，原因有很多。首先也是最重要的一点，它非常通用------无论对于全驱动还是欠驱动、线性还是非线性、确定性还是随机、连续还是离散的系统，它都能同样出色地描述控制目标。其次，它允许以简洁的方式描述可能非常复杂的期望行为，将控制目标表示为一个标量目标函数（加上一组约束）。最后，也是最重要的一点，最优控制非常适合数值求解。对于那些希望获得较为严格论述的读者，\[70\] 是关于这一内容的极好参考；对于那些希望获得更易读材料的读者，\[71\] 是一份优秀的（免费）参考资料。

最优控制的基本思想是将控制目标表述为对标量代价函数的#emph[长期]优化。让我们通过考虑一个甚至比简单摆还要简单的系统，来介绍这些基本概念。

#ubox("例", [双积分器的最优控制表述])[
考虑“双积分器”系统

#ueq($ dot.double(q) = u \, quad \| u \| lt.eq 1 . $)

如果你想为这个系统建立一个力学类比（我总是这样做），可以把它想象成一块单位质量的砖块，在无摩擦表面上沿 $x$ 轴运动，控制输入提供一个水平力 $u$。任务是设计一个控制系统 $u = pi \( upright(bold(x)) \, t \)$、$upright(bold(x)) = \[ q \, dot(q) \]^T$，使砖块调节至 $upright(bold(x)) = \[ 0 \, 0 \]^T$。

#ufig-box([#image("figures/double_integrator_brick.svg", width: 70%)], caption: [双积分器：无摩擦表面上单位质量的物块。])

为了用最优控制来表述这个控制系统设计问题，我们必须定义一个标量目标函数，用以评估从每个初始条件 $\( upright(bold(x))_0 \, t_0 \)$ 出发运行各候选控制策略 $pi \( upright(bold(x)) \, t \)$ 时的长期性能，并列出必须满足的约束。对于驱动双积分器到达原点的任务，可以设想多种能够完成任务的最优控制表述，例如：

#list(
  [最短时间：$min_pi t_f \,$，约束条件为 $upright(bold(x)) \( t_0 \) = upright(bold(x))_0 \,$ $upright(bold(x)) \( t_f \) = upright(bold(0)) .$],
  [二次型代价：$min_pi integral_(t_0)^oo \[ upright(bold(x))^T \( t \) upright(bold(Q)) upright(bold(x)) \( t \) \] d t \,$ $upright(bold(Q)) succ 0$。]
)

第一种是带约束的优化表述，其优化目标是时间；第二种则在每一时刻根据状态偏离原点的距离累积惩罚（权重由矩阵 $upright(bold(Q))$ 定义），因此鼓励轨迹更直接地趋向目标，但代价可能是需要更长时间才能到达目标。事实上，二次型代价会使系统以指数方式趋近目标，而最短时间表述则会在有限时间内到达目标。需要注意的是，这些优化问题要具有有限代价且存在定义明确的最优解，需要满足一些条件：对于最短时间问题，我们必须能够在有限时间内将系统驱动到原点；对于二次型代价，对所有初始条件，（无限）代价积分都必须收敛到有限值。幸运的是，双积分器系统满足这两个条件，因为它是#link("acrobot.html#stabilizable")[可镇定的]且#link("acrobot.html#controllability")[可控的]，因此能够在有限时间内被驱动到原点。

需要注意的是，输入限制 $\| u \| lt.eq 1$ 也是使该问题适定所必需的；否则，两种优化都会得到使用无穷大控制输入、以无限快速度趋近目标的最优策略。除了输入限制，另一种常见的限制控制作用的方法是增加一个额外的输入（或“作用力”）二次型代价，例如 $integral \[ upright(bold(u))^T \( t \) upright(bold(R)) upright(bold(u)) \( t \) \] d t \,$ $upright(bold(R)) succ 0$。这一代价可以添加到上述任一形式中。在本章末尾的例题中，我们将详细考察其中许多形式。
]

最优控制有着悠久的历史，其最初动机是在特定应用中实现峰值性能，例如为工厂中的取放机械臂规划最短时间路径。但正是这种方法的#emph[通用性]（人们可以用相似的工具为几乎任何任务编程），使得基于优化、乃至如今基于机器学习的控制，成为先进机器人控制系统开发的主流方式。

#ubox("例", [双积分器的最小时间问题])[
为了获得更多直观认识，我们来非正式地推导带输入约束的双积分器最小时间问题的解。

#ueq($ "minimize"_pi quad & t_f\
upright("subject to") quad & upright(bold(x)) \( t_0 \) = upright(bold(x))_0 \,\
 & upright(bold(x)) \( t_f \) = upright(bold(0)) \,\
 & dot.double(q) \( t \) = u \( t \) \,\
 & \| u \( t \) \| lt.eq 1 . $)

你预期最优控制器会表现出什么行为？

你的直觉可能会告诉你：在控制输入受限的情况下，物块要在最短时间内到达目标，最好的做法是朝目标方向以最大加速度加速，直到到达某个临界点，然后刹车，以便恰好停在目标处。这称为\* Bang-Bang \*（ bang-bang ）控制策略；对于输入有界的系统，这类策略往往是最优的，而且事实上它对双积分器确实最优，不过我们要发展出更多工具后才会证明这一点。

我们来详细推导这种 Bang-Bang 策略。首先，可以确定这样一组状态：从这些状态出发，当完全制动时，系统恰好停在原点。先考虑 $q \( 0 \) < 0$ 且 $dot(q) \( 0 \) > 0$ 的情形，此时“刹车”意味着 $u = - 1 .$。对运动方程积分，得到

#ueq($ dot.double(q) \( t \) = u = - 1 \,\
dot(q) \( t \) = dot(q) \( 0 \) - t \,\
q \( t \) = q \( 0 \) + dot(q) \( 0 \) t - 1 / 2 t^2 . $)

将 $t = dot(q) \( 0 \) - dot(q)$ 代入解中，可以发现系统轨迹是抛物线弧：

#ueq($ q = - 1 / 2 dot(q)^2 + c_(-) \, $)

其中 $c_(-) = q \( 0 \) + 1 / 2 dot(q)^2 \( 0 \)$。

#ufig-box([#image("figures/double_integrator_orbits.svg", width: 80%)], caption: [系统在 $u = -1$ 时的两条解曲线。])

类似地，当 $u = 1$ 时，其解为 $q = 1 / 2 dot(q)^2 + c_(+)$，其中 $c_(+) = q \( 0 \) - 1 / 2 dot(q)^2 \( 0 \)$。

也许其中最重要的轨迹是那些直接经过原点的轨迹（例如 $c_(-) = 0$）。按照我们最初的推理，如果对于任意 $q$，系统的速度都低于这个 $dot(q)$，那么最优的做法就是猛踩油门（$u = - upright("sgn") \( q \)$）。如果它的速度高于我们已经求出的 $dot(q)$，那么最佳做法仍然是刹车；但系统不可避免地会冲过原点，不得不返回。我们可以用下面的方式概括这一策略：

#ueq($ u = cases(delim: "{", + 1 \, & upright("if ") \( dot(q) < 0 upright(" and ") q lt.eq 1 / 2 dot(q)^2 \) upright(" or ") \( dot(q) gt.eq 0 upright(" and ") q < - 1 / 2 dot(q)^2 \) \,, 0 \, & upright("if ") q = 0 upright(" and ") dot(q) = 0 \, upright(" or"), - 1 \, & upright("otherwise.")) $)

#ufig-box([#image("figures/double_integrator_mintime_policy.svg", width: 80%)], caption: [最小时间双积分器问题的候选最优（砰-砰）策略。])

我们可以展示一些最优解的轨迹：

#ufig-box([#image("figures/double_integrator_mintime_orbits.svg", width: 80%)], caption: [采用最优策略时系统的解轨迹。])

为完整起见，我们可以通过求出到达切换面所需的时间，再加上沿切换面运动到目标所花费的时间，来计算到达目标的最优时间。经过一些代数运算，你会发现，到达目标的时间 $J \( upright(bold(x)) \)$ 为

#ueq($ J \( upright(bold(x)) \) = cases(delim: "{", 2 sqrt(1 / 2 dot(q)^2 - q) - dot(q) \, & upright("for ") u = + 1 upright(" regime") \,, 0 \, & upright("for ") u = 0 \,, dot(q) + 2 sqrt(1 / 2 dot(q)^2 + q) \, & upright("for ") u = - 1 \,) $)

其图像如下：

#ufig-box([#image("data/shot_double_integrator_mintime_cost_to_go.png", width: 78%)], caption: [采用砰-砰策略时到达原点所需的时间。])

注意，“到达原点的时间函数”在状态上是连续的（尽管不光滑），即使策略本身是不连续的。
]

=== 7.1.1 可加代价

在我们开始发展最优控制的理论和算法工具时，会发现有些问题表述比其他表述容易处理得多。一个重要的例子是，使用#emph[可加代价]来表述目标函数可以带来显著的简化，因为它们往往能导出递归解。在可加代价表述中，一条轨迹的长期目标可以写成

#ueq($ integral_0^T ell \( x \( t \) \, u \( t \) \) d t \, $)

其中 $ell \( \)$ 是瞬时代价（也称为“运行代价”），而 $T$ 可以是有限实数或 $oo$。如果一个问题规定中的 $T$ 有限，我们称之为“有限时域”问题；如果为 $T = oo$，则称之为“无限时域”问题。无限时域问题及其解往往更加优雅，但必须小心，确保对于最优控制器，该积分收敛（通常通过设定一个可实现的目标，使机器人能够不再累积代价；或者让代价随时间增加而折扣／衰减至零）。

我们在上面的双积分器例子中考虑的“二次型代价”表述，显然可以写成可加代价的形式。乍看之下，我们的“最短时间”表述似乎不属于这种形式，但实际上，利用无限时域和瞬时代价，我们可以将它写成可加代价问题：

#ueq($ ell \( x \, u \) = cases(delim: "{", 0 & upright("if ") x = 0 \,, 1 & upright("otherwise.")) $)

在接下来的几章中，我们将考察求解最优控制问题的多种方法。本章余下部分将重点讨论可加代价问题，以及通过#emph[动态规划]求解这些问题的方法。

== 7.2 作为图搜索的最优控制

对于状态和动作均连续的系统，动态规划是一组围绕可加代价最优控制问题展开的理论思想。对于状态和动作均为有限离散集合的系统，动态规划还代表一组非常高效的数值#emph[算法]，可以计算出最优反馈控制器。你们中的许多人可能之前已经接触过它，当时是作为图搜索工具来介绍的。

设想你有一个有向图，其中包含状态（或节点）${ s_1 \, s_2 \, . . . } in S$，以及与边相关联、标记为 ${ a_1 \, a_2 \, . . . } in A$ 的“动作”，如下面这个简单例子所示：

#ufig-box([#image("figures/graph_search.svg", width: 70%)], caption: [一个简单的有向图。])

我们再假设每条边都有一个相关的权重或代价，用 $ell \( s \, a \)$ 表示处于状态 $s$ 并采取动作 $a$ 的代价。此外，我们用下面的式子表示转移“动力学”：

#ueq($ s \[ n + 1 \] = f \( s \[ n \] \, a \[ n \] \) . $)

例如，在上面的图中，$f \( s_1 \, a_1 \) = s_2$。

在有向图上寻找（或近似寻找）从起点到目标的最优路径，有许多算法。在动态规划中，关键洞见在于：我们可以通过递归求解每个节点的#emph[最优剩余代价]（运行最优控制器时将累积的代价），来找到从每个节点出发的最短路径；我们将从每个节点到目标的该代价记为 $J^(*) \( s \)$。其中一种算法首先为所有 $s_i$ 初始化一个估计值 $hat(J)^(*) \( s \) = 0$，然后执行如下迭代算法：

#ueqno($ forall i quad hat(J)^(*) \( s_i \) arrow.l.double min_(a in A) \[ ell \( s_i \, a \) + hat(J)^(*) \( f \( s_i \, a \) \) \] . $, "(7.1)")

这一记号假设更新 $f \( s \, a \)$ 和代价 $ell \( s \, a \)$ 对每个状态-动作对都有定义；对于任何缺失的动作，我们可以在每个状态添加自转移，并规定其在目标状态的代价为零，在其他任何状态的代价足够高。在软件中，$hat(J)^(*) \( s \)$ 可以表示为一个维数等于离散状态数量的向量，而方程 (7.1) 给出了整个向量的更新方法。这个算法恰如其分地被称为#emph[价值迭代]，它保证收敛到最优代价函数，误差不超过一个常数因子 $hat(J)^(*) arrow.r J^(*) + c$ \[72\]，而且实际收敛速度很快。通常，更新以#emph[批量]方式进行------例如，一次性更新所有 $i$ 的估计值------但众所周知，只要每个状态最终都被无限频繁地更新，逐个更新状态的#emph[异步]版本也会收敛。

价值迭代是一个极其简单的算法，但它完成的事情却相当了不起：通过迭代计算单步代价，它能高效地求出最优策略从#emph[每个]状态出发的长期代价。一旦知道了最优代价函数，就可以很容易地提取出最优策略 $a = pi^(*) \( s \)$：

#ueqno($ pi^(*) \( s_i \) = "argmin"_a \[ ell \( s_i \, a \) + J^(*) \( f \( s_i \, a \) \) \] . $, "(7.2)")

这是一个简单的算法，但通过一个例子来体验它，可以帮助我们建立直觉。

#ubox("例", [网格世界])[
想象一个机器人生活在一个网格（有限状态）世界中 \[73\]。机器人想要到达目标位置，但必须绕过带有障碍物的格子（在下面的动画中表示为红色坑）。机器人可以向上、下、左、右移动，也可以不移动。允许在单步中沿对角线移动（例如同时向上和向右）。

#ufig-box([#image("data/shot_grid_world.png", width: 78%)], caption: [网格世界最小时间问题。目标状态的代价为 0，障碍格代价为 10，其余每格代价为 1。第一帧显示单步代价，后续各帧显示反复应用值迭代更新（7.1）直至收敛的过程。])

一如既往，我鼓励你运行笔记本，并亲自尝试修改代码：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/grid_world.ipynb")[在 Colab 中打开笔记本]
]

#utodo[用于连续状态空间图近似的图/文本。]

#ubox("例", [双积分器的动态规划])[
你可以在 Drake 中对双积分器运行价值迭代（使用重心插值将连续状态空间离散化，我们将在下文介绍）：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/on_a_mesh.ipynb")[在 Colab 中打开笔记本]

请务必花些时间亲自修改代码，尝试不同的代价函数。
]

让我们花一点时间来体会这件事有多么了不起。我们求解二重积分器最优控制器的方法并不算困难，但需要一些力学直觉和微分方程求解。最终得到的策略并不简单------它是带有抛物线切换面的 bang-bang 控制。价值迭代算法并不直接使用这些内容------它只是一种用于图搜索的简单算法。但令人惊叹的是，它只需很短的计算时间，就能生成几乎完全相同的策略。

需要指出的是，由于离散化误差，计算得到的策略与我们推导出的最优策略#emph[确实]存在一些差异。我们将在习题中请你探讨这些差异。

然而，这种数值解法的真正价值在于：与我们对二重积分器采用的解析解法不同，几乎无需任何修改，我们就可以将同一算法应用于任意数量的动力学系统。现在让我们把它应用到简单摆上，而简单摆是无法用解析方法处理的。

#ubox("例", [简单摆的动态规划])[
你可以在 Drake 中对简单摆运行价值迭代（同样使用重心插值），方法如下：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/on_a_mesh.ipynb")[在 Colab 中打开笔记本]

同样，你可以通过自行编辑代码，轻松尝试不同的代价函数。
]

== 7.3 连续动态规划

我觉得图搜索算法作为第一步非常令人满意，但很快就会因使用它所需的离散化所带来的局限而感到沮丧。在许多情况下，我们可以做得更好；设计出能够更自然地处理连续动力学系统的算法。我们将在本节探讨这些扩展。

=== 7.3.1 哈密尔顿--雅可比--贝尔曼方程

需要理解的是，价值迭代方程，即方程 (7.1) 和 (7.2)，不仅仅是一种算法。它们也是最优性的充分条件：如果我们能构造出满足这些方程的 $J^(*)$ 和 $pi^(*)$，那么 $pi^(*)$ 必定是最优控制器。对于连续系统，也有一组类似的条件。对于系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$ 和无限时域可加代价 $integral_0^oo ell \( upright(bold(x)) \, upright(bold(u)) \) d t \,$，我们有：

#ueqno($ 0 = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] \, $, "(7.3)")

#ueqno($ pi^(*) \( upright(bold(x)) \) = "argmin"_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] . $, "(7.4)")

方程 7.3 被称为 #emph[Hamilton-Jacobi-Bellman]（HJB）方程。（注：严格来说，Hamilton-Jacobi 方程是一种偏微分方程，其#emph[时间导数]依赖于关于状态的一阶偏导数，这在有限时间推导中可以得到；方程 7.3 是 Hamilton-Jacobi 方程的稳态解。）\[74\] 将这些方程作为动力学离散时间近似的极限给出了非正式推导，并给出了著名的“充分性定理”。\[74\] 讨论的是有限时域情形；我在此将其修改为无限时域情形的一种特定形式。

#ubox("定理", [HJB 充分性定理 #emph[（非正式表述）]])[
考虑系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$ 和无限时域可加代价 $integral_0^oo ell \( upright(bold(x)) \, upright(bold(u)) \) d t$，其中 $f$ 和 $ell$ 为连续函数，且 $ell$ 是严格正定函数，仅在唯一状态 $upright(bold(x))^(*)$ 处取零。假设 $J \( upright(bold(x)) \)$ 是 HJB 方程的解：$J$ 在 $upright(bold(x))$ 中连续可微，并满足

#ueq($ 0 = min_(upright(bold(u)) in U) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] \, quad upright("for all ") upright(bold(x)) . $)

进一步假设 $J \( upright(bold(x)) \)$ 正定，且 $pi \( upright(bold(x)) \)$ 对所有 $upright(bold(x))$ 都是极小化算子。那么，在关于解的存在性和有界性的一些技术条件下，可得 $J \( upright(bold(x)) \) - J \( upright(bold(x))^(*) \)$ 是最优代价函数，而 $pi$ 是最优策略。

以下是来自与 #link("http://www.mit.edu/~ameg/")[Sasha Megretski] 个人交流的一个更正式的版本。给定开子集 $Omega subset bb(R)^n$、选定元素 $x^(*)$、子集 $U subset bb(R)^m$、连续函数 $f : med Omega times U arrow.r bb(R)^n$、$g : med Omega times U arrow.r \[ 0 \, oo \)$、连续可微函数 $V : med Omega arrow.r \[ 0 \, oo \)$，以及函数 $mu : med Omega arrow.r U$，使得 $g \( x \, u \)$ 严格正定，即对于每个满足 $lim_(k arrow.r oo) g \( x_k \, u_k \) = 0$ 的向量序列 $x_k in Omega$、$u_k in U$（$k = 1 \, 2 \, dots.h$），都有 $lim_(k arrow.r oo) x_k = x^(*)$；由下式定义的函数 $g_V : med Omega times U arrow.r bb(R)$

#ueqno($ g_V \( x \, u \) = g \( x \, u \) + frac(d V \( x \), d x) f \( x \, u \) \, $, "(7.5)")

非负，且每当 $u = mu \( x \)$ 时取零；对于每个 $x_0 in Omega$，方程组

#ueqno($ dot(x) \( t \) = f \( x \( t \) \, u \( t \) \) \, med x \( 0 \) = x_0 med \( upright("i.e.,") med x \( t \) = x_0 + integral_0^t f \( x \( tau \) \, u \( tau \) d tau \) $, "(7.6)")

#ueqno($ u \( t \) = mu \( x \( t \) \) \, $, "(7.7)")

至少具有一个分段连续解 $x : med \[ 0 \, oo \) arrow.r Omega$、$u : med \[ 0 \, oo \) arrow.r U$。那么，对于每个 $x_0 in Omega$，泛函

#ueq($ J \( x \, u \) = integral_0^oo g \( x \( t \) \, u \( t \) \) d t \, $)

定义在满足 (7.6) 的所有分段连续对 $\( x \, u \)$ 的集合上，在 (7.6)、(7.7) 的每个分段连续解处都取得其最小值 $V \( x_0 \) - V \( x^(*) \)$。

#strong[证明。] 首先，注意到对于所有满足 (7.6) 的分段连续 $\( x \, u \)$，

#enum(numbering: "(I)",
  [由 (7.5)，$ integral_0^T g \( x \( t \) \, u \( t \) \) d t = V \( x_0 \) - V \( x \( T \) \) + integral_0^T g_V \( x \( t \) \, u \( t \) \) d t \; #h(2em) \( 7.8 \) $],
  [每当 $J \( x \, u \) < oo$ 时，存在一个正数序列 $T_k$、$k = 1 \, 2 \, dots.h$、$T_k arrow.r + oo$，使得 $g \( x \( T_k \) \, u \( T_k \) \) arrow.r 0$；根据假设 (a)，这意味着当 $k arrow.r oo$ 时，$x \( T_k \) arrow.r x^(*)$。]
)

特别地，对于方程 (7.6) 的一个分段连续解 $\( x \, u \)$，若还满足方程 (7.7)，则条件 (I) 意味着

#ueq($ integral_0^T g \( x \( t \) \, u \( t \) \) d t = V \( x_0 \) - V \( x \( T \) \) lt.eq V \( x_0 \) . $)

由于上界 $V \( x_0 \)$ 不依赖于 $T$，且 $g \( x \( t \) \, u \( t \) \) gt.eq 0$ 非负，我们得出结论

#ueq($ integral_0^oo g \( x \( t \) \, u \( t \) \) d t < oo . $)

因此观察结论 (\*\*) 适用，并且对于相应的 $T_k$，

#ueq($ J \( x \, u \) & = integral_0^oo g \( x \( t \) \, u \( t \) \) d t = lim_(k arrow.r oo) integral_0^(T_k) g \( x \( t \) \, u \( t \) \) d t\
 & = lim_(k arrow.r oo) V \( x_0 \) - V \( x \( T_k \) \) = V \( x_0 \) - V \( x^(*) \) . $)

此外，由于 $g$ 非负，不等式 $V \( x_0 \) gt.eq V \( x^(*) \)$ 必须对每个 $x_0 in Omega$ 成立。

为完成证明，对于方程 (7.6) 的任意一个分段连续解，方程 (7.8) 与 $g_V$ 的非负性共同意味着

#ueq($ J \( x \, u \) = integral_0^T g \( x \( t \) \, u \( t \) \) d t gt.eq V \( x_0 \) - V \( x \( T \) \) . $)

当 $J \( x \, u \) < oo$ 时，将其应用于 $T = T_k$，其中 $T_k$ 如观察结论 (II) 中所述，并令 $k arrow.r oo$（以及 $x \( T_k \) arrow.r x^(*)$）趋于极限，得到 $J \( x \, u \) gt.eq V \( x_0 \) - V \( x^(*) \)$。$square.stroked$
]

也可以在不同的假设下证明充分性。这里采用这些特定假设，是为了确保 $J \( upright(bold(x)) \( 0 \) \) < oo$ 能推出 $upright(bold(x)) \( t \) arrow.r upright(bold(x))^(*)$。正如 Sasha 所说：“如果没有类似的条件，各种反例都会冒出来。”

作为验证最优性的工具，HJB 方程实际上出乎意料地易于使用：无需进行任何积分，我们就能验证无限时域目标函数的最优性；只需检查最优代价函数 $J^(*)$ 的一个导数条件。让我们在双积分器示例中看看这一点如何体现。

#ubox("例", [双积分器的 HJB 方程])[
考虑使用二次型代价，将双积分器（这次不施加输入限制）调节到原点的问题：

#ueq($ ell \( upright(bold(x)) \, upright(bold(u)) \) = q^2 + dot(q)^2 + u^2 . $)

我断言（不作推导），该目标函数的最优控制器为

#ueq($ pi \( upright(bold(x)) \) = - q - sqrt(3) dot(q) . $)

为让你相信这确实最优，我给出了以下代价函数：

#ueq($ J \( upright(bold(x)) \) = sqrt(3) q^2 + 2 q dot(q) + sqrt(3) dot(q)^2 . $)

取

#ueq($ frac(partial J, partial q) = 2 sqrt(3) q + 2 dot(q) \, #h(2em) frac(partial J, partial dot(q)) = 2 q + 2 sqrt(3) dot(q) \, $)

我们可以写出

#ueq($ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) = q^2 + dot(q)^2 + u^2 + \( 2 sqrt(3) q + 2 dot(q) \) dot(q) + \( 2 q + 2 sqrt(3) dot(q) \) u $)

这是关于 $u$ 的凸二次函数，因此我们可以通过找到使关于 $u$ 的梯度为零的点，来求其关于 $u$ 的最小值。

#ueq($ frac(partial, partial u) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] = 2 u + 2 q + 2 sqrt(3) dot(q) . $)

令其等于 $0$ 并求解 $u$，得到：

#ueq($ u^(*) = - q - sqrt(3) dot(q) \, $)

从而确认我们的策略 $pi$ 实际上就是使目标最小的策略。将 $u^(*)$ 代回 HJB 方程，可以发现右侧确实化简为零。希望这能让你信服！
]

注意，针对双积分器的最短时间问题，求取剩余时间的 HJB 还会表明：只要该梯度有定义，HJB 就得到满足。这无疑为我们的 bang-bang 策略的最优性增添了证据，但由于 $frac(partial J, partial upright(bold(x)))$ 并非处处有定义，它实际上并不满足上述充分定理的要求。既然尖点在最优价值函数中很常见，可以说充分定理中要求 $frac(partial J, partial upright(bold(x)))$ 处处有定义这一假设，使得我们当前的表述非常弱。

=== 7.3.2 求解使代价最小的控制

要将 HJB 真正用于算法，我们仍面临一些障碍。第一个障碍是对 $upright(bold(u))$ 的最小化。当动作集是离散的时，就像图搜索版本那样，我们可以对每一个可能的动作计算一步代价加上代价函数，然后直接取最优者。但对于连续动作空间，一般而言，我们不能依靠评估有限个可能的 $upright(bold(u))$ 来找到使代价最小的控制。

但并非毫无办法。在前述二次代价双积分器例子中，我们能够用代价函数显式表示使代价最小的 $upright(bold(u))$。事实证明，对于我们感兴趣的许多问题，这一策略确实可行，即使系统（它是给定的）或代价函数（我们可以自由选择，但它应当具有足够的表达能力）变得更加复杂。

回想一下，我已经试图让你们相信，我们感兴趣的大多数系统都是#emph[控制仿射]的，例如，我可以写成

#ueq($ f \( upright(bold(x)) \, upright(bold(u)) \) = f_1 \( upright(bold(x)) \) + f_2 \( upright(bold(x)) \) upright(bold(u)) . $)

通过将运行代价函数限制为如下形式，我们还可以进一步简化：

#ueq($ ell \( upright(bold(x)) \, upright(bold(u)) \) = ell_1 \( upright(bold(x)) \) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) \, #h(2em) upright(bold(R)) = upright(bold(R))^T succ 0 . $)

在我看来，这一限制并不十分严格------我发现自己在选择写出的许多代价函数都可以表示为这种形式。基于这些假设，我们可以将 HJB 写成

#ueq($ 0 = min_(upright(bold(u))) \[ ell_1 \( upright(bold(x)) \) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + frac(partial J, partial upright(bold(x))) \[ f_1 \( upright(bold(x)) \) + f_2 \( upright(bold(x)) \) upright(bold(u)) \] \] . $)

由于这是关于 $upright(bold(u))$ 的正定二次函数，如果系统对 $upright(bold(u))$ 没有任何约束，那么我们可以对右端求梯度，以闭式求出使代价最小的 $upright(bold(u))$：

#ueq($ frac(partial, partial upright(bold(u))) = 2 upright(bold(u))^T upright(bold(R)) + frac(partial J, partial upright(bold(x))) f_2 \( upright(bold(x)) \) = 0 \, $)

并令其等于零，从而得到

#ueq($ upright(bold(u))^(*) = - 1 / 2 upright(bold(R))^(- 1) f_2^T \( upright(bold(x)) \) frac(partial J, partial upright(bold(x)))^T . $)

如果输入存在线性约束，例如力矩限制，那么更一般地，可以在任意给定的 $upright(bold(x))$ 处将其求解为一个二次规划问题。

能够以闭形式求出最优动作，也有助于为数值最优控制生成基准问题，因为它可用于“逆向最优控制” \[75\]。

#ubox("例", [三次多项式的逆向最优控制])[
考虑如下形式的一维系统 $dot(x) = f_1 \( x \) + x u \,$，以及运行代价函数 $ell \( x \, u \) = x^2 + u^2 .$。最优策略为 $u^(*) = - 1 / 2 x frac(partial J^(*), partial x) \,$，由此得到 HJB

#ueq($ 0 = x^2 - 1 / 4 x^2 \[ frac(partial J^(*), partial x) \]^2 + frac(partial J^(*), partial x) f_1 \( x \) . $)

选取 $J^(*) \( x \) = x^2$，我们发现，当 $f_1 \( x \) = - 1 / 2 x + 1 / 2 x^3$ 且 $u^(*) = - x^2 .$ 时，这就是代价函数
]

如果我们的系统不是控制仿射的，或者我们确实需要在 $upright(bold(u))$ 上指定一个并非简单二次函数的瞬时代价函数，情况会怎样？如果目标是生成类似价值迭代的迭代算法，那么一种常见方法是在 $upright(bold(u))$ 中对 HJB 作（正定）二次近似，并在算法的每次迭代中更新该近似。这一广泛的方法通常称为#emph[微分动态规划]（参见 \[76\]）。

=== 7.3.3 $J^(*)$ 的数值解

在价值迭代算法中使用 HJB 的另一个主要障碍是，估计的最优代价函数 $hat(J)^(*)$ 必须以某种方式用有限组数字表示，但我们尚不清楚它可能采用什么形式。事实上，从双积分器最短时间问题的时间函数解可知，即使对于非常简单的动力学和目标函数，该函数也可能需要是非光滑的。

对 $hat(J)^(*)$------定义在状态空间上的标值函数------进行参数化的一种自然方法，是在网格上定义其取值。这种方法使得算法与用于求解其他偏微分方程（PDE）的相当成熟的数值方法联系紧密，例如有限元建模或流体动力学中出现的那些方程。然而，一个重要区别是：我们的 PDE 存在于状态空间的维度中，而其他学科中的许多#link("https://en.wikipedia.org/wiki/Types_of_mesh")[网格表示]都是针对二维或三维空间优化的。此外，我们的 PDE 在状态空间中某些位置可能是不连续的（或至少其梯度是不连续的），而这些位置事先并不知道。

如今，另一种自然的选择是使用神经网络，或类似的、参数丰富的#link("https://en.wikipedia.org/wiki/Function_approximation")[函数逼近器]来表示 $J^(*)$。这在#link("http://rail.eecs.berkeley.edu/deeprlcourse/")[强化学习]中很常见，我们将在本书后文进一步讨论。

==== 7.3.3.1 带函数逼近的价值迭代

如果我们用有限参数化的函数 $hat(J)_(bold(alpha))^(*)$ 来逼近 $J^(*)$，其参数向量为 $bold(alpha)$，那么这立即引出了许多重要问题。如果真实的代价函数并不属于预先指定的函数类------例如，不存在满足所有 $upright(bold(x))$ 的充分条件的 $bold(alpha)$------那么我们或许可以转而构造一个代价函数，尽可能贴近最优性条件。但我们如何选择代价函数至关重要。所有状态中的误差都同样重要吗？例如，在平衡一个体操机器人（Acrobot）时，相比某个极少访问的状态，精确表示直立状态附近的代价函数想必更重要。即使我们能定义一个满意的代价函数，那么在这种更一般的情形下，我们能否对算法的收敛性作出任何判断？

首先，让我们考虑对价值迭代更新进行最小二乘逼近。

在价值迭代更新中使用最小二乘解，有时称为#emph[拟合价值迭代]，其中 $upright(bold(x))_k$ 是从连续空间中抽取的一定数量的样本；对于离散时间系统，下式的迭代近似解

#ueq($ J^(*) \( upright(bold(x))_0 \) = min_(u \[ dot.op \]) sum_(n = 0)^oo ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \,\
upright(" s.t. ") upright(bold(x)) \[ n + 1 \] = f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, upright(bold(x)) \[ 0 \] = upright(bold(x))_0 $)

变为

#ueqno($ J_k^d = min_(upright(bold(u))) \[ ell \( upright(bold(x))_k \, upright(bold(u)) \) + hat(J)_alpha^(*) \( f \( upright(bold(x))_k \, upright(bold(u)) \) \) \] \, $, "(7.9)")

#ueqno($ bold(alpha) arrow.l.double "argmin"_(bold(alpha)) sum_k \( hat(J)_(bold(alpha))^(*) \( upright(bold(x))_k \) - J_k^d \)^2 . $, "(7.10)")

由于期望值 $J_k^d$ 依赖于当前对代价函数的猜测，我们将迭代应用这一价值迭代算法，直到（有希望）获得一定的数值收敛。

请注意，(7.10) 中的更新与对下式进行最小二乘优化#emph[并不完全]相同

#ueq($ sum_k \( hat(J)_(bold(alpha))^(*) \( upright(bold(x))_k \) - min_(upright(bold(u))) \[ ell \( upright(bold(x))_k \, upright(bold(u)) \) + hat(J)_alpha^(*) \( f \( upright(bold(x))_k \, upright(bold(u)) \) \) \] \)^2 \, $)

因为在这个方程中，$alpha$ 会同时影响 $hat(J)^(*)$ 的两次出现。而在 (7.10) 中，我们通过将 $J_k^d$ 视为固定的期望值来切断这种依赖关系；这个版本在实践中表现更好。在深度强化学习文献中，我们通过使用一个“目标网络”以类似方式切断这种依赖关系，其权重 $beta \,$ 的更新速度比 $alpha :$ 更慢

#ueq($ sum_k \( hat(J)_(bold(alpha))^(*) \( upright(bold(x))_k \) - min_(upright(bold(u))) \[ ell \( upright(bold(x))_k \, upright(bold(u)) \) + hat(J)_beta^(*) \( f \( upright(bold(x))_k \, upright(bold(u)) \) \) \] \)^2 . $)

对于非线性函数逼近器，(7.10) 中对 $alpha$ 的更新通常通过多步（随机）梯度下降来近似。

==== 7.3.3.2 线性函数逼近器

一般来说，使用通用函数逼近器时，价值迭代的收敛性与精度保证相当弱。不过，对于#emph[线性函数逼近器]这一特殊情形，我们确实有一些结果。线性函数逼近器采用如下形式：

#ueq($ hat(J)_(bold(alpha))^(*) \( upright(bold(x)) \) = sum_i alpha_i psi_i \( upright(bold(x)) \) = bold(psi)^T \( upright(bold(x)) \) bold(alpha) \, $)

其中，$bold(psi) \( upright(bold(x)) \)$ 是一个可能包含非线性特征的向量。常见的特征包括多项式、径向基函数，或网格上使用的大多数插值方案。线性函数逼近器的显著特点是，能够精确求解 $bold(alpha)$，从而在最小二乘意义下最优地表示目标函数。对于线性函数逼近器，这很简单：

#ueq($ bold(alpha) arrow.l.double mat(delim: "[", bold(psi)^T \( upright(bold(x))_1 \); dots.v; bold(psi)^T \( upright(bold(x))_K \))^(+) mat(delim: "[", J_1^d; dots.v; J_K^d) \, $)

其中，$""^(+)$ 记号表示 Moore-Penrose 伪逆。一种“深度学习理论”认为，我们可以把深度网络视为线性函数逼近器（随机初始化的权重使最后一个隐藏层成为一个丰富的随机基向量，再线性组合得到输出），这或许可以解释它们为何能迅速获得零训练误差，随后基于隐式正则化缓慢调整特征。

在有限状态和动作的情形下，已知采用线性函数逼近器的拟合价值迭代会收敛到全局最优的 $bold(alpha)^(*)$\[77\]。\[78\] 扩展了这些结果，并处理连续状态-动作情形。\[79\] 给出了对演员-评论家算法的重要推广，我们很快会讨论这一点。要在实践中实现收敛，可能需要注意一些微妙之处。#link("lqr.html#fvi")[在下一章]中，我们将看到为什么即使对于无限时域问题，指数折扣代价函数也常常有助于价值迭代收敛。

==== 7.3.3.3 网格上的价值迭代

假设我们使用一个包含 $K$ 个网格点 $upright(bold(x))_k$ 的网格，在该状态空间上近似代价函数。我们希望执行如下价值迭代更新：

#ueqno($ forall k \, hat(J)^(*) \( upright(bold(x))_k \) arrow.l.double min_(upright(bold(u))) \[ ell \( upright(bold(x))_k \, upright(bold(u)) \) + hat(J)^(*) \( f \( upright(bold(x))_k \, upright(bold(u)) \) \) \] \, $, "(7.11)")

但必须处理这样一个事实：$f \( upright(bold(x))_k \, upright(bold(u)) \)$ 得到的下一状态可能并不直接位于网格点上。网格上的大多数插值方案都可以写成附近网格点处数值的某种加权组合，例如：

#ueq($ hat(J)^(*) \( upright(bold(x)) \) = sum_i beta_i \( upright(bold(x)) \) hat(J)^(*) \( upright(bold(x))_i \) \, quad sum_i beta_i = 1 $)

其中 $beta_i$ 是第 $i$ 个网格点的相对权重。我们在 Drake 中实现了重心插值\[80\]。取网格点 $i$ 处的代价函数估计 $alpha_i = hat(J)^(*) \( upright(bold(x))_i \)$，可以看出，这恰好是采用线性函数近似的拟合价值迭代的一个重要特例。此外，假设 $beta_i \( upright(bold(x))_i \) = 1 \,$（例如，在#emph[某个网格点处]对插值有贡献的只有该网格点自身的值），则式 (7.11) 中的更新恰好就是最小二乘更新（并且实现了零误差）。这就是你在上文已经尝试过的价值迭代示例所使用的表示方法。

==== 7.3.3.4 神经拟合价值迭代

当然，当今最流行的函数逼近器基于神经网络。对于这类通用性更强的逼近器，我们无法精确求解最小二乘更新 (7.10)，而是尝试最小化损失函数：在每次迭代时，用几步（随机）梯度下降来优化。在实践中，我们可以使用任何标准优化器（下面的示例默认使用 Adam\[81\]）。

对于机器人学中的价值迭代，什么样的神经网络架构效果最好？AlphaGo famously 使用了卷积网络\[82\]；在这里，网络可以将棋盘状态表示为图像，并且某种平移等变性的概念是合理的。但在机器人学的“深度”强化学习中，当网络的输入是状态向量时，标准选择是使用简单的多层感知机，就像我在下面示例中所使用的那样。对于旋转坐标，我们通常不会直接输入 $theta$，而是同时输入 $sin theta$ 和 $cos theta .$

在神经网络软件方面，我在这些笔记中将主要使用 \[PyTorch\]（https:\/\/pytorch.org/）。但对于这里将考虑的小型问题（小型神经网络和适中的训练批量），在 Python 与 PyTorch 之间来回切换、尤其是使用 GPU 的开销，超过了其大部分收益。我还在 Drake 中实现了一个简单的、基于 CPU 的 `MultilayerPerceptron`，它可以直接用于 `Systems` 框架，并会在合适的时候使用它。我的目标是同时提供两种方法的示例，以便你自行选择。

#ubox("例", [神经拟合价值迭代])[
让我们尝试用神经网络复现前面的双积分器价值迭代示例：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/mlp.ipynb")[在 Colab 中打开笔记本]
]

#ubox("例", [连续神经拟合价值迭代])[
#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/mlp.ipynb")[在 Colab 中打开笔记本]
]

\[83\] 中有关于连续神经拟合价值迭代的优秀工作。\[84\] 给出了我最近见过的、使用神经网络求解 HJB 的一些最完整且最有说服力的结果，并推荐了若干架构调整和优化训练技巧，这些调整和技巧可能会带来显著差异。

==== 7.3.3.5 连续时间系统

对于具有连续时间动力学的系统，为了求解，我必须揭示一个此前为简化记号而一直隐藏的细节。让我们考虑一个有限时域问题：

#ueq($ min_(upright(bold(u)) \[ dot.op \]) sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \,\
upright(" s.t. ") upright(bold(x)) \[ n + 1 \] = f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, upright(bold(x)) \[ 0 \] = upright(bold(x))_0 $)

当时域有限时，最优代价函数和最优策略通常都可能依赖于时间（如果邮局在下午 5 点关门，那么你在下午 4:55 采取的行动可能与下午 4 点采取的行动大不相同）。

计算方法是沿时间逆向求解这个#emph[时变代价函数]：

#ueq($ J^(*) \( upright(bold(x)) \, N \) = min_(upright(bold(u))) ell \( upright(bold(x)) \, upright(bold(u)) \)\
J^(*) \( upright(bold(x)) \, n - 1 \) = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + J^(*) \( f \( upright(bold(x)) \, upright(bold(u)) \) \, n \) \] . $)

即使在无限时域情形下，实际上也可以将价值迭代更新的收敛理解为：沿时间逆向求解这个时变代价函数，直到达到稳态解（即无限时域解）。这有助于理解为什么只有当最优代价函数有界时，价值迭代才会收敛。

现在考虑连续时间版本。这里同样有一个时变代价函数，$J^(*) \( upright(bold(x)) \, t \) .$ 现在

#ueq($ frac(d J^(*), d t) = frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial t) \, $)

我们的充分条件是

#ueq($ 0 = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial t) \] . $)

但由于 $frac(partial J^(*), partial t)$ 不依赖于 $upright(bold(u))$，我们可以将其提到 $min$ 之外，并写出（真正的）HJB：

#ueq($ - frac(partial J^(*), partial t) = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] . $)

求解此问题的标准数值方法 \[85\] 是在网格上近似 $hat(J)^(*) \( upright(bold(x)) \, t \)$，然后沿时间逆向积分这些方程（若目标是求无限时域解，则一直积分到收敛）。如果对于网格点 $upright(bold(x))_i$，我们有 $alpha_i \( t \) = hat(J)^(*) \( upright(bold(x))_i \, t \)$，那么：

#ueq($ - dot(alpha)_i \( t \) = min_(upright(bold(u))) \[ ell \( upright(bold(x))_i \, upright(bold(u)) \) + frac(partial J^(*) \( upright(bold(x))_i \, t \), partial upright(bold(x))) f \( upright(bold(x))_i \, upright(bold(u)) \) \] \, $)

其中，偏导数通过网格上合适的有限差分近似来估计；通常还会在右端加入一些“黏性”项，以增强数值稳健性；例如可参见 Lax-Friedrichs 格式 \[85\]（第 5.3.1 节）。

在应用控制领域（至少在机器人学中），最引人注目且最持续地使用数值 HJB 解的实践，可能来自#link("http://hybrid.eecs.berkeley.edu/index.html")[伯克利的 Claire Tomlin 团队]。他们的工作利用了#link("https://www.cs.ubc.ca/~mitchell/ToolboxLS/")[Ian Mitchell 的 Level Set Toolbox]，该工具箱采用上图以卡通方式展示的技术，在笛卡尔网格上求解 Hamilton-Jacobi 偏微分方程，甚至将双积分器的最短时间问题作为教程示例收录其中\[86\]。

#utodo[试着直接对四次目标函数运行 snopt]

== 7.4 扩展

#utodo[有限时域／时变动力学或代价。]

对于我们目前介绍的基本形式，还有许多很好的扩展。我在这里尝试列出其中最重要的一些。本课程也有不少学生探索了非常有趣的扩展；例如，\[87\]研究了利用矩阵补全的思想，对（离散状态）价值函数施加低秩结构，从而在只更新很小一部分状态的情况下获得良好的估计。

=== 7.4.1 折扣代价与平均代价形式

在本章中，我们主要关注最小化无限时域的运行代价之和。每当写出一个无限和（或积分）时，都应立即追问这个和是否收敛于有限值。对于许多控制问题，它确实收敛------例如，如果我们将目标点处的代价设为零，并且控制器能够在有限时间内将系统驱动到目标点，或者以快于代价累积速度的指数速率趋近目标点。然而，一旦进入近似最优控制的领域，我们就可能遇到问题。例如，如果我们对动力学进行离散状态和离散动作近似，离散化系统可能无法#emph[精确]到达零代价目标点。

规避这一问题的一种常见方法，是在积分代价中加入指数折扣因子。这是一种自然的选择，因为它保留了贝尔曼方程的递归结构。在离散时间中，其形式为

#ueq($ min_(upright(bold(u)) \[ dot.op \]) sum_(n = 0)^oo gamma^n ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, $)

由此得到贝尔曼方程

#ueq($ J^(*) \( upright(bold(x)) \) = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + gamma J^(*) \( f \( upright(bold(x)) \, upright(bold(u)) \) \] . $)

在连续时间中，我们有\[88\]

#ueq($ min_(upright(bold(u))) \( dot.op \) integral_0^oo e^(- t / tau) ell \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t \, $)

由此得到相应的 HJB：

#ueq($ 1 / tau J^(*) \( upright(bold(x)) \) = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] . $)

需要提醒一点：这个折扣因子#emph[确实]会改变最优策略，而且它也并非没有隐患。我们将针对 LQR 问题详细推导一个折扣代价的具体例子，并看到折扣控制器恰好等同于一个假定被控对象比实际更稳定的控制器。我们有可能为折扣代价找到一个最优控制器，但它本身却是不稳定的。

一种更鲁棒的替代方案是考虑平均代价的表述……（详细内容即将补充！）

=== 7.4.2 有限马尔可夫决策过程的随机控制

采用动态规划与可加代价的最优控制方法，其最令人惊叹的特点之一，就是它能以相对轻松的方式推广到随机系统的优化。

对于离散系统，我们可以通过为边添加依赖于动作的转移概率来推广图中的动力学。这个新的动力系统称为马尔可夫决策过程（MDP），我们完全用转移概率来表述其动力学

#ueq($ Pr \( s \[ n + 1 \] = s' \| s \[ n \] = s \, a \[ n \] = a \) . $)

对于离散系统，这 simply 就是一张很大的查找表。系统每次执行所付出的代价现在是一个随机变量，因此我们将控制目标表述为优化期望代价，例如

#ueqno($ J^(*) \( s \[ 0 \] \) = min_(a \[ dot.op \]) E \[ sum_(n = 0)^oo ell \( s \[ n \] \, a \[ n \] \) \] . $, "(7.12)")

注意，还有许多其他可能的目标，例如最小化最坏情况误差，但期望代价之所以特殊，是因为它保持了动态规划递推：

#ueq($ J^(*) \( s \) = min_a E \[ ell \( s \, a \) + J^(*) \( s' \) \] = min_a \[ ell \( s \, a \) + sum_(s') Pr \( s' \| s \, a \) J^(*) \( s' \) \] . $)

值得注意的是，如果我们用这些最优性条件来构造价值迭代算法

#ueq($ hat(J) \( s \) arrow.l.double min_a \[ ell \( s \, a \) + sum_(s') Pr \( s' \| s \, a \) hat(J) \( s' \) \] \, $)

那么该算法具有与确定性系统对应算法同样强的收敛保证。而且其计算成本基本上并没有增加！

在本文后续内容中，我们将继续发展一套通用得多的#link("robust.html")[随机控制与鲁棒控制]工具。

==== 7.4.2.1 确定性连续状态价值迭代的随机解释

这里有一个特别值得注意的观察。假设控制输入是离散的，动力学也是离散时间的，但状态空间是连续的。回忆上文描述的网格上拟合值迭代算法。事实上，所得更新与将系统视为离散状态 MDP、并用 $beta_i$ 表示转移到状态 $upright(bold(x))_i$ 的概率时完全相同！这揭示了离散化对解的影响------这里的离散化误差会导致一种类似于向相邻节点扩散概率的扩散效应。

=== 7.4.3 线性规划动态规划

对于离散 MDP，值迭代是一种神奇的算法，因为它简单，但已知能够收敛到全局最优解 $J^(*)$。不过，还有其他重要的算法；其中最重要的一种是使用线性规划的求解方法。这种表述提供了另一种视角，但对于某些问题实例，它也可能更易推广，甚至更高效。

回忆式 (7.1) 中的最优性条件。如果将代价函数表示为向量 $J_i = J \( s_i \)$，那么这些最优性条件可以改写为向量形式：

#ueqno($ upright(bold(J)) = min_a \[ upright(bold(ell)) \( a \) + upright(bold(T)) \( a \) upright(bold(J)) \] \, $, "(7.13)")

其中 $ell_i \( a \) = ell \( s_i \, a \)$ 是代价向量，$T_(i \, j) \( a \) = Pr \( s_j \| s_i \, a \)$ 是转移概率矩阵。取 $upright(bold(J))$ 为决策变量向量，并将式 (7.13) 替换为以下约束：

#ueqno($ forall a \, upright(bold(J)) lt.eq upright(bold(ell)) \( a \) + upright(bold(T)) \( a \) upright(bold(J)) . $, "(7.14)")

显然，对于有限的 $a$，这是一个有限的线性约束列表，并且对于任何满足这些约束的向量 $upright(bold(J))$，都有 $upright(bold(J)) lt.eq upright(bold(J))^(*)$（逐元素成立）。现在写出线性规划：

#ueq($ "maximize"_(upright(bold(J))) quad upright(bold(c))^T upright(bold(J)) \,\
upright("subject to") quad forall a \, upright(bold(J)) lt.eq upright(bold(ell)) \( a \) + upright(bold(T)) \( a \) upright(bold(J)) \, $)

其中 $c$ 是任意正向量。该问题的解为 $upright(bold(J)) = upright(bold(J))^(*)$。

或许更有趣的是，这种方法可以推广到线性函数逼近器。采用上文记法的向量形式，现在我们有一个特征矩阵 $bold(Psi)_(i \, j) = psi_j^T \( upright(bold(x))_i \)$，并且可以写出线性规划：

#ueqno($ "maximize"_(bold(alpha)) quad upright(bold(c))^T bold(Psi) bold(alpha) \, $, "(7.15)")

#ueqno($ upright("subject to") quad forall a \, bold(Psi) bold(alpha) lt.eq upright(bold(ell)) \( a \) + upright(bold(T)) \( a \) bold(Psi) bold(alpha) . $, "(7.16)")

这一次，解不一定是最优的，因为 $bold(Psi) bold(alpha)^(*)$ 只是对 $upright(bold(J))^(*)$ 的近似，而 $upright(bold(c))$ 各元素的相对值（称为“状态相关性权重”）可以决定不同特征 \[89\] 的近似紧密程度。

#utodo[在此添加一个例子；或许还可以引用习题集中的问题。]

=== 7.4.4 平方和动态规划

在某些情况下，动态规划的线性规划方法可以扩展到连续状态和连续动作，并提供强有力的保证。这一方法自然延续了我们在后续一章中对李雅普诺夫函数的研究，并建立在该章所开发的计算工具之上。你可以选择#link("lyapunov.html#adp")[提前阅读]。

== 7.5 习题

#ubox("习题 1", [折扣与价值迭代的收敛性])[
让我们考虑离散时间、离散状态和离散动作版本的价值迭代：

#ueqno($ hat(J)^(*) \( s_i \) arrow.l.double min_(a in A) \[ ell \( s_i \, a \) + hat(J)^(*) \( f \( s_i \, a \) \) \] \, $, "(7.17)")

它为无限时域代价函数 $sum_(n = 0)^oo ell \( s \[ n \] \, a \[ n \] \) .$ 找到最优策略

#enum(numbering: "(a)",
  [如果 $J^(*)$ 是真正的最优代价函数，证明任何解 $hat(J)^(*) = J^(*) + c$（其中 $c$ 是任意常数标量）都是该价值迭代更新的不动点。],
  [即使估计的代价函数偏差了一个常数因子，控制器仍然是最优的吗？]
)

令人意外的是，加入折扣因子可以解决这个问题。考虑无限时域折扣代价：$sum_(n = 0)^oo gamma^n ell \( s \[ n \] \, a \[ n \] \)$，其中 $0 < gamma lt.eq 1$ 是折扣因子。相应的价值迭代更新为

#ueqno($ hat(J)^(*) \( s_i \) arrow.l.double min_(a in A) \[ ell \( s_i \, a \) + gamma hat(J)^(*) \( f \( s_i \, a \) \) \] . $, "(7.18)")

为简化起见，假设存在一个状态 $s_i$，它在最优策略下是零代价不动点；例如 $ell \( s_i \, pi^(*) \( s_i \) \) = 0$ 和 $f \( s_i \, pi^(*) \( s_i \) \) = s_i$。

#enum(numbering: "(a)", start: 3,
  [当 $gamma < 1$ 时，$hat(J)^(*) = J^(*) + c$ 仍然是价值迭代更新的不动点吗？请给出推导过程。]
)
]

#ubox("习题 2", [选择代价函数])[
#ufig-box([#image("figures/exercises/choosing_cost.svg", width: 50%)], caption: [以速度 $v$ 在直路上行驶的自动驾驶汽车。])

上图展示了一辆在直路上以恒定速度 $v > 0$ 行驶的自动驾驶汽车。设 $x$ 为汽车沿道路方向的（纵向）位置，$y$ 为它到中心线的（横向）距离，$theta$ 为中心线与运动方向之间的夹角。唯一的控制作用是转向角速度 $u$，其取值范围限制在区间 $\[ u_(upright("min")) \, u_(upright("max")) \]$ 内（其中 $u_(upright("min")) < 0$ 和 $u_(upright("max")) > 0$）。我们用简单的运动学模型描述汽车动力学：

#ueq($ dot(x) & = v cos theta \,\
dot(y) & = v sin theta \,\
dot(theta) & = u . $)

设 $upright(bold(x)) = \[ x \, y \, theta \]^T$ 为状态向量。为优化汽车轨迹，我们考虑二次目标函数

#ueq($ J = integral_0^oo \[ upright(bold(x))^T \( t \) upright(bold(Q)) upright(bold(x)) \( t \) + R u^2 \( t \) \] d t \, $)

其中 $upright(bold(Q))$ 是常数半正定（因而是对称）矩阵，$R$ 是非负常数标量（注意这里允许 $R = 0$）。

#enum(numbering: "(a)",
  [假设我们唯一的目标是让汽车与中心线之间的距离 $y$ 尽可能小，并且尽可能快地实现，而不考虑其他任何因素。你会如何选择 $upright(bold(Q))$ 和 $R$？],
  [如果你将上一点中的权重 $upright(bold(Q))$ 和 $R$ 都乘以任意正系数 $alpha$，汽车的行为会如何变化？],
  [第 (a) 问中的代价函数可能很容易导致过度急转弯。你会增大 $upright(bold(Q))$ 或 $R$ 中的哪个元素来缓解这个问题？],
  [乡村道路的路边比中央更滑。这类目标函数（二次型目标函数）是否足够丰富，能够包含一种随汽车偏离中心线距离增大而增强的急转弯惩罚？],
  [对于这种动力学模型和目标函数，你是否会选择严格正定的权重矩阵 $upright(bold(Q))$（与希望汽车完成的任务无关）？为什么？]
)
]

#ubox("习题 3", [病态最优控制问题])[
在本习题中，我们将看到看似简单的代价函数如何产生出人意料的结果。考虑单积分器系统 $dot(x) = u$，其初始状态为 $x \( 0 \) = 0$。我们希望找到使看似无害的代价函数最小的控制信号 $u \( t \)$：

#ueq($ J = integral_0^T x^2 \( t \) + \( u^2 \( t \) - 1 \)^2 d t \, $)

其中 $T$ 为有限值。为此，我们考虑由 $tau > 0$ 参数化的#link("https://en.wikipedia.org/wiki/Square_wave")[方波]控制：

#ueq($ u_tau \( t \) = {1 & upright("if") & t in \[ 0 \, tau \) union \[ 3 tau \, 5 tau \) union \[ 7 tau \, 9 tau \) union dots.h.c\
- 1 & upright("if") & t in \[ tau \, 3 tau \) union \[ 5 tau \, 7 tau \) union \[ 9 tau \, 11 tau \) union dots.h.c . $)

#enum(numbering: "(a)",
  [对于哪些状态 $x$ 和输入 $u$，运行代价 $ ell \( x \, u \) = x^2 + \( u^2 - 1 \)^2 $ 等于零？],
  [现在考虑两个控制信号 $u_(tau_1) \( t \)$ 和 $u_(tau_2) \( t \)$，其中 $tau_1 = tau_2 \/ 2$。两者中哪一个的代价 $J$ 更低？（提示：先画出在这两个控制信号作用下系统状态 $x \( t \)$ 的变化草图。）],
  [当 $tau$ 越来越小时，代价 $J$ 会如何变化？最优控制信号是什么样子？你能用有限带宽的控制器实现它吗？]
)
]

#ubox("习题 4", [具有二次代价的线性系统])[
考虑标量控制微分方程

#ueq($ dot(x) = x + u \, $)

以及无限时域代价函数

#ueq($ J = integral_0^oo \[ 3 x^2 \( t \) + u^2 \( t \) \] d t . $)

正如我们将在#link("lqr.html")[线性二次型调节器一章]中看到的，此类问题的最优代价函数具有 $J^(*) = S x^2$ 的形式。不难看出，这反过来意味着最优控制器具有 $u^(*) = - K x$ 的形式。

#enum(numbering: "(a)",
  [假设你将表达式 $J^(*) = S x^2$ 代入该问题的 HJB 方程，求解 $S$，并得到 $S lt.eq 0$。这个结果是否会让你警铃大作？解释你的答案。],
  [利用 HJB 充分性定理，推导 $S$ 和 $K$ 的最优值。],
  [使用数字控制器时，我们通常必须对系统的动力学进行采样，并用离散时间模型加以近似。引入时间步长 $h > 0$，将动力学离散化为 $ frac(x \[ n + 1 \] - x \[ n \], h) = x \[ n \] + u \[ n \] \, $，将目标函数离散化为 $ h sum_(n = 0)^oo \( 3 x^2 \[ n \] + u^2 \[ n \] \) . $。以下表达式中的一个是该离散化问题正确的代价函数 $J_h^(*) \( x \)$。你能在不求解离散时间 HJB 方程的情况下识别出它吗？请解释你的答案。$J_h^(*) \( x \) = S_h x^4$，其中 $S_h = 3 + h + sqrt(6) h^2$。$J_h^(*) \( x \) = S_h x^2$，其中 $S_h = 1 + 2 h + 2 sqrt(h^2 + h + 1)$。$J_h^(*) \( x \) = S_h x^2$，其中 $S_h = 3 + 2 h^2 + sqrt(h^2 + h + 2)$。]
)
]

#ubox("习题 5", [最小时间问题的价值迭代])[
在本习题中，我们分析价值迭代算法的性能，考虑将其应用于双积分器的最小时间问题。在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/exercises/minimum_time.ipynb")[这个 Python 笔记本]中，你可以找到进行这项分析所需的一切。请花时间通读该笔记本并理解其中的代码，然后回答以下问题。

#enum(numbering: "(a)",
  [在笔记本“价值迭代策略的性能”一节的末尾，我们绘制了双积分器在价值迭代策略闭环控制下的状态轨迹，以及由此产生的控制信号。状态空间轨迹是否遵循我们在示例中见过的理论最优二次曲线弧？我们从价值迭代中得到的控制策略是否是 bang-bang 策略？换句话说，控制信号是否 exclusively 取值于集合 ${ - 1 \, 0 \, 1 }$？请用几句话解释出现这种行为的原因。],
  [在笔记本的“价值迭代算法”一节中，增加 $q$ 轴和 $dot(q)$ 轴上的节点数，以细化价值迭代所使用的状态空间网格。这样能解决你在第 (a) 点中看到的问题吗？],
  [在笔记本的最后一节中，实现示例中的理论最优控制策略，并利用所绘制的图形验证闭环系统的行为符合预期。]
)
]

#ubox("习题 6", [动态规划的线性规划])[
在本习题中，我们使用线性规划求解动态规划，考虑将其应用于网格世界。在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/exercises/lp_dp.ipynb")[这个 Python 笔记本]中，你将编写一个线性规划，用于求解网格世界中的最优代价函数。
]

#ubox("习题 7", [用于摆起立的连续拟合价值迭代])[
在本习题中，我们将针对一个具有连续动作和连续状态的连续时间系统实现价值迭代。我们将通过训练神经网络来近似价值函数，从而实现这一目标。你将完全在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/dp/exercises/pendulum_cvi.ipynb")[这个 Python 笔记本]中工作，实现连续动态规划一节所描述的算法。
]

#ubox("习题 8", [价值迭代更新的顺序])[
批量价值迭代所使用的批量贝尔曼更新如下：

#ueq($ forall i in \| S \| quad hat(J)^(*) \( s_i \) arrow.l min_(a in A) \[ l \( s_i \, a \) + hat(J)^(*) \( f \( s_i \, a \) \) \] $)

批量贝尔曼更新由 $\| S \|$ 个独立的贝尔曼更新组成，在算法的每次迭代中执行。在本问题中，我们使用以下到达目标的代价：

#ueq($ l \( s_i \, a \) = { 0 & upright("if ") s_i = s_5\
1 & upright("else") } $)

#enum(numbering: "(a)",
  [假设我们用图 $G = \( V \, E \)$ 表示动力学，其中顶点表示状态，边表示可用的动作/状态转移。对以下有向无环图（DAG），计算批量价值迭代表直至收敛，并计算独立贝尔曼更新的总次数。注意：无需计入检查收敛所需的更新。#image("figures/exercises/order_of_value_iteration_updates.svg", width: 55%)],
  [假设我们采用手动指定的更新顺序进行异步价值迭代。为上述图给出一个能使收敛所需的独立贝尔曼更新次数最少的更新顺序，并计算独立更新的总次数。注意：无需计入检查收敛所需的更新。],
  [将部分 (b) 中的更新顺序推广到具有单个起始节点和单个目标节点的任意 DAG：用第 $n$ 次迭代中更新的状态集合来定义第 $n + 1$ 次迭代中要更新的状态集合。注意：请用状态集合而非单个状态（异步价值迭代中的定义方式）来迭代描述更新序列，因为这样可以简化对更新序列的描述。],
  [假设我们将部分 c) 中的动力学图类别扩展到允许存在环。取该类图的一个实例，并应用价值迭代得到最优价值函数。与该价值函数相关联的最优策略能否包含环？请解释你的答案。],
  [（可选，不计分）假设我们在异步价值迭代中均匀采样状态（每次以随机顺序更新一个 $i$）。异步价值迭代以比批量价值迭代更少的贝尔曼更新总次数收敛的概率是多少？]
)
]

