#import "../template.typ": *

= 一阶优化
<chap:optim>

== 梯度下降
<optim:sec:gd>
梯度下降是我们的工具箱中最简单的函数最小化算法之一。在每次迭代中，它沿着负梯度方向移动，并以步长 $gamma$ 进行缩放：

#eqblock("(17.1)", $ bold(w)^(t + 1) = bold(w)^t - gamma nabla L \( bold(w)^t \) . $) <optim:eq:gradient_descent>

在一个简单二次函数上，不同步长选择下梯度下降所走的路径如#link(<optim:fig:grad_descent>)[图 17.1]所示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 0.6em, [#image("/images/optim/fig/grad_descent_step_0_5_mom_0_0.pdf", width: 100%)], [#image("/images/optim/fig/grad_descent_step_1_8_mom_0_0.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 17.1* #h(0.4em) 梯度下降在目标函数 $f \( w \) colon.eq 0.05 w_1^2 + 0.5 w_2^2$ 上的轨迹，分别使用较小（左）或较大（右）的步长。在每种情况下，迭代点都沿着等高线（虚线）的法向量方向移动：即负梯度方向。较小的步长导致收敛缓慢，而较大的步长会引起振荡。]]
] <optim:fig:grad_descent>

=== 变分视角
<变分视角>
考虑 $L \( bold(w) \)$ 在 $bold(w)^t$ 附近的线性近似， $ L \( bold(w) \) approx L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r . $ 可以很容易地验证，#link(<optim:eq:gradient_descent>)[式 (17.1)] 中的梯度下降更新可以改写为一个最小化问题的解，即

#eqblock("(17.2)", $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(W)) L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + frac(1, 2 gamma) parallel bold(w) - bold(w)^t parallel_2^2 . $) <optim:eq:gd_variational>

换言之，梯度下降的更新在两个方面之间进行权衡：一方面借助邻近项 $frac(1, 2 gamma) parallel bold(w) - bold(w)^t parallel_2^2$ 保持接近当前的 $bold(w)^t$，另一方面最小化 $L$ 在 $bold(w)^t$ 附近的线性化。直观地说，通过选取足够小的 $gamma$，我们可以确保正则化线性近似的极小点停留在线性近似有效的邻域内。这一视角有助于启发梯度下降的各种扩展。

=== 光滑函数的收敛性
<光滑函数的收敛性>
只要 $nabla L \( bold(w)^t \) eq.not upright(bold(0))$，函数 $L_t \( gamma \) colon.eq L \( bold(w)^t - gamma nabla L \( bold(w)^t \) \)$ 在 0 处的导数为负，即 $L'_t \( 0 \) = - parallel nabla L \( bold(w)^t \) parallel_2^2$。因此，只要 $nabla L \( bold(w)^t \) eq.not upright(bold(0))$，就存在一个步长能保证每次迭代的目标值下降。然而，在没有进一步假设的情况下，这样的步长可能依赖于每次迭代，并且可能无穷小。为了量化采用常数步长的梯度下降的收敛性，我们限定在光滑函数类上。将#link(<optim:prop:smoothness>)[命题 16.1]应用于梯度下降的迭代点，我们得到 $ L \( bold(w)^(t + 1) \) lt.eq L \( bold(w)^t \) - gamma parallel nabla L \( bold(w)^t \) parallel_2^2 + frac(beta gamma^2, 2) parallel nabla L \( bold(w)^t \) parallel_2^2 . $ 因此，对于 $beta$-光滑函数， 通过选取 $gamma lt.eq 1 / beta$，我们得到 $ L \( bold(w)^(t + 1) \) - L \( bold(w)^t \) lt.eq - gamma / 2 parallel nabla L \( bold(w)^t \) parallel_2^2 \, $ 这说明了梯度下降背后的主要机制：每次迭代使目标函数下降的量等于一个常数乘以当前迭代点梯度的范数。该方程还可以对所有直到 $T$ 的迭代点求和。这会使目标值发生 telescoping（裂项相消），从而得到 $ min_(t in { 0 \, dots.h \, T - 1 }) parallel nabla L \( bold(w)^t \) parallel_2^2 & lt.eq 1 / T sum_(t = 0)^(T - 1) parallel nabla L \( bold(w)^t \) parallel_2^2\
 & lt.eq frac(2, gamma T) (L \( bold(w)^0 \) - L \( bold(w)^T \))\
 & lt.eq frac(2, gamma T) (L \( bold(w)^0 \) - L^star.op) \, $ 其中我们回顾一下，$L^star.op$ 是 $L$ 的下确界。因此，在经过足够多的迭代之后，梯度下降会找到一个梯度范数任意小的点。

#heading(level: 4, numbering: none)[非凸情形]
<非凸情形>
在没有进一步假设的情况下，即在非凸情形中，上述结果（即以梯度范数度量的、收敛到驻点）是理论上所能得到的最好结果。记 $T_s \( epsilon \)$ 为梯度下降输出一个 $epsilon$-驻点（即 $parallel nabla L \( hat(bold(w)) \) parallel_2 lt.eq epsilon$）所需的迭代次数，我们有 $T_s \( epsilon \) lt.eq O \( epsilon^(- 2) \)$。

#heading(level: 4, numbering: none)[凸情形]
<凸情形>
通过在目标函数上添加凸性假设，我们可以利用凸性假设提供的下界来保证收敛到一个极小值点。具体而言，对于 $beta$-光滑且凸的函数 $f$，并取步长 $gamma lt.eq 1 \/ beta$，我们有~@nesterov2018lectures $ L \( bold(w)^T \) - L^star.op lt.eq frac(1, gamma T) parallel bold(w)^0 - bold(w)^star.op parallel_2^2 . $ 也就是说，我们得到一个次线性收敛率，找到极小值点所需的计算复杂度为 $T \( epsilon \) = O \( 1 \/ epsilon \)$。

#heading(level: 4, numbering: none)[强凸情形]
<强凸情形>
如果我们进一步强化假设，考虑 $beta$-光滑、$mu$-强凸的函数，那么对于任意步长 $gamma lt.eq 1 \/ beta$，梯度下降的收敛率可以证明为~@nesterov2018lectures $ L \( bold(w)^T \) - L^star.op & lt.eq (1 - gamma mu)^T (L \( bold(w)^0 \) - L^star.op)\
 & lt.eq exp (- gamma mu T) (L \( bold(w)^0 \) - L^star.op) . $ 也就是说，我们得到一个线性收敛率，相应的计算复杂度为 $T \( epsilon \) = O \( ln epsilon^(- 1) \)$。上述收敛率还可以进一步改进~@nesterov2018lectures；为清晰起见，我们上面只关注了最简单的结果。

强凸性也可以被一个更弱的假设所取代，即梯度占优性质~@polyak1963gradient，也就是对某个常数 $c$ 和任意 $bold(v) in cal(W)$，有 $parallel nabla L \( bold(v) \) parallel_2^2 gt.eq c \( L \( bold(v) \) - L^star.op \)$。凸的梯度占优函数同样可以以线性速率被最小化。

=== 动量与加速变体
<动量与加速变体>
我们以梯度下降作为一阶优化算法的简单例子开始。然而，基于对一阶预言机的访问以及所考虑函数类的知识，可以设计出不同的优化算法。例如，考虑二次凸函数 $bold(w) mapsto 1 / 2 bold(w)^top bold(A) bold(w) + bold(b)^top bold(w)$，当 $bold(A)$ 正定时，它们是光滑强凸函数的基本例子。在这种情形下，一种最优方法是#cite(<polyak1964some>, form: "prose")的重球法，它可以写为 $ bold(v)^(t + 1) & colon.eq nu bold(v)^t - gamma nabla L \( bold(w)^t \)\
bold(w)^(t + 1) & colon.eq bold(w)^t + bold(v)^(t + 1) . $ 重球法使用了一个额外的变量 $bold(v)^t$，它可以被解释为一个由负梯度驱动、朝极小值点收敛的小球的速度。直观地说，这一额外的速度避免了梯度下降可能出现的振荡，如#link(<optim:fig:grad_descent_mom>)[图 17.2]与#link(<optim:fig:grad_descent>)[图 17.1]的对比所示。当 $nu = 0$ 时，我们恢复通常的梯度下降。当 $nu > 0$ 时，速度累积成一种惯性动量，其中 $nu$ 被解释为小球的"质量"。在收敛率方面，可以证明重球法与梯度下降类似地以线性速率收敛， 但在 $nu \, gamma$ 的适当选择下，其速率为 $O \( exp \( - T sqrt(mu \/ beta) \) \)$。相比之下，通过为梯度下降选取最优步长，其收敛率为 $O \( exp \( - T mu \/ beta \) \)$，可以证明这更差，因为我们总有 $mu \/ beta lt.eq 1$。

超越二次函数的情形，#cite(<nesterov2018lectures>, form: "prose") 针对凸函数或强凸函数发展了梯度下降的加速变体。这些变体启发了下文将要介绍的随机情形下优化算法的设计。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/optim/fig/grad_descent_step_1_8_mom_0_2.pdf", width: 49%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 17.2* #h(0.4em) 带动量的梯度下降的轨迹。与不带动量的梯度下降相比，在相同步长下，#link(<optim:fig:grad_descent>)[图 17.1] 中先前观察到的振荡不再出现，且算法更快地收敛到极小值。]]
] <optim:fig:grad_descent_mom>

== 随机梯度下降
<optim:sec:sgd>
在机器学习中，我们通常关注最小化模型在数据分布 $rho$ 上的#strong[期望损失]： $ min_(bold(w) in cal(W)) med L \( bold(w) \) colon.eq bb(E)_(S tilde.op rho) [L \( bold(w) \; S \)] . $ 例如，$L$ 常被设为 $L \( bold(w) \; S \) colon.eq ell \( Y \, f \( X \, bold(w) \) \)$， 其中 $ell$ 是损失函数， $f$ 是一个神经网络， $S = \( X \, Y \)$ 是从 $rho$ 中采样的随机对，由输入 $X$ 和对应的目标 $Y$ 组成。 在这种设定下，由于数据分布 $rho$ 一般是未知的且可能是无限的，我们无法精确求出期望损失 $L \( bold(w) \)$ 或其梯度 $nabla L \( bold(w) \)$。

在实践中，我们通常得到的是由 $n$ 个数据对 $bold(s)_i = \( bold(x)_i \, bold(y)_i \)$ 组成的固定数据集。 这是期望损失设定的一个特例， 因为它可以被视为一个经验分布 $rho = rho_n$： $ L \( bold(w) \) = bb(E)_(S tilde.op rho_n) [L \( bold(w) \; S \)] = 1 / n sum_(i = 1)^n L \( bold(w) \; \( X_i \, Y_i \) \) . $ 此时 $L \( bold(w) \)$ 的梯度为 $ nabla L \( bold(w) \) colon.eq 1 / n sum_(i = 1)^n nabla L \( bold(w) \; \( bold(x)_i \, bold(y)_i \) \) . $ 在这种情况下，我们看到梯度下降所需的#strong[完整]梯度 $nabla L \( bold(w) \)$ 是各#strong[个体]梯度的平均。也就是说，计算 $nabla L \( bold(w) \)$ 的代价与训练点数 $n$ 成正比。当 $n$ 非常大，即样本量非常大时，这一计算代价可能令人望而却步。随机梯度可以规避这一问题。

=== 随机梯度
<随机梯度>
通常，即使我们不知道 $rho$，我们也可以从中采样，即我们可以获得样本 $S tilde.op rho$。 于是我们可以使用形如 $nabla L \( bold(w) \; S \)$ 的#strong[随机梯度]作为 $nabla L \( bold(w) \)$ 的随机估计。 这看起来像是一个粗糙的估计，但平均而言它是有效的近似，因为 $ bb(E)_(S tilde.op rho) [nabla L \( bold(w) \; S \)] = nabla L \( bold(w) \) . $ 我们称 $nabla L \( bold(w) \; S \)$ 是 $nabla L \( bold(w) \)$ 的#strong[无偏估计器]。 为了进一步改进近似，我们还可以考虑#strong[小批量]估计：采样 $m lt.double n$ 个数据点 $S_i colon.eq \( X_i \, Y_i \)$ 并使用 $1 / m sum_(i = 1)^m nabla L \( bold(w) \; S_i \)$， 其期望仍然等于 $nabla L \( bold(w) \)$， 同时通过对多个随机梯度取平均，可能降低近似误差。在计算上，其主要优势在于代价现在与 $m$ 而非 $n$ 成正比。

在最一般的情形下，可以考虑如下定义的随机一阶预言机。

#thmbox("定义", "17.1")[
#strong[随机一阶预言机]#h(0.5em) 期望目标函数 $L \( bold(w) \)$ 的#strong[随机一阶预言机]是 $nabla L \( bold(w) \)$ 的随机估计 $g \( bold(w) \; S \)$，其中 $S$ 按某个分布 $q$ 采样。 若 $ bb(E)_(S tilde.op q) [g \( bold(w) \; S \)] = nabla L \( bold(w) \) \, $ 则称该随机梯度是#strong[无偏估计器]。 随机梯度的#strong[方差]为 $ bb(E)_(S tilde.op q) [∥g \( bold(w) \; S \) - nabla L \( bold(w) \)∥_2^2] . $
]
当 $q = rho$ 时，我们得到随机梯度。 当 $q$ 是 $m$ 个按 $p$ 独立采样的样本的乘积分布时，我们得到小批量随机梯度。 一阶随机优化算法基于随机一阶预言机来近似求出期望目标函数的极小值。在这种设定下，算法的迭代点按定义是随机的。 因此，收敛速率需要用概率化的方式表述，例如考虑由预言机随机性带来的期望目标值。

=== 朴素 SGD
<朴素-sgd>
配备随机一阶预言机（例如（小批量）随机梯度）之后， 我们可以将#strong[随机梯度下降]定义为 $ bold(w)^(t + 1) = bold(w)^t - gamma g \( bold(w)^t \; S^t \) quad upright("其中") med S^t tilde.op q . $ 我们假设 $S^t$ 与 $bold(w)^t$ 独立。 与通常的梯度下降相比，随机设定的主要障碍是随机估计带来的额外噪声： 即它们的方差。

例如，考虑对 $beta$-光滑凸函数 $L \( bold(w) \; bold(s) \)$ 的期望应用带无偏预言机的随机梯度下降。为了利用迭代点的随机性，考虑在 $T$ 次迭代后输出前 $T$ 个迭代点的平均，即 $macron(bold(w))^T colon.eq 1 / T sum_(t = 1)^T bold(w)^t$。此外，假设随机一阶预言机的方差在 $L$ 的所有极小点 $bold(w)^star.op$ 处均以 $sigma^2$ 为界。记 $bb(E)_(S_0 \, dots.h \, S_(T - 1))$ 为与随机预言机相关的随机性，则当步长 $gamma lt.eq 1 \/ \( 4 beta \)$ 时~@lan2012optimal，我们有 $ bb(E)_(S_0 \, dots.h \, S_(T - 1)) \[ L \( macron(bold(w))^T \) \] - L^star.op lt.eq frac(1, gamma T) parallel bold(w)_0 - bold(w)^star.op parallel_2^2 + 2 gamma sigma^2 . $ 由此得到的收敛速率表明，随机梯度下降收敛到期望目标函数的极小值，但存在一个依赖于预言机方差与步长的常数项。可以通过使用小批量来减小方差：若单个随机梯度的方差为 $sigma_1^2$，则使用 $m$ 个梯度的小批量可将相应预言机的方差降为 $sigma_m^2 = sigma_1^2 \/ m$。为了减小这一额外项，也可以随迭代递减步长。 例如， 选择递减步长如 $gamma^t = t^(- 1 \/ 2)$，则收敛速率为 $O \( \( parallel bold(w)_0 - bold(w)^star.op parallel_2^2 + sigma^2 ln t \) \/ sqrt(t) \)$ 量级。 步长也可以选为常数 $gamma_0$，使其在前 $T_0$ 次迭代中降低平均目标值，然后按固定间隔乘以一个因子递减，如 $gamma_j = rho gamma_(j - 1)$（$rho in \( 0 \, 1 \)$），以处理 $T_j$ 到 $T_(j + 1)$ 之间的迭代。近年来，余弦衰减等替代性步长调度方案~@loshchilov2016sgdr 也变得流行起来。

关于随机优化的替代优化方案的文献仍在快速发展，新的启发式方法不断被提出。下面我们介绍两种流行的技术。

=== 动量变体
<动量变体>
在确定性情形下发展的加速优化算法可以推广到随机情形。例如，重球法可以改造成随机情形，从而得到带#strong[动量]的随机梯度下降~@sutskever2013importance，其通常实现为 $ bold(v)^(t + 1) & colon.eq nu bold(v)^t + bold(g) \( bold(w)^t \; S^t \)\
bold(w)^(t + 1) & colon.eq bold(w)^t - gamma bold(v)^(t + 1) . $ 如前所述，动量法可以被修改以处理非二次的光滑强凸函数。这在确定性情形下导出了 Nesterov 加速法。该方法已被推广到随机情形，即所谓的#strong[Nesterov 动量]~@sutskever2013importance $ bold(v)^(t + 1) & colon.eq nu bold(v)^t + bold(g) \( bold(w)^t - gamma nu bold(v)^t \; S^t \)\
bold(w)^(t + 1) & colon.eq bold(w)^t - gamma bold(v)^(t + 1) . $

=== 自适应变体
<自适应变体>
在任何类似梯度下降的算法中，步长的选取对良好性能至关重要。虽然当函数光滑时可以使用常数步长，但我们可能事先并不知道目标函数的光滑性常数，这意味着可能需要额外的步骤来恰当地选取步长。在确定性情形下，可以使用诸如 Armijo 或 Wolfe 规则~@wright1999numerical 之类的线搜索来检验所选步长是否在每次迭代中使目标函数充分下降。这类规则已被推广到随机情形~@vaswani2019painless。

降低算法对步长敏感性的另一种方式，是先估计梯度的一阶矩和二阶矩，并将后者作为一种预条件手段来平滑迭代点的轨迹。这催生了流行的 #strong[Adam] 优化器~@kingma2014adam。其形式为 $ bold(m)^(t + 1) & colon.eq nu_1 bold(m)^t + \( 1 - nu_1 \) bold(g)^t\
bold(v)^(t + 1) & colon.eq nu_2 bold(v)^t + \( 1 - nu_2 \) \( bold(g)^t \)^2\
hat(bold(m))^t & colon.eq bold(m)^t \/ \( 1 - nu_1^t \)\
hat(bold(v))^t & colon.eq bold(v)^t \/ \( 1 - nu_2^t \)\
bold(w)^(t + 1) & colon.eq bold(w)^t - gamma med hat(bold(m))^(t + 1) \/ (sqrt(hat(bold(v))^(t + 1)) + epsilon) \, $ 其中 $bold(g)^t colon.eq bold(g) \( bold(w)^t \; S^t \)$， $\( bold(g)^t \)^2$ 表示 $bold(g)^t$ 的逐元素平方，而 $nu_1 \, nu_2 \, gamma \, epsilon$ 是该算法的超参数。 存在众多变体，例如在迭代过程中改变上述步长 $gamma$。

== 投影梯度下降
<optim:sec:proj_grad>
通常，我们希望求解带有变量#strong[约束]的最小化问题，其形式为

#eqblock("(17.3)", $ min_(bold(w) in cal(C)) L \( bold(w) \) \, $) <optim:eq:constrained_pb>

其中 $cal(C) subset.eq cal(W) = bb(R)^P$ 是一个约束集合。 我们称 #link(<optim:eq:constrained_pb>)[式 (17.3)] 的近似解 $hat(bold(w))$ 是#strong[可行的]，如果 $hat(bold(w)) in cal(C)$。 自然地，约束情形下算法的设计现在不仅依赖于关于 $L$ 的信息，还依赖于关于 $cal(C)$ 的信息。

与 $L$ 类似，关于 $cal(C)$ 可以考虑不同的#strong[预言机]。最常用的预言机之一是#strong[欧几里得投影]

#thmbox("定义", "17.2")[
#strong[欧几里得投影]#h(0.5em) 到集合 $cal(C)$ 的欧几里得投影定义为 $ upright(p r o j)_(cal(C)) \( bold(w) \) colon.eq "arg min"_(bold(v) in cal(C)) parallel bold(w) - bold(v) parallel_2^2 . $
] <optim:def:projection>
当 $cal(C)$ 是凸集时，该投影是良定义的，可用于投影梯度下降中，我们在下面简要回顾。通常，到某个特定集合 $cal(C)$ 的投影需要专门的算法来计算。

其他可能的预言机包括弗兰克-沃尔夫算法中使用的#strong[线性最大化预言机]（LMO），以及镜像下降算法中使用的#strong[Bregman 投影预言机]。算法的选择可以由关于 $cal(C)$ 的哪种预言机可用而定。

=== 变分视角
<变分视角-1>
投影梯度下降是基于欧几里得投影预言机的梯度下降的自然推广。其迭代为 $ bold(w)^(t + 1) colon.eq upright(p r o j)_(cal(C)) \( bold(w)^t - gamma nabla L \( bold(w)^t \) \) . $ 在每次迭代中，我们尝试沿负梯度方向移动以降低目标函数，同时借助投影步骤确保下一个迭代点仍然可行。

与 #link(<optim:eq:gd_variational>)[式 (17.2)] 中梯度下降的变分视角类似，投影梯度下降的更新等价于 $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(C)) L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + frac(1, 2 gamma) parallel bold(w) - bold(w)^t parallel_2^2 . $ 这表明投影梯度下降最小化的是"保持接近 $bold(w)^t$"与"最小化 $L$ 在 $bold(w)^t$ 附近的线性化"之间的折中，同时保持在 $cal(C)$ 内。

就收敛速率而言， 它们与梯度下降相同~@nesterov2018lectures。 例如，投影梯度下降作用于光滑凸函数时仍以 $R \( T \) = O \( 1 \/ T \)$ 的速率收敛。

原始的投影梯度下降有许多扩展。与梯度下降类似，步长可以使用线搜索技术自动调整，并且存在加速变体。若将 $nabla L \( bold(w) \)$ 替换为随机梯度 $nabla L \( bold(w) \; S \)$，我们便得到随机投影梯度下降。

=== 最优性条件
<最优性条件>
在无约束情形下，极小点必然具有零梯度。而在约束情形下，可能不存在任何梯度为零的可行参数。此时，一个点的最优性由如下事实刻画：沿该点处的梯度方向移动无法找到更好的解，同时保持在约束内。形式化地，这意味着对任意 $gamma > 0$，$L$ 在 $cal(C)$ 上的极小点 $bold(w)^star.op$ 满足 $ bold(w)^star.op = upright(p r o j)_(cal(C)) \( bold(w)^star.op - gamma nabla L \( bold(w)^star.op \) \) . $ 可以证明，该条件等价~@nesterov2018lectures 于 $ chevron.l nabla L \( bold(w)^star.op \) \, bold(w) - bold(w)^star.op chevron.r gt.eq 0 quad forall bold(w) in cal(C) . $

=== 常用投影
<常用投影>
我们现在简要回顾几个有用的欧几里得投影。

- 若 $cal(C) = bb(R)^P$，显然有 $ upright(p r o j)_(cal(C)) \( bold(w) \) = bold(w) . $ 因此，在无约束情形下，投影梯度下降确实退化为梯度下降。

- 若 $cal(C) = \[ a \, b \]^P$（盒约束），则有 $ upright(p r o j)_(cal(C)) \( bold(w) \) = upright(c l i p) \( bold(w) \, a \, b \) colon.eq min { max { bold(w) \, a } \, b } . $ 其中 $min$ 和 $max$ 按坐标逐个应用。

- 作为上述情形的特例，若 $cal(C) = bb(R)_(+)^P$（非负卦限）， $ upright(p r o j)_(cal(C)) \( bold(w) \) = max { bold(w) \, 0 } \, $ 这也被称为非负部分或 ReLU。

- 若 $cal(C) = triangle.stroked.t^P$（单位概率单纯形）， $ upright(p r o j)_(cal(C)) \( bold(w) \) = max { bold(w) - tau "𝟏" \, 0 } \, $ 其中 $tau in bb(R)$ 是保证 $upright(p r o j)_(cal(C)) \( bold(w) \)$ 归一化为 $1$ 的常数。 已知 $tau$ 可以通过排序在 $O \( P log P \)$ 时间内求得。 利用类似中位数查找的算法，可以将其改进到 $O \( P \)$。

== 近端梯度法
<optim:sec:prox_grad>
约束情形（$cal(C)$ 为凸集）可以通过将我们的分析扩展到取无穷值的函数， 重新表述为无约束优化。令集合 $cal(C)$ 的指示函数为 $ iota_(cal(C)) \( bold(w) \) colon.eq cases(delim: "{", 0 & upright("若 ") bold(w) in cal(C), + oo & upright("否则")) . $ 显然，#link(<optim:eq:constrained_pb>)[式 (17.3)] 中的约束问题此时可以改写为 $ min_(bold(w) in cal(W)) L \( bold(w) \) + iota_(cal(C)) \( bold(w) \) . $ 这表明约束优化是如下形式的#strong[复合目标]的特例： $ min_(bold(w) in cal(W)) L \( bold(w) \) + Omega \( bold(w) \) \, $ 其中 $Omega$ 是凸但可能不可微的函数。我们假设可以访问与 $Omega$ 相关联的一个预言机，称为#strong[近端算子]。

#thmbox("定义", "17.3")[
#strong[近端算子]#h(0.5em) 与 $Omega : cal(W) arrow.r bb(R)$ 相关联的近端算子为 $ upright(p r o x)_Omega \( bold(w) \) colon.eq "arg min"_(bold(v) in cal(W)) 1 / 2 parallel bold(w) - bold(v) parallel_2^2 + Omega \( bold(v) \) . $
] <optim:def:prox>
由此得到近端梯度法，下面进行回顾。

=== 变分视角
<变分视角-2>
采用该方法时，更新式为 $ bold(w)^(t + 1) = upright(p r o x)_(gamma Omega) \( bold(w)^t - gamma nabla L \( bold(w)^t \) \) . $ 这一更新同样具有直观的变分视角，即 $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(W)) L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + frac(1, 2 gamma) parallel bold(w) - bold(w)^t parallel_2^2 + Omega \( bold(w) \) . $ 也就是说，我们在 $bold(w)^t$ 附近对 $L$ 进行线性化，但保持 $Omega$ 原样不变。

近端梯度法被广泛用于目标函数包含诱导稀疏性的正则项 $Omega$ 的情形。例如，对于 LASSO~@tibshirani1996regression， 其目标是从观测 $bold(X) = \( bold(x)_1 \, dots.h \, bold(x)_n \)^top in bb(R)^(N times P)$ 预测目标 $bold(y) = \( y_1 \, dots.h \, y_n \)^top in bb(R)^N$， 我们取 $L \( bold(w) \) = 1 / 2 parallel bold(X) bold(w) - bold(y) parallel_2^2$ 以及 $Omega \( bold(w) \) = lambda parallel bold(w) parallel_1$，其中 $lambda > 0$ 控制 正则化强度。此时，$upright(p r o x)_Omega$ 就是所谓的软阈值算子（见下文）。

近端梯度法的收敛性保证与梯度下降相同， 例如对光滑凸函数具有 $O \( 1 \/ T \)$ 的速率。

=== 最优性条件
<最优性条件-1>
该问题的最优解由如下#strong[不动点]方程刻画： $ bold(w)^star.op = upright(p r o x)_(gamma Omega) \( bold(w)^star.op - gamma nabla L \( bold(w)^star.op \) \) \, $ 对所有 $gamma > 0$ 成立~@nesterov2018lectures。换言之，近端 梯度法（包括梯度下降和投影梯度下降作为特例）可以看作不动点迭代格式。 这一视角启发我们使用不动点文献中的加速方法， 例如 Anderson 加速~@pollock2021anderson。它对于设计 #link(<chap:auto_diff>)[第 8 章] 中介绍的隐式微分方案也很有用。

=== 常用近端算子
<常用近端算子>
我们现在简要回顾几个有用的近端算子。

- 若 $Omega \( bold(w) \) = 0$，则有 $ upright(p r o x)_(gamma Omega) \( bold(w) \) = bold(w) . $ 因此，采用该近端算子时，近端梯度法退化为梯度下降。

- 若 $Omega \( bold(w) \) = iota_(cal(C)) \( bold(w) \)$，则有 $ upright(p r o x)_(gamma Omega) \( bold(w) \) = upright(p r o j)_(cal(C)) \( bold(w) \) . $ 因此，采用该近端算子时，近端梯度法退化为投影梯度下降。

- 若 $Omega \( bold(w) \) = lambda parallel bold(w) parallel_1$，则有 $ upright(p r o x)_(gamma Omega) \( bold(w) \) = \( upright(s i g n) \( bold(w) \) dot.op max \( \| bold(w) \| - gamma lambda \, 0 \) \) \, $ 其中各运算按坐标逐个应用。这就是所谓的软阈值算子。

- 若 $Omega \( bold(w) \) = lambda sum_(g in G) parallel bold(w)_g parallel_2$，其中 $G$ 是 $\[ P \]$ 的一个划分，$bold(w)_g$ 表示限制在 $g$ 上的子向量， 则有 $ [upright(p r o x)_(gamma Omega) \( bold(w) \)]_g = max \( 1 - lambda dot.op gamma \/ parallel bold(w)_g parallel_2 \, 0 \) bold(w)_g \, $ 它被用于组套索（group lasso）@yuan_2006， 可用于鼓励组稀疏性。

关于更多近端算子的综述，例如可参见 @bach_2012@parikh_2014。

== 小结
<小结>
- 从变分视角来看，梯度下降是对目标函数进行线性化 并使用二次正则项所得到的算法。

- 投影梯度下降是在存在额外约束时所得到的算法 （由于二次正则项，欧几里得投影自然地出现）。

- 当目标是可微函数与不可微函数之和时，近端梯度是对可微函数进行线性化 而保持不可微函数原样不变所得到的算法。

- 我们还回顾了各种基于随机梯度的算法， 包括朴素 SGD、带动量的 SGD 以及 Adam。
