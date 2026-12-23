// 第 5 章 高关节数足式机器人
#import "template.typ": *

#pagebreak(weak: true)

= 第 5 章 高关节数足式机器人

上一章介绍的被动动态行走机器人和跳跃机器人，抓住了腿部运动的基本动力学------这些动力学本质上是非线性的，并且会因与环境接触的建立和断开而夹杂着冲量事件。但如果你开始阅读人形机器人，或四足机器人等多足机器人的文献，就会发现一批截然不同的思想占据了中心舞台，例如“零力矩点”和足步规划。本章的目标就是深入这个世界。

关于复杂（高度关节化）腿式机器人，最令人意外的事情之一，也许就是在估计、规划和控制中，简单模型占据了主导地位。当你有足够的自由度，能够让双脚（近似）独立于身体的运动而移动时，这些抽象模型就会变得很有价值。

由于我们的机器人正变得越来越复杂，我需要使用稍微更强一些的记号。在 Drake 中，我们使用#link("https://drake.mit.edu/doxygen_cxx/group__multibody__notation.html")[单体字母记号]，并在#link("https://manipulation.csail.mit.edu/pick.html#monogram")[此处针对运动学]、#link("https://manipulation.csail.mit.edu/pick.html#jacobian")[微分运动学（速度）]以及#link("https://manipulation.csail.mit.edu/clutter.html#spatial_force")[此处针对力]定义了其空间代数。

== 5.1 一个思想实验

让我们从一个模型开始讨论。这个模型看起来可能与腿式机器人的世界相去甚远，但我认为它是思考这个问题的一种非常有用的方式。

=== 5.1.1 一个航天器模型

#utodo[在图中为各力添加下标。]

#ufig-box([#image("figures/zmp_thrusters.svg", width: 50%)], caption: [带有多个推进器的刚体飞行器模型。])

设想你有一台飞行器，将它建模为重力场中的单个刚体，并在其上安装若干个力“推进器”。我们将在世界坐标系 $zws^W X^B$ 中描述刚体的位姿，由其位置 $\( x \, z \)$ 和姿态 $theta$ 参数化，并取质心位于该刚体坐标系的原点。从质心指向推进器 $i$ 的向量在世界坐标系中由 $zws^B p_W^(B_i)$ 给出，从而得到运动方程：

#ueqno($ m dot.double(x) = sum_i f_(i \, W_x)^(B_i) \, $, "(5.1)")

#ueqno($ m dot.double(z) = sum_i f_(i \, W_z)^(B_i) - m g \, $, "(5.2)")

#ueqno($ I dot.double(theta) = sum_i \[ zws^B p_W^(B_i) \( theta \) times f_(i \, W)^(B_i) \]_y \, $, "(5.3)")

其中，我用 $f_(i \, W_x)^(B_i)$ 表示在世界坐标系中表达的、作用于 $B$ 上推进器 $i$ 所在位置的力的 $x$ 分量，并取最后一行叉积的 $y$ 轴分量。你可以将其与#link("acrobot.html#planar_quadrotor")[平面四旋翼]的运动方程进行比较；唯一的区别是，我在这里用世界坐标而不是刚体坐标来表示力的输入。

我们的目标是将航天器移动到期望的位置/姿态，并使其保持在那里。如果取输入为 $f_(i \, W)^(B_i)$，那么平移动力学是仿射的（线性部分加上一个常数项）。假设推进器的位置随航天器一起旋转，则旋转动力学是非线性的。但对于小角度，我们可以先进行线性化和坐标变换，再使用 LQR 来稳定一个可镇定的不动点；甚至可以使用时变 LQR 来规划并跟踪期望轨迹。如果再加入额外的线性约束，例如约束 $f_(m i n) lt.eq f_(i \, W)^(B_i) lt.eq f_(m a x)$，我仍然可以使用线性模型预测控制（MPC）来规划并稳定期望运动。从各方面来看，这都是一个相对容易的控制问题。（如果确实考虑 $theta$ 中的非线性动力学，我们就需要借助非线性优化，但整体上仍然比较容易处理。）

现在假设你只有少量推进器（比如说两个），而且每个推进器都受到严格的输入约束。为了让问题更有意思，假设允许你移动推进器，因此 $zws^B upright("v")^(B_i) = frac(d, d t) zws^B p^(B_i)$ 成为一个额外的控制输入，但有一些重要限制：移动推进器时必须将其关闭（例如 $f_i^(B_i) = 0$ #emph[或] $zws^B upright("v")^(B_i) = 0$），并且推进器的移动速度也有限制 $\| zws^B upright("v")^(B_i) \| lt.eq upright("v")_(m a x)$。现在这个问题困难得多，尤其是因为形如“$x = 0$ 或 $y = 0$”的约束是非凸的。

我认为这是一个非常有用的思想实验；不知为何，我们的控制器需要作出一个实际上离散的决策：关闭推进器并移动它。最优控制框架应该能够支持这一点------你牺牲了短期的控制权限，以换取推进器长期处于理想位置所带来的收益，但我们尚未开发出能够妥善处理这种离散与连续相结合的决策工具。这里需要解决这个问题。

遗憾的是，尽管问题已经十分困难，为了使其与腿式机器人相关，我们还需要加入更多约束。现在进一步假设，推进器只能在世界坐标系中的某些位置开启，如下图所示：

#ufig-box([#image("figures/zmp_thrusters_w_regions.svg", width: 70%)], caption: [推进器仅在某些世界坐标位置才能施加推力时的情形。])

即使各个区域都是凸的，这些区域的并集也不一定构成凸集。此外，这些位置通常是在世界坐标系中表示的，而不是在机器人坐标系中，例如

#ueq($ upright(bold(A)) thin zws^W p_W^(B_i) \( theta \) lt.eq upright(bold(b)) . $)

=== 5.1.2 具有（无质量）腿部的机器人

在我看来，上述带有推进器的航天器问题是行走问题的一个核心组成部分。如果我们将行走机器人视为一个单一的刚体，$B$，并假设其腿部无质量，那么脚部就完全类似于可移动的推进器。如上所述，它们受到严格的约束------只有在接触地面时才能产生力，而且（通常）只能沿特定方向产生力，例如由“摩擦锥”所描述的情形（你可以推地面，但不能拉地面；对于库仑摩擦，平行于地面的力必须小于垂直于地面的力，这由摩擦系数描述，例如 $f_(i \, C_z)^(B_i) gt.eq 0 \, \| f_(i \, C_x)^(B_i) \| < mu f_(i \, C_z)^(B_i)$），其中 $C$ 是#link("multibody.html#contact")[接触坐标系]。

#ufig-box([#image("figures/hovercraftLegs.svg", width: 50%)], caption: [腿式机器人的足部接触力 $F_1$ 至 $F_4$ 示意图。])

你能把脚／推进器放在哪些位置，取决于腿部的运动学；你能以多快的速度移动它们，则取决于腿部的完整动力学------这些约束很难处理。但刚体的实际动力学，$B$，实际上仍然只是航天器动力学，而且依然很简单！

== 5.2 压力中心（CoP）与零力矩点（ZMP）

=== 5.2.1 平坦地形的特殊情形

尽管这不是唯一重要的情形，但我们的机器人在平坦或近乎平坦的地形上行走是极为常见的。在这种情况下，即使机器人在多个位置与地面接触（例如两个脚跟和两个脚趾），质心动力学的约束也可以非常简洁地概括出来。

#ufig-box([#image("figures/flat_terrain.svg", width: 80%)], caption: [机器人在平坦地面上推地时所受的外力。])

首先，在平坦地形上，$f_(i \, W_z)^(B_i)$ 表示接触点 $i$ 处力的法向分量。如果我们假设机器人只能推地面（而不能拉地面），那么这意味着

#ueq($ forall i \, f_(i \, W_z)^(B_i) gt.eq 0 arrow.r.double sum_i f_(i \, W_z)^(B_i) gt.eq 0 arrow.r.double dot.double(z) gt.eq - g . $)

换句话说，如果我无法拉动地面，那么我的质心朝向地面加速的加速度就不可能超过重力加速度。

此外，如果我们在地面上采用库仑摩擦模型，并设摩擦系数为 $mu$，那么

#ueq($ forall i \, \| f_(i \, W_x)^(B_i) \| lt.eq mu f_(i \, W_z)^(B_i) arrow.r.double sum_i \| f_(i \, W_x)^(B_i) \| lt.eq mu sum_i f_(i \, W_z)^(B_i) arrow.r.double \| dot.double(x) \| lt.eq mu \( dot.double(z) + g \) . $)

例如，如果我让质心高度保持匀速，那么 $dot.double(z) = 0$ 且 $\| dot.double(x) \| lt.eq mu g$；这很好地提醒我们，如果你想能够在世界中四处移动，摩擦是多么重要。

更进一步，我们将地面上的“压力中心”（CoP）定义为这样一个点：

#ueq($ mat(delim: "[", x_(c p); z_(c p)) equiv thin zws^W p_W^(R_(c p)) = frac(sum_i zws^W p_W^(B_i) thin f_(W_z)^(B_i), sum_i f_(W_z)^(B_i)) . $)

在平坦地形上，由于所有 $zws^W p_(W_z)^(B_i)$ 都相等，$z_(c p)$ 就是地形的高度。事实上，压力中心就是一个“零力矩点”（ZMP）------我们将在下文证明这一性质------而力矩平衡方程（见下文）给出了压力中心位置与质心动力学之间的一个非常重要的关系：

#ueqno($ \( m dot.double(z) + m g \) \( x_(c p) - x \) = \( z_(c p) - z \) m dot.double(x) - I dot.double(theta) . $, "(5.4)")

如果 $dot.double(z) = dot.double(theta) = 0$，或者更一般地说，如果关于质心的竖直动量和角动量的变化率很小，那么就会得到著名的“ZMP 方程”：

#ueqno($ dot.double(x) = g frac(\( x - x_(c p) \), \( z - z_(c p) \)) . $, "(5.5)")

因此，压力中心的位置完全确定了质心的加速度，反之亦然！此外，当 $z - z_(c p)$ 为常数（质心相对于地面保持恒定高度）或遵循预先设定的规律时，剩余的关系是仿射的------这一性质可以从多个方面加以利用。

例如，我们可以很容易地将压力中心的约束与 $dot.double(x)$ 的约束联系起来。由定义很容易验证，压力中心必须位于地面接触点的#link("http://en.wikipedia.org/wiki/Convex_hull")[凸包]内。因此，如果我们采用 $dot.double(z) = dot.double(theta) = 0$ 策略，那么在给定地面接触位置的情况下，这直接对质心可能的加速度施加了严格的界限。

=== 5.2.2 补充说明：零力矩点的推导

在当前关于腿式机器人的文献中，零力矩点（ZMP）被频繁讨论。遗憾的是，它周围也存在一定程度的混淆；许多人以略有不同的方式定义了 ZMP（例如，\[40\] 给出了总结）。因此，在这里给出一个简单的推导是合理的。

首先，让我们回顾一下，对于刚体系统，我总是可以将许多外力的作用合成为作用于物体上的单一#emph[力旋量]（力和力矩）------这只是因为 $F_i$ 项在运动方程中是线性进入的。具体而言，任意点 $A$ 的位置 $p^A$：

#ufig-box([#image("figures/zmp_derivation.svg", width: 50%)], caption: [将任意点 $A$ 处的多个外力合成单一力旋量 $F_"net"^A$、$tau_"net"^A$ 的示意图。])

我可以将运动方程改写为

#ueq($ m dot.double(x) = & sum_i f_(W_x)^(B_i) = f_(n e t \, W_x)^A \,\
m dot.double(z) = & sum_i f_(W_z)^(B_i) - m g = f_(n e t \, W_z)^A - m g \,\
I dot.double(theta) = & sum_i \[ zws^B p_W^(B_i) times f_W^(B_i) \]_y = \[ zws^B p_W^A times f_(n e t \, W)^A \]_y + tau_(n e t \, W)^A \, $)

其中 $f_(n e t)^A = sum_i f^(B_i)$，而 $tau_(n e t)^A$ 的值取决于位置 $p^A$。对于某些 $p^A$ 的选择，我们可以使 $tau_(n e t)^A = 0$。我们将这些点称为 $upright("ZMP")$，对于这些点，有

#ueqno($ \[ zws^B p_W^(upright("ZMP")) times f_(n e t \, W)^(upright("ZMP")) \]_y = zws^B p_(W_z)^(upright("ZMP")) f_(n e t \, W_x)^(upright("ZMP")) - zws^B p_(W_x)^(upright("ZMP")) f_(n e t \, W_z)^(upright("ZMP")) = sum_i \[ zws^B p_W^(B_i) times f_W^(B_i) \]_y . $, "(5.6)")

我们可以看到，只要存在地面反作用力（$f_(n e t \, W_z)^(upright("ZMP")) eq.not 0$），就会有一整条解的直线 $zws^B p_(W_x)^(upright("ZMP")) = a thin zws^B p_(W_z)^(upright("ZMP")) + b$，其中必有一个解会与地形相交。对于步行机器人而言，正是地面上这个可以用单一力矢量（且无力矩）描述外部力旋的点，才是著名的“零力矩点”（ZMP）。

#ubox("定义", [零力矩点（ZMP）])[
作用在机器人上的所有外力，总可以归结为作用于任意点 $P$ 的单一#link("https://manipulation.csail.mit.edu/clutter.html#spatial_force")[空间力]。如果在 $P$ 处，总空间力的旋转分量（例如力矩）为零，我们就称 $P$ 为“零力矩点”。

对于在平坦地形上行走，按照惯例，我们将地形上唯一的零力矩点称为“ZMP”。
]

我们可以用 ZMP 来重写运动方程。将运动方程代入方程 5.6，以替换 $f_(n e t)^(upright("ZMP"))$ 中的各项，得到

#ueq($ zws^B p_(W_z)^(upright("ZMP")) m dot.double(x) - zws^B p_(W_x)^(upright("ZMP")) \( m dot.double(z) + m g \) = I dot.double(theta) . $)

但这恰恰就是上面给出的方程 5.4。

此外，由于

#ueq($ sum_i \[ zws^B p_W^(B_i) times f_W^(B_i) \]_y = sum_i \( zws^B p_(W_z)^(B_i) f_(W_x)^(B_i) - zws^B p_(W_x)^(B_i) f_(W_z)^(B_i) \) \, $)

并且对于#emph[平坦地形]，有

#ueq($ sum_i zws^B p_(W_z)^(B_i) f_(W_x)^(B_i) = zws^B p_(W_z)^(upright("ZMP")) sum_i f_(W_x)^(B_i) = zws^B p_(W_z)^(upright("ZMP")) f_(n e t \, W_x)^(upright("ZMP")) \, $)

因此，我们可以看到这个 ZMP 正是压力中心（CoP）：

#ueq($ zws^B p_(W_x)^(upright("ZMP")) = frac(sum_i zws^B p_(W_x)^(B_i) f_(W_z)^(B_i), sum_i f_(W_z)^(B_i)) . $)

在三维情况下，我们求解地面上满足 $tau_(n e t \, W_y)^(upright("ZMP")) = tau_(n e t \, W_x)^(upright("ZMP")) = 0$ 的点，但允许 $tau_(n e t \, W_z)^(upright("ZMP")) eq.not 0$ 在 $y$ 轴上提取出类似的方程：

#ueq($ zws^B p_(W_z)^(upright("ZMP")) m dot.double(y) - zws^B p_(W_y)^(upright("ZMP")) \( m dot.double(z) + m g \) = I dot.double(theta) . $)

=== 5.2.3 关于碰撞动力学的一点说明

在上一章中，我们花了较多篇幅讨论碰撞动力学，例如用混合动力学系统中的守卫来刻画它，该守卫会重置动力学。在这些模型中，我们采用脉冲式地面反作用力（这些力瞬时趋于无穷大，但做有限的功）来解释为避免穿入地面所必需的速度突变。这一论述可以自然地扩展到质心动力学。

不过，对于关节式机器人，腿部可以采用若干种不同策略，这些策略会影响质心动力学。例如，如果机器人像无轮缘轮那样用刚性腿撞击地面，那么绕碰撞点的角动量将守恒，但任何传入地面的动量都将损失。然而，如果机器人具有弹簧腿和无质量脚趾，就像 SLIP 模型那样，则无需损失任何能量。

许多高自由度腿式机器人采用的一种策略，是使其#emph[质心]的竖直分量保持恒定速度，

#ueq($ dot(z) = c quad arrow.r.double quad dot.double(z) = 0 \, $)

并尽量减小它们关于质心的角动量（此处为 $I dot(theta) = 0 arrow.r.double I dot.double(theta) = 0$）。采用这一策略时，如果摆动脚大致落在质心正下方，那么即使腿部刚度较大，碰撞也不会耗散能量------所有动量都守恒。这是人形机器人文献中大多数研究在分析质心动力学时忽略碰撞动力学的常见做法和依据。

== 5.3 基于 ZMP 的规划

理解压力中心与质心运动之间的关系，为我们规划复杂机器人的运动提供了若干重要工具。下面将介绍规划这些运动最常见的流程之一，它将问题分解为：

#enum(numbering: "1.",
  [规划落脚点（或更一般地，接触点）的位置，然后],
  [规划质心的运动，最后],
  [计算各个关节的运动，以实现所需的质心轨迹和落脚点轨迹]
)

这一流程始于著名的 ZMP 步行机器人（如本田的 ASIMO），最初侧重于在平坦地形上行走，但其中许多概念可以自然地推广到三维空间和更一般的机器人运动。

这里最值得注意的是，将复杂的规划问题分解为一系列更简单的规划问题。当然，这种分解需要付出一定代价------落脚点规划往往较为保守且偏重运动学，因为它并不直接考虑机器人的动力学。而质心规划也无法准确考虑关节层面的约束，例如关节位置限制或出力限制。但这些近似使得规划方案能够大幅简化。

=== 5.3.1 启发式落脚点规划

即将推出。关于我们在 Atlas 上采用的方法，参见 \[56, 57\]。

=== 5.3.2 规划质心轨迹

==== 5.3.2.1 ZMP“稳定性”指标

#ufig-box([#image("figures/zmp_planning.svg", width: 80%)], caption: [按所需时序指定期望 ZMP 的示意图。])

我们在 DARPA Robotics Challenge 中使用的实现见 \[58\]，并已在 Drake 中提供：#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1planning_1_1_zmp_planner.html")[`ZmpPlanner`]。

#ubox("例", [ZMP 规划器])[
我编写了一个简单示例：以标称落脚点位置调用规划器，生成一条在双脚中心之间移动的简单标称 ZMP 轨迹，然后调用 `ZmpPlanner` 生成质心轨迹。

#ufig-box([#image("figures/zmp_planner.svg", width: 90%)], caption: [ZmpPlanner 生成的标称 ZMP 轨迹与质心轨迹示例。])

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/humanoids/zmp_planner.ipynb")[在 Colab 中打开笔记本]

不妨亲自试一试！我特别建议修改落脚时间，观察它对质心轨迹的影响。

请注意，`ZmpPlanner` 除了生成标称规划外，还会生成一个反馈策略（作用于质心位置和速度）。
]

=== 5.3.3 从质心规划到全身规划

== 5.4 质心动力学

结果表明，我们在思想实验和零力矩点推导中使用的具体方程并不局限于单个物体和无质量腿的情形。尽管完整人形机器人的运动方程确实很复杂，但如果我们写出#emph[质心]的运动方程，那么这些动力学本质上就与上面推导的单物体情形相同。

=== 5.4.1 空间动量

在进一步增加复杂度之前，让我们先稍微推广单个刚体的记号。

在上述简单模型中，我们选择使用广义位置 $upright(bold(q)) = \[ theta \, x \, z \]$，其中 $x$ 和 $z$ 被视为质心的位置 $zws^W p^(B_(c m))$。我们注意到，这种特定的广义速度选择实际上对应着一个重要的物理量------#link("https://manipulation.csail.mit.edu/pick.html#jacobian")[空间速度]（角速度与平移速度的拼接）。使用完整的单体记号，我们可以将物体 B 的质心相对于世界坐标系的空间速度写为

#ueq($ zws^W V^(B_(c m)) = mat(delim: "[", zws^W dot(theta)^B; zws^W dot(p)^(B_(c m))) . $)

类似地，我们可以通过拼接力矩和力来定义#link("https://manipulation.csail.mit.edu/clutter.html#spatial_force")[空间力] $F_i^(B_(c m))$，并定义物体绕质心的#emph[空间惯量]：

#ueq($ M^(B \/ B_(c m)) = mat(delim: "[", I, 0, 0; 0, m, 0; 0, 0, m) \, $)

以及#emph[空间动量]矢量（角动量与线动量/平动动量的拼接）为

#ueq($ zws^W L^(B \/ B_(c m)) \( dot(upright(bold(q))) \) = mat(delim: "[", I dot(theta); m dot(x); m dot(z)) = M^(B \/ B_(c m)) zws^W V^(B_(c m)) . $)

现在注意到，方程 (5.1-5.3) 的左侧可以简单地写为

#ueqno($ zws^W dot(L)^(B \/ B_(c m)) \( dot.double(upright(bold(q))) \) = sum_i F_i^(B_(c m)) \, $, "(5.7)")

空间动量的变化率就等于作用于 $B_(c m)$ 的空间力之和。

=== 5.4.2 推广到多体系统

我们可以将整个机器人的#emph[依赖于构型]的质心 $R \,$ 写为各个连杆质心的（加权）和：

#ueq($ mat(delim: "[", x_(c m); z_(c m)) equiv zws^W p^(R_(c m)) \( upright(bold(q)) \) = frac(sum_i zws^W p^(B_(i \, c m)) \( upright(bold(q)) \) thin m_i, sum_i m_i) = frac(sum_i zws^W X^(B_i) \( upright(bold(q)) \) thin zws_i^B p^(B_(i \, c m)) thin m_i, sum_i m_i) . $)

可以定义整个机器人关于这一点的空间动量 $R \,$。它现在依赖于构型，但具有一种特别简单的形式：

#ueq($ zws^W L^(R \/ R_(c m)) \( upright(bold(q)) \, dot(upright(bold(q))) \) = upright(bold(A)) \( upright(bold(q)) \) dot(upright(bold(q))) \, $)

在 Drake 中，可以使用 `CalcSpatialMomentumInWorldAboutPoint()` 方法为 `MultibodyPlant` 计算它。矩阵 $upright(bold(A)) \( upright(bold(q)) \)$ 被称为质心动量矩阵\[59\]。这个全身空间动量的变化率仍由各力之和给出（前提是正确应用了空间变换）：

#ueqno($ zws^W dot(L)^(R \/ R_(c m)) \( upright(bold(q)) \, dot(upright(bold(q))) \, dot.double(upright(bold(q))) \) = upright(bold(A)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + dot(upright(bold(A))) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = sum_i F_i^(B_(c m)) . $, "(5.8)")

我想你已经在直觉上理解了这一点。想象你是一名宇航员，正处于（实际上）零重力环境中。如果你没有施加外力，那么你的质心加速度将为零，你的总角动量也将守恒。方程 (5.8) 只是将这一结论推广到仍然施加外力的情形。

让我非常明确地强调一个重要观点：#strong[这不是近似]。这些方程精确地描述了质心的运动（以及关于质心的角动量）。这里的简化并不是因为我们对动力学进行了近似，而是因为我们尚未纳入所有可能需要施加的约束：这些约束作用于我们通过肢体（受运动学约束限制）和驱动器（例如受转矩限制）所能产生的力。

== 5.5 全身控制

即将推出。例如，可参见 \[60, 57\]。

== 5.6 足步规划与抗推恢复

即将推出。例如，可参见 \[56, 57\]。关于抗推恢复的直观几何解释，可参见 \[61\]。

== 5.7 超越零力矩点规划

即将推出。例如，可参见 \[62, 57\]。

#ubox("例", [LittleDog 步态优化])[
#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/humanoids/littledog.ipynb")[在 Colab 中打开笔记本]
]

== 5.8 习题

#ubox("习题 1", [通过混合整数优化进行足步规划])[
在本习题中，我们实现 \[56\] 所提出的足步规划方法的一个简化版本。你可以在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/humanoids/exercises/footstep_planning.ipynb")[这个 Python 笔记本]中找到所有细节。你的目标是为足步规划器核心的混合整数规划编写大部分组成部分：

#enum(numbering: "(a)",
  [限制最大步长的约束。],
  [确保一只脚不能同时位于两块踏脚石上的约束。],
  [在机器人的每一步中，为每只脚分配一块踏脚石的约束。],
  [最小化步长平方和的目标函数。]
)
]

#ubox("习题 2", [理解零力矩点])[
#ufig-box([#image("figures/exercises/foot_on_ground.svg", width: 50%)], caption: [平坦地面上简化腿式机器人的模型。])

考虑一个抽象化的腿式机器人。假设足部（由点 HTP 围成）和长度为 $l$ 的腿均无质量。腿末端的质点 $m$ 代表机器人的身体。足部与腿通过 P 点的销关节连接。对于 (a,b,c,d) 各部分，假设 P 点销关节处没有驱动器。

#enum(numbering: "(a)",
  [请分别绘制摆锤、腿和足部的受力图。对于足部，假设地面反作用力仅作用于脚跟和脚趾。],
  [系统在 $theta = pi \/ 2 + 10^(- 3)$ 处是否稳定？],
  [对于足部，将地面上的零力矩点（ZMP）表示为 $theta$ 以及常数 $m \, h \, g \, l \, L_1 \, L_2$（按需）的函数。],
  [当 $theta$ 取何值时，ZMP 到达脚趾 $T$？当 $theta$ 取何值时，机器人的脚跟 $H$ 开始抬起？],
  [在本问题余下的部分中，假设踝部有一个执行器，其控制器能够完全抵消摆锤绕 $P$ 转动所产生的重力矩，因此 $dot.double(theta) = 0$。假设机器人即将摔倒。关于脚跟和脚趾处的地面反作用力，你能得出什么结论？],
  [在不摔倒的情况下，你能实现哪些范围内的 $theta$ 值？请用常数 $m \, h \, l \, L_1 \, L_2$（按需）表示你的答案。],
  [假设你正在设计一只（无质量的）足部，以最大化机器人在不摔倒情况下能够采用的姿态范围。假设我们可以在踝部施加力矩，且力矩不受限制。你希望足部更高还是更扁（$h$ 更大还是更小）？你希望足部更长还是更短（$L_1 + L_2$ 更大还是更小）？你会把踝部放在相对于脚跟和脚趾的什么位置？],
  [假设你正在为一只只会向前行走的机器人设计（无质量的）足部。因此，你希望让机器人的脚跟更容易抬离地面。假设我们可以在踝部施加力矩，且力矩不受限制。更高还是更扁的足部（$h$ 更大还是更小）会使向前行走更容易？更长和更短的 $L_1$ 哪个会使向前行走更容易？更长和更短的 $L_2$ 哪个会使向前行走更容易？]
)
]

#ubox("习题 3", [基于凸集图（GCS）的足步规划])[
在本习题中，我们实现一个简化版本的足步规划问题，将其表述为 GCS 中的最短路径问题（SPP）（由 \[63\] 提出）。与#link("humanoids.html#MIQP_footstep_planning")[本习题]中介绍的 MIQP 表述相比，使用 GCS 的凸松弛问题可归结为线性规划（LP）------它的计算效率高得多，因此具有更好的可扩展性。你可以在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/humanoids/exercises/footstep_planning_gcs.ipynb")[此 Python 笔记本]中找到所有细节。你的目标是为足步规划器的核心部分编写大部分组件，将规划任务转述为 GCS 中的最短路径问题：

#enum(numbering: "(a)",
  [根据踏脚石构造 GCS 的顶点。],
  [在顶点之间构造 GCS 的有效边。],
  [为每条边添加约束，以反映机器人的运动学约束。],
  [添加反映优化目标的边代价：最小化总步数。]
)
]

