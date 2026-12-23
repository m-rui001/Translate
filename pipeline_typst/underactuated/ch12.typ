// 第 12 章 基于采样的运动规划
#import "template.typ": *

#pagebreak(weak: true)

= 第 12 章 基于采样的运动规划

“运动规划”是一个相当宽泛的术语，几乎必然涵盖我们已经讨论过的动态规划、反馈设计和轨迹优化算法。然而，还有一些我们尚未讨论的算法和思想，它们源于将运动规划表述为一个搜索问题------例如，在无法全部装入内存的图中搜索一条从起点到终点的路径。为了处理机器人学中常见的连续域，这些算法往往依赖随机采样。

本章的目标是将这些额外的工具加入我们的工具箱。对于机器人学而言，当规划问题在几何上十分复杂（例如机器人在三维空间中绕开障碍物），或优化地形高度非凸时，它们将发挥尤为宝贵的作用，因为在这些问题中，我们此前研究过的非线性轨迹优化表述可能会严重受困于局部极小值。这些算法中有许多最初是为离散或纯运动学规划问题开发的；本章的一个主题，就是使它们能够适用于具有动力学约束（包括欠驱动系统）的系统的各种改造。

\[180\] 是一本非常出色的书，既全面介绍规划算法，也专门讨论运动规划算法。

== 12.1 大规模增量搜索

几十年来，许多人工智能研究者认为，创造智能机器的途径是收集庞大的知识本体，然后进行非常高效的搜索。这段波澜壮阔的历史中有一些著名例子，包括塞缪尔的西洋跳棋程序、自动定理证明、\[Cyc\]（https:\/\/en.wikipedia.org/wiki/Cyc），以及下国际象棋的 \[Deep Blue\](https:\/\/en.wikipedia.org/wiki/Deep\_Blue\_(chess\_computer)）。

事实上，得益于数十年的研究，人工智能中的规划算法也已达到令人瞩目的规模，能够高效利用启发式方法和分解技术，求解规模惊人的大型规划实例。自 1998 年以来，国际自动规划与调度会议（ICAPS）一直在举办#link("https://www.icaps-conference.org/competitions/")[常规规划竞赛]，这些竞赛有助于统一#link("https://en.wikipedia.org/wiki/Planning_Domain_Definition_Language")[问题描述格式]，并对当前最先进水平进行基准测试。

这些算法主要关注逻辑/离散规划（尽管它们确实支持“对象”，因此可以具有某种开放词汇表）。在本讲义中，这些方法与我们在介绍#link("dp.html#graph_search")[作为图搜索的动态规划]时讨论的离散状态、离散动作、离散时间规划问题最为接近。动态规划是一种非常高效的算法，可以求出从#emph[每一个]状态出发的代价函数，但如果我们只需要找到从单个起始状态到目标的一条（最优）路径，就有可能做得更好。特别是，为了能够处理规模非常大的规划实例，一个关键思想是“增量式”搜索，它可以避免将整个图（其规模通常呈指数增长，有时甚至是无限的）存入内存。

是否有可能保证在不访问每个节点的情况下，找到一条从起点到目标的最优路径？可以！事实上，推动这些增量式算法的关键见解之一，是使用#link("https://en.wikipedia.org/wiki/Admissible_heuristic")[可采纳启发式]来引导搜索------即一个近似代价函数，并保证它永远不会高估实际的代价函数。一个很好的例子是在道路地图上搜索路线------从起点到目标的欧几里得距离（“直线距离”）保证永远不会高估实际的行进代价（即沿道路行驶的代价）。利用这类启发式的最著名搜索算法之一可能是 #link("https://en.wikipedia.org/wiki/A*_search_algorithm")[A\*]。在机器人学中，我们经常使用在线规划扩展，例如 #link("https://en.wikipedia.org/wiki/D*")[D\* 和 D\*-Lite]。

离散 A\* A\* 算法求解由顶点 $v in V$ 定义的图上的最短路径问题，其中有源顶点 $v_s$、目标顶点 $v_t$，以及由函数 `GetSuccessors(`$v_i$`)` 隐式定义的（加权）边，该函数返回从 $v$ 可达的顶点集合。我们还定义：$g \( v \)$ 是从 $v_s$ 到 $v$ 的最优 “cost to come”（到达代价），$h \( v \)$ 是从 $v$ 到 $v_t$ 的最优 “cost to go”（剩余代价），$f \( v \) = g \( v \) + h \( v \)$ 是从 $v_s$ 到 $v_t$ 且被约束必须经过 $v$ 的最优路径的代价。我们还将路径 $p$ 定义为一串顶点（由图中的边连接），以 $v_s$ 开始。于是我们可以为 $p$ 定义 cost-to-come 与 cost-to-go：$tilde(g) \( p \)$ 是遍历路径 $p$ 的代价，$tilde(h) \( v \)$ 是从 $v$ 到 $v_t \,$ $tilde(f) \( p \) = tilde(g) \( p \) + tilde(h) \( v \)$ 的最优剩余代价的 #emph[“启发式”] 近似，其中 $v$ 是序列 $p$ 的最后一个顶点。我们称启发式为 #emph[admissible]（可容许），如果它从不高估剩余代价：

#ueq($ tilde(h) \( v \) lt.eq h \( v \) \, forall v in V . $)

利用这些定义，A\* 算法可以写成如下：$p = \[ v_s \]$#emph[当前路径]~$S = { v_s : p }$ #emph[“已访问”字典]~$Q . upright("insert") \( p \)$ #emph[按最低 $tilde(f)$ 优先级排列的优先队列]~while not $Q . upright("empty") \( \)$: $p = Q . upright("pop") \( \)$~$u = p . upright("last") \( \)$~if $u = v_t \,$ then return $p$~for all $v in$ GetSuccessors$\( u \)$, where $v in.not p$:~$p' = upright("Path") \( p \, u \)$~if $v in.not S$ or $tilde(g) \( p' \) < tilde(g) \( S \[ v \] \) \,$:~$S \[ v \] = p'$~$Q . upright("insert") \( p' \)$~return failure A\* 有一个显著性质：如果 $tilde(h) \( v \)$ 是可容许启发式，那么 A\* 将永远不会扩展满足 $tilde(f) \( p \) > f \( v_s \) .$ 的路径。请花一分钟体会这一点！如果启发式 $tilde(h) \( v \)$ 是最优剩余代价，那么 A\* 只会访问位于最优路径上的顶点！不幸的是，这也意味着 A\* 会扩展图中所有满足 $tilde(f) \( p \) < f \( v_s \) .$ 的路径。更强的启发式会带来更高性能/更可扩展的搜索。

除了经验性能之外，人们还可能希望理解诸如 A\* 之类的增量式规划算法的若干特性。第一个是 #strong[completeness]（完备性）的概念；如果规划算法能保证在存在时找到从起点到目标的可行路径，则称其为完备的。第二个是 #strong[optimality]（最优性）的概念（指所返回解的最优性）；如果规划算法能保证找到最优路径，则称其为最优的。A\* 算法既完备又最优。

除了近似代价函数之外，还有许多其他启发式方法支撑着最先进的大规模逻辑搜索算法。另一个重要的方法是因子分解。以机器人学为例，考虑一个操作多个可能物体的机器人------合理的做法是先假设对某个物体的操作与其他物体无关，从而规划该操作，只有当最优规划最终导致两个物体的路径相交时才修改该规划。这些启发式方法在 Fast Downward 论文\[181\]中有很好的总结；多年来，Fast Downward 一直处于 ICAPS 规划竞赛的前沿。

如今深度学习中最引人注目的成功案例，仍然在利用规划。例如：DeepMind 的 \[AlphaGo\]（https:\/\/en.wikipedia.org/wiki/AlphaGo）和 \[AlphaZero\]（https:\/\/en.wikipedia.org/wiki/AlphaZero）将多年来在离散博弈中发展出的规划算法，特别是 #link("https://en.wikipedia.org/wiki/Monte_Carlo_tree_search")[蒙特卡洛树搜索（MCTS）]，与以策略和价值函数形式呈现的学习到的启发式方法相结合。探索如何将大语言模型（LLM）与规划相结合以支持更长期的推理，是一个极其活跃的研究领域。

== 12.2 概率路图（PRM）

我们如何将 A\* 这类强大的增量式算法推广到连续域中以进行运动规划？

正如这一领域的文献中通常的做法，让我们先从运动学规划问题入手；在这类问题中，我们只考虑位置（例如构型）$upright(bold(q))$，而不考虑速度或加速度。在该问题最简单的版本中，构型 $upright(bold(q))_1$ 与 $upright(bold(q))_2$ 之间任何无碰撞的路径都被视为可行。

如果我们选择对构型空间进行固定离散化，就像我在介绍动态规划时所用的那样，那么就会牺牲完备性（因而也牺牲最优性）。例如，构型空间中障碍物之间可能存在一条狭窄的走廊------路径可能存在，但很容易被固定离散化错过。因此，自然必须把离散化看作一个迭代过程，并从分析规划器在迭代次数趋于无穷时的完备性入手。我们用#emph[分辨率完备]（resolution complete）来描述这样一种算法：当分辨率变得任意精细时，它是完备的。可以借助一些较弱的假设，例如假设可行路径并非无限狭窄，来论证：一种不断提高分辨率直到找到解（如果解存在）的算法，会在有限次迭代内终止。

#utodo[固定离散化在狭窄通道中失效的示意图]

更流行的是一种变体，它实现起来甚至更简单，而且在实践中出人意料地有效。我们不再使用固定离散化，而是从构型空间上的均匀随机分布中采样点，并拒绝处于碰撞中的样本。对于任意邻居，只要到该邻居的直线路径无碰撞，我们就可以在图中添加边。这样，我们就能离线在构型空间上构建一个“概率路图”（probabilistic roadmap）\[182\]。在线阶段，当给定一个新的起点和一个新的目标时，我们只需把这些点连接到路图上，然后在图上用 A\* 进行规划。该算法在样本数趋于无穷时是完备的；我们用#emph[概率完备]（probabilistically complete）这个术语来描述它。

概率路图（PRM）PRM 算法将计算分为两个阶段：离线阶段构建路图，在线阶段利用该路图从新的起点找到通往新目标的路径。def BuildRoadmap(): #emph[\(离线)] $V$ = {}, $E$ = {} ~for k = 1 to K:~do { $upright(bold(q))$ = UniformRandom() } until $upright(bold(q))$ is collision-free~$V$.insert($upright(bold(q))$)~for all $upright(bold(q))$ in $V$:~for all $upright(bold(q))_n$ in NearestNeighbors($upright(bold(q))$, V):~if {$upright(bold(q)) \, upright(bold(q))_n$} is collision free:~$E$.insert({$upright(bold(q)) \, upright(bold(q))_n$}) return $V$, $E$ def FindPath($V$, $E$, $upright(bold(q))_s$, $upright(bold(q))_t$): #emph[\(在线“查询阶段”)] $V$.insert($upright(bold(q))_s$)~$E$.insert(shortest collision-free path from $upright(bold(q))_s$ to $V$)~$V$.insert($upright(bold(q))_t$)~$E$.insert(shortest collision-free path from $V$ to $upright(bold(q))_t$)~return DiscreteGraphSearch($V$, $E$, $upright(bold(q))_s$, $upright(bold(q))_t$)

#utodo[PRM 示例！]

PRM 是一个简单的想法，但在实践中却出奇地有效，至少可以说在 10 维以内是如此。该算法中开销最大的步骤是最近邻查询和碰撞检测查询------后者不仅要在采样的顶点上调用，还要在边上调用。候选边通常通过沿边密集采样并执行多次点碰撞检测查询来检查碰撞，但也确实存在具有更强保证的算法（参见 \[183\]）。高效的 PRM 实现会优化这些查询，并在 CPU 或 GPU 上并行化。在 TRI，我们已经有了优化过的实现，打算在 Drake 中开源，但不得不承认#link("https://github.com/RobotLocomotion/drake/issues/14431")[这个 issue] 已经开了很久了！

#ubox("例", [PRM 摆起一个摆的效果会怎么样？])[

]

=== 12.2.1 获得平滑的轨迹

即使是运动学运动规划，我们也可能希望施加动力学约束，要求路径连续可微（到某种程度），并且可能要满足速度、加速度或其他限制。

对 PRM 输出进行后处理。

#link("http://manipulation.mit.edu/trajectories.html#gcs")[基于 GCS 的运动学轨迹优化]（使用采样来生成区域）。

== 12.3 快速扩展随机树（RRT）

思考如何扩展 PRM 以适应动力学约束，会引出一个略有不同但也极为流行的算法，即 RRT。

#ubox("例", [用随机树进行规划])[
设包含该树的数据结构为 $cal(T)$。算法非常简单：

#list(
  [用起始状态初始化树：$cal(T) arrow.l upright(bold(x))_0$。],
  [在每次迭代中：从树 $cal(T)$ 中选取一个随机节点 $upright(bold(x))_(r a n d)$；从可行动作的分布中选取一个随机动作 $upright(bold(u))_(r a n d)$；计算动力学：$upright(bold(x))_(n e w) = f \( upright(bold(x))_(r a n d) \, upright(bold(u))_(r a n d) \)$。如果 $upright(bold(x))_(n e w) in cal(G)$，则终止，找到解了！否则将新节点加入树中，$cal(T) arrow.l upright(bold(x))_(n e w)$。]
)

可以证明，这个算法实际上是概率完备的。然而，如果没有强有力的启发式方法来指导选择待扩展的节点，它可能会极其低效。举一个简单的例子，考虑系统 $upright(bold(x)) \[ n \] = upright(bold(u)) \[ n \]$，其中 $upright(bold(x)) in bb(R)^2$ 且 $upright(bold(u))_i in \[ - 1 \, 1 \]$。我们从原点出发，并把目标区域设为 $forall i \, 15 lt.eq x_i lt.eq 20$。

尽管这个“稻草人”算法是概率完备的，但它显然并不高效。在扩展 1000 个节点之后，这棵树基本上就是一堆彼此叠在一起的节点：#image("figures/random_tree.svg", width: 70%)

我们离目标还差得远，而这还是一个特别简单的问题实例。
]

生成可行点树的想法具有明显的优势，但我们似乎失去了把某片空间区域标记为“已被充分探索”的能力。看来，要让随机化算法真正有效，我们至少需要某种启发式方法来促使节点散开并探索空间。

#ufig-box([#image("figures/rrt.svg", width: 70%)], caption: [RRT 扩展过程示意：从初始树出发，选择最近节点并向随机采样点扩展。])

#ufig-box([#image("figures/rrt_basic.svg", width: 90%)], caption: [RRT 在构型空间中生长出稠密搜索树的示例。])

#ufig-box([#image("figures/rrt_voronoi.svg", width: 90%)], caption: [搜索树的 Voronoi 区域划分。])

=== 12.3.1 含动力学的机器人的 RRT

=== 12.3.2 变体与扩展

RRT\*、RRT-sharp、RRTx 等

运动动力学 RRT#emph[、LQR-RRT(])

复杂度界与散布极限

== 12.4 分解方法

胞腔分解……

面向复杂环境的近似分解（例如 IRIS）

== 12.5 习题

#ubox("习题 1", [RRT 规划])[
在这个#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/planning/exercises/rrt_planning.ipynb")[笔记本]中，我们将为快速扩展随机树（RRT）编写代码。在此实现的基础上，我们还将实现 RRT\*------RRT 的一个收敛到最优解的变体。

#enum(numbering: "(a)",
  [实现 RRT],
  [实现 RRT\*]
)
]

