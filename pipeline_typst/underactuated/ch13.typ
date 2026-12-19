// 第 13 章 鲁棒与随机控制
#import "template.typ": *

#pagebreak(weak: true)

= 第 13 章 鲁棒与随机控制

本章中，对若干核心思想作一份相对易于消化的综述，或许比在其他任何章节都更为重要。人们常说“鲁棒控制被加密了”（仿佛你必须知道秘密密码才能入门）。鲁棒控制领域的文化一向倾向于借助高深的数学，有时却以牺牲更简单的解释为代价。我认为这是不幸的，因为机器人学和机器学习本可以从与这些工具建立更丰富的联系中受益，而且或许注定会重新发明其中的许多工具。

鲁棒控制的经典参考文献是 \[23\]。\[184\] 的论述更多地在时域中、通过黎卡提方程展开；本书也将采用同样的方式。

== 13.1 随机模型

到目前为止，本讲义主要关注已知的确定性系统。在#link("stochastic.html")[随机系统]一章中，我们开始研究随机系统的非线性动力学，其中可以蕴含着美！本章将开始考虑用于分析和控制这些系统的计算工具。随机性可以有许多来源……我们可能不知道控制方程（例如关节中的摩擦系数），我们的机器人可能在#link("https://youtu.be/cNZPRsrwumQ?t=32")[未知地形上行走，并受到未知扰动]，甚至可能在抓取未知物体。用于考虑这种不确定性的数学框架不止一种；就我们的目的而言，本章将把我们的思路推广到如下形式的方程：

#ueq($ dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \, upright(bold(u)) \, upright(bold(w)) \, t \) #h(2em) upright("or") #h(2em) upright(bold(x)) \[ n + 1 \] = upright(bold(f)) \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \, upright(bold(w)) \[ n \] \, n \) \, $)

其中 $upright(bold(w))$ 是一个新的#emph[随机]输入信号，用于刻画方程中所有这些潜在的变化。虽然当然可以在连续时间中处理，并将 $upright(bold(w)) \( t \)$ 视为连续时间随机信号（参见 #link("https://en.wikipedia.org/wiki/Wiener_process")[Wiener 过程]），但当我们将 $upright(bold(w)) \[ n \]$ 视为离散时间随机信号时，记号和直觉会稍微简单一些。因此，本章将重点讨论离散时间系统。

为了模拟这种形式的方程，或针对它们设计控制器，我们需要定义生成 $upright(bold(w)) \[ n \]$ 的随机过程。通常假设 $upright(bold(w)) \[ n \]$ 的值独立同分布（i.i.d.），这意味着当 $i eq.not j$ 时，$upright(bold(w)) \[ i \]$ 和 $upright(bold(w)) \[ j \]$ 不相关。因此，我们通常通过概率密度 $upright(bold(w)) \[ n \] tilde.op p_(upright(bold(w))) \( upright(bold(w)) \)$ 来定义分布（注：记号 $upright(bold(w)) \[ n \] tilde.op p_(upright(bold(w))) \( upright(bold(w)) \)$ 表示 $upright(bold(w)) \[ n \]$ 是“从”分布 $p_(upright(bold(w))) \( upright(bold(w)) \) .$ 中“抽取”的）。这并不像听起来那样具有局限性……如果我们希望处理时间相关的噪声（例如“有色噪声”），现有方程的形式足够丰富，可以通过增加状态变量来支持这种情况；下面我们将给出一个用于对阵风建模的“白化滤波器”示例。我们现在还要考虑方程中的另一个随机性来源，即初始条件中的随机性；我们同样会定义一个概率密度 $upright(bold(x)) \[ 0 \] tilde.op p_0 \( upright(bold(x)) \) .$

这一建模框架足以表达关键思想，但对于我感兴趣的所有系统，它还不太够用。在 Drake 中，我们付出了更多努力，以支持更一般的#link("https://drake.mit.edu/doxygen_cxx/group__stochastic__systems.html")[随机系统]情形。这包括对系统参数进行建模：这些参数在每次初始化模型时随机抽取，但在一次仿真过程中保持固定。将这些参数建模为没有动力学的额外状态变量是可行的，但效率不高。在另一些问题中，甚至连#emph[状态向量的维数]都可能在问题的不同实现中发生变化！例如，考虑一个机器人在水槽中操作数量随机的盘子的情形。我不知道有多少控制公式能够很好地处理这类随机性，而且我认为这是一个值得深入思考的首要问题！（我们将在#link("output_feedback.html")[输出反馈章节]中开始讨论它。）

== 13.2 随机系统的代价与约束

给定一个随机模型，我们应该写出什么样的代价函数，才能刻画所期望的性能方面？有一些自然的选择，它们在刻画所需现象与计算可行性之间提供了良好的权衡。

#utodo[飞机飞越峡谷的图？]

请记住，$upright(bold(x)) \[ n \]$ 现在是一个随机变量，因此我们希望使用所描述的分布来写出代价和约束，例如 $p_n \( upright(bold(x)) \)$。大致而言，人们可以通过以下几种方式指定代价：

#list(
  [#strong[期望状态分布。] 可以用期望状态分布 $p_n^d \( upright(bold(x)) \)$ 来规定目标，然后尝试最小化实际分布与期望分布之间差异的某种度量。],
  [#strong[平均代价] $E \[ sum_n ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \]$，或某种时间平均/折扣形式。这是目前最受欢迎的选择（尤其在强化学习中），因为它保留了可加代价的动态规划递推关系。],
  [#strong[最坏情况代价]，例如 $min_(upright(bold(u)) \[ dot.op \]) max_(upright(bold(x)) \[ 0 \] \, upright(bold(w)) \[ dot.op \]) sum_n ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) .$。当我们能够对这一代价给出上界，并不断压低该上界时，这有时称为#emph[保证代价控制]。],
  [#strong[相对最坏情况]（又称“增益界”）。即使对于线性系统，界定绝对性能（对所有 $upright(bold(w))$）也会导致无意义的界；通过相对于扰动输入幅值来评估性能指标，我们可以得到好得多的结果。],
  [#strong[风险价值（VaR）]，以及来自经济学和运筹学的其他相关指标。$upright("VaR") \( alpha \)$ 是忽略分布尾部时的最大代价（尾部指总概率不超过 $alpha$ 的更不利结果）。注意，VaR 易于理解，但相关的“条件风险价值”（CVaR）具有更优越的数学性质，包括与凸优化的联系 \[185\]。],
  [#strong[遗憾]表述试图最小化所设计的控制器与某类最优控制器之间的差异，例如能够获取特权信息（如事先知道扰动 $upright(bold(w)) \[ n \] .$）的最优控制器。这类表述在在线优化领域已广受欢迎，而我们如今也开始看到面向控制的“遗憾界”。]
)

类似地，我们可以思考如何将确定性约束（例如 $g \( upright(bold(x)) \) lt.eq 0 \,$）推广到随机框架中：

#list(
  [#strong[机会约束]，其形式例如 $P \( g \( upright(bold(x)) \) > 0 \) lt.eq alpha .$。例如，我们可能希望保证飞机撞上树的概率小于 $alpha$。即使对于高斯不确定性和多面体约束，这些量也可能难以精确计算；我们往往不得不采用近似 \[186\]，尽管有希望通过类李雅普诺夫论证给出严格界 \[126\]。],
  [#strong[最坏情况约束]，即取 $alpha arrow.r 0$ 时机会约束的极限，往往更容易计算，并且与#link("lyapunov.html#finite-time")[可达性分析]直接相关。]
)

“鲁棒控制”一词通常与这样一类技术联系在一起：这些技术试图保证某种#emph[最坏情况]下的性能，或给出最坏情况下的界（例如增益界）。而“随机最优控制”或“随机控制”通常被用作一个统称，泛指其他涉及随机性的方法，这些方法未必提供严格的鲁棒性保证。

重要的是要认识到，鲁棒控制的支持者未必天生悲观；他们持有一种哲学立场，即对控制系统在现实世界中所面临的随机性的真实分布进行建模可能非常困难。最坏情况分析通常只需要定义随机变量可能取值的#emph[集合]，而不需要这些可能取值上的详细#emph[分布]。与要求给出阵风概率的详细分布相比，将“只要阵风峰值低于 35 mph，这架无人机就不会坠毁”这样的概念具体化，可能更为实用。但这种更简单的规范确实也有代价------最坏情况证书往往对系统的真实性能持悲观态度，而优化最坏情况性能可能导致控制设计趋于保守。

== 13.3 有限马尔可夫决策过程

我们已经在随机最优控制特别容易处理的一种情形中快速预览过它：#link("dp.html#mdp")[有限马尔可夫决策过程（MDP）]。而且我们已经看到，#link("stochastic.html#mdp")[有限状态近似]能够让我们洞察即使非常复杂的非线性动力学。让我们确保理解如何针对上面提出的各种代价与约束形式再次进行控制设计……

#utodo[折扣代价。无限时域平均代价。]

#utodo[或许可以举一个采用期望值代价之外的其他准则的例子（例如最坏情况，Katie 的亚稳定性？）。]

== 13.4 线性最优控制

=== 13.4.1 随机 LQR

让我们考虑（离散时间）LQR 问题的一种随机扩展，其中系统现在受到加性高斯白噪声的作用：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] + upright(bold(w)) \[ n \] \,\
E \[ upright(bold(w)) \[ i \] \] = 0 \, quad E \[ upright(bold(w)) \[ i \] upright(bold(w))^T \[ j \] \] = delta_(i j) upright(bold(Sigma))_w \, $)

其中，当 $i = j$ 时 $delta_(i j)$ 为 1，否则为 0；$upright(bold(Sigma))_w$ 是扰动的协方差矩阵，并且我们采用平均代价：

#ueq($ min E \[ sum_(n = 0)^oo upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \] + upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \] \] \, #h(2em) upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0 . $)

注意，我们在讨论 #link("policy_search.html#lqr")[LQR 的策略搜索] 时已经见过它的一个版本。

在标准 LQR 推导中，我们首先假设代价函数具有二次型形式。对于这个随机版本来说，这也是一个合适的起点吗？我们已经#link("stochastic.html#linear_gaussian")[研究过线性系统在高斯噪声作用下的动力学]，并知道（至多）应当预期它具有高斯平稳分布。但听起来这有些棘手，不是吗？如果系统无法被驱动到零并保持在零，从而停止不断累积代价，那么无限时域代价岂不是会变成无穷大（无论控制器为何）？

是的。这个问题的代价函数是无穷大！但事实证明，它仍然具有足够丰富的结构，可供我们利用。具体而言，让我们“猜测”代价函数具有如下形式：

#ueq($ J_n \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(S))_n upright(bold(x)) + c_n \, $)

其中 $c_n$ 是一个（标量）常数。现在我们可以写出贝尔曼方程，并进行一些代数运算：

#ueq($ J_n \( upright(bold(x)) \) & = min_(upright(bold(u))) E_(upright(bold(w))) \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) + upright(bold(w)) \]^T upright(bold(S))_(n + 1) \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) + upright(bold(w)) \] + c_(n + 1) \]\
 & = min_(upright(bold(u))) & \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \]^T upright(bold(S))_(n + 1) \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \] + c_(n + 1)\
 & + E_(upright(bold(w))) \[ \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \]^T upright(bold(S))_(n + 1) upright(bold(w)) + upright(bold(w))^T upright(bold(S))_(n + 1) \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \] \] + E_(upright(bold(w))) \[ upright(bold(w))^T upright(bold(w)) \] \]\
 & = min_(upright(bold(u))) \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \]^T upright(bold(S))_(n + 1) \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \] + c_(n + 1) + "tr" \( upright(bold(Sigma))_w \) \] . $)

第二行只需将所有确定性项移到期望值之外即可得到。第三行则是因为注意到 $upright(bold(x))$ 和 $upright(bold(u))$ 与 $upright(bold(w)) \,$ 和 $E \[ upright(bold(w)) \] = 0$ 不相关，所以这些交叉项在期望中为零。注意，除了 $c_(n + 1)$ 和 $upright(bold(Sigma))_w$ 之外，其余各项与确定性的（离散时间）LQR 版本完全相同。

令人瞩目的是，因此我们可以通过使用 $upright(bold(S))_n$ 作为离散黎卡提方程的解，以及 $c_n = c_(n + 1) + "tr" \( upright(bold(Sigma))_w \) .$ 来实现动态规划递推。当 $n arrow.r oo$ 时，$upright(bold(S))_n$ 收敛到代数黎卡提方程的稳态解，而只有 $c_n$ 增长至无穷大。因此，尽管代价函数是无穷大，最优控制仍然有明确的定义：它与我们从确定性 LQR 问题中得到的 $upright(bold(u))^(*) = - upright(bold(K)) upright(bold(x))$ 相同！

请注意，真正的代价函数会发散至无穷大。例如，在强化学习中，通常采用折扣代价公式来避免这种发散，

#ueq($ sum_(n = 0)^oo gamma^n ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, quad 0 < gamma lt.eq 1 \, $)

或者采用平均代价公式，

#ueq($ lim_(N arrow.r oo) 1 / N sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) . $)

这些都能令人满意地解决该问题，但请务必理解为什么#emph[必须]采用它们。

==== 13.4.1.1 非独立同分布的扰动

前面 LQR 的推导假设扰动 $upright(bold(w)) \[ n \]$ 是独立同分布（i.i.d.）的。但我们想要建模的许多扰动并不是独立同分布的。例如，考虑一架在风中飞行的无人机。风随时间是相关的，有时会增强为阵风，但即使是这些阵风，其持续时间相对于控制系统的采样率来说也相当长。

事实上，风的标准模型通常是一个高斯独立同分布随机信号通过线性低通滤波器后的输出 \[154\]。这提示了一种非常自然的方法，用 LQR 来稳定风中的无人机：针对风与无人机的联合系统设计控制器。该系统的状态同时包含无人机的状态和风的状态，因此得到的控制器将具有如下形式

#ueq($ upright(bold(u)) = - upright(bold(K)) mat(delim: "[", upright(bold(x))_(u a v); upright(bold(x))_(w i n d)) . $)

在实践中，这意味着控制器除了需要标准（无人机）状态估计器之外，还需要依赖一个在线的风状态估计器。

#utodo[这里肯定需要一张图。]

#ubox("例", [在风中飞行的四旋翼。])[
我把我们简单的二维四旋翼模型改造了一下，增加了一个（可选的）用于笛卡尔力扰动的额外输入端口。对于风，我添加了一个 `RandomSource` 来生成独立同分布高斯随机过程的输出，将其乘以标量 `Gain` 来缩放协方差，然后通过一个 `FirstOrderLowPassFilter` 得到有色噪声的风模型。

在笔记本中，我用两种方式实现了 LQR：第一种是只在四旋翼系统#emph[本身]上做传统的 LQR（忽略风），第二种是在包含四旋翼以及 `Gain` 和 `LowPassFilter` 系统的框图上做 LQR。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/robust/quadrotor_in_wind.ipynb")[在 Colab 中打开笔记本]
]

==== 13.4.1.2 随机线性 MPC

即将推出……

#utodo[（保守的）机会约束。例如 Lars Blackmore 的工作。]

#utodo[也许可以用 Guy 的椭球切片采样 Scher22。]

=== 13.4.2 有界不确定性下的最坏情况控制

==== 13.4.2.1 公共李雅普诺夫函数

我们已经见过一个针对线性系统做鲁棒性分析的好例子：当时我们写了一个小型优化问题来为不确定线性系统寻找#link("lyapunov.html#common-lyapunov-linear")[公共李雅普诺夫函数]。那个例子研究的动力学是 $upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \]$，其中 $upright(bold(A))$ 的系数未知但有界。

#link("lyapunov.html#common-lyapunov")[我们还看到过]，本质上相同的技术也可以用来证明系统对扰动的稳定性，例如：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(w)) \[ n \] \, #h(2em) upright(bold(w)) \[ n \] in cal(W) \, $)

其中 $cal(W)$ 描述了某个有界的可能不确定性集合。为了与凸优化兼容，我们通常选择把 $cal(W)$ 描述为椭球或凸多面体\[107\]。但请记住一个非常重要的点：在这种带有加性扰动的情况下，我们不能再期望系统稳定地收敛到原点。我们之前的例子使用公共李雅普诺夫函数，只是为了证明某个区域的#emph[不变性]（如果我初始位于某个区域内，那么我永远不会离开它）。

==== 13.4.2.2 多面体动力学

多面体（polytope）是有界的多面体。让我们花一点时间来理解多面体在线性动力学系统中是如何传播的。多面体有多种可能的表示方式。最常见的是所谓的 "H-rep"，即半空间表示，由线性约束 $upright(bold(H)) upright(bold(x)) lt.eq upright(bold(h))$ 描述；或者 "V-rep"，即顶点表示，由一组顶点的凸包描述。在优化中，我们还经常研究 "zonotope"（zonotope），它定义为单位立方体的仿射投影，以及更一般的 "AH-polytope"，即 H-多面体的仿射投影 \[187, 188\]。在 Drake 中，我们有一个#link("https://drake.mit.edu/doxygen_cxx/group__geometry__optimization.html")[这些凸集的库]，实现了许多最常用的操作，并与 `MathematicalProgram` 兼容。

让我们在这里为 H-多面体和 AH-多面体建立记号。我们用如下方式将多面体 $bb(P) subset bb(R)^n \,$ 定义为 H-多面体：

#ueq($ bb(P) = cal(H) \( upright(bold(H)) \, upright(bold(h)) \) := { upright(bold(x)) in bb(R)^n \| upright(bold(H)) upright(bold(x)) lt.eq upright(bold(h)) } . $)

对于 AH-多面体，我们写作

#ueq($ bb(X) := cal(A H) \( upright(bold(T)) \, upright(bold(t)) \, bb(P) \) := { upright(bold(T)) upright(bold(x)) + upright(bold(t)) in bb(R)^n \| upright(bold(x)) in bb(P) subset bb(R)^m } \, $)

其中 $upright(bold(T)) in bb(R)^(n times m)$ 和 $upright(bold(t)) in bb(R)^n$ 定义了仿射变换。注意，AH-多面体可以是具有不同环境维数的 H-多面体的投影。

AH-多面体在线性动力学系统所需的许多基本运算下是封闭的\[188\]。使用集合记号，这包括（进一步的）仿射变换：

#ueq($ upright(bold(A)) bb(X) + upright(bold(b)) = cal(A H) \( upright(bold(A)) upright(bold(T)) \, upright(bold(A)) upright(bold(t)) + upright(bold(b)) \, bb(P) \) \, $)

以及#link("https://en.wikipedia.org/wiki/Minkowski_addition")[闵可夫斯基和]。给定两个 AH-多面体 $bb(X)$ 和 $bb(Y)$，它们都位于 $bb(R)^n$ 中，它们的闵可夫斯基和为：

#ueq($ bb(X) xor bb(Y) = cal(A H) \( \[ upright(bold(T))_x \, upright(bold(T))_y \] \, upright(bold(t))_x + upright(bold(t))_y \, cal(H) \( mat(delim: "[", upright(bold(H))_x, 0; 0, upright(bold(H))_y) \, mat(delim: "[", upright(bold(h))_x; upright(bold(h))_y) \) \) . $)

现在我们实际上可以直接用这种集合记号，来写出一个多面体（在状态上）在不确定线性动力学系统中传播时的动力学：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(w)) \[ n \] \, quad upright(bold(x)) \[ 0 \] in bb(X)_0 \, upright(bold(w)) \[ n \] in bb(W) . $)

结果是

#ueq($ bb(X)_(n + 1) = upright(bold(A)) bb(X)_n xor bb(W) . $)

非常漂亮！但请注意一个重要的细节：由于与 $bb(W)$ 做闵可夫斯基和，多面体的描述规模（通过底层 H-多面体的环境维数来衡量）在每个时间步都在增长。对于长时程的推演，这些集合可能变得非常复杂。

#utodo[以范德波尔振子为例，其中的非线性是有界的？还是说我只需对其进行线性化？]

==== 13.4.2.3 鲁棒 MPC

尽管到目前为止，我写出的是带噪声的闭环线性系统的多面体可达性，但同样也可以在以下形式的反馈控制下传播多面体动力学：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] + upright(bold(w)) \[ n \] \,\
bb(X)_(n + 1) = \( upright(bold(A)) bb(X)_n + upright(bold(B)) upright(bold(u))_n \) xor bb(W) . $)

这引出了一种通常称为“TubeMPC”的鲁棒模型预测控制形式 \[189\]。可以在满足这些线性动力学方程的条件下，通过凸优化来优化 $upright(bold(u))_n$ 以及 $bb(X)_n$ 的描述。此外，还可以将其与基于扰动的反馈参数化相结合，同时搜索时变反馈增益 $upright(bold(K))_n$ \[93\]。

#ubox("例", [Tube MPC])[
即将推出……
]

==== 13.4.2.4 多面体包含

我们可能希望在优化中指定这样一个目标：最终时刻的整个可达集都位于目标集内，例如 $bb(X)_N subset.eq bb(X)_(g o a l) .$。检查这一条件是一个“多面体包含”问题------计算几何中的一个经典问题。但我们希望能够优化 $bb(X)_N$ 的形式（通过优化控制决策序列），因此我们希望将多面体包含问题作为 MPC 问题中的一组附加约束来处理。

\[187\] 给出了一种仅使用线性约束的高效编码方式，足以证明包含关系成立；\[188\] 则给出了一个既必要又充分的附加条件，但可能需要指数数量的线性约束。具体方程略显繁琐，因此我在此省略了它们，但在这些线性约束中，项 $upright(bold(T))_x \, upright(bold(t))_x \, upright(bold(t))_(hat(x)) \,$ 和 $upright(bold(h))_(hat(x))$ 也以线性形式出现，因此可以同时优化。遗憾的是，项 $upright(bold(T))_(hat(x)) \, upright(bold(H))_x \, upright(bold(h))_x \,$ 和 $hat(upright(bold(H)))_(hat(x))$ 与包含决策变量之间呈双线性关系，因此我们通常将它们视为固定量。

#ubox("例", [多面体包含])[
即将推出……
]

如果只是进行可达性分析（而非与控制设计联合进行），那么还可以在每个时间步使用多面体包含，以限制多面体描述长度的增长。我们可以尝试用具有固定面数的最小体积多面体 $hat(bb(X))_n$ 来替代 $bb(X)_n$，并满足 $bb(X)_n subset.eq hat(bb(X))_n .$。当然，这样做的代价是保守性增加（可达集更大）。

#ubox("例", [具有目标多面体的 TubeMPC])[
即将推出……
]

==== 13.4.2.5 鲁棒约束 LQR

即将推出……

=== 13.4.3 基于扰动的反馈参数化

尽管在我们的鲁棒 MPC 框架中，把反馈增益 $upright(bold(K))_n$ 作为决策变量来参数化看似很有吸引力，但在 $upright(bold(K))_n upright(bold(x))_n$ 的传统参数化下同时搜索 $upright(bold(K))_n$ 和 $upright(bold(x))_n$ 会产生关于决策变量双线性（因而非凸）的项。基于扰动的反馈参数化则绕开了这一问题。这是一个古老但重要的思想，最初以 #link("https://en.wikipedia.org/wiki/Youla%E2%80%93Kucera_parametrization")[Youla 参数化]（也称 "Q-参数化"）而闻名。在时域中，这通常会导致控制器“按时间展开”，并依赖于可能无限的扰动历史；常见的做法是用有限冲激响应（FIR）截断来近似。可以想象，利用#link("sysid.html#linear")[线性系统辨识] \[190\] 中的技术，可以从这些 FIR 响应中提取出状态空间实现。

我们可以通过对#link("lqr.html#sls")[基于最小二乘推导的 LQR] 做一个简单的扩展来理解这一思想的本质……（这部分仍在编写中！）

给定状态空间方程：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] + upright(bold(w)) \[ n \] \, $)

考虑将输出反馈策略参数化为如下形式

#ueq($ upright(bold(u)) \[ n \] = upright(bold(K))_0 \[ n \] upright(bold(x))_0 + sum_(i = 1)^(n - 1) upright(bold(K))_i \[ n \] upright(bold(w)) \[ n - i \] \, $)

那么闭环状态关于控制参数 $upright(bold(K))$ 是凸的：

#ueq($ upright(bold(x)) \[ n \] = \( upright(bold(A))^n + sum_(i = 0)^(n - 1) upright(bold(A))^(n - i - 1) upright(bold(B)) upright(bold(K))_0 \[ i \] \) upright(bold(x))_0 + sum_(j = 0)^(n - 1) sum_(i = 0)^(n - 1) upright(bold(A))^(n - i - 1) upright(bold(B)) upright(bold(K))_j \[ i \] upright(bold(w)) \[ i - j \] \, $)

因此，关于 $upright(bold(x))$ 和 $upright(bold(u))$ 为凸的目标函数（如 LQR）关于 $upright(bold(K))$ 也是凸的。此外，我们可以根据对 $upright(bold(x)) \[ n + 1 \] \, upright(bold(x)) \[ n \] \,$ 的观测以及对 $upright(bold(u)) \[ n \] .$ 的了解，在需要时计算出 $upright(bold(w)) \[ n \]$。

#utodo[SLS]

=== 13.4.4 $L_2$ 增益

通过把 $upright(bold(w))$ 限制在一个有界（多面体）集合内，我们能够进行高效的可达性分析。但知道系统对 $upright(bold(w))$ 的依赖是线性的，使我们能做一些可能更加自然的事情，从而得到更紧的界。具体来说，我们期望 $upright(bold(x))$ 相对于无扰动情形的偏差#emph[幅值]与扰动的#emph[幅值] $upright(bold(w))$ 成正比。因此，对线性系统而言，一个也许更自然的界是对响应（从零初始条件出发）的幅值相对于扰动幅值的#emph[相对]界。

通常，这是用一个标量的 "$L_2$ 增益" $gamma$ 来实现的，其定义为：

#ueq($ "argmin"_gamma quad upright("subject to") & quad sup_(upright(bold(w)) \( dot.op \) in integral parallel upright(bold(w)) \( t \) parallel^2 d t lt.eq oo) frac(integral_0^T parallel upright(bold(x)) \( t \) parallel^2 d t, integral_0^T parallel upright(bold(w)) \( t \) parallel^2 d t) lt.eq gamma^2 \, #h(2em) upright("or")\
"argmin"_gamma quad upright("subject to") & sup_(upright(bold(w)) \[ dot.op \] in sum_n parallel upright(bold(w)) \[ n \] parallel^2 lt.eq oo) frac(sum_0^N parallel upright(bold(x)) \[ n \] parallel^2, sum_0^N parallel upright(bold(w)) \[ n \] parallel^2) lt.eq gamma^2 . $)

"$L_2$ 增益"这一名称来源于对信号 $upright(bold(w)) \( t \)$ 和 $upright(bold(x)) \( t \)$ 使用 $ell_2$ 范数，且仅假设该范数是有限的。

更常见的是，这些增益不是直接用 $upright(bold(x)) \[ n \]$ 来表示，而是用某个“性能输出” $upright(bold(z)) \[ n \]$ 来表示。例如，如果我们希望将二次型调节器目标函数的代价限制为扰动幅值的函数，我们可以最小化

#ueq($ min_gamma quad upright("subject to") quad sup_(upright(bold(w)) \[ n \]) frac(sum_0^N parallel upright(bold(z)) \[ n \] parallel^2, sum_0^N parallel upright(bold(w)) \[ n \] parallel^2) lt.eq gamma^2 \, #h(2em) upright(bold(z)) \[ n \] = mat(delim: "[", sqrt(upright(bold(Q))) upright(bold(x)) \[ n \]; sqrt(upright(bold(R))) upright(bold(u)) \[ n \]) . $)

这是一个简单但重要的思想，理解它是理解鲁棒控制相关表述的关键。具体而言，系统（从输入 $upright(bold(w))$ 到输出 $upright(bold(z))$）的 $cal(H)_2$ 范数是冲激响应的能量；当如上所述选取 $upright(bold(z))$ 来表示二次型调节器代价时，它对应于期望的 LQR 代价。系统（从 $upright(bold(w))$ 到 $upright(bold(z))$）的 $cal(H)_oo$ 范数是传递函数的最大奇异值；它对应于 $L_2$ 增益。

==== 13.4.4.1 耗散不等式

用于认证系统 $L_2$ 增益的机制之一，是将李雅普诺夫分析推广到考虑系统输入的贡献，即所谓的“耗散不等式”。耗散不等式是一种通用工具，而 $L_2$ 增益分析只是其应用之一；更全面的讨论参见 \[191\] 或 \[192\] 第 2 章。

直观地说，其思想是将李雅普诺夫条件 $V \( upright(bold(x)) \) succ 0 \, dot(V) \( upright(bold(x)) \) prec.curly.eq 0 \,$ 推广为更一般的形式

#ueq($ V \( upright(bold(x)) \) succ 0 \, quad dot(V) \( upright(bold(x)) \) prec.curly.eq s \( upright(bold(x)) \, upright(bold(w)) \) \, $)

其中 $upright(bold(w))$ 是此情境下所关注的输入，而 $s \( \)$ 是表示“供给率”的标量。一旦系统存在输入，$V$ 的值可能上升，也可能下降；但如果我们能用输入的一个简单函数来限制其上升方式，那么我们可能仍然能够为系统提供输入到状态或输入到输出的界。将导数条件的两边对时间积分可得：

#ueq($ forall upright(bold(x)) \( 0 \) \, quad V \( upright(bold(x)) \( T \) \) lt.eq V \( upright(bold(x)) \( 0 \) \) + integral_0^T s \( upright(bold(x)) \( t \) \, upright(bold(w)) \( t \) \) d t . $)

为了得到输入 $upright(bold(w)) \( t \)$ 与输出 $upright(bold(z)) \( t \)$ 之间 $L_2$ 增益的界，所需的供给率为

#ueq($ s \( upright(bold(x)) \, upright(bold(w)) \) = gamma^2 parallel upright(bold(w)) parallel^2 - parallel upright(bold(z)) parallel^2 \, $)

由此得到

#ueq($ forall upright(bold(x)) \( 0 \) \, quad V \( upright(bold(x)) \( T \) \) lt.eq V \( upright(bold(x)) \( 0 \) \) + integral_0^T gamma^2 parallel upright(bold(w)) \( t \) parallel^2 d t - integral_0^T parallel upright(bold(z)) \( t \) parallel^2 d t . $)

现在，由于这必须对所有 $upright(bold(x)) \( 0 \)$ 都成立，因此对 $upright(bold(x)) \( 0 \) = 0$ 也成立。此外，我们知道 $V \( upright(bold(x)) \( T \) \)$ 是非负的，因此还有

#ueq($ 0 lt.eq V \( upright(bold(x)) \( T \) \) lt.eq integral_0^T gamma^2 parallel upright(bold(w)) \( t \) parallel^2 d t - integral_0^T parallel upright(bold(z)) \( t \) parallel^2 d t . $)

因此，如果我们能找到一个 $V$，使该储能函数满足耗散不等式，我们就已经认证了 $gamma$ 是该系统的 $L_2$ 增益：

#ueq($ frac(integral_0^T parallel upright(bold(z)) \( t \) parallel^2 d t, integral_0^T parallel upright(bold(w)) \( t \) parallel^2 d t) lt.eq gamma^2 . $)

==== 13.4.4.2 小增益定理

#utodo[鲁棒控制框图]

即将推出……

#utodo[我喜欢 Sasha 对基本结果的表述：http:\/\/web.mit.edu/6.241/ameg\_www\_fall2006/www/images/L06smallgain.pdf]

==== 13.4.4.3 模型不确定性作为一个特例。

#utodo[我笔记中的图示（例如 2022 年的笔记）。在 w 是 Delta 块（它本身是输出 z 的函数）的输出的特殊情形下，若该不确定性块具有有界的 L2 增益，我们就能恢复确定性稳定性。]

#utodo[IQC（积分二次约束）]

#utodo[126]

=== 13.4.5 作为 $cal(H)_oo$ 问题的鲁棒 LQR

让我们考虑 LQR 问题的一个鲁棒变体：

#ueq($ min_(upright(bold(u)) \[ dot.op \]) max_(upright(bold(w)) \[ dot.op \]) sum_(n = 0)^oo upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \] + upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \] - gamma^2 upright(bold(w))^T \[ n \] upright(bold(w)) \[ n \] \,\
upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] + upright(bold(B))_(upright(bold(w))) upright(bold(w)) \[ n \] \,\
upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0 . $)

这种代价函数选择的原因将在推导中变得清楚，但直观上，我们希望对较大的 $upright(bold(w)) \[ dot.op \]$ 只有较小响应的控制器给予奖励。注意，与随机 LQR 表述不同，这里我们没有指定 $upright(bold(w)) \[ n \]$ 的分布，甚至没有把它限制在有界集合内。我们所知道的只是：在每个时间步，一个全知的对手可以选取试图最大化该目标的 $upright(bold(w)) \[ n \]$。

事实上，由于我们不需要指定连续时间随机过程，而且连续时间推导既更简洁、如今我想也更熟悉，我们就用连续时间来做。

#ueq($ min_(upright(bold(u)) \[ dot.op \]) max_(upright(bold(w)) \[ dot.op \]) integral_(n = 0)^oo d t \[ upright(bold(x))^T \( t \) upright(bold(Q)) upright(bold(x)) \( t \) + upright(bold(u))^T \( t \) upright(bold(R)) upright(bold(u)) \( t \) - gamma^2 upright(bold(w))^T \( t \) upright(bold(w)) \( t \) \] \,\
dot(upright(bold(x))) \( t \) = upright(bold(A)) upright(bold(x)) \( t \) + upright(bold(B)) upright(bold(u)) \( t \) + upright(bold(B))_(upright(bold(w))) upright(bold(w)) \( t \) \,\
upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0 . $)

我们将再次猜测一个二次代价函数：

#ueq($ J \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(S)) upright(bold(x)) \, quad upright(bold(S)) = upright(bold(S))^T succ 0 . $)

动态规划递推对该问题仍然成立，由此得到贝尔曼方程：

#ueq($ forall upright(bold(x)) \, quad 0 = min_(upright(bold(u))) max_(upright(bold(w))) \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) - gamma^2 upright(bold(w))^T upright(bold(w)) + frac(partial J^(*), partial upright(bold(x))) \[ upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) + upright(bold(B))_(upright(bold(w))) upright(bold(w)) \] \] . $)

由于括号内是关于 $upright(bold(w))$ 的凹二次型，我们可以通过求最大值来解出对手的最优选择：

#ueq($ frac(partial, partial upright(bold(w))) = - 2 gamma^2 upright(bold(w))^T + 2 upright(bold(x))^T upright(bold(S)) upright(bold(B))_(upright(bold(w))) \,\
upright(bold(w))^(*) = 1 / gamma^2 upright(bold(B))_(upright(bold(w)))^T upright(bold(S)) upright(bold(x)) . $)

这就是能造成最大代价的扰动输入，即对手的最优策略。现在我们可以像求解原始 LQR 问题那样求解剩余部分：

#ueq($ frac(partial, partial upright(bold(u))) = 2 upright(bold(u))^T upright(bold(R)) + 2 upright(bold(x))^T upright(bold(S)) upright(bold(B)) \,\
upright(bold(u))^(*) = - upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) upright(bold(x)) = - upright(bold(K)) upright(bold(x)) . $)

将其代回贝尔曼方程，得到：

#ueq($ 0 = upright(bold(Q)) + upright(bold(S)) \[ gamma^(- 2) upright(bold(B))_(upright(bold(w))) upright(bold(B))_(upright(bold(w)))^T - upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T \] upright(bold(S)) + upright(bold(S))^T upright(bold(A)) + upright(bold(A))^T upright(bold(S)) \, $)

这就是原始的 LQR 黎卡提方程，只是多了一个涉及 $gamma .$ 的项。与原始的 LQR 黎卡提方程一样，我们必须问它是否存在关于 $upright(bold(S))$ 的正定解。结果表明，如果系统是可镇定的，并且 $gamma$ 足够大，那么它确实有正定（PD）解。然而，当我们将 $gamma$ 减小到接近零时，会存在某个阈值 $gamma$，低于该阈值时这个黎卡提方程没有 PD 解。直观地说，如果 $gamma$ 太小，那么对手就会因为注入大到足以破坏收敛的扰动而获得回报。

这里有件令人着迷的事：这个鲁棒 LQR 代价函数中的 $gamma$ 可以解释为系统的 $L_2$ 增益。回想一下，当我们在贝尔曼方程与李雅普诺夫方程之间建立联系时，曾观察到贝尔曼方程可以写成 $forall upright(bold(x)) \, quad dot(J)^(*) \( upright(bold(x)) \) lt.eq - ell \( upright(bold(x)) \, upright(bold(u)) \)$？这里由此得到：

#ueq($ forall upright(bold(x)) \, quad dot(J)^(*) \( upright(bold(x)) \) lt.eq gamma^2 upright(bold(w))^T \( t \) upright(bold(w)) \( t \) - upright(bold(x))^T \( t \) upright(bold(Q)) upright(bold(x)) \( t \) - upright(bold(u))^T \( t \) upright(bold(R)) upright(bold(u)) \( t \) . $)

这意味着，代价函数是一种有效的耗散不等式，其供给率为性能输出 $upright(bold(z)) = mat(delim: "[", sqrt(upright(bold(Q))) upright(bold(x)); sqrt(upright(bold(R))) upright(bold(u))) .$ 提供 $L_2$ 增益。此外，我们可以通过寻找使黎卡提方程具有正定解的最小 $gamma > 0$，来求得最小的 $L_2$ 增益。而且，利用黎卡提方程的性质，这可以通过在 $gamma$ 中进行线搜索来完成。

由于 $L_2$ 增益就是该系统的 $cal(H)_oo$ 范数，因此这种搜索最小 $gamma$ 并取相应黎卡提解的算法，就是 $cal(H)_oo$ 控制设计的一个实例。

#utodo[Loftberg 2003：带约束版本（含扰动反馈）。]

=== 13.4.6 线性指数二次型高斯（LEQG）

\[193\] 指出，通过观察可知，也可以直接最小化以下目标函数：

#ueq($ J = E \[ product_(n = 0)^oo e^(upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \]) e^(upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \]) \] = E \[ e^(sum_(n = 0)^oo upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \] + upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \]) \] \, $)

其中 $upright(bold(Q)) = upright(bold(Q))^T gt.eq upright(bold(0)) \, upright(bold(R)) = upright(bold(R))^T > 0 \,$。观察到代价与 $log J$ 单调相关，因此二者具有相同的最小值（这一技巧也是“几何规划” \[194\] 的基础）。这被称为“线性指数二次型高斯”（LEG 或 LEQG）；对于该问题的确定性版本（无过程噪声和测量噪声），其解与 LQR 问题完全相同，并未增加新的建模能力。但在存在噪声的情况下，LEQG 最优控制器不同于 LQG 控制器；它们显式地依赖于噪声的协方差。（待补：在此引入系数 ，而不是从一开始就直接加入。目标函数中的系数 $sigma$ 被称为“风险敏感参数” \[195\]。）

#utodo[在此插入最简形式的推导，并附一个例子。]

\[195\] 对这一框架进行了全面阐述；LQR/LQG 中的几乎所有分析内容（包括黎卡提方程、哈密顿表述等）在相应的指数代价版本中都有对应形式。他认为，LQG 控制和 H-无穷控制可以（或许应该）被理解为这一方法的特例。

=== 13.4.7 自适应控制

对 $cal(H)_2$ 最优控制的标准批评是：最小化期望值无法为性能提供任何保证。对 $cal(H)_oo$ 最优控制的标准批评是：它只关注最坏情况，因此可能过于保守，尤其是因为先验选定的可能扰动分布可能是不必要的保守设定。人们或许希望，如果我们能够在线更新不确定性模型，适应实际收到的扰动的统计特性，就能重新获得其中一部分性能。这是自适应控制的目标之一。

在线自适应控制的一个基本问题是探索与利用之间的权衡。某些输入可能促使系统更快地建立更精确的动力学／不确定性模型，从而带来更好的性能。但如何将这一权衡形式化呢？

在（上下文）#link("https://en.wikipedia.org/wiki/Multi-armed_bandit")[多臂老虎机]问题的设定下，机器学习领域针对这一挑战已经取得了一些可喜的进展。就我们的目的而言，可以把老虎机视为最优控制问题的一种极限情形，其中没有动力学（一次控制动作的效果不会影响下一次控制动作的结果）。在这个更简单的设定下，在线优化界已经基于最小化#emph[遗憾]的概念发展了探索---利用策略------遗憾通常指我的在线算法所达到的性能，与如果我事先了解实验数据所能达到的性能之间的累积差异。这促成了一些方法，它们利用置信上界（UCB）等概念，以及最近利用最小二乘平方置信界 \[196\] 给出的界，来为遗憾提供界。

过去几年，我们看到这些结果被推广到了线性最优控制的设定中……

#utodo[补完这部分……引用 Elad／Max]

=== 13.4.8 结构化不确定性

#utodo[$mu$ 综合。D-K 迭代。]

=== 13.4.9 线性参数变化（LPV）控制

#utodo[来自 Briat15 1.4.1 的摆示例（以及其中的参考文献）。]

== 13.5 轨迹优化

=== 13.5.1 蒙特卡洛轨迹优化

#utodo[Sergey 的引导策略搜索中的 Bregman 散度 ADMM？Abhi 为此推荐了这篇论文：https:\/\/arxiv.org/abs/1504.00702 Levine16]

=== 13.5.2 迭代 $cal(H)_2$／iLQG

#utodo[介绍 iLQR，或许还可以在输出反馈一章中介绍 Scott 的 UKF 版本？]

#utodo[iLEQG/iLEG。]

== 13.6 非线性分析与控制

#utodo[非线性系统的随机验证。（对期望值给出界确实能够给出系统状态的界。）不确定性量化（例如，线性高斯近似；先离散化，再利用转移矩阵求得闭式解……）。蒙特卡洛方法。粒子模拟/滤波。稀有事件模拟。具有耗散不等式的 L2 增益。基于平方和的有限时间验证。基于占有测度和平方和的设计]

== 13.7 域随机化

#utodo[以及经验风险？]

== 13.8 扩展

=== 13.8.1 替代的风险/鲁棒性度量

#utodo[例如 Ani + Pavone]

