// 第 3 章 体操机器人、小车-摆与四旋翼
#import "template.typ": *

#pagebreak(weak: true)

= 第 3 章 体操机器人、小车-摆与四旋翼

在欠驱动系统的控制研究中，有大量工作是在低维模型系统的框架下开展的。这些模型系统抓住了问题的本质，而没有引入更贴近实际的例子中常常涉及的全部复杂性。本章将重点讨论两个最著名、研究最充分的模型系统------体操机器人（Acrobot）和小车-摆（Cart-Pole）。在掌握一些工具之后，我们会看到它们可以直接应用于其他模型系统；我们还将给出若干使用四旋翼（Quadrotor）的例子。所有这些系统都是显而易见的欠驱动系统，其执行器数量少于自由度数量。

== 3.1 体操机器人

体操机器人是竖直平面内的平面双连杆机械臂（需要克服重力），其肘部装有执行器，但肩部没有执行器。该模型最早在 \[16\] 中得到了详细描述。其配套系统在肩部装有执行器、肘部没有执行器，称为双倒立摆（Pendubot）\[17\]。体操机器人之所以得名，是因为它类似于双杠上的体操运动员，后者主要通过腰部发力（而不是手腕发力）来控制自身运动。针对体操机器人研究最多的控制任务是摆动起立任务：系统必须利用肘部（或腰部）力矩使系统运动到竖直构型，然后保持平衡。

#ufig-box([#image("figures/acrobot.svg", width: 40%)], caption: [体操机器人（Acrobot）模型。])

体操机器人代表了欠驱动机器人所面临的主要挑战。为了使整个系统摆动起立并保持平衡，控制器必须分析并利用受驱动自由度与未驱动自由度之间依赖于状态的耦合关系。它也是一个重要系统，因为正如我们将看到的，它与最简单的行走机器人模型之一非常相似。

=== 3.1.1 运动方程

图 3.1 展示了我们分析中使用的模型参数。$theta_1$ 是肩关节角，$theta_2$ 是肘部（相对）关节角，我们将使用 $upright(bold(q)) = \[ theta_1 \, theta_2 \]^T$、$upright(bold(x)) = \[ upright(bold(q)) \, dot(upright(bold(q))) \]^T$。零构型下，两根连杆均竖直向下。转动惯量 $I_1 \, I_2$ 是相对于支点取的。任务是稳定不稳定的不动点 $upright(bold(x)) = \[ pi \, 0 \, 0 \, 0 \]^T$。

我们将使用拉格朗日方法推导体操机器人的运动方程。各连杆的质心位置 $upright(bold(p))_(c 1) \, upright(bold(p))_(c 2) \,$ 由运动学关系给出：

#ueqno($ upright(bold(p))_(c 1) = mat(delim: "[", l_(c 1) s_1; - l_(c 1) c_1) \, quad upright(bold(p))_(c 2) = mat(delim: "[", l_1 s_1 + l_(c 2) s_(1 + 2); - l_1 c_1 - l_(c 2) c_(1 + 2)) \, $, "(3.1)")

其中 $s_1$ 是 $sin \( theta_1 \)$ 的简写，$c_(1 + 2)$ 是 $cos \( theta_1 + theta_2 \)$ 的简写，依此类推。能量为：

#ueqno($ T = T_1 + T_2 \, quad T_1 = 1 / 2 I_1 dot(q)_1^2 $, "(3.2)")

#ueqno($ T_2 = 1 / 2 \( m_2 l_1^2 + I_2 + 2 m_2 l_1 l_(c 2) c_2 \) dot(q)_1^2 + 1 / 2 I_2 dot(q)_2^2 + \( I_2 + m_2 l_1 l_(c 2) c_2 \) dot(q)_1 dot(q)_2 $, "(3.3)")

#ueqno($ U = - m_1 g l_(c 1) c_1 - m_2 g \( l_1 c_1 + l_(c 2) c_(1 + 2) \) $, "(3.4)")

将这些量代入拉格朗日函数，得到运动方程：

#ueqno($ \( I_1 + I_2 + m_2 l_1^2 + 2 m_2 l_1 l_(c 2) c_2 \) dot.double(q)_1 + \( I_2 + m_2 l_1 l_(c 2) c_2 \) dot.double(q)_2 - 2 m_2 l_1 l_(c 2) s_2 dot(q)_1 dot(q)_2 $, "(3.5)")

#ueqno($ quad - m_2 l_1 l_(c 2) s_2 dot(q)_2^2 + m_1 g l_(c 1) s_1 + m_2 g \( l_1 s_1 + l_(c 2) s_(1 + 2) \) = 0 $, "(3.6)")

#ueqno($ \( I_2 + m_2 l_1 l_(c 2) c_2 \) dot.double(q)_1 + I_2 dot.double(q)_2 + m_2 l_1 l_(c 2) s_2 dot(q)_1^2 + m_2 g l_(c 2) s_(1 + 2) = tau $, "(3.7)")

写成标准的机械臂方程形式：

#ueq($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) \, $)

利用 $upright(bold(q)) = \[ theta_1 \, theta_2 \]^T$、$upright(bold(u)) = tau$，可得：

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) = mat(delim: "[", I_1 + I_2 + m_2 l_1^2 + 2 m_2 l_1 l_(c 2) c_2, I_2 + m_2 l_1 l_(c 2) c_2; I_2 + m_2 l_1 l_(c 2) c_2, I_2) \, $, "(3.8)")

#ueqno($ upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) = mat(delim: "[", - 2 m_2 l_1 l_(c 2) s_2 dot(q)_2, - m_2 l_1 l_(c 2) s_2 dot(q)_2; m_2 l_1 l_(c 2) s_2 dot(q)_1, 0) \, $, "(3.9)")

#ueqno($ bold(tau)_g \( upright(bold(q)) \) = mat(delim: "[", - m_1 g l_(c 1) s_1 - m_2 g \( l_1 s_1 + l_(c 2) s_(1 + 2) \); - m_2 g l_(c 2) s_(1 + 2)) \, quad upright(bold(B)) = mat(delim: "[", 0; 1) . $, "(3.10)")

#ubox("例", [体操机器人的动力学])[
你可以在 Drake 中试验体操机器人的动力学，例如使用

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/acrobot.ipynb")[在 Colab 中打开笔记本]
]

== 3.2 小车-摆系统

我们将在这里研究的另一个模型系统是小车-摆系统，其任务是仅通过对小车施加水平力，使一个单摆围绕其不稳定平衡点保持平衡。小车-摆的平衡控制被用于许多控制学入门课程，包括麻省理工学院的 6.003 课程，因为利用简单的线性控制技术（例如极点配置）即可实现。在本章中，我们将考虑完整的起摆与平衡控制问题，这需要采用完整的非线性控制处理方法。

#ufig-box([#image("figures/cartpole.svg", width: 50%)], caption: [小车-摆（Cart-Pole）系统。])

图中给出了我们对系统的参数化方式。$x$ 是小车的水平位置，$theta$ 是摆逆时针方向的角度（零角度对应竖直向下悬挂）。我们将使用 $upright(bold(q)) = \[ x \, theta \]^T$ 和 $upright(bold(x)) = \[ upright(bold(q)) \, dot(upright(bold(q))) \]^T$。任务是在 $upright(bold(x)) = \[ 0 \, pi \, 0 \, 0 \]^T .$ 处稳定这个不稳定不动点。

=== 3.2.1 运动方程

系统的运动学关系为

#ueqno($ upright(bold(x))_1 = mat(delim: "[", x; 0) \, quad upright(bold(x))_2 = mat(delim: "[", x + l sin theta; - l cos theta) . $, "(3.11)")

能量为

#ueqno($ T = 1 / 2 \( m_c + m_p \) dot(x)^2 + m_p dot(x) dot(theta) l cos theta + 1 / 2 m_p l^2 dot(theta)^2 $, "(3.12)")

#ueqno($ U = - m_p g l cos theta . $, "(3.13)")

拉格朗日函数给出运动方程：

#ueqno($ \( m_c + m_p \) dot.double(x) + m_p l dot.double(theta) cos theta - m_p l dot(theta)^2 sin theta = f_x $, "(3.14)")

#ueqno($ m_p l dot.double(x) cos theta + m_p l^2 dot.double(theta) + m_p g l sin theta = 0 $, "(3.15)")

写成标准的机械臂方程形式：

#ueq($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) \, $)

利用 $upright(bold(q)) = \[ x \, theta \]^T$、$upright(bold(u)) = f_x$，可得：

#ueq($ upright(bold(M)) \( upright(bold(q)) \) = mat(delim: "[", m_c + m_p, m_p l cos theta; m_p l cos theta, m_p l^2) \, quad upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) = mat(delim: "[", 0, - m_p l dot(theta) sin theta; 0, 0) \,\
bold(tau)_g \( upright(bold(q)) \) = mat(delim: "[", 0; - m_p g l sin theta) \, quad upright(bold(B)) = mat(delim: "[", 1; 0) $)

在这种情况下，直接求解加速度尤为容易：

#ueqno($ dot.double(x) = frac(1, m_c + m_p sin^2 theta) \[ f_x + m_p sin theta \( l dot(theta)^2 + g cos theta \) \] $, "(3.16)")

#ueqno($ dot.double(theta) = frac(1, l \( m_c + m_p sin^2 theta \)) \[ - f_x cos theta - m_p l dot(theta)^2 cos theta sin theta - \( m_c + m_p \) g sin theta \] $, "(3.17)")

在接下来的部分分析中，我们将忽略具体细节，通过任意地将所有常数设为 1 来研究运动方程的形式：

#ueqno($ 2 dot.double(x) + dot.double(theta) cos theta - dot(theta)^2 sin theta = f_x $, "(3.18)")

#ueqno($ dot.double(x) cos theta + dot.double(theta) + sin theta = 0 . $, "(3.19)")

#ubox("例", [小车-摆系统的动力学])[
你可以在 Drake 中试验小车-摆系统的动力学，例如使用

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/cartpole.ipynb")[在 Colab 中打开笔记本]
]

== 3.3 四旋翼

过去几年，四旋翼飞行器变得极为流行------来自爱好者社区的无刷电机（outrunner motors）的进步，使它们动力强劲、重量轻、价格低廉！它们足够坚固，能够搭载有意义的有效载荷（例如用于环境测绘或摄影的传感器），同时又具有足够的动态性能，可以相对快速地移动。最有趣的动力学现象出现在较高速度下，此时螺旋桨开始因水平运动带来的流过桨叶的气流而产生升力；或者当它们离地面足够近，能够受到显著的地面效应影响时。不过，我们在这里（暂时）不会尝试描述这些效应。

当四旋翼飞行器革命开始兴起时，我曾预测，人们很快就会意识到，固定翼飞行器在大多数应用中更为合适。螺旋桨在产生推力方面几乎达到了最优效率------这使得四旋翼飞行器在悬停时非常高效------但要在前飞中保持高效，你可能需要翼型。机翼真是个绝妙的主意！但我错了------在商用无人机领域，四旋翼飞行器已经完全压倒了固定翼飞行器。也许只是因为他们更容易控制？我怀疑，随着这个领域逐渐成熟，实现核心功能不再是主要障碍时，人们最终会重新开始关注效率（有点像我们现在关注汽车的效率那样）。

=== 3.3.1 平面四旋翼飞行器

我们可以从一个极其简单的四旋翼飞行器模型开始，该模型被限制在平面内运动。在这种情况下，实际上只需要两个螺旋桨，但把它称为“双旋翼飞行器”（birotor）就没有那么响亮了。由于它只是一个刚体，运动方程几乎微不足道，当然可以纳入我们的标准机械臂方程：

#ueqno($ m dot.double(x) = - \( u_1 + u_2 \) sin theta \, $, "(3.20)")

#ueqno($ m dot.double(y) = \( u_1 + u_2 \) cos theta - m g \, $, "(3.21)")

#ueqno($ I dot.double(theta) = r \( u_1 - u_2 \) $, "(3.22)")

#ufig-box([#image("figures/quadrotor2d.svg", width: 50%)], caption: [平面四旋翼系统（代码中称 Quadrotor2D）。模型参数包括质量 $m$、转动惯量 $I$，以及质心到螺旋桨基座的距离 $r$。])

=== 3.3.2 完整的三维四旋翼飞行器

三维四旋翼的动力学也遵循类似的方式。唯一的复杂性来自对三维旋转的处理。Drake 中实现 #link("https://github.com/RobotLocomotion/drake/blob/53571e1d65d1716d8b4b72ae8d3571ee89fa36cf/examples/quadrotor/quadrotor_plant.cc#L55")[`QuadrotorPlant`] 示例动力学的代码，几乎和 LaTeX 推导一样易读。这个模型最有趣的特点是，我们包含了旋转螺旋桨产生的#emph[力矩]。有趣的是，若没有这些力矩，系统在悬停构型附近的线性化模型实际上不可控。

`QuadrotorPlant` 示例实现了这个简单模型。但通常你可能希望为四旋翼模型添加额外功能。例如，你可能希望加入碰撞动力学，以便降落到地面或从障碍物上弹开；或者你可能希望在四旋翼上添加一个摆来保持平衡，或者在底部悬挂一个载荷。在这些情况下，与其手动实现方程，不如使用 Drake 的主物理引擎（位于 `MultibodyPlant` 中）方便得多。我们只需手动将 #link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_propeller.html")[`Propeller`] 力接入 `Diagram`（因为 `Propeller` 尚不是 URDF 和 SDF 支持的概念）。我已在笔记本中并排实现了这两个版本。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/quadrotor.ipynb")[在 Colab 中打开笔记本]

请注意，默认情况下，`MultibodyPlant` 中每个浮体的姿态都由单位四元数表示。如果你试图使用四元数状态表示来线性化模型，却不考虑单位范数约束，那么该模型的线性化同样不可控。为避免目前出现这个问题，我在模型中手动添加了一个“横滚-俯仰-偏航”浮动基座。这使得线性化保持简单，但确实会在“万向节锁”处引入奇异性。在本书中，我尽量避开了三维旋转的处理，但我的#link("https://manipulation.csail.mit.edu/pick.html#floating-base")[关于操作的笔记]对三维旋转有更详细的介绍。

== 3.4 平衡

对于体操机器人（Acrobot）和小车-摆（Cart-Pole）系统，我们将从设计一个线性控制器开始，使系统在起始位置位于不稳定不动点附近时能够保持平衡。为此，我们将围绕不动点对非线性方程进行线性化，检查该线性系统的可控性，然后利用#link("lqr.html")[线性二次型调节器（LQR）]理论设计反馈控制器。

=== 3.4.1 机械臂方程的线性化

尽管这两个模型系统的运动方程都相对容易处理，但其正向动力学仍包含相当多的非线性项，在任何线性化中都必须予以考虑。让我们考虑由机械臂方程描述的系统的线性化这一一般问题。

我们可以利用泰勒展开，围绕不动点 $\( upright(bold(x))^(*) \, upright(bold(u))^(*) \)$ 进行线性化：

#ueqno($ dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \, upright(bold(u)) \) approx upright(bold(f)) \( upright(bold(x))^(*) \, upright(bold(u))^(*) \) + \[ frac(partial upright(bold(f)), partial upright(bold(x))) \]_(upright(bold(x)) = upright(bold(x))^(*) \, upright(bold(u)) = upright(bold(u))^(*)) \( upright(bold(x)) - upright(bold(x))^(*) \) + \[ frac(partial upright(bold(f)), partial upright(bold(u))) \]_(upright(bold(x)) = upright(bold(x))^(*) \, upright(bold(u)) = upright(bold(u))^(*)) \( upright(bold(u)) - upright(bold(u))^(*) \) $, "(3.23)")

让我们考虑围绕一个（稳定或不稳定的）不动点对机械臂方程进行线性化的具体问题。在这种情况下，$upright(bold(f)) \( upright(bold(x))^(*) \, upright(bold(u))^(*) \)$ 为零，于是我们得到标准的线性状态空间形式：

#ueqno($ dot(upright(bold(x))) = mat(delim: "[", dot(upright(bold(q))); upright(bold(M))^(- 1) \( upright(bold(q)) \) \[ bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) \( upright(bold(q)) \) upright(bold(u)) - upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) \]) \, $, "(3.24)")

#ueqno($ approx upright(bold(A))_(l i n) \( upright(bold(x)) - upright(bold(x))^(*) \) + upright(bold(B))_(l i n) \( upright(bold(u)) - upright(bold(u))^(*) \) \, $, "(3.25)")

其中 $upright(bold(A))_(l i n)$ 和 $upright(bold(B))_(l i n)$ 是常数矩阵。让我们定义 $macron(upright(bold(x))) = upright(bold(x)) - upright(bold(x))^(*) \, macron(upright(bold(u))) = upright(bold(u)) - upright(bold(u))^(*)$，并写成

#ueq($ dot(macron(upright(bold(x)))) = upright(bold(A))_(l i n) macron(upright(bold(x))) + upright(bold(B))_(l i n) macron(upright(bold(u))) . $)

围绕不动点计算泰勒展开，可得到以下非常简单的方程，以分块形式表示为：

#ueqno($ upright(bold(A))_(l i n) = mat(delim: "[", upright(bold(0)), upright(bold(I)); upright(bold(M))^(- 1) frac(partial bold(tau)_g, partial upright(bold(q))) + sum_j upright(bold(M))^(- 1) frac(partial upright(bold(B))_j, partial upright(bold(q))) u_j, upright(bold(0)))_(upright(bold(x)) = upright(bold(x))^(*) \, upright(bold(u)) = upright(bold(u))^(*)) $, "(3.26)")

#ueqno($ upright(bold(B))_(l i n) = mat(delim: "[", upright(bold(0)); upright(bold(M))^(- 1) upright(bold(B)))_(upright(bold(x)) = upright(bold(x))^(*) \, upright(bold(u)) = upright(bold(u))^(*)) $, "(3.27)")

其中 $upright(bold(B))_j$ 是 $upright(bold(B))$ 的第 $j$ 列。请注意，涉及 $frac(partial upright(bold(M))^(- 1), partial q_i)$ 的项会消失，因为在不动点处 $bold(tau)_g + upright(bold(B)) upright(bold(u)) - upright(bold(C)) dot(upright(bold(q)))$ 必须为零。所有 $upright(bold(C)) dot(upright(bold(q)))$ 阶导数也都会消失，因为 $dot(upright(bold(q)))^(*) = 0$；而含有 $upright(bold(C))$ 的项同样会消失，因为速度为零时，向心力和离心力均为零。在许多情况下，包括 Acrobot 和 Cart-Pole 系统（但不包括四旋翼），矩阵 $upright(bold(B)) \( upright(bold(q)) \)$ 是常数，因此 $frac(partial upright(bold(B)), partial upright(bold(q)))$ 项也会消失。

#ubox("例", [Acrobot 的线性化])[
围绕（不稳定的）直立点进行线性化，我们有：

#ueqno($ \[ frac(partial upright(bold(tau))_g, partial upright(bold(q))) \]_(upright(bold(x)) = upright(bold(x))^(*)) = mat(delim: "[", g \( m_1 l_(c 1) + m_2 l_1 + m_2 l_(c 2) \), m_2 g l_(c 2); m_2 g l_(c 2), m_2 g l_(c 2)) $, "(3.28)")

线性动力学可直接由这些方程和 Acrobot 的机械臂形式方程得到。
]

#ubox("例", [小车-摆系统的线性化])[
围绕该系统的不稳定不动点进行线性化，我们有：

#ueqno($ \[ frac(partial bold(tau)_g, partial upright(bold(q))) \]_(upright(bold(x)) = upright(bold(x))^(*)) = mat(delim: "[", 0, 0; 0, m_p g l) $, "(3.29)")

同样，线性动力学的得到非常直接。
]

研究线性化系统的性质，可以让我们了解非线性系统的某些（局部）性质。例如，线性化严格稳定意味着非线性系统局部指数稳定 \[18\]（定理 4.15）。值得注意的是，线性化不稳定也意味着该系统局部不稳定，但如果线性化只是临界稳定，那么就无法判断非线性系统究竟是渐近稳定、李雅普诺夫意义下稳定，还是不稳定（只能判断它并非指数稳定）\[12\]。

=== 3.4.2 线性系统的可控性

#ubox("定义", [可控性])[
形如下式的控制系统

#ueq($ dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \, upright(bold(u)) \) $)

如果可以在有限时间区间 $0 < t < t_f$ 内构造一个无约束输入信号 $upright(bold(u)) \( t \)$、$t in \[ 0 \, t_f \] \,$，使系统从任意初始状态移动到任意最终状态，则称该系统是#emph[可控的] \[19\]。
]

对于线性系统

#ueq($ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, $)

我们可以在闭式中积分这个线性系统，因此有可能推导出精确的可控性条件。特别地，对于线性系统，只需证明存在一个控制输入，能将任意初始条件驱动到原点。

==== 3.4.2.1 特征值不重复的特殊情形

让我们首先考察一个特殊情形。它作为一般工具并不充分，但可能更有助于理解可控性的直观含义。让我们对系统矩阵 $upright(bold(A))$ 进行特征值分析，使得：

#ueq($ upright(bold(A)) upright(bold(v))_i = lambda_i upright(bold(v))_i \, $)

其中 $lambda_i$ 是第 $i$ 个特征值，$upright(bold(v))_i$ 是对应的（右）特征向量。对于 $n times n$ 矩阵 $upright(bold(A))$，将有 $n$ 个特征值。将（列）特征向量收集到矩阵 $upright(bold(V))$ 中，并将特征值收集到对角矩阵 $upright(bold(Lambda))$ 中，我们得到

#ueq($ upright(bold(A)) upright(bold(V)) = upright(bold(V)) upright(bold(Lambda)) . $)

接下来是我们的主要假设：假设这 $n$ 个特征值各自取不同的值（不重复）。在这一假设下，可以证明特征向量 $upright(bold(v))_i$ 构成一组线性无关的基，因此 $upright(bold(V))^(- 1)$ 是良定义的。

我们可以通过定义模态坐标 $upright(bold(r))$，继续对线性系统进行模态分析：

#ueq($ upright(bold(x)) = upright(bold(V)) upright(bold(r)) \, quad upright("or") quad upright(bold(r)) = upright(bold(V))^(- 1) upright(bold(x)) . $)

在模态坐标下，线性系统的动力学由下式给出：

#ueq($ dot(upright(bold(r))) = upright(bold(V))^(- 1) upright(bold(A)) upright(bold(V)) upright(bold(r)) + upright(bold(V))^(- 1) upright(bold(B)) upright(bold(u)) = upright(bold(Lambda)) upright(bold(r)) + upright(bold(V))^(- 1) upright(bold(B)) upright(bold(u)) . $)

这展示了模态分析的力量；在模态坐标下，动力学对角化，得到：

#ueq($ dot(r)_i = lambda_i r_i + sum_j beta_(i j) u_j \, quad upright(bold(beta)) = upright(bold(V))^(- 1) upright(bold(B)) . $)

现在，可控性的概念变得清晰了。当且仅当 $upright(bold(beta))_(i j) eq.not 0$ 时，输入 $j$ 才能影响模态坐标 $i$ 中的动力学。在特征值不重复的特殊情形下，能够控制每一个单独的本征模态，足以在有限时间内调节所有本征模态 \[19\]。因此，我们说系统可控，当且仅当

#ueq($ forall i \, exists j upright(" such that ") beta_(i j) eq.not 0 . $)

==== 3.4.2.2 一般解

#udetails([仅为完整性而收录。点击展开详情。])[
通过考察线性方程的时域解，可以得到更一般的可控性解法，它不需要我们关于特征值的假设。该系统的解为

#ueq($ upright(bold(x)) \( t \) = e^(upright(bold(A)) t) upright(bold(x)) \( 0 \) + integral_0^t e^(upright(bold(A)) \( t - tau \)) upright(bold(B)) upright(bold(u)) \( tau \) d tau . $)

在不失一般性的情况下，让我们假设系统的最终状态为零。那么我们得到：

#ueq($ upright(bold(x)) \( 0 \) = - integral_0^(t_f) e^(- upright(bold(A)) tau) upright(bold(B)) upright(bold(u)) \( tau \) d tau . $)

你可能会好奇 $e^(upright(bold(A)) t)$ 是什么意思；一个标量的矩阵次幂……？回想一下，$e^z$ 实际上是由一个收敛的无穷级数定义的：

#ueq($ e^z = 1 + z + 1 / 2 z^2 + 1 / 6 z^3 + . . . . $)

记号 $e^(upright(bold(A)) t)$ 采用同样的定义：

#ueq($ e^(upright(bold(A)) t) = upright(bold(I)) + upright(bold(A)) t + 1 / 2 \( upright(bold(A)) t \)^2 + 1 / 6 \( upright(bold(A)) t \)^3 + . . . . $)

不出所料，它有许多特殊形式。例如，如果 $upright(bold(A))$ 可对角化，则 $e^(upright(bold(A)) t) = upright(bold(V)) e^(upright(bold(Lambda)) t) upright(bold(V))^(- 1) \,$，其中 $upright(bold(A)) = upright(bold(V)) Lambda V^(- 1)$ 是 $upright(bold(A))$ 的特征值分解 \[20\]。这里将使用的特定形式是

#ueq($ e^(- upright(bold(A)) tau) = sum_(k = 0)^(n - 1) alpha_k \( tau \) upright(bold(A))^k . $)

这个形式尤其令人意外，因为上面的无穷级数可以用这个有限级数表示；推导用到了西尔维斯特定理 \[19\]、\[21\]。于是有，

#ueq($ upright(bold(x)) \( 0 \) = & - sum_(k = 0)^(n - 1) upright(bold(A))^k upright(bold(B)) integral_0^(t_f) alpha_k \( tau \) upright(bold(u)) \( tau \) d tau\
= & - sum_(k = 0)^(n - 1) upright(bold(A))^k upright(bold(B)) w_k upright(", where ") upright(bold(w))_k = integral_0^(t_f) alpha_k \( tau \) upright(bold(u)) \( tau \) d tau\
= & - mat(delim: "[", upright(bold(B)), upright(bold(A)) B, upright(bold(A))^2 upright(bold(B)), dots.h.c, upright(bold(A))^(n - 1) upright(bold(B)))_(n times \( n m \)) mat(delim: "[", upright(bold(w))_0; upright(bold(w))_1; upright(bold(w))_2; dots.v; upright(bold(w))_(n - 1)) $)

包含向量 $upright(bold(B))$、$upright(bold(A)) B$、……、$upright(bold(A))^(n - 1) upright(bold(B))$ 的矩阵称为可控性矩阵。为了使系统可控，对于每一个初始条件 $upright(bold(x)) \( 0 \)$，我们都必须能够找到相应的向量 $upright(bold(w))$。这只有在可控性矩阵的各行线性无关时才可能实现。因此，可控性的条件是该可控性矩阵满秩。在 Drake 中，可以使用 #link("https://drake.mit.edu/doxygen_cxx/group__control__systems.html#gaedff9f0a8ddce5d29888ed611ce8bee2")[`ControllabilityMatrix`] 获取线性系统的可控性矩阵，或者使用 #link("https://drake.mit.edu/doxygen_cxx/group__control__systems.html#ga8bc6169b50b1b127ed5f1b70afcb64ca")[`IsControllable`] 直接检查秩条件。

请注意，仅仅通过线性反馈来改变各特征模态的特征值，并不足以实现我们在有限时间内到达目标的目标。事实上，用于到达目标的开环控制可以很容易地通过一个终值 LQR 问题得到，而且（对于 $upright(bold(R)) = upright(bold(I))$）它实际上是可控格拉姆矩阵 \[21\] 的一个简单函数。
]

==== 3.4.2.3 可控性与欠驱动

对 Acrobot 和 Cart-Pole 系统的可控性分析表明，它们围绕直立位置的线性化动力学实际上是可控的。这意味着，如果线性化系统从非零状态开始，就可以在有限时间内回到零状态。这可能有些出乎意料------毕竟这些系统是欠驱动的。例如，Acrobot 在没有肩部电机的情况下能够直立自平衡，这一点既有趣又令人惊讶。

这些模型系统的可控性说明了一个极其重要的要点：#emph[欠驱动系统不一定是不可控系统。] 欠驱动系统无法跟随任意轨迹，但这并不意味着它们无法到达状态空间中的任意点。不过，要使系统进入某个特定状态，所需的轨迹可能任意复杂。

这里给出的可控性分析针对线性定常（LTI）系统。对于线性时变（LTV）系统，也有类似的分析。我们甚至还会看到向非线性系统的推广；不过，这通常会用“可达性”分析这一同义词来指称。

==== 3.4.2.4 线性系统的可镇定性

与可控性密切相关的是#emph[可镇定性]的概念。对于线性系统，可镇定性是比可控性严格更弱的条件（一个系统可以可镇定但不可控，反之则不行）。

#ubox("定义", [线性系统的可镇定性])[
形如

#ueq($ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) $)

的控制系统，如果能够构造一个无约束输入信号 $upright(bold(u)) \( t \)$、$t in \[ 0 \, oo \] \,$，使得

#ueq($ lim_(t arrow.r oo) upright(bold(x)) \( t \) = 0 . $)
]

可控性要求我们在有限时间内到达原点，而可镇定性允许渐近收敛。本质上，如果不可控子空间本身是稳定的，系统仍然可以是可镇定的。

有趣的是，对于非线性系统，可镇定性与可控性之间的关系要微妙得多。Roger Brockett 提出过一个著名（有时会被误引）的结论：非线性可控性并不必然意味着能够通过可微控制策略实现可镇定性\[22\]。

=== 3.4.3 LQR 反馈

可控性和可镇定性告诉我们，存在一条通往不动点的轨迹，但没有告诉我们应当选择哪条轨迹，也没有告诉我们什么控制输入会使这条轨迹发生。为什么呢？因为可能存在无穷多个解，我们必须从中选择一个。

线性系统控制器设计的工具已经非常先进。特别是，正如我们在#link("lqr.html")[线性最优控制章节]中所介绍的，只要愿意在工作点附近对系统进行线性化，并用二次型代价函数来定义最优性，就可以轻松地为平衡这类调节任务设计最优反馈控制器：

#ueq($ J \( upright(bold(x))_0 \) = integral_0^oo \[ upright(bold(x))^T \( t \) upright(bold(Q)) upright(bold(x)) \( t \) + upright(bold(u))^T \( t \) upright(bold(R)) upright(bold(u)) \( t \) \] d t \, quad upright(bold(x)) \( 0 \) = upright(bold(x))_0 \, upright(bold(Q)) = upright(bold(Q))^T > 0 \, upright(bold(R)) = upright(bold(R))^T > 0 . $)

线性反馈矩阵 $upright(bold(K))$ 用作

#ueq($ upright(bold(u)) \( t \) = - upright(bold(K)) upright(bold(x)) \( t \) \, $)

时，就是所谓的最优线性二次型调节器（LQR）。即使不理解详细的推导过程，我们也可以很快成为 LQR 的实践者。Drake 为线性系统提供了一个函数，

#quote(block: true)[
`K = LinearQuadraticRegulator(A, B, Q, R)`
]

它还提供了一个版本

#quote(block: true)[
`controller = LinearQuadraticRegulator(system, context, Q, R)`
]

它会围绕某个平衡点自动将系统线性化，并返回（采用原坐标表示的）控制器。因此，要使用 LQR，只需定义对称正定代价矩阵 $upright(bold(Q))$ 和 $upright(bold(R))$。在最常见的形式中，$upright(bold(Q))$ 和 $upright(bold(R))$ 是正对角矩阵，其中元素 $Q_(i i)$ 用于惩罚状态变量 $x_i$ 相对于其他状态变量的相对误差，而元素 $R_(i i)$ 用于惩罚 $u_i$ 中的作用量。

不妨花点时间体会一下这一点。如果线性化系统是可镇定的，那么对于任意（半正定）$upright(bold(Q))$ 矩阵和（正定）$upright(bold(R))$ 矩阵，LQR 都能给出一个稳定控制器。如果系统不可镇定，那么 LQR 会告诉我们不存在线性控制器。相当了不起！

#ubox("例", [用于体操机器人和小车-摆的 LQR])[
花一分钟体验一下用于体操机器人和小车-摆的 LQR 控制器

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/acrobot.ipynb")[在 Colab 中打开笔记本]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/cartpole.ipynb")[在 Colab 中打开笔记本]

请务必花一分钟查看这些示例中运行的代码。你能以不同方式设置 $upright(bold(Q))$ 和 $upright(bold(R))$ 矩阵，从而改善性能吗？
]

采用 LQR 反馈的闭环响应仿真表明，任务确实完成了，而且完成得相当出色。通常情况下，系统的状态必须先剧烈地偏离原点，才能最终回到原点。进一步检查可以发现，（线性化后的）闭环动力学实际上是非最小相位的（体操机器人有 3 个右半平面零点，小车-摆有 1 个）。

#ubox("例", [用于四旋翼的 LQR])[
如果围绕一个标称固定点（在该点，螺旋桨产生的非零推力与重力平衡）进行线性化，LQR 基本上可以直接用于四旋翼。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/planar_quadrotor.ipynb")[在 Colab 中打开笔记本]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/quadrotor.ipynb")[在 Colab 中打开笔记本]

或者#link("data/quadrotor2d_lqr.html")[点击此处查看动画]。
]

需要注意的是，尽管 LQR 对线性化系统而言是最优的，但它不一定是最大化不动点吸引域的最佳线性控制方案。#emph[鲁棒控制]理论（例如 \[23\]）明确考虑了线性化模型与非线性模型之间的差异，由此设计的控制器在这方面的表现会优于我们的 LQR 方案。

== 3.5 部分反馈线性化

在导论章节中，我们强调了欠驱动系统并不与 $dot.double(q) = upright(bold(u))$ 反馈等价。尽管我们并不总能简化系统的完整动力学，但仍然可以对系统动力学的一部分进行线性化。这一技术称为#emph[部分反馈线性化]。

考虑小车-摆的例子。小车的动力学受到摆运动的影响。如果我们知道模型，那么认为可以设计一个反馈控制器，让小车按照恰好所需的方式运动，以抵消摆产生的动力学作用，从而使小车动力学线性化，这似乎相当合理。我们将看到，而且可能更令人意外的是，我们也可以利用小车的反馈控制器，对被动摆关节的动力学进行反馈线性化。

我们将用#emph[同位置]部分反馈线性化来描述对驱动关节动力学进行线性化的控制器。更令人意外的是，实现#emph[非位置]部分反馈线性化往往是可能的，即由控制器对非驱动关节的动力学进行线性化。这里给出的处理方式源自 \[24\]。

=== 3.5.1 小车-摆系统的 PFL

==== 3.5.1.1 同位置

从方程 3.18 和 3.19 出发，我们有

#ueq($ dot.double(theta) = - dot.double(x) c - s $)

因此，施加反馈控制

#ueqno($ f_x = \( 2 - c^2 \) dot.double(x)^d - s c - dot(theta)^2 s $, "(3.30)")

得到

#ueq($ dot.double(x) = & dot.double(x)^d\
dot.double(theta) = & - dot.double(x)^d c - s \, $)

这些结果在全局范围内均成立。

仔细考察所得方程。当然，它表明我们可以对小车施加任意期望的加速度。但即使是所得摆的方程，在这里也恰好具有简洁的形式：它们已化为简单摆（不带小车）的方程，只是现在的转矩输入由 $dot.double(x) c$ 给出。这就像我们有一个可进行转矩控制的简单摆，只不过我们的指令受到一个 $cos theta$ 项的调制，而这个 $cos theta$ 项是根本性的------当摆处于水平位置时，我们的控制能力确实会降为零，因为在这种构型下，无论对小车施加多大的力，都无法像作用在摆上的转矩那样起作用。

==== 3.5.1.2 非位置

再次从方程 3.18 和 3.19 出发，我们有

#ueq($ dot.double(x) = - frac(dot.double(theta) + s, c)\
dot.double(theta) \( c - 2 / c \) - 2 tan theta - dot(theta)^2 s = f_x $)

施加反馈控制

#ueqno($ f_x = \( c - 2 / c \) dot.double(theta)^d - 2 tan theta - dot(theta)^2 s $, "(3.31)")

得到

#ueq($ dot.double(theta) = & dot.double(theta)^d\
dot.double(x) = & - 1 / c dot.double(theta)^d - tan theta . $)

需要注意的是，这个表达式仅在 $cos theta eq.not 0$ 时成立。我们再次看到，当摆杆完全水平时，力无法产生力矩。事实上，我们写出的控制器会“爆炸”------在 $cos theta = 0$ 时请求无限大的力；因此，在将其用于硬件（甚至仿真）之前，请务必对指令进行饱和处理。尽管这只能算一点小小的安慰，但至少 $\( c - 2 / c \)$ 永远不会趋于零；事实上，你可以自行验证 $\| c - 2 / c \| gt.eq 1$。

=== 3.5.2 一般形式

对于具有简单欠驱动特性的系统（部分关节有力矩，其他关节没有力矩），在不失一般性的情况下，我们可以将任何由机械臂运动方程描述的欠驱动系统中的关节坐标重新整理为如下形式：

#ueqno($ upright(bold(M))_11 dot.double(upright(bold(q)))_1 + upright(bold(M))_12 dot.double(upright(bold(q)))_2 = bold(tau)_1 \, $, "(3.32)")

#ueqno($ upright(bold(M))_21 dot.double(upright(bold(q)))_1 + upright(bold(M))_22 dot.double(upright(bold(q)))_2 = bold(tau)_2 + upright(bold(u)) \, $, "(3.33)")

其中 $upright(bold(q)) in bb(R)^n$、$upright(bold(q))_1 in bb(R)^l$、$upright(bold(q))_2 in bb(R)^m$、$l = n - m$。$upright(bold(q))_1$ 表示所有被动关节，$upright(bold(q))_2$ 表示所有驱动关节，而 $bold(tau) = bold(tau)_g - upright(bold(C)) dot(upright(bold(q)))$ 项包含所有科里奥利项和重力项，并且

#ueq($ upright(bold(M)) \( upright(bold(q)) \) = mat(delim: "[", upright(bold(M))_11, upright(bold(M))_12; upright(bold(M))_21, upright(bold(M))_22) . $)

幸运的是，由于 $upright(bold(M))$ 是一致正定的（例如对于所有 $upright(bold(q))$），根据#link("https://en.wikipedia.org/w/index.php?title=Schur_complement")[正定性的 Schur 补条件]，$upright(bold(M))_11$ 和 $upright(bold(M))_22$ 也是正定的。

==== 3.5.2.1 同位线性化

将相同的代入式用于完整的机械臂运动方程，得到：

#ueqno($ dot.double(upright(bold(q)))_1 = upright(bold(M))_11^(- 1) \[ bold(tau)_1 - upright(bold(M))_12 dot.double(upright(bold(q)))_2 \] $, "(3.34)")

#ueqno($ \( upright(bold(M))_22 - upright(bold(M))_21 upright(bold(M))_11^(- 1) upright(bold(M))_12 \) dot.double(upright(bold(q)))_2 - bold(tau)_2 + upright(bold(M))_21 upright(bold(M))_11^(- 1) bold(tau)_1 = upright(bold(u)) $, "(3.35)")

可以很容易地证明矩阵 $\( upright(bold(M))_22 - upright(bold(M))_21 upright(bold(M))_11^(- 1) upright(bold(M))_12 \)$ 可逆\[24\]；通过观察可以看出它是对称的。部分反馈线性化（PFL）由此自然得到，并且全局有效。

==== 3.5.2.2 非同位线性化

#ueqno($ dot.double(upright(bold(q)))_2 = upright(bold(M))_12^(+) \[ bold(tau)_1 - upright(bold(M))_11 dot.double(upright(bold(q)))_1 \] $, "(3.36)")

#ueqno($ \( upright(bold(M))_21 - upright(bold(M))_22 upright(bold(M))_12^(+) upright(bold(M))_11 \) dot.double(upright(bold(q)))_1 - bold(tau)_2 + upright(bold(M))_22 upright(bold(M))_12^(+) bold(tau)_1 = upright(bold(u)) $, "(3.37)")

其中 $upright(bold(M))_12^(+)$ 是 Moore-Penrose 伪逆。当 $upright(bold(M))_12$ 的秩等于 $l$，即系统中被动自由度的数量时，该逆给出唯一解（由于该矩阵只有 $l$ 行，秩不可能更大）。在这种语境下，秩条件有时被称为“强惯性耦合”性质。它依赖于状态；在上面的小车-摆示例中，$upright(bold(M))_12 = cos theta$，并且恰好在 $cos theta = 0$ 时降秩。如果一个系统在每个状态下都表现出强惯性耦合，则称该系统具有全局强惯性耦合。

==== 3.5.2.3 任务空间部分反馈线性化

一般而言，我们可以定义一些希望控制的主动关节与被动关节的组合。这种组合有时称为“任务空间”。考虑如下形式的输出函数：

#ueq($ upright(bold(y)) = upright(bold(h)) \( upright(bold(q)) \) \, $)

其中 $upright(bold(y)) in bb(R)^p$，它定义了任务空间。定义 $upright(bold(H))_1 = frac(partial upright(bold(h)), partial upright(bold(q))_1)$、$upright(bold(H))_2 = frac(partial upright(bold(h)), partial upright(bold(q))_2)$、$upright(bold(H)) = \[ upright(bold(H))_1 \, upright(bold(H))_2 \]$。

#ubox("定理", [任务空间 PFL])[
如果对驱动关节施加指令，使得

#ueqno($ dot.double(upright(bold(q)))_2 = macron(upright(bold(H)))^(+) \[dot.double(upright(bold(y)))^d - dot(upright(bold(H))) dot(upright(bold(q))) - upright(bold(H))_1 upright(bold(M))_11^(- 1) bold(tau)_1 \] \, $, "(3.38)")

其中 $macron(upright(bold(H))) = upright(bold(H))_2 - upright(bold(H))_1 upright(bold(M))_11^(- 1) upright(bold(M))_12 .$，而 $macron(upright(bold(H)))^(+)$ 是右穆尔--彭罗斯伪逆，

#ueq($ macron(upright(bold(H)))^(+) = macron(upright(bold(H)))^T \( macron(upright(bold(H))) macron(upright(bold(H)))^T \)^(- 1) \, $)

则有

#ueqno($ dot.double(upright(bold(y))) = dot.double(upright(bold(y)))^d . $, "(3.39)")

满足约束

#ueqno($ upright("rank") \( macron(upright(bold(H))) \) = p \, $, "(3.40)")

#strong[证明概要。] 对输出函数求导，得到

#ueq($ dot(upright(bold(y))) = upright(bold(H)) dot(upright(bold(q)))\
dot.double(upright(bold(y))) = dot(upright(bold(H))) dot(upright(bold(q))) + upright(bold(H))_1 dot.double(upright(bold(q)))_1 + upright(bold(H))_2 dot.double(upright(bold(q)))_2 . $)

求解方程 3.32 以得到非驱动关节的动力学：

#ueqno($ dot.double(upright(bold(q)))_1 = upright(bold(M))_11^(- 1) \( bold(tau)_1 - upright(bold(M))_12 dot.double(upright(bold(q)))_2 \) $, "(3.41)")

代入后得到

#ueqno($ dot.double(upright(bold(y))) = dot(upright(bold(H))) dot(upright(bold(q))) + upright(bold(H))_1 upright(bold(M))_11^(- 1) \( bold(tau)_1 - upright(bold(M))_12 dot.double(upright(bold(q)))_2 \) + upright(bold(H))_2 dot.double(upright(bold(q)))_2 $, "(3.42)")

#ueqno($ = dot(upright(bold(H))) dot(upright(bold(q))) + macron(upright(bold(H))) dot.double(upright(bold(q)))_2 + upright(bold(H))_1 upright(bold(M))_11^(- 1) bold(tau)_1 $, "(3.43)")

#ueqno($ = dot.double(upright(bold(y)))^d $, "(3.44)")

请注意，最后一行需要对 $macron(upright(bold(H)))$ 施加秩条件（$3.40$），以确保 $macron(upright(bold(H)))$ 的各行线性无关，从而可以使用 $macron(upright(bold(H))) macron(upright(bold(H)))^(+) = upright(bold(I))$。
]

为了执行任务空间轨迹，可以指令

#ueq($ dot.double(upright(bold(y)))^d = upright(bold(K))_d \( dot(upright(bold(y)))^d - dot(upright(bold(y))) \) + upright(bold(K))_p \( upright(bold(y))^d - upright(bold(y)) \) . $)

假设内部动力学是稳定的，则当 $upright(bold(K))_p \, upright(bold(K))_d > 0$\[12\] 时，误差动力学收敛，这意味着 $y \( t \) arrow.r y^d \( t \)$。对于位置控制机器人，使用（$3.38$）中的加速度指令即可。另一种方法是，将（$3.38$）和（$3.41$）代入（$3.33$），得到力矩指令。

#ubox("例", [使用 Cart-Pole 系统进行末端轨迹跟踪])[
考虑这样一个任务：在 cart-pole 系统中，尝试用摆的末端跟踪期望的运动学轨迹。由于只有一个执行器且存在运动学约束，我们可能很难同时跟踪水平坐标和竖直坐标中的轨迹。但至少可以尝试跟踪末端执行器竖直位置的轨迹。

利用任务空间 PFL 推导，得到：

#ueq($ y = h \( upright(bold(q)) \) = - l cos theta\
dot(y) = l dot(theta) sin theta $)

如果定义一条期望轨迹：

#ueq($ y^d \( t \) = l / 2 + l / 4 sin \( t \) \, $)

那么利用上述推导即可轻松实现任务空间控制器。

#utodo[在此添加结果]
]

上述任务空间推导为部分反馈线性化（PFL）\[24\] 提供了一种方便的推广，它同时涵盖了配置和非配置的结果。如果选择 $upright(bold(y)) = upright(bold(q))_2$（配置），则得到

#ueq($ upright(bold(H))_1 = 0 \, upright(bold(H))_2 = upright(bold(I)) \, dot(upright(bold(H))) = 0 \, macron(upright(bold(H))) = upright(bold(I)) \, macron(upright(bold(H)))^(+) = upright(bold(I)) . $)

由此，（$3.38$）中的指令简化为 $dot.double(upright(bold(q)))_2 = dot.double(upright(bold(q)))_2^d$。随后，执行器指令为

#ueq($ upright(bold(u)) = upright(bold(M))_21 upright(bold(M))_11^(- 1) \( bold(tau)_1 - upright(bold(M))_12 dot.double(upright(bold(q)))_2^d \) + upright(bold(M))_22 dot.double(upright(bold(q)))_2^d - bold(tau)_2 \, $)

并且始终满足秩条件（$3.40$）。

如果选择 $upright(bold(y)) = upright(bold(q))_1$（非配置），则得到

#ueq($ upright(bold(H))_1 = upright(bold(I)) \, upright(bold(H))_2 = 0 \, dot(upright(bold(H))) = 0 \, macron(upright(bold(H))) = - upright(bold(M))_11^(- 1) upright(bold(M))_12 . $)

秩条件（$3.40$）要求 $upright("rank") \( upright(bold(M))_12 \) = l$；在这种情况下，可以写成 $macron(upright(bold(H)))^(+) = - upright(bold(M))_12^(+) upright(bold(M))_11$，从而将秩条件精确地简化为 \[24\] 中所述的“强惯性耦合”条件。此时，（$3.38$）中的指令简化为

#ueqno($ dot.double(upright(bold(q)))_2 = upright(bold(M))_12^(+) \[bold(tau)_1 - upright(bold(M))_11 dot.double(upright(bold(q)))_1^d \] $, "(3.45)")

将（$3.45$）代入（$3.33$）即可求得执行器指令，所得结果与 \[24\] 中的结果相同。

== 3.6 摆动起立控制

=== 3.6.1 能量整形

回想一下上一章，#link("pend.html#energy_shaping")[我们使用能量整形方法使单摆向上摆动]。结果表明，这一思想并不局限于单摆。正如我们将看到的，可以利用类似的“能量整形”概念，为体操机器人和小车-摆系统设计向上摆动控制器。需要指出的是，只需一个执行器就能改变系统的总能量。

尽管针对这些典型模型已经提出了多种向上摆动控制器（参见 \[25\]、\[26\]、\[27\]、\[28\]、\[29\]、\[30\]、\[16\]、\[31\]），但能量整形控制器往往是最容易推导的，可能也是最为人熟知的。

=== 3.6.2 小车-摆

让我们尝试将能量整形的思想应用于小车-摆系统。\[32\] 中的基本思想是：利用配置反馈的部分反馈线性化（collocated PFL）简化动力学，利用能量整形将摆调节到其同宿轨道，然后再加入若干项，以确保小车保持在原点附近。这有些令人意外……如果我们想控制摆，难道不应该采用非配置反馈的版本吗？实际上，我们最终希望同时控制小车和摆杆，而且我们将基于配置反馈版本进行设计，既因为它避免了求取可能趋于零的 $cos theta$ 项的逆，也因为当所有参数都设为 1 时，我们得到的运动方程具有一种特别简单的形式：

#ueqno($ dot.double(x) = u $, "(3.46)")

#ueqno($ dot.double(theta) = - u c - s . $, "(3.47)")

第一个方程显然很简单，但即使是第二个方程，也恰好是一个#emph[解耦]摆的运动方程，只是控制输入稍有不同，会受到 $cos theta$ 的调制。

让我们利用能量整形来调节这个解耦摆的能量。摆（单位质量、单位长度、单位重力条件下的单摆）的能量为：

#ueq($ E \( upright(bold(x)) \) = 1 / 2 dot(theta)^2 - cos theta . $)

期望能量，即期望不动点处的能量，为

#ueq($ E^d = 1 . $)

再次定义 $tilde(E) \( upright(bold(x)) \) = E \( upright(bold(x)) \) - E^d$，我们现在观察到

#ueq($ dot(tilde(E)) \( upright(bold(x)) \) = dot(E) \( upright(bold(x)) \) = dot(theta) dot.double(theta) + dot(theta) s $)

因此，如果我们设计如下形式的控制器

#ueq($ u = k dot(theta) cos theta tilde(E) \, quad k > 0 $)

则结果为

#ueq($ dot(tilde(E)) = - k dot(theta)^2 cos^2 theta tilde(E) . $)

这保证了 $\| tilde(E) \|$ 单调不增，但还不足以保证它最终趋于零。例如，如果 $theta = dot(theta) = 0$，系统将永远不会运动。不过，如果我们有

#ueq($ integral_0^t dot(theta)^2 \( t' \) cos^2 theta \( t' \) d t' arrow.r oo \, quad upright("as ") t arrow.r oo \, $)

那么就有 $tilde(E) \( t \) arrow.r 0$。这一条件是我们将在李雅普诺夫方法笔记中展开的 LaSalle 定理的一个版本，除不动点处平凡的恒定轨迹外，所有轨迹都满足该条件。

现在回到完整系统动力学（其中包括小车）。\[32\] 和 \[33\] 使用简单的摆能量控制器，并额外加入一个用于调节小车的 PD 控制器：

#ueq($ dot.double(x)^d = k_E dot(theta) cos theta tilde(E) - k_p x - k_d dot(x) . $)

\[32\] 针对一组标称参数证明了该控制器的收敛性。\[25\] 则直接从李雅普诺夫论证出发，给出了一种略有不同的控制器。

#ufig-box([#image("figures/cartpole_swingup_phase.svg", width: 70%)], caption: [小车-摆起摆：采用能量整形控制时摆子系统的相轨迹示例。控制器先将系统驱动到同宿轨道，再在接近顶部时切换到 LQR 平衡控制器。])

=== 3.6.3 体操机器人（Acrobot）

体操机器人的起摆控制也可以采用几乎相同的方法。\[28\] --- 注入能量。简洁明了，但没有证明。\[34\] 给出了一个稍作修改的版本（使用反正切代替饱和函数）。\[33\] 的阐述最为清晰。

采用同位配置的部分反馈线性化（PFL）。（$dot.double(q)_2 = dot.double(q)_2^d$）。

#ueq($ E \( upright(bold(x)) \) = 1 / 2 dot(upright(bold(q)))^T upright(bold(M)) dot(upright(bold(q))) + U \( upright(bold(x)) \) . $)

#ueq($ E_d = U \( upright(bold(x))^(*) \) . $)

#ueq($ macron(u) = dot(q)_1 tilde(E) . $)

#ueq($ dot.double(q)_2^d = - k_1 q_2 - k_2 dot(q)_2 + k_3 macron(u) \, $)

额外的 PD 项使得无法证明渐近收敛到同宿轨道。\[27\] 证明了另一种基于能量的控制器。

=== 3.6.4 讨论

这里给出的用于起摆的能量整形控制器，相当忠实地代表了非线性欠驱动控制领域的一类方法。通常，这些控制器的推导需要一些巧妙的技巧来简化或消去非线性方程中的项，然后再构造巧妙的李雅普诺夫函数来证明稳定性。在这些情形中，部分反馈线性化（PFL）被用于简化方程，从而也简化了控制器设计。

当我们研究用于轨迹优化的“#link("trajopt.html#differential_flatness")[微分平坦性]”时，会看到另一个通过变换非线性方程中的坐标来使问题更容易处理的例子。如今，这种方法在四旋翼的高动态轨迹规划中或许最为著名。

这些控制器重要、具有代表性，而且切实相关。但处理非线性方程的巧妙技巧似乎存在根本性的局限。本书其余大部分内容将强调更一般的计算方法，用于建立并求解这些以及其他控制问题。

== 3.7 其他模型系统

体操机器人（Acrobot）和小车-摆系统只是欠驱动控制研究中大量使用的模型系统中的两个。其他例子包括：

#list(
  [双摆机器人（Pendubot）],
  [惯性轮摆],
  [Furuta 摆（水平旋转与竖直摆）],
  [气垫船]
)

== 3.8 习题

#ubox("习题 1", [小车-摆：线性化与平衡])[
本习题将完全在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/exercises/cartpole_balancing.ipynb")[这个笔记本]中完成。你需要完成以下步骤。

#enum(numbering: "(a)",
  [推导小车-摆系统的状态空间动力学 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$。],
  [在不稳定平衡点附近，对 (a) 中的动力学进行线性化。],
  [针对不同的状态 $upright(bold(x))$ 和控制 $upright(bold(u))$，分析线性化误差。],
  [在 (c) 中的状态里，找出哪些状态能够被 LQR 控制器稳定到原点。]
)
]

#ubox("习题 2", [小车-摆：编写 URDF 并使用 LQR 实现平衡])[
本习题将在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/exercises/cartpoles_urdf.ipynb")[这个笔记本]中完成。你需要完成以下步骤。

#enum(numbering: "(a)",
  [为单摆小车-摆构建小车-摆机械臂的 URDF 结构。],
  [通过修改机器人的 URDF 模型，将单摆小车-摆扩展为双摆小车-摆，并测试 LQR 对它的控制能力。]
)
]

#ubox("习题 3", [离散与连续 LTI 系统的可控性])[
#enum(numbering: "(a)",
  [（二维网格与离散双积分器）考虑一个离散化的网格世界，其中 $ upright(bold(x)) = mat(delim: "[", x_1; x_2) \, upright(" and ") x_1 \[ n \] \, x_2 \[ n \] in bb(Z) . $。$x \[ n \]$ 的动力学是双积分器的离散时间形式，即 $ upright(bold(x)) \[ n + 1 \] = mat(delim: "[", x_1 \[ n \] + x_2 \[ n \]; x_2 \[ n \] + u \[ n \]) \, $，其中控制输入 $u \[ n \] in bb(Z)$ 也为整数。假设我们在下图中表示离散化双积分器的动力学，其中节点 $s_(i \, j)$ 表示状态向量的取值（$upright(bold(x)) = s_(i \, j)$ 表示 $x_1 = i \, x_2 = j$），边表示由控制律定义的状态转移。在下面截断的图中，画出当 $u = - 1$、$u = 0$ 和 $u = 1$ 时的边。（请为截断图中的所有九个节点画出边。如果某个节点转移到了图外的另一个节点，也请画出目标节点。）#image("figures/exercises/2d_grid_double_integrator.svg", width: 55%) 假设我们从 $s_(0 \, 0)$ 出发，构造一个控制输入序列（$u \[ n \]$ 可以是时间步的函数，并可取任意整数值），以到达满足 $j > i > 0$ 的任意状态 $s_(i \, j)$。到达任意满足 $j > i > 0$ 的 $s_(i \, j)$ 所需的最少时间步数是多少？证明你所选的步数确实是最少的。现在考虑更一般的情形：从任意初始状态 $s_(i_1 \, j_1)$ 出发，能否找到一个与 (2) 中时间步数相同的控制输入序列 $u \[ n \]$，使状态到达任意最终状态 $s_(i_2 \, j_2)$？并证明你所选的步数是最少的。],
  [考虑线性系统 $ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, $，下列线性系统可控吗？$ upright(bold(A))_1 = mat(delim: "[", 1, 0; 0, 1) \, upright(bold(B))_1 = mat(delim: "[", 0; 1) \; #h(2em) upright(bold(A))_2 = mat(delim: "[", 1, 0; 0, 1) \, upright(bold(B))_2 = mat(delim: "[", 1; 1) \;\
\
upright(bold(A))_3 = mat(delim: "[", 0, 1; 0, 0) \, upright(bold(B))_3 = mat(delim: "[", 0; 1) \; #h(2em) upright(bold(A))_4 = mat(delim: "[", 0, 0, 1, 0; 0, 0, 0, 1; 0, 1, 0, 0; 0, 2, 0, 0) \, upright(bold(B))_4 = mat(delim: "[", 0; 0; 1; 1) . $ 你只需要用可控性定义中描述的条件来解释你的结论。你也可以使用本可折叠小节中更一般的工具；它们尤其适用于 $\( upright(bold(A))_4 \, upright(bold(B))_4 \)$ 矩阵对。考虑两个系统 $\( upright(bold(A))_3 \, upright(bold(B))_3 \)$ 和 $\( upright(bold(A))_4 \, upright(bold(B))_4 \)$。你能得出这两个系统是否欠驱动的结论吗？（注意：欠驱动的定义要求将系统解释为二阶系统，即 $upright(bold(x)) = \[ upright(bold(q)) \, dot(upright(bold(q))) \]^T$）]
)
]

#ubox("习题 4", [非线性系统稳定性与线性化的比较])[
在本题中，我们用相图来考察线性化技术如何帮助进行非线性系统的局部稳定性分析，以及它的局限性，以零扭矩非线性摆为例。摆的参数取为 $m = 1$、$l = 1$、$g = 9.81$。按下面的习题进行，并完成对平衡点 $upright(bold(x))^(*) = \[ 0 \, 0 \]^T$、$upright(bold(x))^(*) = \[ pi \, 0 \]^T$ 的图形分析，这将引导你研究这些系统。完成后，填写下表：

#align(center)[符号$\( R e \( lambda_1 \) \)$ 符号$\( R e \( lambda_2 \) \)$ 李雅普诺夫意义下稳定 渐近稳定 指数稳定 非线性~$b = 0$、$upright(bold(x))^(*) = \[ 0 \, 0 \]^T$ N/A N/A 非线性~$b = 0$、$upright(bold(x))^(*) = \[ pi \, 0 \]^T$ N/A N/A 线性化~$b = 0$、$upright(bold(x))^(*) = \[ 0 \, 0 \]^T$ 线性化~$b = 0$、$upright(bold(x))^(*) = \[ pi \, 0 \]^T$ 非线性~$b = 1$、$upright(bold(x))^(*) = \[ 0 \, 0 \]^T$ N/A N/A 非线性~$b = 1$、$upright(bold(x))^(*) = \[ pi \, 0 \]^T$ N/A N/A 线性化~$b = 1$、$upright(bold(x))^(*) = \[ 0 \, 0 \]^T$ 线性化~$b = 1$、$upright(bold(x))^(*) = \[ pi \, 0 \]^T$]

#enum(numbering: "(a)",
  [先看一个无阻尼摆 $b = 0$。以 #link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/exercises/attractivity_vs_stability.ipynb")[本笔记本] 为例，用 `plot_2d_phase_portrait` 函数在平衡点 $upright(bold(x))^(*)$ 附近绘制相图。非线性无阻尼摆李雅普诺夫意义下稳定吗？渐近稳定吗？指数稳定吗？推导无阻尼非线性摆在平衡点 $upright(bold(x))^(*)$ 附近的线性化。计算雅可比矩阵 $\[ frac(partial upright(bold(f)), partial upright(bold(x))) \]_(upright(bold(x)) = upright(bold(x))^(*))$ 的特征值，这两个特征值实部 $upright("sign") \( R e \( lambda_1 \) \)$、$upright("sign") \( R e \( lambda_2 \) \)$ 的符号是什么？利用相图，线性化系统 $dot(upright(bold(x))) = \[ frac(partial upright(bold(f)), partial upright(bold(x))) \]_(upright(bold(x)) = upright(bold(x))^(*)) \( upright(bold(x)) - upright(bold(x))^(*) \)$ 李雅普诺夫意义下稳定吗？指数稳定吗？],
  [现在考虑一个阻尼系数为 $b = 1$ 的摆。以#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/pend/exercises/attractivity_vs_stability.ipynb")[这个笔记本]为例，使用 `plot_2d_phase_portrait` 函数绘制平衡点 $upright(bold(x))^(*)$ 附近的相图。这个非线性阻尼摆是否在李雅普诺夫意义下稳定？是否渐近稳定？是否指数稳定？推导非线性阻尼摆在平衡点 $upright(bold(x))^(*)$ 附近的线性化。计算雅可比矩阵 $\[ frac(partial upright(bold(f)), partial upright(bold(x))) \]_(upright(bold(x)) = upright(bold(x))^(*))$ 的特征值，这两个特征值 $upright("sign") \( R e \( lambda_1 \) \)$、$upright("sign") \( R e \( lambda_2 \) \)$ 的实部符号分别是什么？利用相图判断，线性化系统 $dot(upright(bold(x))) = \[ frac(partial upright(bold(f)), partial upright(bold(x))) \]_(upright(bold(x)) = upright(bold(x))^(*)) \( x - upright(bold(x))^(*) \)$ 是否在李雅普诺夫意义下稳定？是否指数稳定？]
)
]

