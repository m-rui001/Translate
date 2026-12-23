// 第 9 章 李雅普诺夫分析
#import "template.typ": *

#pagebreak(weak: true)

= 第 9 章 李雅普诺夫分析

最优控制为利用优化的语言来表述控制问题提供了一个强大的框架。但是，求解非线性系统的最优控制问题很困难！在许多情况下，我们其实并不关心找到#emph[最优]控制器，只要能找到一个保证完成指定任务的控制器就心满意足了。在许多情况下，我们仍然使用优化中的计算工具来表述这些问题，而在本章中，我们将学习一些工具，它们能够为那些复杂到无法求出最优反馈的系统提供有保证的控制解。

关于李雅普诺夫分析，有许多优秀的书籍；例如，\[12\] 是一本出色且易读的参考书，而 \[18\] 可以提供严谨的论述。在本章中，我将概述（不给出证明）李雅普诺夫分析中的一些关键定理，但随后也会介绍若干数值算法……其中许多算法新近才出现，尚未进入任何主流教科书。

== 9.1 李雅普诺夫函数

让我们从最喜欢的简单例子开始。

#ubox("例", [阻尼摆的稳定性])[
#ufig-box([#image("figures/simple_pend.svg", width: 25%)], caption: [单摆示意图。])

回顾一下，阻尼单摆的运动方程可写为

#ueq($ m l^2 dot.double(theta) + m g l sin theta = - b dot(theta) \, $)

我将阻尼写在右侧，是为了提醒我们：这是我们建模的一个外部力矩。

这些方程表示一个简单的二阶微分方程；在第 2 章中，我们较为详细地讨论了关于这个微分方程解的已知结论------实际上，我们无法得到 $theta \( t \)$ 关于初始条件的闭式解。由于无法解析地给出解，我们在第 2 章中采用了图形分析，并确认了这样一个直觉：系统中存在不动点（对于每个整数 $k$，在 $theta = k pi$ 处），并且位于 $theta = 2 pi k$ 的不动点是渐近稳定的，且具有较大的吸引域。图形分析给了我们这一直觉，但我们能否真正证明这一稳定性性质呢？能否采用一种也许同样适用于复杂得多的系统的方法呢？

一条前进的路线是考察系统的总能量（动能加势能），我们可以将其写为：

#ueq($ E \( theta \, dot(theta) \) = 1 / 2 m l^2 dot(theta)^2 - m g l cos theta . $)

回顾一下，这个能量函数的等值线就是无阻尼摆的轨道。

#ufig-box([#image("figures/pend_undamped_phase.svg", width: 50%)], caption: [无阻尼单摆的相图。])

证明向下不动点稳定性的一条自然途径，是论证阻尼摆（$b > 0$）的能量（几乎总是）减小，因此系统最终会在最小能量 $E = - m g l$ 处静止，而这种情况出现在 $theta = 2 pi k$。下面我们把这一论证表述得更精确一些。

对能量求时间导数可得

#ueq($ frac(d, d t) E = frac(partial E, partial theta) dot(theta) + frac(partial E, partial dot(theta)) dot.double(theta) = dot(theta) \( m l^2 dot.double(theta) + m g l sin theta \) = - b dot(theta)^2 lt.eq 0 . $)

因此，我们知道能量永远不会增加，能量是有界的，并且能量在向下（稳定）的不动点处取得最小值。此外，我们现在还知道，只要 $dot(theta) eq.not 0$，能量就严格减小。我们已经接近目标了。

为了证明系统渐近收敛到某个不动点，我们还需要一个观察。对于满足 $dot(theta) = 0$ 的非不动点状态，有 $dot(E) = 0$，但这只是瞬时成立。片刻之后，系统会再次具有非零速度，并再次开始耗散能量。综合来看，这些论证足以证明：当 $t arrow.r oo$ 时，$upright(bold(x)) arrow.r$ 一个不动点。下面我们会把这一论证推广得更一般、更精确。
]

这是一个重要的例子。它表明，即使系统的实际轨迹（在解析意义上）非常复杂，我们仍可以用一个相对简单的函数------系统的总能量------来描述摆的某些长期动力学行为。它还展示了使用能量类函数证明渐近稳定性的一个微妙之处：这类函数只是不增，而非严格递减。

李雅普诺夫函数将能量函数这一概念推广到更一般的系统，而这些系统未必在某种机械能的意义上是稳定的。只要我能找到任意一个正函数，记为 $V \( upright(bold(x)) \)$，并且它在系统演化过程中随时间减小，那么我就有可能利用 $V$ 对系统的长期行为作出判断。$V$ 被称为#emph[李雅普诺夫函数]。

回顾一下，我们曾为非线性系统不动点的稳定性定义了三个不同概念：李雅普诺夫意义下的稳定性（i.s.L）、渐近稳定性和指数稳定性。我们可以依次使用李雅普诺夫函数来证明这三种性质。

#ubox("定理", [李雅普诺夫直接法（用于局部稳定性）])[
给定系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续，并且对于原点周围某个区域 $cal(D)$（具体而言，是 $upright(bold(R))^n$ 中包含原点的一个开子集），如果我能构造一个标量、连续可微的函数 $V \( upright(bold(x)) \)$，使得

#ueq($ V \( upright(bold(x)) \) > 0 \, forall upright(bold(x)) in cal(D) \\ { 0 } quad V \( 0 \) = 0 \, upright(" and")\
dot(V) \( upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \) lt.eq 0 \, forall upright(bold(x)) in cal(D) \\ { 0 } quad dot(V) \( 0 \) = 0 \, $)

那么原点 $\( upright(bold(x)) = 0 \)$ 在李雅普诺夫意义下是稳定的（i.s.L.）。\[注：记号 $A \\ B$ 表示集合 $A$ 去掉 $B$ 中的元素。\]

如果此外还有

#ueq($ dot(V) \( upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \) < 0 \, forall upright(bold(x)) in cal(D) \\ { 0 } \, $)

那么原点是（局部）渐近稳定的。并且如果有

#ueq($ dot(V) \( upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \) lt.eq - alpha V \( x \) \, forall upright(bold(x)) in cal(D) \\ { 0 } \, $)

对某个 $alpha > 0 \,$ 成立，那么原点是（局部）指数稳定的。
]

注意，下文我们将用记号 $V succ 0$ 表示#emph[正定函数]，即对任意 $upright(bold(x)) eq.not 0$ 都有 $V \( 0 \) = 0$ 且 $V \( upright(bold(x)) \) > 0 \,$。如果该性质在 $cal(D)$ 上成立（$forall x in cal(D)$），我们可以说“在 $cal(D)$ 上正定”。类似地，用 $V succ.curly.eq 0$ 表示半正定，用 $V prec 0$ 表示负定函数，等等。

这里的直觉与我们在单摆例子中所作的能量论证完全相同：由于 $dot(V) \( x \)$ 始终为零或负，随着时间推移，$V \( x \)$ 的值只会减小（或保持不变）。在子集 $cal(D)$ 内，对于任意 $epsilon.alt$ 球，我都可以选取一个 $delta$ 使得 $\| x \( 0 \) \|^2 < delta arrow.r.double \| x \( t \) \|^2 < epsilon.alt \, forall t$：只要把 $delta$ 取得足够小，使得 $V \( x \)$ 在 $delta$ 球内所能取到的最大值（即 $V \( x \)$）对应的下水平集完全包含在 $epsilon.alt$ 球内即可。由于 $V$ 的值随时间只会减小（或保持常数），这就给出了 i.s.L. 意义下的稳定性。如果 $dot(V)$ 在远离原点处严格为负，那么系统最终必然到达原点（渐近稳定性）。指数条件则由 $forall t > 0 \, V \( upright(bold(x)) \( t \) \) lt.eq V \( upright(bold(x)) \( 0 \) \) e^(- alpha t) .$ 推出。

注意，上面分析的系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$ 不包含任何控制输入。李雅普诺夫分析既可以用来研究系统的被动动力学，也可以用来研究闭环系统的动力学（例如对象与控制器连接成反馈回路）。我们将在后文看到李雅普诺夫函数思想向输入-输出系统的推广。

=== 9.1.1 全局稳定性

不动点在 i.s.L. 意义下稳定，本质上是局部的稳定性概念（用原点周围的 $epsilon.alt$ 球和 $delta$ 球来定义），但渐近稳定性和指数稳定性的概念可以全局地应用。只需稍作修改，李雅普诺夫定理同样适用于这种情形。

#ubox("定理", [用于全局稳定性的李雅普诺夫分析])[
给定系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续，如果我能构造一个标量、连续可微的函数 $V \( upright(bold(x)) \)$，使得

#ueq($ V \( upright(bold(x)) \) succ 0 \,\
dot(V) \( upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \) prec 0 \, upright(" and")\
V \( upright(bold(x)) \) arrow.r oo upright(" whenever ") \| \| upright(bold(x)) \| \| arrow.r oo \, $)

那么原点 $\( upright(bold(x)) = 0 \)$ 是全局渐近稳定的（G.A.S.）。

如果此外还有

#ueq($ dot(V) \( upright(bold(x)) \) prec.curly.eq - alpha V \( upright(bold(x)) \) \, $)

对某个 $alpha > 0$ 成立，那么原点是全局指数稳定的。
]

关于 $\| \| upright(bold(x)) \| \| arrow.r oo$ 时行为的新条件被称为“#link("https://en.wikipedia.org/wiki/Radially_unbounded_function")[径向无界]”，它是为了确保即使 $V$ 减小，轨迹也不会发散至无穷；该条件仅在进行全局稳定性分析时需要。径向无界条件是充分条件，但并非必要条件；也可以引入其他条件来保证系统避免这种病态行为。更关键的是，所得轨迹 $upright(bold(x)) \( t \)$ 在所有 $t$ 上都是有界的。

=== 9.1.2 LaSalle 不变性原理

你可能已经注意到，上述陈述与我们证明摆稳定性时的论证之间存在脱节。在摆的例子中，使用机械能得到的时间导数仅为负半定，但我们最终论证了不动点是渐近稳定的。这需要额外的工作，涉及这样一个事实：不动点是系统唯一能在 $dot(E) = 0$ 的条件下保持停留的位置；任何其他满足 $dot(E) = 0$ 的状态都只是暂态的。我们可以将这一思想形式化，用于更一般的李雅普诺夫函数表述------这就是 LaSalle 定理。

#ubox("定理", [LaSalle 定理])[
给定系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续。如果我们能构造一个标量函数 $V \( upright(bold(x)) \)$，其导数连续，并且满足

#ueq($ V \( upright(bold(x)) \) succ 0 \, quad dot(V) \( upright(bold(x)) \) prec.curly.eq 0 \, $)

且当 $\| \| upright(bold(x)) \| \| arrow.r oo$ 时，$V \( upright(bold(x)) \) arrow.r oo$，那么 $upright(bold(x))$ 将收敛到满足 $dot(V) \( upright(bold(x)) \) = 0$ 的最大#emph[不变集]。
]

需要明确的是，动力系统的#emph[不变集] $cal(G)$ 是满足 $upright(bold(x)) \( 0 \) in cal(G) arrow.r.double forall t > 0 \, upright(bold(x)) \( t \) in cal(G)$ 的集合。换句话说，一旦进入该集合，就永远不会离开。满足 $dot(V) \( upright(bold(x)) \) = 0$ 的“最大不变集”不必是连通的；事实上，在摆的例子中，每个不动点都是满足 $dot(V) = 0$ 的不变集，因此最大不变集就是系统所有不动点的#emph[并集]。LaSalle 定理还有一些适用于某一区域内的变体。例如，摆的总能量实际上并不满足径向无界条件（当 $theta arrow.r oo$ 时，能量是有限的），但注意到对于所有初始条件，$upright(bold(x)) \( t \)$ 都是有界的，这就足以应用 LaSalle 定理的一个变体 \[18\]，§4.2。

找到一个满足 $dot(V) prec 0$ 的李雅普诺夫函数，比找到一个满足 $dot(V) prec.curly.eq 0$ 的函数更困难。LaSalle 定理使我们能够在这种情况下对#emph[渐近]稳定性作出判断。在摆的例子中，每个满足 $dot(theta) = 0$ 的状态都有 $dot(E) = 0$，但只有不动点位于最大不变集中。

#ubox("例", [小车-摆系统的起摆])[
回顾#link("acrobot.html#cartpole_swingup")[利用部分反馈线性化为小车-摆系统生成起摆控制器的例子]。我们首先只考察摆（单摆）的动力学，写出其能量：

#ueq($ E \( upright(bold(x)) \) = 1 / 2 dot(theta)^2 - cos theta \, $)

期望能量为 $E^d = 1$，两者之差为 $tilde(E) \( upright(bold(x)) \) = E \( upright(bold(x)) \) - E^d .$。我们能够证明，所提出的控制器产生

#ueq($ dot(tilde(E)) = - k dot(theta)^2 cos^2 theta tilde(E) \, $)

其中 $k$ 是我们可以选择的正增益。我们说，这样就很好了！

现在我们已经有了工具，可以理解到，实际上我们拥有一个李雅普诺夫函数

#ueq($ V \( upright(bold(x)) \) = 1 / 2 tilde(E)^2 \( upright(bold(x)) \) \, $)

而我们已经证明的是 $dot(V) lt.eq 0$。根据 LaSalle 定理，我们只能推断闭环系统将收敛到最大不变集，而这里正是整个同宿轨道：$tilde(E) \( upright(bold(x)) \) = 0$。为了稳定 upright，我们必须切换到 LQR 控制器。

#ufig-box([#image("data/shot_cartpole_swingup_V.png", width: 78%)], caption: [李雅普诺夫函数 $V(bold(x)) = 1/2 tilde(E)^2 (bold(x))$。])

#ufig-box([#image("data/shot_cartpole_swingup_Vdot.png", width: 78%)], caption: [李雅普诺夫函数的时间导数 $dot(V)(bold(x))$。])

从图中可以看到，$dot(V) \( upright(bold(x)) \)$ 最终是一个非常不简单的函数！在接下来的各节中，我们将开发计算工具，以验证这种复杂度系统的李雅普诺夫/LaSalle 条件。
]

=== 9.1.3 与 Hamilton-Jacobi-Bellman 方程的关系

到这里，你可能想知道李雅普诺夫函数与我们在动态规划背景下讨论的代价函数之间是否存在某种联系。毕竟，代价函数也通过一个标量函数捕捉到了系统长期动力学的大量信息。如果我们重新考察 HJB 方程，就可以看到这种联系

#ueq($ 0 = min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) . \] $)

假设我们能够求出最优的 $upright(bold(u))^(*) \( upright(bold(x)) \)$，那么就得到 $0 = ell \( upright(bold(x)) \, upright(bold(u))^(*) \) + frac(partial J^(*), partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u))^(*) \)$，或者简单地写为

#ueq($ dot(J)^(*) \( upright(bold(x)) \) = - ell \( upright(bold(x)) \, upright(bold(u))^(*) \) #h(2em) upright("vs") #h(2em) dot(V) \( upright(bold(x)) \) prec.curly.eq 0 . $)

换句话说，在最优控制中，我们必须找到一个代价函数，使其对每个 $upright(bold(x))$ 都与该梯度相匹配；这非常困难，而且需要求解一个可能具有很高维数的偏微分方程。相比之下，李雅普诺夫分析要求的东西少得多------只需找到任意一个对所有状态都以任意速率下降的函数。这在理论研究中可能容易得多，对我们的数值算法也是如此。还要注意，如果我们确实找到了最优代价函数 $J^(*) \( upright(bold(x)) \)$，那么只要 $ell \( upright(bold(x)) \, upright(bold(u))^(*) \( upright(bold(x)) \) \) succ.curly.eq 0$，它也可以充当李雅普诺夫函数。

#utodo[加入不稳定性结果，如 Briat15 定理 2.2.5 所述。]

=== 9.1.4 用于估计吸引域的李雅普诺夫函数

李雅普诺夫函数与不变集概念之间还有另一个非常重要的联系：#emph[李雅普诺夫函数的任何子水平集也都是不变集]。这使我们能够利用李雅普诺夫函数的子水平集来近似非线性系统的吸引域。对于一个局部吸引的不动点 $upright(bold(x))^(*)$，通往 $upright(bold(x))^(*)$ 的#emph[吸引域]是满足 $upright(bold(x)) \( 0 \) in cal(D) arrow.r.double lim_(t arrow.r oo) upright(bold(x)) \( t \) = upright(bold(x))^(*) .$ 的最大集合 $cal(D) subset.eq cal(X)$。吸引域始终是开集、连通集和不变集（带有边界）。

#ubox("定理", [李雅普诺夫不变集与吸引域定理])[
给定系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续，如果我们可以找到一个标量函数 $V \( upright(bold(x)) \) succ 0$ 以及一个有界子水平集

#ueq($ cal(G) : { upright(bold(x)) \| V \( upright(bold(x)) \) lt.eq rho } $)

使得在其上

#ueq($ forall upright(bold(x)) in cal(G) \, dot(V) \( upright(bold(x)) \) prec.curly.eq 0 \, $)

那么 $cal(G)$ 是一个不变集。根据 LaSalle 定理，$upright(bold(x))$ 将收敛到 $cal(G)$ 上满足 $dot(V) = 0$ 的最大不变子集。

如果在 $cal(G)$ 中 $dot(V) \( upright(bold(x)) \) prec 0$，那么原点局部渐近稳定，并且集合 $cal(G)$ 位于该不动点的吸引域内。另一方面，如果在 $cal(G)$ 中 $dot(V) \( upright(bold(x)) \) prec.curly.eq 0$，且 $upright(bold(x)) = 0$ 是 $cal(G)$ 上满足 $dot(V) = 0$ 的唯一不变子集，那么原点渐近稳定，并且集合 $cal(G)$ 位于该不动点的吸引域内。
]

#ubox("例", [一维系统的吸引域])[
考虑一阶一维系统 $dot(x) = - x + x^3 .$。我们可以利用图形分析工具快速理解这个系统。

#ufig-box([#image("figures/cubicPolynomialExample.svg", width: 80%)], caption: [一阶系统 $dot(x) = -x + x^3$ 的图像。])

在原点附近，$dot(x)$ 看起来像 $- x$，而随着我们逐渐远离原点，它越来越像 $x^3$。原点是一个稳定不动点，$plus.minus 1$ 是不稳定不动点。事实上，我们可以从图像上直观推断，原点处稳定不动点的吸引域是 $upright(bold(x)) in \( - 1 \, 1 \)$。让我们看看能否用李雅普诺夫论证来证明这一点。

首先，我们对原点附近的动力学进行线性化，并利用线性系统的李雅普诺夫方程来寻找候选的 $V \( upright(bold(x)) \)$。由于线性化是 $dot(x) = - x$，若取 $upright(bold(Q)) = 1$，则会发现 $upright(bold(P)) = 1 / 2$ 是代数李雅普诺夫方程 (9.1) 的正定解。接着进行

#ueq($ V \( upright(bold(x)) \) = 1 / 2 x^2 \, $)

我们得到

#ueq($ dot(V) = x \( - x + x^3 \) = - x^2 + x^4 . $)

该函数在原点处为零，在 $\| x \| < 1$ 时为负，在 $\| x \| > 1$ 时为正。因此，我们可以得出结论：次水平集 $V < 1 / 2$ 是不变集，并且集合 $x in \( - 1 \, 1 \)$ 位于非线性系统的吸引域内。事实上，这一估计是紧的。
]

=== 9.1.5 使用“公共李雅普诺夫函数”进行鲁棒性分析

虽然我们将把大多数鲁棒性分析的讨论推迟到#link("robust.html")[本笔记的后续部分]，但我们在上面的例子中针对线性系统简要引入的#emph[公共李雅普诺夫函数]概念，可以很容易地推广到非线性系统和吸引域分析。假设你有一个动力学系统的模型，但对其中的某些参数并不确定。例如，你有一个四旋翼的模型，对其质量和长度相当有把握（这两者都很容易测量），但对其转动惯量没有把握。鲁棒性分析的一种方法是定义有界不确定性，它可以采取如下形式：

#ueq($ dot(upright(bold(x))) = f_alpha \( upright(bold(x)) \) \, quad alpha_(m i n) lt.eq alpha lt.eq alpha_(m a x) \, $)

其中 $alpha$ 是你模型中的不确定参数向量。也可以对不确定性的界作出更丰富的设定，但对于我们的例子而言，这样就足够了。

在标准李雅普诺夫分析中，我们寻找一个对所有 $upright(bold(x))$ 都沿其减小的函数，以便对系统的长期动力学作出判断。在共同李雅普诺夫分析中，如果能找到一个对 $alpha$ 的所有可能取值都沿其减小的单一李雅普诺夫函数，我们就可以对不确定系统的长期动力学作出许多类似的判断。如果能找到这样的函数，我们就可以利用它，以我们已经讨论过的各种方式作出判断（局部、区域或全局；李雅普诺夫意义、渐近或指数意义）。

#ubox("例", [具有增益不确定性的一维系统])[
让我们考虑上面使用过的同一个一维例子，但在动力学中加入一个不确定参数。具体而言，考虑系统：

#ueq($ dot(x) = - x + alpha x^3 \, quad 3 / 4 < alpha < 3 / 2 . $)

绘制 $alpha$ 取若干值时的一维动力学图像，我们可以看到原点的固定点仍然是稳定的，但该固定点的#emph[鲁棒吸引域]（下图中以蓝色阴影表示）小于系统在 $alpha = 1$ 时的吸引域。

#ufig-box([#image("figures/cubicPolynomialExample_gain_uncertainty.svg", width: 80%)], caption: [不同 $alpha$ 值下原点的鲁棒吸引域（蓝色阴影区域）。])

采用与上面相同的李雅普诺夫候选函数 $V = 1 / 2 x^2$，我们有

#ueq($ dot(V) = - x^2 + alpha x^4 . $)

该函数在原点处为零，并且只要 $x^2 > alpha x^4$，对于所有 $alpha$ 它都为负，即

#ueq($ \| x \| < 1 / sqrt(alpha_(m a x)) = sqrt(2 / 3) . $)

因此，我们可以得出结论：$\| x \| < sqrt(2 / 3)$ 位于该不确定系统的鲁棒吸引域内。
]

并非所有形式的不确定性都像那个例子中的增益不确定性那样容易处理。对于许多形式的不确定性，我们甚至可能不知道不确定系统的固定点位于何处。在这种情况下，我们往往仍然可以使用共同李雅普诺夫函数，对系统给出某些保证，例如#emph[鲁棒集不变性]保证。例如，如果四旋翼模型中存在不确定参数，你可能可以接受四旋翼稳定在俯仰角为 $0.01$ 弧度的状态，但你会希望保证它绝对不会翻转并撞向地面。

#ubox("例", [具有加性不确定性的一维系统])[
现在考虑系统：

#ueq($ dot(x) = - x + x^3 + alpha \, quad - 1 / 4 < alpha < 1 / 4 . $)

绘制 $alpha$ 取若干值时的一维动力学图像，这一次我们可以看到固定点不一定位于原点；固定点的位置会随 $alpha$ 的取值而移动。但利用不变集论证，我们应当能够保证：如果初始位置靠近原点，不确定系统就会一直保持在原点附近。

#ufig-box([#image("figures/cubicPolynomialExample_additive_uncertainty.svg", width: 80%)], caption: [加性不确定系统在若干 $alpha$ 值下的一维动力学图像。])

采用与上文相同的李雅普诺夫候选函数 $V = 1 / 2 x^2$，我们有

#ueq($ dot(V) = - x^2 + x^4 + alpha x . $)

这个李雅普诺夫函数使我们能够轻松验证，例如 $V lt.eq 1 / 3$ 是一个#emph[鲁棒不变集]，因为只要 $V = 1 / 3$，就有

#ueq($ forall alpha in \[ alpha_(m i n) \, alpha_(m a x) \] \, quad dot(V) \( x \, alpha \) < 0 . $)

因此，$V$ 不可能从小于三分之一的位置出发，再跨越到大于三分之一的位置。为了理解这一点，请注意

#ueq($ V = 1 / 3 quad arrow.r.double quad x = plus.minus sqrt(2 / 3) quad arrow.r.double quad dot(V) = - 2 / 9 plus.minus alpha sqrt(2 / 3) < 0 \, forall alpha in \[ - 1 / 4 \, 1 / 4 \] . $)

注意，这个不变集并非所有子水平集都是不变集。例如，$V < 1 / 32$ 不满足这一条件，而且通过直观观察可以看出，它实际上并不是鲁棒不变集。
]

#utodo[鲁棒四旋翼示例]

=== 9.1.6 屏障函数

李雅普诺夫函数用于证明稳定性，或确定某个区域的不变性。但同样的条件也可以用于证明动力系统的状态#emph[不会进入]状态空间中的某个区域。这非常有用，例如可以验证自动驾驶汽车不会发生碰撞，或者步行机器人不会摔倒。以这种方式使用时，我们将相应的函数 $cal(B) \( upright(bold(x)) \)$ 称为“屏障函数”。

#ubox("定理", [屏障函数])[
给定一个由 $dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \)$ 描述的连续可微动力系统，如果我能找到一个函数 $cal(B) \( upright(bold(x)) \)$，使得 $forall upright(bold(x)) \, dot(cal(B)) \( upright(bold(x)) \) lt.eq 0$，那么系统将永远不会进入满足 $cal(B) \( upright(bold(x)) \( t \) \) > cal(B) \( upright(bold(x)) \( 0 \) \) .$ 的状态

特别地，如果我们确保在状态空间的“失效”区域内 $forall upright(bold(x))$，从而有 $cal(B) \( upright(bold(x)) \) > 0$，那么水平集 $cal(B) \( upright(bold(x)) \) = 0$ 就可以充当一个#emph[屏障]，证明初始条件满足 $cal(B) \( upright(bold(x)) \) < 0$ 的轨迹永远不会进入失效集。
]

对于在一个区域上验证这些条件、考虑分段多项式动力学、最坏情况鲁棒性等情形，存在自然的扩展方法。

== 9.2 利用凸优化进行李雅普诺夫分析

到目前为止，我所介绍的李雅普诺夫分析的主要局限之一，是为有趣的系统找到合适的李雅普诺夫候选函数可能非常困难，对于欠驱动系统而言尤其如此。（在我的词汇中，“欠驱动”几乎就是“有趣”的同义词。）即使有人为一般的非线性系统提供了一个李雅普诺夫候选函数，李雅普诺夫条件也可能难以检验------例如，如果 $dot(V)$ 是定义在向量 $upright(bold(x))$ 上的某种极其复杂的非线性函数，我该如何检验 $dot(V)$ 在除原点以外的所有 $upright(bold(x))$ 上都是严格负的？

在本节中，我们将介绍一些计算方法，用于验证李雅普诺夫条件，甚至用于搜索李雅普诺夫函数本身（的系数）。

如果你设想用数值算法来检验复杂李雅普诺夫函数和复杂动力学系统中的李雅普诺夫条件，首先想到的可能是在大量采样点上计算 $V$ 和 $dot(V)$，并检查 $V$ 是否为正、$dot(V)$ 是否为负。#link("https://github.com/RobotLocomotion/drake/blob/master/systems/analysis/test/lyapunov_test.cc")[这种方法确实有效]，并且有可能结合一些光滑性或正则性假设，将结论推广到采样点之外。但在许多情况下，我们能够做得更好------提供优化算法，无需密集采样即可严格验证这些条件对#emph[所有 $upright(bold(x))$] 都成立；这些算法还会为搜索李雅普诺夫函数提供额外的助力。

=== 9.2.1 线性系统

上面探讨的李雅普诺夫条件用于线性系统时，形式尤其简洁。

#ubox("定理", [稳定线性系统的李雅普诺夫分析])[
假设你有一个线性系统 $dot(upright(bold(x))) = upright(bold(A)) upright(bold(x))$，并且能够找到一个李雅普诺夫函数

#ueq($ V \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(P)) upright(bold(x)) \, quad upright(bold(P)) = upright(bold(P))^T succ 0 \, $)

它还满足

#ueq($ dot(V) \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(P)) A upright(bold(x)) + upright(bold(x))^T upright(bold(A))^T upright(bold(P)) upright(bold(x)) prec 0 . $)

那么原点就是全局指数稳定的。
]

注意，$upright(bold(P)) succ 0$ 满足径向无界条件，并且导数条件等价于矩阵条件

#ueq($ upright(bold(P)) A + upright(bold(A))^T upright(bold(P)) prec 0 . $)

对于稳定线性系统，二次型李雅普诺夫函数的存在性实际上是必要条件（同时也是充分条件）。此外，如果 $upright(bold(A))$ 是稳定的，那么总能通过求解矩阵李雅普诺夫方程

#ueqno($ upright(bold(P)) A + upright(bold(A))^T upright(bold(P)) = - upright(bold(Q)) \, $, "(9.1)")

得到正定解，从而找到一个李雅普诺夫函数，其中 $upright(bold(Q)) = upright(bold(Q))^T succ 0$ 可以任意选取。

#utodo[在此添加一个示例。二重积分器？重新分析 LQR 的输出？]

这是一个非常有力的结论------对于非线性系统，找到李雅普诺夫函数可能很困难，但对于线性系统则很直接。事实上，人们经常利用这一结果来构造非线性系统的候选李雅普诺夫函数，例如，将方程线性化，求解一个局部线性李雅普诺夫函数，它应当在一个不动点附近有效。

线性系统的李雅普诺夫分析与凸优化之间有着极其重要的联系。具体而言，我们也可以用#emph[半正定规划]（SDP）来表述上面线性系统的李雅普诺夫条件。半正定规划是凸优化的一个子集------凸优化是一类极其重要的问题，对于这类问题，我们可以设计出高效的算法，并保证找到全局最优解（在数值容差范围内，且排除数值困难）。

如果你对凸优化不太了解，或者想快速复习一下，请花几分钟阅读附录中的优化基础内容。本节的主要要求是认识到：可以构造高效的优化问题，其中约束包括规定一个或多个矩阵为半正定矩阵（PSD）。这些矩阵必须由决策变量的线性组合构成。举一个简单的例子，优化

#ueq($ min_a a \, quad upright("subject to") mat(delim: "[", a, 0; 0, 1) succ.curly.eq 0 \, $)

会返回 $a = 0$（在数值容差范围内）。

这一点对线性系统来说立竿见影。例如，我们可以通过使用参数 $upright(bold(p))$ 填充对称矩阵 $upright(bold(P))$，然后写出如下 SDP，来表述线性系统 $dot(upright(bold(x))) = upright(bold(A)) upright(bold(x))$ 的李雅普诺夫函数搜索问题：

#ueqno($ "find"_(upright(bold(p))) quad upright("subject to") quad upright(bold(P)) succ.curly.eq 0 \, quad upright(bold(P)) A + upright(bold(A))^T upright(bold(P)) prec.curly.eq 0 . $, "(9.2)")

不过，你大概不会采用这种特定的表述方式，因为求解简单李雅普诺夫方程有专门的算法，效率更高，数值稳定性也更好。但 SDP 表述确实带来了新的内容------它将为我们提供第一个鲁棒性分析的例子。具体而言，我们现在可以轻松地表述不确定线性系统的#emph[“公共李雅普诺夫函数”]搜索问题。

#ubox("例", [线性系统的公共李雅普诺夫分析])[
假设有一个由方程 $dot(upright(bold(x))) = upright(bold(A)) upright(bold(x))$ 支配的系统，其中矩阵 $upright(bold(A))$ 未知，但其不确定元素可以有界。表示这种不确定性集合有多种方式；我们选择通过将 $upright(bold(A))$ 描述为若干已知矩阵的凸组合来表述：

#ueq($ upright(bold(A)) = sum_i beta_i upright(bold(A))_i \, quad sum_i beta_i = 1 \, quad forall i \, beta_i > 0 . $)

这只是规定不确定性的一种方式；从几何上看，它描述的是不确定参数空间中的一个多边形（位于 $upright(bold(A))$ 的元素空间中，其中每个 $upright(bold(A))_i$ 都是该多边形的一个顶点）。

#ufig-box([#image("data/affine_combination_of_matrices.svg", width: 50%)], caption: [不确定矩阵参数空间中的仿射组合多面体。])

现在我们可以利用

#ueq($ "find"_(upright(bold(p))) quad upright("subject to") quad upright(bold(P)) succ.curly.eq 0 \, quad forall_i \, upright(bold(P)) A_i + upright(bold(A))_i^T upright(bold(P)) prec.curly.eq 0 . $)

求解器随后会返回一个满足所有约束的矩阵 $upright(bold(P))$，或者返回“问题不可行”。可以很容易地验证：如果 $upright(bold(P))$ 在所有顶点处都满足李雅普诺夫条件，那么它对该集合中的每个 $upright(bold(A))$ 都满足该条件：

#ueq($ upright(bold(P)) \( sum_i beta_i upright(bold(A))_i \) + \( sum_i beta_i upright(bold(A))_i \)^T upright(bold(P)) = sum_i beta_i \( upright(bold(P)) A_i + upright(bold(A))_i^T upright(bold(P)) \) prec.curly.eq 0 \, $)

因为 $forall i$、$beta_i > 0$。请注意，与已知线性系统的简单李雅普诺夫方程不同，这个条件得到满足是一个充分但非必要的条件------不确定矩阵集合 $upright(bold(A))$ 有可能具有鲁棒稳定性，但无法用公共二次李雅普诺夫函数来证明这种稳定性。

你可以在 Drake 中亲自尝试这个例子。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/common_lyap_linear.ipynb")[在 Colab 中打开笔记本]

一如既往，请务必打开代码并仔细查看。

请注意，上述论证实际上并没有用到 $sum_i beta_i = 1 \;$，因此可以放心地去掉这个假设。所以，我们找到的公共李雅普诺夫函数实际上已经证明了以 $A_i$ 矩阵为极射线的凸锥的稳定性。这并不令人意外，因为对于任意线性系统/李雅普诺夫二次型对 $A \, P$，$P$ 同样可以确认：对于任意 $beta > 0 .$，$beta A$ 都是稳定的。将系统矩阵乘以一个标量不会改变其特征值的符号。

这个结果有许多可能令人关注的小变体。例如，一组非常相似的条件可以证明具有乘性噪声的线性系统的“均方稳定性”（参见例如 \[100\]，§ 9.1.1）。
]

#utodo[添加一个示例或习题，例如基于 Briat15（LPV）的例 1.3.1，展示这种方法可以有多么强大。或许还可以加入其定义 2.3.5 中依赖于参数的鲁棒稳定性。]

这个例子非常重要，因为它建立了李雅普诺夫函数与（凸）优化之间的联系。但到目前为止，我们只针对线性系统展示了这种联系，其中半正定矩阵为证明（二次）函数对所有 $upright(bold(x))$ 的正性提供了一种神奇的配方。我们还有希望将这类分析推广到更一般的非线性系统吗？令人惊讶的是，答案是肯定的。

=== 9.2.2 多项式系统的全局分析

#link("optimization.html#sums_of_squares")[平方和（SOS）优化]为将半正定规划（SDP）的表述推广到非线性系统提供了一种自然的方式。在半正定规划中，我们可以写出如下形式的约束：$upright(bold(P)) succ.curly.eq 0$。在平方和优化中，我们将此推广为写出“$p_(bold(alpha)) \( upright(bold(x)) \)$ 是平方和”形式的约束，其中 $p \( upright(bold(x)) \)$ 是系数为 $bold(alpha)$ 的多项式。让我们在李雅普诺夫函数的具体背景下考察这一点。

对于线性系统，我们搜索 $V \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(P)) upright(bold(x)) \, upright(bold(P)) succ.curly.eq 0 .$。在非线性推广中，我们搜索

#ueq($ V \( upright(bold(x)) \) = upright(bold(m))^T \( upright(bold(x)) \) upright(bold(P)) upright(bold(m)) \( upright(bold(x)) \) \, quad upright(bold(P)) succ.curly.eq 0 \, $)

其中 $upright(bold(m)) \( upright(bold(x)) \)$ 是一组非线性基函数。这是一个关于参数 $upright(bold(P))$ 线性的函数逼近器，并且由于其是平方和，保证严格为正。虽然这种平方和的正性对任意选择的 $upright(bold(m)) \( upright(bold(x)) \)$ 都成立，但该方法对多项式尤其强大，因为对于任意多项式 $p \( upright(bold(x)) \)$，我们都可以通过构造一个替代的平方和表示来确认其正性；对于给定的多项式 $p \( upright(bold(x)) \)$，我们有可靠的方法自动选择良好的基 $upright(bold(m)) \( upright(bold(x)) \)$，并且可以用关联 $p \( upright(bold(x)) \)$ 的系数与 $upright(bold(P))$ 中系数的#emph[线性]约束来限制 $p \( upright(bold(x)) \) = upright(bold(m))^T \( upright(bold(x)) \) upright(bold(P)) upright(bold(m)) \( upright(bold(x)) \)$。

这表明，我们或许能够推广基于半正定规划的优化方法：从搜索线性系统的李雅普诺夫函数，推广到搜索非线性系统的李雅普诺夫函数：$dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \) \,$，其中 $upright(bold(f))$ 是一个向量值#emph[多项式]函数。重要的是，如果 $V \( upright(bold(x)) \)$ 是多项式，且 $upright(bold(f)) \( upright(bold(x)) \)$ 是多项式，那么 $dot(V) \( upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) upright(bold(f)) \( upright(bold(x)) \)$ 也是多项式。

如果我们将一个#emph[固定次数]的李雅普诺夫候选函数参数化为具有未知系数的多项式，例如，

#ueq($ V_alpha \( upright(bold(x)) \) = alpha_0 + alpha_1 x_1 + alpha_2 x_2 + alpha_3 x_1 x_2 + alpha_4 x_1^2 + . . . \, $)

那么我们就可以表述该优化问题：

#ueq($ "find"_alpha \, quad upright("subject to") quad & V_alpha \( upright(bold(x)) \) upright(" is SOS") \, quad V_alpha \( 0 \) = 0\
 & - dot(V)_alpha \( upright(bold(x)) \) = - frac(partial V_alpha, partial upright(bold(x))) f \( upright(bold(x)) \) upright(" is SOS") . $)

由于这是一个凸优化问题，只要解存在，求解器就会返回一个解；该解将证明原点在原点的李雅普诺夫意义下稳定。注意，我实际上不需要加入约束 $dot(V)_alpha \( upright(bold(0)) \) = 0$；如果 $V_alpha$ 是光滑函数，在零点处为零，并且对所有 $upright(bold(x))$ 都为正，那么这已经意味着 $frac(partial V_alpha, partial upright(bold(x))) = 0 .$

如果我们希望证明（全局）渐近稳定，那么可以将约束 $dot(V)_alpha \( upright(bold(x)) \) prec 0$ 写成

#ueq($ - dot(V)_alpha \( upright(bold(x)) \) - epsilon.alt upright(bold(x))^T upright(bold(x)) upright(" is SOS,") $)

其中 $epsilon.alt$ 是一个小的正常数，只需大于求解器的数值容差即可。指数稳定的条件也很容易纳入。

#ubox("例", [通过平方和验证李雅普诺夫候选函数])[
这个例子是 \[101\] 中的例 7.2。考虑以下非线性系统：

#ueq($ dot(x)_0 = & - x_0 - 2 x_1^2\
dot(x)_1 = & - x_1 - x_0 x_1 - 2 x_1^3 \, $)

以及固定的李雅普诺夫函数 $V \( x \) = x_0^2 + 2 x_1^2$，检验 $dot(V) \( x \)$ 是否为负定。

数值求解只需几行代码，而且是一个凸优化问题。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/global_polynomial.ipynb")[在 Colab 中打开笔记本]
]

#ubox("例", [通过 SOS 搜索李雅普诺夫函数])[
验证候选李雅普诺夫函数固然不错，但真正令人兴奋的是用优化来#emph[寻找]李雅普诺夫函数。在下面的代码中，我们将 $V \( x \)$ 参数化为包含所有次数不超过 2 的单项式的多项式，并将其系数作为决策变量：

#ueq($ V \( x \) = c_0 + c_1 x_0 + c_2 x_1 + c_3 x_0^2 + c_4 x_0 x_1 + c_5 x_1^2 . $)

我们将任意设定缩放比例，通过设置 $V \( 0 \) = 0$、$V \( \[ 1 \, 0 \] \) = 1$ 来避免数值问题。然后写成：

#ueq($ "find"_(upright(bold(c))) med med upright("subject to") med med & V upright(" is sos, ")\
 & - dot(V) upright(" is sos.") $)

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/global_polynomial.ipynb")[在 Colab 中打开笔记本]

在数值收敛容差范围内，它找到了我们上面选定的相同系数（将不必要的项置零）。
]

#ubox("例", [小车-摆摆动（再次讨论）])[
在小车-摆摆动示例中，我们取

#ueq($ V \( upright(bold(x)) \) = 1 / 2 tilde(E)^2 \( upright(bold(x)) \) = 1 / 2 \( 1 / 2 dot(theta)^2 - cos theta - 1 \)^2 . $)

这显然是一个平方和。此外，我们还证明了

#ueq($ dot(V) \( upright(bold(x)) \) = - dot(theta)^2 cos^2 theta tilde(E)^2 \( upright(bold(x)) \) \, $)

它也是一个平方和。因此，使用平方和优化的提议实际上并没有那么不同，非线性控制理论家多年来一直在纸上使用这些方法。

就目前介绍的 SOS 方法而言，它只能接收候选李雅普诺夫函数的非线性基 $upright(bold(m)) \( upright(bold(x)) \)$、该李雅普诺夫函数的次数，以及闭环非线性动力学；它能够恢复出一个李雅普诺夫函数的参数，以及一个证明 $V \( upright(bold(x)) \)$ 和 $- dot(V) \( upright(bold(x)) \)$ 为 SOS 的证书。在这种情况下，我需要一个包含更多单项式的基向量：$\[ 1 \, dot(theta) \, cos theta \, . . . \, dot(theta)^3 \, . . . \]^T .$

你可能注意到，我在这里耍了个花招。小车-摆的动力学在 $upright(bold(x))$ 中并不简单地是多项式，其中包含三角函数。在优化中建立等式约束时，涉及三角函数需要更复杂的项匹配，但这个方法仍然有效。我们将在下文更详细地讨论这一点。
]

需要记住，有几个缺口使得该解的存在性只是充分条件（用于保证 $V \( upright(bold(x)) \)$ 是 $upright(bold(f)) \( upright(bold(x)) \)$ 的李雅普诺夫函数），而非必要条件。首先，不能保证稳定的多项式系统可以用任意次数的多项式李雅普诺夫函数来验证；事实上，已有已知的反例 \[102\]；而我们这里只在固定次数的多项式中搜索。其次，即使多项式李雅普诺夫函数确实存在，平方和多项式与正多项式之间仍存在差距 \[103\]，§3.1。

尽管存在这些注意事项，我发现这种表述在实践中出奇地有效。直观上，我认为这是因为李雅普诺夫条件具有相当大的灵活性------如果你能找到一个作为该系统李雅普诺夫函数的函数，那么也会有许多“邻近”函数满足同样的约束。这正是将 HJB 中的等式改为李雅普诺夫分析中的不等式所带来的根本好处。

=== 9.2.3 多项式系统的吸引域估计

现在，我们得到了一个我认为可以成为许多严肃机器人应用主力工具的方法。我们的大多数机器人实际上并非全局稳定。这并不是因为它们是机器人------如果你把我推得足够用力，我也会倒下！要求全局稳定性过于苛刻，但我们可以转而证明：我们的闭环系统在足够大的状态空间区域内表现良好（并且可能适用于一系列可能的参数或扰动）。其中最简单的版本之一，就是估计到一个不动点的吸引域。

平方和优化实际上为我们提供了一个可以咨询的“神谕”：这个多项式对所有 $upright(bold(x))$ 都为正吗？为了将其用于区域分析，我们必须弄清楚如何修改向这个“神谕”提出的问题，使它在被询问某个函数在 $bb(R)^n$ 的某个子集所定义的特定区域上是否为正时，回答“是”或“否”。这一技巧称为 S 过程（S-procedure）。它与约束优化中的拉格朗日乘子密切相关，并与代数几何中的“Positivstellensatz”有着深刻的联系。

==== 9.2.3.1 S 过程

考虑一个标量多项式 $p \( upright(bold(x)) \)$，以及一个#link("https://en.wikipedia.org/wiki/Semialgebraic_set")[半代数集] $g \( upright(bold(x)) \) lt.eq 0$。“半代数集”仅指该集合由多项式不等式定义（此处为 $g \( upright(bold(x)) \) lt.eq 0$）。如果我能找到一个多项式“乘子” $lambda \( upright(bold(x)) \)$，使得

#ueq($ p \( upright(bold(x)) \) + lambda^T \( upright(bold(x)) \) g \( upright(bold(x)) \) upright(" is SOS") \, quad upright("and") quad lambda \( upright(bold(x)) \) upright(" is SOS") \, $)

则这足以证明

#ueq($ p \( upright(bold(x)) \) gt.eq 0 quad forall upright(bold(x)) in { upright(bold(x)) med \| med g \( upright(bold(x)) \) lt.eq 0 } . $)

为说服你自己，请注意：当 $g \( upright(bold(x)) \) lt.eq 0$ 时，要使其为正更加困难；但当 $g \( upright(bold(x)) \) > 0$ 时，即使 $p \( upright(bold(x)) \)$ 为负，组合后的函数仍可能是平方和（SOS）。我们有时会发现，使用以下简写很方便：

#ueq($ g \( upright(bold(x)) \) lt.eq 0 arrow.r.double p \( upright(bold(x)) \) gt.eq 0 $)

用它表示由 S 过程认证的蕴含关系，例如，只要 $g \( upright(bold(x)) \) lt.eq 0$，就有 $p \( upright(bold(x)) \) gt.eq 0 .$

我们只需稍作修改，也可以处理等式约束------不再要求乘子为正。如果我能找到一个多项式“乘子” $lambda \( upright(bold(x)) \)$，使得

#ueq($ p \( upright(bold(x)) \) + lambda^T \( upright(bold(x)) \) g \( upright(bold(x)) \) upright(" is SOS") $)

则这足以证明

#ueq($ p \( upright(bold(x)) \) gt.eq 0 quad forall upright(bold(x)) in { upright(bold(x)) \| g \( upright(bold(x)) \) = 0 } . $)

注意这个区别：对于 $g \( upright(bold(x)) \) lt.eq 0$，我们需要 $lambda \( upright(bold(x)) \) gt.eq 0$；但对于 $g \( upright(bold(x)) \) = 0$，$lambda \( upright(bold(x)) \)$ 可以任意取值。直观上，$lambda \( upright(bold(x)) \)$ 可以添加任意正项，帮助表达式成为平方和，而当 $g \( upright(bold(x)) \) = 0$ 时，这些项恰好不起作用。

==== 9.2.3.2 吸引域的基本表述

S 过程为我们提供了所需的工具，使我们能够只在状态空间的一个区域内判断正定性，而这正是认证吸引域分析中李雅普诺夫条件所需要的。让我们从一个正定多项式李雅普诺夫候选函数 $V \( upright(bold(x)) \) succ 0$ 开始，于是可以写出李雅普诺夫条件：

#ueq($ dot(V) \( upright(bold(x)) \) prec 0 quad forall upright(bold(x)) in { upright(bold(x)) \| V \( upright(bold(x)) \) lt.eq rho } \, $)

利用平方和与 S 过程，可将其写为：

#ueq($ - dot(V) \( upright(bold(x)) \) + lambda \( upright(bold(x)) \) \( V \( upright(bold(x)) \) - rho \) upright(" is SOS,") quad upright("and") quad lambda \( upright(bold(x)) \) upright(" is SOS") \, $)

其中 $lambda \( upright(bold(x)) \)$ 是乘子多项式，其自由系数将在优化过程中求解。注意，我们特意用 $V \( upright(bold(x)) \)$ 的次水平集来表示所关注的区域，因此可以确保该区域同时也是不变集（这是上述吸引域分析的要求之一）。

我认为，通过一个例子来看细节最为直观。

#ubox("例", [一维三次系统的吸引域])[
让我们回到上面的例子：

#ueq($ dot(x) = - x + x^3 $)

并尝试利用 SOS 优化证明原点处不动点的吸引域为 $x in \( - 1 \, 1 \)$，其中使用李雅普诺夫候选函数 $V \( x \) = x^2 .$

首先，定义乘子多项式，

#ueq($ lambda \( x \) = c_0 + c_1 x + c_2 x^2 . $)

然后定义优化问题

#ueq($ "find"_(upright(bold(c))) quad & \
upright("subject to") quad & - dot(V) \( x \) + lambda \( x \) \( V \( x \) - 1 \) upright(" is SOS")\
 & lambda \( x \) upright(" is SOS") $)

你可以在 Drake 中亲自尝试这些例子。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/cubic_poly.ipynb")[在 Colab 中打开笔记本]
]

在这个例子中，我们只验证了预先指定的李雅普诺夫候选函数的一个子水平集为负（从而确认了我们早已理解的吸引域）。更一般地，我们可以用任意常数值 $rho$ 替代 1-子水平集。人们很容易试图将 $rho$ 设为可以优化的决策变量，但这会使优化问题变成非凸的，因为会出现 $rho c_0$、$rho c_1 x$ 这样的项，它们关于决策变量是双线性的。我们需要平方和约束关于决策变量是线性的。

幸运的是，由于固定 $rho$ 后问题是凸的（因此可以可靠地求解），而 $rho$ 只是一个标量，我们可以对 $rho$ 进行简单的#emph[线搜索]，找出凸优化能够返回可行解的最大值。这将作为我们对吸引域的估计。

这个基本形式有多种变体；下面我将介绍其中几种。还有一些重要的思想，如缩放和次数匹配，它们可能对问题的数值表现产生显著影响，并可能使问题更适合求解器。但为了有效使用这些工具，你并不需要掌握它们全部。

==== 9.2.3.3 等式约束形式

下面是寻找候选吸引域水平集的一种重要变体，它将 S 过程法中的一个不等式转化为等式。这种形式关于 $lambda \( upright(bold(x)) \)$ 和 $rho$ #emph[是]联合凸的，因此可以在一次凸优化中同时优化它们。它曾非正式地出现在 \[101\] 的一个例子中，并在 \[104\] 中得到了更详细的讨论。

假设 $dot(V) \( upright(bold(x)) \)$ 的 Hessian 矩阵在原点处为负定（这很容易检验），我们可以写出

#ueq($ max_(rho \, lambda \( upright(bold(x)) \)) & quad rho\
upright("subject to") & quad \( upright(bold(x))^T upright(bold(x)) \)^d \( V \( upright(bold(x)) \) - rho \) + lambda^T \( upright(bold(x)) \) dot(V) \( upright(bold(x)) \) upright(" is SOS") \, $)

其中 $d$ 是一个固定的正整数。如你所见，$rho$ 不再与 $lambda \( upright(bold(x)) \)$ 的系数相乘。但为什么这能证明一个吸引域呢？

你可以将平方和约束理解为对如下蕴含关系的证明：只要 $dot(V) \( x \) = 0$，就有 $V \( upright(bold(x)) \) gt.eq rho$ 或 $upright(bold(x)) = 0$。乘以 $upright(bold(x))^T upright(bold(x))$ 的某个倍数，只是处理“或 $upright(bold(x)) = 0$”这一情形的巧妙方法；由于我们预期 $dot(V) \( 0 \) = 0$，这一步是必要的。这个蕴含关系足以证明：只要 $dot(V) \( upright(bold(x)) \) lt.eq 0$，就有 $V \( upright(bold(x)) \) lt.eq rho$，因为 $V$ 和 $dot(V)$ 都是光滑多项式；我们将在其中一道习题中详细考察这一论断。

将 S-过程用于等式而非不等式，一个直接的好处是消除了 $lambda \( upright(bold(x)) \) .$ 上的 SOS 约束。但还有一个更微妙、也可能更重要的好处：与由不等式定义的半代数集相比，我们有更多数学工具来处理由等式定义的代数簇。关于如何利用这一点显著简化 SOS 程序的一个重要例子，参见 \[104\]；该文在代数簇上采样，在商环上给出精确认证（对所有 $upright(bold(x))$），从而完全省去了拉格朗日乘子项。

#ubox("例", [最大化三次多项式系统的吸引域])[
让我们再次回到上面的例子：

#ueq($ dot(x) = - x + x^3 $)

并尝试使用 SOS 优化，这次是为了最大化我们的候选李雅普诺夫函数 $V \( x \) = x^2 \,$ 的次水平集，从而利用这些工具认证我们能够得到的最大吸引域。

我们再次定义乘子多项式 $lambda \( x \)$，但这次不要求它是平方和（这里它是一个“自由”多项式）。然后定义优化问题：

#ueq($ max_rho quad & \
upright("subject to") quad & x^2 \( V \( x \) - rho \) - lambda \( x \) dot(V) \( x \) upright(" is SOS") . $)

这里应为 $lambda \( x \)$ 选择什么次数？注意 $V \( x \)$ 的次数为 2，因此 $x^2 V \( x \)$ 的次数为 4，而 $dot(V) \( x \)$ 的次数也为 4，所以即使零次数的 $lambda \( x \)$（仅一个常数）在这里也可能足够。我们的数值实验确认情况确实如此：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/cubic_poly.ipynb")[在 Colab 中打开笔记本]
]

==== 9.2.3.4 搜索 $V \( upright(bold(x)) \)$

迄今为止的框架一直使用优化来寻找在#emph[给定候选李雅普诺夫函数]时能够认证的最大吸引域。这未必是一个糟糕的假设。对于大多数稳定不动点，我们可以通过线性分析认证局部稳定性，而这种线性分析给出了一个候选二次李雅普诺夫函数，可用于某一区域内的非线性分析。具体而言，当我们求解 LQR 问题时，LQR 的代价函数就是非线性系统的一个良好候选李雅普诺夫函数。如果我们只是分析一个现有系统，则可以通过求解李雅普诺夫方程（式 9.1）得到该候选函数。

回顾一下，在某些情况下，线性化的稳定性并不能说明非线性系统的稳定性（例如，线性化的特征值仅为非负，而非严格为负）。对于这些系统，即使线性化无法给出候选李雅普诺夫函数，我们能否利用非线性工具来认证其吸引域？或者，我们能否优化原有的李雅普诺夫候选函数，使其在非线性系统中已验证区域体积最大化，从而认证更大的状态空间区域，甚至考虑次数高于二次的李雅普诺夫函数（线性分析只能给出二次候选函数）？答案是肯定的。在这些情况下，我们也可以使用平方和优化！

为此，我们将把全局稳定性分析中的思想（在那里我们可以搜索 $V \( upright(bold(x)) \)$）与这些用于区域分析的新工具结合起来（到目前为止，我们不得不固定 $V \( upright(bold(x)) \)$）。令 $V \( upright(bold(x)) \)$ 为多项式（具有某个固定次数），其系数作为决策变量。首先，我们需要添加约束以确保

#ueq($ V \( upright(bold(0)) \) = 0 quad a n d quad V \( upright(bold(x)) \) - epsilon.alt upright(bold(x))^T upright(bold(x)) upright(" is SOS") \, $)

其中 $epsilon.alt$ 是某个小的正常数。这个 $epsilon.alt$ 项只是用来确保 $V$ 严格正定。现在考虑我们的基本形式：

#ueq($ - dot(V) \( upright(bold(x)) \) + lambda \( upright(bold(x)) \) \( V \( upright(bold(x)) \) - 1 \) upright(" is SOS") \, quad upright("and") quad lambda \( upright(bold(x)) \) upright(" is SOS") . $)

注意，我已经代入了 $rho = 1$；既然现在要搜索 $V$，就可以将水平集的尺度任意设为 1。事实上，这样做更好------如果我们不将 $V \( 0 \) = 0$ 和 $V \( upright(bold(x)) \) lt.eq 1$ 作为下水平集，那么优化问题就会约束不足。

遗憾的是，由于我们同时搜索 $lambda$ 和 $V$ 的系数，而它们会相乘，因此导数约束在决策变量中现在是非凸的（双线性的）。等式约束形式也存在同样的双线性，因为 $V$ 的系数也会出现在 $dot(V)$ 中。在这里，我们不得不采用某种较弱形式的优化。在实践中，使用双线性交替优化已经取得了良好的实际效果（例如参见 \[105, 106\]）：

#enum(numbering: "1.",
  [固定 $V \( upright(bold(x)) \)$，求解 $rho$ 和 $lambda \( upright(bold(x)) \)$：$ max_(rho \, lambda \( upright(bold(x)) \)) & quad rho\
upright("subject to") & quad \( upright(bold(x))^T upright(bold(x)) \)^d \( V \( upright(bold(x)) \) - rho \) + lambda^T \( upright(bold(x)) \) dot(V) \( upright(bold(x)) \) upright(" is SOS") \, $，其中 $d$ 是固定的正整数。更新 $V \( upright(bold(x)) \) arrow.l.double frac(V \( upright(bold(x)) \), rho) .$。将 SOS 约束除以 $rho > 0$ 可以看出，这个重新缩放的 $V$ 在保持相同 $lambda \( upright(bold(x)) \)$ 的情况下，满足步骤 2 中水平集为 $V \( upright(bold(x)) \) lt.eq 1$ 的约束。因此，步骤 2 总是可行的，并且其解在目标函数上至少不劣于当前的 $V$。],
  [固定 $lambda \( upright(bold(x)) \)$ 并求解 $V \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(P)) upright(bold(x))$：$ min_(upright(bold(P))) & quad "tr" \( upright(bold(P)) \)\
upright("subject to") & quad \( upright(bold(x))^T upright(bold(x)) \)^d \( V \( upright(bold(x)) \) - 1 \) + lambda^T \( upright(bold(x)) \) dot(V) \( upright(bold(x)) \) upright(" is SOS") \,\
 & quad upright(bold(P)) succ.curly.eq 0 . $，其中 $d$ 是同一个固定的正整数。]
)

这些交替步骤要求初始的 $V \( upright(bold(x)) \)$ 可行，我们通常通过求解二次李雅普诺夫方程或 LQR 来得到它。我们通常更倾向于在等式约束的形式下进行这些优化，因为我们有更强的工具来处理该等式约束 \[104\]；但带线搜索的基本形式也可以使用，而且在某些问题中，它在数值上可能更稳健。

$"tr" \( upright(bold(P)) \)$ 目标函数从何而来？交替优化目标函数的一个典型选择是最大化经认证区域的体积------对于用我们的标准二次形式 $upright(bold(x))^T upright(bold(P)) upright(bold(x)) lt.eq 1$ 描述的二次李雅普诺夫函数，该体积与 $det \( upright(bold(P))^(- 1 / 2) \) .$ 成正比。最小化该体积是一个凸优化\[107\]，§8.4.1，但最大化体积通常不是。我们倾向于使用诸如最小化 $"tr" \( hat(upright(bold(P)))^(- 1) upright(bold(P)) \)$ 这样的启发式方法，作为真正目标函数的替代\[108\]，§6.3.2，其中 $hat(upright(bold(P)))$ 是算法上一次交替中的 $upright(bold(P))$（或我上面写出的单位矩阵），它是真正目标函数的线性化\[109\]。对于更高次数的李雅普诺夫函数，我们通常（近似地）最大化一个被包含在内的椭圆的体积，

#ueq($ upright(bold(x))^T upright(bold(P)) upright(bold(x)) lt.eq 1 arrow.r.double V \( upright(bold(x)) \) lt.eq 1 \, $)

以此作为真实体积的替代。

除非出现数值问题，该算法保证具有递归可行性，并且往往只需几次交替就能收敛，但不能保证找到最优解。

#ubox("例", [搜索李雅普诺夫函数])[
#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/van_der_pol_w_alternations.ipynb")[在 Colab 中打开笔记本]
]

#ubox("例", [估计的吸引域不必是凸区域（在状态空间中）])[
尽管我们使用凸优化来寻找吸引域，但这并不意味着我们所认证的区域必须是凸的。为了说明这一点，让我们构造一个具有已知非凸吸引域的系统。我们将通过选取某个有趣的势函数来实现这一点，其中 $U \( upright(bold(x)) \)$ 是平方和（SOS），并令动力学为

#ueq($ dot(upright(bold(x))) = \( U \( upright(bold(x)) \) - 1 \) frac(partial U, partial upright(bold(x)))^T \, $)

其吸引域为 $U \( x \) < = 1$。

稍微更一般地，可以写成

#ueq($ dot(upright(bold(x))) = \( U \( upright(bold(x)) \) - 1 \) upright(bold(R)) \( theta \) frac(partial U, partial upright(bold(x)))^T \, $)

其中 $upright(bold(R)) \( theta \) = mat(delim: "[", cos theta, sin theta; - sin theta, cos theta)$ 是二维旋转矩阵，而 $theta < pi$ 是一个常参数（既不是决策变量，也不是不定元），它仍然具有相同的吸引域。

当然，只搜索二次（二次型）李雅普诺夫函数会把我们能够认证的区域限制为凸区域。但如果将李雅普诺夫函数的次数提高到 4 次，就可以收紧内近似，并且确实能够认证非凸区域。虽然我们可以利用线性系统的李雅普诺夫方法来初始化二次李雅普诺夫函数，但当李雅普诺夫候选函数是高次函数时（例如这里使用的四次函数），搜索李雅普诺夫函数参数的能力才真正大放异彩。

#utodo[此处为图]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/star_convex.ipynb")[在 Colab 中打开笔记本]
]

==== 9.2.3.5 凸外近似

到目前为止，我们对吸引域的所有近似都是“内近似”------经过认证的区域保证包含在系统的真实吸引域之内。如果我们要给出一定的稳定性保证，这正是我们所需要的。随着多项式及乘子的次数增加，我们预计估计出的吸引域将收敛到真实吸引域。

事实上，如果我们转而考虑外近似------它们从另一侧收敛到真实吸引域（ROA）------就可以写出能够将李雅普诺夫函数的搜索直接表述为凸优化的公式。正如下文将看到的，这种方法还允许人们写出用于控制器设计的凸表述。Henrion 和 Korda 在一系列非常出色的工作中探索了这些方法（例如 \[110\]），其中使用了 \[111\] 的矩方法，也称为“占用测度”。他们的处理强调无穷维线性规划和 LMI 松弛的层级体系；这些不过是我们一直在写的 SOS 优化的对偶表述。我认为 SOS 形式更清晰，因此这里将坚持使用它。一些占用测度论文包含了无穷维线性规划的对偶表述，看起来会十分相似；在关于该主题的论文中，我和我的合著者通常都会明确指出平方和版本（例如 \[112\]）。

为了找到一个外部近似，我们不再求解一个能够证明收敛到原点的李雅普诺夫函数，而是寻找一个类李雅普诺夫的“障碍证书”，$cal(B) \( upright(bold(x)) \) .$ 与李雅普诺夫函数一样，我们希望 $dot(cal(B)) \( upright(bold(x)) \) lt.eq 0$；但这一次，我们要求它在任何地方都成立（或至少在一个明显大于所关注吸引域的集合内成立）。然后我们令 $cal(B) \( 0 \) = 1 > 0$。如果能找到这样的函数，那么任何满足 $cal(B) \( upright(bold(x)) \) < 0$ 的状态肯定都在该不动点的吸引域之外------因为 $cal(B)$ 不可能增大，它永远无法到达满足 $cal(B) > 0 .$ 的原点。超水平集 ${ upright(bold(x)) \| cal(B) \( upright(bold(x)) \) gt.eq 0 }$ 是真实吸引域的一个外部近似：

#ueq($ - dot(cal(B)) \( upright(bold(x)) \) upright(" is SOS") quad upright("and") quad cal(B) \( 0 \) = 1 . $)

为了在给定次数的多项式下找到最小的这种外部近似，我们选择一个目标函数，试图将 $cal(B) \( upright(bold(x)) \)$ 的值“向下压”。通常，我们通过引入另一个多项式函数 $W \( upright(bold(x)) \)$ 来实现，并满足以下要求：

#ueq($ W \( upright(bold(x)) \) gt.eq 0 quad upright("and") quad W \( upright(bold(x)) \) gt.eq cal(B) \( upright(bold(x)) \) + 1 \, $)

将其实现为 SOS 约束。然后我们最小化积分 $integral_(upright(bold(x))) W \( upright(bold(x)) \) d upright(bold(x))$，该积分可以在 $bb(R)^n$ 中的球这类紧集上方便地计算出来 \[113\]，并且关于系数是线性的。也存在更复杂的替代方法\[114\]。\[106\] 将目标函数写为最小化覆盖椭圆的体积，这是一个凸优化问题\[107\]，见 §8.4.1。

#ubox("例", [三次多项式的外部近似])[
让我们重新讨论我最喜欢的标量动力系统，$dot(x) = - x + x^3 \,$ 它在零点处的不动点的吸引域为 ${ x parallel \| x \| < 1 } .$ 这一次，我们将使用外部近似来估计吸引域。可以通过以下程序实现：

#ueq($ min_(cal(B) \( x \) \, W \( x \)) quad & integral_(- 2)^2 W \( x \) d x \,\
upright("subject to") quad & - dot(cal(B)) \( x \) & upright("is SOS") \,\
 & W \( x \) & upright(" is SOS") \,\
 & W \( x \) - cal(B) \( x \) - 1.0 & upright(" is SOS") \,\
 & cal(B) \( 0 \) = 0.1 . $)

为了让问题的数值性质稍好一些，你会看到我在代码中要求 $dot(cal(B)) \( x \)$ 严格负定，并且选择在 $cal(B) \( x \)$ 和 $W \( x \)$ 中只包含偶次单项式。绘制解的结果如下：

#ufig-box([#image("data/cubic_polynomial_outer_approx.svg", width: 90%)], caption: [吸引域多项式外部近似的示意：曲线 $f(x)$、$cal(B)(x)$ 与 $W(x)$。])

如你所见，超水平集 $cal(B) \( x \) gt.eq 0$ 是真实吸引域的一个紧致外部近似。当多项式的次数趋于无穷大时，我们预期 $W \( upright(bold(x)) \)$ 将收敛到一个指示函数：在吸引域内取 1，在吸引域外取 0（我们目前离这一目标还很远，但已经通过 $cal(B) \( upright(bold(x)) \) gt.eq 0$ 得到了一个紧致的近似）。

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/outer_approx.ipynb")[在 Colab 中打开笔记本]

不妨试着调整其中一些选择。例如，如果你设置 $B \( 0 \) = 1$，那么可以增大 $B \( x \)$ 的次数，从而得到越来越紧的近似。
]

==== 9.2.3.6 Drake 中的吸引域代码

在 Drake 中，我们将建立并求解吸引域平方和优化问题的大部分工作封装在了一个方法 `RegionOfAttraction(system, context, options)` 中，该方法旨在实现本章介绍的最佳方法。

#ubox("例", [三次多项式的吸引域])[
使用 `RegionOfAttraction` 方法，上面的许多笔记本都可以简化到只有几行代码：

```python
x = Variable("x")
sys = SymbolicVectorSystem(state=[x], dynamics=[-x+x**3])
context = sys.CreateDefaultContext()
V = RegionOfAttraction(sys, context)
          
```

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/cubic_poly.ipynb")[在 Colab 中打开笔记本]

请记住，尽管我们努力让这些函数便于调用，但它们并不是黑箱。我强烈建议你打开实现 `RegionOfAttraction` 方法的代码，理解它的工作原理（即使你不喜欢 C++，Drake 中的 `MathematicalProgram` 建模语言也能使这些公式相当易读）。这里有许多不同的选项和公式，也有大量数值方法可以改善优化问题的数值表现。
]

为了培养对这些工具的直觉，理解对于李雅普诺夫函数和拉格朗日乘子固定次数的每一种选择，内近似能够达到多“紧”，是很有帮助的。下面我列出了几个我最喜欢的非线性系统例子，它们通过一些巧妙的构造，具有#emph[已知]的吸引域。

#ubox("例", [时间反演的范德波尔振子的吸引域])[
在研究极限环时，我们会更详细地讨论范德波尔振子。目前只需知道，其动力学是多项式的，而且当系统沿时间正向仿真时，稳定极限环会产生一个已知的（通过数值积分获得）边界，即当我们沿时间#emph[反向]仿真系统时，原点处不动点的吸引域边界。

#utodo[此处为图]

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/van_der_pol_w_alternations.ipynb")[在 Colab 中打开笔记本]

我在这里提供了一个使用 Drake 中的 `RegionOfAttraction` 求解这个问题的例子，但在习题中，我们也会指导你自己写出平方和问题。
]

#ubox("例", [吸引域与 LQR])[
到目前为止，我们只考虑了形如 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$ 的系统（例如没有控制输入的系统）的吸引域验证；其中的含义是，应当先设计反馈控制器，再分析闭环动态系统的稳定性。但某些控制设计方法产生的中间结果可以用于这种验证。与试图验证任意控制器相比，联合设计控制器和证书往往更容易处理。

我们已经见过一个很好的例子，那就是线性二次型调节器。即使它被应用于非线性系统（的线性化），它仍然会产生二次型代价函数 $macron(upright(bold(x)))^T upright(bold(S)) macron(upright(bold(x)))$，可以直接将其用作该非线性系统的候选李雅普诺夫函数。

为了说明这一点……

#utodo[多项式系统的 LQR 数值示例]
]

=== 9.2.4 使用 S-过程的鲁棒性分析

=== 9.2.5 分段多项式系统

#ubox("例", [具有输入饱和的闭环动力学])[

]

=== 9.2.6 刚体动力学是（有理）多项式

本章中我们讨论了很多关于多项式系统数值方法的内容。但即使是简单的摆，其动力学中也含有 $sin theta$。我是不是在浪费大家的时间？我们是否只能求助于对非多项式方程作多项式近似？事实证明，对于几乎所有机器人（注：#super[†]最显著的例外是机器人具有螺旋/螺纹关节的情况（见 \[115\]）。），我们的多项式工具都可以对操作方程进行精确分析。我们只需要多做一点工作，揭示其中的结构即可。

首先，我们注意到刚体运动学是多项式的（螺旋关节除外）。这一点是根本性的------“刚体”假设的本质在于，刚体上各点之间的欧氏距离保持不变；如果 $upright(bold(p))_1$ 和 $upright(bold(p))_2$ 是刚体上的两个点，那么运动学保证 $\| upright(bold(p))_1 - upright(bold(p))_2 \|_2^2$ 为常数------这些都是多项式约束。当然，我们通常使用 $sin theta$ 和 $cos theta$ 以最简坐标形式写出运动学。但由于刚体假设，这些项只以最简单的形式出现，因此我们可以直接引入新变量 $s_i = sin theta_i \, c_i = cos theta_i$，并添加约束 $s_i^2 + c_i^2 = 1 .$。更深入的讨论可参见 \[115\] 和 \[116\]。由于多体系统的势能就是刚体上所有点的重力与竖直位置乘积的累加，因此势能是多项式。

如果我们机器人的构型（位置）可以用多项式描述，那么速度也可以：正向运动学 $upright(bold(p))_i = f \( upright(bold(q)) \)$ 意味着 $dot(upright(bold(p)))_i = frac(partial f, partial upright(bold(q))) dot(upright(bold(q))) \,$，它是关于 $s \, c \, dot(theta)$ 的多项式。由于机器人的动能由所有质量的动能累加而成，即 $T = sum_i 1 / 2 m_i v_i^T v_i \,$，所以动能也是多项式（即使我们用惯性矩阵和角速度来表示它）。

最后，#link("multibody.html")[运动方程] 可以通过对拉格朗日量（动能减去势能）求导得到。这些导数仍然是多项式！

#ubox("例", [利用 SOS 证明单摆的全局稳定性])[
本章开篇时，我们利用关于能量的直觉讨论了单摆的稳定性。现在，我们将用凸优化取代这种直觉（因为对于更复杂的系统，当我们的直觉失效时，凸优化同样适用）。

让我们将坐标从 $\[ theta \, dot(theta) \]^T$ 变换为 $upright(bold(x)) = \[ s \, c \, dot(theta) \]^t$，其中 $s equiv sin theta$ 且 $c equiv cos theta$。这样，我们就可以将单摆动力学写为

#ueq($ dot(upright(bold(x))) = mat(delim: "[", c dot(theta); - s dot(theta); - frac(1, m l^2) \( b dot(theta) + m g l s \)) . $)

现在，让我们将李雅普诺夫候选函数 $V \( s \, c \, dot(theta) \)$ 参数化为一个含有未知系数、并包含所有次数不超过 2 的单项式的多项式：

#ueq($ V = alpha_0 + alpha_1 s + alpha_2 c + . . . alpha_9 s^2 + alpha_10 s c + alpha_11 s dot(theta) . $)

现在，我们来构造可行性问题：

#ueq($ "find"_(upright(bold(alpha))) quad upright("subject to") quad V upright(" is SOS") \, quad - dot(V) upright(" is SOS") . $)

事实上，这个要求过于苛刻------实际上 $dot(V)$ 只需在 $s^2 + c^2 = 1$ 时为负即可。我们可以通过 S 过程（S-procedure）实现这一点，并改写为

#ueq($ "find"_(upright(bold(alpha)) \, lambda) quad upright("subject to") quad V upright(" is SOS") \, quad - dot(V) - lambda \( upright(bold(x)) \) \( s^2 + c^2 - 1 \) upright(" is SOS") . $)

（回顾一下，$lambda \( upright(bold(x)) \)$ 是另一个具有自由系数的多项式，当 $s^2 + c^2 eq.not 1$ 时，优化可以利用这些自由系数使各项任意地更“正”。）最后，为了锦上添花，在 Drake 的代码示例中，我们要求指数稳定性：

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/global_pend.ipynb")[在 Colab 中打开笔记本]

一如既往，请务必打开代码仔细查看。所得李雅普诺夫函数看起来很熟悉（这里用等值线图进行可视化）：

#ufig-box([#image("figures/pend_global_sos.svg", width: 80%)], caption: [平方和优化得到的全局李雅普诺夫函数（等值线图）。])

果然如此！优化不仅为我们找到了满足李雅普诺夫条件的李雅普诺夫函数系数，而且结果看起来很像机械能。事实上，这个结果比能量还要好一点……其中加入了一些小的额外项，无需调用 LaSalle 定理就能证明指数稳定性。
]

单自由度摆让我们得以略过一个重要细节：虽然机械臂方程 $upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) = . . .$ 是多项式，但为了求解 $dot.double(upright(bold(q)))$，我们实际上必须将等式两边都乘以 $upright(bold(M))^(- 1)$。遗憾的是，这#emph[不是]多项式运算，因此多体系统的最终动力学实际上是#emph[有理多项式]。不仅如此，也不建议对 $upright(bold(M))^(- 1)$ 进行符号求值------方程很快就会变得非常复杂。但我们实际上可以用隐式形式的动力学来表述李雅普诺夫条件，例如写成 $V \( upright(bold(q)) \, dot(upright(bold(q))) \, dot.double(upright(bold(q))) \)$，并要求它在所有满足 $upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + . . . = . . . + upright(bold(B)) upright(bold(u))$ 的地方都满足李雅普诺夫条件，这里可以使用 S 过程。

==== 9.2.6.1 线性反馈与二次型

有一些因素确实会打破这种简洁的多项式世界观。例如，扭转弹簧若建模为 $tau = k \( theta_0 - theta \)$，则意味着 $theta$ 会与 $sin theta$ 和 $cos theta$ 一起出现，而遗憾的是，$theta$ 与 $sin theta$ 之间的关系#emph[不是多项式]。按照我们目前的表述，甚至来自 LQR 的线性反馈实际上看起来也像一根线性弹簧。

不过，仔细观察会发现，还有一种自然的替代方法。考虑单摆的机械能 $E = 1 / 2 m l^2 dot(theta)^2 + m g l \( 1 - cos theta \) \,$，其中我们选取势能的参考点，使得 $E gt.eq 0$）。利用半角公式，可以将其写成二次型：

#ueq($ E = 1 / 2 mat(delim: "[", 2 sin \( theta / 2 \); dot(theta))^T mat(delim: "[", m g l, 0; 0, m l^2) mat(delim: "[", 2 sin \( theta / 2 \); dot(theta)) . $)

项 $2 sin \( theta / 2 \)$ 在 $theta = 0$ 处的斜率为一。这并非摆所特有的现象；在三角函数坐标中，$2 sin^2 \( theta / 2 \)$ 是李雅普诺夫候选函数的自然选择，并且它关于 $2 pi .$ 是周期性的。在将 LQR 应用于非线性机械系统的线性化时，可以用 $- 2 k sin \( theta / 2 \)$ 替代 $- k theta$；毕竟它们的线性化是相同的。

#ubox("例", [三角函数系统的 LQR 吸引域])[
#utodo[使用 $u = - upright(bold(K)) sin theta$ 进行 LQR 设计与认证的示例]
]

==== 9.2.6.2 获得多项式方程的其他方法

在实践中，也可以用多项式对任意光滑非线性函数进行泰勒近似。在实践中，这可能是一种有效的策略，因为可以限制多项式的次数，而且在许多情况下，可以为近似误差提供保守界。

最后一种值得了解的技术是坐标变换，通常称为#link("https://en.wikipedia.org/wiki/Stereographic_projection")[球极投影]，它提供了一种坐标系，使我们能够用多项式替代 $sin$ 和 $cos$：#image("figures/stereographic.svg", width: 70%) 球极投影。通过投影到直线上并利用相似三角形，我们得到 $p = frac(sin theta, 1 + cos theta) .$ 求解 $sin theta$ 和 $cos theta$ 可得

#ueq($ cos theta = frac(1 - p^2, 1 + p^2) \, quad sin theta = frac(2 p, 1 + p^2) \, quad upright("and") quad frac(partial p, partial theta) = frac(1 + p^2, 2) \, $)

其中 $frac(partial p, partial theta)$ 可用于链式法则，从而导出动力学 $dot(p)$。虽然这些方程是有理式，但它们具有共同的分母 $1 + p^2$，因此可以用质量矩阵形式高效处理。与直接代入 $s = sin theta$ 和 $c = cos theta$ 相比，这是一种极简表示（标量对标量，无需 $s^2 + c^2 = 1$）；遗憾的是，它在 $theta = pi$ 处存在奇点，因此可能无法用于全局分析。

=== 9.2.7 验证隐式形式的动力学

通常我们将微分方程写成 $dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \, upright(bold(u)) \) .$ 的形式。但让我们考虑一下动力学以如下形式给出的情况

#ueq($ upright(bold(g)) \( upright(bold(x)) \, upright(bold(u)) \, dot(upright(bold(x))) \) = 0 . $)

这种形式严格来说更为一般，因为我总能写出 $upright(bold(g)) \( upright(bold(x)) \, upright(bold(u)) \, dot(upright(bold(x))) \) = f \( upright(bold(x)) upright(bold(u)) \) - dot(upright(bold(x)))$，但重要的是，在这里我还可以将 $upright(bold(g))$ 的下面几行写成 $upright(bold(M)) \( upright(bold(q)) \) dot.double(upright(bold(q))) + upright(bold(C)) \( upright(bold(q)) \, dot(upright(bold(q))) \) dot(upright(bold(q))) - bold(tau)_g - upright(bold(B)) upright(bold(u))$。这种形式也能表示#link("https://en.wikipedia.org/wiki/Differential-algebraic_system_of_equations")[微分代数方程（DAE）]，它比常微分方程更为一般；$upright(bold(g))$ 甚至可以包含诸如 $s_i^2 + c_i^2 - 1$ 的代数约束。最重要的是，对于机械臂，即使 $upright(bold(f))$ 是有理式，$upright(bold(g))$ 仍可以是多项式。Drake 通过 #link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1systems_1_1_system.html#a2bb4c1e3572a8009863b5a342fcb5c49")[`CalcImplicitTimeDerivativesResidual`] 方法提供了对隐式形式连续时间动力学的访问。

我们通常将线性系统写成如下隐式形式

#ueq($ upright(bold(E)) dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) . $)

当 $upright(bold(E))$ 为奇异矩阵时，这类系统尤其引人关注，称为描述子系统、半状态系统、广义状态空间系统，或简称为奇异系统（参见 \[91\]）。与我们线性化的标准方法一样，我们有可能通过对 $upright(bold(g)) \( upright(bold(x)) \, dot(upright(bold(x))) \, upright(bold(u)) \) .$ 中的非线性方程作一阶泰勒近似，得到矩阵 $upright(bold(E)) \, upright(bold(A)) \, upright(bold(B))$。在李雅普诺夫分析中，线性系统通常使用所谓的“广义李雅普诺夫方程”进行分析。

#ubox("定理", [隐式线性系统的李雅普诺夫分析])[
给定形如 $upright(bold(E)) dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) \,$ 的线性系统，如果存在矩阵 $upright(bold(P))$，使得

#ueq($ upright(bold(P)) = upright(bold(P))^T succ 0 \, quad upright(bold(A))^T upright(bold(P)) upright(bold(E)) + upright(bold(E))^T upright(bold(P)) upright(bold(A)) prec 0 . $)

此外，如果存在这样的 $upright(bold(P))$，那么我们可以通过求解#emph[广义李雅普诺夫方程]来得到一个：

#ueq($ upright(bold(A))^T upright(bold(P)) upright(bold(E)) + upright(bold(E))^T upright(bold(P)) upright(bold(A)) = - upright(bold(Q)) \, $)

对于任意 $upright(bold(Q)) succ 0$ \[117\]，第 4 章。
]

这可以通过取

#ueq($ V \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(E))^T upright(bold(P)) upright(bold(E)) upright(bold(x)) \, $)

作为李雅普诺夫函数来验证。对于 $upright(bold(g)) \( upright(bold(x)) \, dot(upright(bold(x))) \) = 0$ 可写成 $upright(bold(E)) \( upright(bold(x)) \) dot(upright(bold(x))) = upright(bold(f)) \( upright(bold(x)) \) .$ 形式的机械臂方程等隐式非线性系统，也可以采用相应的方法（例如通过平方和）进行分析。

#utodo[请将这一点展开，并添加一个例子。$V \( upright(bold(x)) \) = upright(bold(x))^T upright(bold(E))^T \( upright(bold(x)) \) upright(bold(P)) upright(bold(E)) \( upright(bold(x)) \) upright(bold(x))$ 似乎是李雅普诺夫候选函数的自然选择。对于机械臂，V = v'M(q)'PM(q)v + q'Qq 可能是一种自然形式（是否需要 q-v 交叉项？）；它看起来有点像动能……]

另一种方法是，直接在系统的隐式形式 $upright(bold(g)) \( upright(bold(x)) \, dot(upright(bold(x))) \) = 0$ 上检验李雅普诺夫条件 $dot(V) \( upright(bold(x)) \) lt.eq 0$。只需定义一个新函数 $Q \( upright(bold(x)) \, upright(bold(z)) \) = frac(partial V \( upright(bold(x)) \), partial upright(bold(x))) upright(bold(z)) .$。如果我们能利用 SOS 证明 $Q \( upright(bold(x)) \, upright(bold(z)) \) lt.eq 0 \, forall upright(bold(x)) \, upright(bold(z)) in { upright(bold(x)) \, upright(bold(z)) \| upright(bold(g)) \( upright(bold(x)) \, upright(bold(z)) \) = 0 }$，那么我们就验证了 $dot(V) \( upright(bold(x)) \) lt.eq 0$，尽管代价不低：需要引入不定元 $upright(bold(z))$，并额外使用一个 S 过程。

为了将三角替换与一个简单二阶系统（其位置数等于速度数）的隐式形式结合起来，我们使用 $upright(bold(z))$ 来表示隐式系统 $dot.double(upright(bold(q)))$，并进行转换

#ueq($ V \( upright(bold(q)) \, dot(upright(bold(q))) \) arrow.r.double V \( upright(bold(s)) \, upright(bold(c)) \, dot(upright(bold(q))) \)\
upright(bold(g)) \( upright(bold(q)) \, dot(upright(bold(q))) \, upright(bold(z)) \) arrow.r.double upright(bold(g)) \( upright(bold(s)) \, upright(bold(c)) \, dot(upright(bold(q))) \, upright(bold(z)) \) \, $)

然后使用 $dot(V) = sum_i frac(partial V, partial s_i) c_i dot(q)_i - sum_i frac(partial V, partial c_i) s_i dot(q)_i + frac(partial V, partial dot(upright(bold(q)))) upright(bold(z)) .$ 写出李雅普诺夫条件。位置数不等于速度数的最常见情形，是用单位四元数表示三维旋转；这种情形也可以利用隐式形式处理（我们使用隐式形式建立 $dot(q)$ 与速度之间的关系，并且只在四元数单位范数约束定义的流形上验证李雅普诺夫条件）。

== 9.3 有限时间可达性

到目前为止，我们一直使用李雅普诺夫分析来研究#emph[稳定性]，而稳定性本质上是对系统在时间趋于无穷时行为的描述。但李雅普诺夫分析也可以用于研究非线性系统的有限时间行为。在接下来的几章中，我们将会看到这种有限时间分析的一些应用。它甚至可以应用于不稳定系统，或稳定到极限环而非不动点的系统。它也可以应用于仅在有限时间区间内有定义的系统，例如我们正在执行一个持续时间有界的规划轨迹时，就可能出现这种情况。

=== 9.3.1 时变动力学与李雅普诺夫函数

在集中讨论有限时间之前，我们首先需要认识到，基本的（无限时间）李雅普诺夫分析也可以应用于时变系统：$dot(upright(bold(x))) = f \( t \, upright(bold(x)) \) .$ 我们只需做很小的改动，就可以分析该系统的（局部、区域或全局）稳定性。如果我们找到

#ueq($ V \( upright(bold(x)) \) succ 0 \,\
forall t \, forall upright(bold(x)) eq.not 0 \, quad dot(V) \( t \, upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) f \( t \, upright(bold(x)) \) < 0 \, quad dot(V) \( t \, 0 \) = 0 \, $)

那么我们之前的所有结论仍然成立。在我们的平方和（SOS）表述中，$t$ 只是一个额外的待定量。

类似地，即使是定常系统，也可以定义时变李雅普诺夫函数 $V \( t \, upright(bold(x)) \)$，并通过几乎相同的条件建立局部、区域或全局稳定性：

#ueq($ forall t \, forall upright(bold(x)) eq.not 0 \, quad V \( t \, upright(bold(x)) \) > 0 \, quad V \( t \, 0 \) = 0 \,\
forall t \, forall upright(bold(x)) eq.not 0 \, quad dot(V) \( t \, upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \) + frac(partial V, partial t) < 0 \, quad dot(V) \( t \, 0 \) = 0 . $)

这两种思想各自都可以独立成立，但它们常常同时出现，因为时变动力学或许正是研究时变李雅普诺夫函数的最佳动机。毕竟，我们确实知道，一个稳定的定常系统必定具有一个能够证明其稳定性的定常李雅普诺夫函数（根据“反向李雅普诺夫函数”定理）。但我们事先并不知道如何表示这个函数；例如，请记住，我们知道存在稳定的多项式系统，却无法用多项式李雅普诺夫函数验证其稳定性。对于全局稳定性分析，时变李雅普诺夫分析并不会增加建模能力：由于这些条件必须对所有 $t$ 成立，我们本可以直接令 $t$ 为常数，并使用定常函数。但在区域稳定性或局部稳定性的情形中，某些情况下时变分析可能提供一种不同的分析方法。在我们研究极限环时，将会看到一个很好的例子。

=== 9.3.2 有限时间可达性

有限时间可达性分析是控制设计与验证中的一个重要概念：我们试图理解系统在有限时间区间 $\[ t_1 \, t_2 \]$ 内的行为。它几乎总是基于区域的分析，并试图给出如下形式的陈述：

#ueq($ upright(bold(x)) \( t_1 \) in cal(X)_1 arrow.r.double upright(bold(x)) \( t_2 \) in cal(X)_2 \, $)

其中 $cal(X)_1 \, cal(X)_2 subset bb(R)^n$ 是状态空间中的区域。更一般地，我们可能希望理解时变可达集 $forall t in \[ t_1 \, t_2 \] \, cal(X) \( t \) .$

#emph[可达性分析] 可以沿时间正向进行：我们选择 $cal(X)_1$，并试图找到使该陈述成立的#emph[最小]区域 $cal(X)_2$。$cal(X) \( t \)$ 称为#emph[正向可达集]（FRS），它对于认证运动规划等非常有用。例如，你可能希望证明你的无人机在接下来的 5 秒内不会撞到树木。在这种情况下，$cal(X)_1$ 可以取为表示飞行器当前状态的一个点，或者如果状态不确定，则取为表示当前状态外近似的一个区域。在此上下文中，我们将 $cal(X)_2$ 称为正向可达集。在这种应用场景中，我们通常会选择李雅普诺夫分析中的任意近似，以认证对可达区域的估计同样是一个外近似：$cal(X)_2 subset.eq hat(cal(X))_2 .$

可达性分析也可以沿时间逆向进行：我们选择 $cal(X)_2$，并试图#emph[最大化]能够证明该陈述成立的区域 $cal(X)_1$。此时 $cal(X) \( t \)$ 称为#emph[逆向可达集]（BRS），出于鲁棒性考虑，我们通常试图认证我们的估计是一个内近似，$hat(cal(X))_1 subset.eq cal(X)_1 .$ 上文研究的吸引域分析可以看作这种情况的一个特例，其中取 $cal(X)_2$ 为不动点，$t_2 = 0$ 和 $t_1 = - oo$。但有限时间逆向可达集也发挥着重要作用，例如在组合多个控制器以实现更复杂任务时，我们#link("feedback_motion_planning.html")[]很快会研究这一点。

=== 9.3.3 利用李雅普诺夫函数进行可达性分析

李雅普诺夫函数可用于证明有限时间可达性，即使对于连续时间系统也是如此。基本方法是，在一个（可能时变的）不变集上验证李雅普诺夫条件。同样，我们通常将其表示为包含原点的李雅普诺夫函数的（时变）水平集，即 $V \( upright(bold(x)) \) lt.eq rho \( t \) \,$，其中 $rho \( t \)$ 现在是时间的正标量函数。由于我们已经将时间作为决策变量，因此也可以方便地处理时变动力学和时变李雅普诺夫函数，于是有：

#ueq($ forall t in \[ t_1 \, t_2 \] \, quad forall upright(bold(x)) \, #h(2em) & V \( t \, upright(bold(x)) \) > 0 \, quad & V \( t \, 0 \) = 0\
forall t in \[ t_1 \, t_2 \] \, quad forall upright(bold(x)) in { upright(bold(x)) \| V \( t \, upright(bold(x)) \) = rho \( t \) } \, #h(2em) & dot(V) \( t \, x \) lt.eq dot(rho) \( t \) . $)

注意，有限时间可达性关注的是证明集合的不变性，而非稳定性，而且 $dot(V)$ 条件只需在水平集的边界上得到验证。如果 $V$ 在边界上递减，那么轨迹就永远无法离开。当然，我们可以提出更高的要求------例如，希望证明系统正在趋近 $V \( t \, upright(bold(x)) \) = 0$，甚至希望给出趋近速率------但要证明可达性，只需证明不变性。

同样，对于多项式系统和多项式动力学，平方和优化是数值验证这些性质并优化估计区域体积的有力工具。将 $t$ 视为待定量后，我们可以再次使用 S-过程来验证条件 $forall t in \[ t_1 \, t_2 \] .$

与吸引域的情形类似，我们有许多不同的表述方式。我们可以验证已有的李雅普诺夫候选函数 $V \( t \, upright(bold(x)) \)$，并尝试最大化或最小化 $rho \( t \)$；也可以同时搜索 $V \( t \, upright(bold(x)) \)$ 的参数。同样，我们可以利用时变形式的李雅普诺夫方程，或时变 LQR 黎卡提方程的解来初始化该搜索。

在实践中，我们通常只在有限的一组采样点 $t_i in \[ t_1 \, t_2 \]$ 上验证 $upright(bold(x))$ 上的李雅普诺夫条件。实际上，我并不反对在一维中进行采样；扩展到更高维度不存在问题，而且可以对采样误差给出实用且严谨的界。在这些系统中，将 $t$ 加入所有方程，可能会显著提高 SOS 证书所需多项式的次数。\[118\] 对这些问题作了很好的总结，\[106\] 则发展了相应的鲁棒版本。

== 9.4 控制器设计

在本章中，我们发展了一些非常有力的工具，用于推理闭环系统（控制器已给定）的稳定性。我希望你一直在问自己------能否用这些工具设计更好的控制器？答案当然是“能！”。本节将讨论最直接源于李雅普诺夫函数凸优化方法的控制设计方法。另一个非常自然的想法，是在反馈运动规划算法中使用这些工具，这是#link("feedback_motion_planning.html")[后续章节]的主题。

=== 9.4.1 通过交替优化设计控制

对于线性最优控制，我们得到了形如 $upright(bold(u)) = - upright(bold(K)) upright(bold(x)) .$ 的控制器。将其自然推广到多项式分析中，就是寻找形如 $upright(bold(u)) = upright(bold(K)) \( upright(bold(x)) \)$ 的控制器，其中 $upright(bold(K)) \( upright(bold(x)) \)$ 是多项式向量。（对于上面摆这样的机械系统，我们可以让 $upright(bold(K)) \( x \)$ 是关于 $s$ 和 $c$ 的多项式。）

==== 9.4.1.1 全局稳定性

如果我们将这一控制直接应用于控制仿射动力学的全局分析李雅普诺夫条件，很快就会发现问题。我们有

#ueq($ dot(V) \( upright(bold(x)) \) = frac(partial V, partial upright(bold(x))) \[ upright(bold(f))_1 \( upright(bold(x)) \) + upright(bold(f))_2 \( upright(bold(x)) \) upright(bold(K)) \( upright(bold(x)) \) \] \, $)

因此，如果我们试图同时搜索 $V$ 和 $upright(bold(K))$ 的参数，决策变量就会相乘，问题将是非凸的。

一个非常自然的策略是采用交替优化。思路很简单：先固定 $upright(bold(K))$，优化 $V$；再固定 $V$，优化 $upright(bold(K))$；如此重复，直到收敛。这种方法源于鲁棒控制中著名的“DK 迭代”（例如 \[119\]）。

对于这种方法，重要的是从一个初始可行的 $V$ 或 $upright(bold(K))$ 开始。例如，可以先用 LQR 使非线性系统局部稳定，然后搜索能够获得更大吸引域的线性控制律（甚至更高阶的多项式控制律）。但要注意，一旦从全局稳定性转向吸引域优化，我们就需要在三组变量之间交替：$V \( upright(bold(x)) \) \, upright(bold(K)) \( upright(bold(x)) \) \, lambda \( upright(bold(x)) \) \,$，其中 $lambda \( upright(bold(x)) \)$ 是 S 过程法中的乘子多项式。我们在 \[120\] 中正是采用了这一方法。在该论文中，我们证明了交替优化可以增大体操机器人（Acrobot）的可验证吸引域。

交替优化方法利用了每次交替中的结构化凸优化，但对于求解非凸联合优化问题，它仍然只是一种局部方法，因此会受到局部极小值的困扰。它的主要优势在于：只要不出现数值问题，我们预期可以获得递归可行性（一旦有了能够实现稳定性的控制器和李雅普诺夫函数，即使吸引域很小，我们也不会失去它），并且目标函数会单调改善。也可以尝试用其他非凸优化方法（如随机梯度下降或序列二次规划 \[104\]）更直接地优化这些目标函数，但更难保证严格可行性。通常，李雅普诺夫条件只在采样点处或沿采样轨迹进行评估。然而，一旦我们通过近似方法“学到”了一个李雅普诺夫候选函数，就可以再次尝试在固定控制器的情况下，仅用一步凸优化来严格验证李雅普诺夫条件。

==== 9.4.1.2 最大化吸引域

通过对该方法进行扩展，可以设计仅在某个吸引域上经过认证的控制器，但这需要额外谨慎。我们可以将寻找最大吸引域的问题写为：

#ueq($ max_(rho \, upright(bold(K)) \( upright(bold(x)) \) \, V \( upright(bold(x)) \) \, lambda \( upright(bold(x)) \)) & #h(2em) rho\
upright("subject to") quad & V \( upright(bold(x)) \) \, med lambda \( upright(bold(x)) \) upright(" are SOS,")\
 & - frac(partial V, partial upright(bold(x))) \( upright(bold(f))_1 \( upright(bold(x)) \) + upright(bold(f))_2 \( upright(bold(x)) \) upright(bold(K)) \( upright(bold(x)) \) \) + lambda \( upright(bold(x)) \) \( V \( upright(bold(x)) \) - rho \) upright(" is SOS,")\
 & V \( upright(bold(0)) \) = 0 \, quad V \( upright(bold(1)) \) = 1 . $)

最后一行给出线性约束，它们仅固定 $V \( upright(bold(x)) \) .$ 的缩放

我们再次发现，该优化在决策变量中是双线性的。但当 $V \( upright(bold(x)) \)$ 固定时，这些条件关于 $lambda \( upright(bold(x)) \)$ 和 $upright(bold(K)) \( upright(bold(x)) \)$ 是线性的；当 $lambda \( upright(bold(x)) \)$ 和 $upright(bold(K)) \( upright(bold(x)) \)$ 固定时，这些条件关于 $V \( upright(bold(x)) \)$ 是线性的。原则上，我们可以使用双线性交替优化，但 \[120\] 建议采用三方交替方法，以便加入一个显式优化 $upright(bold(K)) \( upright(bold(x)) \)$、并以最大化 $rho .$ 为目标的步骤。从 $V \( upright(bold(x)) \)$ 的初始猜测出发，我们可以重复以下交替步骤：

#enum(numbering: "1.",
  [固定 $V \( upright(bold(x)) \)$ 和 $rho$，求解关于 $upright(bold(K)) \( upright(bold(x)) \)$ 和 $lambda \( upright(bold(x)) \) :$ 的可行性问题 $ bold("find")_(lambda \( upright(bold(x)) \) \, upright(bold(K)) \( upright(bold(x)) \)) & \
upright("subject to") #h(2em) & - frac(partial V, partial upright(bold(x))) \( upright(bold(f))_1 \( upright(bold(x)) \) + upright(bold(f))_2 \( upright(bold(x)) \) upright(bold(K)) \( x \) \) + lambda \( upright(bold(x)) \) \( V \( upright(bold(x)) \) - rho \) upright(" is SOS.") $],
  [固定 $V \( upright(bold(x)) \)$ 和 $lambda \( upright(bold(x)) \)$，在 $upright(bold(K)) \( upright(bold(x)) \) :$ 上搜索并最大化 $rho$ $ max_(rho \, upright(bold(K)) \( upright(bold(x)) \)) #h(2em) & rho\
upright("subject to") #h(2em) & lambda \( upright(bold(x)) \) upright(" is SOS")\
 & - frac(partial V, partial upright(bold(x))) \( upright(bold(f))_1 \( upright(bold(x)) \) + upright(bold(f))_2 \( upright(bold(x)) \) upright(bold(K)) \( x \) \) + lambda \( upright(bold(x)) \) \( V \( upright(bold(x)) \) - rho \) upright(" is SOS.") $],
  [固定 $lambda \( upright(bold(x)) \)$ 和 $upright(bold(K)) \( upright(bold(x)) \)$，在 $V \( upright(bold(x)) \) :$ 上搜索并最大化 $rho$ $ max_(rho \, V \( upright(bold(x)) \)) #h(2em) & rho\
upright("subject to") #h(2em) & V \( upright(bold(x)) \) upright(" is SOS")\
 & - frac(partial V, partial upright(bold(x))) \( upright(bold(f))_1 \( upright(bold(x)) \) + upright(bold(f))_2 \( upright(bold(x)) \) upright(bold(K)) \( x \) \) + lambda \( upright(bold(x)) \) \( V \( upright(bold(x)) \) - rho \) upright(" is SOS,")\
 & V \( upright(bold(0)) \) = 0 \, quad V \( upright(bold(1)) \) = 1 . $]
)

=== 9.4.2 线性系统的状态反馈

对原问题进行一种巧妙的重参数化，可以在某些情况下使李雅普诺夫函数与稳定控制器的协同设计成为联合凸问题。

让我们重新审视式 9.2 中线性系统的李雅普诺夫条件，但现在加入线性状态反馈 $upright(bold(u)) = upright(bold(K)) upright(bold(x))$，得到闭环动力学 $dot(upright(bold(x))) = \( upright(bold(A)) + upright(bold(B)) upright(bold(K)) \) upright(bold(x)) .$。可以证明，所有能使系统稳定的 $upright(bold(K))$ 所构成的集合，都可以由以下两个矩阵不等式 \[100\] 来刻画：

#ueq($ upright(bold(P)) = upright(bold(P))^T succ 0 \, #h(2em) upright(bold(P)) \( upright(bold(A)) + upright(bold(B)) upright(bold(K)) \) + \( upright(bold(A)) + upright(bold(B)) upright(bold(K)) \)^T upright(bold(P)) prec 0 . $)

遗憾的是，这些不等式对于决策变量 $upright(bold(P))$ 和 $upright(bold(K))$ 是#emph[双线性]的，因此是非凸的。事实证明，我们可以通过一个简单的坐标变换 $upright(bold(Q)) = upright(bold(P))^(- 1) \, upright(bold(Y)) = upright(bold(K)) upright(bold(P))^(- 1)$，将它们转化为#emph[线性]矩阵不等式（LMI），得到

#ueq($ upright(bold(Q)) = upright(bold(Q))^T succ 0 \, #h(2em) upright(bold(A)) upright(bold(Q)) + upright(bold(Q)) upright(bold(A))^T + upright(bold(B)) upright(bold(Y)) + upright(bold(Y))^T upright(bold(B))^T prec 0 . $)

此外，给定矩阵 $upright(bold(A))$ 和 $upright(bold(B))$，存在矩阵 $upright(bold(K))$ 使得 $\( upright(bold(A)) + upright(bold(B)) upright(bold(K)) \)$ 稳定，当且仅当存在矩阵 $upright(bold(Q))$ 和 $upright(bold(Y))$ 满足这个（严格）线性矩阵不等式。

#utodo[Denis ARZELIER 的 LMIsinSYSTEMSCONTROL.pdf（Zotero 中）中关于多面体不确定性下鲁棒状态反馈设计的例子，本质上将这一点与线性公共李雅普诺夫函数的例子结合了起来。]

#utodo[为此新增一个小节，并添加一个例子。]

对于全局稳定性，可以利用平方和 \[121\] 对这一方法作一个很好的推广，将其应用到以下情形：

#ueq($ dot(upright(bold(x))) = upright(bold(f))_1 \( upright(bold(x)) \) upright(bold(m)) \( upright(bold(x)) \) + upright(bold(f))_2 \( upright(bold(x)) \) upright(bold(u)) \, $)

其中 $upright(bold(m)) \( upright(bold(x)) \)$ 是单项式向量，满足 $upright(bold(m)) \( upright(bold(x)) \) = 0$ 当且仅当 $upright(bold(x)) = 0$，且 $upright(bold(f))_1 \( upright(bold(x)) \)$ 和 $upright(bold(f))_2$ 的元素均为多项式。搜索范围限定为如下形式的多项式反馈控制器 $upright(bold(u)) = upright(bold(K)) \( upright(bold(x)) \) upright(bold(m)) \( upright(bold(x)) \) .$

=== 9.4.3 控制李雅普诺夫函数

另一个连接李雅普诺夫分析与控制设计的核心思想是“#link("https://en.wikipedia.org/wiki/Control-Lyapunov_function")[控制李雅普诺夫函数]”。给定系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$，控制李雅普诺夫函数 $V$ 是满足以下条件的正定函数：

#ueq($ forall upright(bold(x)) eq.not 0 \, exists upright(bold(u)) quad dot(V) \( upright(bold(x)) \, upright(bold(u)) \) = frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) < 0 quad upright("and") quad exists upright(bold(u)) quad dot(V) \( 0 \, upright(bold(u)) \) = 0 . $)

换句话说，对于所有 $upright(bold(x))$，都存在一个控制输入，使得 $V$ 能够减小。我们再次为这一基本性质附加额外条件（例如径向无界，或在控制不变集上满足该条件），以构造全局或区域稳定性结论。需要理解的关键是，我们可以在不显式参数化控制器的情况下设计控制李雅普诺夫函数；通常直到执行时，才通过寻找一个使函数沿“下坡”方向变化的特定 $upright(bold(u))$ 来确定控制作用。

我们的平方和工具集非常适合处理含有对未定元取 $forall$ 量词的问题。处理 $exists$ 量词则困难得多；我们没有一个类似 S 引理的方法来求解它。有趣的是，我们前面讨论过的一种方法能够有效地将 $exists$ 转化为 $forall$------那就是吸引域分析中的外近似方法。

在外近似中，我们构造一个障碍证书，以找出控制器无法到达的状态集合（对于任意 $upright(bold(u))$）。现在，我们的障碍证书具有以下形式：

#ueq($ forall upright(bold(x)) \, forall upright(bold(u)) \, quad dot(cal(B)) \( upright(bold(x)) \, upright(bold(u)) \) lt.eq 0 . $)

当然，$cal(B) \( upright(bold(x)) \) gt.eq 0$ 现在是不动点 \[110, 122\] 的真实“向后可达集”（BRS）的外近似。同样，\[112\] 中有一些很好的例子，直接以平方和形式给出了这一结果。

接下来这一点有些令人沮丧。显然，通过适当选择 $upright(bold(u))$，$cal(B) \( upright(bold(x)) \)$ 的次水平集是控制不变集。但我们不能（也无法）期望整个估计区域（0-超水平集）都能变成不变集。该估计区域是向后可达集的外近似。\[123\] 给出了一种从 BRS 中提取多项式控制律的方法；利用原有的 SOS 吸引域工具，可以获得该控制律的内近似。遗憾的是，这种做法是次优的/保守的。虽然我们希望直接在内近似上验证控制-李雅普诺夫条件，但 $exists$ 量词仍然是一个障碍。

=== 9.4.4 基于 SOS 的近似动态规划

我们已经建立了 HJB 条件与李雅普诺夫条件之间最重要的联系：

#ueq($ dot(J)^(*) \( upright(bold(x)) \) = - ell \( upright(bold(x)) \, upright(bold(u))^(*) \) #h(2em) upright("vs") #h(2em) dot(V) \( upright(bold(x)) \) prec.curly.eq 0 . $)

HJB 涉及求解一个复杂的偏微分方程；通过将其改为不等式，我们放松了问题，并使其能够用凸优化求解。

==== 9.4.4.1 代价函数的上界与下界

要求 $dot(V) \( upright(bold(x)) \) prec.curly.eq 0$ 足以证明稳定性。但我们也可以利用这一思想，为代价函数提供严格的上界或下界证书。给定一个控制动力学系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$ 和一个固定控制器 $pi \( upright(bold(x)) \)$，我们可以找到一个函数 $V \( upright(bold(x)) \)$：

#list(
  [$forall upright(bold(x)) \, dot(V)^pi \( upright(bold(x)) \) lt.eq - ell \( upright(bold(x)) \, pi \( upright(bold(x)) \) \)$ 用于提供一个#strong[上界]，或者],
  [$forall upright(bold(x)) \, dot(V)^pi \( upright(bold(x)) \) gt.eq - ell \( upright(bold(x)) \, pi \( upright(bold(x)) \) \)$ 用于提供一个#strong[下界]。]
)

为了理解这一点，沿任意一条#emph[解]轨迹 $upright(bold(x)) \( t \) \, upright(bold(u)) \( t \)$ 对两边进行积分。对于上界，我们得到

#ueq($ integral_0^oo dot(V)^pi \( upright(bold(x)) \) d t = V^pi \( upright(bold(x)) \( oo \) \) - V^pi \( upright(bold(x)) \( 0 \) \) lt.eq integral_0^oo - ell \( upright(bold(x)) \( t \) \, pi \( upright(bold(x)) \( t \) \) \) d t . $)

假设 $V^pi \( upright(bold(x)) \( oo \) \) = 0$，我们有

#ueq($ V^pi \( upright(bold(x)) \( 0 \) \) gt.eq integral_0^oo ell \( upright(bold(x)) \( t \) \, pi \( upright(bold(x)) \( t \) \) \) d t . $)

上界是我们在认证过程中想要使用的------它提供了一个#emph[保证]，即从 $upright(bold(x))$ 开始的系统所实现的总代价小于 $V \( upright(bold(x)) \)$。但事实证明，下界更适合控制器设计。这是因为我们可以写出

#ueq($ forall upright(bold(x)) \, min_(upright(bold(u))) \[ ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \] gt.eq 0 quad equiv quad forall upright(bold(x)) \, forall upright(bold(u)) \, ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial V, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) gt.eq 0 . $)

因此，无需事先指定控制器，只要我们能找到一个函数 $V \( upright(bold(x)) \)$，使得 $forall upright(bold(x)) \, forall upright(bold(u)) \, dot(V) \( upright(bold(x)) \, upright(bold(u)) \) gt.eq - ell \( upright(bold(x)) \, upright(bold(u)) \)$，就得到了#emph[最优]代价函数的下界。

你应该花一点时间说服自己：遗憾的是，同样的技巧对上界并不奏效。因为我们仍然需要将 $exists$ 作为 $upright(bold(u))$ 上的量词，而不是 $forall$。

==== 9.4.4.2 线性规划动态规划

在动态规划一章中，我们介绍了#link("dp.html#lp_dp")[动态规划的线性规划方法]。这恰好利用了抬高代价函数下界的思想。对于离散状态，这个下界将是紧的（并且我们得到真实的代价函数）；对于线性函数逼近器，我们则希望得到一个紧的下界。

==== 9.4.4.3 平方和动态规划

线性规划方法天然适用于离散（或采样）的时间、状态和动作设置。平方和（SOS）则将其优雅地推广到连续时间、状态和动作。

在简单情形下，假设 $f \( upright(bold(x)) \, upright(bold(u)) \)$ 和 $ell \( upright(bold(x)) \, upright(bold(u)) \)$ 是多项式（李雅普诺夫一章详细讨论了这一假设）。我们可以搜索一个多项式 $hat(J)_alpha \( upright(bold(x)) \)$，使其满足 HJB 不等式

#ueq($ forall upright(bold(x)) \, forall upright(bold(u)) \, quad 0 lt.eq ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial hat(J)_alpha, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) \, $)

使用以下#emph[凸]优化：

#ueq($ max_alpha & integral_(upright(bold(X))) hat(J)_alpha \( upright(bold(x)) \) d upright(bold(x))\
upright("subject to") quad & ell \( upright(bold(x)) \, upright(bold(u)) \) + frac(partial hat(J)_alpha, partial upright(bold(x))) f \( upright(bold(x)) \, upright(bold(u)) \) upright(" is SOS ") \( forall upright(bold(x)) \, forall upright(bold(u)) \)\
 & hat(J)_alpha \( upright(bold(0)) \) = 0 . $)

由于 $hat(J)_alpha \( upright(bold(x)) \)$ 是多项式，积分目标函数（在感兴趣的有界区域上）可以精确计算，并且仍然是系数 $alpha$ 的线性函数。与线性规划方法一样，这里的 SOS 约束确保 $hat(J)$ 是代价函数的下界，而目标函数则“抬高”这个下界。随着表示 $hat(J)$ 的多项式次数增加，我们期望对真实代价函数的逼近越来越好。

#ubox("例", [三次多项式最优控制])[
考虑一个具有（标量）动力学的系统：

#ueq($ dot(x) = f \( x \, u \) = x - 4 x^3 + u \, u in \[ - 1 \, 1 \] $)

以及运行代价

#ueq($ ell \( upright(bold(x)) \, upright(bold(u)) \) = x^2 + u^2 . $)

我提供了在区间 $upright(bold(x)) in \[ - 1 \, 1 \] .$ 上优化代价函数的代码

#ufig-box([#image("figures/sos_dp_cubic.svg", width: 100%)], caption: [近似动态规划在区间 $bold(x) in [-1, 1]$ 上得到的平方和代价函数。])

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/approximate_dp.ipynb")[在 Colab 中打开笔记本]
]

#ubox("例", [摆起摆])[
我们可以利用这种方法，为摆的（力矩受限）起摆设计最优控制器的近似！

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/approximate_dp.ipynb")[在 Colab 中打开笔记本]
]

#ubox("例", [小车-摆起摆])[
最后一个例子改编自 \[124\]。即使是下界控制器，也能有效地使小车-摆系统完成起摆！

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/approximate_dp.ipynb")[在 Colab 中打开笔记本]
]

上面我只给出了简单的实现；由于使用次数极高的多项式时数值性能较差（$x^20$ 在 $x = 0$ 附近是一个非常小的数，而在 $x = 2 pi$ 附近则是一个非常大的数），这些实现的有效性受到了限制。通过选择更巧妙的多项式基，我们应该能够显著改善数值性能。我个人认为这种方法很有潜力，若能看到成熟的实现能将它推进到何种程度，将会非常有趣。

== 9.5 其他计算方法

=== 9.5.1 采样商环平方和

\[104\]

=== 9.5.2 “模理论可满足性”（SMT）

#link("https://en.wikipedia.org/wiki/Satisfiability_modulo_theories")[模理论可满足性（SMT）]。Drake 中提供了 #link("https://dreal.github.io/")[dReal]。

=== 9.5.3 混合整数规划（MIP）建模

=== 9.5.4 延拓方法

== 9.6 神经李雅普诺夫函数

详细内容即将补充。关于近期的一些研究及相当详尽的参考文献，参见 \[125\]。

== 9.7 收缩度量

#utodo[控制收缩度量]

== 9.8 其他变体与扩展

随机验证中与李雅普诺夫函数相对应的概念是上鞅 \[126\]。我们将在随机与鲁棒控制一章中进一步讨论。

#utodo[其他主题/思路：验证神经网络控制与对抗样本之间的关系。需要指出的是，采样方法无法良好扩展（即使使用多项式也是如此）。当我们讨论鲁棒控制时，会涉及到“近似李雅普诺夫函数”。Hopfield 能量函数。缩放问题（例如，在高维空间中，二次型仅有一个严格负的特征值）；用采样方法验证这一点将会非常困难。]

== 9.9 习题

#ubox("习题 1", [用于证明全局稳定的有效李雅普诺夫函数])[
对于系统

#ueq($ dot(x)_1 & = - frac(6 x_1, \( 1 + x_1^2 \)^2) + 2 x_2 \,\
dot(x)_2 & = - frac(2 \( x_1 + x_2 \), \( 1 + x_1^2 \)^2) \, $)

已知正定函数 $V \( upright(bold(x)) \) = frac(x_1^2, 1 + x_1^2) + x_2^2$（绘制于#link("https://www.geogebra.org/calculator/ynqgesf9")[此处]），并且告知对于该系统，$dot(V) \( upright(bold(x)) \)$ 在整个空间上都是负定的。$V \( upright(bold(x)) \)$ 是否是一个有效的李雅普诺夫函数，可用于证明上述方程所描述系统的原点具有全局渐近稳定性？请说明理由。
]

#ubox("习题 2", [不变集与吸引域])[
给定一个动力学系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续，且原点是一个不动点。设 $B_r$ 为以原点为中心、半径为 $r > 0$ 的（有限半径）球：$B_r = { upright(bold(x)) : parallel upright(bold(x)) parallel lt.eq r }$。假设你找到了一个连续可微的标量函数 $V \( upright(bold(x)) \)$，使得：对于 $B_r$ 中的所有 $upright(bold(x)) eq.not 0$，有 $V \( 0 \) = 0$、$V \( upright(bold(x)) \) > 0$；对于 $B_r$ 中的所有 $upright(bold(x)) eq.not 0$，有 $dot(V) \( upright(bold(x)) \) < 0$。判断下列陈述为真还是为假，并简要说明理由。

#enum(numbering: "(a)",
  [$B_r$ 是该给定系统的不变集，即：如果初始状态 $upright(bold(x)) \( 0 \)$ 位于 $B_r$ 中，那么对于所有 $t gt.eq 0$，$upright(bold(x)) \( t \)$ 都将属于 $B_r$。],
  [$B_r$ 是不动点 $upright(bold(x)) = 0$ 的吸引域（ROA）的子集，即：如果 $upright(bold(x)) \( 0 \)$ 位于 $B_r$ 中，那么 $lim_(t arrow.r oo) upright(bold(x)) \( t \) = 0$。]
)
]

#ubox("习题 3", [李雅普诺夫函数是唯一的吗？])[
如果 $V_1 \( upright(bold(x)) \)$ 和 $V_2 \( upright(bold(x)) \)$ 是能够证明原点全局渐近稳定的有效李雅普诺夫函数，那么 $V_1 \( upright(bold(x)) \)$ 是否必然等于 $V_2 \( upright(bold(x)) \)$？请说明理由。
]

#ubox("习题 4", [证明全局渐近稳定性])[
考虑由下式给出的系统

#ueq($ dot(x)_1 & = x_2 - x_1^3 \,\
dot(x)_2 & = - x_1 - x_2^3 . $)

证明李雅普诺夫函数 $V \( upright(bold(x)) \) = x_1^2 + x_2^2$ 能够证明该系统的原点全局渐近稳定。
]

#ubox("习题 5", [李雅普诺夫不稳定性定理与屏障函数])[
假设给定一个动力学系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续，并且存在一个标量连续可微函数 $V \( upright(bold(x)) \)$，使得：

#ueq($  & forall upright(bold(x)) \, V \( upright(bold(x)) \) lt.eq 0 : #h(0em) dot(V) \( upright(bold(x)) \) lt.eq 0 \,\
 & exists upright(bold(x))_0 : #h(0em) V \( upright(bold(x))_0 \) < V \( 0 \) = 0 . $)

#enum(numbering: "(a)",
  [证明轨迹 $upright(bold(x)) \( t \)$（其中 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$、$upright(bold(x)) \( 0 \) = upright(bold(x))_0$）不收敛到 $0$。],
  [考虑到这一点，$dot(upright(bold(x))) = f \( upright(bold(x)) \)$ 能否相对于 $0$ 全局渐近稳定？],
  [$dot(upright(bold(x))) = f \( upright(bold(x)) \)$ 能否相对于 $0$ 稳定（ISL）？],
  [考虑集合 $B = { upright(bold(x)) \| V \( upright(bold(x)) \) gt.eq 0 }$。假设我们的系统从 $upright(bold(x)) \( 0 \)$ 出发，其中 $V #scale(x: 120%, y: 120%)[\(] upright(bold(x)) \( 0 \) #scale(x: 120%, y: 120%)[\)] < 0$。是否存在某个时刻 $t$，使得 $upright(bold(x)) \( t \) in B$？解释为什么 $V \( upright(bold(x)) \)$ 可以作为集合 $B$ 的屏障函数。]
)
]

#ubox("习题 6", [全局指数稳定性的逆李雅普诺夫定理])[
假设给定一个动力学系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$，其中 $f$ 连续，且系统相对于 $upright(bold(x))^(*)$ 全局指数稳定------也就是说，存在正常数 $C$ 和 $alpha$，使得对于任意初始条件 $upright(bold(x)) \( 0 \)$ 和时刻 $t$，都有：$\| \| upright(bold(x)) \( t \) - upright(bold(x))^(*) \| \| < C e^(- alpha t) \| \| upright(bold(x)) \( 0 \) - upright(bold(x))^(*) \| \|$。按下式定义 $V \( upright(bold(z)) \)$：

#ueq($ V \( upright(bold(z)) \) = integral_0^oo \| \| upright(bold(x)) \( t \) - upright(bold(x))^(*) \| \|^2 d t \, #h(0em) upright(" where ") upright(bold(x)) \( 0 \) = upright(bold(z)) \, #h(0em) #h(0em) dot(upright(bold(x))) = f \( upright(bold(x)) \) . $)

在本习题中，我们将证明 $V \( upright(bold(z)) \)$ 是一个李雅普诺夫函数，能够像定理 9.2 中那样证明 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$ 的全局指数稳定性，即：$V \( upright(bold(z)) \)$ 是正定的、径向无界的，并且 $exists beta > 0$，使得 $forall upright(bold(z)) : #h(0em) #h(0em) dot(V) \( upright(bold(z)) \) lt.eq - beta V \( upright(bold(z)) \)$。

#enum(numbering: "(a)",
  [证明 $#scale(x: 120%, y: 120%)[\(] V \( upright(bold(z)) \) - V \( upright(bold(x))^(*) \) #scale(x: 120%, y: 120%)[\)]$ 是正定的。],
  [解释为什么 $#scale(x: 120%, y: 120%)[\(] V \( upright(bold(z)) \) - V \( upright(bold(x))^(*) \) #scale(x: 120%, y: 120%)[\)]$ 是径向无界的。这里给出直观解释即可。],
  [计算 $dot(V) \( upright(bold(z)) \)$。提示：注意，根据定义，有 $ dot(V) \( upright(bold(z)) \) #h(0em) = #h(0em) frac(d, d t) V #scale(x: 120%, y: 120%)[\(] upright(bold(x)) \( t \) #scale(x: 120%, y: 120%)[\)] divides_(t = 0) #h(0em) = #h(0em) lim_(t arrow.r 0) frac(V #scale(x: 120%, y: 120%)[\(] upright(bold(x)) \( t \) #scale(x: 120%, y: 120%)[\)] - V #scale(x: 120%, y: 120%)[\(] upright(bold(x)) \( 0 \) #scale(x: 120%, y: 120%)[\)], t) \, $，其中 $upright(bold(x)) \( t \)$ 是满足 $upright(bold(x)) \( 0 \) = upright(bold(z))$ 的轨迹。],
  [求 $beta > 0$，使得 $forall upright(bold(z)) : #h(0em) #h(0em) dot(V) \( upright(bold(z)) \) lt.eq - beta V \( upright(bold(z)) \)$。提示：使用全局渐近稳定的定义。],
  [上面定义的 $V \( upright(bold(z)) \)$ 直观上表示什么？我们之前在哪里见过它？],
  [假设你有一个动力系统 $dot(upright(bold(x))) = f \( upright(bold(x)) \)$。为什么不能“简单地”按上述方法计算 $V \( upright(bold(z)) \)$（解析地或数值地），以此来检验全局渐近稳定性？]
)
]

#ubox("习题 7", [欧几里得空间中的梯度流])[
我们可以利用李雅普诺夫分析来分析梯度下降等优化算法的行为。考虑目标函数 $ell : upright(bold(R))^n arrow.r upright(bold(R))$，我们希望最小化 $ell \( x \)$。梯度流是梯度下降的连续时间对应形式，定义为 $dot(x) = - frac(partial ell, partial x)$。

#enum(numbering: "(a)",
  [证明目标函数 $ell \( x \) - ell \( x^(*) \)$ 是梯度流的李雅普诺夫函数，其中 $x^(*)$ 是唯一的最小化点。],
  [我们可以利用李雅普诺夫方法论证：即使优化问题非凸，它也会收敛到全局最优解。假设李雅普诺夫函数 $ell$ 的 $dot(ell)$ 是负定的。证明目标函数 $ell$ 在原点处有唯一的最小化点。],
  [考虑下图所示的目标函数。它能否作为一个有效的李雅普诺夫函数，用来证明全局渐近稳定性？],
  [考虑目标函数 $ell \( x \) = x_1^4 - 8 x_1^3 + 18 x_1^2 + x_2^2$，其中 $x in upright(bold(R))^2$。求最大的 $rho$，使得 ${ x divides ell \( x \) < rho }$ 是原点的有效吸引域。]
)
]

#ubox("习题 8", [轮式机器人的控制李雅普诺夫函数])[
在本习题中，我们探讨控制李雅普诺夫函数的思想，用它驱动轮式机器人，实现 \[127\] 中提出的控制器。

与#link("intro.html#wheeled_robot")[前面的这个例子]类似，我们使用机器人的运动学模型。用 $z_1$ 和 $z_2$ 表示其笛卡尔位置，用 $z_3$ 表示其朝向。控制量为线速度 $u_1$ 和角速度 $u_2$。运动方程为

#ueq($ dot(z)_1 & = u_1 cos z_3 \,\
dot(z)_2 & = u_1 sin z_3 \,\
dot(z)_3 & = u_2 . $)

目标是设计反馈律 $pi \( upright(bold(z)) \)$，使机器人从任意初始条件到达原点 $upright(bold(z)) = 0$。正如 \[127\] 所指出的，如果在极坐标中分析这个问题，难度会大大降低。如下图所示，令 $x_1$ 为机器人的径向坐标，$x_2$ 为角坐标，并定义 $x_3 = x_2 - z_3$。通过分析图示，基本的运动学关系给出

#ueq($ dot(x)_1 & = u_1 cos x_3 \,\
dot(x)_2 & = - frac(u_1 sin x_3, x_1) \,\
dot(x)_3 & = - frac(u_1 sin x_3, x_1) - u_2 . $)

#ufig-box([#image("figures/exercises/wheeled_robot.svg", width: 40%)], caption: [带笛卡尔坐标系 $bold(z)$ 与极坐标系 $bold(x)$ 的轮式机器人。])

#enum(numbering: "(a)",
  [对于候选李雅普诺夫函数 $V \( upright(bold(x)) \) = V_1 \( x_1 \) + V_2 \( x_2 \, x_3 \)$，其中 $V_1 \( x_1 \) = 1 / 2 x_1^2$ 且 $V_2 \( x_2 \, x_3 \) = 1 / 2 \( x_2^2 + x_3^2 \)$，计算时间导数 $dot(V)_1 \( upright(bold(x)) \, u_1 \)$ 和 $dot(V)_2 \( upright(bold(x)) \, upright(bold(u)) \)$。],
  [证明选取 $ u_1 & = pi_1 \( upright(bold(x)) \) = - x_1 cos x_3 \,\
u_2 & = pi_2 \( upright(bold(x)) \) = x_3 + frac(\( x_2 + x_3 \) cos x_3 sin x_3, x_3) \, $ 可使 $dot(V)_1 \( upright(bold(x)) \, pi_1 \( upright(bold(x)) \) \) lt.eq 0$ 且对所有 $upright(bold(x))$ 都有 $dot(V)_2 \( upright(bold(x)) \, pi \( upright(bold(x)) \) \) lt.eq 0$。（严格来说，$pi_2 \( upright(bold(x)) \)$ 在 $x_3 = 0$ 时没有定义。在这种情况下，我们令 $pi_2 \( upright(bold(x)) \)$ 取其极限值 $x_2 + 2 x_3$，以保证反馈控制律的连续性。）],
  [解释为什么李雅普诺夫直接法无法用于确立闭环系统的渐近稳定性。],
  [将控制律 $upright(bold(u)) = pi \( upright(bold(x)) \)$ 代入运动方程，推导闭环动力学 $dot(upright(bold(x))) = f \( upright(bold(x)) \, pi \( upright(bold(x)) \) \)$。利用 LaSalle 定理证明闭环系统的（全局）渐近稳定性。],
  [在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/exercises/control.ipynb")[这个 Python 笔记本]中，我们为你搭建了一个仿真环境，用于尝试刚刚推导的控制器。在专用单元格中输入 (b) 中的控制律，并用笔记本中的绘图检查你的结果。]
)
]

#ubox("习题 9", [李雅普诺夫分析中的平方和多项式])[
#enum(numbering: "(a)",
  [对于以下每个多项式，使用#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/exercises/sos_and_psd.ipynb")[这个 Python 笔记本]，判断它们是否 (1) 具有平方和表达形式，以及 (2) 是半正定函数：$f_1 \( x \) = x^2 y^4 + x^4 y^2 + 1 - 3 x^2 y^2$ $f_2 \( x \) = x^4 + 3 y^4 - 2 x y^3$ $f_3 \( x \, y \, z \; lambda \) = z^6 + x^2 y^2 \( x^2 + y^2 - 3 lambda z^2 \)$，其中 $0 < lambda lt.eq 1$。],
  [如果我们的动力系统的某个不动点不存在平方和李雅普诺夫函数，那么关于它的稳定性，我们可以得出什么结论？],
  [如果给定动力系统的最优代价函数不能表示为平方和，那么是否仍可能存在平方和李雅普诺夫函数？若不存在，解释原因；若存在，给出这样一个系统的例子。]
)
]

#ubox("习题 10", [时间反演范德波振子的吸引域估计])[
在本习题中，你将使用平方和优化来近似时间反演范德波振子的吸引域（它是#link("https://en.wikipedia.org/wiki/Van_der_Pol_oscillator")[经典范德波振子]的一种变体，在时间上反向演化）。在#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/lyapunov/exercises/van_der_pol.ipynb")[这个 Python 笔记本]中，你需要测试以下平方和表达形式。

#enum(numbering: "(a)",
  [上述示例中的表达形式，并加入一条最大化吸引域面积的线搜索。],
  [一个可直接最大化吸引域面积、无需任何线搜索的单次求解平方和规划。],
  [前一种方法的改进版本，其中在优化问题中施加的平方和约束更少。]
)
]

#ubox("习题 11", [摆起控制器的鲁棒性李雅普诺夫分析])[
在本问题中，我们利用李雅普诺夫分析来考察#link("pend.html#pendulum_energy_shaping")[本示例]中为摆设计的起摆控制器的鲁棒性。在第 (a)--(d) 部分中，我们考虑无阻尼摆；在第 (e) 部分中，考虑阻尼比为 $b eq.not 0$ 的摆。假设：(1) 我们能够完美测量 $theta$ 和 $tilde(theta)$；(2) 摆起始时不在正下方位置，且在任何时候都不会停留在该位置。

#enum(numbering: "(a)",
  [假设我们能够完美测量质量 $m$、长度 $l$ 和重力常数 $g$。利用拉萨尔定理和标量函数 $V \( x \)$，证明该不动点具有吸引性。],
  [起摆控制器对质量测量具有鲁棒性。假设质量测量不准确，为 $m_i eq.not m$。证明控制器仍然能够完成起摆任务，即该不动点仍然具有吸引性。],
  [考虑质量和长度的测量均不准确的情况，即 $l_i eq.not l$ 和 $m_i eq.not m$。该不动点是否仍具有吸引性？如果不具有，请确定 $m_i \, l_i \, dot(theta) \, theta \, tilde(E)$ 可以满足的条件，使得 $dot(V) > 0$。],
  [假设除质量和长度存在不确定性外，重力常数也不确定，即 $g_i eq.not g$。假设摆的小振荡周期 $T = 2 pi sqrt(l / g)$ 可以被精确测量，且长度和重力常数的估计值满足 $T = 2 pi sqrt(l_i / g_i)$。证明控制器仍然能够完成起摆任务，即该不动点仍然具有吸引性。],
  [假设我们能够准确测量质量和长度，但现在摆具有阻尼，即 $b eq.not 0$，并且我们对阻尼比 $b_i eq.not b$ 的估计不准确。使用起摆控制器 $u = - k dot(theta) tilde(E) + b_i dot(theta)$，证明 $V \( x \) = 1 / 2 tilde(E)^2$ 不能用作李雅普诺夫函数来证明吸引性。]
)
]

