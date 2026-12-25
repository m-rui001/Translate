// 附录 B 多体动力学
#import "template.typ": *

#pagebreak(weak: true)

= 附录 B 多体动力学

== B.1 推导运动方程

标准机器人的运动方程可以用拉格朗日方法推导。以 $T$ 表示系统的总动能，$U$ 表示系统的总势能，$L = T - U$ 为拉格朗日量，$tau_i$ 为广义力向量中对应于 $q_i$ 的分量，拉格朗日动力学方程为：

#ueqno($ frac(d, d t) frac(partial L, partial dot(q)_i) - frac(partial L, partial q_i) = tau_i . $, "(B.1)")

你可以把它们看作牛顿方程的推广。对于一个质点，我们有 $T = 1 / 2 m dot(x)^2 \,$，因此 $frac(d, d t) frac(partial L, partial dot(x)) = m dot.double(x) \,$ 和 $frac(partial L, partial x) = - frac(partial U, partial x) = f$ 合起来就是 $f = m a$。但拉格朗日推导方法适用于广义坐标系以及受约束的运动。

#ubox("例", [简单双摆])[
#ufig-box([#image("figures/simple_double_pend.svg", width: 80%)], caption: [简单双摆。])

考虑一个简单的双摆，两个关节均有力矩驱动，且为简单起见，所有质量都集中在两个点上。用 $upright(bold(q)) = \[ theta_1 \, theta_2 \]^T$ 和 $upright(bold(p))_1 \, upright(bold(p))_2$ 分别表示 $m_1 \, m_2$ 的位置，该系统的运动学为：

#ueq($ upright(bold(p))_1 = & l_1 mat(delim: "[", s_1; - c_1) \, & upright(bold(p))_2 = upright(bold(p))_1 + l_2 mat(delim: "[", s_(1 + 2); - c_(1 + 2))\
dot(upright(bold(p)))_1 = & l_1 dot(q)_1 mat(delim: "[", c_1; s_1) \, & dot(upright(bold(p)))_2 = dot(upright(bold(p)))_1 + l_2 \( dot(q)_1 + dot(q)_2 \) mat(delim: "[", c_(1 + 2); s_(1 + 2)) $)

注意 $s_1$ 是 $sin \( q_1 \)$ 的简写，$c_(1 + 2)$ 是 $cos \( q_1 + q_2 \)$ 的简写，依此类推。由此我们可以写出动能和势能：

#ueq($ T = & 1 / 2 m_1 dot(upright(bold(p)))_1^T dot(upright(bold(p)))_1 + 1 / 2 m_2 dot(upright(bold(p)))_2^T dot(upright(bold(p)))_2\
= & 1 / 2 \( m_1 + m_2 \) l_1^2 dot(q)_1^2 + 1 / 2 m_2 l_2^2 \( dot(q)_1 + dot(q)_2 \)^2 + m_2 l_1 l_2 dot(q)_1 \( dot(q)_1 + dot(q)_2 \) c_2\
U = & m_1 g y_1 + m_2 g y_2 = - \( m_1 + m_2 \) g l_1 c_1 - m_2 g l_2 c_(1 + 2) $)

取偏导数

#ueq($ frac(partial T, partial q_1) & = 0 \,\
frac(partial U, partial q_1) & = \( m_1 + m_2 \) g l_1 s_1 + m_2 g l_2 s_(1 + 2) \,\
frac(partial T, partial q_2) & = - m_2 l_1 l_2 dot(q)_1 \( dot(q)_1 + dot(q)_2 \) s_2 \,\
frac(partial U, partial q_2) & = m_2 g l_2 s_(1 + 2) \,\
frac(partial T, partial dot(q)_1) & = \( m_1 + m_2 \) l_1^2 dot(q)_1 + m_2 l_2^2 \( dot(q)_1 + dot(q)_2 \) + m_2 l_1 l_2 \( 2 dot(q)_1 + dot(q)_2 \) c_2 \,\
frac(partial T, partial dot(q)_2) & = m_2 l_2^2 \( dot(q)_1 + dot(q)_2 \) + m_2 l_1 l_2 dot(q)_1 c_2 \,\
frac(d, d t) frac(partial T, partial dot(q)_1) & = \( m_1 + m_2 \) l_1^2 dot.double(q)_1 + m_2 l_2^2 \( dot.double(q)_1 + dot.double(q)_2 \) + m_2 l_1 l_2 \( 2 dot.double(q)_1 + dot.double(q)_2 \) c_2 - m_2 l_1 l_2 \( 2 dot(q)_1 + dot(q)_2 \) dot(q)_2 s_2 \,\
frac(d, d t) frac(partial T, partial dot(q)_2) & = m_2 l_2^2 \( dot.double(q)_1 + dot.double(q)_2 \) + m_2 l_1 l_2 dot.double(q)_1 c_2 - m_2 l_1 l_2 dot(q)_1 dot(q)_2 s_2 \, $)

并代入拉格朗日方程，便得到运动方程：

#ueq($ \( m_1 + m_2 \) l_1^2 dot.double(q)_1 & + m_2 l_2^2 \( dot.double(q)_1 + dot.double(q)_2 \) + m_2 l_1 l_2 \( 2 dot.double(q)_1 + dot.double(q)_2 \) c_2\
 & - m_2 l_1 l_2 \( 2 dot(q)_1 + dot(q)_2 \) dot(q)_2 s_2 + \( m_1 + m_2 \) l_1 g s_1 + m_2 g l_2 s_(1 + 2) = tau_1\
m_2 l_2^2 \( dot.double(q)_1 + dot.double(q)_2 \) & + m_2 l_1 l_2 dot.double(q)_1 c_2 + m_2 l_1 l_2 dot(q)_1^2 s_2 + m_2 g l_2 s_(1 + 2) = tau_2 $)

正如我们在第 1 章中所见，在 Drake 中对这些方程进行数值积分（并制作动画）会得到预期的结果。
]

如果你对这些方程还不熟悉，那么任何一本关于刚体力学的好书的相关章节都能帮你补上。\[313\] 是一本关于机器人运动学/动力学的优秀实用指南。而 \[314\] 是我迄今为止最喜欢的力学书；如果你想要更深入的内容，我强烈推荐它。当然，目前你也可以先把拉格朗日力学仅仅当作一种“配方”------在大量场合都可以用它来生成运动方程------然后继续往下读。

我还在下面的注释中补充了更多关于这些方程与力学变分原理之间联系的细节，希望在我们为机械系统设计更好的优化方法时能派上用场。

== B.2 机械臂方程

如果你为几个简单的机器人机械臂推导拉格朗日动力学，就会开始发现一个规律------所得的运动方程都具有一种特征形式。例如，你的机器人的动能总可以写成如下形式：

#ueqno($ T = 1 / 2 dot(upright(bold(q)))^T upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(q))) \, $, "(B.2)")

其中 $upright(bold(M))$ 是依赖于状态的惯性矩阵（又称质量矩阵）。这一观察为我们理解一般机械臂动力学提供了洞见------例如，我们知道 $upright(bold(M))$ 总是正定的、对称的\[315\], p.107，并且具有一种优美的稀疏模式\[316\]，我们的算法应当充分利用这一点。

继续我们的抽象，我们发现一般机器人机械臂（不含运动学闭环）的运动方程具有如下形式

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) \, $, "(B.3)")

其中 $upright(bold(q))$ 是关节位置向量，$upright(bold(M))$ 是惯性矩阵，$upright(bold(C))$ 刻画科里奥利力，$bold(tau)_g$ 是重力向量。矩阵 $upright(bold(B))$ 将控制输入 $upright(bold(u))$ 映射为广义力。注意我们把 $upright(bold(M)) dot.double(upright(bold(q))) + upright(bold(C)) dot(upright(bold(q)))$ 配对放在等式左侧，因为这些项合在一起表示惯性力，即动能对拉格朗日量的贡献：

#ueq($ frac(d, d t) frac(partial T, partial dot(upright(bold(q))))^T - frac(partial T, partial upright(bold(q)))^T = upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) . $)

每当我写下方程 (B.3) 时，我看到的都是 $m a = f$。

#ubox("例", [简单双摆的机械臂方程形式])[
例 1 中的运动方程可以紧凑地写为：

#ueq($ upright(bold(M)) \( upright(bold(q)) \) = & mat(delim: "[", \( m_1 + m_2 \) l_1^2 + m_2 l_2^2 + 2 m_2 l_1 l_2 c_2, m_2 l_2^2 + m_2 l_1 l_2 c_2; m_2 l_2^2 + m_2 l_1 l_2 c_2, m_2 l_2^2)\
upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) = & mat(delim: "[", 0, - m_2 l_1 l_2 \( 2 dot(q)_1 + dot(q)_2 \) s_2; 1 / 2 m_2 l_1 l_2 \( 2 dot(q)_1 + dot(q)_2 \) s_2, - 1 / 2 m_2 l_1 l_2 dot(q)_1 s_2)\
bold(tau)_g \( upright(bold(q)) \) = & - g mat(delim: "[", \( m_1 + m_2 \) l_1 s_1 + m_2 l_2 s_(1 + 2); m_2 l_2 s_(1 + 2)) \, quad upright(bold(B)) = mat(delim: "[", 1, 0; 0, 1) $)

注意，$upright(bold(C))$ 矩阵的这一取法并不是唯一的。
]

机械臂方程非常通用，但它们确实定义了一些重要特性。例如，$dot.double(upright(bold(q)))$ 与控制输入 $upright(bold(u))$ 呈（依赖于状态的）线性关系。这一观察为整套讲义中假设的动力学控制仿射形式提供了依据。还有许多其他可能有用的性质。例如，我们知道 $upright(bold(C)) dot(upright(bold(q)))$ 的 $i$ 元素由下式给出\[315\], §5.2.3：

#ueq($ \[ upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) \]_i = dot(upright(bold(q)))^T macron(upright(bold(C)))_i dot(upright(bold(q))) \, #h(2em) macron(C)_(i \; j \, k) \( upright(bold(q)) \) = 1 / 2 \[ frac(partial M_(i j), partial q_k) + frac(partial M_(i k), partial q_j) - frac(partial M_(j k), partial q_i) \] \, $)

（例如，它关于 $dot(upright(bold(q)))$ 也是二次的。）对于 $upright(bold(C))$ 的适当选取，我们有 $dot(upright(bold(M))) \( upright(bold(q)) \) - 2 upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \)$ 是反对称的\[12\], §9.1。

注意，在本书中我们始终采用二阶系统的记号（方程中出现 $dot(upright(bold(q)))$ 和 $dot.double(upright(bold(q)))$）。虽然我认为这种记号更加清晰，但它有一个重要的局限：使用这种“最小坐标”记号描述三维旋转时，不可避免地会引入运动学奇点（比如著名的“万向节锁”）。例如，表示三维旋转的一种常用的无奇点选择是单位四元数，它由 4 个实数（外加一个范数约束）描述。不过，我们仍然可以只用 3 个实数无奇点地表示旋转速度。这意味着我们的速度向量的长度不再与位置向量的长度相同。因此，你会看到 Drake 中的大部分软件采用了更一般的记号：用 $upright(bold(v))$ 表示速度，用 $upright(bold(q))$ 表示位置，机械臂方程写作

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(v))) + upright(bold(C)) \( upright(bold(q)) \, upright(bold(v)) \) upright(bold(v)) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) \, $, "(B.4)")

它不一定是二阶系统。$upright(bold(v))$ 与 $dot(upright(bold(q)))$ 之间通过 $dot(upright(bold(q))) = upright(bold(N)) \( upright(bold(q)) \) upright(bold(v))$ 线性相关。虽然 $upright(bold(N)) \( upright(bold(q)) \)$ 不一定是方阵，但只要 $dot(upright(bold(q)))$ 位于 $upright(bold(N)) \( upright(bold(q)) \)$ 的值域空间中（也就是说，如果它可以表示为某个 $upright(bold(v))$ 的 $dot(upright(bold(q))) = upright(bold(N)) \( upright(bold(q)) \) upright(bold(v))$），就可以用它的左 Moore-Penrose 伪逆 $upright(bold(N))^(+) \( upright(bold(q)) \)$ 来求逆该关系且没有残差误差。关于这一主题的精彩讨论见 \[317\]。

=== B.2.1 递归动力学算法

我们机器的运动方程很快就会变得复杂。幸运的是，对于具有树状连杆运动学结构的机器人，存在非常高效且自然的递归算法来生成这些运动方程。关于这些方法的详细参考，见 \[318\]；也有人更喜欢阅读 \[319\] 中关于铰接体方法（Articulated Body Method）的内容。Drake 中的实现采用了 \[320\] 中一个相关的表述。

=== B.2.2 双边位置约束

如果我们的机器人具有闭运动链，例如由#link("https://en.wikipedia.org/wiki/Four-bar_linkage")[四连杆机构]产生的闭运动链，那么就需要再多做一些工作。上面的拉格朗日方法假设使用“最小坐标”；如果我们的状态向量 $upright(bold(q))$ 包含运动链中的所有连杆，那么我们就不是最小参数化------每个运动学闭环都会增加（至少）一个约束，因此应当去掉（至少）一个自由度。虽然有些约束可以被消去，但更一般的做法是：先用拉格朗日方法推导无约束系统（不含闭环约束的运动学树）的动力学，然后添加额外的广义力来保证约束始终得到满足。

考虑约束方程

#ueqno($ upright(bold(h)) \( upright(bold(q)) \) = 0 . $, "(B.5)")

例如，在运动学闭环的情形下，这可以是“链的一端位置等于链的另一端位置”这一运动学约束。在下面的推导中，我们将使用该约束的时间导数：

#ueqno($ dot(upright(bold(h))) = upright(bold(H)) upright(bold(v)) = 0 \, $, "(B.6)")

#ueqno($ dot.double(upright(bold(h))) = upright(bold(H)) dot(upright(bold(v))) + dot(upright(bold(H))) upright(bold(v)) = 0 \, $, "(B.7)")

其中 $upright(bold(H)) \( upright(bold(q)) \) = frac(partial upright(bold(h)), partial upright(bold(q))) upright(bold(N)) \( upright(bold(q)) \)$ 是“#link("https://drake.mit.edu/doxygen_cxx/namespacedrake_1_1multibody.html#ad95b5f6a8d72582ad91a1aca26d76658")[相对于 $upright(bold(v))$ 的雅可比矩阵]”。注意，$dot(upright(bold(H))) upright(bold(v))$ 应#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_multibody_plant.html#aa238d2cebe527f4da55e0ec5d75e8dda")[直接计算]（而不是试图把 $dot(upright(bold(H)))$ 作为一个独立对象求解出来）。

运动方程可以写成

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(v))) + upright(bold(C)) \( upright(bold(q)) \, upright(bold(v)) \) upright(bold(v)) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) + upright(bold(H))^T \( upright(bold(q)) \) bold(lambda) \, $, "(B.8)")

其中 $bold(lambda)$ 是约束力。我们采用如下简写

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(v))) = bold(tau) \( upright(bold(q)) \, dot(upright(bold(q))) \, upright(bold(u)) \) + upright(bold(H))^T \( upright(bold(q)) \) bold(lambda) . $, "(B.9)")

在基于优化的表述中（例如，在轨迹优化中实现这一约束），我们可以直接把 $bold(lambda)$ 作为决策变量，并将方程 (B.7) 和 (B.9) 作为约束。

在其他情况下，显式求解 $bold(lambda)$ 可能是更可取的。将动力学方程 (B.9) 代入 (B.7) 可得

#ueqno($ bold(lambda) = - \( upright(bold(H)) upright(bold(M))^(- 1) upright(bold(H))^T \)^(+) \( upright(bold(H)) upright(bold(M))^(- 1) bold(tau) + dot(upright(bold(H))) upright(bold(v)) \) . $, "(B.10)")

在许多情况下，该矩阵是满秩的（例如，存在多个相互独立的四连杆机构时），此时可以使用传统的逆矩阵。当矩阵降秩（存在多解）时，伪逆会在最小二乘意义下选取约束力最小的解。

为了对抗数值上的“约束漂移”，当约束未能满足数值精度时，人们可能希望添加一个恢复力。为此，我们可以不按上文那样求解 $dot.double(upright(bold(h))) = 0$，而是改为求解

#ueqno($ dot.double(upright(bold(h))) = upright(bold(H)) dot(upright(bold(v))) + dot(upright(bold(H))) upright(bold(v)) = - 2 alpha dot(upright(bold(h))) - alpha^2 upright(bold(h)) \, $, "(B.11)")

其中 $alpha > 0$ 是一个刚度参数。这就是著名的 Baumgarte 稳定化技术，这里用单一参数实现，以提供临界阻尼的响应。将其推导下去可得

#ueqno($ bold(lambda) = - \( upright(bold(H)) upright(bold(M))^(- 1) upright(bold(H))^T \)^(+) \( upright(bold(H)) upright(bold(M))^(- 1) bold(tau) + dot(upright(bold(H))) upright(bold(v)) + 2 alpha upright(bold(H)) upright(bold(v)) + alpha^2 upright(bold(h)) \) . $, "(B.12)")

这些方程还有一种重要的基于优化的推导/解释，我们将在下文中以此为基础，它利用了#link("https://en.wikipedia.org/wiki/Gauss%27s_principle_of_least_constraint")[高斯最小约束原理]。该原理指出，我们可以将受约束动力学推导为：

#ueqno($ min_(dot(upright(bold(v)))) quad 1 / 2 \( dot(upright(bold(v))) - dot(upright(bold(v)))_(u c) \)^T upright(bold(M)) \( dot(upright(bold(v))) - dot(upright(bold(v)))_(u c) \) \, $, "(B.13)")

#ueq($ upright("subject to") quad dot.double(upright(bold(h))) \( upright(bold(q)) \, upright(bold(v)) \, dot(upright(bold(v))) \) = 0 = upright(bold(H)) dot(upright(bold(v))) + dot(upright(bold(H))) upright(bold(v)) \, $)

其中 $dot(upright(bold(v)))_(u c) = upright(bold(M))^(- 1) tau$ 是“无约束加速度” \[321\]。方程 (B.8) 直接来自最优性条件，其中 $lambda$ 恰好充当拉格朗日乘子。这是一个带等式约束的凸二次规划，其闭式解正是上面的方程 (B.10)。考察这一优化的对偶形式也很有启发意义，它可以写为

#ueq($ min_lambda 1 / 2 lambda^T upright(bold(H)) upright(bold(M))^(- 1) upright(bold(H))^T lambda - lambda^T \( upright(bold(H)) upright(bold(M))^(- 1) bold(tau) + dot(upright(bold(H))) upright(bold(v)) \) . $)

注意，线性项中包含的正是当动力学在没有约束力作用的情况下演化时 $upright(bold(h))$ 的加速度；我们把它记作 $dot.double(upright(bold(h)))_(u c)$：

#ueq($ min_lambda 1 / 2 lambda^T upright(bold(H)) upright(bold(M))^(- 1) upright(bold(H))^T lambda - lambda^T dot.double(upright(bold(h)))_(u c) . $)

原始形式以加速度为决策变量，而对偶形式以约束力为决策变量。目前这只是一个有趣的观察；等到讨论接触力时，我们会在此基础上进一步展开。

=== B.2.3 双边速度约束

考虑约束方程

#ueqno($ upright(bold(h))_v \( upright(bold(q)) \, upright(bold(v)) \) = 0 \, $, "(B.14)")

其中 $frac(partial upright(bold(h))_v, partial upright(bold(v))) eq.not 0 .$。这类约束不太常见，但例如当关节被驱动以执行给定的运动时就会出现。同样，我们使用其导数，

#ueqno($ dot(upright(bold(h)))_v = frac(partial upright(bold(h))_v, partial upright(bold(q))) upright(bold(N)) \( upright(bold(q)) \) upright(bold(v)) + frac(partial upright(bold(h))_v, partial upright(bold(v))) dot(upright(bold(v))) = 0 \, $, "(B.15)")

以及由下式给出的机械臂方程

#ueqno($ upright(bold(M)) dot(upright(bold(v))) = bold(tau) + frac(partial upright(bold(h))_v, partial upright(bold(v)))^T bold(lambda) . $, "(B.16)")

这些约束可以直接加入以 $bold(lambda)$ 为决策变量的优化问题中。或者，我们也可以显式地解出 $bold(lambda)$，得到

#ueqno($ bold(lambda) = - \( frac(partial upright(bold(h))_v, partial upright(bold(v))) upright(bold(M))^(- 1) frac(partial upright(bold(h))_v, partial upright(bold(v))) \)^(+) \[ frac(partial upright(bold(h))_v, partial upright(bold(v))) upright(bold(M))^(- 1) bold(tau) + frac(partial upright(bold(h))_v, partial upright(bold(q))) upright(bold(N)) \( upright(bold(q)) \) upright(bold(v)) \] . $, "(B.17)")

同样，为了抑制约束漂移，我们可以改为要求 $dot(upright(bold(h)))_v = - alpha upright(bold(h))_v$，从而得到

#ueqno($ bold(lambda) = - \( frac(partial upright(bold(h))_v, partial upright(bold(v))) upright(bold(M))^(- 1) frac(partial upright(bold(h))_v, partial upright(bold(v))) \)^(+) \[ frac(partial upright(bold(h))_v, partial upright(bold(v))) upright(bold(M))^(- 1) bold(tau) + frac(partial upright(bold(h))_v, partial upright(bold(q))) upright(bold(N)) \( upright(bold(q)) \) upright(bold(v)) + alpha upright(bold(h))_v \] . $, "(B.18)")

#ubox("例", [关节锁定])[
考虑一个简单但重要的情形：“锁定”某个关节（使某个关节表现得好像被焊接在当前构型上）。可以把它写成一个双边速度约束

#ueq($ upright(bold(h))_v \( upright(bold(q)) \, upright(bold(v)) \) = v_i = 0 . $)

由于 $frac(partial upright(bold(h))_v, partial upright(bold(v))) = upright(bold(e))_i \,$（即第 $i$ 个元素为 $1$、其余元素均为零的向量），方程 (B.15) 简化为 $dot(v)_i = 0$，并且 $frac(partial upright(bold(h))_v, partial upright(bold(v)))^T bold(lambda)$ 只影响 $dot(v)_i$ 的方程，而#emph[仅]影响 $dot(v)_i$ 的方程。所得方程只需从机械臂动力学中删除与 $v_i$ 相关的项即可得到（并令 $dot(v)_i = 0$）。
]

=== B.2.4 通过约束力实现的混合模型

对于接触的混合模型，一种有用的做法是采用#link("contact.html#floating_base")[浮动基坐标]描述动力学，并求解在每个模式中强制满足约束的接触力。我们将一个模式定义为一组相互接触的接触几何体对的列表，甚至可以定义每个接触是粘滞接触（相对切向速度为零）还是滑动接触。我们可以#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1geometry_1_1_query_object.html#a7a66a8b3fc43f34d11a9cd475fb77ee1")[让几何引擎]返回刚体上的接触点 $zws^A upright(bold(p))^(C_a)$ 和 $zws^B upright(bold(p))^(C_b) \,$，其中 $C_a$ 是刚体 $A$ 上的接触点（或最接近接触的点），$C_b$ 是刚体 $B$ 上的接触点（或最接近接触的点）。更一般地，我们将 $C_a$ 和 $C_b$ 称为接触坐标系，其原点位于这些点，其 $z$ 轴沿接触法线方向指向外侧，其 $x - y$ 轴选为与法线正交的一组标准正交基。

对于每个粘滞接触，我们有如下形式的双边位置约束

#ueq($ upright(bold(h))_(A \, B) \( upright(bold(q)) \) = zws^W upright(bold(p))_(C_a)^(C_a) - zws^W upright(bold(p))_(C_a)^(C_b) = 0 . $)

我们可以把所有这些约束组装成一个双边约束向量 $upright(bold(h)) \( upright(bold(q)) \) = 0 \,$，然后使用与上面几乎完全相同的配方。注意，在这里应用 Baumgarte 稳定化只会在法线方向上起稳定作用------按定义，该方向就是两点之间的向量方向------这与在切向方向上（只）有零速度约束是一致的。对于滑动接触，我们只有标量约束，

#ueq($ upright(bold(h))_(A \, B) \( upright(bold(q)) \) = zws^W upright(bold(p))_(C_(a \; z))^(C_a) - zws^W upright(bold(p))_(C_(a \; z))^(C_b) = 0 \, $)

它表示法线方向上的距离为零，外加一个施加最大耗散的约束

#ueq($ upright(bold(lambda))_(C_(a \; x \, y))^(C_a) = - mu upright(bold(lambda))_(C_(a \; z))^(C_a) frac(zws^W upright(bold(upright("v")))_(C_(a \; x \, y))^(C_a), \| zws^W upright(bold(upright("v")))_(C_(a \; x \, y))^(C_a) \|) \, $)

该约束可以在我们求解 $lambda$ 时得到满足。

== B.3 接触动力学

发生和脱离接触的多体系统动力学与受约束系统的动力学密切相关，但往往要复杂得多。在最简单的形式下，你可以把不穿透看作一个#emph[不等式]约束：碰撞体之间的符号距离必须非负。但是，正如我们在行走相关章节中所看到的，这些约束变为活跃时的转换对应于碰撞，对于具有动量的系统，需要格外小心。我们还将看到，摩擦接触会带来其自身的挑战。

对“刚性”物体系统的接触建模主要有三种方法：1）用刚性较大的柔性接触来近似刚性接触；2）采用带碰撞事件检测、脉冲式重置映射的混合模型，并在碰撞事件之间使用连续（受约束）动力学；3）在时间步进格式中用时间平均力（冲量）来近似刚性接触。每种建模方法对不同应用各有优缺点。

在开始之前，我们先介绍一些贯穿全书的记号。令 $phi.alt \( upright(bold(q)) \)$ 表示两个刚体之间的相对（带符号）距离。对于刚性接触，我们希望施加单边约束：

#ueqno($ phi.alt \( upright(bold(q)) \) gt.eq 0 . $, "(B.19)")

我们将用 $upright(bold(n)) = frac(partial phi.alt, partial upright(bold(q)))$ 表示“接触法向”，并用 $upright(bold(t))_1$ 和 $upright(bold(t))_2$ 作为接触点切向的一组基（笛卡尔空间中的正交单位向量，投影到关节空间），它们都以关节坐标下的行向量表示。

#ufig-box([#image("figures/contact_coordinates_2d.svg", width: 100%)], caption: [二维接触坐标。(a) 接触物体之间的有符号距离 $phi(bold(q))$；(b) 法向（$bold(n)$）与切向（$bold(t)$）接触向量——注意当 $bold(q)$ 是其中一个物体的 $x, y$ 位置时，这些向量可以画在二维平面中，但更一般地，它们存在于构型空间中；(c) 有时用 $d_1$ 与 $d_2$ 表示切向坐标会更有帮助；这在三维情形下会更清楚。])

#ufig-box([#image("figures/contact_coordinates_3d.svg", width: 100%)], caption: [三维接触坐标。])

我们还会发现，把接触法向和切向向量组装成一个矩阵 $upright(bold(J))$ 很有用，我们称之为#emph[接触雅可比矩阵]：

#ueq($ upright(bold(J)) \( upright(bold(q)) \) = mat(delim: "[", upright(bold(n)); upright(bold(t))_1; upright(bold(t))_2) . $)

如上所写，$upright(bold(J)) upright(bold(v))$ 给出的是接触坐标下最近点的相对速度；它还可以再增加三行，以输出完整的空间速度（例如在建模扭转摩擦时）。接触产生的广义力由 $upright(bold(J))^T lambda$ 给出，其中 $lambda = \[ f_n \, f_(t 1) \, f_(t 2) \]^T :$

#ueqno($ upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(v))) + upright(bold(C)) \( upright(bold(q)) \, upright(bold(v)) \) upright(bold(v)) = bold(tau)_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) + upright(bold(J))^T \( upright(bold(q)) \) lambda . $, "(B.20)")

=== B.3.1 柔性接触模型

大多数柔性接触模型在概念上都很直观：我们用刚性较大的弹簧（以及阻尼器\[322\]）来实现接触力，该力用于抵抗穿透（并粗略地建模碰撞和/或摩擦的能量耗散）。例如，对于法向力 $f_n$，我们可以使用简单的（分段）线性弹簧定律：

#ufig-box([#image("figures/contact_spring.svg", width: 50%)], caption: [法向接触弹簧定律 $f_n$ 与穿透量 $phi(bold(q))$ 的关系示意。])

库仑摩擦由两个参数描述------$mu_(s t a t i c)$ 和 $mu_(d y n a m i c)$------即静摩擦系数和动摩擦系数。当接触切向速度（由 $upright(bold(t)) upright(bold(v))$ 给出）为零时，摩擦会产生任何必要的力来抵抗运动，直至阈值 $mu_(s t a t i c) f_n .$。但一旦超过该阈值，就会发生滑动（接触切向速度非零）；在滑动过程中，摩擦会产生一个恒定的阻力 $\| f_t \| = mu_(d y n a m i c) f_n$，方向与运动方向相反。这种行为并不是当前状态的简单函数，但我们可以用一个连续函数来近似它，如下图所示。

#ufig-box([#image("figures/contact_stribeck.svg", width: 90%)], caption: [(左) 库仑摩擦模型。(右) 摩擦的连续分段线性近似（蓝色）与库仑摩擦的 Stribeck 近似（绿色）；横轴为接触切向速度，纵轴为摩擦系数。])

有了这两条定律，我们就可以把接触力表示为当前状态的相对简单的函数。然而，魔鬼藏在细节之中。这种方法有一些特性会导致数值不稳定。如果你曾在机器人仿真器中工作，看着你的机器人迈出一步后突然从地面弹飞、冲上天空，你就明白我的意思了。

为了紧密近似大多数机器人与世界之间（近乎）刚性的接触，接触“弹簧”的刚度必须相当高。例如，我可能希望我那个 180kg 的仿人机器人模型在稳态站立时陷入地面不超过 1mm。在模型中加入刚性弹簧的挑战在于，这会导致#link("https://en.wikipedia.org/wiki/Stiff_equation")[刚性微分方程]（“stiff”这个词在弹簧和常微分方程（ODE）中都是常用术语，这并非巧合）。因此，用于仿真的最好的软接触实现都采用了专用的数值积分方法（例如 \[323\]），而软接触模型在诸如轨迹/反馈优化等问题中也常常难以使用。

请注意，机器人学中还会讨论另一种摩擦。在关节中，我们还会额外对关节阻尼进行建模，通常将其建模为与速度成正比、阻碍运动的线性力。从现象上看，这是由关节中润滑剂产生的黏性（流体）阻力所致。上述静摩擦和动摩擦有时被统称为“干”摩擦。

但这种模型的基本实现还存在另一个严重的数值挑战。当符号距离函数 $phi.alt \( upright(bold(q)) \)$ 非负时，计算它是很直接的，但一旦两个物体发生碰撞，要鲁棒地计算“穿透深度”却并非易事。考虑用 $bold(phi.alt) \( upright(bold(q)) \)$ 来表示，比如说，两个相互接触的盒子的最大穿透深度的情形。对于柔性接触，我们必须有一定的穿透量才能产生接触力。但法向量的方向 $upright(bold(n)) = frac(partial bold(phi.alt), partial upright(bold(q))) \,$ 会随着最大穿透点的移动而不连续地变化，我在这里尝试说明了这一点：

#ufig-box([#image("figures/contact_penetration_normals.jpg", width: 90%)], caption: [(左) 两个相互穿透的盒子，其有符号距离由最大穿透深度定义。(右) 最大穿透点各处的接触法向。])

如果你认真思考这个例子，它实际上揭示了更多问题------甚至连一致地定义接触点和法线都很困难。把物体 B 上的点定义为穿入物体 A 的最大穿透点似乎合理，但请注意，正如我所画的，这个点实际上并不唯一！物体 A 上对应的点应该是表面上与最大穿透点距离最小的点（其他看似诱人的选择很可能导致距离在穿透发生时不连续）。但这整个策略是不对称的；为什么我不该选择穿入物体 B 的最大穿透方向所对应的向量呢？我想说明的只是：这类情形确实存在，而且即使是最好的软件实现，一旦深入细节也会变得相当不尽如人意。而在实践中，指望碰撞引擎在每种情况下都能给出一致且平滑的接触点，是不太现实的。

这种方法的优点包括：(1) 易于实现，至少对简单几何体而言如此；(2) 由于它是连续时间模型，可以使用带误差控制的积分器进行仿真；(3) 对“刚性”接触近似的紧密程度可以通过相对直观的参数来控制。然而，处理穿透问题带来的数值挑战是非常现实的，这也促使我们提出另外两种方法，试图更严格地满足非穿透约束。

=== B.3.2 基于事件检测的刚性接触

==== B.3.2.1 脉冲碰撞

碰撞事件由 $phi.alt$ 的过零点（由正变负）来描述。我们先假设碰撞是无摩擦的，从而可以写成

#ueqno($ upright(bold(M)) dot(upright(bold(v))) = bold(tau) + lambda upright(bold(n))^T \, $, "(B.21)")

其中 $upright(bold(n))$ 是我们在上文定义的“接触法线”，而 $lambda gt.eq 0$ 现在是一个（标量）脉冲力，它在碰撞时间区间（记为 $t_c^(-)$ 到 $t_c^(+)$）上积分后是有明确定义的。将方程两边在该（瞬时的）区间上积分：

#ueq($ integral_(t_c^(-))^(t_c^(+)) d t \[ upright(bold(M)) dot(upright(bold(v))) \] = integral_(t_c^(-))^(t_c^(+)) d t \[ bold(tau) + lambda upright(bold(n))^T \] $)

由于 $upright(bold(M))$、$bold(tau)$ 和 $upright(bold(n))$ 在该区间上为常数，我们得到

#ueq($ upright(bold(M)) upright(bold(v))^(+) - upright(bold(M)) upright(bold(v))^(-) = upright(bold(n))^T integral_(t_c^(-))^(t_c^(+)) lambda d t \, $)

其中 $upright(bold(v))^(+)$ 是 $upright(bold(v)) \( t_c^(+) \)$ 的简写。两边同乘 $upright(bold(n)) upright(bold(M))^(- 1)$，可得

#ueq($ upright(bold(n)) upright(bold(v))^(+) - upright(bold(n)) upright(bold(v))^(-) = upright(bold(n)) upright(bold(M))^(- 1) upright(bold(n))^T integral_(t_c^(-))^(t_c^(+)) lambda d t . $)

碰撞之后，我们有 $dot(phi.alt)^(+) = - e dot(phi.alt)^(-)$，其中 $0 lt.eq e lt.eq 1$ 表示#link("https://en.wikipedia.org/wiki/Coefficient_of_restitution")[恢复系数]，于是得到：

#ueq($ upright(bold(n)) upright(bold(v))^(+) - upright(bold(n)) upright(bold(v))^(-) = - \( 1 + e \) upright(bold(n)) upright(bold(v))^(-) \, $)

因此

#ueq($ integral_(t_c^(-))^(t_c^(+)) lambda d t = - \( 1 + e \) \[ upright(bold(n)) upright(bold(M))^(- 1) upright(bold(n))^T \]^(\#) upright(bold(n)) upright(bold(v))^(-) . $)

我在这里用记号 $A^(\#)$ 表示 $A$ 的伪逆（我通常会写成 $A^(+) \,$，但在本节中为了避免混淆而做了更改）。将其代回上式，得到

#ueqno($ upright(bold(v))^(+) = \[ upright(bold(I)) - \( 1 + e \) upright(bold(M))^(- 1) upright(bold(n))^T \[ upright(bold(n)) upright(bold(M))^(- 1) upright(bold(n))^T \]^(\#) upright(bold(n)) \] upright(bold(v))^(-) . $, "(B.22)")

我们可以在接触处加入摩擦。刚体几乎总是在单个点上发生接触，因此我们通常忽略扭转摩擦 \[318\]，只通过将 $upright(bold(n))$ 扩展为一个矩阵来建模切向摩擦

#ueq($ upright(bold(J)) = mat(delim: "[", upright(bold(n)); upright(bold(t))_1; upright(bold(t))_2) \, $)

以刻画接触位置沿接触表面切向的梯度。于是 $bold(lambda)$ 变为代表接触冲量的笛卡尔向量，并且（在无限摩擦的情况下）碰撞后速度条件变为 $upright(bold(J)) upright(bold(v))^(+) = upright("diag") \( - e \, 0 \, 0 \) upright(bold(J)) upright(bold(v))^(-) \,$，从而得到方程：

#ueqno($ upright(bold(v))^(+) = \[ upright(bold(I)) - upright(bold(M))^(- 1) upright(bold(J))^T upright("diag") \( 1 + e \, 1 \, 1 \) \[ upright(bold(J)) upright(bold(M))^(- 1) upright(bold(J))^T \]^(\#) upright(bold(J)) \] upright(bold(v))^(-) . $, "(B.23)")

在优化中，我们常常可以直接使用隐式形式

#ueq($ upright(bold(M)) \( upright(bold(v))^(+) - upright(bold(v))^(-) \) = upright(bold(J))^T upright(bold(Lambda))\
upright(bold(J)) upright(bold(v))^(+) = upright("diag") \( - e \, 0 \, 0 \) upright(bold(J)) upright(bold(v))^(-) $)

如果 $upright(bold(Lambda))$ 被限制在摩擦锥内（如库仑摩擦那样），那么一般我们需要求解一个优化问题，在 $upright(bold(Lambda)) .$ 的摩擦锥约束下求解 $upright(bold(v))^(+)$

#ubox("例", [一个在地面弹跳的旋转球。])[
想象平面中一个质量为 $m$、半径为 $r$ 的球（空心球体）。其构型由 $q = mat(delim: "[", x \, z \, theta)^T .$ 给出，运动方程为

#ueq($ upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) = mat(delim: "[", m, 0, 0; 0, m, 0; 0, 0, 2 / 3 m r^2) dot.double(upright(bold(q))) = mat(delim: "[", 0; - g; 0) + mat(delim: "[", 0, 1; 1, 0; 0, r) mat(delim: "[", lambda_z; lambda_x) = tau_g + upright(bold(J))^T upright(bold(lambda)) \, $)

其中 $upright(bold(lambda))$ 是接触力（除冲击碰撞期间外均为零）。给定恢复系数 $e$ 以及与水平地面的碰撞，碰撞后的速度为：

#ueq($ dot(upright(bold(q)))^(+) = mat(delim: "[", 3 / 5, 0, - 2 / 5 r; 0, - e, 0; - frac(3, 5 r), 0, 2 / 5) dot(upright(bold(q)))^(-) . $)
]

==== B.3.2.2 综合起来

我们可以把双边约束方程与冲击碰撞方程结合在一起，为这种形式的单边约束实现一个混合模型。让我们将

#ueqno($ bold(phi.alt) \( upright(bold(q)) \) gt.eq 0 \, $, "(B.24)")

推广为所有刚体两两之间的（带符号）距离函数组成的向量；这个向量描述了所有可能的接触。在每一时刻，接触的某个子集是活跃的，可以将其视为双边约束（$bold(phi.alt)_i = 0$）。混合模型的守卫是：某个非活跃约束变为活跃（$bold(phi.alt)_i > 0 arrow.r bold(phi.alt)_i = 0$），或者某个活跃约束变为非活跃（$bold(lambda)_i > 0 arrow.r bold(lambda)_i = 0$ 和 $dot(phi.alt)_i > 0$）。注意，碰撞事件（几乎总是）只在 $e = 0$ 时才会产生新的活跃约束，例如纯非弹性碰撞，因为弹性碰撞很少允许持续的接触。

如果接触涉及库仑摩擦，那么粘滞与滑动之间的转换可以建模为额外的混合守卫。

=== B.3.3 刚性接触的时间步进近似

到目前为止，我们已经看到了两种处理接触不等式约束的方法：$phi.alt \( upright(bold(q)) \) gt.eq 0$ 和摩擦锥。首先我们介绍了柔性接触，它实际上是用一个刚性弹簧来强制实现不穿透。然后我们讨论了事件检测，作为在不同模型之间切换的手段，这些模型将活跃约束视为等式约束。但也许令人惊讶的是，最流行且最具可扩展性的方法之一却有所不同：它通过构造一个数学规划，在仿真的每个时间步上直接求解不等式约束。这些算法在每个时间步上的计算开销可能更大，但它们允许使用可能大得多、且更加一致的时间步长进行稳定的仿真。

==== B.3.3.1 互补性表述

我们需要哪一类数学规划来模拟接触？接触的离散性表明，我们可能需要某种形式的组合优化。事实上，最常见的转录方式是线性互补问题（LCP）\[324\]，由 \[325\] 和 \[326\] 引入。一个 LCP 通常写作

#ueq($ "find"_(upright(bold(w)) \, upright(bold(z))) quad upright("subject to") quad & upright(bold(w)) = upright(bold(q)) + upright(bold(M)) upright(bold(z)) \,\
 & upright(bold(w)) gt.eq 0 \, upright(bold(z)) gt.eq 0 \, upright(bold(w))^T upright(bold(z)) = 0 . $)

它们与一个（可能是非凸的）二次规划的最优性条件直接相关，并且 \[326\]\> 证明了由我们的刚体接触问题生成的 LCP 可以用 Lemke 算法求解。作为简写，我们将这些互补约束写作

#ueq($ "find"_(upright(bold(z))) quad upright("subject to") quad 0 lt.eq \( upright(bold(q)) + upright(bold(M)) upright(bold(z)) \) perp upright(bold(z)) gt.eq 0 . $)

完整的转录包含许多项，相对难以解析，所以与其深入其中，不如先从两个非常简单的例子开始。

#ubox("例", [时间步进 LCP：法向力])[
考虑我们最熟悉的简单质量块，受一个水平力驱动（具有双积分器动力学），但这次我们增加一面墙，使小车位置不能取负值：我们的非穿透约束是 $q gt.eq 0$。从物理上讲，这个约束由一个法向（水平）力 $f$ 来实现，从而得到运动方程：

#ueq($ m dot.double(q) = u + f . $)

#ufig-box([#image("figures/lcp_brick_normal_force.svg", width: 40%)], caption: [带 LCP 法向接触力的砖块模型：物块位置 $q$、控制输入 $u$ 与法向接触力 $f$。])

$f$ 定义为强制满足非穿透约束所需的力；显然以下两点成立：$f gt.eq 0$ 和 $q dot.op f = 0$。$q dot.op f = 0$ 是“互补约束”，在这里可以读作“要么 q 为零，要么力为零”（或两者同时成立）；这就是我们的“无超距力”约束，它显然是非凸的。事实证明，满足这些约束再加上 $q gt.eq 0$，就足以完全确定 $f$。

为了定义这个 LCP，我们首先对时间进行离散化，近似为

#ueq($ q \[ n + 1 \] = q \[ n \] + h v \[ n + 1 \] \,\
v \[ n + 1 \] = v \[ n \] + h / m \( u \[ n \] + f \[ n \] \) . $)

这几乎就是标准的欧拉近似，但请注意第一个方程右端使用了 $v \[ n + 1 \]$------这实际上是一种#link("https://en.wikipedia.org/wiki/Semi-implicit_Euler_method")[半隐式欧拉近似]，而这一选择在推导中至关重要。

给定 $h \, q \[ n \] \, v \[ n \] \,$ 和 $u \[ n \]$，我们可以通过求解以下 LCP，同时解出 $f \[ n \]$ 和 $q \[ n + 1 \]$：

#ueq($ q \[ n + 1 \] = \[ q \[ n \] + h v \[ n \] + h^2 / m u \[ n \] \] + h^2 / m f \[ n \]\
q \[ n + 1 \] gt.eq 0 \, quad f \[ n \] gt.eq 0 \, quad q \[ n + 1 \] dot.op f \[ n \] = 0 . $)

请花一点时间，确认这确实符合上面给出的 LCP 形式。

#ufig-box([#image("figures/lcp_brick_sol_vectors.svg", width: 40%)], caption: [LCP 中速度更新 $q[n+1]$ 与法向力 $f[q]$ 的关系（解向量示意）。])

注意：请不要把这个可视化与 LCP 解空间（在二维或更高维中）更常见的“互补锥”可视化\[324\]相混淆。

把解 $q \[ n + 1 \] \, f \[ n \]$ 作为 $q \[ n \] \, v \[ n \]$ 的函数画出来可能也有帮助。我在 $m = 1 \, h = 0.1 \, u \[ n \] = 0$ 的情况下画了如下图形：
]

在（时间步进、“冲量-速度”）LCP 公式中，我们以组合形式写出接触问题。在上面这个简单的例子中，互补约束迫使任何解要么位于正 x 轴（$f \[ n \] gt.eq 0$），要么位于正 y 轴（$q \[ n + 1 \] gt.eq 0$）。等式约束就是一条直线，它会在解处与这个约束流形相交。但在这个无摩擦的情形中，重要的是要认识到这些不过是一个凸优化问题的最优性条件：也就是我们上面用到的离散时间形式的高斯原理。用 $upright(bold(v))'$ 作为 $upright(bold(v)) \[ n + 1 \]$ 的简写，并在方程 (B.13) 中替换 $dot.double(upright(bold(q))) = frac(upright(bold(v))' - upright(bold(v)), h)$、将目标函数缩放 $h^2$ 倍，我们得到：

#ueq($ min_(upright(bold(v))') quad & 1 / 2 \( upright(bold(v))' - upright(bold(v)) - h upright(bold(M))^(- 1) bold(tau) \)^T upright(bold(M)) \( upright(bold(v))' - upright(bold(v)) - h upright(bold(M))^(- 1) bold(tau) \)\
upright("subject to") quad & 1 / h phi.alt \( upright(bold(q))' \) = 1 / h phi.alt \( upright(bold(q)) + h upright(bold(v))' \) approx 1 / h phi.alt \( upright(bold(q)) \) + upright(bold(n)) upright(bold(v))' gt.eq 0 . $)

如果我们把在施加接触冲量之前本应出现的下一时刻速度记作 $upright(bold(v))^(-) = upright(bold(v)) + h upright(bold(M))^(- 1) bold(tau)$，那么目标函数会更加简洁直观：

#ueq($ min_(upright(bold(v))') quad & 1 / 2 \( upright(bold(v))' - upright(bold(v))^(-) \)^T upright(bold(M)) \( upright(bold(v))' - upright(bold(v))^(-) \)\
upright("subject to") quad & 1 / h phi.alt \( upright(bold(q))' \) gt.eq 0 . $)

无摩擦接触动力学的 LCP 恰好就是这个凸（因为 $upright(bold(M)) succ.curly.eq 0$）二次规划的最优性条件，而接触冲量 $upright(bold(f)) gt.eq 0$ 再次扮演了拉格朗日乘子的角色（量纲为 $N dot.op s$）。

那么，为什么我们花这么多篇幅讨论 LCP 而不是 QP 呢？这是因为 LCP 还能表示更广泛的一类问题，这正是库仑摩擦的标准转录形式所导出的。在无限摩擦的极限情况下，我们可以增加一个约束，使每个接触点的切向速度等于零（但这些方程未必总有可行解）。一旦我们对摩擦力的大小施加限制，析取形式的非凸性就会露出其丑陋的一面。

#ubox("例", [时间步进 LCP：库仑摩擦])[
我们可以用 LCP 求得带库仑摩擦的可行解，但这需要借助松弛变量做一些技巧性的处理。对于这个具体情形，我认为用一个很简单的例子来说明最好。让我们取之前的砖块，去掉墙和轮子（这样砖块与地面之间就存在摩擦了）。

#ufig-box([#image("figures/lcp_brick_friction.svg", width: 40%)], caption: [带库仑摩擦的砖块模型：物块位置 $q$、控制输入 $u$ 与摩擦力 $f$。])

动力学与我们之前的例子相同，

#ueq($ m dot.double(q) = u + f \, $)

但这一次我用 $f$ 表示摩擦力，当 $dot(q) = 0$ 时它位于摩擦锥内部，当 $dot(q) eq.not 0 \;$ 时它位于摩擦锥边界上。这就是所谓的最大耗散原理\[325\]。这里法向力的大小始终为 $m g$，因此我们有 $\| f \| lt.eq mu m g \,$，其中 $mu$ 是摩擦系数。我们同样使用半隐式欧拉近似将其转化为离散时间。

现在，为了把摩擦约束写成线性互补问题（LCP），我们必须引入一些松弛变量。首先，我们把力分解为一个正分量和一个负分量：$f \[ n \] = f^(+) - f^(-) .$ 然后再引入一个变量 $v_(a b s)$，当速度非零（沿任一方向）时它非零。这样我们就可以写出 LCP：

#ueq($ "find"_(v_(a b s) \, f^(+) \, f^(-)) quad upright("subject to") &  & \
0 lt.eq v_(a b s) + v \[ n + 1 \] quad & perp & f^(+) gt.eq 0 \,\
0 lt.eq v_(a b s) - v \[ n + 1 \] quad & perp & f^(-) gt.eq 0 \,\
0 lt.eq mu m g - f^(+) - f^(-) quad & perp & v_(a b s) gt.eq 0 \, $)

其中每一处 $v \[ n + 1 \]$ 我们都展开为

#ueq($ v \[ n + 1 \] = v \[ n \] + h / m \( u + f^(+) - f^(-) \) . $)

简直让人头晕！但只要仔细推演，我们想要的所有约束都在其中。例如，当 $v \[ n + 1 \] > 0$ 时，必须有 $f^(+) = 0$、$v_(a b s) = v \[ n + 1 \]$ 和 $f^(-) = mu m g$。当 $v \[ n + 1 \] = 0$ 时，可以有 $v_(a b s) = 0$ 和 $f^(+) - f^(-) lt.eq mu m g$，并且这些力加起来必须等于 $v \[ n + 1 \] = 0$。
]

我们可以把所有内容整合起来，写出一个同时包含法向力和摩擦力的 LCP，二者由库仑摩擦联系在一起（在三维中使用摩擦锥的多面体近似）\[325\]。虽然任何 LCP 的解#link("https://en.wikipedia.org/wiki/Linear_complementarity_problem")[也可以表示为一个 QP 的解]，但这个问题对应的 QP 是非凸的。

==== B.3.3.2 Anitescu 的凸公式化

在 \[327\] 中，Anitescu 通过去掉最大耗散不等式、允许摩擦锥内的任意力，给出了该问题的自然凸公式化。考虑如下优化问题：

#ueq($ min_(upright(bold(v))') quad & 1 / 2 \( upright(bold(v))' - upright(bold(v))^(-) \)^T upright(bold(M)) \( upright(bold(v))' - upright(bold(v))^(-) \)\
upright("subject to") quad & 1 / h phi.alt \( upright(bold(q))' \) + mu upright(bold(d))_i upright(bold(v))' gt.eq 0 \, #h(2em) forall i in 1 \, . . . \, m $)

其中 $upright(bold(d))_i \, forall i in 1 \, . . . \, m$ 是一组在关节坐标下的切向行向量，用于参数化摩擦锥的多面体近似（如 \[325\] 所述）。重要的是，对于每个 $upright(bold(d))_i$，集合中还必须包含 $- upright(bold(d))_i$。通过写出拉格朗日函数，

#ueq($ L \( upright(bold(v))' \, upright(bold(beta)) \) = 1 / 2 \( upright(bold(v))' - upright(bold(v))^(-) \)^T upright(bold(M)) \( upright(bold(v))' - upright(bold(v))^(-) \) - sum_i beta_i \( 1 / h phi.alt \( upright(bold(q)) \) + \( upright(bold(n)) + mu upright(bold(d))_i \) upright(bold(v))' \) \, $)

并检查驻点条件：

#ueq($ frac(partial L, partial upright(bold(v))')^T = upright(bold(M)) \( upright(bold(v))' - upright(bold(v)) \) - h bold(tau) - sum_i beta_i \( upright(bold(n)) + mu upright(bold(d))_i \)^T = 0 \, $)

我们可以看到，与第 $i$ 个约束相关联的拉格朗日乘子 $beta_i gt.eq 0$ 是沿方向 $upright(bold(n)) - mu upright(bold(d))_i \,$ 的冲量大小（单位为 $N dot.op s$），其中 $upright(bold(n)) = frac(partial phi.alt, partial upright(bold(q)))$ 是接触法向；合力是这些多面体摩擦锥极射线的仿射组合。如上所述，该优化问题是一个 QP。

但要小心！虽然原始问题是凸的，对偶问题也总是凸的，但这里的目标函数可能是半正定的。这并不是错误------\[327\] 给出了几个简单的例子，其中 $upright(bold(v))'$ 的解是唯一的，但产生该解的冲量却不唯一（想想一张四条腿的桌子）。

当切向速度为零时，该约束是紧的；对于滑动接触，这种松弛实际上会使接触“水滑”式地脱离接触，因为 $phi.alt \( upright(bold(q))' \) gt.eq h mu upright(bold(d))_i upright(bold(v))' .$ 在我看来这是一个相当合理的近似，尤其是当 $h$ 较小时！

让我们继续写出对偶规划。为了让记号更简洁一些，我们把雅可比向量堆叠成 $upright(bold(J))_beta$，使其第 $i$ 行为 $upright(bold(n)) + mu upright(bold(d))_i$，于是有

#ueq($ frac(partial L, partial upright(bold(v))')^T = upright(bold(M)) \( upright(bold(v))' - upright(bold(v)) \) - h bold(tau) - upright(bold(J))_beta^T beta = 0 . $)

将其代回拉格朗日函数，我们得到对偶规划：

#ueq($ min_(beta gt.eq 0) 1 / 2 beta^T upright(bold(J))_beta upright(bold(M))^(- 1) upright(bold(J))_beta^T beta + 1 / h phi.alt \( upright(bold(q)) \) sum_i beta_i + beta^T upright(bold(J))_beta upright(bold(v))^(-) . $)

最后一点说明：为了简化记号，这里我只写了一个接触点，但当然我们会对每个接触点重复这些约束；\[327\] 研究了只包含 $phi.alt \( upright(bold(q)) \) lt.eq epsilon.alt$ 的潜在接触对的典型情形，其中 $epsilon.alt gt.eq 0$ 取较小的值。

==== B.3.3.3 Todorov 的正则化

根据 \[328\]，流行的 #link("http://www.mujoco.org/")[MuJoCo 模拟器] 使用了这种凸松弛的一个细微变体，其优化问题为：

#ueq($ min_lambda quad & 1 / 2 lambda^T upright(bold(J)) upright(bold(M))^(- 1) upright(bold(J))^T lambda + 1 / h lambda^T \( upright(bold(J)) upright(bold(v))^(-) - dot(upright(bold(x)))^d \) \,\
upright("subject to") quad & lambda in cal(F C) \( upright(bold(q)) \) \, $)

其中 $dot(upright(bold(x)))^d$ 是“期望接触速度”，$cal(F C) \( upright(bold(q)) \)$ 描述摩擦锥。摩擦锥约束看起来是新的，其实不然；注意 $upright(bold(J))^T lambda = upright(bold(J))_beta^T beta$，其中 $beta gt.eq 0$ 是多面体情形下摩擦锥的一种巧妙参数化。更大的区别在于线性项：\[328\] 提出了 $dot(upright(bold(x)))^d = upright(bold(J)) upright(bold(v)) - h cal(B) upright(bold(J)) upright(bold(v)) - h cal(K) \[ phi.alt \( upright(bold(q)) \) \, 0 \, 0 \]^T \,$，其中 $cal(B)$ 和 $cal(K)$ 是为产生临界阻尼响应而选取的稳定化增益。

我们应该如何理解这一点？如果展开线性项，你会发现这几乎正是我们从位置等式约束表述中得到（包括 Baumgarte 稳定化）的对偶形式。思考这种表述的含义是很有意思的------与 Anitescu 松弛类似，这里也可能出现某种“隔空受力”，因为我们完全没有表达 $lambda = 0$ 当 $phi.alt \( upright(bold(q)) \) > 0 .$ 在 Anitescu 方法中，这发生在依赖速度的边界层内；而在这里，如果你“高速冲入”------以足够大的相对速度朝接触运动，以至于稳定化项想要让你减速------这种情况也可能发生。

在对偶形式下，很自然地会考虑摩擦锥的完整锥形描述：

#ueq($ cal(F C) \( upright(bold(q)) \) = { upright(bold(lambda)) = \[ f_n \, f_(t 1) \, f_(t 2) \]^T divides f_n gt.eq 0 \, sqrt(f_(t 1)^2 + f_(t 2)^2) lt.eq mu f_n } . $)

由此得到的对偶优化问题具有二次目标函数和二阶锥约束（SOCP）。

MuJoCo 中还有许多其他重要的松弛处理。为了解决目标函数中的正不定性，\[328\] 通过在对角线上添加一个小项来松弛对偶目标函数。这保证了凸性，但凸优化问题仍然可能是病态的。目标函数中的稳定化项是另一种形式的松弛，\[328\] 还实现了对惯性矩阵添加额外的稳定化，称为“隐式阻尼惯性”（implicit damping inertia）。这些松弛可以显著提高仿真速度------既使每次凸优化求解更快，也允许仿真器采用更大的积分时间步长。MuJoCo 拥有一个专用求解器，能够以令人惊叹的速度仿真复杂场景------通常比实时快几个数量级。但这些松弛也可能被滥用------遗憾的是，物理上荒谬的 MuJoCo 仿真相当常见，尤其是当那些不太关心物理的研究者为了优化他们的学习曲线而随意修改仿真参数时！

==== B.3.3.4 半解析原始（SAP）求解器

我们在 Drake 中使用的接触求解器进一步扩展并改进了这一系列工作……\[329\]。

#utodo[松弛的无互补性表述：法向力 如果我们模拟前面用过的简单小车撞墙的例子，会得到什么样的方程？遵循 Todorov14 的思路，我们遇到的第一个松弛是加入“隐式阻尼惯性”，它通过正则化项 $b$ 参数化，在方程的显式形式中有效地增加了一些惯性和一些阻尼。于是，我们的离散时间小车动力学由 $ \( m + b \) frac(v \[ n + 1 \] - v \[ n \], h) = u \[ n \] + f \[ n \] - b v \[ n \] . $ 给出。剩下要计算的是 $f \[ n \]$，这正是有趣之处。受“软化高斯原理”（例如最小约束原理 Udwadia92）这一想法的启发，用软惩罚项代替硬约束，我们最终得到一个凸优化问题；在这个无摩擦的标量情形下，它简化为：$ f \[ n \] = "argmin"_(f gt.eq 0) 1 / 2 f^2 frac(1 + epsilon.alt, m + b) + f \( v^(-) - v^(*) \) \, $ 其中 $v^(-) = v \[ n \] + frac(h, m + b) \( u \[ n \] - b v \[ n \] \)$ 是接触冲量作用前下一步的速度。$v^(*)$ 是另一个正则化项：“期望接触速度”，其实现方式类似于 Baumgarte 稳定化：$ v^(*) = v \[ n \] - 2 h frac(1 + epsilon.alt, kappa) v \[ n \] - h frac(1 + epsilon.alt, kappa^2) q \[ n \] . $ 这引入了两个额外的松弛参数；MuJoCo 把 $epsilon.alt$ 称为“冲量正则化缩放因子”，把 $kappa$ 称为“误差衰减时间常数”。]

==== B.3.3.5 超越点接触

即将推出……平面上的盒子示例。多接触。

此外，单个点力无法刻画扭转摩擦之类的效应，并且在一些非常简单的情形下表现很差（想象一个放在桌面上的盒子）。因此，许多最有效的接触算法都把自己限制在非常有限/简化的几何形状上。例如，可以在机器人脚掌的四个角上放置“点接触”（零半径的球体）；在这种情况下，当这些点穿透其他物体/网格时，恰好在这些四个点上添加力，可以得到更一致的接触力位置和方向。相当多的仿真器，尤其是用于腿式机器人的仿真器，都采用这种做法。

在实践中，大多数碰撞检测算法在给定物体列表的情况下会返回一个“碰撞点对”列表（每对发生碰撞的物体对应一个点对，如果使用了前述“多接触”启发式方法则可能更多），而我们的接触力模型只是在这些点对之间附加弹簧。给定一个点对 $p_A$ 和 $p_B$，二者均以世界坐标表示，……

Drake 中的水弹性模型\[330\]。

#utodo[数值积分。连续系统的离散时间近似（很多 edX 学员在这部分遇到了困难。有人推荐了这个资源：http:\/\/web.mit.edu/10.001/Web/Course\_Notes/Differential\_Equations\_Notes/node3.html）]

== B.4 变分力学

分析力学（analytic mechanics，或称变分力学）领域为我们提供了对这些方程的许多不同且可能非常强大的诠释。虽然我们的虚功原理在很大程度上植根于机械功，但这些变分原理已被证明具有更广泛的普适性。在本讲义的语境中，变分原理还在力学与优化之间建立了深刻的联系。因此，让我们通过变分力学这一更一般的视角来重新审视上面的一些方程。

=== B.4.1 虚功

我们大多数人都熟悉这样一个概念：如果一个物体所受的全部外力（包括重力）之和为零，那么该物体处于平衡状态：

#ueq($ sum_i upright(bold(f))_i = 0 . $)

事实证明，直接处理力存在一些局限：力要求我们（任意地）定义一个坐标系，而且为了实现力的平衡，我们可能需要考虑系统中的#emph[所有]力，包括内力，例如将机器人各部件连接在一起的关节处的力。

因此，更好的做法不是直接考虑力，而是考虑这些力所做的#emph[功] $w$。功等于力乘以距离。它是一个标量，并且对坐标系的选择保持不变。即使对于一个处于平衡状态的系统，我们也可以讨论如果对系统的构型做一个无穷小变化时将会产生的#emph[虚功]。更妙的是，由于我们知道内力不做功，我们可以完全忽略它们，只考虑由构型变量的变分所产生的虚功。处于平衡的多体系统，其虚功必须为零：

#ueq($ delta w = sum_i upright(bold(tau))_i^T delta upright(bold(q)) = 0 . $)

注意，这些力是广义力（它们与 $upright(bold(q))$ 具有相同的维数）。我们可以利用运动学雅可比矩阵在笛卡尔力与广义力之间进行转换：$upright(bold(tau))_i = upright(bold(J))_i^T \( upright(bold(q)) \) upright(bold(f))_i .$ 特别地，由重力产生的力，或任何由“势能”函数描述的力，都可以写成

#ueq($ upright(bold(tau))_g = - frac(partial U_g \( upright(bold(q)) \), partial upright(bold(q)))^T . $)

如果所有的广义力都可以由这样一个势函数导出，那么我们还能走得更远。对于一个处于平衡的系统，势能函数的变分必须为零，$delta U \( upright(bold(q)) \) = 0 .$ 这可以直接由 $delta U = frac(partial U, partial upright(bold(q))) delta upright(bold(q))$ 和虚功原理得到。此外，要使系统处于#emph[稳定]平衡，$upright(bold(q))$ 不仅必须是势能的驻点，还必须是势能的#emph[极小值]点。这是本节中力学与优化之间的第一个重要联系。

=== B.4.2 达朗贝尔原理与惯性力

那么运动中的物体呢？达朗贝尔原理指出，我们可以通过简单地引入一个“惯性力”把动力学问题化为静力学问题，对于简单质点，惯性力就是我们熟悉的质量乘以加速度。为了对所有的 $delta upright(bold(q))$ 都有 $delta w = sum_i upright(bold(tau))_i^T delta upright(bold(q)) = 0 \,$，我们必须有 $sum_i upright(bold(tau))_i = 0 \,$，因此对于多体系统，我们知道惯性力必须是：

#ueq($ upright(bold(tau))_(i n e r t i a) = - upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) - upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) . $)

但这一项是从哪里来的呢？它是自然界“优化”某个标量函数的结果吗？

一个自然的候选是动能：$T \( upright(bold(q)) \, dot(upright(bold(q))) \) = 1 / 2 dot(upright(bold(q)))^T upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(q))) .$ 对动能取变分意味着什么，即 $delta T ?$ 到目前为止我们只对 $delta upright(bold(q))$ 取过变分，但动能同时依赖于 $upright(bold(q))$ 和 $dot(upright(bold(q)))$。我们不能独立地改变这些变量，但它们之间是如何关联的呢？

解决办法是不在单个点上取变分，而是沿一条轨迹取变分，在轨迹上 $delta upright(bold(q))$ 与 $delta dot(upright(bold(q)))$ 之间的关系是明确定义的。如果我们考虑

#ueq($ A \( upright(bold(q)) \( t \) \) = integral_(t_0)^(t_1) T \( upright(bold(q)) \, dot(upright(bold(q))) \) d t \, $)

那么对 $A$（使用#link("https://en.wikipedia.org/wiki/Calculus_of_variations")[变分法]）关于任意轨迹 $upright(bold(q)) \( t \)$ 的变分将具有如下形式：

#ueq($ delta A = A \( upright(bold(q)) \( t \) + delta upright(bold(q)) \( t \) \) - A \( upright(bold(q)) \( t \) = integral_(t_0)^(t_1) T \( upright(bold(q)) + delta upright(bold(q)) \( t \) \, dot(upright(bold(q))) + delta dot(upright(bold(q))) \( t \) \) d t - integral_(t_0)^(t_1) T \( upright(bold(q)) \( t \) \, dot(upright(bold(q))) \( t \) \) d t \, $)

其中 $delta upright(bold(q)) \( t \)$ 定义为 $upright(bold(q))$ 空间中一个任意的（微小）可微函数，它在 $t_0$ 和 $t_1 .$ 处为零。

#udetails([推导需要几个步骤，在大多数力学教材中都可以找到。点击这里查看我的版本。])[
我们可以展开第一个积分中的项：

#ueq($ T \( upright(bold(q)) \( t \) + upright(bold(q)) \( t \) \, thin dot(upright(bold(q))) \( t \) + delta dot(upright(bold(q))) \( t \) \) = T \( upright(bold(q)) \( t \) \, thin dot(upright(bold(q))) \( t \) \) + frac(partial T, partial upright(bold(q)) \( t \)) delta upright(bold(q)) \( t \) + frac(partial T, partial dot(upright(bold(q))) \( t \)) delta dot(upright(bold(q))) \( t \) . $)

将其代回并化简，得到：

#ueq($ delta A = integral_(t_0)^(t_1) \[ frac(partial T, partial upright(bold(q)) \( t \)) delta upright(bold(q)) \( t \) + frac(partial T, partial dot(upright(bold(q))) \( t \)) delta dot(upright(bold(q))) \( t \) \] d t . $)

现在对第二项使用分部积分：

#ueq($ integral_(t_0)^(t_1) frac(partial T, partial dot(upright(bold(q))) \( t \)) delta dot(upright(bold(q))) \( t \) d t = \[ frac(partial T, partial dot(upright(bold(q))) \( t \)) delta upright(bold(q)) \( t \) \]_(t_0)^(t_1) - integral_(t_0)^(t_1) frac(d, d t) frac(partial T, partial dot(upright(bold(q))) \( t \)) delta upright(bold(q)) \( t \) d t \, $)

并注意到右边的第一项为零，因为 $delta upright(bold(q)) \( t_0 \) = delta upright(bold(q)) \( t_1 \) = 0$。于是剩下

#ueq($ delta A = integral_(t_0)^(t_1) \[ frac(partial T, partial upright(bold(q))) - frac(d, d t) frac(partial T, partial dot(upright(bold(q)))) \] delta upright(bold(q)) \( t \) d t . $)

如果我们的目标是分析这个变分的驻点，那么这个量对任意 $upright(bold(q)) \( t \)$ 的积分都必须为零，因此我们必须有

#ueq($ frac(partial T, partial upright(bold(q))) - frac(d, d t) frac(partial T, partial dot(upright(bold(q)))) = 0 . $)
]

结果是，我们发现对于同时依赖于速度的量的变分驻点，$- frac(partial U \( upright(bold(q)) \), partial upright(bold(q)))^T$ 的自然推广是

#ueq($ tau_(i n e r t i a) = - frac(partial T, partial upright(bold(q)))^T + frac(d, d t) frac(partial T, partial dot(upright(bold(q))))^T . $)

这正是我们熟悉的 $upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) .$ 的（负）形式

=== B.4.3 平稳作用量原理

我们在上一节中使用的积分量 $A$ 通常被称为系统的“作用量”。更一般地，作用量定义为

#ueq($ A = integral_(t_0)^(t_1) L \( upright(bold(q)) \, dot(upright(bold(q))) \) d t \, $)

其中 $L \( upright(bold(q)) \, dot(upright(bold(q))) \)$ 是该系统合适的“拉格朗日量”。拉格朗日量的量纲是能量，但它并不是唯一确定的。任何能够生成正确的运动方程、并与物理定律相一致的函数，都可以作为拉格朗日量。对于我们的机械系统，拉格朗日量常见的形式就是上面给出的：$L = T - U$（动能减去势能）。由于涉及 $U \( upright(bold(q)) \)$ 的项并不直接依赖于 $dot(upright(bold(q)))$，它们只会贡献我们所期望的 $frac(partial U, partial upright(bold(q)))^T$ 项，因此对这个拉格朗日量取 $delta A = 0$ 是一次性生成整个运动方程的一种方法。就我们的目的而言，由于我们既关心保守力，也关心控制输入（作为广义力 $upright(bold(B)) upright(bold(u))$），虚功原理告诉我们，我们将有 $delta A + integral_(t_0)^(t_1) upright(bold(u))^T upright(bold(B))^T delta upright(bold(q)) \( t \) d t = 0 .$

变分力学的观点是：应当把这一标量 $L \( upright(bold(q)) \, dot(upright(bold(q))) \)$ 作为研究的核心对象（而不是依赖于坐标的力），而事实证明这一思想可以非常优美地推广。\[331\] 指出

#quote(block: true)[
最小作用量原理------更准确地说，是平稳作用量原理------是经典物理定律最紧凑的形式。这条简单的规则（可以写成一行）概括了一切！不仅是经典力学原理，还包括电磁学、广义相对论、量子力学，以及化学中所有已知的知识------一直深入到物质已知的最终组成单元：基本粒子。
]

#utodo[它只是一个平稳点，而不是极小值点。我能说稳定的轨迹就是极小值点吗？（这是势能情形的自然推广？）确切地说，它们在何种意义下是稳定的？]

=== B.4.4 哈密顿力学

在某些情况下，使用动力学的#link("https://en.wikipedia.org/wiki/Hamiltonian_mechanics")[哈密顿表述]可能更为合适，其状态变量为 $upright(bold(q))$ 和 $upright(bold(p))$（而非 $dot(upright(bold(q)))$），其中 $upright(bold(p)) = frac(partial L, partial dot(upright(bold(q))))^T = upright(bold(M)) dot(upright(bold(q)))$，得到的动力学为：

#ueq($ upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(q))) = & upright(bold(p))\
dot(upright(bold(p))) = & upright(bold(c))_H \( upright(bold(q)) \, upright(bold(p)) \) + tau_g \( upright(bold(q)) \) + upright(bold(B)) upright(bold(u)) \, #h(2em) upright("where") quad upright(bold(c))_H \( upright(bold(q)) \, upright(bold(p)) \) = 1 / 2 \( frac(partial \[ dot(upright(bold(q)))^T upright(bold(M)) \( upright(bold(q)) \) dot(upright(bold(q))) \], partial upright(bold(q))) \)^T . $)

回忆一下，哈密顿量是 $H \( upright(bold(p)) \, upright(bold(q)) \) = upright(bold(p))^T dot(upright(bold(q))) - L \( upright(bold(q)) \, dot(upright(bold(q))) \)$；这些运动方程就是我们所熟悉的 $dot(upright(bold(q))) = frac(partial H, partial upright(bold(p)))^T \, dot(upright(bold(p))) = - frac(partial H, partial upright(bold(q)))^T .$

== B.5 习题

#ubox("习题 1", [方块碰撞的时间步进 LCP 动力学])[
#ufig-box([#image("figures/block_collision.svg", width: 70%)], caption: [方块碰撞场景的初始条件。])

假设有一个宽度为 1 的物块 A 和一个宽度为 1 的物块 B，在无摩擦表面上相互作用。系统中单个物块的状态为 $arrow(x) = mat(delim: "[", q_x; dot(q)_x)$，表示相应物块的水平位置（位置点位于物块的几何中心）和水平速度。我们的初始条件为 $arrow(x)_0^(\( A \)) = mat(delim: "[", - 2; 3)$ 和 $arrow(x)_0^(\( B \)) = mat(delim: "[", 0; 0)$。换句话说，在时间步 $0$ 时，物块 A 正朝向位于原点处的静止物块 B 运动。

#enum(numbering: "(a)",
  [在隐式欧拉积分下，推导本习题开头描述的两物块碰撞场景在时间步 1、2、3 时的位置、速度和接触力。使用时间步长 $h = 1.0$ 和物块质量 $m_1 = m_2 = 1$。~#emph[提示：] 参见附录中的例 B.4，其中在半隐式积分下建立了单个小车与墙壁的线性互补问题（LCP）优化问题。在隐式欧拉积分中，位置和速度都用后向有限差分（$x \[ n + 1 \] = x \[ n \] + h f \[ n + 1 \]$）进行积分；而在半隐式积分中，只有位置用后向有限差分积分。~#emph[提示：] 要手工求解你的 LCP，你应当利用时间步进 LCP 会产生完全非弹性碰撞这一事实。碰撞的完全非弹性性质对碰撞期间的符号距离意味着什么？],
  [由于物块 B 是静止的，我们可能期望 $q_(1 \, x)^(\( A \)) = - 1$。为什么实际情况并非如此？],
  [在连续时间物理中，对于完全非弹性碰撞并满足动量守恒的情形，你预期碰撞后的速度是多少？这些速度与你的时间步进速度相比如何？]
)
]

