// 第 11 章 分布式与去中心化优化
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 分布式与去中心化优化

本章研究分布式与去中心化方法，它们使通过网络通信的计算主体能够协作求解一个优化问题。具体地，我们在如下计算设定中求解

$ argmin_(x in RR^p) r(x) + 1/n sum_(i=1)^n (f_i (x) + h_i (x)), $ <eq-dist-problem>

其中 $r, f_1, dots, f_n$ 是 CCP（且可邻近化）函数，$h_1, dots, h_n$ 是 CCP 且可微函数；一个服务器用 $r$ 进行计算，主体 $i = 1, dots, n$ 各自用 $f_i$ 与 $h_i$ 进行本地计算，服务器与各主体通过网络通信以求得（共享的）解 $x^?$。我们如下区分分布式方法与去中心化方法：分布式方法在网络中执行计算（更广的类），而去中心化方法在没有中心协调的情况下执行计算（其子类）。

分布式优化的一个应用是求解需要通过网络通信的计算机集群计算能力的超大规模优化问题。另一个应用是控制一组自主载具（如无人机）或无线传感器网络，其中各个主体基于自身与其他主体收集的数据作出实时决策。去中心化方法对这些设定很有效，因为它们降低了高昂的通信成本与延迟。

== 带中心化共识的分布式优化

本节研究基于 §2.7.4 共识技巧的分布式优化方法。首先给出两种基本分布式方法，然后介绍原分解与对偶分解技巧，它们使我们能把问题变换为适合基本分布式方法的形式。这些方法相对简单的中心化通信结构使我们能用 §2 的工具分析它们。

本节中，记 $C = {(x_1, dots, x_n) | x_1 = dots.c = x_n in RR^p}$ 为共识集；未加限定的指标 $i$ 默认取遍 $i = 1, dots, n$；并用横线记号表示关于 $i = 1, dots, n$ 的均值，如 $overline(x)^k = (1\/n)(x_1^k + dots.c + x_n^k)$ 与 $overline(g)^k = (1\/n)(g_1^k + dots.c + g_n^k)$。

=== 基本分布式方法

*分布式邻近梯度法。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) r(x) + 1/n sum_(i=1)^n h_i (x),$))

其中 $r$ 是 CCP 函数，$h_1, dots, h_n$ 是可微 CCP 函数。利用共识技巧，得到等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_n in RR^p) r(x_1) + 1/n sum_(i=1)^n h_i (x_i) quad "s.t." quad (x_1, dots, x_n) in C.$))

应用 FBS 并使用习题 2.29，得

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1\/2) = x^k - alpha nabla h_i (x^k); quad x^(k+1) = Prox_(alpha r)(1/n sum_(i=1)^n x_i^(k+1\/2)),$))

它等价于

#align(center, math.equation(block: true, numbering: none, $g_i^k = nabla h_i (x^k); quad x^(k+1) = Prox_(alpha r)(x^k - alpha overline(g)^k).$))

我们称该方法为分布式邻近梯度法。假设解存在、$h_1, dots, h_n$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则 $x^k -> x^?$。

该方法是分布式的，因为它在具有 $n$ 个计算主体与一个中心节点（如图 11.1）的设定中有一个在本地计算与中心化通信之间交替的分布式实现：(i) 每个主体独立计算 $g_i^k = nabla h_i (x^k)$；(ii) 各主体把 $g_i^k$ 发送给中心主体，中心主体计算其平均并执行涉及 $Prox_(alpha r)$ 的邻近梯度步，然后把 $x^(k+1)$ 广播给所有个体主体。步骤 (ii) 中对 $g_i^k$ 的平均进行中心化通信与计算，在并行计算文献中称为归约操作。

*分布式（中心化）ADMM/DRS。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) sum_(i=1)^n f_i (x),$))

其中 $f_1, dots, f_n$ 是 CCP 函数。利用共识技巧的一个变体，得到等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_n in RR^p, y in RR^p) sum_(i=1)^n f_i (x_i) quad "s.t." quad x_i = y.$))

把约束改写为适合 ADMM 的形式：

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_n in RR^p, y in RR^p) sum_(i=1)^n f_i (x_i) quad "s.t." quad mat(I, , ; , I, ; , , dots.down; , , , I) mat(x_1; x_2; dots.v; x_n) + mat(-I; -I; dots.v; -I) y = 0,$))

并应用 ADMM 得

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = argmin_(x_i in RR^p) {f_i (x_i) + ⟨u_i^k, x_i - y^k⟩ + alpha/2 norm(x_i - y^k)^2} = argmin_(x_i in RR^p) {f_i (x_i) + ⟨u_i^k - alpha y^k, x_i⟩ + alpha/2 norm(x_i)^2}; \
  y^(k+1) = argmin_y (sum_(i=1)^n (⟨u_i^k, x_i^(k+1) - y⟩ + alpha/2 norm(x_i^(k+1) - y)^2)) = 1/n sum_(i=1)^n (x_i^(k+1) + 1/alpha u_i^k); \
  u_i^(k+1) = u_i^k + alpha(x_i^(k+1) - y^(k+1)).$))

注意到 $u_1^k, dots, u_n^k$ 在初始迭代之后均值为 0，并消去 $y^k$，迭代简化为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_((1\/alpha) f_i)(overline(x)^k - (1\/alpha) u_i^k); quad u_i^(k+1) = u_i^k + alpha(x_i^(k+1) - overline(x)^(k+1)).$))

我们称该方法为分布式（中心化）ADMM。其收敛性由 ADMM 的收敛性推出。

分布式 ADMM 也是分布式的，因为它有一个在本地计算与中心化通信之间交替的分布式实现：(i) 每个主体用本地计算独立执行 $u_i^k$- 与 $x_i^(k+1)$-更新；(ii) 各主体协作通过归约计算 $overline(x)^(k+1)$。

或者等价地，我们可以对由共识技巧得到的问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_n in RR^p) delta_C (x_1, dots, x_n) + sum_(i=1)^n f_i (x_i)$))

应用 DRS，得

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1\/2) = Prox_((1\/alpha) f_i)(z_i^k); quad z_i^(k+1) = z_i^k - overline(z)^k + 2 overline(x)^(k+1\/2) - x_i^(k+1\/2).$))

这等价于前面陈述的分布式 ADMM。见习题 11.7。

=== 原分解技巧

原分解技巧通过把局部变量极小化掉来获得主问题。这是 §3.1 下确界后复合技巧的特例。

考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_i in RR^(p_i), y in RR^q) r(y) + 1/n sum_(i=1)^n f_i (x_i, y),$))

其中 $r, f_1, dots, f_n$ 是 CCP 函数。对固定的 $y in RR^q$，关于 $x_1, dots, x_n$ 的极小化分解为 $n$ 个极易并行的任务。我们称 $x_1, dots, x_n$ 为局部变量，称 $y$ 为耦合变量。令 $phi_i (y) = inf_(x_i in RR^(p_i)) f_i (x_i, y)$，得到等价的主问题

#align(center, math.equation(block: true, numbering: none, $argmin_(y in RR^q) r(y) + 1/n sum_(i=1)^n phi_i (y),$))

可以根据 $r, phi_1, dots, phi_n$ 的性质选择方法求解它。

例如，当 $r$ 可邻近化且 $phi_1, dots, phi_n$ 光滑时，可以应用邻近梯度法求解主问题：

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = Prox_(alpha r)(y^k - alpha/n sum_(i=1)^n nabla phi_i (y^k)).$))

利用习题 11.2，把该方法表达为

#align(center, math.equation(block: true, numbering: none, $x_i^? (y^k) in argmin_(x_i in RR^(p_i)) f_i (x_i, y^k); quad (0, g_i^k) in partial f_i (x_i^? (y^k), y^k); quad y^(k+1) = Prox_(alpha r)(y^k - alpha overline(g)^k),$))

只要 argmin 存在。该方法有分布式实现，因为计算 $g_i^k$ 的子问题可以分发。

当 $r$ 可邻近化但 $phi_1, dots, phi_n$ 不光滑时，可以应用 §7 的邻近次梯度法。使用分布式 ADMM/DRS 见习题 11.9 与 11.10。

#example[
  共同界问题。考虑如下设定：主体 $i = 1, dots, n$ 各自在约束 $g_i (x_i) <= y$（$<=$ 表示逐元素不等式）下降低其成本 $f_i (x_i)$，同时支付共同成本 $r(y)$：

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_i in RR^(p_i), y in RR^q) r(y) + sum_(i=1)^n f_i (x_i) quad "s.t." quad g_i (x_i) <= y.$))

  该问题等价于主问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(y in RR^q) r(y) + 1/n sum_(i=1)^n phi_i (y),$))

  其中

  #align(center, math.equation(block: true, numbering: none, $phi_i (y) = inf_(x_i in RR^(p_i)) (n f_i (x_i) + delta_({(x_i, y) | g_i (x_i) <= y})(x_i, y)).$))

  计算次微分 $partial phi_i (y)$ 见习题 11.6。
]

#example[
  资源共享问题。考虑如下设定：主体 $i = 1, dots, n$ 各自在总资源约束 $sum_(i=1)^n g_i (x_i) <= y$（$<=$ 表示逐元素不等式）下降低其成本 $f_i (x_i)$，同时支付共同成本 $r(y)$：

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_i in RR^(p_i), y in RR^q) r(y) + sum_(i=1)^n f_i (x_i) quad "s.t." quad sum_(i=1)^n g_i (x_i) <= y.$))

  该问题等价于主问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(y_1, dots, y_n in RR^q) r(y_1 + dots.c + y_n) + 1/n sum_(i=1)^n phi_i (y_i),$))

  其中 $phi_i (y_i) = inf_(x_i in RR^(p_i)) {n f_i (x_i) + delta_({(x_i, y_i) | g_i (x_i) <= y_i})(x_i, y_i)}$。解 $y_1^?, dots, y_n^?$ 指定主体之间资源的最优分配。由习题 1.8，若 $r(y)$ 可邻近化，则 $r(y_1 + dots.c + y_n)$ 也可邻近化。计算 $partial phi_i (y_i)$ 见习题 11.6。
]

=== 对偶分解技巧

对偶分解技巧通过取对偶来获得主问题。这本质上与 §3.2 的对偶化技巧相同，但重点是获得求和结构，以便应用基本分布式方法。

*带耦合变量的对偶分解。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_i in RR^(p_i), y in RR^q) sum_(i=1)^n f_i (x_i, y),$))

其中 $f_1, dots, f_n$ 是 CCP 函数。这与原分解设定中的问题相同，只是 $r = 0$。等价原问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_n in RR^p, z_1, dots, z_n in RR^q, y in RR^q) sum_(i=1)^n f_i (x_i, z_i) quad "s.t." quad z_i = y$))

由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x_1, dots, x_n, y, z_1, dots, z_n, v_1, dots, v_n) = sum_(i=1)^n (f_i (x_i, z_i) - ⟨v_i, z_i - y⟩)$))

生成。由

#align(center, math.equation(block: true, numbering: none, $inf_(y in RR^q) sum_(i=1)^n ⟨v_i, y⟩ = cases(0, &"若" v_1 + dots.c + v_n = 0, -infinity, &"否则",)$))

以及

#align(center, math.equation(block: true, numbering: none, $psi_i (v_i) = sup_(x_i in RR^p, z_i in RR^q) {-f_i (x_i, z_i) + ⟨v_i, z_i⟩},$))

得到主对偶问题

#align(center, math.equation(block: true, numbering: none, $argmax_(v_1, dots, v_n in RR^q) -delta_(C^perp)(v_1, dots, v_n) - sum_(i=1)^n psi_i (v_i),$))

其中 $C^perp = {(v_1, dots, v_n) | v_1 + dots.c + v_n = 0}$。（关于 $C^perp$ 的讨论见习题 11.8。）主问题可以根据 $psi_1, dots, psi_n$ 的性质选择方法求解。

例如，当 $psi_1, dots, psi_n$ 光滑时，可以应用投影梯度法

#align(center, math.equation(block: true, numbering: none, $g_i^k = nabla psi_i (v_i^k); quad v_i^(k+1) = v_i^k - alpha(g_i^k - overline(g)^k),$))

只要用 $(v_1^0, dots, v_n^0) in C^perp$ 初始化迭代。利用习题 11.3，把该方法表达为

#align(center, math.equation(block: true, numbering: none, $(x_i^? (v_i^k), g_i^k) in argmin_(x_i in RR^p, g_i in RR^q) (-f_i (x_i, g_i) + ⟨v_i^k, g_i⟩); quad v_i^(k+1) = v_i^k - alpha(g_i^k - overline(g)^k),$))

只要 argmin 存在，且用 $(v_1^0, dots, v_n^0) in C^perp$ 初始化迭代。该方法有分布式实现，因为计算 $g_i^k$ 的子问题可以分发。当 $psi_1, dots, psi_n$ 不光滑时，可以应用 §7 的投影次梯度法。使用分布式 ADMM/DRS 见习题 11.9 与 11.10。

*带不等式约束的对偶分解。* 考虑例 11.2 的问题：

#align(center, math.equation(block: true, numbering: none, $argmin_(x_i in RR^(p_i), y in RR^q) r(y) + 1/n sum_(i=1)^n f_i (x_i) quad "s.t." quad sum_(i=1)^n g_i (x_i) <= y,$))

其中 $r$ 是 $RR^q$ 上的 CCP 函数，$f_1, dots, f_n$ 分别是 $RR^(p_1), dots, RR^(p_n)$ 上的 CCP 函数，$<=$ 表示逐元素不等式。假设 $g_i : RR^(p_i) -> RR^q$ 具有形式 $g_i = (g_(i,1), dots, g_(i,q))$，其中 $g_(i,1), dots, g_(i,q)$ 是标量值 CCP 函数（$i = 1, dots, n$）。假设对 $i = 1, dots, n$、$j = 1, dots, q$，$g_(i,j) : RR^(p_i) -> RR$（即不输出 $infinity$）。该原问题由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x_1, dots, x_n, y, u) = r(y) - ⟨u, y⟩ + 1/n sum_(i=1)^n (f_i (x_i) + ⟨u, g_i (x_i)⟩) - delta_(RR_+^q)(u)$))

生成，其中 $RR_+^q$ 表示非负象限。令

#align(center, math.equation(block: true, numbering: none, $psi_i (u) = cases(sup_(x_i in RR^(p_i)) (⟨-u, g_i (x_i)⟩ - f_i (x_i)), &"若" u >= 0, infinity, &"否则",)$))

得到主对偶问题

#align(center, math.equation(block: true, numbering: none, $argmax_(u in RR^q) -r^*(u) - delta_(RR_+^q)(u) - 1/n sum_(i=1)^n psi_i (u).$))

主问题可以根据 $psi_1, dots, psi_n$ 的性质选择方法求解。

例如，当 $r^*$ 可邻近化且 $psi_1, dots, psi_n$ 光滑时，可以应用 DYS 与习题 11.3 得

#align(center, math.equation(block: true, numbering: none, $u^(k+1\/2) = Pi_(RR_+^q)(zeta^k); quad x_i^(k+1) in argmin_(x_i in RR^(p_i)) {f_i (x_i) + ⟨u^(k+1\/2), g_i (x_i)⟩}; quad u^(k+1) = Prox_(alpha r^*)(2 u^(k+1\/2) - zeta^k + alpha/n sum_(i=1)^n g_i (x_i^(k+1))); quad zeta^(k+1) = zeta^k + u^(k+1) - u^(k+1\/2).$))

当 $r = delta_({b})$ 且 $psi_1, dots, psi_n$ 光滑时，$r^*(u) = ⟨u, b⟩$，可以应用邻近梯度法与习题 11.3 得

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) in argmin_(x_i in RR^(p_i)) {f_i (x_i) + ⟨u^k, g_i (x_i)⟩}; quad u^(k+1) = Pi_(RR_+^q)(u^k + alpha/n sum_(i=1)^n g_i (x_i^(k+1)) - alpha b).$))

当 $r = delta_({b})$ 但 $psi_1, dots, psi_n$ 不光滑时，可以应用 §7 的投影次梯度法。

*恢复原问题解。* 对偶分解技巧构造主对偶问题，它可以自然地用分布式方法求解。在某些严格凸性假设下，可以从对偶问题恢复原问题的解。见习题 2.6。

== 带图共识的去中心化优化

去中心化优化求解定义在没有中心主体的网络上的优化问题。本节引入图的概念来表示网络，并用它们推导和分析去中心化优化方法。

*网络与图。* “图”（graph）一词在数学中有两个不同含义。第一个含义（如“我们在图形计算器上绘制函数 $sin(x)$ 的图像”）涉及函数输入与输出之间的关系。我们记为 $gra bb(A)$ 的算子的图像以及 §13 的尺度相对图使用第一个含义。本章考虑第二个含义，即离散数学中用于表示网络的含义。

图 $G = (V, E)$（其中 $V$ 是节点集，$E$ 是边集）表示一个网络。假设网络有限，并把节点标号为 1 到 $n$，即 $V = {1, dots, n}$。假设图是无向图，即边 ${i, j} in E$ 是不同节点 $i$ 与 $j$ 的无序对。假设图没有自环，即对所有 $i in V$ 有 ${i, i} in.not E$。假设图是连通的，即对任意 $i, j in V$（$i != j$），存在从 $i$ 出发到 $j$ 结束的边序列

#align(center, math.equation(block: true, numbering: none, ${i, v_1}, {v_1, v_2}, dots, {v_(k-1), v_k}, {v_k, j} in E.$))

本章中，节点表示存储数据并执行计算的计算主体，边 ${i, j}$ 表示 $i$ 与 $j$ 之间的直接连接，主体 $i$ 与 $j$ 可以通过它通信。见图 11.2。

我们用“网络、主体、连接”指物理基础设施，用“图、节点、边”指相应的数学抽象。若 ${i, j} in E$，则称 $j$ 与 $i$ 相邻，称 $j$ 是 $i$ 的邻居（反之亦然）。记 $cal(N)_i = {j in V | {i, j} in E}$ 为 $i$ 的邻居集合，$abs(cal(N)_i)$ 为 $i$ 的邻居数。$cal(N)_i$ 不包含 $i$ 自身。

在去中心化设定中，假设 (11.1) 中 $r = 0$。利用图的记号，可以把问题 (11.1) 改写为

$ argmin_({x_i}_(i in V) subset RR^p) sum_(i in V) (f_i (x_i) + h_i (x_i)) quad "s.t." quad x_i = x_j quad forall {i, j} in E. $ <eq-decent-problem>

本章始终假设 $G = (V, E)$ 是有限、无向、连通、无自环的图。

由于网络连通，所有主体可以相互通信，就像任何计算机可以通过互联网与任何其他计算机通信一样。任何优化方法都可以通过在任意节点之间实现通信而在网络上执行；若不直接相连，则通信经由多条边中继。然而在分布式与去中心化优化中，通信而非计算往往成为瓶颈，中继通信会带来巨大的通信成本。因此，降低通信成本的方法更受青睐；我们考虑利用跨单条边（最基本的通信单元）进行通信、而不直接依赖长程中继通信的算法。

#fig("11.1", [参数服务器网络模型的示意。这种网络结构允许高效的分布式中心化优化。], fig-parameter-server())

#fig("11.2", [没有中心主体的网络示意。去中心化优化适合这种网络结构。我们用图 $G = (V, E)$ 表示该网络，其中 $V = {1, 2, 3, 4, 5, 6}$，$E = {{1, 2}, {1, 4}, {2, 3}, {3, 4}, {4, 5}, {4, 6}}$。], fig-decentralized())

=== 去中心化 ADMM

考虑 $r = h_1 = dots.c = h_n = 0$ 的设定 (11.1)。对每条边 $e = {i, j}$，引入变量 $y_e in RR^p$，并把 (11.2) 的约束 $x_i = x_j$ 替换为两个约束 $x_i = y_e$ 与 $x_j = y_e$，得到等价问题

$ argmin_({x_i}_(i in V), {y_e}_(e in E)) sum_(i in V) f_i (x_i) quad "s.t." quad cases(x_i - y_e = 0, x_j - y_e = 0) quad forall e = {i, j} in E. $ <eq-decent-edge>

对每条 $e = {i, j} in E$，为 $x_i - y_e = 0$ 引入对偶变量 $u_(e,i)$，为 $x_j - y_e = 0$ 引入 $u_(e,j)$。增广 Lagrangian 为

#align(center, math.equation(block: true, numbering: none, $L_alpha (x, y, u) = sum_(i in V) f_i (x_i) + sum_(e = {i,j}) (⟨u_(e,i), x_i - y_e⟩ + ⟨u_(e,j), x_j - y_e⟩) + sum_(e = {i,j}) alpha/2 (norm(x_i - y_e)^2 + norm(x_j - y_e)^2),$))

其中 $sum_(e = {i,j})$ 表示对所有边 $e = {i, j} in E$ 求和。把应用于该设定的 ADMM (3.8) 表达为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = argmin_(x_i in RR^p) {f_i (x_i) + sum_(j in cal(N)_i) (⟨u_({i,j}, i)^k, x_i - y_({i,j})^k⟩ + alpha/2 norm(x_i - y_({i,j})^k)^2)} quad forall i in V; \
  y_e^(k+1) = argmin_(y_e in RR^p) {sum_(t = i, j) (⟨u_(e,t)^k, x_t^(k+1) - y_e⟩ + alpha/2 norm(x_t^(k+1) - y_e)^2)} quad forall e = {i, j} in E; \
  u_(e,t)^(k+1) = u_(e,t)^k + alpha(x_t^(k+1) - y_e^(k+1)) quad forall e = {i, j} in E, t = i, j.$))

按原样，该方法可以用去中心化方式实现。然而我们进一步简化。利用闭式解 $y_e^(k+1) = 1\/2 sum_(t = i, j) (x_t^(k+1) + 1\/alpha u_(e,t)^k)$ 消去 $u$-更新中的 $y_e^(k+1)$，得

#align(center, math.equation(block: true, numbering: none, $u_(e,i)^(k+1) = u_(e,i)^k + alpha(x_i^(k+1) - 1/2 sum_(t = i, j) (x_t^(k+1) + 1/alpha u_(e,t)^k)) = 1/2 (u_(e,i)^k - u_(e,j)^k) + alpha/2 (x_i^(k+1) - x_j^(k+1)) quad forall e = {i, j} in E.$))

利用对所有 $e = {i, j}$ 与 $k = 1, 2, dots$ 有 $u_(e,i)^k + u_(e,j)^k = 0$，写 $y_e^k = 1\/2 (x_i^k + x_j^k)$、$u_(e,i)^(k+1) = u_(e,i)^k + alpha/2 (x_i^(k+1) - x_j^(k+1))$，并对所有 $i in V$ 得

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = argmin_(x_i in RR^p) {f_i (x_i) + alpha/2 sum_(j in cal(N)_i) norm(x_i - 1/2 (x_i^k + x_j^k) + 1/alpha u_({i,j}, i)^k)^2} = argmin_(x_i in RR^p) {f_i (x_i) + (alpha abs(cal(N)_i))/2 norm(x_i - 1/abs(cal(N)_i) sum_(j in cal(N)_i) (1/2 (x_i^k + x_j^k) - 1/alpha u_({i,j}, i)^k))^2}.$))

定义 $v_i^k = 1\/abs(cal(N)_i) sum_(j in cal(N)_i) (1\/2 (x_i^k + x_j^k) - 1\/alpha u_({i,j}, i)^k)$ 与 $a_i^k = 1\/abs(cal(N)_i) sum_(j in cal(N)_i) x_j^k$，得到简化的 ADMM 迭代：

#counter(math.equation).step()
#subeq("(11.4a)")[$ x_i^(k+1) = Prox_((alpha abs(cal(N)_i))^(-1) f_i)(v_i^k) quad (i in V) $]
#subeq("(11.4b)")[$ cases(a_i^(k+1) = 1/abs(cal(N)_i) sum_(j in cal(N)_i) x_j^(k+1), v_i^(k+1) = v_i^k + a_i^(k+1) - 1/2 a_i^k - 1/2 x_i^k) quad (i in V). $]

我们称该方法为去中心化 ADMM。其收敛性由 ADMM 的收敛性推出。步骤 (11.4a) 必须对所有 $i in V$ 完成后，(11.4b) 才能对任何 $i$ 开始。(11.4b) 中的两个步骤在每个 $i$ 处必须顺序执行，但在不同 $i$ 之间可以不同步。

该方法是去中心化的，因为它在如图 11.2 的去中心化设定中有一个在本地计算与邻居通信之间交替的去中心化实现：(i) 每个主体独立用本地计算执行 $v^k$- 与 $x^(k+1)$-更新；(ii) 各主体把 $x_i^(k+1)$ 发送给其邻居，每个主体通过对从邻居收到的 $x_j^(k+1)$ 求平均来计算 $a_i^(k+1)$。步骤 (ii) 中的去中心化通信与计算称为邻域归约。

*去中心化 FLiP-ADMM。* 利用 §8 的 FLiP-ADMM（取 $P = beta I$、$Q = 0$、$phi = 1$、$alpha > 0$、$beta > 0$），我们可以把去中心化 ADMM 推广来求解一般形式 (11.1)：

#align(center, math.equation(block: true, numbering: none, $argmin_({x_i}_(i in V)) sum_(i=1)^n (f_i (x) + h_i (x)),$))

迭代为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_((alpha abs(cal(N)_i) + beta)^(-1) f_i)((alpha abs(cal(N)_i) + beta)^(-1)(alpha abs(cal(N)_i) v_i^k + beta x_i^k - nabla h_i (x_i^k))) quad (i in V); \
  cases(a_i^(k+1) = 1/abs(cal(N)_i) sum_(j in cal(N)_i) x_j^(k+1), v_i^(k+1) = v_i^k + a_i^(k+1) - 1/2 a_i^k - 1/2 x_i^k) quad (i in V),$))

初始点 $v_i^0 = 1\/(2 abs(cal(N)_i)) sum_(j in cal(N)_i) (x_i^0 + x_j^0)$，$x_i^0$ 任意（$i in V$）。见习题 11.11。

*去中心化方法与同步。* 本章的去中心化方法在如下意义下是同步的：所有主体必须完成其计算与通信，迭代才能继续。然而在某些现实世界的去中心化网络中，同步是昂贵且不现实的要求。对这类系统，可以使用异步去中心化方法，它把 §6 研究的异步性与本章的去中心化方法结合起来。见文献注记。

=== 带混合矩阵的去中心化优化

本节引入混合矩阵的概念，并用它来描述和分析更广的一类去中心化优化方法。

*去中心化记号。* 定义堆叠算子，并用粗体符号表示堆叠变量：

$ bold(x) = op("stack")(x_1, dots, x_n) = mat(— x_1^top —; dots.v; — x_n^top —) in RR^(n times p). $ <eq-stack>

同样写 $bold(x)^k = op("stack")(x_1^k, dots, x_n^k)$ 表示迭代点。同时用 $x^? in RR^p$ 与 $bold(x)^? = op("stack")(x^?, dots, x^?) in RR^(n times p)$ 表示所面对优化问题的解。对任意 $bold(x) = op("stack")(x_1, dots, x_n) in RR^(n times p)$ 与 $bold(y) = op("stack")(y_1, dots, y_n) in RR^(n times p)$，定义

#align(center, math.equation(block: true, numbering: none, $⟨bold(x), bold(y)⟩ = sum_(i=1)^n ⟨x_i, y_i⟩.$))

对任意对称半正定矩阵 $A in RR^(n times n)$，定义 $norm(bold(x))_A^2 = ⟨bold(x), A bold(x)⟩$，特别地定义 $norm(bold(x))^2 = norm(bold(x))_I^2 = ⟨bold(x), bold(x)⟩$。最后定义

#align(center, math.equation(block: true, numbering: none, $bold(f)(bold(x)) = sum_(i=1)^n f_i (x_i), quad bold(h)(bold(x)) = sum_(i=1)^n h_i (x_i); quad Prox_(alpha bold(f))(bold(x)) = op("stack")(Prox_(alpha f_1)(x_1), dots, Prox_(alpha f_n)(x_n)); quad nabla bold(h)(bold(x)) = op("stack")(nabla h_1 (x_1), dots, nabla h_n (x_n)).$))

若 $x_1 = dots.c = x_n$，则称 $bold(x) = op("stack")(x_1, dots, x_n)$ 处于共识。问题 (11.2) 的解（或任意可行点）处于共识。本章的方法产生的迭代点在极限中处于共识。

=== 混合矩阵

若在分布式方法中，应用一次 $W in RR^(n times n)$ 表示一轮通信以及对所通信信息的聚合，则我们非正式地称 $W$ 为混合矩阵。本章始终用 $lambda_1, dots, lambda_n$ 表示 $W$ 的特征值。

若当 $i != j$ 且 ${i, j} in.not E$ 时 $W_(i j) = 0$，则称 $W$ 是关于图 $G = (V, E)$ 的去中心化混合矩阵。（$W_(i i)$ 可以非零。）考虑如下设定：主体 $1, dots, n$ 分别可以访问向量 $bold(y) in RR^n$ 的条目 $y_1, dots, y_n$，我们希望计算矩阵–向量乘积 $W bold(y)$。当 $W$ 是去中心化混合矩阵时，我们可以用去中心化方式做到：由于 $(W bold(y))_i = sum_(j=1)^n W_(i j) y_j = sum_(j in cal(N)_i union {i}) W_(i j) y_j$，主体 $i$ 只需与其邻居通信。

#example[
  局部平均矩阵。对 $i, j in {1, dots, n}$，定义 $W in RR^(n times n)$ 为

  #align(center, math.equation(block: true, numbering: none, $W_(i j) = cases(1/abs(cal(N)_i) &"若" {i, j} in E, 0 &"否则",)$))

  并令 $tilde(f)(bold(x)) = sum_(i=1)^n 1/abs(cal(N)_i) f_i (x_i)$，则可以把去中心化 ADMM (11.4) 表达为

  #align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = Prox_(alpha tilde(f))(bold(v)^k); quad bold(a)^(k+1) = W bold(x)^(k+1); quad bold(v)^(k+1) = bold(v)^k + bold(a)^(k+1) - 1/2 bold(a)^k - 1/2 bold(x)^k.$))
]

*去中心化平均。* 作为混合矩阵的动机例子，考虑去中心化平均：每个主体 $i in V$ 有一个向量 $x_i in RR^p$，目标是以去中心化方式计算平均 $overline(x) = 1\/n sum_(i=1)^n x_i$。该问题是 (11.1) 在 $f_i (x) = 1\/2 norm(x - x_i)^2$ 时的特例。

以起点 $bold(x)^0 = op("stack")(x_1, dots, x_n)$ 与去中心化混合矩阵 $W in RR^(n times n)$ 执行的方法

$ bold(x)^(k+1) = W bold(x)^k $ <eq-decent-average>

称为去中心化平均方法。用 $bold(1)$ 表示所有条目均为 1 的列向量。该方法对所有 $bold(x)^0$ 收敛当且仅当 $W bold(1) = bold(1)$、$bold(1)^top W = bold(1)^top$ 且 $1 = abs(lambda_1) > abs(lambda_2) >= dots.c >= abs(lambda_n)$。需要说明，$abs(lambda_i)$ 表示 $W$ 的第 $i$ 个特征值的绝对值或模，按绝对值排序。证明留作习题 11.14。

条件 $W bold(1) = bold(1)$ 蕴涵处于共识的 $bold(x)$-向量集合（即 $bold(x)$ 的分量满足 $x_1 = dots.c = x_n$）是迭代的不动点。条件 $bold(1)^top W = bold(1)^top$ 蕴涵均值在迭代过程中保持不变。最后，特征值条件蕴涵迭代收敛。注意 $lambda_1$ 是实数，即 $1 = lambda_1$，因为 $W bold(1) = bold(1)$ 与 $bold(1)^top W = bold(1)^top$ 蕴涵 $bold(1)$ 是 $W$ 的特征向量。

*混合矩阵的假设。* 用于去中心化优化的混合矩阵 $W in RR^(n times n)$ 往往满足以下假设中的部分或全部：

#counter(math.equation).step()
#subeq("(11.7a)")[$ W = W^top $]
#subeq("(11.7b)")[$ N(I - W) = span(bold(1)) $]
#subeq("(11.7c)")[$ 1 = lambda_1 > max{abs(lambda_2), dots, abs(lambda_n)}. $]

尽管假设 (11.7a) 在去中心化 ADMM 或去中心化平均中未被假设，它很常见；具有对称混合矩阵的方法往往更容易分析。假设 (11.7b) 蕴涵 $bold(x)$ 处于共识当且仅当 $bold(x) = W bold(x)$，并且对几乎所有去中心化优化方法是必需的。例如，例 11.3 的混合矩阵满足假设 (11.7b)，但不满足 (11.7a) 或 (11.7c)。最后，假设 (11.7c) 用于建立某些方法的收敛性。注意假设 (11.7a) 蕴涵特征值是实数（但不一定非负），假设 (11.7b) 蕴涵 $1 = lambda_1$。

#example[
  基于 Laplacian 的混合矩阵。考虑由 $W = I - 1\/tau L$ 定义的对称混合矩阵 $W in RR^(n times n)$，其中 $L$ 是图 Laplacian：

  #align(center, math.equation(block: true, numbering: none, $L_(i j) = cases(abs(cal(N)_i) &"若" i = j, -1 &"若" {i, j} in E, 0 &"否则",) quad i, j in {1, dots, n},$))

  $tau$ 是满足 $tau > 1\/2 lambda_max(L)$ 的常数。利用图 Laplacian 的标准论证，可以证明 $W bold(1) = bold(1)$ 且 $1 = lambda_1 > max{abs(lambda_2), dots, abs(lambda_n)}$。
]

#example[
  Metropolis 混合矩阵。考虑由下式定义的对称混合矩阵 $W in RR^(n times n)$：

  #align(center, math.equation(block: true, numbering: none, $W_(i j) = cases(1/(max{abs(cal(N)_i), abs(cal(N)_j)} + epsilon) &"若" {i, j} in E, 1 - sum_(j in cal(N)_i) W_(i j) &"若" i = j, 0 &"否则",)$))

  其中 $i, j in {1, dots, n}$，$epsilon > 0$。利用 Perron–Frobenius 理论的标准论证（$W$ 是不可约非周期 Markov 链的随机矩阵），可以证明 $W bold(1) = bold(1)$ 且 $1 = lambda_1 > max{abs(lambda_2), dots, abs(lambda_n)}$。
]

*与随机矩阵的关系。* 混合矩阵与 Markov 链的随机矩阵有一些表面上的相似之处，但它们确实有一些关键差异。给定状态为 $1, dots, n$ 的 Markov 链，其随机矩阵 $P in RR^(n times n)$ 包含转移概率：对所有状态 $i$ 与 $j$，$P_(i j)$ 是从 $i$ 转移到 $j$ 的概率。反之，任意满足对所有 $i, j$ 有 $P_(i j) >= 0$ 且 $P bold(1) = bold(1)$ 的矩阵 $P in RR^(n times n)$ 都可以解释为某个 Markov 链的随机矩阵。

两个概念的第一个关键差异是：随机矩阵的条目非负，而混合矩阵可以有负条目。混合矩阵有负条目的例子见习题 11.16。另一个差异在于它们作为线性算子的主要用途。对满足 $P bold(1) = bold(1)$（意味着总概率 1 保持）的随机矩阵 $P in RR^(n times n)$，关键运算是向量–矩阵乘积 $(pi^(k+1))^top = (pi^k)^top P$，它表示状态概率的演化。对满足 $W bold(1) = bold(1)$（意味着处于共识的向量保持共识）的混合矩阵 $W in RR^(n times n)$，关键运算是矩阵–（堆叠向量）乘积 $bold(x)^(k+1) = W bold(x)^k$。

当混合矩阵是随机矩阵时，可以利用基于 Perron–Frobenius 定理的经典 Markov 链理论。例如，若 $W in RR^(n times n)$ 是不可约 Markov 链的随机矩阵，则 $N(I - W) = span(bold(1))$ 成立；若 Markov 链不可约且非周期，则 $1 = lambda_1 > max{abs(lambda_2), dots, abs(lambda_n)}$ 成立。若每个状态都可以从其他任意状态到达，则 Markov 链不可约。若链只能在某个大于 1 的整数的倍数处回到某个状态，则该状态是周期的。若 Markov 链没有任何周期状态，则它是非周期的。见文献注记。

*动态混合矩阵。* 为简单起见，我们假设混合矩阵不依赖于迭代。然而，当底层图的连通性动态变化时，必须使用一系列动态混合矩阵而非固定矩阵。

=== 不精确去中心化方法

考虑 $r = f_1 = dots.c = f_n = 0$ 的设定，以及对称混合矩阵 $W = W^top in RR^(n times n)$，满足 $N(I - W) = span(bold(1))$ 且 $1 = lambda_1 > max{lambda_2, dots, lambda_n}$。我们把 (11.1) 等价地写成

$ argmin_(bold(x) in RR^(n times p)) bold(h)(bold(x)) quad "s.t." quad (I - W) bold(x) = 0. $ <eq-inexact-problem>

现在考虑求解近似 (11.8) 的惩罚形式的不精确去中心化方法。当这些不精确方法收敛时，它们收敛到原解的近似。

*去中心化梯度下降（DGD）。* 考虑惩罚形式

$ argmin_(bold(x) in RR^(n times p)) bold(h)(bold(x)) + 1/(2 alpha) norm(bold(x))_(I - W)^2. $ <eq-dgd-penalty>

由于惩罚项 $norm(bold(x))_(I - W)^2$ 等于 0 当且仅当 $bold(x)$ 处于共识，我们期望当 $alpha > 0$ 小时该形式能很好地近似 (11.8)。应用于该惩罚形式的步长为 $alpha$ 的梯度下降为

#align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = bold(x)^k - alpha(nabla bold(h)(bold(x)^k) + 1/alpha (I - W) bold(x)^k) = W bold(x)^k - alpha nabla bold(h)(bold(x)^k).$))

我们称该方法为去中心化梯度下降（DGD）或先组合后适应方法。当 $W$ 是去中心化混合矩阵时，DGD 是去中心化的：计算 $W bold(x)^k$ 需要与邻居通信，所有其他运算只需本地计算。假设惩罚形式有解、$h_1, dots, h_n$ 是 $L$-光滑的且 $alpha in (0, (1 + lambda_n (W))\/L)$。则 $bold(x)^k$ 收敛到惩罚形式的解。步长界 $(1 + lambda_n (W))\/L$ 来自梯度下降的步长要求（步长）$times$（Lipschitz 常数）$< 2$。

*扩散。* 进一步假设 $min{lambda_2, dots, lambda_n} > 0$，即假设 $W$ 正定因而可逆，并考虑惩罚形式

$ argmin_(bold(x) in RR^(n times p)) bold(h)(bold(x)) + 1/(2 alpha) norm(bold(x))_(W^(-1) - I)^2. $ <eq-diffusion-penalty>

以 $bb(A) = nabla bold(h)$、$bb(B) = 1\/alpha (W^(-1) - I)$ 的前向–后向分裂 FPI $(bb(I) + alpha bb(B))^(-1)(bb(I) - alpha bb(A))$ 为

#align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = W(bold(x)^k - alpha nabla bold(h)(bold(x)^k)).$))

注意 $W^(-1)$ 出现在算法的分析与表述中，但不出现在迭代 $bold(x)^(k+1) = W(bold(x)^k - alpha nabla bold(h)(bold(x)^k))$ 中。

该方法称为扩散法或先适应后组合方法。当 $W$ 是去中心化混合矩阵时，扩散也是去中心化的。假设惩罚形式有解、$h_1, dots, h_n$ 是 $L_h$-光滑的且 $alpha in (0, 2\/L_h)$，则 $bold(x)^k$ 收敛到惩罚形式的解。

*讨论。* 扩散的步长条件 $alpha < 2\/L$ 宽于 DGD 的步长条件 $alpha < (1 + lambda_n (W))\/L$。粗略地说，使用更大的步长往往导致更快的收敛。

当 $min{lambda_2, dots, lambda_n} > 0$ 不成立时，我们仍可以使用扩散，方法是使用正定混合矩阵 $(1 - theta) I + theta W$，其中 $theta in (0, 1\/(1 - min{lambda_2, dots, lambda_n}))$。

=== 精确去中心化方法

考虑 $r = 0$ 的设定，以及对称混合矩阵 $W = W^top in RR^(n times n)$，满足 $N(I - W) = span(bold(1))$ 且 $1 = lambda_1 > max{lambda_2, dots, lambda_n}$。由于 $I - W$ 对称半正定，存在对称矩阵 $U in RR^(n times n)$ 使得 $U^2 = 1\/2 (I - W)$。注意 $N(U) = span(bold(1))$。

问题 (11.1) 等价于

$ argmin_(bold(x) in RR^(n times p)) bold(f)(bold(x)) + bold(h)(bold(x)) + delta_({0})(U bold(x)), $ <eq-exact-problem>

其中指示函数 $delta_({0})(U bold(x))$ 编码约束 $U bold(x) = 0$。本节介绍基于原–对偶分裂方法的去中心化方法，它们收敛到精确解。算法利用 $W$，而 $U$ 只用于分析。

*PG-EXTRA。* 对 (11.11) 应用习题 3.5 的 Condat–Vũ（取 $g = delta_({0})$，故 $Prox_(beta g^*) = bb(I)$），得

#align(center, math.equation(block: true, numbering: none, $u^(k+1) = u^k + beta U bold(x)^k; quad bold(x)^(k+1) = Prox_(alpha bold(f))(bold(x)^k - alpha nabla bold(h)(bold(x)^k) - alpha U(2 u^(k+1) - u^k)).$))

为消去 $U$，定义 $w^k = 1\/beta U u^k = 1\/2 (I - W) sum_(j=0)^(k-1) bold(x)^j$。为简单起见取 $beta = alpha^(-1)$ 并整理各项，得

$ bold(x)^(k+1) = Prox_(alpha bold(f))(W bold(x)^k - alpha nabla bold(h)(bold(x)^k) - w^k); quad w^(k+1) = w^k + 1/2 (I - W) bold(x)^k, $ <eq-pgextra>

其中初始化 $w^0 = 0$（对应于 $u^0 = 0$，以避免计算 $U u^0$），$bold(x)^0$ 任意取。

该方法称为 PG-EXTRA。当 $W$ 是去中心化混合矩阵时，PG-EXTRA 是去中心化的。假设完全对偶成立、$h_1, dots, h_n$ 是 $L$-光滑的且 $0 < alpha < (1 + lambda_min(W))\/L$，则 $bold(x)^k -> bold(x)^?$。步长界来自 Condat–Vũ 的步长要求 (3.13) 以及 $lambda_max(U^2) = 1\/2 - 1\/2 lambda_min(W)$。方法 EXTRA 是 PG-EXTRA 在 $f = 0$ 时的特例。PG-EXTRA 的推广见习题 11.17。

*NIDS。* 对 (11.11) 应用 PD3O，得

#align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = Prox_(alpha bold(f))(bold(x)^k - alpha U u^k - alpha nabla bold(h)(bold(x)^k)); quad u^(k+1) = u^k + beta U(2 bold(x)^(k+1) - bold(x)^k + alpha(nabla bold(h)(bold(x)^k) - nabla bold(h)(bold(x)^(k+1)))).$))

我们初始化 $u^0 = 0$，但 $bold(x)^0$ 任意取。为消去 $U$，定义 $bold(z)^k = bold(x)^k - alpha U u^k - alpha nabla bold(h)(bold(x)^k)$。为简单起见取 $beta = alpha^(-1)$ 并整理各项，得

#align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = Prox_(alpha bold(f))(bold(z)^k); quad bold(z)^(k+1) = bold(z)^k - bold(x)^(k+1) + 1/2 (I + W)(2 bold(x)^(k+1) - bold(x)^k + alpha(nabla bold(h)(bold(x)^k) - nabla bold(h)(bold(x)^(k+1)))),$))

其中初始化 $bold(z)^0 = bold(x)^0 - alpha nabla bold(h)(bold(x)^0)$，$bold(x)^0$ 任意取。

该方法称为网络独立步长（NIDS）方法。当 $W$ 是去中心化混合矩阵时，NIDS 是去中心化的。假设完全对偶成立、$h_1, dots, h_n$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则 $bold(x)^k -> bold(x)^?$。注意 $alpha in (0, 2\/L)$ 的选择与混合矩阵无关，从而与网络拓扑无关。

*PG-EXTRA 与 NIDS 的讨论。* NIDS 的步长要求比 PG-EXTRA 更有利。PG-EXTRA 的一个缺点是步长 $alpha$ 受 $W$ 的特征值影响，从而也受网络结构影响。这不仅限制了 $alpha$ 的大小，而且在网络不完全已知时使 $alpha$ 的选择更困难。相比之下，NIDS 的步长 $alpha$ 可以独立于 $W$ 选择。

另一方面，PG-EXTRA 可以同时计算 $W bold(x)^k$ 与 $nabla bold(h)(bold(x)^k)$，而 NIDS 必须顺序执行其对应步骤。因此，当这两个步骤花费的时间相近时，PG-EXTRA 可以实现为每次迭代运行几乎比 NIDS 快两倍。

当 $f = 0$ 时，可以把 PG-EXTRA 简化为一行。把 $Prox_(alpha bold(f)) = bb(I)$ 应用于 (11.12) 并从 $bold(x)^(k+1)$ 中减去 $bold(x)^k$，得

#align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) - bold(x)^k = W(bold(x)^k - bold(x)^(k-1)) - alpha(nabla bold(h)(bold(x)^k) - nabla bold(h)(bold(x)^(k-1))) - (w^k - w^(k-1)).$))

然后利用 $w^k - w^(k-1) = 1\/2 (I - W) bold(x)^(k-1)$ 消去 $w^k - w^(k-1)$，得到下面 $bold(x)^(k+1)$ 的一行公式。为比较，也用 $f = 0$ 把 NIDS 简化成一行：

#align(center, math.equation(block: true, numbering: none, $"PG-EXTRA:" quad bold(x)^(k+1) = W tilde(W)(2 bold(x)^k - bold(x)^(k-1)) + alpha(nabla bold(h)(bold(x)^(k-1)) - nabla bold(h)(bold(x)^k)); quad "NIDS:" quad bold(x)^(k+1) = tilde(W)(2 bold(x)^k - bold(x)^(k-1) + alpha(nabla bold(h)(bold(x)^(k-1)) - nabla bold(h)(bold(x)^k))),$))

其中 $tilde(W) = 1\/2 (W + I)$。PG-EXTRA 类似 DGD，而 NIDS 类似扩散。

#fig("11.3", [一个具有 8 个节点、17 条边的小图。每条边与节点都标有最优对称权重，它们给出最小渐近收敛因子。], fig-graph8())

#unnumhead[文献注记]

*原分解与对偶分解。* 原分解的根源在于线性规划的 Dantzig–Wolfe 分解 [136] 与 Benders 分解 [33]。我们所呈现形式的原分解最早由 Geoffrion 提出 [167]，尽管“原分解”这一名称由 Silverman 创造 [391]。对偶分解（也称为 Lagrangian 松弛）不仅广泛用于连续变量优化 [151, 384]，也广泛用于离散变量优化 [229, 157]。关于分解方法的其他综述见 [311, 94]。

*去中心化 ADMM。* 已有大量工作研究去中心化 ADMM 及其变体。Bertsekas 与 Tsitsiklis [72]、Mateos、Bazerque 与 Giannakis [273]、Schizas、Ribeiro 与 Giannakis [401]，以及 Ling 与 Tian [257] 研究了各种去中心化 ADMM 方法；Shi 等人 [396]、Chang、Hong 与 Wang [90]，以及 Wei 与 Ozdaglar [452] 进一步分析了它们的收敛速率。

*混合矩阵与 Markov 链。* 去中心化优化中的混合矩阵与 Markov 链密切相关，如 §11.3.1 所讨论。关于这一联系以及例 11.4 与 11.5 中混合矩阵的进一步讨论，读者可参考 Boyd、Diaconis 与 Xiao 的工作 [458, 31]。

*不精确去中心化方法。* Cattivelli、Lopes 与 Sayed 引入了 DGD [95, 107]。需要说明，DGD 的原始作者称其为分布式梯度下降，但按照我们对分布式与去中心化方法的定义，我们决定称其为去中心化梯度下降。Yuan、Ling 与 Yin [472] 证明，在固定步长 $alpha$ 下，DGD 向原问题解的 $O(alpha)$ 大小邻域取得进展。如 Chen [88]、Jakovetic、Xavier 与 Moura [212]，以及 Zeng 与 Yin [499] 所研究，使用递减步长可以收敛到解（而非邻域）。

在仿生网络信号处理社区中，减去 $alpha nabla bold(h)$ 称为适应，类比于生物适应环境；应用 $W$ 称为组合。这就是为什么 DGD 也称为先组合后适应，而扩散称为先适应后组合。

*精确去中心化方法。* Shi、Ling、Wu 与 Yin 提出了 EXTRA [394]，作为第一个实现“精确收敛”的方法，即该方法收敛到精确解（不同于 DGD），同时使用梯度 $nabla bold(h)$ 与固定步长。名称 EXTRA 是 EXact firsT-ordeR Algorithm 的缩写。在后续工作中，Shi、Ling、Wu 与 Yin 提出了 PG-EXTRA [395]，作为 EXTRA 的推广，可容纳可邻近化函数。Li 与 Yan [264] 证明，实际上 PG-EXTRA 在更激进的参数选择下仍收敛，具体为 $alpha < (3\/4 (1 + lambda_n (W)) + 1\/2)\/L$ 且 $tilde(W) = (W + I)\/2$。Li、Shi 与 Yan 提出了 NIDS [255]，作为 PG-EXTRA 的改进，允许步长 $alpha$ 独立于网络拓扑选择。

*有向图。* 若图的边从一个节点指向另一个节点，则称该图是有向图（digraph）。若主体 $i$ 可以直接向主体 $j$ 发送信息而反之不行，我们用有向边 $(i, j)$ 建模这一连接，并允许混合矩阵 $W$ 中 $W_(j i) != 0$ 但要求 $W_(i j) = 0$。（因此 $W$ 不对称。）有向图的去中心化方法往往使用“push-sum”技术 [215, 294]，并且似乎无法通过算子分裂获得。

*其他方法。* 还有大量本章未涵盖的去中心化优化方法研究。Terelius、Topcu 与 Murray 提出了基于对偶分解的去中心化方法 [434]。Zhu 与 Marinez [494] 引入了梯度跟踪；见习题 11.18 与 11.19。方法 [296, 469, 255, 334] 允许利用主体本地信息选择步长，类似于 NIDS。Nedic、Olshevsky 与 Shi [295] 引入了 DIGing 方法，并证明它在某些时变图上具有线性收敛；见习题 11.19。Yuan、Ying、Zhao 与 Sayed [483, 482] 提出了类似于 NIDS 且也支持左随机矩阵的方法。Scaman 等人 [378, 379, 380] 建立了梯度复杂度与通信复杂度的下界。加速去中心化方法是另一大类工作 [335, 379, 232, 378, 438]。Lian 等人 [266, 267] 引入了用于深度学习的随机梯度下降的去中心化变体。Wu 等人 [456] 把 PG-EXTRA 推广到带信息延迟的异步通信。

#unnumhead[习题]

#exer("11.1")[包络定理。设 $f : X times Y -> RR$，$h(y) = inf_(x in X) f(x, y)$。假设 $X subset.eq RR^m$ 非空，$Y subset.eq RR^n$ 是开集，对所有 $y in Y$ 有 $h(y) > -infinity$，对每个固定 $x in X$，$f(x, y)$ 关于 $y in Y$ 可微，$h$ 在 $y in Y$ 处可微，且 $x^? (y) in argmin_(x in X) f(x, y)$ 存在。证明

  #align(center, math.equation(block: true, numbering: none, $nabla_y h(y) = (nabla_y f)(x^? (y), y).$))

  *提示。* 注意对所有 $x in X$ 与 $z in Y$ 有 $f(x, z) - h(z) >= 0$。给定 $y in Y$，证明作为 $z$ 的函数，$f(x^? (y), z) - h(z)$ 在 $z = y$ 处极小。
  *注记。* 当假设凸性时，可微性假设可以去掉。这些设定在习题 11.2 与 11.3 中探讨。
  *注记。* 由相同推理，若 $h(y) = sup_(x in X) f(x, y)$，则 $x^? (y) in argmax_(x in X) f(x, y)$，且 $nabla_y h(y) = (nabla_y f)(x^? (y), y)$。]

#exer("11.2")[带部分极小的次梯度。设 $f(x, y)$（$x in RR^m$，$y in RR^n$）是凸函数（$f$ 关于 $x$ 与 $y$ 联合凸）。令 $h(y) = inf_(x in RR^m) f(x, y)$。证明：
  (a) $h : RR^n -> RR union {plus.minus infinity}$ 是凸的；
  (b) 对一切 $y in RR^n$，若 $x^? (y) in argmin_(x in RR^m) f(x, y)$ 存在，则 $(0, g) in partial f(x^? (y), y)$ 当且仅当 $g in partial h(y)$。
  *注记。* 即使 $f$ 是 CCP 函数，$h$ 也可能不是真的。]

#exer("11.3")[带部分极大的次梯度。设 $f(v, y)$（$v in RR^m$，$y in RR^n$）对每个固定的 $v$ 关于 $y$ 凸。令 $h(y) = sup_(v in RR^m) f(v, y)$。证明：
  (a) $h : RR^n -> RR union {plus.minus infinity}$ 是凸的；
  (b) 对一切 $y in RR^n$，若 $v^? (y) in argmax_(v in RR^m) f(v, y)$ 存在，则 $g in (partial_y f)(v^? (y), y)$ 蕴涵 $g in partial h(y)$。需要说明，$g in (partial_y f)(v^? (y), y)$ 意指对一切 $z in RR^n$ 有 $f(v^? (y), z) >= f(v^? (y), y) + ⟨g, z - y⟩$。]

#exer("11.4")[原分解与对偶分解的对偶性。设 $f(x, y)$ 是关于 $x in RR^p$ 与 $y in RR^q$ 的函数。定义

  #align(center, math.equation(block: true, numbering: none, $phi(y) = inf_(x in RR^p) f(x, y), quad psi(v) = sup_(x in RR^p, y in RR^q) {-f(x, y) + ⟨v, y⟩}.$))

  证明 $psi = phi^*$。]

#exer("11.5")[线性约束指示函数的次梯度。证明以下命题。
  (a) 设 $A in RR^(m times n)$、$b in RR^m$，$C = {x in RR^n : A x = b}$。对 $x in C$，$partial delta_C (x) = {A^top u : u in RR^m}$。特别地，对 $D = {(x, y) in RR^(n+m) : A x - y = b}$ 与 $(x, y) in D$，$partial delta_D (x, y) = {[A^top u; -u] : u in RR^m}$。
  (b) 设 $A = [A_1; A_2] in RR^((m_1 + m_2) times n)$、$b = [b_1; b_2] in RR^(m_1 + m_2)$、$C = {x in RR^n : A x <= b}$。假设 $x in C$ 满足 $A_1 x = b_1$ 且 $A_2 x < b_2$。则 $partial delta_C (x) = {A^top u : u = [u_1; u_2] in RR^(m_1 + m_2), u_1 >= 0, u_2 = 0} = {A_1^top u_1 : u_1 in RR^(m_1), u_1 >= 0}$。（需要说明，$u_1$ 与 $u_2$ 分别对应于 $A_1$ 与 $A_2$。）特别地，对 $D = {(x, y) in RR^(n+m) : A x - y <= b}$ 与满足 $A_1 x = b_1$、$A_2 x < b_2$ 的 $(x, y) in C$，$partial delta_D (x, y) = {[A^top u; -u] : u = [u_1; u_2] in RR^m, u_1 >= 0, u_2 = 0}$。向量 $u$ 与 Lagrange 乘子一致。]

#exer("11.6")[带线性约束极小化目标的次梯度。考虑

  #align(center, math.equation(block: true, numbering: none, $h(x, y) = delta_({(x, y) in RR^(p+q) | A x <= y})(x, y) + f(x),$))

  其中 $A in RR^(q times p)$，$f$ 是 CCP 函数，$<=$ 表示逐元素不等式。令 $phi(y) = inf_(x in RR^p) h(x, y)$，其值等于问题 $argmin_(x in RR^p) f(x)$，s.t. $A x <= y$ 的最优值。假设 $(x^? (y), u^? (y))$ 是使强对偶成立的原–对偶解对，即 $(x^? (y), u^? (y))$ 是 $L(x, mu) = f(x) + ⟨mu, A x - y⟩$ 的鞍点。证明 $-u^? (y) in partial phi(y)$。]

#exer("11.7")[分布式 ADMM = 分布式 DRS。证明分布式 ADMM

  #align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_((1\/alpha) f_i)(overline(x)^k - (1\/alpha) u_i^k); quad u_i^(k+1) = u_i^k + alpha(x_i^(k+1) - overline(x)^(k+1))$))

  与分布式 DRS

  #align(center, math.equation(block: true, numbering: none, $x_i^(k+1\/2) = Prox_((1\/alpha) f_i)(z_i^k); quad z_i^(k+1) = z_i^k - overline(z)^k + 2 overline(x)^(k+1\/2) - x_i^(k+1\/2)$))

  在变量替换后生成完全相同迭代点序列的意义下等价。
  *提示。* 注意 $u_1^k, dots, u_n^k$ 在初始迭代之后均值为 0。]

#exer("11.8")[共识的对偶。考虑共识集 $C = {(x_1, dots, x_n) in RR^(p n) | x_1 = dots.c = x_n}$。证明 $C$ 的正交补（如习题 2.34 中所定义）为

  #align(center, math.equation(block: true, numbering: none, $C^perp = {(v_1, dots, v_n) in RR^(p n) | v_1 + dots.c + v_n = 0}.$))]

#exer("11.9")[带原分解的 DRS。考虑原分解形式

  #align(center, math.equation(block: true, numbering: none, $argmin_(z in RR^q) sum_(i=1)^n phi_i (z),$))

  其中 $phi_i (z) = inf_(x in RR^p) f_i (x, z)$。证明应用于共识形式 $argmin_(z_1, dots, z_n in RR^q) sum_(i=1)^n phi_i (z_i) + delta_C (z_1, dots, z_n)$ 的 DRS 等价于分布式 ADMM：

  #align(center, math.equation(block: true, numbering: none, $z_i^(k+1) = Prox_((1\/alpha) phi_i)(overline(z)^k - (1\/alpha) u_i^k); quad u_i^(k+1) = u_i^k + alpha(z_i^(k+1) - overline(z)^(k+1)) quad (i = 1, dots, n).$))

  为简单起见，假设所有凸函数都是 CCP 函数。
  *注记。* 注意 $Prox_((1\/alpha) phi_i)(z_0)$ 可以通过关于 $x, z$ 极小化 $f(x, z) + alpha/2 norm(z - z_0)^2$ 并返回 $z$ 来计算。]

#exer("11.10")[带对偶分解的 DRS。考虑对偶分解形式

  #align(center, math.equation(block: true, numbering: none, $argmin_(v_1, dots, v_n in RR^q) sum_(i=1)^n psi_i (v_i) + delta_(C^perp)(v_1, dots, v_n),$))

  其中 $psi_i (v_i) = sup_(x_i in RR^p, z_i in RR^q) {-f_i (x_i, z_i) + ⟨v_i, z_i⟩}$，$C^perp = {(v_1, dots, v_n) in RR^(q n) | v_1 + dots.c + v_n = 0}$。证明应用于该形式的 DRS 等价于习题 11.9 的方法。为简单起见，假设所有凸函数都是 CCP 函数。
  *提示。* 虽然可以直接计算 DRS 的应用并建立等价性，但这一替代途径更有洞察力。使用习题 11.8 与 2.34，然后使用习题 11.4 以及 §9.3 讨论的 DRS 自对偶性质。]

#exer("11.11")[基于 FLiP-ADMM 的去中心化优化。考虑

  #align(center, math.equation(block: true, numbering: none, $argmin_({x_i}_(i in V), {y_e}_(e in E)) sum_(i in V) (f_i (x_i) + h_i (x_i)) quad "s.t." quad cases(x_i - y_e = 0, x_j - y_e = 0) quad forall e = {i, j} in E,$))

  其中 $f_i$ 是 CCP 函数，$h_i$ 是 CCP 且 $L$-光滑函数（$i in V$）。推导去中心化 FLiP-ADMM，并利用定理 6 得到收敛条件。]

#exer("11.12")[另一种基于 ADMM 的去中心化方法。证明形式

  #align(center, math.equation(block: true, numbering: none, $argmin_({x_i, y_i}_(i in V)) sum_(i in V) f_i (x_i) quad "s.t." quad x_i = y_i quad (forall i in V), quad cases(x_i - y_j = 0, x_j - y_i = 0) quad (forall {i, j} in E)$))

  等价于 (11.3)。应用 ADMM 导出对所有 $i in V$：

  #align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_((alpha(abs(cal(N)_i) + 1))^(-1) f_i)(1/(abs(cal(N)_i) + 1) sum_(j in cal(N)_i union {i}) y_j^k - 1/alpha v_i^k); \
    y_i^(k+1) = 1/(abs(cal(N)_i) + 1) sum_(j in cal(N)_i union {i}) x_j^(k+1); \
    v_i^(k+1) = v_i^k + alpha x_i^(k+1) - alpha/(abs(cal(N)_i) + 1) sum_(j in cal(N)_i union {i}) y_j^(k+1).$))

  并解释该方法为何是去中心化的。]

#exer("11.13")[二分图上的去中心化 ADMM。若存在 $V$ 的划分 $V_l$ 与 $V_r$（即 $V_l union V_r = V$ 且 $V_l inter V_r = emptyset$）使得 $V_l$ 与 $V_r$ 内部没有边（即对所有 ${i, j} in E$，$[i in V_l "且" j in V_r]$ 或 $[j in V_l "且" i in V_r]$），则称图 $G = (V, E)$ 是二分的。假设 $G = (V, E)$ 是二分图。证明直接应用于

  #align(center, math.equation(block: true, numbering: none, $argmin_({x_i}_(i in V_l), {y_j}_(j in V_r)) sum_(i in V_l) f_i (x_i) + sum_(j in V_r) f_j (y_j) quad "s.t." quad x_i = y_j quad forall {i, j} in E$))

  （不引入任何新变量）的 ADMM 为

  #align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = argmin_(x_i in RR^p) {f_i (x_i) + sum_(j in cal(N)_i) (⟨u_({i,j})^k, x_i - y_j^k⟩ + alpha/2 norm(x_i - y_j^k)^2)} quad forall i in V; \
    y_i^(k+1) = argmin_(y_i in RR^p) {f_j (y_j) + sum_(i in cal(N)_j) (⟨u_({i,j})^(k+1), x_i^(k+1) - y_j⟩ + alpha/2 norm(x_i^(k+1) - y_j)^2)} quad forall j in V; \
    u_e^(k+1) = u_e^k + alpha(x_i^(k+1) - y_j^(k+1)) quad forall e = {i, j} in E.$))

  （注：原书第二式中 $f_j$ 应与 $y_j$ 对应。）证明若对所有 $j in V_r$ 有 $f_j = 0$，则该方法进一步简化为对所有 $i in V$：

  #align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_((alpha abs(cal(N)_i))^(-1) f_i)(v_i^k); quad a_j^(k+1) = 1/abs(cal(N)_j) sum_(i in cal(N)_j) x_i^(k+1); quad v_i^(k+1) = v_i^k + 1/abs(cal(N)_i) sum_(j in cal(N)_i) (2 a_j^(k+1) - a_j^k) - x_i^(k+1).$))

  *注记。* 由于 ADMM 分别更新两个块，$V_l$ 与 $V_r$ 内部没有边导致（例 5.2 意义下的）可分离 ADMM 子问题。事实上，(11.3) 与习题 11.12 的表述可以理解为先构造二分图再应用 ADMM：对每条边 ${i, j} in E$，引入新节点 $k$ 并把 ${i, j}$ 替换为 ${i, k}$ 与 ${k, j}$（这一操作在图论中称为边的细分），把原节点放入 $V_l$，把新节点（$y$-节点）放入 $V_r$。]

#exer("11.14")[设 $W in RR^(n times n)$。考虑迭代 $bold(x)^(k+1) = W bold(x)^k$（$k = 0, 1, dots$）。则对所有起点 $bold(x)^0 = op("stack")(x_1^0, dots, x_n^0)$，$bold(x)^k -> bold(x)^?$ 成立（其中 $x^? = (1\/n)(x_1^0 + dots.c + x_n^0)$，$bold(x)^? = op("stack")(x^?, dots, x^?)$）当且仅当 (i) $W bold(1) = bold(1)$；(ii) $bold(1)^top W = bold(1)^top$；(iii) $1 = lambda_1 (W) > abs(lambda_2 (W)) >= dots.c >= abs(lambda_n (W))$。为简单起见，假设 $W$ 可对角化，即存在分解 $W = V Lambda V^(-1)$，其中 $Lambda in CC^(n times n)$ 是对角矩阵，对角分量为 $lambda_1, dots, lambda_n$，$V in CC^(n times n)$ 可逆。（Jordan 标准形可用于证明不可对角化的结果。）
  *提示。* 若令 $v_i$ 为 $V$ 的第 $i$ 列、$u_i^top$ 为 $V^(-1)$ 的第 $i$ 行，则 $v_i$ 是 $W$ 对应于 $lambda_i$ 的特征向量，$u_i$ 是 $W^top$ 对应于 $lambda_i$ 的特征向量，且 $W^k = sum_(i=1)^n lambda_i^k v_i u_i^top$。]

#exer("11.15")[共识条件的等价性。考虑 (11.5) 中的 $bold(x) = op("stack")(x_1, dots, x_n) in RR^(n times p)$ 以及满足 $W bold(1) = bold(1)$ 与 $N(I - W) = span(bold(1))$ 的混合矩阵。用 $lambda_1, dots, lambda_n$ 表示 $W$ 的特征值。证明以下条件等价：
  (i) $x_1 = dots.c = x_n$；
  (ii) $(I - W) bold(x) = 0$；
  (iii) $norm(bold(x))_(I - W) = 0$（若 $W = W^top$ 且 $1 = lambda_1 > lambda_2 >= dots.c >= lambda_n$）；
  (iv) $(W^(-1) - I) bold(x) = 0$（若 $W$ 可逆）；
  (v) $norm(bold(x))_(W^(-1) - I) = 0$（若 $W = W^top$ 且 $1 = lambda_1 > lambda_2 >= dots.c >= lambda_n > 0$）；
  (vi) $U bold(x) = 0$（若 $W = W^top$、$1 = lambda_1 > lambda_2 >= dots.c >= lambda_n$，且 $U = U^top$、$U^2 = I - W$）。]

#exer("11.16")[含负条目的混合矩阵。设 $W in RR^(n times n)$，考虑去中心化平均方法 $bold(x)^(k+1) = W bold(x)^k$。由于

  $ norm(bold(x)^k - bold(x)^?)^2 tilde.op (rho(W - bold(1) bold(1)^top \/ n))^k norm(bold(x)^0 - bold(x)^?)^2, $ <eq-spectral-rate>

  其中 $bold(1) in RR^n$ 是所有条目均为 1 的向量，$rho$ 表示谱半径，我们把 $rho(W - bold(1) bold(1)^top \/ n)$ 解释为渐近收敛速率。接下来，考虑图 $G = (V, E)$，假设 $W$ 关于 $G$ 去中心化。考虑寻找具有最快渐近收敛速率的去中心化混合矩阵的问题：

  #align(center, math.equation(block: true, numbering: none, $argmin_(W in RR^(n times n)) rho(W - bold(1) bold(1)^top \/ n) quad "s.t." quad bold(1)^top W = bold(1)^top, quad W bold(1) = bold(1), quad W_(i j) = 0, {i, j} in.not E, i != j.$))

  然而优化非对称矩阵的谱半径是困难问题。因此进一步假设 $W$ 对称：

  #align(center, math.equation(block: true, numbering: none, $argmin_(W in RR^(n times n)) sigma_max(W - bold(1) bold(1)^top \/ n) quad "s.t." quad W = W^top, quad W bold(1) = bold(1), quad W_(i j) = 0, {i, j} in.not E, i != j,$))

  其中 $sigma_max$ 表示最大奇异值。该问题等价于

  #align(center, math.equation(block: true, numbering: none, $argmin_(s in RR, W in RR^(n times n)) s quad "s.t." quad -s I prec.eq W - bold(1) bold(1)^top \/ n prec.eq s I, quad W = W^top, quad W bold(1) = bold(1), quad W_(i j) = 0, {i, j} in.not E, i != j,$))

  其中 $prec.eq$ 表示半正定矩阵意义下的偏序。
  (a) 证明 (11.13)。
  (b) 数值求解图 11.3 所描绘的问题实例，并确认所描绘的解确实最优。（解不唯一。）
  (c) (b) 中的最优混合矩阵含有负权重。通过求解添加约束 $W_(i j) >= 0$（对所有 $i, j in {1, dots, n}$）的优化问题，证明负权重对于获得最优混合矩阵是必要的。
  *注记。* 对于约束稍复杂的优化问题，如此题，用 CVX、CVXPY 或 YALMIP 等库求解小规模实例往往更简单。对大规模实例，则需要使用高效的分裂方法。
  *注记。* 表述寻找最优对称混合矩阵的问题以及图 11.3 这一具体例子最早由 Xiao 与 Boyd 给出 [458]。]

#exer("11.17")[PG-EXTRA 的一般形式。考虑两个对称混合矩阵 $W, tilde(W) in RR^(n times n)$ 满足

  #align(center, math.equation(block: true, numbering: none, $W prec.eq tilde(W) prec.eq 1/2 (W + I), quad N(tilde(W) - W) = N(I - W) = span(bold(1)).$))

  选择 $tilde(W) = 1\/2 (W + I)$ 最为常见。由于 $tilde(W) - W succ.eq 0$，存在对称矩阵 $U in RR^(n times n)$ 使得 $U^2 = tilde(W) - W$，且 $U$ 满足 $N(U) = span(bold(1))$。

  (a) 证明

  #align(center, math.equation(block: true, numbering: none, $argmin_(bold(x) in RR^(n times p)) bold(f)(bold(x)) + bold(h)(bold(x)) + 1/(2 alpha) norm(bold(x))_(I - tilde(W))^2 quad "s.t." quad U bold(x) = 0$))

  等价于问题 (11.11)，且该原问题由 Lagrangian $L(bold(x), bold(u)) = bold(f)(bold(x)) + bold(h)(bold(x)) + 1\/(2 alpha) norm(bold(x))_(I - tilde(W))^2 + ⟨bold(u), U bold(x)⟩$ 生成。

  (b) 令

  #align(center, math.equation(block: true, numbering: none, $M = mat(alpha^(-1) I, -1/2 U; -1/2 U, alpha I).$))

  找 $partial L$ 的分解 $partial L = bb(F) + bb(H)$，使得关于 $(M + bb(F))^(-1)(M - bb(H))$ 的 FPI 为

  #align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = Prox_(alpha bold(f))(tilde(W) bold(x)^k - alpha nabla bold(h)(bold(x)^k) - alpha U bold(u)^k); quad bold(u)^(k+1) = bold(u)^k + alpha^(-1) U bold(x)^(k+1),$))

  其中 $bold(w)^0 = 0$。

  (c) 证明先前初始化 $bold(u)^0 = alpha^(-1) U bold(x)^0$、$bold(x)^0$ 任意的方法等价于

  #align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = Prox_(alpha bold(f))(W bold(x)^k - alpha nabla bold(h)(bold(x)^k) - bold(w)^k); quad bold(w)^(k+1) = bold(w)^k + (tilde(W) - W) bold(x)^k.$))

  （注：第二式应为 $bold(w)^(k+1) = bold(w)^k + (tilde(W) - W) bold(x)^k$。）该方法称为 PG-EXTRA 的一般形式。
  （提示：代换 $bold(w)^k = sum_(j=0)^(k-1) (tilde(W) - W) bold(x)^j$，并使用 $U^2 = tilde(W) - W$。）]

#exer("11.18")[网络中的共识跟踪。考虑满足 (11.7a)–(11.7c) 的混合矩阵 $W in RR^(n times n)$，$bold(y)^0, bold(y)^1, dots in RR^(n times p)$ 是给定序列。若 $bold(z)^0 = bold(y)^0$ 且对 $k = 0, 1, dots$ 有 $bold(z)^(k+1) = W bold(z)^k + bold(y)^(k+1) - bold(y)^k$，则称 $bold(z)^0, bold(z)^1, dots$ 是 $bold(y)^0, bold(y)^1, dots$ 的共识跟踪序列。定义 $bold(y)^k = op("stack")(y_1^k, dots, y_n^k)$、$bold(z)^k = op("stack")(z_1^k, dots, z_n^k)$。证明：
  (a) $1\/n sum_(i=1)^n z_i^k = 1\/n sum_(i=1)^n y_i^k$；
  (b) 若 $lim_(k -> infinity) bold(y)^k = op("stack")(y_1^?, dots, y_n^?)$，则 $lim_(k -> infinity) bold(z)^k = op("stack")(overline(y)^?, dots, overline(y)^?)$，其中 $overline(y)^? = 1\/n sum_(i=1)^n y_i^?$。
  *注记。* 其思想是 $bold(z)^k$“跟踪”均值 $1\/n sum_(j in V) y_j^k$，并在 $k -> infinity$ 的极限中处于共识。需要说明，$lim_(k -> infinity) bold(y)^k$ 不一定处于共识。]

#exer("11.19")[DIGing。考虑满足 (11.7a)–(11.7c) 的混合矩阵 $W in RR^(n times n)$ 与问题 $argmin_(bold(x) in RR^(n times p)) bold(h)(bold(x))$，s.t. $(I - W) bold(x) = 0$，其中 $bold(h)$ 可微。方法

  #align(center, math.equation(block: true, numbering: none, $bold(x)^(k+1) = W bold(x)^k - alpha bold(z)^k; quad bold(z)^(k+1) = W bold(z)^k + nabla bold(h)(bold(x)^(k+1)) - nabla bold(h)(bold(x)^k),$))

  其中 $bold(x)^0$ 初始化为处于共识，$bold(z)^0 = nabla bold(h)(bold(x)^0)$，称为分布式不精确梯度法兼梯度跟踪（DIGing）。$bold(x)^(k+1)$ 更新类似于 DGD，但用 $bold(z)^k$ 替换了 $alpha nabla bold(h)(bold(x)^k)$。$bold(z)^k$ 迭代点在习题 11.18 的意义下跟踪平均梯度 $1\/n sum_(i=1)^n nabla h_i (x_i^k)$。证明 DIGing 是习题 11.17 的一般 PG-EXTRA 在 $f = 0$、$tilde(W) = 2 W - I$、$hat(W) = W W$ 时的特例。（对应关系：取 $W_"DIG" = 2W - I$，$tilde(W)_"DIG" = W^2$。）
  *注记。* DIGing 由 Nedic、Olshevsky 与 Shi [295] 针对时变图（即 $W$ 不固定而随 $k$ 变化）引入。本题中我们把固定 $W$ 的 DIGing 推导为 PG-EXTRA 的实例。]

#exer("11.20")[NIDS 的局部步长。考虑满足 $N(I - W) = span(bold(1))$ 且 $1 = lambda_1 > max{lambda_2, dots, lambda_n}$ 的对称混合矩阵 $W = W^top in RR^(n times n)$。令 $U in RR^(n times n)$ 是对称矩阵，满足 $U^2 = 1\/2 (I - W)$。考虑

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^(n times p)) f(x) + h(x) + delta_({0})(U x),$))

  其中记号与 NIDS 设定相同。假设 $f_1, dots, f_n$ 与 $h_1, dots, h_n$ 是 CCP 函数，但每个 $h_i$ 是 $L_i$-光滑的（$i = 1, dots, n$）。推导一个允许每个主体 $i$ 使用其个体步长 $alpha_i < 2\/L_i$ 的 NIDS 变体。

  令 $gamma_i = 2\/L_i$（$i = 1, dots, n$），并定义

  #align(center, math.equation(block: true, numbering: none, $Gamma = op("diag")(gamma_1, dots, gamma_n) = mat(gamma_1, , ; , dots.down, ; , , gamma_n).$))

  定义 $overline(x) in RR^(n times p)$ 使 $x = Gamma overline(x)$。定义 $overline(f)(overline(x)) = f(Gamma overline(x))$、$overline(h)(overline(x)) = h(Gamma overline(x))$，以及 $overline(U) = U Gamma$。

  (a) 证明 $overline(h)$ 是 2-光滑的。
  (b) 证明把 PD3O 应用于等价形式 $argmin_(overline(x) in RR^(n times p)) overline(f)(overline(x)) + overline(h)(overline(x)) + delta_({0})(overline(U) overline(x))$ 得到迭代

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_F (z^k); quad z^(k+1) = z^k - x^(k+1) + M(2 x^(k+1) - x^k + op("diag")(alpha_1, dots, alpha_n)(nabla h(x^k) - nabla h(x^(k+1)))),$))

  其中 $alpha_i = alpha gamma_i^2$（$i = 1, dots, n$），$F(x) = sum_(i=1)^n alpha_i f_i (x_i)$，$M = I - beta\/2 op("diag")(alpha_1, dots, alpha_n)(I - W)$。

  (c) 证明若 $alpha_i in (0, 2\/L_i)$（$i = 1, dots, n$）且 $alpha_1, dots, alpha_n, beta > 0$ 满足

  #align(center, math.equation(block: true, numbering: none, $beta/2 lambda_max(diag(sqrt(alpha_1), dots, sqrt(alpha_n))(I - W) diag(sqrt(alpha_1), dots, sqrt(alpha_n))) <= 1,$))

  则迭代收敛。

  *注记。* 这一版本的 NIDS 也出现在 Li、Shi 与 Yan 的原始 NIDS 论文 [255] 中。]
