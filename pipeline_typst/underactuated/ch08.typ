// 第 8 章 线性二次型调节器
#import "template.typ": *

#pagebreak(weak: true)

= 第 8 章 线性二次型调节器

一般而言，求解连续系统的动态规划问题非常困难，但在少数几个非常重要的特殊情形中，解却很容易获得。这些情形大多涉及线性动力学和凸代价（例如正定二次型代价）的各种变体。最简单的情形称为线性二次型调节器（LQR），其目标是使一个线性定常系统稳定到原点。

线性二次型调节器很可能是迄今为止最优控制理论中最重要、影响最深远的结果。本章将推导基本算法，并介绍若干有用的扩展。

== 8.1 基本推导

考虑一个以状态空间形式表示的线性定常系统，

#ueq($ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, $)

其无限时域代价函数为

#ueq($ J = integral_0^oo \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) \] d t \, quad upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq upright(bold(0)) \, upright(bold(R)) = upright(bold(R))^T succ 0 . $)

我们的目标是求出满足 HJB 的最优代价函数 $J^(*) \( upright(bold(x)) \)$：

#ueq($ forall upright(bold(x)) \, quad 0 = min_(upright(bold(u))) \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + frac(partial J^(*), partial upright(bold(x))) \( upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \) \] . $)

这里有一个重要步骤------众所周知，对于该问题，最优代价函数是二次函数。这一点很容易验证。我们选取如下形式：

#ueq($ J^(*) \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(S)) upright(bold(x)) \, quad upright(bold(S)) = upright(bold(S))^T succ.curly.eq 0 . $)

该函数的梯度为

#ueq($ frac(partial J^(*), partial upright(bold(x))) = 2 upright(bold(x))^T upright(bold(S)) . $)

由于我们通过构造已经保证 $min$ 中的各项是关于状态的二次函数且为凸函数（因为 $upright(bold(R)) succ 0$），因此可以通过求出这些项的梯度为零的位置来显式地取得最小值：

#ueq($ frac(partial, partial upright(bold(u))) = 2 upright(bold(u))^T upright(bold(R)) + 2 upright(bold(x))^T upright(bold(S)) upright(bold(B)) = 0 . $)

由此得到最优策略

#ueq($ upright(bold(u))^(*) = pi^(*) \( upright(bold(x)) \) = - upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) upright(bold(x)) = - upright(bold(K)) upright(bold(x)) . $)

将其代回 HJB 并化简，得到

#ueq($ 0 = upright(bold(x))^T \[ upright(bold(Q)) - upright(bold(S)) B R^(- 1) upright(bold(B))^T upright(bold(S)) + 2 upright(bold(S)) A \] upright(bold(x)) . $)

这里除 $2 upright(bold(S)) A$ 外，所有项都是对称的；但由于 $upright(bold(x))^T upright(bold(S)) A upright(bold(x)) = upright(bold(x))^T upright(bold(A))^T upright(bold(S)) upright(bold(x))$，我们可以写成

#ueq($ 0 = upright(bold(x))^T \[ upright(bold(Q)) - upright(bold(S)) B R^(- 1) upright(bold(B))^T upright(bold(S)) + upright(bold(S)) A + upright(bold(A))^T upright(bold(S)) \] upright(bold(x)) . $)

由于该条件必须对所有 $upright(bold(x))$ 成立，因此只需考虑矩阵方程

#ueq($ 0 = upright(bold(S)) upright(bold(A)) + upright(bold(A))^T upright(bold(S)) - upright(bold(S)) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) + upright(bold(Q)) . $)

这个极其重要的方程是#emph[代数黎卡提方程]的一种形式。注意，它关于 $upright(bold(S))$ 是二次的，因此求解并非易事；但众所周知，当且仅当系统是#link("acrobot.html#stabilizable")[可镇定的]时，该方程存在唯一的正定解。此外，即使对于高维问题，也有良好的数值方法可以求出该解。在 Drake 中调用 `(K,S) = LinearQuadraticRegulator(A,B,Q,R)` 即可同时获得最优策略和最优代价函数。

如果代价函数呈二次形式这一点看起来有些神秘，不妨考虑线性系统 $dot(upright(bold(x))) = \( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) upright(bold(x))$ 的解具有 $upright(bold(x)) \( t \) = e^(\( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) t) upright(bold(x)) \( 0 \)$ 的形式，并尝试将其代回积分代价函数。你会发现代价具有 $J = upright(bold(x))^T \( 0 \) upright(bold(S)) upright(bold(x)) \( 0 \)$ 的形式。

值得更仔细地考察最优策略的形式。由于价值函数表示代价函数，最优动作会尽可能快地使这一“地形”下降。事实上，$- upright(bold(S)) upright(bold(x))$ 的方向就是价值函数的最陡下降方向。然而，在状态空间中并非所有方向都能实现。$- upright(bold(B))^T upright(bold(S)) upright(bold(x))$ 恰好表示最陡下降方向在动作空间上的投影，也就是利用控制输入 $upright(bold(u))$ 能够实现的最陡下降方向。最后，矩阵 $upright(bold(R))^(- 1)$ 的预缩放会使下降方向产生偏置，以体现我们赋予不同控制输入的相对代价权重。需要注意的是，尽管这一解释很直观，我们所下降的坡度（在价值函数 $upright(bold(S))$ 中）是一个考虑了动力学和代价的#emph[长期]效应的函数。

#ubox("例", [二重积分器的 LQR])[
现在我们可以用 LQR 重现上一章中的 #link("dp.html#hjb_double_integrator")[HJB 示例]：

```python
import numpy as np
from pydrake.all import LinearQuadraticRegulator

# Define the double integrator's state space matrices.
A = np.array([[0, 1], [0, 0]])
B = np.array([[0], [1]])
Q = np.eye(2)
R = np.eye(1)

(K, S) = LinearQuadraticRegulator(A, B, Q, R)
print("K = " + str(K))
print("S = " + str(S))
```

与手工推导的示例一样，我们的数值求解得到

#ueq($ upright(bold(K)) = \[ 1 \, sqrt(3) \] \, #h(2em) upright(bold(S)) = mat(delim: "[", sqrt(3), 1; 1, sqrt(3)) . $)
]

=== 8.1.1 非线性系统的局部稳定

尽管我们主要关注非线性动力学，但 LQR 对我们仍然极其重要，因为它可以为非线性系统的最优控制解提供局部近似。给定非线性系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$，以及一个可镇定的工作点 $\( upright(bold(x))_0 \, upright(bold(u))_0 \)$，满足 $f \( upright(bold(x))_0 \, upright(bold(u))_0 \) = 0 .$，我们可以定义相对坐标系

#ueq($ macron(upright(bold(x))) = upright(bold(x)) - upright(bold(x))_0 \, quad macron(upright(bold(u))) = upright(bold(u)) - upright(bold(u))_0 \, $)

并观察到

#ueq($ dot(macron(upright(bold(x)))) = dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \) \, $)

我们可以用一阶泰勒展开将其近似为

#ueq($ dot(macron(upright(bold(x)))) approx f \( upright(bold(x))_0 \, upright(bold(u))_0 \) + frac(partial f \( upright(bold(x))_0 \, upright(bold(u))_0 \), partial upright(bold(x))) \( upright(bold(x)) - upright(bold(x))_0 \) + frac(partial f \( upright(bold(x))_0 \, upright(bold(u))_0 \), partial upright(bold(u))) \( upright(bold(u)) - upright(bold(u))_0 \) = upright(bold(A)) macron(upright(bold(x))) + upright(bold(B)) macron(upright(bold(u))) . $)

类似地，我们可以在误差坐标中定义二次代价函数，或者在工作点附近对非线性代价函数取一个（正定的）二阶近似（通过在代价函数中参数化 $J^(*)$ 的完整二次型，可以很容易地将代价函数中的线性项和常数项纳入推导，正如下文线性二次跟踪的推导所示）。

所得控制器具有形式 $macron(upright(bold(u)))^(*) = - upright(bold(K)) macron(upright(bold(x)))$，或

#ueq($ upright(bold(u))^(*) = upright(bold(u))_0 - upright(bold(K)) \( upright(bold(x)) - upright(bold(x))_0 \) . $)

为方便起见，Drake 允许你对大多数动力学系统（包括由许多子系统搭建的框图）调用 `controller = LinearQuadraticRegulator(system, context, Q, R)`；它会为你完成线性化。

#ubox("例", [体操机器人、小车-摆和四旋翼的 LQR])[
对于我们已经#link("acrobot.html")[针对多个模型系统描述过的]经典“平衡”问题，LQR 提供了一个非常令人满意的解决方案。这里再次给出包含这些示例的笔记本：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/acrobot.ipynb")[在 Colab 中打开笔记本]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/cartpole.ipynb")[在 Colab 中打开笔记本]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/planar_quadrotor.ipynb")[在 Colab 中打开笔记本]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/acrobot/quadrotor.ipynb")[在 Colab 中打开笔记本]

我觉得非常引人入胜的是，同样的推导（以及实际上完全相同的代码）竟然能够稳定如此多样的系统！
]

== 8.2 有限时域形式

回顾一下，有限时域问题的代价函数是随时间变化的，因此 HJB 充分性条件需要针对 $frac(partial J^(*), partial t)$ 增加一项。

#ueq($ forall upright(bold(x)) \, forall t in \[ t_0 \, t_f \] \, quad 0 = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial t) \] . $)

=== 8.2.1 有限时域 LQR

考虑由以下形式的线性时不变（LTI）状态空间方程描述的系统：

#ueq($ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, $)

以及一个有限时域代价函数 $J = h \( upright(bold(x)) \( t_f \) \) + integral_0^(t_f) ell \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t \,$，其中

#ueq($ h \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(Q))_f upright(bold(x)) \, quad upright(bold(Q))_f = upright(bold(Q))_f^T succ.curly.eq upright(bold(0))\
ell \( upright(bold(x)) \, upright(bold(u)) \) = upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) \, quad upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0 $)

写出 HJB，得到

#ueq($ 0 = min_(upright(bold(u))) \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + frac(partial J^(*), partial upright(bold(x))) \( upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \) + frac(partial J^(*), partial t) \] . $)

由于 $upright(bold(u))$ 上的二次型是正定的，我们可以通过令梯度为零来求最小值：

#ueq($ frac(partial, partial upright(bold(u))) = 2 upright(bold(u))^T upright(bold(R)) + frac(partial J^(*), partial upright(bold(x))) upright(bold(B)) = 0\
upright(bold(u))^(*) = pi^(*) \( upright(bold(x)) \, t \) = - 1 / 2 upright(bold(R))^(- 1) upright(bold(B))^T frac(partial J^(*), partial upright(bold(x)))^T $)

为了继续推导，我们需要研究代价函数 $J^(*) \( upright(bold(x)) \, t \)$ 的一种特定形式。让我们尝试如下形式的解：

#ueq($ J^(*) \( upright(bold(x)) \, t \) = upright(bold(x))^T upright(bold(S)) \( t \) upright(bold(x)) \, quad upright(bold(S)) \( t \) = upright(bold(S))^T \( t \) succ upright(bold(0)) . $)

在这种情况下，有

#ueq($ frac(partial J^(*), partial upright(bold(x))) = 2 upright(bold(x))^T upright(bold(S)) \( t \) \, quad frac(partial J *, partial t) = upright(bold(x))^T dot(upright(bold(S))) \( t \) upright(bold(x)) \, $)

因此

#ueq($ upright(bold(u))^(*) = pi^(*) \( upright(bold(x)) \, t \) = - upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) \( t \) upright(bold(x))\
0 = upright(bold(x))^T \[ upright(bold(Q)) - upright(bold(S)) \( t \) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) \( t \) + upright(bold(S)) \( t \) upright(bold(A)) + upright(bold(A))^T upright(bold(S)) \( t \) + dot(upright(bold(S))) \( t \) \] upright(bold(x)) . $)

因此，$upright(bold(S)) \( t \)$ 必须满足以下条件（称为连续时间#emph[微分黎卡提方程]）：

#ueq($ - dot(upright(bold(S))) \( t \) = upright(bold(S)) \( t \) upright(bold(A)) + upright(bold(A))^T upright(bold(S)) \( t \) - upright(bold(S)) \( t \) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) \( t \) + upright(bold(Q)) \, $)

以及终端条件

#ueq($ upright(bold(S)) \( t_f \) = upright(bold(Q))_f . $)

既然我们能够用最小化策略满足 HJB，就已经满足了充分性条件，并找到了最优策略和最优代价函数。

注意，前文所述的无限时域 LQR 解正是由 $dot(upright(bold(S))) \( t \) = 0$ 定义的该方程的稳态解。事实上，对于可镇定的系统，该方程（在时间反向意义下）是稳定的；正如预期，当时域趋于无穷时，有限时域解收敛于无限时域解。

#utodo[示例：展示双积分器示例中 tvlqr 解如何收敛到 tilqr 解，并将其与我们在上一章中做的价值迭代可视化联系起来。]

解 $upright(bold(S)) \( t \)$ 将通过数值积分得到。对于弱可镇定的系统（如#link("trajopt.html#perching")[栖停飞机]），我发现即使是带误差控制的积分，也可能导致严重的数值伪影，例如对称性或正定性丧失。为了获得更稳健的数值解，我们可以改为对 $upright(bold(S))$ 的某个分解形式进行积分，以确保这些性质得到保持。取 $upright(bold(S)) \( t \) = upright(bold(P)) \( t \) upright(bold(P))^T \( t \)$，并再次利用 $upright(bold(x))^T upright(bold(P)) dot(upright(bold(P)))^T upright(bold(x)) = upright(bold(x))^T dot(upright(bold(P))) upright(bold(P))^T upright(bold(x))$，我们可以写出黎卡提微分方程的“平方根形式”：

#ueq($ - dot(upright(bold(P))) \( t \) = upright(bold(A))^T upright(bold(P)) \( t \) - 1 / 2 upright(bold(S)) \( t \) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(P)) \( t \) + 1 / 2 upright(bold(Q)) upright(bold(P))^(- T) \( t \) \, quad upright(bold(P)) \( t_f \) = upright(bold(Q))_f^(1 / 2) . $)

这种形式要求 $upright(bold(P)) \( t \)$ 可逆，而这又要求 $upright(bold(Q))_f succ 0 .$

=== 8.2.2 时变 LQR

即使动力学由下式给出，上述推导仍然成立：

#ueq($ dot(upright(bold(x))) = upright(bold(A)) \( t \) upright(bold(x)) + upright(bold(B)) \( t \) upright(bold(u)) . $)

类似地，代价函数 $upright(bold(Q))$ 和 $upright(bold(R))$ 也可以随时间变化。这相当令人惊讶，因为线性时变系统是一类非常一般的系统。除了时间依赖关系如何引入之外，它基本上不需要任何假设；不过，如果 $upright(bold(A))$ 或 $upright(bold(B))$ 在时间上不连续，就必须采用适当的方法来精确积分该微分方程。

=== 8.2.3 非线性系统的局部轨迹稳定

时变 LQR 最强大的应用之一，是围绕非线性系统的标称轨迹进行线性化，并利用 LQR 设计轨迹控制器。这将与我们在#link("trajopt.html")[轨迹优化章节]中介绍的算法很好地衔接起来。

假设我们有一条定义在 $t in \[ t_1 \, t_2 \]$ 上的标称轨迹 $upright(bold(x))_0 \( t \) \, upright(bold(u))_0 \( t \)$。与定常情形下的分析类似，我们首先定义一个相对于该轨迹的局部坐标系：

#ueq($ macron(upright(bold(x))) \( t \) = upright(bold(x)) \( t \) - upright(bold(x))_0 \( t \) \, quad macron(upright(bold(u))) \( t \) = upright(bold(u)) \( t \) - upright(bold(u))_0 \( t \) . $)

于是有

#ueq($ dot(macron(upright(bold(x)))) = dot(upright(bold(x))) - dot(upright(bold(x)))_0 = f \( upright(bold(x)) \, upright(bold(u)) \) - f \( upright(bold(x))_0 \, upright(bold(u))_0 \) \, $)

我们可以再次用一阶泰勒展开将其近似为

#ueq($ dot(macron(upright(bold(x)))) approx f \( upright(bold(x))_0 \, upright(bold(u))_0 \) + frac(partial f \( upright(bold(x))_0 \, upright(bold(u))_0 \), partial upright(bold(x))) \( upright(bold(x)) - upright(bold(x))_0 \) + frac(partial f \( upright(bold(x))_0 \, upright(bold(u))_0 \), partial upright(bold(u))) \( upright(bold(u)) - upright(bold(u))_0 \) - f \( upright(bold(x))_0 \, upright(bold(u))_0 \) = upright(bold(A)) \( t \) macron(upright(bold(x))) + upright(bold(B)) \( t \) macron(upright(bold(u))) . $)

这与使用 LQR 稳定不动点非常相似，但存在一些重要区别。首先，线性化是时变的。其次，由于坐标系沿着轨迹移动，我们的线性化对于可行轨迹上的任意状态都有效，而不仅仅是不动点。

类似地，我们可以在误差坐标中定义二次代价函数，或者沿轨迹对非线性代价函数取一个（正定的）二阶近似（通过在参数化 $J^(*)$ 的完整二次型时纳入代价函数中的线性项和常数项，就可以轻松地将这些项纳入推导，正如下文线性二次型跟踪的推导所示）。

所得控制器具有 $macron(upright(bold(u)))^(*) = - upright(bold(K)) \( t \) macron(upright(bold(x)))$ 的形式，或者

#ueq($ upright(bold(u))^(*) = upright(bold(u))_0 \( t \) - upright(bold(K)) \( t \) \( upright(bold(x)) - upright(bold(x))_0 \( t \) \) . $)

Drake 提供了一个 #link("https://drake.mit.edu/doxygen_cxx/group__control.html#ga58307d2135757a498c434e96d7b99853")[`FiniteHorizonLinearQuadraticRegulator`] 方法；如果传入一个非线性系统，它会利用自动微分在适当的坐标系中为你完成线性化。

请记住，稳定性是关于时间趋于无穷时会发生什么的陈述。为了谈论镇定一条轨迹，这条轨迹必须对所有 $t in \[ t_1 \, oo \)$ 都有定义。可以做到这一点的方法是：考虑一条有限时间的轨迹，它在时刻 $t_2 gt.eq t_1$ 终止于一个可镇定的不动点，并在 $t gt.eq t_2$ 内保持在该不动点上。此时，有限时域黎卡提方程用无限时域 LQR 的解来初始化：$S \( t_2 \) = S_oo$，然后在轨迹的其余部分从 $t_2$ 向后积分到 $t_1$。#emph[现在]我们才可以说，我们已经#emph[镇定]了这条轨迹！

=== 8.2.4 线性二次最优跟踪

为了完整起见，我们考虑线性二次型调节器的一种稍更一般的形式。标准的 LQR 推导试图把系统驱动到零。现在考虑如下问题：

#ueq($ dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u))\
h \( upright(bold(x)) \) = \( upright(bold(x)) - upright(bold(x))_d \( t_f \) \)^T upright(bold(Q))_f \( upright(bold(x)) - upright(bold(x))_d \( t_f \) \) \, quad upright(bold(Q))_f = upright(bold(Q))_f^T succ.curly.eq 0\
ell \( upright(bold(x)) \, upright(bold(u)) \, t \) = \( upright(bold(x)) - upright(bold(x))_d \( t \) \)^T upright(bold(Q)) \( upright(bold(x)) - upright(bold(x))_d \( t \) \) + \( upright(bold(u)) - upright(bold(u))_d \( t \) \)^T upright(bold(R)) \( upright(bold(u)) - upright(bold(u))_d \( t \) \) \,\
upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0 $)

现在，猜一个解

#ueq($ J^(*) \( upright(bold(x)) \, t \) = upright(bold(x))^T upright(bold(S))_(x x) \( t \) upright(bold(x)) + 2 upright(bold(x))^T upright(bold(s))_x \( t \) + s_0 \( t \) \, quad upright(bold(S))_(x x) \( t \) = upright(bold(S))_(x x)^T \( t \) succ upright(bold(0)) . $)

此时，我们有

#ueq($ frac(partial J^(*), partial upright(bold(x))) = 2 upright(bold(x))^T upright(bold(S))_(x x) \( t \) + 2 upright(bold(s))_x^T \( t \) \, quad frac(partial J^(*), partial t) = upright(bold(x))^T dot(upright(bold(S)))_(x x) \( t \) upright(bold(x)) + 2 upright(bold(x))^T dot(upright(bold(s)))_x \( t \) + dot(s)_0 \( t \) . $)

利用 HJB，

#ueq($ 0 = min_(upright(bold(u))) \[ \( upright(bold(x)) - upright(bold(x))_d \( t \) \)^T upright(bold(Q)) \( upright(bold(x)) - upright(bold(x))_d \( t \) \) + \( upright(bold(u)) - upright(bold(u))_d \( t \) \)^T upright(bold(R)) \( upright(bold(u)) - upright(bold(u))_d \( t \) \) + frac(partial J^(*), partial upright(bold(x))) \( upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \) + frac(partial J^(*), partial t) \] \, $)

我们有

#ueq($ frac(partial, partial upright(bold(u))) = 2 \( upright(bold(u)) - upright(bold(u))_d \( t \) \)^T upright(bold(R)) + \( 2 upright(bold(x))^T upright(bold(S))_(x x) \( t \) + 2 upright(bold(s))_x^T \( t \) \) upright(bold(B)) = 0 \,\
upright(bold(u))^(*) \( t \) = upright(bold(u))_d \( t \) - upright(bold(R))^(- 1) upright(bold(B))^T \[ upright(bold(S))_(x x) \( t \) upright(bold(x)) + upright(bold(s))_x \( t \) \] $)

HJB 可以通过向后积分来满足

#ueq($ - dot(upright(bold(S)))_(x x) \( t \) = & upright(bold(Q)) - upright(bold(S))_(x x) \( t \) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S))_(x x) \( t \) + upright(bold(S))_(x x) \( t \) upright(bold(A)) + upright(bold(A))^T upright(bold(S))_(x x) \( t \)\
- dot(upright(bold(s)))_x \( t \) = & - upright(bold(Q)) upright(bold(x))_d \( t \) + \[ upright(bold(A))^T - upright(bold(S))_(x x) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T \] upright(bold(s))_x \( t \) + upright(bold(S))_(x x) \( t \) upright(bold(B)) upright(bold(u))_d \( t \)\
- dot(s)_0 \( t \) = & upright(bold(x))_d \( t \)^T upright(bold(Q)) upright(bold(x))_d \( t \) - upright(bold(s))_x^T \( t \) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(s))_x \( t \) + 2 upright(bold(s))_x \( t \)^T upright(bold(B)) upright(bold(u))_d \( t \) \, $)

从终端条件出发

#ueq($ upright(bold(S))_(x x) \( t_f \) = & upright(bold(Q))_f\
upright(bold(s))_x \( t_f \) = & - upright(bold(Q))_f upright(bold(x))_d \( t_f \)\
s_0 \( t_f \) = & upright(bold(x))_d^T \( t_f \) upright(bold(Q))_f upright(bold(x))_d \( t_f \) . $)

注意，$upright(bold(S))_(x x)$ 的解与更简单的 LQR 推导中的解相同，并且是对称的（正如我们所假设的）。还要注意，$s_0 \( t \)$ 对控制没有影响（甚至没有间接影响），因此通常可以忽略。

关于二次型有一个简短的观察，可能对调试有帮助。我们知道 $J \( upright(bold(x)) \, t \)$ 必须是一致正的。这等价于 $upright(bold(S))_(x x) succ 0$ 和 $s_0 > upright(bold(s))_x^T upright(bold(S))_(x x)^(- 1) upright(bold(s))_x$，它们来自在由 $\[ frac(partial J^(*) \( upright(bold(x)) \, t \), partial upright(bold(x))) \]_(upright(bold(x)) = upright(bold(x))_(m i n) \( t \)) = 0$ 定义的 $upright(bold(x))_(m i n) \( t \)$ 处对该函数求值。

#utodo[在一个例子上测试这一点，统一我的记号（s(t)^T 与 s^T(t) 等等）]

=== 8.2.5 线性终端边值问题

有限时域 LQR 的表述可以通过设置一个无穷大的 $upright(bold(Q))_f$ 来施加严格的终端边界条件。然而，从无穷大的初始条件出发向后积分黎卡提方程并不太实用。为了绕过这一点，让我们考虑求解 $upright(bold(P)) \( t \) = upright(bold(S)) \( t \)^(- 1)$。利用矩阵关系 $frac(d upright(bold(S))^(- 1), d t) = - upright(bold(S))^(- 1) frac(d upright(bold(S)), d t) upright(bold(S))^(- 1)$，我们有：

#ueq($ - dot(upright(bold(P))) \( t \) = - upright(bold(P)) \( t \) upright(bold(Q)) P \( t \) + upright(bold(B)) R^(- 1) upright(bold(B)) - upright(bold(A)) P \( t \) - upright(bold(P)) \( t \) upright(bold(A))^T \, $)

终端条件为

#ueq($ upright(bold(P)) \( t_f \) = 0 . $)

这个黎卡提方程可以按时间向后积分以求得解。

非常有趣且强大的一点是：如果选择 $upright(bold(Q)) = 0$，从而不对时刻 $T$ 之前的轨迹施加位置代价，那么这个逆黎卡提方程就变成一个可以显式求解的线性常微分方程。（待补：% add explicit solution here）这些关系在可控性格拉姆矩阵（Grammian）的推导中会被用到，但这里我们用它们来设计反馈控制器。

== 8.3 变体与推广

=== 8.3.1 离散时间黎卡提方程

上述几乎所有结果在离散时间系统中都有自然的对应形式。而且，在下面及后续章节将要讨论的模型预测控制（MPC）情境中，离散时间版本往往更容易理解。

考虑离散时间动力学：

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] \, $)

并且我们希望最小化

#ueq($ min sum_(n = 0)^(N - 1) upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \] + upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \] \, #h(2em) upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0 . $)

代价函数由下式给出：

#ueq($ J \( upright(bold(x)) \, n - 1 \) = min_(upright(bold(u))) upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) + J \( upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, n \) . $)

如果我们再次取

#ueq($ J \( upright(bold(x)) \, n \) = upright(bold(x))^T upright(bold(S)) \[ n \] upright(bold(x)) \, quad upright(bold(S)) \[ n \] = upright(bold(S))^T \[ n \] succ 0 \, $)

那么有

#ueq($ upright(bold(u))^(*) \[ n \] = - upright(bold(K)) \[ n \] upright(bold(x)) \[ n \] = - \( upright(bold(R)) + upright(bold(B))^T upright(bold(S)) \[ n \] upright(bold(B)) \)^(- 1) upright(bold(B))^T upright(bold(S)) \[ n \] upright(bold(A)) upright(bold(x)) \[ n \] \, $)

从而得到

#ueq($ upright(bold(S)) \[ n - 1 \] = upright(bold(Q)) + upright(bold(A))^T upright(bold(S)) \[ n \] upright(bold(A)) - \( upright(bold(A))^T upright(bold(S)) \[ n \] upright(bold(B)) \) \( upright(bold(R)) + upright(bold(B))^T upright(bold(S)) \[ n \] upright(bold(B)) \)^(- 1) \( upright(bold(B))^T upright(bold(S)) \[ n \] upright(bold(A)) \) \, quad upright(bold(S)) \[ N \] = 0 \, $)

这就是著名的#emph[黎卡提差分方程]。无限时域 LQR 解由该方程的（正定）不动点给出：

#ueq($ upright(bold(S)) = upright(bold(Q)) + upright(bold(A))^T upright(bold(S)) upright(bold(A)) - \( upright(bold(A))^T upright(bold(S)) upright(bold(B)) \) \( upright(bold(R)) + upright(bold(B))^T upright(bold(S)) upright(bold(B)) \)^(- 1) \( upright(bold(B))^T upright(bold(S)) upright(bold(A)) \) . $)

与连续时间情形一样，这个方程非常重要，因此我们有专门的数值方法来求解这个离散时间代数黎卡提方程（DARE）。当你对一个仅具有离散状态且具有单一周期时间步长的系统求值 `LinearQuadraticRegulator` 方法时，Drake 会自动调用这些数值方法。

#ubox("例", [离散时间与连续时间 LQR])[
你可以在以下笔记本中探索离散时间与连续时间表述之间的关系：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lqr/continuous_vs_discrete_time.ipynb")[在 Colab 中打开笔记本]
]

在强化学习中，人们通常会考虑无限时域的“折扣”代价：$min sum_(n = 0)^oo gamma^n \( upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \] + upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \] \) .$ 最优控制器为

#ueq($ upright(bold(u))^(*) = - gamma \( upright(bold(R)) + gamma upright(bold(B))^T upright(bold(S)) upright(bold(B)) \)^(- 1) upright(bold(B))^T upright(bold(S)) upright(bold(A)) upright(bold(x)) . $)

相应的黎卡提方程为

#ueq($ upright(bold(S)) = upright(bold(Q)) + gamma upright(bold(A))^T upright(bold(S)) upright(bold(A)) - gamma^2 \( upright(bold(A))^T upright(bold(S)) upright(bold(B)) \) \( upright(bold(R)) + gamma upright(bold(B))^T upright(bold(S)) upright(bold(B)) \)^(- 1) \( upright(bold(B))^T upright(bold(S)) upright(bold(A)) \) \, $)

其解可以通过 `DiscreteAlgebraicRiccatiEquation`$\( sqrt(gamma) upright(bold(A)) \, upright(bold(B)) \, upright(bold(Q)) \, 1 / gamma upright(bold(R)) \) .$ 求得

#ubox("例", [通过拟合价值迭代实现 LQR])[
在动态规划一章中，我们介绍了用于#link("dp.html#function_approximation")[利用函数逼近器近似价值函数]的通用工具。我认为，看看这些工具在 LQR 中如何发挥作用尤其具有启发性。让我们考虑离散时间、无限时域、带折扣的情形。

对于 LQR，我们知道最优价值函数将采用二次形式，$upright(bold(x))^T upright(bold(S)) upright(bold(x)) .$ 尽管它关于 $upright(bold(x))$ 是二次的，但这种形式关于参数 $upright(bold(S))$ 是线性的。我们可以利用拟合价值迭代的一些专门工具，配合#emph[线性函数逼近器]。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lqr/value_iteration.ipynb")[在 Colab 中打开笔记本]

我在笔记本中包含了价值迭代更新的两个版本------一个在 $upright(bold(x))$ 和 $upright(bold(u))$ 上采样，另一个只在 $upright(bold(x))$ 上采样，并使用 LQR 策略（由当前估计的代价函数给出）来确定 $upright(bold(u))$。当 $gamma arrow.r 1$ 时，两者的差别并不微妙。看看吧！

我们必须记住，黎卡提方程有多个解------LQR 问题的解是（唯一的）正定解。但也存在非正定解，它们会导致控制器不稳定------这些解确实能使贝尔曼残差为零。黎卡提方程的每一个解都是（拟合）价值迭代更新的不动点，但只有正定解才是该算法的稳定不动点。

为了说明这一点，写成 $hat(J) \( upright(bold(x)) \) = upright(bold(x))^T \( upright(bold(S))^(*) + upright(bold(Delta)) \) upright(bold(x))$，其中 $upright(bold(S))^(*)$ 是黎卡提方程的任意一个解，而 $upright(bold(Delta))$ 是一个小的偏差矩阵。如果我们写出通过拟合价值迭代更新得到的误差动力学，就可以看到

#ueq($ upright(bold(Delta))_(i + 1) = \( upright(bold(A)) - upright(bold(B)) upright(bold(K))_i \)^T upright(bold(Delta))_i \( upright(bold(A)) - upright(bold(B)) upright(bold(K))_i \) \, $)

其中 $upright(bold(K))_i$ 是由 $upright(bold(S))_i = upright(bold(S))^(*) + upright(bold(Delta))_i approx upright(bold(K))^(*) .$ 给出的最优控制器。当且仅当 $\( upright(bold(A)) - upright(bold(B)) upright(bold(K))^(*) \)$ 稳定时，该误差才收敛到零，而这只有在 $upright(bold(S))^(*) succ 0$ 时才会发生。

不妨在代码中尝试许多不同的初始 $upright(bold(S))$，亲自验证这一点。
]

=== 8.3.2 带输入和状态约束的 LQR

线性最优控制的一个自然扩展，是考虑对输入或状态轨迹施加严格约束。最常见的是线性不等式约束，例如 $forall n \, \| upright(bold(u)) \[ n \] \| lt.eq 1$ 或 $forall n \, upright(bold(x)) \[ n \] gt.eq - 2$（形如 $upright(bold(C)) x + upright(bold(D)) u lt.eq upright(bold(e))$ 的任何线性约束都可以用相同的工具求解）。关于这个问题的离散时间情形，人们已经知道很多，但其计算量明显大于无约束情形。我们几乎总是放弃以闭式形式求出最优控制策略，而是针对特定的初始条件 $upright(bold(x)) \[ 0 \]$，在某个有限时域内求出最优控制轨迹 $upright(bold(u)) \[ dot.op \]$。幸运的是，这个问题是一个凸优化问题，我们往往能够快速且足够可靠地求解它，从而在每个时间步都进行求解，实际上把运动规划算法变成了反馈控制器；这一思想以模型预测控制（MPC）闻名。我们将在#link("trajopt.html")[轨迹优化章节]中给出详细内容。

=== 8.3.3 流形上的 LQR

一个确实具有闭式解的重要情形，是带线性#emph[等式]约束的 LQR。这在利用运动学约束稳定机器人时尤其相关，例如闭环运动链；四杆机构中会出现这种约束，甚至在双脚着地的双足机器人线性化时也会出现。

我们的表述如下：除了线性动力学（连续时间或离散时间）之外，我们还有一个形如 $upright(bold(F)) upright(bold(x)) = 0 \,$ 的线性等式约束，其中 $upright(bold(F)) in bb(R)^(\( n - d \) times n) .$ 构造矩阵 $upright(bold(P)) in bb(R)^(d times n)$，使其构成 $upright(bold(F)) \,$ 零空间的标准正交基，使得

#ueq($ upright(bold(P)) P^T = upright(bold(I))^(d times d) \, quad upright(bold(P)) F^T = upright(bold(0))^(d times \( n - d \)) . $)

于是对任意 $upright(bold(x))$，我们都可以写成 $upright(bold(x)) = upright(bold(P))^T upright(bold(y)) + upright(bold(F))^T upright(bold(z)) \,$，其中 $upright(bold(y)) in bb(R)^d$ 和 $upright(bold(z)) in bb(R)^(n - d) .$ 为某些量。然而，由这些约束可知 $upright(bold(F)) upright(bold(x)) = upright(bold(z)) = 0 .$。我们不是用 LQR 去镇定 $upright(bold(x))$，而是要镇定 $upright(bold(y))$，使用如下给出的投影后的代价与动力学

#ueq($ upright(bold(A))_(upright(bold(y))) = upright(bold(P)) upright(bold(A))_(upright(bold(x))) upright(bold(P))^T \, #h(2em) upright(bold(B))_(upright(bold(y))) = upright(bold(P)) upright(bold(B))_(upright(bold(x))) \, #h(2em) upright(bold(Q))_(upright(bold(y))) = upright(bold(P)) upright(bold(Q))_(upright(bold(x))) upright(bold(P))^T $)

其中 $upright(bold(A))_(upright(bold(x))) \, upright(bold(B))_(upright(bold(x))) \,$ 和 $upright(bold(Q))_(upright(bold(x)))$ 是全坐标模型中的矩阵。我之所以选择这样写，是因为它在离散时间和连续时间下的形式是相同的。由此得到的代价函数为 $upright(bold(S))_(upright(bold(x))) = upright(bold(P))^T upright(bold(S))_y upright(bold(P))$，控制器为 $upright(bold(K))_(upright(bold(x))) = upright(bold(K))_(upright(bold(y))) upright(bold(P)) \,$，其中 $upright(bold(K))_y \, upright(bold(S))_y$ 是 $upright(bold(y)) .$ 中约化 LQR 问题的解

更一般地，对于带有非线性等式约束的非线性系统，我们可以同时对系统动力学和约束进行线性化，然后应用上面的推导。\[90\], IIIb 给出了时变 LQR 的版本，它可以自然地得到。

#ubox("例", [让 Segway 保持平衡])[
一个很好的例子是在 $x - z$ 平面内让一个 #link("https://en.wikipedia.org/wiki/Segway")[Segway] 保持平衡的任务。在 3D 中，既可以考虑 Segway 的非完整轮子，也可以把它变成一个 #link("https://en.wikipedia.org/wiki/Ballbot")[Ballbot]。就仿真而言，只需构造地面、球和机器人，并赋予合适的碰撞几何，然后把它放进 `MultibodyPlant` 中即可。球与地面之间的摩擦接触会产生预期的动力学。

设计 LQR 控制器则是另一回事。我们对浮动基座使用 `PlanarJoint`，这给了我们 4 个自由度：$\[ x \, z \, theta_(b a l l) \, theta_(b o t - b a l l) \] .$。如果对这个模型线性化并调用 LQR，LQR 调用会失败，因为#emph[系统在全坐标下不是可镇定的]。第一个原因很容易看出：执行器无法改变 $z$，即球的竖直位置。也许更微妙的原因是，球在地面上无滑滚动带来了一个（完整）约束：$x = - r theta_(b a l l) \,$，其中 $r$ 是球的半径。

我会使用一个简单的实现“技巧”。在代码中，我不去处理球的静止穿透深度，而是决定完全移除竖直自由度，用 $x$ 的移动关节和 $theta_(b a l l)$ 的转动关节来替代浮动基座的 `PlanarJoint`。我对其进行了配置，使球产生足够的穿透，从而让地面法向力足够大，使摩擦锥能够支撑滚动所需的水平摩擦力。这实际上通过构造实现了 $z$ 约束（完全移除了该自由度）。

为了使用 LQR，我们将约束 $x = - r theta_(b a l l)$ 及其隐含的 $dot(x) = - r dot(theta)_(b a l l)$ 写成

#ueq($ upright(bold(F)) x = mat(delim: "[", 1, r, 0, 0, 0, 0; 0, 0, 0, 1, r, 0) upright(bold(x)) = 0 $)

零空间矩阵 $upright(bold(P))$ 可以通过数值方法求得，但在这里，通过观察就能足够简单地得到它，

#ueq($ upright(bold(P)) = mat(delim: "[", r / sqrt(1 + r^2), - 1 / sqrt(1 + r^2), 0, 0, 0, 0; 0, 0, 1, 0, 0, 0; 0, 0, 0, r / sqrt(1 + r^2), - 1 / sqrt(1 + r^2), 0; 0, 0, 0, 0, 0, 1) . $)

我们可以通过对 `MultibodyPlant` 动力学进行线性化来得到矩阵 $upright(bold(A))_x in bb(R)^(6 times 6) \, upright(bold(B))_x in bb(R)^(6 times 1)$。然后，我们将使用投影后的矩阵调用 LQR。注意，我们将使用 `MultibodyPlant` 的离散时间动力学模式（通过向构造函数传入非零的 `time_step`），因为离散时间动力学引擎包含了我们最先进、最鲁棒的接触仿真算法。

重要的是，虽然我们使用降阶模型设计 LQR 控制器，但可以直接在原始模型上运行该控制器。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lqr/ballbot.ipynb")[在 Colab 中打开笔记本]

#utodo[插入赛格威平衡动画]
]

=== 8.3.4 隐式形式线性系统的 LQR

考虑一个由状态空间方程给出的线性系统，

#ueq($ upright(bold(E)) dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, $)

其中 $upright(bold(E))$ 可能可逆，也可能不可逆。我们将该模型视为“隐式形式”，并将在下一章中更详细地讨论隐式形式的使用，以及它们与机械系统的紧密联系，#link("lyapunov.html#implicit")[见下一章]。在可镇定性和可检测性条件下\[91\]，标准无限时域 LQR 代价函数的解为

#ueq($ J^(*) \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(E))^T upright(bold(S)) upright(bold(E)) upright(bold(x)) \, #h(2em) upright(bold(u))^(*) = - upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) upright(bold(E)) upright(bold(x)) \, $)

其中 $upright(bold(S))$ 是广义黎卡提方程的正定解：

#ueq($ upright(bold(E))^T upright(bold(S)) upright(bold(A)) + upright(bold(A)) upright(bold(S)) upright(bold(E))^T - upright(bold(E))^T upright(bold(S)) upright(bold(B)) upright(bold(R))^(- 1) upright(bold(B))^T upright(bold(S)) upright(bold(E)) + upright(bold(Q)) = 0 . $)

离散时间形式可以类似地得到。

=== 8.3.5 作为凸优化的 LQR

也可以使用线性矩阵不等式（LMI）来设计 LQR 增益。我会将推导推迟到介绍 LQR 的策略梯度观点时再进行，因为 LMI formulation 基于对基本策略评估准则进行变量替换。如果你想提前了解，可以在#link("policy_search.html#lqr_lmi")[这里]找到该 formulation。

求解代数黎卡提方程仍然是计算 LQR 解的首选方法。但值得注意的是，我们也可以通过凸优化来计算它。这不仅能加深我们的理解，还有助于推广基本的 LQR 解（例如用于#link("lyapunov.html#common-lyapunov-linear")[鲁棒镇定]），或者将 LQR 增益的求解作为更大规模优化问题的一部分联合进行。

=== 8.3.6 通过最小二乘求解有限时域 LQR

我们也可以通过优化来获得离散时间有限时域 LQR 问题（包括时变或跟踪形式）的解------在这种情况下，它实际上可以简化为一个简单的最小二乘问题。本节的介绍可以看作控制理论中 #link("https://en.wikipedia.org/wiki/Youla%E2%80%93Kucera_parametrization")[Youla 参数化]（有时称为“Q-参数化”）的一种简单实现。这里所给形式的一些小改动，在 LQR 的极小化极大变体（优化最坏情况下的性能）中起着重要作用，我们将在鲁棒控制一章中讨论这些内容（例如 \[92, 93\]）。

首先，让我们认识到，默认的参数化并不是凸的。给定

#ueq($ min sum_(n = 0)^(N - 1) upright(bold(x))^T \[ n \] upright(bold(Q)) upright(bold(x)) \[ n \] + upright(bold(u))^T \[ n \] upright(bold(R)) upright(bold(u)) \[ n \] \, #h(2em) upright(bold(Q)) = upright(bold(Q))^T succ.curly.eq 0 \, upright(bold(R)) = upright(bold(R))^T succ 0\
upright("subject to") quad upright(bold(x)) \[ n + 1 \] = upright(bold(A)) upright(bold(x)) \[ n \] + upright(bold(B)) upright(bold(u)) \[ n \] \,\
upright(bold(x)) \[ 0 \] = upright(bold(x))_0 $)

如果我们希望在如下形式的控制器中搜索

#ueq($ upright(bold(u)) \[ n \] = upright(bold(K))_n upright(bold(x)) \[ n \] \, $)

那么我们得到

#ueq($ upright(bold(x)) \[ 1 \] & = upright(bold(A)) upright(bold(x))_0 + upright(bold(B)) upright(bold(K))_0 upright(bold(x))_0 \,\
upright(bold(x)) \[ 2 \] & = upright(bold(A)) \( upright(bold(A)) + upright(bold(B)) K_0 \) upright(bold(x))_0 + upright(bold(B)) K_1 \( upright(bold(A)) + upright(bold(B)) K_0 \) upright(bold(x))_0\
upright(bold(x)) \[ n \] & = \( product_(i = 0)^(n - 1) \( upright(bold(A)) + upright(bold(B)) K_i \) \) upright(bold(x))_0 $)

如你所见，代价函数中的 $upright(bold(x)) \[ n \]$ 项包含决策变量之间的乘积，从而导致目标函数非凸。技巧在于对决策变量重新参数化，并将反馈写成如下形式：

#ueq($ upright(bold(u)) \[ n \] = tilde(upright(bold(K)))_n upright(bold(x))_0 \, $)

从而得到

#ueq($ upright(bold(x)) \[ 1 \] & = upright(bold(A)) upright(bold(x))_0 + upright(bold(B)) tilde(upright(bold(K)))_0 upright(bold(x))_0 \,\
upright(bold(x)) \[ 2 \] & = upright(bold(A)) \( upright(bold(A)) + upright(bold(B)) tilde(upright(bold(K)))_0 \) upright(bold(x))_0 + upright(bold(B)) tilde(upright(bold(K)))_1 upright(bold(x))_0\
upright(bold(x)) \[ n \] & = \( upright(bold(A))^n + sum_(i = 0)^(n - 1) upright(bold(A))^(n - i - 1) upright(bold(B)) tilde(upright(bold(K)))_i \) upright(bold(x))_0 $)

现在，所有决策变量 $tilde(upright(bold(K)))_i$ 在 $upright(bold(x)) \[ n \]$ 的解中都线性出现，因此在目标函数中以（凸）二次形式出现。

我们仍然有一个依赖于 $upright(bold(x))_0$ 的目标函数，但我们希望找到对所有 $upright(bold(x))_0$ 都最优的 $tilde(upright(bold(K)))_i$。为此，我们先从对 $tilde(upright(bold(K)))_i$ 求目标函数的梯度开始，分析这个最小二乘问题的最优性条件，得到

#ueq($ upright(bold(x))_0 upright(bold(x))_0^T \( tilde(upright(bold(K)))_i^T \( upright(bold(R)) + sum_(m = i + 1)^(N - 1) upright(bold(B))^T \( upright(bold(A))^(m - i - 1) \)^T upright(bold(Q)) A^(m - i - 1) upright(bold(B)) \) + sum_(m = i + 1)^(N - 1) \( upright(bold(A))^m \)^T upright(bold(Q)) A^(m - i - 1) upright(bold(B)) \) . $)

我们可以通过求解如下#emph[线性]矩阵方程，使该最优性条件对所有 $upright(bold(x))_0$ 都成立：

#ueq($ tilde(upright(bold(K)))_i^T \( upright(bold(R)) + sum_(m = i + 1)^(N - 1) upright(bold(B))^T \( upright(bold(A))^(m - i - 1) \)^T upright(bold(Q)) A^(m - i - 1) upright(bold(B)) \) + sum_(m = i + 1)^(N - 1) \( upright(bold(A))^m \)^T upright(bold(Q)) A^(m - i - 1) upright(bold(B)) = 0 . $)

我们总能求出 $tilde(upright(bold(K)))_i$，因为它乘以的是一个（对称）正定矩阵（该矩阵是一个正定矩阵与多个半正定矩阵之和），而该矩阵总是可逆的。

如果需要恢复原始的 $upright(bold(K))_i$ 参数，可以通过以下方式递归提取：

#ueq($ tilde(upright(bold(K)))_0 & = upright(bold(K))_0 \,\
tilde(upright(bold(K)))_n & = upright(bold(K))_n product_(i = 0)^(n - 1) \( upright(bold(A)) + upright(bold(B)) K_i \) \, #h(2em) 0 < n lt.eq N - 1 . $)

但通常这其实没有必要。在某些应用中，只需知道 LQR 控制下的性能代价，或者通过基于扰动的反馈（我已在鲁棒控制章节中承诺介绍）显式处理对扰动的响应。毕竟，我们在这里写出的问题表述没有提及扰动，它假设模型是完美的，并且控制 $tilde(upright(bold(K)))_n upright(bold(x))_0$ 与 $upright(bold(K))_n upright(bold(x)) \[ n \]$ 一样适合实际部署。

“系统级综合”（System-Level Synthesis，SLS）是一种重要且略有不同的方法，它直接优化#emph[闭环响应]\[94\]。尽管 SLS 是一种非常通用的工具，但对于我们这里考虑的特定表述，它可归结为引入额外的决策变量 $upright(bold(Phi))_i$，使得

#ueq($ upright(bold(x)) \[ n \] = upright(bold(Phi))_n upright(bold(x)) \[ 0 \] \, $)

并将上述优化写为

#ueq($ min_(tilde(upright(bold(K)))_(*) \, upright(bold(Phi))_(*)) sum_(n = 0)^(N - 1) upright(bold(x))^T \[ 0 \] \( upright(bold(Phi))_n^T upright(bold(Q)) Phi_n + tilde(upright(bold(K)))_n^T upright(bold(R)) tilde(upright(bold(K)))_n \) upright(bold(x)) \[ 0 \] \,\
upright("subject to") #h(2em) forall n \, quad upright(bold(Phi))_(n + 1) = upright(bold(A)) Phi_n + upright(bold(B)) tilde(upright(bold(K)))_n . $)

同样，如果我们只想求解简单情形，这里介绍的算法不如求解黎卡提方程高效；但如果希望将 LQR 综合与其他目标函数或约束结合起来，它们就会变得非常强大。例如，如果我们想加入一些稀疏性约束（例如强制 $tilde(upright(bold(K)))_i$ 的某些元素为零），那么就可以在满足线性等式约束 \[95\] 的条件下求解该二次优化问题。

=== 8.3.7 最小时间 LQR

即将推出。基本结果可在 \[96\] 中找到，一些机器人应用实例见 \[97, 98\]。对于离散时间系统，\[63\] 提出了一种新的计算方法。

=== 8.3.8 参数化黎卡提方程

当我们基于非线性系统（围绕某个工作状态或轨迹）的线性化来设计 LQR 控制器时，一个有趣的问题是：当标称点（或轨迹）改变时，LQR 解会如何变化？如果非线性动力学是光滑的，解是否也会光滑地变化？

答案是肯定的------黎卡提解确实会光滑地变化，而且只要稍作努力，对 $upright(bold(A))$ 和 $upright(bold(B))$ 矩阵作泰勒近似，就可以得到它的局部变化 \[99\]。

#utodo[具有二进制输入的 LQR。https:\/\/www.mit.edu/\~parrilo/ecc03\_course/02\_qcqp.pdf]

== 8.4 习题

#ubox("习题 1", [在 Drake 框图上实现 LQR])[
为了帮助你进一步熟悉 Drake，#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lqr/exercises/drake_diagrams.ipynb")[这个笔记本]中的习题将引导你完成构建 Drake Diagram（系统框图）并为其设计 LQR 控制器的过程。System（系统）和 Diagram（框图）是我们编写模块化代码来描述动力学系统的方式，而基于 System 抽象来实现 LQR 等算法会变得非常强大。
]

== 8.5 注释

=== 8.5.1 有限时域 LQR 的推导（一般形式）

为完整起见，这里给出连续时间有限时域 LQR 的完整推导，涵盖所有细节。

考虑一个时变仿射（近似）连续时间动力学系统，其状态空间形式为：

#ueq($ dot(upright(bold(x))) = upright(bold(A)) \( t \) upright(bold(x)) + upright(bold(B)) \( t \) upright(bold(u)) + upright(bold(c)) \( t \) \, $)

以及采用一般二次型形式的运行代价函数：

#ueq($ ell \( t \, upright(bold(x)) \, upright(bold(u)) \) = mat(delim: "[", upright(bold(x)); 1)^T upright(bold(Q)) \( t \) mat(delim: "[", upright(bold(x)); 1) + mat(delim: "[", upright(bold(u)); 1)^T upright(bold(R)) \( t \) mat(delim: "[", upright(bold(u)); 1) + 2 upright(bold(x))^T upright(bold(N)) \( t \) upright(bold(u)) \,\
forall t in \[ t_0 \, t_f \] \, quad upright(bold(Q)) = mat(delim: "[", upright(bold(Q))_(x x), upright(bold(q))_x; upright(bold(q))_x^T, q_0) \, upright(bold(Q))_(x x) succ.curly.eq 0 \, quad upright(bold(R)) \( t \) = mat(delim: "[", upright(bold(R))_(u u), upright(bold(r))_u; upright(bold(r))_u^T, r_0) \, upright(bold(R))_(u u) succ 0 . $)

我们很容易想到要求代价始终为正，例如施加形如 $r_0 - upright(bold(r))_u^T upright(bold(R))_(u u)^(- 1) upright(bold(r))_u gt.eq 0$ 的条件，但在有限时域情形下，这实际上并非必要。

注意，我们关于 LQR“最优跟踪”的推导符合这一形式，因为我们总可以写成

#ueq($ \( upright(bold(x)) - upright(bold(x))_d \( t \) \)^T upright(bold(Q))_t \( upright(bold(x)) - upright(bold(x))_d \( t \) \) + \( upright(bold(u)) - upright(bold(u))_d \( t \) \)^T upright(bold(R))_t \( upright(bold(u)) - upright(bold(u))_d \( t \) \) + 2 \( upright(bold(x)) - upright(bold(x))_d \( t \) \)^T upright(bold(N))_t \( upright(bold(u)) - upright(bold(u))_d \( t \) \) \, $)

只需取

#ueq($ upright(bold(Q))_(x x) = upright(bold(Q))_t \, quad upright(bold(q))_x = - upright(bold(Q))_t upright(bold(x))_d - upright(bold(N))_t upright(bold(u))_d \, quad q_0 = upright(bold(x))_d^T upright(bold(Q))_t upright(bold(x))_d + 2 upright(bold(x))_d^T upright(bold(N))_t upright(bold(u))_d \,\
upright(bold(R))_(u u) = upright(bold(R))_t \, quad upright(bold(r))_u = - upright(bold(R))_t upright(bold(u))_d - upright(bold(N))_t^T upright(bold(x))_d \, quad r_0 = upright(bold(u))_d^T upright(bold(R))_t upright(bold(u))_d \, quad upright(bold(N)) = upright(bold(N))_t . $)

当然，我们也可以添加一个二次型终端代价，其中 $upright(bold(Q))_f$。让我们寻找如下形式的正二次、时变代价函数：

#ueq($ J \( t \, upright(bold(x)) \) = mat(delim: "[", upright(bold(x)); 1)^T upright(bold(S)) \( t \) mat(delim: "[", upright(bold(x)); 1) \, quad upright(bold(S)) \( t \) = mat(delim: "[", upright(bold(S))_(x x), upright(bold(s))_x; upright(bold(s))_x^T, s_0) \, upright(bold(S))_(x x) succ.curly.eq 0 \,\
frac(partial J, partial upright(bold(x))) = 2 upright(bold(x))^T upright(bold(S))_(x x) + 2 upright(bold(s))_x^T \, quad frac(partial J, partial t) = mat(delim: "[", upright(bold(x)); 1)^T dot(upright(bold(S))) mat(delim: "[", upright(bold(x)); 1) . $)

展开 HJB：

#ueq($ min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J, partial upright(bold(x))) \[ upright(bold(A)) \( t \) upright(bold(x)) + upright(bold(B)) \( t \) upright(bold(u)) + upright(bold(c)) \( t \) \] + frac(partial J, partial t) \] = 0 \, $)

我们可以通过下式求出使代价最小的 $upright(bold(u))$：

#ueq($ frac(partial, partial upright(bold(u))) = 2 upright(bold(u))^T upright(bold(R))_(u u) + 2 upright(bold(r))_u^T + 2 upright(bold(x))^T upright(bold(N)) + \( 2 upright(bold(x))^T upright(bold(S))_(x x) + 2 upright(bold(s))_x^T \) upright(bold(B)) = 0\
upright(bold(u))^(*) = - upright(bold(R))_(u u)^(- 1) mat(delim: "[", upright(bold(N)) + upright(bold(S))_(x x) upright(bold(B)); upright(bold(r))_u^T + upright(bold(s))_x^T upright(bold(B)))^T mat(delim: "[", upright(bold(x)); 1) = - upright(bold(K)) \( t \) mat(delim: "[", upright(bold(x)); 1) = - upright(bold(K))_x \( t \) upright(bold(x)) - upright(bold(k))_0 \( t \) . $)

将其代回 HJB，便得到更新后的黎卡提微分方程。由于该式必须对所有 $upright(bold(x))$ 成立，我们可以分别收集二次项、一次项和常数项，并令它们各自等于零，从而得到：

#ueq($ - dot(upright(bold(S)))_(x x) = & upright(bold(Q))_(x x) - \( upright(bold(N)) + upright(bold(S))_(x x) upright(bold(B)) \) upright(bold(R))_(u u)^(- 1) \( upright(bold(N)) + upright(bold(S))_(x x) upright(bold(B)) \)^T + upright(bold(S))_(x x) upright(bold(A)) + upright(bold(A))^T upright(bold(S))_(x x) \,\
- dot(upright(bold(s)))_x = & upright(bold(q))_x - \( upright(bold(N)) + upright(bold(S))_(x x) upright(bold(B)) \) upright(bold(R))_(u u)^(- 1) \( upright(bold(r))_u + upright(bold(B))^T upright(bold(s))_x \) + upright(bold(A))^T upright(bold(s))_x + upright(bold(S))_(x x) upright(bold(c)) \,\
- dot(s)_0 = & q_0 + r_0 - \( upright(bold(r))_u + upright(bold(B))^T upright(bold(s))_x \)^T upright(bold(R))_(u u)^(- 1) \( upright(bold(r))_u + upright(bold(B))^T upright(bold(s))_x \) + 2 upright(bold(s))_x^T upright(bold(c)) \, $)

其终端条件为 $upright(bold(S)) \( t_f \) = upright(bold(Q))_f .$

#utodo[请在此处给出 S1 方程的平方根形式]

在离散时间版本中，我们有

#ueq($ upright(bold(x)) \[ n + 1 \] = upright(bold(A)) \[ n \] upright(bold(x)) \[ n \] + upright(bold(B)) \[ n \] upright(bold(u)) \[ n \] + upright(bold(c)) \[ n \] \, $)

以及形式如下的运行代价函数：

#ueq($ ell \( n \, upright(bold(x)) \, upright(bold(u)) \) = mat(delim: "[", upright(bold(x)); 1)^T upright(bold(Q)) \[ n \] mat(delim: "[", upright(bold(x)); 1) + mat(delim: "[", upright(bold(u)); 1)^T upright(bold(R)) \[ n \] mat(delim: "[", upright(bold(u)); 1) + 2 upright(bold(x))^T upright(bold(N)) \[ n \] upright(bold(u)) \,\
forall n in \[ n_0 \, n_f \] in bb(Z) \, quad upright(bold(Q)) \[ n \] = mat(delim: "[", upright(bold(Q))_(x x), upright(bold(q))_x; upright(bold(q))_x^T, q_0) \, upright(bold(Q))_(x x) succ.curly.eq 0 \, quad upright(bold(R)) \[ n \] = mat(delim: "[", upright(bold(R))_(u u), upright(bold(r))_u; upright(bold(r))_u^T, r_0) \, upright(bold(R))_(u u) succ 0 . $)

以及在 $upright(bold(x)) \[ n_f \]$ 处计算的终端代价，其形式为

#ueq($ ell_f \( upright(bold(x)) \) = mat(delim: "[", upright(bold(x)); 1)^T upright(bold(Q))_f mat(delim: "[", upright(bold(x)); 1) . $)

让我们寻找如下形式的正二次、时变代价函数：

#ueq($ J \( n \, upright(bold(x)) \) = mat(delim: "[", upright(bold(x)); 1) upright(bold(S)) \[ n \] mat(delim: "[", upright(bold(x)); 1) \, thin upright(bold(S)) \[ n \] = mat(delim: "[", upright(bold(S))_(x x), upright(bold(s))_x; upright(bold(s))_x^T, s_0) \, quad upright(bold(S))_(x x) succ.curly.eq 0 \, s_0 - upright(bold(s))_x^T upright(bold(S))_(x x)^(+) upright(bold(s))_x gt.eq 0 . $)

展开 HJB：

#ueq($ J \( n \, upright(bold(x)) \) = min_(upright(bold(u))) \[ ell \( n \, upright(bold(x)) \, upright(bold(u)) \) + J \( n + 1 \, upright(bold(A)) \[ n \] upright(bold(x)) + upright(bold(B)) \[ n \] upright(bold(u)) + upright(bold(c)) \[ n \] \) \] \, $)

我们可以通过下式求出使代价最小的 $upright(bold(u))$（为简洁起见，省略对时间依赖的显式表示）：

#ueq($ frac(partial, partial upright(bold(u))) = 2 upright(bold(u))^T upright(bold(R))_(u u) + 2 upright(bold(r))_u^T + 2 upright(bold(x))^T upright(bold(N)) + 2 \( \( upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) + upright(bold(c)) \)^T upright(bold(S))_(x x) + upright(bold(s))_x^T \) upright(bold(B)) = 0\
upright(bold(u))^(*) = - \( upright(bold(R))_(u u) + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(B)) \)^(- 1) mat(delim: "[", upright(bold(N)) + upright(bold(A))^T upright(bold(S))_(x x) upright(bold(B)) \,; upright(bold(r))_u^T + upright(bold(c))^T upright(bold(S))_(x x) upright(bold(B)) + upright(bold(s))_x^T upright(bold(B)))^T mat(delim: "[", upright(bold(x)); 1) = - upright(bold(K)) \[ n \] mat(delim: "[", upright(bold(x)); 1) = - upright(bold(K))_x \[ n \] upright(bold(x)) - upright(bold(k))_0 \[ n \] . $)

将其代回 HJB，便得到更新后的黎卡提差分方程，我们得到：

#ueq($ upright(bold(S))_(x x) \[ n \] = & thin upright(bold(Q))_(x x) + upright(bold(A))^T upright(bold(S))_(x x) upright(bold(A)) - \( upright(bold(N)) + upright(bold(A))^T upright(bold(S))_(x x) upright(bold(B)) \) \( upright(bold(R))_(u u) + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(B)) \)^(- 1) \( upright(bold(N)) + upright(bold(A))^T upright(bold(S))_(x x) upright(bold(B)) \)^T \,\
upright(bold(s))_x \[ n \] = & thin upright(bold(q))_x + upright(bold(A))^T upright(bold(S))_(x x) c + upright(bold(A))^T upright(bold(s))_x\
 & - \( upright(bold(N)) + upright(bold(A))^T upright(bold(S))_(x x) upright(bold(B)) \) \( upright(bold(R))_(u u) + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(B)) \)^(- 1) \( upright(bold(r))_u + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(c)) + upright(bold(B))^T upright(bold(s))_x \) \,\
s_0 \[ n \] = & thin q_0 + r_0 + s_0 + upright(bold(c))^T upright(bold(S))_(x x) upright(bold(c)) + 2 upright(bold(c))^T upright(bold(s))_x\
 & - \( upright(bold(r))_u + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(c)) + upright(bold(B))^T upright(bold(s))_x \)^T \( upright(bold(R))_(u u) + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(B)) \)^(- 1) \( upright(bold(r))_u + upright(bold(B))^T upright(bold(S))_(x x) upright(bold(c)) + upright(bold(B))^T upright(bold(s))_x \) . $)

其中右侧的 $upright(bold(S))$ 项在时间 $n + 1$ 处计算，而所有其余含时间的项（$upright(bold(A)) \, upright(bold(B)) \,$ 等）均在时间 $n$ 处计算。

呼！通过调用 Drake 中的 #link("https://drake.mit.edu/doxygen_cxx/group__control.html#ga58307d2135757a498c434e96d7b99853")[`FiniteHorizonLinearQuadraticRegulator`] 方法，可以获得这些方程的数值解。愿你永远不必亲自输入这些方程并为其编写单元测试。

