// 第 17 章 经由接触的规划与控制
#import "template.typ": *

#pagebreak(weak: true)

= 第 17 章 经由接触的规划与控制

到目前为止，我们已经为“光滑”系统的规划与控制建立了一个相当强大的工具箱------所谓光滑系统，是指其运动方程由一个处处光滑的函数 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$ 所描述的系统。但是，我们#link("simple_legs.html")[对腿式机器人简单模型的讨论]表明，与外界建立和断开接触的动力学要复杂得多------这些动力学通常被建模为混合系统：在碰撞事件处存在由碰撞引起的不连续性，而在接触期间则受约束动力学支配（约束可以是软约束或硬约束）。

本章的目标是将我们的计算工具扩展到这一更丰富的模型类别中。我们的许多核心工具仍然适用：轨迹优化、李雅普诺夫分析（例如基于平方和的方法）以及线性二次型调节器（LQR）都有自然的对应形式。

让我们从一个热身练习开始：无轮缘轮的轨迹优化。我们基本上已经具备了所需的全部工具，而这个问题也将成为本章中推广我们方法的良好基础。

#ubox("例", [无轮缘轮的轨迹优化])[
#ufig-box([#image("figures/rimlessWheel.svg", width: 40%)], caption: [无轮缘轮。支撑腿的朝向角 $theta$ 以竖直轴为基准顺时针度量。])

#link("simple_legs.html#rimless_wheel")[无轮缘轮]是我们最简单的被动动力学行走器例子；它没有控制输入，却表现出一个被动稳定的滚动不动点。我们还#link("limit_cycles.html")[已经看到]，轨迹优化可以用来寻找光滑被动系统的极限环，例如通过构造一个直接配点问题：

#ueq($ "find"_(upright(bold(x)) \[ dot.op \] \, h) quad upright("subject to") quad & upright("collocation constraints") \( upright(bold(x)) \[ n \] \, upright(bold(x)) \[ n + 1 \] \, h \) \, quad forall n in \[ 0 \, N - 1 \]\
 & upright(bold(x)) \[ 0 \] = upright(bold(x)) \[ N \] \,\
 & h_(m i n) lt.eq h lt.eq h_(m a x) \, $)

其中 $h$ 是轨迹断点之间的时间步长。

事实证明，将这一方法应用于无轮缘轮相当直接。我们仍然要寻找一条周期轨迹，但现在必须考虑碰撞事件。我们可以通过修改周期性条件来做到这一点：令初始状态恰好位于碰撞之后，令最终状态恰好位于碰撞之前，并确保二者通过碰撞方程相互关联：

#ueq($ "find"_(upright(bold(x)) \[ dot.op \] \, h) quad upright("subject to") quad & upright("collocation constraints") \( upright(bold(x)) \[ n \] \, upright(bold(x)) \[ n + 1 \] \, h \) \, quad forall n in \[ 0 \, N - 1 \]\
 & theta \[ 0 \] = gamma - alpha \,\
 & theta \[ N \] = gamma + alpha \,\
 & dot(theta) \[ 0 \] = dot(theta) \[ N \] cos \( 2 alpha \)\
 & h_(m i n) lt.eq h lt.eq h_(m a x) . $)

尽管对于这个简单例子来说很可能并不需要（因为其动力学已经足够受限），但为了完备起见，还应添加约束以确保所有中间点都不处于接触状态，

#ueq($ gamma - alpha lt.eq theta \[ n \] < gamma + alpha \, quad forall n in \[ 1 \, N - 1 \] . $)

这样就得到了一个简洁干净的数值算法，用于寻找无轮缘轮的滚动极限环解。请动手试一试：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/contact/rimless_wheel.ipynb")[在 Colab 中打开笔记本]
]

无轮缘轮这一具体情形相当简洁。但在把它应用到罗盘步态、带膝关节的罗盘步态、弹簧负载倒立摆等模型之前，我们应该先停下来，找出一个更一般的形式。

== 17.1 （自治）混合系统

回想一下我们是如何为简单的足式机器人建模动力学的。首先，我们针对每种可能的接触构型（独立地）推导运动方程------例如，在弹簧负载倒立摆（SLIP）模型中，我们用一组方程描述飞行阶段质量的 $\( x \, y \)$ 位置，而用一组完全独立的、以极坐标写出的方程 $\( r \, theta \)$ 来描述支撑阶段。然后我们再做一些额外的工作来描述这些模型之间的转换------例如，在 SLIP 中，当脚首次触地时，我们从飞行阶段切换到支撑阶段。在仿真这个模型时，这意味着存在一个发生在脚与地面碰撞瞬间的离散“事件”，以及机器人状态的瞬时非连续变化（在这个例子中我们甚至更换了状态变量）。

#emph[混合系统]这一语言为我们描述这类系统提供了丰富的表达方式，以及一整套用于分析与控制的工具。“混合系统”这个术语有些多义，在这里我们用“混合”来指兼有离散时间和连续时间，而我们这里所考虑的这类系统有时被称为#emph[自治]混合系统，因为其内部动力学可以在没有任何外部输入的情况下引发离散变化（注：#super[†]这与例如动力传动系统的模型形成对比，后者的换挡是作为外部输入出现的）。在混合系统的表述中，我们用一组#emph[模式]来描述系统，每个模式由（理想情况下光滑的）连续动力学描述；用一组#emph[守卫]来描述系统，这里的守卫是连续函数，其零水平集刻画了触发事件的条件；再用一组#emph[重置]来描述由守卫触发的对状态的离散更新。每个守卫都与某个特定模式相关联，且每个模式可以有多个守卫。每个守卫至多对应一个重置。你偶尔会听到守卫被称为“见证函数”，因为它们在仿真中扮演的就是这一角色；而重置有时也被称为“转移函数”。

对于混合系统，我喜欢在脑海中保持的图像如下所示，这是一个简单的例子：机器人的脚跟着地。混合系统的解轨迹在每个模式内部是一条连续轨迹，当轨迹触及守卫的零水平集时（此处为脚跟与地面之间的距离变为零），就会被离散更新所打断，而重置映射则描述了状态变量的离散变化。

#ufig-box([#image("figures/hybrid.svg", width: 90%)], caption: [将接触建模为混合系统。])

对于这只机器人脚，我们可以把动力学分解为不同的模式：(1) 脚在空中，(2) 仅脚跟着地，(3) 脚跟和脚尖都在地上，(4) 仅脚尖着地（蹬地）。更一般地，我们把模式 $i$ 的动力学写作 $upright(bold(f))_i$，把标志着从模式 $i$ 转换到模式 $j$ 的守卫写作 $upright(bold(phi.alt))_(i \, j)$（其中在模式 $i$ 内部 $phi.alt_(i \, j) \( upright(bold(x))_i \) > 0$），并把从 $i$ 到 $j$ 的重置映射写作 $upright(bold(Delta))_(i \, j)$，如下图所示：

#ufig-box([#image("figures/hybrid_guard_reset.svg", width: 100%)], caption: [混合系统的语言：模式、守卫与重置映射。])

=== 17.1.1 混合轨迹优化

利用模式、守卫和重置这种更一般的语言，我们可以开始表述“混合轨迹优化”问题。在混合轨迹优化中，一个重要区别在于：一类是#emph[模式序列已知（apriori）]、优化只是求解连续时间轨迹的轨迹优化；另一类则是我们还必须找出模式序列。

==== 17.1.1.1 给定固定的模式序列

当模式序列固定时，混合轨迹优化可以简单到把多个独立的数学规划拼接成一个单一的数学规划，并通过约束边界条件来施加守卫/重置约束。用简写 $upright(bold(x))_k$ 表示序列第 $k$ 段的状态，用 $m_k$ 表示第 $k$ 段的模式，我们可以写出：

#ueq($ "find"_(upright(bold(x))_k \[ dot.op \] \, h_k) quad upright("subject to") quad & upright(bold(x))_0 \[ 0 \] = upright(bold(x))_0 \,\
forall k \, forall n_k in \[ 0 \, N_k - 1 \] \, quad & upright("collocation constraints")_(m_k) \( upright(bold(x))_k \[ n_k \] \, upright(bold(x))_k \[ n_k + 1 \] \, h_k \[ n_k \] \) \,\
 & h_(m i n) lt.eq h_k \[ n_k \] lt.eq h_(m a x) \,\
forall k in \[ 0 \, K - 1 \] quad & phi.alt_(m_k \, m_(k + 1)) \( upright(bold(x))_k \[ N_k \] \) = 0 \,\
 & upright(bold(x))_(k + 1) \[ 0 \] = upright(bold(Delta))_(m_k \, m_(k + 1)) \( upright(bold(x))_k \[ N_k \] \) \,\
forall k \, n_k \, m in G quad & phi.alt_(m_k \, m) \( upright(bold(x))_k \[ n_k \] \) > 0 . $)

最后一行中的约束确保没有任何轨迹与#emph[未排定的]守卫相交，而 $G$ 取为由 $k \, n_k \, m$ 组成的元组，其中列出#emph[除]已排定守卫#emph[之外]的所有守卫及其时刻。接下来自然可以添加控制输入（作为额外的决策变量），并添加目标函数以及更多约束。

#ubox("例", [一个篮球花式投篮。])[
作为这种混合轨迹优化的一个简单例子，我觉得看看能否把寻找优化篮球“花式投篮”初始条件的问题形式化，会很有趣。我快速搜索了一下，找到了#link("https://youtu.be/Mayx9OrXWIM")[这个视频]作为灵感。

让我们从更简单的开始------只考虑“击地传球”。我们可以用一些非常简单的动力学来刻画弹跳球（在平面内、忽略旋转）的动力学：

#ueq($ upright(bold(q)) = mat(delim: "[", x; z) \, #h(2em) dot.double(upright(bold(q))) = mat(delim: "[", 0; - g) . $)

在任何一个时长为 $h$ 的无接触时间区间内，我们实际上可以完美地积分这些动力学：

#ueq($ upright(bold(x)) \( t + h \) = mat(delim: "[", x \( t \) + h dot(x) \( t \); z \( t \) + h dot(z) \( t \) - 1 / 2 g h^2; dot(x) \( t \); dot(z) \( t \) - h g) . $)

对于击地传球，我们只考虑与地面的碰撞，因此有一个守卫 $upright(bold(phi.alt)) \( upright(bold(x)) \) = z \,$，它在 $z = 0$ 时触发，还有一个重置映射，它假设是具有#link("https://en.wikipedia.org/wiki/Coefficient_of_restitution")[恢复系数] $e$ 的弹性碰撞：

#ueq($ upright(bold(x))^(+) = upright(bold(Delta)) \( upright(bold(x))^(-) \) = mat(delim: "[", x^(-), z^(-), dot(x)^(-), - e dot(z)^(-))^T . $)

我们把问题形式化为：给定球的初始位置 $\( x = 0 \, z = 1 \)$ 和 4 米外的最终位置 $\( x = 4 \, z = 1 \)$，求使球在 5 秒内到达目标的初始速度。显然，这意味着 $dot(x) \( 0 \) = 4 \/ 5 .$ 有趣的问题在于------我们应该如何处理 $dot(z) \( 0 \)$？这个问题有多个解------分别对应不同的弹跳次数。我们可以用一个简单的混合轨迹优化把它们全部找出来，利用的观察是：每个弹跳次数都有两个可能的解------一个以正的 $dot(z) \( 0 \)$ 开始，一个以负的 $dot(z) \( 0 \)$ 开始。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/contact/basketball.ipynb")[在 Colab 中打开笔记本]

#ufig-box([#image("figures/bounce_pass.svg", width: 100%)], caption: [寻找“反弹传球”解轨迹的轨迹优化。图中画出了 2 次、3 次和 4 次反弹时找到的所有解……不过如果你要在球场上用这招，我觉得还是只反弹一次比较好。])

现在来试试我们的花式投篮。我把目标移到 $x_f = - 1 m \, z_f = 3 m \,$，在 $x = 0$ 处引入一面竖直的墙，并把初始条件移回 $x_0 = - .25 m .$ 现在的碰撞动力学必须考虑球的旋转，相关内容见#link("multibody.html#spinning_ball_bouncing")[附录]。第一次弹跳是撞墙，第二次是撞地面。我还会约束最终速度方向向下（必须从上方接近篮筐）。试试看吧。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/contact/basketball.ipynb")[在 Colab 中打开笔记本]

#ufig-box([#image("figures/trick_shot.svg", width: 100%)], caption: [“花式投篮”的轨迹优化。只擦到篮网底部！观众都沸腾了！])

在这个例子中，我们可以对每一段的动力学进行解析积分。这是例外，而不是常态。但只要多写一点代码，你就可以采取同样的步骤，例如在每一段中使用带多个断点的直接转录或配点法。
]

==== 17.1.1.2 直接打靶法

也可以通过守卫/重置映射求梯度，以“一次性”（single shot）的方式优化轨迹。这种方法不需要显式的模式序列，但容易陷入局部极小值（因为当守卫未出现在标称轨迹上时，没有梯度去“拉动”轨迹靠近该守卫）。

为了实现这一点，我们需要计算代价相对于轨迹参数的梯度。我们之前开发的、使用伴随方法（例如“时间反向传播”）在#link("trajopt.html#backprop_through_time")[离散时间]和#link("trajopt.html#pontryagin_ct")[连续时间]下计算梯度的方法，可以结合起来处理混合系统的情形。推导#emph[几乎]和之前一样简单：用连续伴随方程（从末时刻向前）求解连续模式，用离散伴随方程处理跳变不连续点。唯一的细节是，我们还必须考虑相对于接触时刻的变分；这个梯度通常被称为“Saltation 矩阵”。

考虑上面典型混合系统图示中两个模式、一次切换的情形。那么总代价可以写为

#ueq($ J_(bold(alpha)) = integral_0^(t_c^(-)) ell_1 \( upright(bold(x))_1 \, upright(bold(u))_(bold(alpha)) \) d t + integral_(t_c^(+))^(t_f) ell_2 \( upright(bold(x))_2 \, upright(bold(u))_(bold(alpha)) \) d t \,\
dot(upright(bold(x)))_1 = upright(bold(f))_1 \( upright(bold(x))_1 \, upright(bold(u))_(bold(alpha)) \) \, quad dot(upright(bold(x)))_2 = upright(bold(f))_2 \( upright(bold(x))_2 \, upright(bold(u))_(bold(alpha)) \) \, quad upright(bold(x))_2 \( t_c^(+) \) = upright(bold(Delta))_(1 \, 2) \( upright(bold(x))_1 \( t_c^(-) \) \) . $)

我们希望计算 $J$ 相对于轨迹参数 $alpha$ 的梯度。第一个和第二个积分的梯度正是我们熟悉的连续时间情形，但第二个积分必须以 $frac(partial upright(bold(x))_2 \( t_c^(+) \), partial alpha_i) \,$ 初始化，而它应当通过离散切换与 $frac(partial upright(bold(x))_1 \( t_c^(-) \), partial alpha_i)$ 相关联。关键在于，不仅要刻画这一切换对 $upright(bold(x))$ 的依赖，还要刻画它对 $t_c$ 的依赖，而这两者都依赖于 $bold(alpha) .$。把它写出来，我们有……

=== 17.1.2 推导混合模型：最小坐标 vs 浮动基坐标

要以这种形式推导运动方程，还需要做一些工作。你还记得我们是如何处理#link("simple_legs.html")[无轮缘轮和罗盘步态]这两个例子的吗？在这两种情形中，我们都假设恰好有一只脚与地面接触且不会打滑，这使得我们可以把脚看作通过一个销关节固定在地面上，从而写出拉格朗日方程并得到运动方程。对于弹簧负载倒立摆（SLIP）模型，我们分别用不同的状态表示、各自独立的拉格朗日方程推导了飞行阶段和支撑阶段。我会把这种做法称为#emph[最小坐标]建模方法------它很优雅，并且具有一些重要的计算优势，我们在后面的算法中会逐渐体会到。但它的推导工作量很大！例如，如果我们还想考虑无轮缘轮足部接触中的摩擦，就必须再推导一组方程来描述滑动模式（比如增加一个沿斜坡移动足部的移动关节），此外还要推导守卫，用于计算给定状态下的接触力以及到摩擦锥边界的距离，诸如此类，不胜枚举。

幸运的是，还有一种更一般的建模方法可以推导接触相关的模式、守卫和重置映射（尽管它会让每个模式的动力学稍微复杂一些）。我们可以改用#emph[浮动基坐标]来建模机器人------即添加一个虚拟的六自由度“浮动基”关节，把机器人的某一部分与外界连接起来（在平面模型中，只需三个自由度，例如 $\( x \, z \, theta \)$）。我们可以一次性推导出浮动基机器人的运动方程，而不必考虑接触，然后把接触带来的附加约束作为施加到刚体上的接触力加入进来。由此得到的机械臂方程具有如下形式

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) + sum_i upright(bold(J))_i^T \( upright(bold(q)) \) bold(lambda)_i \, $, "(17.1)")

其中 $bold(lambda)_i$ 是约束力，$upright(bold(J))_i$ 是约束雅可比矩阵。方便的是，如果我们接触方程中的守卫函数就是接触的符号距离 $phi.alt_i \( upright(bold(q)) \)$，那么这个雅可比矩阵就是 $upright(bold(J))_i \( upright(bold(q)) \) = frac(partial phi.alt_i, partial upright(bold(q)))$。我在#link("multibody.html")[附录]中给出了常见情形（位置约束、速度约束、碰撞方程等）的基本推导。这里需要理解的重点是，这是对模式、守卫和重置所遵循方程的另一种表述，但它不再是一个最小坐标系统------运动方程是用 $2 N$ 个状态变量写出的，而系统实际上可能被约束在更低维的流形上演化（如果我们用三个构型变量来描述浮动基座来写无轮缘轮的方程，它在支撑相且位于摩擦锥内时仍然只是绕脚尖转动）。这将对我们的算法产生影响。

需要注意的是，对于用浮动基座坐标参数化并带有附加接触约束的系统，使用直接配点法存在一些微妙之处------直接配点的朴素实现中，样条可能没有足够的自由度来在节点和配点处精确满足动力学约束。\[90\] 给出了直接配点法在受约束系统上的自然推广，并更完整地描述了将接触力参数化为决策变量的优势。

为了完整性，你可能还会听到#emph[最大坐标]这个术语。这是最极端的情形：机器人中的每个刚体都用各自的浮动基座来参数化，甚至连机器人的关节也实现为把连杆连接在一起的约束。一些著名的仿真引擎（例如 #link("https://www.ode.org/")[Open Dynamics Engine]）采用了这种方式，它对某些计算方法可能有优势。但就我们的目的而言，使用浮动基座坐标下的动力学通常要有效得多。

#utodo[Grandia 2019 - Feedback MPC for Torque-controlled Legged Robots 研究了通过障碍证书为 iLQR 放松摩擦锥的方法。“特别地，摩擦锥通过一个扰动二阶锥约束来实现。这一表述在代价函数中加入了一个凸惩罚项，从而避免了锥原点处的数值病态问题。” 如果不放在这里，也可以放进 playbook。]

=== 17.1.3 （事件之间的）离散控制

在讨论奔跑机器人的#link("simple_legs.html#slip")[弹簧负载倒立摆（SLIP）模型]时，我们介绍了一种出奇简单却行之有效的方法来实现#link("simple_legs.html#slip_control")[“deadbeat”控制器]，其控制决策每个周期只需做出一次。这一思想可以自然地推广到更一般的混合系统……

=== 17.1.4 混合 LQR

即将推出（参见 \[217\]）。

=== 17.1.5 混合李雅普诺夫分析

即将推出（参见 \[216, 215\]）。

== 17.2 接触隐式轨迹优化

即将推出。（入门可参见 \[218\]，近期综述可参见 \[219\]）。

== 17.3 利用组合优化

#ubox("例", [篮球反弹传球（再探）])[

]

#ubox("例", [抛接杂耍])[

]

\[220\] 给出了当涉及旋转时我们对接触动力学最好的凸松弛。该文的结果是针对准动态系统的，但同样的松弛方法也可以应用于动力学约束。

== 17.4 习题

#ubox("习题 1", [寻找罗盘步态的极限环])[
在本习题中，我们使用轨迹优化来寻找罗盘步态的极限环。我们采用一种相当通用的方法：机器人动力学以浮动基坐标描述，并精确建模摩擦接触。#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/contact/exercises/compass_gait_limit_cycle.ipynb")[在这个笔记本]中，你需要为该优化问题编写许多所需的约束：

#enum(numbering: "(a)",
  [在所有断点处强制支撑脚与地面保持接触。],
  [在初始时刻强制摆动脚与地面接触。],
  [在所有断点处防止摆动脚陷入地面。（在本分析中，我们将忽略摆动腿经过支撑腿时摆动脚与地面之间的蹭擦。）],
  [在所有断点处确保支撑脚处的接触力位于摩擦锥内。],
  [确保摆动脚与地面碰撞产生的冲量位于摩擦锥内。]
)
]

