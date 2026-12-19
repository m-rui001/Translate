// 第 18 章 系统辨识
#import "template.typ": *

#pagebreak(weak: true)

= 第 18 章 系统辨识

这些讲义的主要关注点，是在#emph[给定被控对象模型]的前提下，构建用于设计或分析控制系统的算法。事实上，我们在某些地方不惜笔墨地去理解模型中的结构（尤其是机械臂方程的结构），并尝试编写能够利用这种结构的算法。

近年来，我们对机器人的期望不断提高，以至于有必要质疑这一假设。如果我们想让机器人叠衣服、往吐司上涂花生酱或做一份沙拉，那么我们绝不应该假设模型（以及估计该模型状态的能力）是直接给定的。这促使许多研究者转向强化学习中流行的“无模型”最优控制方法。但我担心纯无模型的方法是“把孩子和洗澡水一起倒掉”。在给定模型的情况下做长期决策，我们拥有出色的工具；相比之下，无模型方法要弱得多。

因此，在本章中我想讨论学习模型的问题。这绝非一个新问题。“系统辨识”这一领域与控制本身一样古老，但机器学习的新成果为我们的算法和分析带来了显著的补充，尤其是在高维和有限样本的情形下。不过早在最近的机器学习热潮之前，系统辨识作为一个领域就已经有了非常坚实的基础，对基本算法有着透彻的统计学理解，至少在渐近情形（数据量趋于无穷的极限）下是如此。机器学习理论则在在线优化和有限样本情形下带来了大量新结果。我在本章的目标是建立这些基础，并提供一些指引，让你能进一步了解这个内容丰富的主题。

== 18.1 问题表述

=== 18.1.1 方程误差与仿真误差

#ufig-box([#image("data/sysid.svg", width: 80%)], caption: none)

我们的问题表述不可避免地要从数据开始。在实践中，如果我们能接触到一个物理系统，并用数字电子设备对其进行测量，那么就得到这样一个系统：我们可以以某个离散速率施加输入指令 $upright(bold(u))_n$，并以某个离散速率测量系统的输出 $upright(bold(y))_n$。我们通常假设这些速率是固定的，并常常尝试拟合如下形式的状态空间模型

#ueqno($ upright(bold(x)) \[ n + 1 \] = f_(bold(alpha)) \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, #h(2em) upright(bold(y)) \[ n \] = g_(bold(alpha)) \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \, $, "(18.1)")

其中我再次用 $bold(alpha)$ 表示参数向量。在这种设定下，一个自然的表述是最小化最小二乘估计目标：

#ueq($ min_(alpha \, upright(bold(x)) \[ 0 \]) sum_(n = 0)^(N - 1) parallel upright(bold(y)) \[ n \] - upright(bold(y))_n parallel_2^2 \, #h(2em) upright("subject to") thin \( 18.1 \) . $)

我一开始写的是纯确定性模型，但一般来说，我们预期状态演化与测量都带有随机性。有时，正如我所写的，我们为数据拟合一个确定性模型，并依靠最小二乘目标来刻画误差；更一般地，我们会考虑为数据拟合随机模型。

我们通常把辨识过程分为两部分：先根据输入-输出数据 $upright(bold(u))_n \, upright(bold(y))_n$ 估计状态 $hat(upright(bold(x)))_n$，然后在第二步专注于估计状态演化的动力学。动力学估计算法主要分为两类：

#list(
  [#emph[方程误差]只最小化单步预测误差：$ min_alpha sum_(n = 0)^(N - 2) parallel f_(bold(alpha)) \( hat(upright(bold(x)))_n \, upright(bold(u))_n \) - hat(upright(bold(x)))_(n + 1) parallel_2^2 . $],
  [#emph[仿真误差]则刻画长期预测误差：$ min_alpha sum_(n = 1)^(N - 1) parallel upright(bold(x)) \[ n \] - hat(upright(bold(x)))_n parallel_2^2 \, #h(2em) upright("subject to") quad upright(bold(x)) \[ n + 1 \] = f_(bold(alpha)) \( upright(bold(x)) \[ n \] \, upright(bold(u))_n \) \, thin upright(bold(x)) \[ 0 \] = hat(upright(bold(x)))_0 \, $]
)

方程误差形式的优化问题往往容易处理得多，但遗憾的是我们会看到，优化单步误差仍可能导致任意大的仿真误差。因此，我们通常把仿真误差视为真正希望优化的目标，而方程误差只是一个可能有用的替代目标。

在这个模型学习框架中，我们将面对监督学习中所有关于样本效率与泛化能力的标准问题。

=== 18.1.2 在线优化

理论机器学习为系统辨识这一老问题带来了许多新视角。其中最相关的也许是在线优化的视角 \[221, 222, 223\]。除了把问题形式改为考虑流式在线数据（而非离线的批量分析）之外，这一领域还（重新）推广了决策理论中的一个老想法：使用#link("https://en.wikipedia.org/wiki/Regret_(decision_theory)")[#emph[遗憾]]作为辨识的损失函数。

在遗憾的表述中，我们承认所搜索的参数化模型类很可能无法完美地表示输入-输出数据。与其直接用预测误差来给自己打分，我们可以相对于模型类中最优参数所能做出的预测来给自己打分。对于方程误差形式，第 $N$ 步的遗憾 $R$ 具有如下形式

#ueq($ R \[ N \] = sum_(n = 0)^(N - 2) parallel f_(bold(alpha)) \( hat(upright(bold(x)))_n \, upright(bold(u))_n \) - hat(upright(bold(x)))_(n + 1) parallel_2^2 - min_(alpha^(*)) sum_(n = 0)^(N - 2) parallel f_(alpha^(*)) \( hat(upright(bold(x)))_n \, upright(bold(u))_n \) - hat(upright(bold(x)))_(n + 1) parallel_2^2 . $)

目标是设计一种在线学习算法，在每一步选择 $alpha$，从而使遗憾趋近于零。事实证明，这是一个重要的区别，我们将在下文中看到。

=== 18.1.3 面向控制的学习模型

到目前为止，我们纯粹是从刻画系统输入输出行为的角度来描述这个问题的。但如果我们的目标是把这个模型用于控制，那么出于若干原因，这可能并不是完全正确的目标。

首先，预测观测结果可能#emph[超出]了做出最优决策所需的范围；\[224\] 很好地讲述了这一点。想象一下，你正在尝试让一个小车-摆系统完成摆起并保持平衡，而唯一的传感器是一台相机。背景图像是无关紧要的；我们知道只有小车-摆的状态才应该是重要的。如果背景的屏幕上正在播放一部电影，你不会希望把模型的全部表示能力都花在预测电影的下一帧上，而以牺牲对小车-摆下一状态的预测精度为代价。这些挑战催生了一个活跃的研究方向------学习#emph[任务相关]的模型/表示；在介绍完基础知识之后，我会在下文专门用一节来讨论它。

此外还有其他需要考虑的因素。为了对控制有用，我们需要模型的状态是（从在线观测中）可观测的，并且是可控的。模型复杂度上也可能存在权衡。如果我们只学习一个线性动力学模型，那么就有非常强大的控制设计工具可用，但可能无法刻画现实世界中丰富的动力学。如果我们学习的模型过于复杂，那么在线规划与控制技术就可能成为瓶颈。\[225\] 很好地阐明了这一点。在撰写本书之时，我认为总体上可以公平地说：深度学习模型能够描述极其丰富的动力学，但我们利用这些模型进行决策的控制工具仍然弱得令人痛苦。

== 18.2 机械系统的参数辨识

这些讲义的主要关注点是（欠驱动的）机械系统，但在辨识问题上需要做一个重要的区分。对于某些机械系统，我们知道模型的结构，包括状态变量的数目和运动学树的拓扑结构。像 Spot 或 Atlas 这样的腿式机器人就是很好的例子------它们的动力学固然不平凡，但方程的一般形式是已知的。在这种情况下，辨识的任务实际上就是估计结构化模型中的参数。这正是本节的主题。

叠衣服或做沙拉的例子则属于另一类。在这些例子中，我甚至可能无法先验地知道需要多少个状态变量才能对行为给出合理的描述。这将迫使我们以更一般的方式审视辨识问题，我们将在接下来的几节中对此进行探讨。

让我们从辨识一个典型的欠驱动机械系统的问题开始，例如体操机器人（Acrobot）、小车-摆（Cart-Pole）或四旋翼（Quadrotor），在这些情形下我们已知方程的结构，只需要拟合参数。我们进一步假设能够直接观测到所有状态变量，尽管测量带有噪声（例如来自关节传感器和/或惯性测量单元）。我们稍后将讨论的更强的#link("state_estimation.html")[状态估计算法]都假设已有模型，因此在这里通常不会直接使用它们。

在继续之前，不妨花一分钟回顾一下#link("multibody.html#double_pendulum")[推导双摆机械臂方程的例子]。

=== 18.2.1 运动学参数与标定

我们可以把多体方程中的参数再次分为运动学参数和动力学参数。运动学参数（如连杆长度）描述了运动学树中从一个关节到另一个关节的坐标变换。当然可以编写优化程序来标定这些参数；例如在 \[226\] 的第 11 章中可以找到相当详尽的讨论。不过我个人的看法是：如果你对连杆长度的估计都不准确，那么在投入非线性优化之前，恐怕更应该先去买一把卷尺。

一个显著的例外是关于关节偏移的标定。这个问题在实践中可能相当麻烦。关节传感器可能会打滑，有些机器人甚至使用相对式旋转编码器，只能依靠每次上电时把关节驱动到某个已知的硬限位处来获取偏移量。我曾经参与过一个相当先进的机器人项目，它有一套非常繁琐且痛苦的动力学标定流程：需要在关节上额外安装辅助硬件以确保关节处于已知位置，然后再运行一段脚本。昂贵和/或不可靠的标定流程会给任何机器人项目泼冷水。

#ubox("例", [带标定误差的体操机器人（Acrobot）平衡])[
微小的运动学标定误差，在稳定像体操机器人（Acrobot）这样的系统时，可能导致很大的稳态误差。我在这里准备了一个简单的笔记本来展示这种效应：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/sysid.ipynb")[在 Colab 中打开笔记本]

#utodo[绘制稳态误差随偏移误差变化的曲线图。]

我们来自鲁棒控制/随机控制的工具非常适合辨识（以及界定/最小化）这些敏感性，至少对于我们在 LQR 中使用的线性化模型是如此。
]

从数据中估计关节偏移的一般做法，是把关节偏移作为参数写入方程，例如对于#link("multibody.html#double_pendulum")[双摆]，我们可以把正向运动学写成：

#ueq($ upright(bold(p))_1 = l_1 mat(delim: "[", sin \( theta_1 + macron(theta)_1 \); - cos \( theta_1 + macron(theta)_1 \)) \, quad upright(bold(p))_2 = upright(bold(p))_1 + l_2 mat(delim: "[", sin \( theta_1 + macron(theta)_1 + theta_2 + macron(theta)_2 \); - cos \( theta_1 + macron(theta)_1 + theta_2 + macron(theta)_2 \)) . $)

我们尝试获取末端执行器位置的独立测量值（例如来自动作捕捉、机器人搭载的相机，或某种机械标定装置），以及与之对应的关节测量值，从而得到形如 $chevron.l upright(bold(p))_2 \, theta_1 \, theta_2 chevron.r$ 的数据点。然后我们可以求解一个小型非线性优化问题来估计关节偏移，以最小化最小二乘残差。

如果无法获得运动学的独立测量值，也可以借助三角恒等式（例如 $s_(theta + macron(theta)) = s_theta c_(macron(theta)) + c_theta s_(macron(theta)) \,$）将偏移量与动力学参数一起估计，然后把 $s_(macron(theta)) \, c_(macron(theta))$ 项（分别地）纳入我们下文讨论的“集总参数”中。

=== 18.2.2 估计惯性参数（以及摩擦）

现在我们来考虑如何估计多体系统的惯性参数。我们一直把操作方程写成如下形式：

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) + upright("friction, etc.") $, "(18.2)")

该方程中的每一项都可能依赖于我们想要估计的参数 $bold(alpha)$。但参数是以一种特定的结构化方式进入多体方程的：#emph[#strong[逆]动力学方程对惯性参数是仿射的] \[227\]。值得注意的是，正动力学（求解 $dot.double(upright(bold(q)))$）涉及一个 $upright(bold(M))^(- 1) \( q \)$；这些动力学对参数#emph[并非]仿射的。那些把多体动力学当作 $upright(bold(x)) \[ n + 1 \] = f \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)$ 来处理的通用系统辨识方法，将无法直接利用这一凸性。

为了继续采用逆动力学表述，我们先为惯量选取一种参数化方式。\[228\] 表明，对于某个特定刚体 $B$，惯性项的自然参数化形式是#emph[密度加权矩矩阵]：

#ueq($ m_B & = & integral.triple_(V_B) rho \( upright(bold(x)) \) d V in bb(R)\
upright(bold(h))_B & = & integral.triple_(V_B) upright(bold(x)) rho \( upright(bold(x)) \) d V in bb(R)^3\
upright(bold(Sigma))_B & = & integral.triple_(V_B) upright(bold(x)) upright(bold(x))^T rho \( upright(bold(x)) \) d V in S_3 \, $)

其中 $V_B$ 是刚体 $B$ 中几何体的体积，积分符号表示三维体积分，$S_3$ 是 3x3（实）对称矩阵群。$m_B$ 是刚体的总质量，$upright(bold(h))_B$ 就是质量乘以质心位置，而 $upright(bold(Sigma))_B$ 与更标准的惯量矩阵形式密切相关。当使用 $x$ 的积分在体坐标系 $B$ 中表示时，我们可以提取出 $zws^B upright(bold(p))^(B_(c o m)) = 1 / m upright(bold(h))_B$ 和 $upright(bold(I))^(B \/ B o) = "tr" \( upright(bold(Sigma))_B \) bb(I)_(3 times 3) - upright(bold(Sigma))_B .$。由于 $upright(bold(Sigma))_B$ 是对称的，我们可以用 10 个实数来概括刚体 $B$ 的全部惯性参数：

#ueq($ bold(alpha)_B = mat(delim: "[", m_B \, upright(bold(h))_B^T \, upright(v e c)_(upright(s y m)) \( upright(bold(Sigma))_B \)) in bb(R)^10 \, $)

其中 $upright(v e c)_(upright(s y m))$ 把 3x3 对称矩阵的 6 个上三角元素变成一个向量。自然地，如果我们希望同时估计多个刚体的参数，可以把它们组合成一个单一的参数向量 $bold(alpha) .$

值得注意的是，逆动力学对这些参数是仿射的。这意味着上面的机械臂方程可以改写成如下形式

#ueqno($ upright(bold(W)) \( upright(bold(q))_n \, dot(upright(bold(q)))_n \, dot.double(upright(bold(q)))_n \, upright(bold(u))_n \) bold(alpha)_B + upright(bold(w))_0 \( upright(bold(q))_n \, dot(upright(bold(q)))_n \, dot.double(upright(bold(q)))_n \, upright(bold(u))_n \) = 0 . $, "(18.3)")

我们有时把在所有时间采样点上求值并垂直堆叠这些方程所得到的 $upright(bold(W))$（即 $n$）称为“数据矩阵”。给定位置的数据轨迹 $upright(bold(q))_n \,$ 和力矩测量值 $upright(bold(u))_n \,$，我们可以通过（非因果的）滤波来估计 $dot(upright(bold(q)))_n$ 和 $dot.double(upright(bold(q)))_n$。然后我们就可以用最小二乘估计来估计这些参数。这样，我们就能充分利用线性估计领域的所有强有力结论及其各种变体。例如，我们可以加入正则化项（比如使估计值接近某个初始猜测），并且可以利用递归最小二乘写出高效的递归估计器，实现参数的最优在线估计。我最喜欢的递归最小二乘算法使用增量 QR 分解\[229\]。

并非所有 $alpha_B$ 的取值都对应物理上合理的惯量。例如，我们知道 $m_B$ 必须为正。惯性矩阵本身也存在约束。\[228\] 证明了这些约束恰好可以转写为“伪惯量”的正定性：

#ueq($ upright(bold(J)) \( bold(alpha)_B \) := mat(delim: "[", upright(bold(Sigma))_B, upright(bold(h))_B; upright(bold(h))_B^T, m_B) succ 0 . $)

如果我们已知待估计物体的几何形状 $B$，那么我们还可以选择性地对这些参数写出额外的凸约束。例如，我们知道质心必须位于几何形状的凸包内部：

#ueq($ zws^B upright(bold(p))^(B_(c o m)) in upright(c o n v) \( V_B \) arrow.r.double upright(bold(h))_B in m_B thin upright(c o n v) \( V_B \) . $)

凸集的这种非负缩放仍然是一个凸集（称为该集合的“透视”）。\[228\] 还基于包含已知几何形状的最小体积 Loewner-John 椭球等，给出了关于二阶矩矩阵的凸约束。

这些额外约束重要吗？在数据量趋于无穷的极限情况下，人们或许希望最小二乘估计器在没有这些约束的情况下也能得到正确的参数值。但有两个因素会破坏这一理想。首先，我们常常需要在数据量相对较少的情形下工作。其次，必须认识到#emph[并非所有惯性参数都是可辨识的。]例如，设想一个固定在桌面上的机械臂，其第一个连杆是绕 $z$ 轴的转动。那么无论从这台机器人获取多少数据，都无法得到关于第一个连杆绕 $x$ 轴和 $y$ 轴的转动惯量的任何信息。天真地把这些参数纳入估计问题，不仅可能导致对不可辨识参数的估计很差，甚至会使惯性参数的物理有效性约束形同虚设。

#utodo[不可辨识参数使物理有效性约束形同虚设的例子。]

处理不可辨识参数有两种通用方法。第一种是把它们从优化中排除。已有许多算法可以符号化地提取可辨识参数，但更常见（而且效果可能同样好）的做法是：对一个足够丰富的数据矩阵 $W$ 求零空间，从而找出不可辨识参数，例如利用 QR 分解得到的 $upright(bold(R))_1 alpha_l$：

#ueq($ upright(bold(W)) = mat(delim: "[", upright(bold(Q))_1, upright(bold(Q))_2) mat(delim: "[", upright(bold(R))_1; 0) \, quad arrow.r.double quad upright(bold(W)) bold(alpha)_B = upright(bold(Q))_1 \( upright(bold(R))_1 bold(alpha)_B \) = upright(bold(Q))_1 macron(bold(alpha))_B \, $)

其中 $macron(bold(alpha))_B$ 是可辨识参数。要实现物理有效性约束，我们需要对不可辨识参数进行估计。另一种做法是直接在完整参数上构建优化问题，并添加一个正则化项，它（理想情况下）在主目标函数的零空间内起作用，把不可辨识参数拉向某个先验估计。\[230\] 对这种方法给出了详尽的论述，并提出了一种几何一致的正则项的凸表述，他们称之为#emph[熵散度]（entropic divergence）。

#utodo[我给 Pat Wensing 发了这样一条消息：“我觉得把正则项与带约束的优化形式结合起来存在一些微妙之处。如果你已经讨论过这一点而我漏看了，请见谅！对正则项的直观期望大致是：它在主要目标函数的零空间中起作用，以处理那些不可辨识的参数。但约束的存在让这个故事变得复杂了不少，不是吗？比如，有什么能阻止优化过程通过只付出正则项的微小代价，就使三角不等式在不可辨识参数上几乎形同虚设呢？”]

最小二乘逆动力学形式还允许同时拟合若干其他以线性方式进入方程的相关动力学参数。这些参数包括折算惯量（作为对角矩阵乘以 $dot.double(upright(bold(q)))$）、关节摩擦（作为常数力矩乘以 $dot(upright(bold(q)))$ 的符号），以及阻尼（作为 $dot(upright(bold(q)))$ 的线性倍数）。

请允许我提一个关于数值缩放的微妙问题。最小二乘逆动力学形式（18.3）中的所有方程都具有力矩的量纲。但机械臂基座连杆上使用的力矩在数值上可能远大于较远端关节所对应的力矩。\[230\] 通过先求解一次无约束最小二乘问题，再将该解的误差协方差纳入带约束最小二乘优化的目标函数来解决这个问题。这使得最小二乘目标函数具有坐标无关性。

#ubox("例", [Kuka iiwa 的惯性参数辨识])[

]

在凸（半正定）约束下求解这里所述的最小二乘优化，需要求解小规模的半正定规划（SDP）。已有一些很好的工作提出了能将问题转化为无约束、光滑但非凸的优化问题的参数化方法，这类问题可以用例如梯度下降法求解 \[231\]。在某些情况下，仍然可以保证所有局部极小值都是全局极小值。但根据我与相关作者交流的印象，半正定规划形式的数值表现可能明显更好，因此在有 SDP 求解器可用时应优先采用。

=== 18.2.3 通过集总参数同时进行运动学与惯性辨识。

尽管强烈建议将运动学参数估计与惯性参数估计分开进行，但在必要时进行一定程度的联合估计也是可行的。我们知道，逆动力学对惯性参数是仿射的。而事实证明，它还可以写成对“集总参数”仿射------即不依赖于数据的惯性与运动学参数的非线性组合。我认为通过几个简单的例子来解释这一点是最好的方式。

#ubox("例", [单摆的集总参数])[
我们如今已熟悉的单摆运动方程为

#ueq($ m l^2 dot.double(theta) + b dot(theta) + m g l sin theta = tau . $)

对于参数估计，我们将其分解为

#ueq($ mat(delim: "[", dot.double(theta), dot(theta), sin theta) mat(delim: "[", m l^2; b; m g l) - tau = 0 . $)

项 $m l^2$、$b$ 和 $m g l$ 共同构成了“集总参数”。
]

值得花一点时间来思考这个分解。首先，它确实代表了关于多体方程的一个 somewhat 特殊的论断：非线性只以某种特定的方式进入方程。例如，如果方程中出现了形如 $sin \( m theta \)$ 的项，那么我将#emph[无法]得到一个把 $m$ 与 $theta$ 分开的仿射分解。幸运的是，在我们的机械系统中这种情况并不会发生 \[226\]。再次强调，这一结构是我们这里所写的#emph[逆动力学]所特有的。如果你写出的是正动力学------为了求解 $dot.double(upright(bold(q)))$ 而乘以 $upright(bold(M))^(- 1)$------那么你将再次破坏这一仿射结构。

#ubox("例", [Drake 中的多体参数])[
很少有机器人仿真器能让你访问动力学的参数。在 Drake 中，我们把多体系统的所有参数显式地声明在一个单独的数据结构中以便使用，并且可以利用 Drake 的符号引擎来提取和操作关于这些变量的方程。

作为一个简单的例子，我从 URDF 加载了小车-摆系统模型，创建了一个符号版本的 `MultibodyPlant`，并用感兴趣的量的符号变量填充了 `Context`。然后我就可以计算（逆）动力学，从而得到我的方程。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/sysid.ipynb")[在 Colab 中打开笔记本]

输出如下：

```
Symbolic dynamics:
(0.10000000000000001 * v(0) - u(0) + (pow(v(1), 2) * mp * l * sin(q(1))) + (vd(0) * mc) + (vd(0) * mp) - (vd(1) * mp * l * cos(q(1))))
(0.10000000000000001 * v(1) - (vd(0) * mp * l * cos(q(1))) + (vd(1) * mp * pow(l, 2)) + 9.8100000000000005 * (mp * l * sin(q(1))))
        
```

不妨将它们与我们手工推导的#link("acrobot.html#cart_pole")[小车-摆方程]进行比较。

Drake 提供了一个方法 #link("https://drake.mit.edu/doxygen_cxx/namespacedrake_1_1symbolic.html#ae8c85e424b3109ed84a5bb309238bc3c")[`DecomposeLumpedParameters`]，它可以将该表达式分解为上述的仿射表达式。对于这个小车-摆的例子，它提取出的集总参数为 $\[ m_c + m_p \, m_p l \, m_p l^2 \] .$
]

集总参数分解的存在性表明，以力矩坐标为误差坐标的集总参数估计的#emph[方程误差]，同样可以用最小二乘来求解。重要的是，由于我们把它化成了最小二乘问题，我们也能理解它在什么时候会#emph[不奏效]。再次强调，并非所有集总参数都是可辨识的，因此我们通常需要第二步来处理可辨识的集总参数，或者添加一个正则化项。

#ubox("例", [小车-摆的参数估计])[
从上面的 URDF 文件中提取出集总参数之后，我们现在可以将其付诸实践。我把这个例子保持得很简单：我让小车-摆运行几秒钟的仿真，输入只是简单的正弦波轨迹，然后构造数据矩阵并执行最小二乘拟合。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/sysid.ipynb")[在 Colab 中打开笔记本]

输出如下所示：

```
Estimated Lumped Parameters:
(mc + mp).  URDF: 11.0,  Estimated: 10.905425349337081
(mp * l).  URDF: 0.5,  Estimated: 0.5945797067753813
(mp * pow(l, 2)).  URDF: 0.25,  Estimated: 0.302915745122919
```

注意，只要用更多的数据（或更精心挑选的数据），我们本可以轻松让拟合更精确。
]

我们应该满足于只估计（可辨识的）集总参数吗？我们追求的不正是那些真正的原始参数吗？数据矩阵的线性代数分解（假设我们将其应用于足够丰富的数据集）实际上向我们揭示了系统动力学中某种根本性的东西。与其为无法准确估计某些参数而感到失望，我们不如欣然接受：#emph[对于我们将要做的任何关于方程的动力学推理（仿真、验证、控制设计等），我们并不需要估计那些参数]。可辨识的集总参数恰恰是我们所需要的集总参数子集。

=== 18.2.4 用能量而非逆动力学进行辨识。

除了利用线性代数工具之外，还有许多其他改进基本方法的做法，它们利用了我们对力学的理解。一个重要的例子是参数估计的“能量表述”\[232\]。

我们已经看到，在力矩空间（逆动力学）中评估方程误差很可能优于在状态空间（正动力学）中评估，因为这样可以避免对质量矩阵求逆，并保持对集总参数的线性关系。系统的总能量（动能 + 势能）对集总参数同样是仿射的。我们可以利用如下关系

#ueq($ dot(E) \( upright(bold(q)) \, dot(upright(bold(q))) \, dot.double(upright(bold(q))) \) = dot(upright(bold(q)))^T \( upright(bold(B)) upright(bold(u)) + upright(" friction,...") \) . $)

为什么我们可能更愿意在能量坐标下工作，而不是在力矩坐标下？差异在具体的数值计算中显而易见。在力矩表述中，我们不得不直接使用 $dot.double(upright(bold(q)))$。传统观点认为，关节传感器能够可靠地报告关节的位置和速度，但关节加速度------通常需要通过数值#emph[两次]微分得到------往往噪声要大得多。在某些情况下，对系统的总能量而不是对各个关节施加有限差分，在数值上可能更好 #super[†]。（注：#super[†] 有时这些方法被写成对功率输入的数值积分，而不是对总能量的微分，但两者的数值计算应当没有区别。）\[233\] 对各种滤波表述进行了研究，\[232\] 由此给出的结论是能量表述在数值上往往更优。这一区别在在线参数估计中可能更为重要，因为那里的滤波器必须是因果的；而离线参数估计则可以使用非因果滤波器。

=== 18.2.5 带线性函数逼近器的残差物理模型

“残差物理”这一术语近来相当流行（例如 \[234\]），因为人们正在寻找把深度神经网络的建模能力与我们力学领域最好的工具相结合的方法。但实际上这个想法由来已久，而且有一类天然的残差模型可以非常自然地融入我们基于最小二乘的集总参数估计中。具体来说，我们可以考虑如下形式的模型：

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = bold(tau)_g \( upright(bold(q)) \) + bold(alpha)_r bold(Phi) \( upright(bold(q)) \, dot(upright(bold(q))) \) + upright(bold(B)) upright(bold(u)) + upright("friction, etc.") \, $, "(18.4)")

其中 $bold(alpha)_r$ 是残差的附加参数，$bold(Phi)$ 是一组（固定的）非线性基函数。我们希望这些残差模型能够捕捉动力学中那些可预测、但未包含在原始参数模型中的“杂散项”。非线性摩擦和气动阻力是常被引用的例子。

在机械臂方程中使用这些基函数 $bold(Phi) \( upright(bold(q)) \, dot(upright(bold(q))) \)$ 时，常见的选择包括径向基函数\[235\]或小波 \[236\]。虽然让基函数依赖于 $dot.double(upright(bold(q)))$ 或 $upright(bold(u))$ 对参数估计来说完全没有问题，但我们往往把它们限制在 $upright(bold(q))$ 和 $dot(upright(bold(q)))$ 上，以保持机械臂方程的其他一些良好性质（例如控制仿射性）。

由于最小二乘估计已经相当成熟，我们也可以利用最小二乘来有效地确定一组能够很好地描述系统动力学的基函数子集。例如，在 \[237\] 中，我们对大量受物理启发的基函数应用了最小二乘，以便对栖停过程中的失速后空气动力学做出更好的常微分方程（ODE）近似，并最终只保留了最能描述数据的少数几个基函数，而舍弃了其余全部。如今，我们可以应用 \[LASSO\]（https:\/\/en.wikipedia.org/wiki/Lasso\_(statistics）这类算法进行带 $ell_1$ 正则化的最小二乘回归，或者像 \[238\] 那样采用基于顺序阈值最小二乘的替代方法。

=== 18.2.6 作为轨迹优化的实验设计

关于参数估计算法能够恢复真实可辨识集总参数的任何论断，都有一个关键假设：数据集足够丰富，即轨迹是“参数激励的”。基本上，我们需要假设轨迹产生的运动使得数据矩阵 $upright(bold(W))$ 包含所有可辨识集总参数的信息。得益于我们的线性参数化，我们可以通过对 $upright(bold(W))$ 进行数值线性代数运算来评估这一点。

此外，如果我们有机会改变机器人在采集参数估计数据时所执行的轨迹，那么我们就可以设计能够最大程度激励参数的轨迹，从而得到数值条件良好的最小二乘问题。一个自然的选择是最小化数据矩阵 $upright(bold(W))$ 的#link("https://en.wikipedia.org/wiki/Condition_number")[条件数]。矩阵的条件数是最大奇异值与最小奇异值之比 $frac(sigma_(m a x) \( upright(bold(W)) \), sigma_(m i n) \( upright(bold(W)) \))$。根据定义，条件数总是大于一，其值越小，条件越好。数据矩阵的条件数是沿整条轨迹采集的数据的非线性函数，但它仍然可以在非线性轨迹优化中得到优化（\[226\]，§ 12.3.4）。

=== 18.2.7 在线估计与自适应控制

自适应控制是一个庞大而丰富的文献领域；已有许多著作专门论述这一主题（例如 \[239\]）。请允许我在此对该文献做一些简要的引述。

到目前为止，我主要把参数估计当作一种离线过程来讨论，但自适应控制的一个重要方法是在控制器执行的同时对参数进行在线估计。由于我们的估计目标函数对（集总）参数是线性的，这通常就归结为递归最小二乘估计。为了恰当地分析这样的系统，我们可以把系统看作具有一个增广状态空间 $macron(upright(bold(x))) = mat(delim: "[", upright(bold(x)); bold(alpha)) \,$，并联合研究状态与参数演化的闭环动力学。机器人机械臂自适应控制领域一些最强的结果仅限于全驱动机械臂，但例如 \[240\] 给出了一个很好的例子，利用我们在这些讲义中一直在发展的许多工具来分析欠驱动系统的自适应控制器。

正如我所说，自适应控制是一个内容丰富的领域。然而，该领域最大的启示之一是：要完成一项任务，可能并不需要收敛到真实的（集总）参数。自适应控制的许多经典结果对任务执行给出了保证，但明确地#emph[不]要求/保证参数收敛。

=== 18.2.8 含接触的系统辨识

我们能否把这些同样的技术应用于例如与环境建立和断开接触的行走机器人？

这个问题确实有一个可以立即解决的版本：如果我们已知接触雅可比矩阵，并且能够测量接触力，那么就可以把这些项直接加入机械臂方程，继续对集总参数进行最小二乘估计，甚至可以包括摩擦参数。

也可以研究接触力未被直接测量的情形。例如，\[241\] 研究了一个极端情形：在有无显式接触力测量两种条件下，被动物体惯性参数的可辨识性。

#utodo[把这部分再充实一些……（也许可以移到混合系统系统辨识小节？）]

== 18.3 （时域）线性动力学系统的辨识

如果说多体参数估计构成了系统辨识领域既有工作中第一个相关支柱，那么线性系统的辨识就构成了第二个。自该领域建立以来，线性模型一直是系统辨识研究的主要焦点，而就在最近几年，随着机器学习的新成果带来了新的界和收敛性结果（尤其是在有限样本情形下，例如 \[242, 243, 244, 245\]），线性模型又重新受到关注。

线性系统辨识文献中有相当大一部分（例如 \[246\]）专注于在频域中辨识线性模型。诚然，传递函数实现能提供重要的洞见，并避免一些我们在状态空间实现中需要应对的缺陷。不过，本章我将把注意力集中在线性动力学系统的时域描述上；这里的一些经验更容易推广到非线性动力学（此外，遗憾的是，这些讲义还没有为频域技术打下基础）。

=== 18.3.1 从状态观测出发

让我们从简单的情形开始：利用状态的直接（可能带噪声的）测量来拟合线性模型。用#emph[方程误差]目标函数将离散时间模型 $upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] + upright(bold(w)) \[ n \]$ 拟合到采样数据 $\( upright(bold(u))_n \, upright(bold(x))_n = upright(bold(x)) \[ n \] + upright(bold(v)) \[ n \] \)$，不过是又一个#emph[线性]最小二乘问题。通常，我们会构造一些数据矩阵，并把最小二乘问题写成：

#ueq($ upright(bold(X))' approx mat(delim: "[", upright(bold(A)), upright(bold(B))) mat(delim: "[", upright(bold(X)); upright(bold(U))) \, #h(2em) upright("where")\
upright(bold(X)) = mat(delim: "[", divides, divides, , divides; upright(bold(x))_0, upright(bold(x))_1, dots.h.c, upright(bold(x))_(N - 2); divides, divides, , divides) \, quad upright(bold(X))' = mat(delim: "[", divides, divides, , divides; upright(bold(x))_1, upright(bold(x))_2, dots.h.c, upright(bold(x))_(N - 1); divides, divides, , divides) \, quad upright(bold(U)) = mat(delim: "[", divides, divides, , divides; upright(bold(u))_0, upright(bold(u))_1, dots.h.c, upright(bold(u))_(N - 2); divides, divides, , divides) . $)

凭借线性最小二乘的优点，该估计量对于不相关的过程噪声和/或测量噪声 $upright(bold(w)) \[ n \]$ 与 $upright(bold(v)) \[ n \]$ 是无偏的。

#ubox("例", [基于辨识模型的小车-摆平衡])[
我提供了一个笔记本，通过一系列步骤演示线性辨识的实际应用可能是什么样子。首先，我设计了一个 LQR 平衡控制器，但使用的是#emph[错误的]小车-摆参数（我改动了质量等）。这个 LQR 控制器足以让小车-摆不倒下，但并不能很好地收敛到直立状态。我想问的问题是：能否利用这个实验产生的数据，在不动点附近辨识出一个更好的线性模型，从而改进我的 LQR 控制器？

有趣的是，简单的答案是“不行”。如果你只收集运行该控制器时的输入和状态数据，就会发现我们上面构造的最小二乘问题是秩亏的。估计出的 $upright(bold(A))$ 和 $upright(bold(B))$ 矩阵（记作 $hat(upright(bold(A)))$ 和 $hat(upright(bold(B)))$）能够描述这些数据，却无法揭示真实的线性化。而如果你基于这些估计来设计控制器，结果一定会让你失望！

#utodo[插入一些图？]

幸运的是，通过检查最小二乘解的秩，我们本可以提前发现这个问题。生成更多的样本并不能解决这个问题。相反，为了得到更丰富的数据集，我在输入中加入了一个小的附加信号：$u \( t \) = pi_(l q r) \( upright(bold(x)) \( t \) \) + 0.1 sin \( t \) .$ 这一小改动带来了截然不同的效果。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/sysid.ipynb")[在 Colab 中打开笔记本]

希望你能动手试试这些代码。估计的基本算法简单得出奇，但要真正让它跑起来，还有许多细节需要处理到位。
]

==== 18.3.1.1 基于模型的迭代学习控制（ILC）

#utodo[沿轨迹的局部时变线性模型 + iLQR。Bregman ADMM]

#ubox("例", [水动力小车-摆])[
我最喜欢的基于模型的迭代学习控制（ILC）例子之一，是一系列探索“水动力小车-摆”系统动力学的实验。可以把它想象成经典小车-摆系统与战斗机的结合体（不过可能更接近小车-摆一些）！

在这里，我们把摆杆换成了翼型（水翼），将整个系统侧放，并投入水洞中。任务不再是克服重力完成摆起并平衡摆杆，而是在水动力作用下平衡处于不稳定构型的水翼。这些水动力来自非定常的流固相互作用；与经典小车-摆系统不同，这一次我们没有一个易于处理的参数化常微分方程（ODE）模型。这正是系统辨识与迭代学习控制的绝佳用武之地。

#ufig-box([#grid(columns: (1fr, 1fr, 1fr), column-gutter: 1em, [#image("data/hydro_cartpole_downright.png", width: 100%)], [#image("data/hydro_cartpole_dynamic.png", width: 100%)], [#image("data/hydro_cartpole_upright.png", width: 100%)])], caption: none)

在一系列实验中，我们首先尝试使用基于近似模型（采用#link("trajopt.html#perching")[平板理论]）推导的 LQR 控制器来镇定该系统。这个控制器表现不佳，但刚好足以在不稳定不动点附近采集到相关数据。随后我们拟合了一个线性模型，用该模型重新计算 LQR 控制器，性能得到了显著提升。

为了研究更激进的动作，我们考虑让小车的期望位置发生快速阶跃变化（就像战斗机快速改变高度）。仅使用时不变的 LQR 平衡控制器并平移设定点，我们自然观察到了非常缓慢的阶跃响应。对用于平衡控制的时不变线性模型进行轨迹优化，效果可以好得多。而我们通过在该轨迹附近迭代拟合时变线性模型并执行基于模型的迭代学习控制（ILC），取得了相当更好的性能。

#ufig-box([#image("data/hydro_cartpole_step_comparison.png", width: 60%)], caption: none)

这些实验非常精妙且极具观赏性。他们在此基础上进一步研究了利用对来流的实时感知来镇定来自涡旋扰动的影响。如果你对此有任何兴趣，我建议你阅读 John Roberts 的博士论文\[247\]，甚至可以看看#link("https://www.youtube.com/watch?v=8ISAIRIRiSs")[他论文答辩的视频]。

#utodo[考虑在这里加一两个视频？John 刚在 dropbox 上把他的学位论文幻灯片分享给我，我在 movies/RobotLocomotion/WaterTunnel 里找到了一些原始视频。不过这些视频有很大的黑边，确实需要做一些清理。]
]

#utodo[LQG 模型在接触情况下（局部）有多合理？]

==== 18.3.1.2 利用主导特征模态进行压缩

#utodo[与体操机器人（Acrobot）一章的模态分析建立联系？]

对于高维的状态或输入向量，可以使用奇异值分解（SVD），利用 $upright(bold(A))$ 的主导特征值（及相应的特征向量）来求解这个最小二乘问题 \[248\]，见第 7.2 节，即所谓的“动态模态分解”（Dynamic Mode Decomposition，DMD）。已有许多实证成功的案例表明，用少量主导模态就能对数据拟合得非常好（这在流体动力学之类的问题中尤其相关，因为状态向量 $upright(bold(x))$ 可能是整幅对应于流体流动的图像）。在 DMD 中，我们会用这些特征模态的坐标来表示线性动力学（这些坐标总可以投影回完整坐标）。

==== 18.3.1.3 非线性基函数下的线性动力学

这里可以考虑一个潜在有用的推广：辨识在某些（可能高维的）基向量 $phi.alt \( upright(bold(x)) \) .$ 所定义的坐标系中线性演化的动力学。特别地，我们可以考虑形如 $dot(bold(phi.alt)) = frac(partial bold(phi.alt), partial upright(bold(x))) dot(upright(bold(x))) = upright(bold(A)) bold(phi.alt) \( x \) .$ 的动力学。由于它与 Koopman 算子理论的联系（我们将在下文简要讨论），这种特定形式受到了大量关注。就我们的目的而言，还需要一个控制输入，因此可以考虑形如 $dot(bold(phi.alt)) = upright(bold(A)) bold(phi.alt) \( x \) + upright(bold(B)) upright(bold(u)) .$ 的形式。

#utodo[在这里用摆作为例子？]

再次得益于最小二乘的成熟性，采用这种方法时，可以列出许多可能的基函数，然后利用稀疏最小二乘和/或模态分解来有效地找出其中重要的子集。

注意，前面描述的多体参数估计并不是这个，尽管二者密切相关。针对机械臂方程的最小二乘集总参数估计所得到的动力学，在状态变量上仍然是#emph[非线性]的。

=== 18.3.2 从输入-输出数据出发（状态实现问题）

在更一般的形式中，我们希望估计形如下式的模型

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] + upright(bold(w)) \[ n \]\
upright(bold(y)) \[ n \] = upright(bold(C)) upright(bold(x)) \[ n \] + upright(bold(D)) upright(bold(u)) \[ n \] + upright(bold(v)) \[ n \] . $)

我们再次应用最小二乘估计，但这次将其与著名的 "Ho-Kalman" 算法（也称为 "特征系统实现"（ERA）算法）相结合 \[249\]。我个人最喜欢的该算法的介绍见 \[244\]。

#utodo[引用 VanOverschee96？]

首先，注意到

#ueq($ upright(bold(y)) \[ 0 \] = & upright(bold(C)) upright(bold(x)) \[ 0 \] + upright(bold(D)) upright(bold(u)) \[ 0 \] + upright(bold(v)) \[ 0 \] \,\
upright(bold(y)) \[ 1 \] = & upright(bold(C)) \( upright(bold(A)) upright(bold(x)) \[ 0 \] + upright(bold(B)) upright(bold(u)) \[ 0 \] + upright(bold(w)) \[ 0 \] \) + upright(bold(D)) upright(bold(u)) \[ 1 \] + upright(bold(v)) \[ 1 \] \,\
upright(bold(y)) \[ n \] = & upright(bold(C)) upright(bold(A))^n upright(bold(x)) \[ 0 \] + upright(bold(D)) upright(bold(u)) \[ n \] + upright(bold(v)) \[ n \] + sum_(k = 0)^(n - 1) upright(bold(C)) upright(bold(A))^(n - k - 1) \( upright(bold(B)) upright(bold(u)) \[ k \] + upright(bold(w)) \[ k \] \) . $)

出于辨识的目的，我们把 $upright(bold(y)) \[ n \]$ 写成最近 $N + 1$ 个输入的函数（当 $k gt.eq N$ 时）：

#ueq($ upright(bold(y)) \[ n \] = & mat(delim: "[", upright(bold(C)) upright(bold(A))^(N - 1) upright(bold(B)), upright(bold(C)) upright(bold(A))^(N - 2) upright(bold(B)), dots.h.c, upright(bold(C)) upright(bold(B)), upright(bold(D))) mat(delim: "[", upright(bold(u)) \[ n - N \]; upright(bold(u)) \[ n - N + 1 \]; dots.v; upright(bold(u)) \[ n \]) + upright(bold(delta)) \[ n \]\
= & upright(bold(G)) \[ n \] macron(upright(bold(u))) \[ n \] + upright(bold(delta)) \[ n \] $)

其中 $upright(bold(delta)) \[ n \]$ 捕获了来自初始条件、噪声以及（滑动）窗口之前的控制输入的其余项。$upright(bold(G)) \[ n \] = mat(delim: "[", upright(bold(C)) upright(bold(A))^(N - 1) upright(bold(B)), upright(bold(C)) upright(bold(A))^(N - 2) upright(bold(B)), dots.h.c, upright(bold(C)) upright(bold(B)), upright(bold(D))) \,$ 和 $macron(upright(bold(u))) \[ n \]$ 表示从时刻 $n - N$ 到 $n$ 的各 $upright(bold(u)) \[ n \]$ 拼接而成的矩阵。重要的是，我们有 $upright(bold(delta)) \[ n \]$ 与 $macron(upright(bold(u))) \[ n \]$ 不相关：$forall k > n$ 我们有 $E \[ upright(bold(u))_k upright(bold(delta))_n \] = 0 .$ 这有时被称为 Neyman 正交性，它意味着我们可以用简单的最小二乘来估计 $upright(bold(G))$ $hat(upright(bold(G))) = "argmin"_(upright(bold(G))) sum_(n gt.eq N) parallel upright(bold(y))_n - upright(bold(G)) macron(upright(bold(u)))_n parallel^2 .$ \[244\] 给出了估计误差的范数关于样本数量和噪声方差的界。

我们应该如何选取窗口大小 $N$？根据 Neyman 正交性，我们知道无论 $N gt.eq 0$ 如何选取，我们的估计都是无偏的。但如果 $N$ 选得太小，那么 $delta \[ n \]$ 这一项会很大，从而导致估计的方差可能很大。对于稳定系统，随着 $N$ 增大，$delta$ 各项会变小。在实践中，我们根据数据中的特征收敛时间来选取 $N$（大致取到脉冲响应变得足够小为止）。

如果你学过线性系统，$upright(bold(G))$ 看起来会很熟悉；它正是这个（多输入、多输出）矩阵脉冲响应，也称为 "Markov 参数"。事实上，估计出 $hat(upright(bold(G)))$ 甚至可能就足以用于控制设计了，因为它与部分可观测系统中基于扰动的反馈所使用的参数化密切相关 \[93, 250\]。但 Ho-Kalman 算法可以从 $hat(upright(bold(G))) \,$ 中提取出状态维度为 $dim \( upright(bold(x)) \) = n_x$ 的良好估计 $hat(upright(bold(A))) \, hat(upright(bold(B))) \, hat(upright(bold(C))) \, hat(upright(bold(D)))$，前提是真实系统是可观测且可控的、阶数至少为 $n_x$，并且我们在下面构造的数据矩阵足够丰富\[244\]。

需要认识到，许多系统矩阵 $upright(bold(A)) \, upright(bold(B)) \, upright(bold(C)) \,$ 都可以描述相同的输入-输出数据。特别地，对于任意可逆矩阵（即#link("https://en.wikipedia.org/wiki/Matrix_similarity")[相似变换]）$upright(bold(T))$，系统矩阵 $upright(bold(A)) \, upright(bold(B)) \, upright(bold(C))$ 与 $upright(bold(A))' \, upright(bold(B))' \, upright(bold(C))'$ 满足：

#ueq($ upright(bold(A))' = upright(bold(T))^(- 1) upright(bold(A)) upright(bold(T)) \, quad upright(bold(B))' = upright(bold(T))^(- 1) upright(bold(B)) \, quad upright(bold(C))' = upright(bold(C)) upright(bold(T)) \, $)

描述相同的输入输出行为。Ho-Kalman 算法返回的是一个#emph[平衡实现]。平衡实现是指我们实际上施加了一个相似变换 $upright(bold(T)) \,$，使得可控性 Gram 矩阵与可观测性 Gram 矩阵相等且为对角阵\[248\]，第 9 章，并且按对输入输出行为影响递减的顺序排列各状态。这种排序对于确定系统阶数以及模型降阶都很重要。

注意 $hat(upright(bold(D)))$ 是 $hat(upright(bold(G)))$ 中的最后一个块，因此可以轻易地提取出来。Ho-Kalman 算法告诉我们如何提取 $hat(upright(bold(A))) \, hat(upright(bold(B))) \, hat(upright(bold(C)))$，只需对适当构造的数据矩阵再做一次 SVD 即可（参见例如 \[244\]，§5.1，\[251\]，§10.5，或 \[248\]，§9.3）。

#utodo[使用卡尔曼滤波得到的状态，是否允许我使用有色输入激励？]

#ubox("例", [基于关键点的小车-摆 Ho-Kalman 辨识])[
让我们重复小车-摆的例子。但这一次，我们不再直接获得关节位置和速度的观测，而是考虑从渲染场景的相机图像中辨识动力学的问题------不过让我们谨慎地推进。

标准相机的输出是一幅 RGB 图像，由 3 x 宽 x 高个实数值组成。我们当然可以把这些值排成一列向量，将其作为输出/观测 $y \( t \)$。但我不推荐这样做。这个“像素空间”并不是一个理想的空间。例如，某一帧中某个像素可能恰好是小车的颜色，但小车位置发生微小变化后，该像素（不连续地）变成了背景的颜色。深度学习为我们提供了极好的新工具，可以把原始 RGB 图像变换到更好的“特征空间”，这些特征空间足够鲁棒、可以部署到真实系统上，同时能让我们的建模工作更加容易处理。我的研究组大量使用了“关键点网络”\[252\] 和自监督的“稠密对应”\[253, 254, 255\]，将 RGB 输出转换为更易于使用的形式。

#ufig-box([#image("data/shot_cartpole_balancing_keypoints.png", width: 78%)], caption: none)

有了这些工具，我们就可以合理地假设：我们拥有若干刚性固定在小车和摆杆上的“关键点”的二维位置观测。例如，摆杆上任一关键点 $K$ 的位置由#link("acrobot.html#cart_pole")[小车-摆运动学]给出：

#ueq($ zws^W upright(bold(p))^K = mat(delim: "[", x; 0) + mat(delim: "[", cos theta, - sin theta; sin theta, cos theta) zws^P upright(bold(p))^K \, $)

其中 $x$ 是小车的位置，$theta$ 是摆杆的角度。我采用了 #link("http://manipulation.csail.mit.edu/pick.html#monogram")[Monogram 记号]来表示 $zws^P upright(bold(p))^K$ 是摆杆坐标系 $P$ 中某一点 $A$ 的笛卡尔位置，而 $zws^W upright(bold(p))^K$ 是该点在相机/世界坐标系 $W$ 中的位置。虽然把 RGB 输出作为小车-摆位置的函数 $x$ 和 $theta$ 来做线性化大概不太合理，但对于小角度情形，通过对该方程进行线性化来近似关键点位置#emph[是]合理的。

你会在例中看到，我们相当漂亮地恢复出了脉冲响应。

#ufig-box([#image("data/keypoint_impulse_response.svg", width: 70%)], caption: none)

关键问题是：Ho-Kalman 能否发现我们熟悉且喜爱的小车-摆的 4 维状态向量？还是找到了别的东西？我们通常通过观察 Hankel 数据矩阵奇异值的大小来选择阶数。在这个无噪声的例子中，你可以清楚地看到 2 个状态就能描述大部分行为，而在 4 或 5 个状态之后收益递减：

#ufig-box([#image("data/keypoint_hankel_singular_values.svg", width: 70%)], caption: none)

作为习题，试着向生成数据的系统中加入过程噪声和/或测量噪声，看看它们会如何影响这一结果。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/sysid.ipynb")[在 Colab 中打开笔记本]
]

#utodo[从 Juang93 中辨识观测器/卡尔曼滤波马尔可夫参数（又称 OKID），Juang95 第 10.7 节、Brunton19、VanOverschee96 等文献中也有介绍。其灵感与 Simchowitz 和 Boczar 类似；如果高斯独立同分布假设成立，我们预期卡尔曼方法的收敛速率会比一般拟合更快。看起来在 https:\/\/www.dartmouth.edu/\~mqphan/sidhlights.html 上还有更多论文/教程。]

=== 18.3.3 加入稳定性约束

细节即将推出。例如可参见 \[256\]。

#utodo[可能参考：https:\/\/arxiv.org/abs/1204.0590]

=== 18.3.4 自回归模型

另一类重要的线性模型直接由近期输入和输出的历史来预测输出：

#ueq($ upright(bold(y)) \[ n + 1 \] = & upright(bold(A))_0 upright(bold(y)) \[ n \] + upright(bold(A))_1 upright(bold(y)) \[ n - 1 \] + . . . + upright(bold(A))_k upright(bold(y)) \[ n - k \]\
 & + upright(bold(B))_0 upright(bold(u)) \[ n \] + upright(bold(B))_1 upright(bold(u)) \[ n - 1 \] + . . . upright(bold(B))_k upright(bold(u)) \[ n - k \] $)

这就是所谓的“带外部输入的自回归模型（AutoRegressive models with eXogenous input，ARX）”。ARX 模型的系数可以利用线性最小二乘直接从输入-输出数据中拟合得到。

当然，我们可以把这些模型看作状态空间模型，即将有限历史 $upright(bold(y))$ 和 $upright(bold(u))$（但不包括 $upright(bold(u)) \[ n \]$）收集到状态向量中。但这未必是一种非常高效的表示；Ho-Kalman 算法或许能找到规模小得多的状态表示。这对于可能需要很长历史的部分可观测系统尤为重要，$k$。

#utodo[一个在 ARX 框架下效率低下的状态空间模型]

#ubox("例", [小车-摆关键点动力学的 ARX 模型])[

]

#utodo[小车-摆关键点例（再次）。使用最近两个关键点作为“状态”。但这并不是一个特别好的状态选择：不可控。]

#utodo[更一般地，用近期观测组成的滤波器组？]

=== 18.3.5 学习线性模型的统计分析

#utodo[定义合适的遗憾（regret）概念。Max 和 Adam 的 PWA 草稿引用了几篇关键论文及一份综述。]

== 18.4 有限（部分可观测）马尔可夫决策过程（PO）MDP 的辨识

还有一种我们能理解得很好的情形：当状态、动作和观测（以及时间）都是离散的时候。回想一下，在我们关于最优控制和#link("dp.html")[动态规划]讨论的最开始，我们曾利用图搜索和状态空间离散化，得到了价值迭代算法的一个特别优雅的版本。一般地，我们可以用条件概率来写出#emph[随机]动力学：

#ueq($ Pr \( s \[ n + 1 \] \| s \[ n \] \, a \[ n \] \) \, #h(2em) Pr \( o \[ n \] \| s \[ n \] \, a \[ n \] \) \, $)

其中我（再次）用 $s$ 表示离散状态，$a$ 表示离散动作，$o$ 表示离散观测。当一切都是离散的时，这些条件概率自然地用矩阵/张量来表示。我们将用张量 $T_(i j k) equiv Pr \( s \[ n + 1 \] = s_i \| s \[ n \] = s_j \, a \[ n \] = a_k \)$ 表示转移矩阵，用 $O_(i j k) equiv Pr \( o \[ n \] = o_i \| s \[ n \] = s_j \, a \[ n \] = a_k \)$ 表示观测矩阵。

#utodo[在动态规划一章中更好地引入转移矩阵，并统一记号（在动态规划一节中，我的 T 是转置的）。]

=== 18.4.1 从状态观测出发

类比我们关于线性动力系统的讨论，首先要理解的情形是我们可以直接获得状态和动作轨迹：$s \[ dot.op \] \, a \[ dot.op \]$。这对应于辨识一个马尔可夫链或马尔可夫决策过程（MDP）。转移矩阵可以直接从转移的统计信息中提取：

#ueq($ T_(i j k) = frac(upright("number of transitions to ") s_i upright(" from ") s_j \, a_k, upright("total number of transitions from ") s_j \, a_k) . $)

不出所料，要让这一估计渐近收敛到真实的转移概率，我们需要辨识（探索）动力学具有#link("https://en.wikipedia.org/wiki/Ergodicity")[遍历性]（即每个状态/动作对都被无限次访问）。

#utodo[这里也应当引用一些有限样本的结果。]

对于大型马尔可夫决策过程（MDP），类似于我们在线性动力系统中描述过的模态分解，我们也可以考虑转移矩阵的因子化表示。\[即将推出……\]

=== 18.4.2 辨识隐马尔可夫模型（HMM）

#utodo[在此处加入标准的 HMM 示意图？]

#utodo[Baum-Welch 算法]

#utodo[用于信念压缩的混合整数规划（MIP）表述]

== 18.5 神经网络模型

如果说多体参数估计、线性系统辨识和有限状态系统是系统辨识的前三根支柱，那么（至少如今）深度学习或许是最后一根主要支柱。我把这一节放在线性动力系统一节之后，并非巧合。神经网络是强大的工具，但要仔细地思考它们却可能有些困难。所幸我们会看到，线性动力系统中的许多基本经验与洞见在这里依然适用。特别是，我们可以遵循同样的递进路线：直接从状态观测中学习动力学函数，从输入输出数据中学习状态空间模型（使用循环网络），以及使用前馈网络基于输出历史学习输入输出（自回归）模型。

深度学习工具使我们能够相当可靠地调整神经网络以拟合训练数据。主要的挑战在于数据效率/泛化能力，以及如何基于这些描述极其复杂的模型实际设计规划器/控制器。

=== 18.5.1 生成训练数据

在拟合神经网络这类丰富的非线性模型时，一个极其有趣的问题是如何生成训练数据。你可能有一个大致的直觉：我们希望数据能对状态空间提供一定程度的“覆盖”；这对欠驱动系统尤其具有挑战性，因为动力学约束限制了我们的轨迹在状态空间中的分布。

在多体参数估计中，我们讨论过将数据矩阵的条件数作为实验设计的显式目标。这是使用#emph[线性]最小二乘优化做回归时的一种“奢侈”，它利用了我们从机械臂方程中获得的关于模型结构的专门知识。遗憾的是，在使用一般函数逼近器的非线性最小二乘这一更一般的情形中，我们没有类似的概念。这种方法同样适用于线性动力学系统的辨识。这里的挑战或许被认为不那么严重，因为对于无噪声情形下的线性模型，即使是由脉冲响应生成的数据也足以完成辨识。

这一主题近来在#emph[基于模型的强化学习]的背景下受到了相当多的关注（例如 \[257\]）。笼统地说，在理想情况下，我们希望用于系统辨识的训练数据能够与我们执行最优策略时将会遇到的数据分布相匹配。但在设计出控制器之前，我们无法知道这个分布，而（在我们当前的讨论中）设计控制器又需要我们拥有一个模型。这是一个经典的“鸡生蛋还是蛋生鸡”问题。在大多数情况下，这说明重要的是将系统辨识与控制设计交替进行，而不是那种更简单的做法------辨识一次然后永远使用该模型。

=== 18.5.2 基于状态观测

=== 18.5.3 由输入-输出数据得到的状态空间模型（递归网络）

=== 18.5.4 输入-输出（自回归）模型

你可能听说过一种叫做 Transformer 的神经网络模型（待补：cite attention is all you need）。网上有大量的资源可以帮助你#link("https://jalammar.github.io/illustrated-transformer/")[了解 Transformer]。它起源于自然语言处理（NLP）领域，并迅速取代了当时的递归神经网络模型------后者在处理很长的句子（轨迹）时一直很吃力。Transformer 通过切换回自回归式的模型来绕过这个问题，但它利用注意力机制把此前很长一段观测历史压缩成一个紧凑的表示。正是这一点使得如今像 chat-GPT 这样的大语言模型能够写出一整篇文章，并在文章很靠后的位置仍然正确地“记住”它在文章开头用过的名字和概念。

=== 18.5.5 基于粒子的模型

#utodo[Yunzhu 的论文等。]

=== 18.5.6 以对象为中心的模型

#utodo[组合式 NeRF 等]

=== 18.5.7 随机性建模

#utodo[用集成网络刻画不确定性。拉格朗日/哈密顿神经网络，Michael 的接触网络。]

=== 18.5.8 针对神经网络模型的控制设计

#utodo[强化学习、CMA / MPPI 等]

== 18.6 非线性系统辨识的其他方法

#utodo[MMT / Jack 的工作]

#utodo[沃尔泰拉级数]

#utodo[高斯过程]

#utodo[Koopman 算子]

#utodo[要不要把这部分移到其他章节？它既关乎控制，也关乎系统辨识？]

#utodo[建立与以下内容的联系：Perron-Frobenius 理论、占用测度、密度（有限 MDP 表示）。]

#utodo[世界模型？]

== 18.7 混合系统的辨识

#utodo[混合系统综述论文]

#utodo[决策树 / CART]

#utodo[通过随机化平滑处理 Max/Adam 分段仿射的遗憾]

== 18.8 任务相关模型

正如在引言中简要讨论的那样，系统辨识的标准目标是匹配动力学系统的输入输出行为。当然，如果我们能找到一个能够完美预测所有输出的模型，那么这个模型对于做出最优决策来说就足够了。但当我们由于数据有限和/或模型表达能力有限而无法做出完美预测时，对不同输出的预测所赋予的相对代价就变得重要起来。当观测来自相机时，这一点尤其重要------在大多数情况下，对场景中每个像素都进行精确预测，并不是试图利用相机完成特定任务的机器人的正确目标。

幸运的是，学习任务相关模型或“学习状态表示”的问题已经成为机器学习领域的宠儿。有许多聪明的人在思考这个问题，该领域在过去几年中也取得了长足的进展。在浩如烟海的论文中，我认为有几个真正核心的思想。

什么样的状态表示才适合控制？有两个决定性性质：1）它应当是可观测的；2）它应当足以做出最优决策。换言之，如果 $upright(bold(z)) \[ n \]$ 是动态控制器的状态（我们可以把它看作对所学状态表示的一个观测器），那么我们希望基于该状态的最优策略，与使用全部可用历史信息的最优策略采取相同的动作：

#ueq($ pi^(*) \( upright(bold(z)) \[ n \] \) approx macron(pi)^(*) \( upright(bold(y)) \[ n \] \, upright(bold(y)) \[ n - 1 \] \, upright(bold(y)) \[ n - 2 \] \, . . . \, upright(bold(u)) \[ n - 1 \] \, upright(bold(u)) \[ n - 2 \] \, . . . \) . $)

当然，#emph[#link("belief.html")[信念状态]]------按定义它是预测未来观测的充分统计量------具有这一性质。但更精简的表示也可能已经足够。因此，好的状态表示的第三个、稍微不那么站得住脚的性质是：我们希望它对于学习、表示和决策来说是易于处理的。

“足以做出最优控制决策”是一个困难的目标，因为它把表示学习/系统辨识问题与控制设计问题耦合在了一起。如果不去求解最优控制问题，我们怎么可能知道最优动作是什么？这正是模仿学习 \[254, 258\] 可能很有价值的原因之一------通过提供“最优”策略的示范，它把表示学习还原为经典的系统辨识，使我们能够专注于状态表示的问题，而不必同时求解控制设计。另一些工作如 \[259\] 则尝试在学习过程中就在学习到的表示上使用规划器，并采用一个损失函数，要求使用当前状态的策略所采取的动作与使用该表示、为优化未来多步而采取动作的规划器所采取的动作相匹配。

一个密切相关的想法是要求该表示足以预测最优价值函数（而不是最优动作）。当然，如果我们有一个模型以及一个与该模型一致的价值函数，那么这就足以做出最优决策了。但应当指出，在某些情况下，预测最优代价函数实际上比预测最优动作更难。想象一个处于网格世界中的智能体，它可以穿越两条走廊之一，并且已经得知左边的走廊总是比右边的奖励更多。要选择最优动作，并不需要预测沿左走廊前进所能获得的精确奖励数额。预测最优价值同样无法打破“先有鸡还是先有蛋”的问题（在拥有最优策略之前，你怎么可能知道最优价值？），但在表示或学习效率方面可能具有更微妙的优点。

有一个#emph[确实]能从根本上打破“先有鸡还是先有蛋”难题的方案，由 \[260\] 提出，称为“近似信息状态”（approximate information states，AIS）。这项工作的核心思想是：如果一个状态表示 $upright(bold(z)) \[ n \]$ 满足 1）足以预测单步奖励，且 2）足以预测 $upright(bold(z)) \[ n + 1 \]$，那么它就足以做出最优决策。这引出了他们#emph[近似]信息状态的概念，即一个近似达成上述两个目标的表示。他们基于单步奖励预测和下一状态预测的最坏情况误差，给出了所得策略次优性的一种界。在我的研究组里，我们一直在研究这一方法，试图理解它在两个我们能深入理解的情形中的含义：有限（表格型）马尔可夫决策过程 \[261\] 和线性高斯系统 \[262\]。特别地，\[261\] 给出了一种算法，可以针对一类 POMDP 将 AIS 条件求解到最优；它提供的证据表明，按 AIS 度量最优的表示不一定对复现最优动作是最优的，而且 AIS 给出的性能界可能非常松。

近似信息状态本身与此前通过所谓“互模拟度量”（bisimulation metrics）对 MDP 进行“状态聚合”的工作密切相关。其基本思想是：如果两个状态的未来结果不可区分，那么这两个状态就可以聚合为单一状态，从而缩减状态空间。关于精确互模拟的原始工作见 \[263\]，近似互模拟见 \[264\]，向 POMDP 的扩展见 \[265\]，使用神经网络的更现代的版本见 \[224\]。

有趣的是，DeepMind 关于 MuZero 的著名工作 \[266\] 综合运用了上述所有思想来学习与任务相关的状态表示：其状态的损失函数结合了预测动作、价值函数和单步奖励的损失。但我见过一些项目在机器人领域难以复现它的成功。

这一领域发展迅速；我会随着新结果的出现尽量更新本节，并很快给出一些完整的算例。

== 18.9 习题

#ubox("习题 1", [采用不同目标函数的线性系统辨识])[
考虑如下形式的离散时间线性系统

#ueq($ x \[ n + 1 \] = A x \[ n \] + B u \[ n \] $)

其中 $x \[ n \] in upright(bold(R))^p$ 和 $u \[ n \] in upright(bold(R))^q$ 是第 $n$ 步的状态和控制。系统矩阵 $A in upright(bold(R))^(p times p)$ 和 $B in upright(bold(R))^(p times q)$ 是模型中未知的参数，你的任务是根据给定的仿真轨迹来辨识这些参数。请使用#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/exercises/linear_sysid.ipynb")[这个 python 笔记本]中提供的轨迹仿真，实现以下问题的求解。

#enum(numbering: "(a)",
  [通过求解 $ min_(A \, B) sum_(n = 0)^(N - 1) lr(bar.v.double x \[ n + 1 \] - A x \[ n \] - B u \[ n \] bar.v.double)_2^2 . $ 来辨识模型参数],
  [通过求解 $ min_(A \, B) sum_(n = 0)^(N - 1) lr(bar.v.double x \[ n + 1 \] - A x \[ n \] - B u \[ n \] bar.v.double)_oo . $ 来辨识模型参数],
  [通过求解 $ min_(A \, B) sum_(n = 0)^(N - 1) lr(bar.v.double x \[ n + 1 \] - A x \[ n \] - B u \[ n \] bar.v.double)_1 . $ 来辨识模型参数]
)
]

#ubox("习题 2", [滑翔机着陆（Perching Glider）的系统辨识])[
在本习题中，我们将使用具有物理意义的基函数来拟合滑翔机着陆的非线性动力学。#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/sysid/exercises/glider_sysid.ipynb")[在这个 python 笔记本]中，你需要实现最小二乘拟合，并找出一组最能描述滑翔机动力学的基函数。请花时间通读笔记本并理解其中的代码，然后回答以下问题。为了方便起见，书面问题也会列在笔记本中。

#enum(numbering: "(a)",
  [完成笔记本中的编程部分。],
  [我们测试的所有基函数配置中，计算单个加速度最多只使用了 3 个基函数。如果将用于计算单个加速度的基函数数量增加到 4 个，最小二乘残差会下降。既然使用更多基函数可以得到更好的拟合效果，为什么我们要把自己限制在 3 个基函数呢？]
)
]

