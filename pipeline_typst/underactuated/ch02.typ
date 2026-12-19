// 第 2 章 单摆
#import "template.typ": *

#pagebreak(weak: true)

= 第 2 章 单摆

== 2.1 引言

本章的目标并不宏大：我们希望理解单摆的动力学。

为什么要研究摆？部分原因在于，我们大多数多连杆机械臂的动力学，本质上就是大量耦合摆的动力学。此外，单摆的动力学足够丰富，可以引出本书中将要用到的非线性动力学的大部分概念，同时又足够易于处理，使我们（基本上）能在接下来几页中理解它。

#ufig-box([#image("figures/simple_pend.svg", width: 30%)], caption: none)

通过拉格朗日方法推导单摆的运动方程（如附录所述），可得：

#ueq($ m l^2 dot.double(theta) \( t \) + m g l sin theta \( t \) = Q . $)

我们将考虑广义力 $Q$ 建模为阻尼力矩（来自摩擦）加上控制力矩输入 $u \( t \)$ 的情形：

#ueq($ Q = - b dot(theta) \( t \) + u \( t \) . $)

== 2.2 恒定力矩下的非线性动力学

我们首先考虑摆以一种特定的简单方式驱动时的动力学：力矩不随时间变化：

#ueqno($ m l^2 dot.double(theta) + b dot(theta) + m g l sin theta = u_0 . $, "(2.1)")

#ubox("例", [Python 中的单摆])[
你可以在 Drake 中使用以下方式对该系统进行实验

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/pend.ipynb")[在 Colab 中打开笔记本]
]

这些是相对简单的微分方程，所以如果我给你 $theta \( 0 \)$ 和 $dot(theta) \( 0 \)$，你应该能够对它们积分得到 $theta \( t \)$……对吧？尽管这是可能的，但即使对最简单的情形（$b = u = 0$）进行积分也涉及第一类椭圆积分；在这里能获得的直观理解相对有限。

这与线性系统的情形形成鲜明对比，在线性系统中，我们的许多理解来自于能够显式地对这些方程进行积分。例如，对于一个简单的线性系统，我们有

#ueq($ dot(q) = a q quad arrow.r quad q \( t \) = q \( 0 \) e^(a t) \, $)

我们可以立即理解，如果 $a < 0$，系统的长期行为是（稳定的）衰减指数；如果 $a > 0$，则是（不稳定的）增长指数；而如果 $a = 0$，系统则保持不变。现在我们面对的是能想象到的最简单的非线性系统之一，却甚至无法求解这个系统？

并非毫无办法。如果我们关心的是系统的长期行为，那么有许多技术可以应用。在本章中，我们将从研究图解法开始。这些方法在 Steve Strogatz\[14\] 的一本书中有精彩的描述。

=== 2.2.1 过阻尼摆

我们先研究一个特殊情况------直观地说，就是当 $b dot(theta) gt.double m l^2 dot.double(theta)$ 时------通过#link("https://en.wikipedia.org/wiki/Dimensionless_quantity")[量纲分析]（用固有频率 $sqrt(g / l)$ 来匹配单位）可知，这种情况发生在 $b sqrt(l / g) gt.double m l^2$ 时。这就是重阻尼的情形，例如摆在一个糖浆中运动。在这种情况下，阻尼项在加速度项中占主导，于是有：

#ueq($ m l^2 dot.double(theta) + b dot(theta) approx b dot(theta) = u_0 - m g l sin theta . $)

换句话说，在重阻尼的情况下，系统近似表现为一阶系统。这是重阻尼系统（例如极低雷诺数下的流体）的一般性质。

我想暂时忽略一个细节：$theta$ 每 $2 pi$ 会自身回绕一次。为清楚起见，我们把不带回绕的系统写成：

#ueqno($ b dot(x) = u_0 - m g l sin x . $, "(2.2)")

我们的目标是理解该系统的长期行为：给定 $x \( 0 \)$，求 $x \( oo \)$。我们先针对 $u_0 = 0$ 的情形绘制 $dot(x)$ 对 $x$ 的图：

#ufig-box([#image("figures/pend_sinx.svg", width: 70%)], caption: none)

首先要注意的是，系统有许多#emph[不动点]或#emph[稳态]，它们出现在 $dot(x) = 0$ 时。在这个简单例子中，零点为 $x^(*) = { . . . \, - pi \, 0 \, pi \, 2 pi \, . . . }$。当系统处于这些状态之一时，它将永远不会离开该状态。如果初始条件位于一个不动点，我们知道 $x \( oo \)$ 将位于同一个不动点。

接下来我们研究系统在不动点局部邻域内的行为。考察 $x^(*) = pi$ 处的不动点：如果系统从该不动点右侧稍远处开始，那么 $dot(x)$ 为正，因此系统将远离该不动点。如果从左侧开始，那么 $dot(x)$ 为负，系统将朝相反方向远离。我们把具有这种性质的不动点称为#emph[不稳定]的。再看 $x^(*) = 0$ 处的不动点，情况就不同了：从右侧或左侧开始的轨迹都会回到该不动点附近。我们称这个不动点为#emph[局部稳定]的。更具体地说，我们将区分多种稳定性类型（其中 $epsilon.alt$ 用来表示任意#emph[小]的标量量）：

#list(
  [在李雅普诺夫意义下（i.s.L.）局部#strong[稳定]。若对每个（小的）$epsilon.alt > 0$，都存在 $exists med delta > 0$，使得当 $parallel x \( 0 \) - x^(*) parallel < delta$ 时，有 $forall t$ $parallel x \( t \) - x^(*) parallel < epsilon.alt$，则不动点 $x^(*)$ 在李雅普诺夫意义下局部稳定。换句话说，这意味着对于不动点周围任意大小为 $epsilon.alt$ 的球，我都能构造一个大小为 $delta$ 的球，保证只要系统从 $delta$ 球内开始，它就会始终保持在 $epsilon.alt$ 球内。],
  [局部#strong[吸引]。若对每个（小）$epsilon.alt$，都有 $x \( 0 \) = x^(*) + epsilon.alt$ 蕴含 $lim_(t arrow.r oo) x \( t \) = x^(*)$，则不动点是局部吸引的。],
  [局部#strong[渐近稳定]。若不动点按李雅普诺夫意义局部稳定且局部吸引，则它是局部渐近稳定的。],
  [局部#strong[指数稳定]。若对每个（小）$epsilon.alt$，存在正常数 $C$ 和 $alpha$，使得 $x \( 0 \) = x^(*) + epsilon.alt$ 蕴含 $parallel x \( t \) - x^(*) parallel < C e^(- alpha t)$，则不动点是局部指数稳定的。],
  [#strong[不稳定]。若不动点按李雅普诺夫意义不是局部稳定的，则它是不稳定的。]
)

按李雅普诺夫意义稳定的不动点附近的初始条件可能永远无法到达该不动点（但不会发散）；渐近稳定不动点附近的初始条件会在 $t arrow.r oo$ 时到达该不动点；指数稳定不动点附近的初始条件会以有界速率到达该不动点。指数稳定的不动点也是渐近稳定的不动点，但反之不成立。吸引性实际上并不蕴含李雅普诺夫稳定性（注：#super[†] 在一维情形下我们看不到这一点，因此暂时保留该例），这就是为什么我们在渐近稳定的定义中特别要求按李雅普诺夫意义稳定。按李雅普诺夫意义稳定但非渐近稳定的系统很容易构造（例如 $dot(x) = 0$）。有趣的是，非线性系统也可能在有限时间内收敛（或发散）；即所谓的#emph[有限时间稳定性]；我们将在本书后面看到这方面的例子，但这是一个难以用图形分析深入探讨的主题。严格的非线性系统分析充满了微妙之处和意外。此外，这些差异实际上很重要------我们要编写的用于镇定系统的代码将根据我们想要的稳定性类型而微妙地不同，这可能决定我们方法的成败。

我们可以用 $dot(x)$ 对 $x$ 的图，通过目视检查不动点附近的 $dot(x)$ 来确认李雅普诺夫意义下的稳定性（i.s.L.）和渐近稳定性。如果我们能找到一条穿过平衡点、斜率为负的直线，将 $f \( x \)$ 的图与水平轴分开，那么甚至可以推断出指数稳定性。这条分离线的存在意味着非线性系统至少会以该直线所代表的线性系统的速度收敛。在图中，我将用空心圆表示不稳定的不动点，用实心圆表示稳定的不动点（i.s.L.）。

接下来，我们需要考虑那些起始位置离不动点较远的初始条件会发生什么。如果把系统的动力学看作 $x$ 轴上的流，那么我们知道，只要 $dot(x) > 0$，流就向右移动；而 $dot(x) < 0$ 时，流向左移动。如果我们进一步在图上用箭头标出流动的方向，那么整个（长期）系统行为就变得清晰了：

#ufig-box([#image("figures/pend_sinx_annotated.svg", width: 70%)], caption: none)

例如，我们可以看到，任何初始条件 $x \( 0 \) in \( - pi \, pi \)$ 都会导致 $lim_(t arrow.r oo) x \( t \) = 0$。这个区域被称为 $x^(*) = 0$ 处不动点的#emph[吸引域]（或#emph[吸引盆]）。两个不动点的吸引域不能重叠，分隔两个吸引域的流形称为#emph[分界线]。在这里，位于 $x^(*) = { . . \, - pi \, pi \, 3 pi \, . . . }$ 的不稳定不动点构成了稳定不动点吸引域之间的分界线。一般来说，吸引域总是开的、连通的、不变的集合，其边界由轨迹构成。

正如这些图所示，直线上一阶一维系统的行为相对受限。系统要么单调地趋近一个不动点，要么单调地趋向 $plus.minus oo$。没有其他可能性。例如，振荡是不可能的。图解分析是许多一阶非线性系统（不仅仅是单摆）的绝佳分析工具；如下例所示：

#ubox("例", [非线性自突触])[
考虑以下系统：

#ueqno($ dot(x) + x = tanh \( w x \) \, $, "(2.3)")

下图给出了 $w$ 取两个值时的曲线。方便地注意到，对于较小的 $z$，有 $tanh \( z \) approx z$。当 $w lt.eq 1$ 时，系统只有一个不动点。当 $w > 1$ 时，系统有三个不动点：两个稳定，一个不稳定。

#ufig-box([#image("figures/pend_autapse.svg", width: 80%)], caption: none)

这些方程并非任意设定------它们实际上是最简单神经网络之一的模型，也是最简单的持久记忆模型之一\[15\]。在方程$x$中，模型描述了单个神经元的放电率，该神经元具有反馈连接到自身。$tanh$是神经元的激活（S形）函数，$w$是突触反馈的权重。

亲自试验一下：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/autapse.ipynb")[在 Colab 中打开笔记本]

我还提供了一个 #link("https://en.wikipedia.org/wiki/Long_short-term_memory")[LSTM] 单元的方程，你也可以试验一下。看看你能否弄明白！

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/lstm.ipynb")[在 Colab 中打开笔记本]

像 #link("https://en.wikipedia.org/wiki/Transformer_(machine_learning_model)")[Transformer] 这样的用于序列建模的架构，也可以通过动力系统理论的视角来理解（作为自回归模型），但我们将推迟到笔记后面再讨论。
]

最后一个术语。在神经元例子以及许多动力系统中，动力学是参数化的；在这种情况下，由单个参数 $w$ 参数化。随着我们改变 $w$，系统的不动点会移动。事实上，如果我们将 $w$ 增加到 $w = 1$，会发生戏剧性的事情------系统从一个不动点变为三个不动点。这称为#emph[分岔]。这种特定的分岔称为叉式分岔（pitchfork bifurcation）。我们经常绘制分岔图，将系统的不动点作为参数的函数绘制出来，实线表示稳定不动点，虚线表示不稳定不动点，如图所示：

#ufig-box([#image("figures/pend_autapse_bifurcation.svg", width: 80%)], caption: none)

我们的摆方程在改变恒定转矩输入 $u_0$ 时也有一个（鞍结）分岔。最后，让我们回到原始方程 $theta$，而不是 $x$。只需说明一点：由于环绕（wrap-around），该系统#emph[看起来]会振荡。事实上，图形分析表明，只要 $\| u_0 \| > m g l$，摆将永远转动，但现在你明白这并不是振荡，而是带有 $theta arrow.r plus.minus oo$ 的不稳定性。

你可以在下面的 Hopfield 网络习题中找到这些概念（不动点、吸引域、分岔）的另一个美丽例子。

=== 2.2.2 无阻尼、零转矩的摆

再考虑一次系统

#ueq($ m l^2 dot.double(theta) = u_0 - m g l sin theta - b dot(theta) \, $)

这次是 $b = 0$。这次系统动力学确实是二阶的。我们总是可以把任何二阶系统看作，

#ueq($ dot.double(theta) = f \( theta \, dot(theta) \) \, $)

作为（耦合的）一阶系统，其变量数量是原来的两倍。该系统等价于二维一阶系统

#ueq($ dot(x)_1 = & x_2\
dot(x)_2 = & f \( x_1 \, x_2 \) \, $)

其中 $x_1 = theta$ 且 $x_2 = dot(theta)$。因此，该系统的图形描绘不是一条线，而是一个向量场，其中向量 $\[ dot(x)_1 \, dot(x)_2 \]^T$ 绘制在定义域 $\( x_1 \, x_2 \)$ 上。这个向量场被称为系统的#emph[相图]。

在本节中，我们只讨论 $u_0 = 0$ 这一最简单的情形。让我们来绘制相图。首先沿 $theta$ 轴绘制。此处向量场的 $x$ 分量为零，$y$ 分量为 $- g / l sin theta .$。正如预期，我们在 $plus.minus pi \, . . .$ 处有不动点。现在绘制向量场的其余部分。你能说出哪些不动点是稳定的吗？其中一些在 i.s.L. 意义下是稳定的，但没有一个是渐近稳定的。

#ufig-box([#image("figures/pend_undamped_phase.svg", width: 80%)], caption: none)

==== 2.2.2.1 轨道计算

你可能会好奇上图中的黑色等高线是如何绘制的。我们本可以通过数值模拟系统来获得它们，但这些线可以很容易地用闭式解得到。直接对运动方程积分是困难的，但至少对于 $u_0 = 0$ 的情形，我们可以利用该问题的一些额外物理洞察。摆的动能 $T$ 和势能 $U$ 由下式给出

#ueq($ T = 1 / 2 I dot(theta)^2 \, quad U = - m g l cos \( theta \) \, $)

其中 $I = m l^2$，总能量为 $E \( theta \, dot(theta) \) = T \( dot(theta) \) + U \( theta \)$。无阻尼摆是一个保守系统：总能量在系统轨迹上保持不变。利用能量守恒，我们有：

#ueq($ E \( theta \( t \) \, dot(theta) \( t \) \) = E \( theta \( 0 \) \, dot(theta) \( 0 \) \) = E_0\
1 / 2 I dot(theta)^2 \( t \) - m g l cos \( theta \( t \) \) = E_0\
dot(theta) \( t \) = plus.minus sqrt(2 / I \[ E_0 + m g l cos \( theta \( t \) \) \]) $)

利用这一点，如果你告诉我 $theta$，我就能确定 $dot(theta)$ 的两个可能值之一，并且该解具有图中黑色等高线的全部丰富性。当 $cos \( theta \) > cos \( theta_(m a x) \)$ 时，该方程有实数解，其中

#ueq($ theta_(m a x) = cases(delim: "{", cos^(- 1) \( - frac(E_0, m g l) \) \, & E_0 < m g l, pi \, & upright("otherwise") .) $)

当然，这只是直观地表明摆不会摆动到总能量等于势能的高度以上。作为练习，你可以验证对该方程关于时间求导确实能得到运动方程。

由 $E = m g l$ 定义的特定轨道是特殊的------这是经过直立位置（不稳定）平衡点的轨道。这是摆的#link("https://en.wikipedia.org/wiki/Homoclinic_orbit")[同宿轨道]。

=== 2.2.3 带恒定力矩的无阻尼摆

现在，如果我们添加一个恒定力矩会发生什么？如果你想象分岔图，你会看到不动点相互靠近，趋向 $q = pi / 2 \, frac(5 pi, 2) \, . . .$，直到它们消失。一个不动点是不稳定的，另一个是稳定的。

在继续之前，我现在给你一个承诺过的例子：一个不是 i.s.L. 稳定的系统，但所有轨迹随时间趋于无穷时都被吸引。我们可以用一个非常像摆的例子来实现这一点（这里用极坐标书写）：

#ubox("例", [吸引所有轨迹的不稳定平衡点])[
考虑系统

#ueq($ dot(r) & = r \( 1 - r \) \,\
dot(theta) & = sin^2 \( theta / 2 \) . $)

该系统有两个平衡点，一个在 $r^(*) = 0 \, theta^(*) = 0$，另一个在 $r^(*) = 1 \, theta^(*) = 0$。零点处的不动点显然不稳定。带有 $r^(*) = 1$ 的不动点吸引所有其他轨迹，但它不满足我们任何一个稳定性定义。

虽然方程在极坐标下更简单，但在笛卡尔坐标中绘制向量场也很有用：

#ufig-box([#image("figures/exercises/attractivity_vs_stability.svg", width: 60%)], caption: none)
]

花一分钟仔细查看这个向量场，确保你理解。这个例子可能看起来有些刻意，但在下一章我们介绍摆的能量整形摆动上升控制器时，我们很快就会在实践中看到同样的现象。

=== 2.2.4 阻尼摆

现在让我们把阻尼加回来。你仍然可以添加力矩来移动不动点（以同样的方式）。

#ufig-box([#image("figures/pend_damped_phase.svg", width: 90%)], caption: none)

加入阻尼后，摆的向下不动点现在渐近稳定（除了 i.s.L. 稳定之外）。它也是指数稳定的吗？我们如何判断？一种技术是在不动点处对系统进行线性化。一个光滑、时不变、非线性且局部指数稳定的系统，其线性化#emph[必须]稳定；我们将在下一章更详细地讨论线性化。

这是一个思考练习。如果 $u$ 不再是常数，而是函数 $pi \( theta \, dot(theta) \)$，那么你会如何选择 $pi$ 来稳定竖直位置。反馈抵消是平凡解，例如：

#ueq($ u = pi \( theta \, dot(theta) \) = 2 m g l sin theta . $)

但我们一直在绘制的这些图讲述了另一个故事。你会如何整形自然动力学------在每个点从相图堆栈中选择一个 $u$------以稳定竖直不动点，并且#emph[力矩消耗最小]？这正是我希望你思考控制系统设计方式的方式。而且在#link("dp.html")[动态规划章节]中，我们将开始发展我们的计算求解技术。

== 2.3 受力矩限制的简单摆

单摆是全驱动的。只要扭矩足够大，我们就可以产生任意多个控制解来稳定原本不稳定的顶部不动点（例如设计一个反馈控制器来有效“反转”重力）。

如果施加扭矩限制约束 $\| u \| lt.eq u_(m a x)$，问题就开始变得有趣（也就是变成欠驱动）。再看一遍相图，你现在可以直观地看到控制问题。通过反馈，你可以在每个点改变向量场的方向，但只能改变一个固定量。显然，如果最大扭矩很小（小于 $m g l$），那么就有一些状态不能直接驱动到目标，而必须泵入能量才能到达目标。此外，如果扭矩限制过于严格且系统有阻尼，那么可能根本无法把摆摆到顶部。解的存在性，以及到达顶部所需的泵能次数，都是初始条件和扭矩限制的非平凡函数。

尽管该系统非常简单，但用通用算法求解仍需要与控制更复杂欠驱动系统时所需的许多相同推理；在本书中，随着我们介绍新算法，这个问题将成为我们的“主力”。

=== 2.3.1 能量整形控制

在摆的具体情形下，我们可以基于“向系统泵入能量”的直觉，给出一个令人满意的手工设计非线性控制器。我们已经观察到，摆的总能量由

#ueq($ E = 1 / 2 m l^2 dot(theta)^2 - m g l cos theta . $)

为了理解如何控制能量，让我们考察该能量随时间如何变化：

#ueq($ dot(E) = & m l^2 dot(theta) dot.double(theta) + dot(theta) m g l sin theta\
= & dot(theta) \[ u - m g l sin theta \] + dot(theta) m g l sin theta\
= & u dot(theta) . $)

用文字说，向系统添加能量很简单------沿 $dot(theta)$ 的方向施加扭矩。要移除能量，则沿相反方向施加扭矩（例如阻尼）。

即使有扭矩限制，要把摆摆起来，我们也可以利用这一观察把系统驱动到其同宿轨道，然后让摆的动力学把我们带到竖直平衡状态。回忆一下，同宿轨道的能量为 $m g l$------我们称之为#emph[期望]能量：

#ueq($ E^d = m g l . $)

此外，让我们将当前能量与该期望能量之差定义为 $tilde(E) = E - E^d$，并注意我们仍有

#ueq($ dot(tilde(E)) = dot(E) = u dot(theta) . $)

现在考虑形如

#ueq($ u = - k dot(theta) tilde(E) \, quad k > 0 . $)

我承认这看起来有点奇怪；之所以这样选择，只是因为它能让所得到的“误差动力学”变得简单：

#ueq($ dot(tilde(E)) = - k dot(theta)^2 tilde(E) . $)

想象一下，如果你画出 $dot(tilde(E))$ 对 $tilde(E)$ 的图像，对于任意固定的 $dot(theta)$------它是一条与水平轴分离的直线，这意味着指数收敛：$tilde(E) arrow.r 0 .$。这对任意 $dot(theta)$ 都成立，除了 $dot(theta) = 0$（因此它实际上不会把我们从正下方不动点摆起来……但如果你稍微推动一下系统，它就会开始泵入能量，并一直摆到顶部）。本质特性是：当 $E > E^d$ 时，我们应当从系统中移除能量（阻尼）；当 $E < E^d$ 时，我们应当向系统中添加能量（负阻尼）。即使控制作用有界，收敛性也很容易保持。

这是一个非线性控制器，会把所有系统轨迹推向不稳定平衡点。但它是否使不稳定平衡点局部稳定？仅靠这个控制器，不动点是 #emph[attractive, but is not stable]------就像我们上面的例子一样。微小扰动可能导致系统绕整个圆一周，以便再次回到不稳定平衡点。因此，为了真正平衡系统，我们需要在接近不动点时切换到另一个控制器（这个想法我们将在下一章中更详细讨论）。

#ubox("例", [摆的能量整形])[
花一分钟试试能量整形控制器，用它把摆摆起来

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/energy_shaping.ipynb")[在 Colab 中打开笔记本]

请确保花一分钟查看这些示例运行期间的代码。注意切换到平衡控制器的阈值相当随意。我们将在#link("lyapunov.html")[李雅普诺夫方法章节]中给出更令人满意的答案。
]

这个控制器有几个非常出色的特点。它不仅简单，而且实际上对我们可能在模型参数估计中出现的误差极其鲁棒，这些参数包括 $m \,$、$l \,$ 和 $g .$。事实上，模型进入我们控制方程的唯一位置是 $tilde(E) = 1 / 2 m l^2 dot(theta)^2 - m g l \( 1 + cos theta \)$ 的计算，而影响稳定性的该估计量的唯一性质是当 $tilde(E) = 0$ 时轨道的所在位置，即 $1 / 2 l dot(theta)^2 = g \( cos theta + 1 \) .$。因此，我们本可以在控制器中使用 $frac(E - E_d, m) = 1 / 2 l^2 dot(theta)^2 - g l \( 1 + cos theta \)$，并得到相同的结果。这与我们对质量的估计完全无关，而对我们关于长度和重力的估计仅呈线性依赖（如果不能准确测量摆长，那么购置一台合适的测量设备将是一项极好的投资）。这有些令人惊叹；我们将开发许多基于优化的算法来使摆起摆，但要找到一个对模型参数同样不敏感的算法，还需要做大量工作。

如果原系统中存在阻尼，我们当然也可以利用 $u = - k dot(theta) tilde(E) + b dot(theta) .$ 将其抵消。而且，当我们对阻尼比的估计存在误差时，控制器仍然相当鲁棒。

== 2.4 习题

#ubox("习题 1", [图像分析])[
#ufig-box([#image("figures/exercises/graphical_analysis.svg", width: 60%)], caption: none)

考虑一阶系统

#ueq($ dot(x) = cases(delim: "{", - x^5 + 2 x^3 - x & upright("if") quad x lt.eq 1 \,, 0 & upright("if") quad 1 < x lt.eq 2 \,, - x + 2 & upright("if") quad x > 2 \,) $)

其动力学由上图表示。注意到，连同 $x^(*) = - 1$ 和 $x^(*) = 0$，闭区间 $\[ 1 \, 2 \]$ 中的所有点都是该系统的平衡点。对每个平衡点，判断它是不稳定、按李雅普诺夫意义稳定、渐近稳定，还是指数稳定。
]

#ubox("习题 2", [吸引域与分岔图])[
考虑具有多项式动力学的一阶系统

#ueq($ dot(x) = f \( x \) = - x^3 + 4 x^2 + 11 x - 30 . $)

#enum(numbering: "(a)",
  [画出函数 $f \( x \)$ 的图像，并找出所有平衡点。（可以随意使用你选择的绘图工具来核对结果。）],
  [对每个平衡点，判断它是按李雅普诺夫意义稳定还是不稳定。对每个稳定平衡点，确定其吸引域。],
  [考虑在系统动力学中加入一个附加项 $w$：$dot(x) = f \( x \) + w$。当 $w$ 从 $0$ 变化到 $oo$ 时，确定系统有多少个稳定平衡点和多少个不稳定平衡点。请绘制 $w$ 取非负值时的分岔图来支持你的答案。]
)
]

#ubox("习题 3", [列举不稳定平衡点])[
给定一个动力学系统 $dot(x) = f \( x \)$，其状态为标量 $x$。动力学 $f \( x \)$ 未知，但我们已知两条信息：

#list(
  [函数 $f \( x \)$ 是连续的；],
  [系统恰好有三个稳定（i.s.L.）平衡点。]
)

确定系统可能具有的不稳定平衡点的最小数 $n_(upright("min"))$ 和最大数 $n_(upright("max"))$。用两个函数 $f_(upright("min")) \( x \)$ 和 $f_(upright("max")) \( x \)$ 的草图支持你的答案，这两个函数满足上述要求，并分别具有 $n_(upright("min"))$ 和 $n_(upright("max"))$ 个不稳定平衡点。
]

#ubox("习题 4", [吸引性与稳定性])[
考虑由

#ueq($ dot(x)_1 & = cases(delim: "{", x_1 \( 1 - \| upright(bold(x)) \| \) + x_2 frac(x_1 - \| upright(bold(x)) \|, 2 \| upright(bold(x)) \|) \, & upright("if ") med \| upright(bold(x)) \| eq.not 0 \,, 0 \, & upright("if ") med \| upright(bold(x)) \| = 0 \,)\
dot(x)_2 & = cases(delim: "{", x_2 \( 1 - \| upright(bold(x)) \| \) - x_1 frac(x_1 - \| upright(bold(x)) \|, 2 \| upright(bold(x)) \|) \, & upright("if ") med \| upright(bold(x)) \| eq.not 0 \,, 0 \, & upright("if ") med \| upright(bold(x)) \| = 0 \,) $)

其中 $\| upright(bold(x)) \| = sqrt(x_1^2 + x_2^2)$。为了帮助你分析该系统，我们设置了

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/exercises/attractivity_vs_stability.ipynb")[这个 Python 笔记本]

。请花时间理解其中的代码，然后回答以下问题。

#enum(numbering: "(a)",
  [求该系统的所有平衡点（无需查看上方所示状态空间之外的部分）。使用笔记本核对你的答案：将你识别出的平衡点设为初始条件，模拟系统的演化。],
  [判断你在上一步识别出的平衡点是否具有吸引性和/或稳定（i.s.L.）。简要说明你的推理，并可在书面答案中包含笔记本生成的一些图。],
  [这个动力学系统是本章我们分析过的某个系统的（非常）近亲。你能猜出是哪一个吗？两者之间有什么联系？额外加分：用数学推导支持你的论断。]
)
]

#ubox("习题 5", [振动底座上的摆])[
#enum(numbering: "(a)",
  [找出一些动力学函数 $dot(q) = f \( q \)$，其唯一平衡点稳定且位于 $q = 1$。],
  [考虑一个受驱动的摆，其底座（杆的铰链点）被迫按谐波规律 $h sin \( omega t \)$ 水平振动，其中 $h$ 表示振动的振幅，$omega$ 表示频率。该系统的运动方程为 $ m l^2 dot.double(theta) + m g l sin theta = m l omega^2 h sin \( omega t \) cos theta + u . $（如果这个方程对你来说不清楚，请尝试用 #link("multibody.html")[拉格朗日方法] 推导它；但要小心，该系统的动能 $T \( theta \, dot(theta) \, t \)$ 显式依赖于时间。）我们的目标是设计一个时间依赖的控制律 $u = pi \( theta \, dot(theta) \, t \)$，使摆以恒定速度 $dot(theta) = 1$ 旋转。 ~使用反馈抵消设计控制律 $u = pi \( theta \, dot(theta) \, t \)$，使闭环动力学为 $dot.double(theta) = f \( dot(theta) \)$，其中 $f \( dot.op \)$ 是你在 (a) 部分找到的函数。],
  [#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/exercises/vibrating_pendulum.ipynb")[在这个 Python 笔记本]中，我们搭建了一个仿真环境来检验你的控制律。试着理解代码的结构：这个工作流程相当通用，可以作为你未来 Drake 项目的一个良好起点。在指定的单元格中实现你的控制律，并利用笔记本末尾的动画和绘图检查你的工作。]
)
]

#ubox("习题 6", [Hopfield 网络])[
考虑以下动力系统

#ueqno($ dot(x) = A^T thin upright("softmax") \( beta thin A thin x \) - x $, "(2.4)")

其中 $A in bb(R)^(m times n)$ 和 $beta in bb(R)$ 分别为一个常量矩阵和一个标量，softmax 函数由 $upright("softmax") \( z \)_i = frac(e^(z_i), sum_k e^(z_k))$ 给出。

#enum(numbering: "(a)",
  [绘制常数取 $beta = 5$ 和 $A = mat(delim: "[", 1, 0; 0, 1; - 1, - 1)$ 时该系统的相图。],
  [（通过观察相图近似地）识别上述系统的平衡点。哪些平衡点是稳定的，哪些是不稳定的？],
  [稳定平衡点与矩阵 $A$ 有什么关系？],
  [使用#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/exercises/hopfield_network.ipynb")[这个 Python 笔记本]，实现一个基于 Hopfield 网络的图像恢复算法。修改上述动力系统，使其记住 MNIST 数据集的一个子集。以一张受损图像作为初始条件，仿真该动力系统以恢复图像。]
)
]

