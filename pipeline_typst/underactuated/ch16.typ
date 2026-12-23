// 第 16 章 极限环算法
#import "template.typ": *

#pagebreak(weak: true)

= 第 16 章 极限环算法

第 4 章中关于行走与跑步机器人的讨论引出了极限环稳定性的概念。线性系统无法产生稳定的极限环行为，因此这一丰富的主题是非线性系统设计与分析所独有的。此外，设计、镇定和验证极限环所需的工具，其适用范围也将超出简单的周期运动。

我们必须提出的第一个自然问题是：给定一个系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$ 或一个控制系统 $dot(x) = f \( upright(bold(x)) \, upright(bold(u)) \)$，如何找到可能是被动稳定、开环稳定、或可通过闭环反馈镇定的周期解？事实证明，我们此前已经建立的轨迹优化工具非常适合完成这项任务。

== 16.1 轨迹优化

我在介绍轨迹优化工具时，是将其作为从某个特定已知初始条件出发优化控制轨迹的手段。但针对系统的单条轨迹进行优化这一基本思想，其用途更为广泛。即使对于被动系统，我们也可以把寻找周期解表述为一个满足动力学约束和#emph[周期性约束] $upright(bold(x)) \[ 0 \] = upright(bold(x)) \[ N \]$ 的轨迹优化问题：

#ueq($ "find"_(upright(bold(x)) \[ dot.op \]) quad upright("subject to") quad & upright(bold(x)) \[ n + 1 \] = f \( upright(bold(x)) \[ n \] \) \, quad forall n in \[ 0 \, N - 1 \]\
 & upright(bold(x)) \[ 0 \] = upright(bold(x)) \[ N \] . $)

当然，我们也可以把控制输入加回到这个表述中，但先从这个简单情形入手。请花点时间思考一下这个问题表述的可行解。显然，不动点 $upright(bold(x)) \[ n \] = upright(bold(x))^(*)$ 会满足这些约束；如果我们不希望求解器给出这些解，可能就需要用约束将它们排除，或者添加一个引导求解器趋向期望解的目标函数。其余可能的解则是恰好以 $N$ 步为周期的轨迹。这就相当受限了。

如果使用连续时间表述，我们可以做得更好。例如，在介绍#link("trajopt.html#direct_collocation")[配点法]（direct collocation）时，我们写过

#ueq($ min_(upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \]) quad & ell_f \( upright(bold(x)) \[ N \] \) + sum_(n_0)^(N - 1) h_n ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)\
upright("subject to") quad & dot(upright(bold(x))) \( t_(c \, n) \) = f \( upright(bold(x)) \( t_(c \, n) \) \, upright(bold(u)) \( t_(c \, n) \) \) \, & forall n in \[ 0 \, N - 1 \]\
 & upright(bold(x)) \[ 0 \] = upright(bold(x))_0\
 & + upright("additional constraints") . $)

但我们也可以把 $h_n$ 作为决策变量加入优化（提醒：我建议设置一个下界 $h_n gt.eq h_(m i n) > 0$）。这样，我们的 $N$ 步轨迹优化就可以通过伸缩时间来满足周期性约束。其结果简单而强大。

#ubox("例", [寻找 Van der Pol 振子的极限环])[
回顾 Van der Pol 振子的动力学，由下式给出：

#ueq($ dot.double(q) + mu \( q^2 - 1 \) dot(q) + q = 0 \, quad mu > 0 \, $)

它表现出一个稳定的极限环。

建立直接配点法优化问题：

#ueq($ "find"_(upright(bold(x)) \[ dot.op \] \, h) quad upright("subject to") quad & q \[ 0 \] = 0 \, quad dot(q) \[ 0 \] > 0 \,\
 & upright(bold(x)) \[ N \] = upright(bold(x)) \[ 0 \] \, upright("(periodicity constraint)")\
 & upright("collocation dynamic constraints")\
 & 0.01 lt.eq h lt.eq 0.5 $)

请自己试一试：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/limit_cycles/limit_cycles.ipynb")[在 Colab 中打开笔记本]

和往常一样，请务必看一看代码。多摆弄摆弄，尝试修改一些东西。

你在代码中应该会注意到的一点是，我为求解器提供了初始猜测。在之前的大多数例子中，我都能避免这样做------求解器默认以较小的随机数作为初始猜测并由此开始求解。但对于这个问题，我发现它会陷入局部极小值。添加“解在状态空间中沿圆周运动”这一初始猜测就足够了。
]

#utodo[展示如何沿轨迹取局部线性化：在边界条件处使用伴随（adjoint）加投影。]

#utodo[例：最简单的扑翼机器人]

== 16.2 李雅普诺夫分析

回顾一下轨迹在时间上的稳定性与极限环稳定性之间的重要区别：极限环在相位上并不收敛------靠近极限环的轨迹会收敛到该极限环，但极限环上的各条轨迹之间未必彼此收敛。这种类型的稳定性也称为#emph[轨道稳定性]（orbital stability），可以写成对由一条轨迹 $upright(bold(x))^(*) \( t \)$ 所描述的流形的稳定性，

#ueq($ min_tau \| \| x \( t \) - x^(*) \( tau \) \| \| arrow.r 0 . $)

在极限环的情形中，该流形是满足 $upright(bold(x))^(*) \( t + t_(p e r i o d) \) = upright(bold(x))^(*) \( t \)$ 的周期解。根据收敛发生的具体方式，我们可以定义李雅普诺夫意义下的轨道稳定性、渐近轨道稳定性、指数轨道稳定性，甚至有限时间轨道稳定性。

为了证明一个系统是轨道稳定的（局部的、在某个区域上的或全局的），或者分析极限环的吸引域，我们可以使用李雅普诺夫函数。在分析我们的#link("simple_legs.html")[简单行走与跑步模型]时，我们是在庞加莱映射（Poincaré map）上进行分析的。事实上，如果我们能找到一个李雅普诺夫函数来证明离散庞加莱映射的（李雅普诺夫意义下的、渐近的或指数的）稳定性，那么这就蕴含着该极限环的（李雅普诺夫意义下的、渐近的或指数的）#emph[轨道]稳定性。但这种形式的李雅普诺夫函数很难验证，原因相当根本：我们很少能拥有庞加莱映射的解析表达式，因为它是对非线性动力学沿整个极限环积分的结果。

相反，我们将把注意力集中在利用连续动力学、在整个状态空间中构造李雅普诺夫函数上。特别地，我们希望考虑如下面示意图所示形式的李雅普诺夫函数：它们沿极限环处处取值为零，而在远离极限环的地方严格为正。

#ufig-box([#image("figures/limitCycleLyapunovCartoon.svg", width: 80%)], caption: [在极限环上为零、在其他各处严格为正的李雅普诺夫函数示意。（为便于可视化，弧上删去了一小段。）])

=== 16.2.1 横向坐标

我们该如何参数化这一类函数呢？对于任意的环，在原始坐标系中这可能非常困难。对于示意图中那样的简单环，可以想象使用极坐标。更一般地，我们将相对于轨道定义一个新的坐标系，其坐标为

#list(
  [$tau$ ------ 沿轨道的相位],
  [$upright(bold(x))_perp \( tau \)$ ------ 其余坐标，与 $tau$ 线性无关。]
)

给定原始坐标系中的状态 $upright(bold(x))$，我们必须定义一个到该新坐标系的光滑映射 $upright(bold(x)) arrow.r \( tau \, upright(bold(x))_perp \)$。例如，对于一个简单的环形振荡器，我们可能有：

#ufig-box([#image("figures/transverseCoordinates.svg", width: 80%)], caption: [沿环形振荡器极限环移动的坐标系。])

一般地，对于 $n$ 维状态空间，$tau$ 总是一个标量，而 $upright(bold(x))_perp$ 是一个 $\( n - 1 \)$ 维向量，定义相对于 $upright(bold(x))^(*) \( tau \)$ 的其余坐标。事实上，尽管我们使用记号 $upright(bold(x))_perp$，该坐标系并不需要严格正交于轨道，只需是#emph[横向的]（即不平行）即可。定义了光滑映射 $upright(bold(x)) arrow.r \( tau \, upright(bold(x))_perp \)$ 之后，我们总可以在新坐标系中重写动力学：

#ueq($ dot(tau) = f_tau \( upright(bold(x))_perp \, tau \)\
dot(upright(bold(x)))_perp = f_perp \( upright(bold(x))_perp \, tau \) . $)

为了使本讲义余下部分的记号更简洁，我们假设这个新坐标系的原点位于标称轨迹上（$min_tau \| upright(bold(x)) - upright(bold(x))^(*) \( tau \) \| = 0 arrow.r.double upright(bold(x))_perp = 0$）。类似地，取 $tau$ 为相位变量，我们将利用在标称轨迹上 $dot(tau) = f_tau \( 0 \, tau \) = 1 .$ 这一事实

这一构造在李雅普诺夫分析中的价值在 \[213\] 中被提出，并在 \[214\] 中被很好地推广到控制设计，在 \[215\] 中被用于吸引域估计。\[216\] 给出了一种相当通用的定义横向坐标的数值方法。

#ubox("定理", [轨道稳定性的李雅普诺夫定理])[
对于动力学系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $upright(bold(x)) in bb(R)^n$，$f$ 连续，存在连续周期解 $upright(bold(x))^(*) \( tau \)$，以及光滑映射 $upright(bold(x)) arrow.r \( tau \, upright(bold(x))_perp \)$ 且 $upright(bold(x))_perp$ 在 $upright(bold(x))^(*)$ 上为零，那么对于原点附近的某个 $n - 1$ 维球 $cal(B)$，若我能构造出一个 $V \( upright(bold(x))_perp \, tau \)$ 使得

#ueq($ forall tau \, V \( 0 \, tau \) = 0 \,\
forall tau \, forall upright(bold(x))_perp in cal(B) \, upright(bold(x))_perp eq.not 0 \, V \( upright(bold(x))_perp \, tau \) > 0 \, $)

其中

#ueq($ forall tau \, dot(V) \( 0 \, tau \) = 0 \,\
forall tau \, forall upright(bold(x))_perp in cal(B) \, upright(bold(x))_perp eq.not 0 \, dot(V) \( upright(bold(x))_perp \, tau \) < 0 \, $)

则解 $upright(bold(x))^(*) \( t \)$ 是#emph[局部轨道渐近稳定的]。
]

李雅普诺夫意义下的轨道稳定性以及指数轨道稳定性也可以得到验证（分别对应 $dot(V)_perp lt.eq 0$ 和 $dot(V)_perp lt.eq alpha V_perp$）。

#ubox("例", [简单环形振荡器])[
也许最简单的振荡器是收敛到单位圆的一阶系统。在笛卡尔坐标下，其动力学为

#ueq($ dot(x)_1 = & x_2 - alpha x_1 \( 1 - 1 / sqrt(x_1^2 + x_2^2) \)\
dot(x)_2 = & - x_1 - alpha x_2 \( 1 - 1 / sqrt(x_1^2 + x_2^2) \) \, $)

其中 $alpha$ 是一个正的标量增益。

#ufig-box([#image("figures/ringOscillator.svg", width: 80%)], caption: [环形振荡器的向量场。])

如果我们取横向坐标为极坐标，并加以平移使得 $x_perp$ 在单位圆上为零，

#ueq($ tau = & upright("atan2") \( - x_2 \, x_1 \)\
x_perp = & sqrt(x_1^2 + x_2^2) - 1 \, $)

这在 $x_perp > - 1$ 时是有效的，那么简单的横向动力学便显现出来：

#ueq($ dot(tau) = & 1\
dot(x)_perp = & - alpha x_perp . $)

取李雅普诺夫候选函数 $V \( x_perp \, tau \) = x_perp^2$，我们可以验证

#ueq($ dot(V) = - 2 alpha x_perp^2 < 0 \, quad forall x_perp > - 1 . $)

这表明该极限环是局部渐近稳定的，而且不变开集 $V < 1$ 位于该极限环的吸引域之内。事实上，我们知道所有 $x_perp > - 1$ 都在该极限环的吸引域内，但这并未由上述李雅普诺夫论证所证明。
]

让我们再次将这一方法与行走机器人一章中使用的方法进行比较，在那里我们用庞加莱映射（Poincaré map）分析来研究极限环的稳定性。横向坐标方法需要额外的工作量，即沿整条轨迹构造坐标系，而不仅仅是在单个截面（surface of section）上。事实上，横向坐标方法有时也被称为“移动庞加莱截面”。同样地，这一额外工作的回报是，我们可以检验一个只涉及瞬时动力学 $f \( upright(bold(x)) \)$ 的条件，而不必对动力学沿整个周期积分来生成离散的庞加莱映射 $upright(bold(x))_p \[ n + 1 \] = P \( upright(bold(x))_p \[ n \] \)$。正如我们将在下文看到的，这一方法也更适合于设计镇定极限环的连续反馈控制器。

=== 16.2.2 横向线性化

在围绕不动点进行李雅普诺夫分析的情形中，有一个重要的特例：对于稳定的线性系统，我们实际上有一套构造李雅普诺夫函数的现成方法。因此，对于非线性系统，我们常常发现，先在不动点附近线性化，并把线性系统的李雅普诺夫候选函数作为初始猜测来开始搜索是很方便的做法。同样的思路也可以推广到极限环分析。

#ufig-box([#grid(columns: (1fr, 1fr), column-gutter: 1em, [#image("figures/transversal_surfaces_1c.svg", width: 100%)], [#image("figures/transversal_surfaces_2c.svg", width: 100%)])], caption: [横向曲面以及在横向坐标中定义的李雅普诺夫函数（引自 \[Manchester10b\]）。])

特别地，让我们对横向动力学做一个线性近似：

#ueq($ dot(upright(bold(x)))_perp = f_perp \( upright(bold(x))_perp \, tau \) approx frac(partial f_perp, partial upright(bold(x))_perp) upright(bold(x))_perp = upright(bold(A))_perp \( tau \) upright(bold(x))_perp . $)

注意，我已假设 $upright(bold(x))_perp$ 在标称轨迹上为零，因此这里不需要在误差坐标下工作所需的额外记号。请记住，$tau$ 是沿轨迹的相位，但 \[213\] 表明，#emph[时变]线性系统 $dot(upright(bold(x)))_perp = upright(bold(A))_perp \( t \) upright(bold(x))_perp$ 的（指数）稳定性蕴含原系统的局部指数轨道稳定性。特别地，如果这个横向线性系统是周期的且轨道稳定，那么对每个 $upright(bold(Q)) = upright(bold(Q))^T succ 0$，周期黎卡提方程都存在唯一的正定解：

#ueq($ V \( upright(bold(x))_perp \, tau \) = upright(bold(x))_perp^T upright(bold(P)) \( tau \) upright(bold(x))_perp \, #h(2em) upright(bold(P))^T \( tau \) = upright(bold(P)) \( tau \) \, quad upright(bold(P)) \( tau + t_(p e r i o d) \) = upright(bold(P)) \( tau \) \,\
- dot(upright(bold(P))) \( tau \) = upright(bold(P)) \( tau \) upright(bold(A)) \( tau \) + upright(bold(A)) \( tau \) upright(bold(P))^T \( tau \) + upright(bold(Q)) \, #h(2em) upright(bold(Q)) = upright(bold(Q))^T succ 0 . $)

关于求解这些李雅普诺夫方程（以及相应的黎卡提方程）周期解的数值方法，已有出人意料地丰富的文献。在实践中，对我尝试过的每一个问题，我都只是简单地将方程沿时间反向积分，直到积分收敛到一个周期解（这并不保证有效，但几乎总是奏效）。

这是非常强大的。它为我们提供了一种构造李雅普诺夫候选函数的一般方法，该函数可以证明极限环的局部稳定性，并且可以用作非线性李雅普诺夫分析的候选函数。

=== 16.2.3 使用平方和（SOS）估计吸引域

即将推出。如果你感兴趣，请参见 \[216, 215\]。

== 16.3 反馈设计

我们为不动点镇定和轨迹镇定开发的许多工具，都可以适配到这个新场景中。在讨论#link("simple_legs.html#slip_control")[弹簧负载倒立摆模型的控制]时，我们考虑的是每周期执行一次的离散控制决策，它们可以镇定离散的庞加莱映射 $upright(bold(x))_p \[ n + 1 \] = f_p \( upright(bold(x))_p \[ n \] \, upright(bold(u)) \[ n \] \) \,$，其中 $upright(bold(u)) \[ n \]$ 是每周期一次的决策。虽然可以利用伴随方法得到该映射的局部线性近似，但请记住，我们很少能写出非线性 $f_p$ 的解析表达式。

把决策限制为每周期一次，局限性有多大？当然，采用连续反馈通常可以提升性能。但在某些情况下，每周期一次的决策也显得相当合理。腿式机器人的落足点选择就是一个很好的例子------一旦选定了落足点，我们可能只在落脚前做微小的修正，但脚一旦落地就很少再改变这个决定；每步一次似乎是一个合理的近似。另一个好例子是扑翼飞行：翅膀拍打周期的频率可以远快于质心动力学的时间尺度，因此每次拍打改变一次翅膀运动的参数也相当合理。

不过，我们上面开发的工具也提供了所需的机制，使我们能够在整条轨迹上考虑连续反馈。下面来看几个重要的表述。

=== 16.3.1 针对欠驱动度为一的情形。

事实证明，我们的许多简单行走模型------尤其是那些在最小坐标下推导的、带有点足的模型------都只缺少一个执行器（位于脚与地面之间）。即使是相当复杂的机器人也可以用这种方式表示；这里要提及的许多理论，最初是由 Jessy Grizzle 及其团队在双足机器人 \[RABBIT\]（https:\/\/grizzle.robotics.umich.edu/robot-videos/rabbit.html）的背景下发展起来的。Jessy 的关键观察是：极限环的稳定性实质上是 $n - 1$ 个自由度上的稳定性，而用 $n - 1$ 个执行器往往就能轻松实现------他把这一系列工作称为“混合零动力学”（Hybrid Zero Dynamics，HZD）。我们将在下一章处理其中的“混合”部分，这里先用一个简单的例子来说明“零动力学”的概念。\[即将推出……\]

#utodo[在此添加一个简单的例子。]

稳定零动态与实现轨道稳定性是同义的。有趣的是，它实际上并不保证你一定会绕极限环运行。HZD 步行者的一个“特点”是：你实际上可以站在它们前面，用手阻止其前进------控制系统会继续动作，维持在环上，但沿环的行进已经停止。在某些机器人上，你甚至可以把它们向后推，它们会以相反的方向走过同样的步行环。如果想证明能够实现前进，那么任务就简化为检查沿环的相位变量的一维动力学。

“零动态”的概念当然不限于欠驱动度为一的系统。一般而言，我们可以用 $m$ 个执行器轻松稳定一个维度为 $m$ 的流形（我们在#link("acrobot.html#task_space_pfl")[任务空间部分反馈线性化]一节中见过这一点），如果处于该流形上就足以完成任务，或者我们能证明流形上得到的动力学足以完成任务，那就万事大吉了。但在“欠驱动度为一”的情形中，所研究的流形是一条轨迹/轨道，本章的工具可以直接应用。

=== 16.3.2 横向 LQR

稳定极限环的另一种自然方法是使用横向线性化。具体来说，对于标称（控制）轨迹 $\[ upright(bold(x))_0 \( t \) \, upright(bold(u))_0 \( t \) \] \,$（满足 $dot(upright(bold(x)))_0 = f \( upright(bold(x))_0 \, upright(bold(u))_0 \)$），我们可以近似横向动力学：

#ueq($ dot(upright(bold(x)))_perp = f_perp \( upright(bold(x))_perp \, tau \, upright(bold(u)) \) approx frac(partial f_perp, partial upright(bold(x))_perp) upright(bold(x))_perp + frac(partial f_perp, partial upright(bold(u))) \( upright(bold(u)) - upright(bold(u))_0 \( tau \) \) = upright(bold(A))_perp \( tau \) upright(bold(x))_perp + upright(bold(B))_perp \( tau \) macron(upright(bold(u))) . $)

\[214\] 证明了稳定该系统的（周期性）时变 LQR 控制器能够实现原系统的#emph[轨道]稳定。

让我们花一点时间来体会这种方法与在完整坐标下使用时变 LQR 之间的区别。当然，两者的行为截然不同：完整坐标下的时变 LQR 会试图减慢或加快速度，以与标称轨迹保持时间同步，而这种控制器并不试图稳定相位变量。你可能会想，可以先设计原来的时变控制器 $macron(upright(bold(u))) = upright(bold(K)) \( t \) macron(upright(bold(x))) \,$，然后在执行过程中“投影到最近的时间”（例如找到时间 $t = "argmin"_tau \| upright(bold(x)) - upright(bold(x))_0 \( tau \) \| \)$，并使用与该时刻对应的反馈）。但这种投影并不保证安全；你可以找到一些系统，它们可以通过横向线性化镇定，但使用基于这种投影的反馈时闭环却是不稳定的。

#ubox("例", [仅在时间上做投影的时变 LQR 可能导致不稳定。])[
即将推出……
]

但喜欢横向 LQR 方法还有一个更重要的理由。如果你需要的只是轨道稳定性，那么这是对该问题更好的表述，因为你要求的东西更少。正如我们刚刚在混合零动力学中讨论的那样，用 $m$ 个执行器稳定 $m$ 个自由度，与稳定 $m + 1$ 个自由度可能截然不同。在横向表述中，我们只要求 LQR 在横向坐标中最小化代价（这在数学上等价于在完整坐标中设计一个沿标称轨迹方向为零的代价函数）。在实践中，这可以带来小得多的代价函数矩阵 $upright(bold(S)) \( t \)$，以及小得多的反馈增益 $upright(bold(K)) \( t \)$。对于欠驱动系统，这种差异可能非常显著。

=== 16.3.3 非周期轨迹的轨道镇定

上述观察------对轨迹做轨道镇定对欠驱动控制系统的要求可以低得多（并且带来更小的 LQR 反馈增益）------是非常有力的。它并不局限于镇定周期运动。如果你的目标是镇定状态空间中的一条非周期路径，但实际上并不在意时间安排，那么将镇定问题表述为横向坐标下的形式就是一个非常好的选择。你可以找到这样的例子：系统在横向坐标下可镇定，但在完整坐标下却不可镇定。

#ubox("例", [在横向坐标下可镇定，但在完整坐标下不可镇定。])[
即将推出……
]

不过要小心，反过来也可能成立：如果横截坐标选得不好，系统有可能在全坐标下是可镇定的，但在某些横截坐标下却#emph[不是]可镇定的。

#ubox("例", [在全坐标下可镇定，但在横截坐标下不可镇定。])[
考虑#link("dp.html#minimum_time_double_integrator")[双积分器]的一条满足 $u \( t \) = 1$ 的轨迹（从任意初始条件出发）。我们当然可以用线性二次型调节器（LQR）在全坐标下镇定这条轨迹。严格来说，可以选取横截坐标 $tau = dot(q) \,$ 和 $x_perp = q .$。显然 $x_perp$ 处处都横截于标称轨迹。但这个横截线性化显然也是不可镇定的。这是一个糟糕的选择！
]

设计横截坐标 \[216\] 的一般方法可以通过在优化横截坐标时加入可控性判据来解决这一问题。

