#import "../template.typ": *

= 第 1 章　非线性声学的历史：1750 年代–1930 年代

#align(center)[#text(size: 9.5pt, fill: luma(90))[David T. Blackstock] ]

== 1.1 引言

尽管一本关于非线性声学的书未必要从这门学科的历史讲起，但实际的发现与进展的时间顺序本身就提供了一个合乎逻辑的学习路径。此外，亲眼看到困难、错误与胜利是如何真实地展开的，能带来一种否则难以传达的动力与领悟。

线性声学已经从可追溯到古代的实验与理论中发展出了极为详尽的理解。我们对小信号声波的性质了如指掌：传播、在界面上的反射与透射、驻波场、折射、衍射、吸收与频散等等。相比之下，我们对非线性声学的理解则极为有限。

尽管非线性声学在过去 40 年里得到了巨大的发展，但这一领域本身却非常古老。流体中有限振幅声波的波动方程几乎与小信号波动方程同时建立。然而在最初的 200 年里，进展十分缓慢。原因有二。其一，由于普通的线性声学在解释大多数声学现象方面表现出色，直到最近，理解有限振幅波的需求并不迫切。其二，描述有限振幅声波所需的非线性数学一直是一把极难撬开的锁。

本章讲述的是那些开锁的先驱者，从开创这一切的 Euler，到站在现代时代门槛上的 Fay 与 Fubini。他们几乎全部的努力都用于揭示气体中有限振幅平面波传播的奥秘。本书后续几章将描述关于传播的后续工作，把我们的知识扩展到更复杂的几何结构、气体以外的介质以及现代应用。现代时代也有自己的开锁人。得益于 Burgers、Hopf、Cole 和 Lighthill 的工作，耗散流体中有限振幅传播这一曾经极其困难的问题不再是谜团。而多亏了 Westervelt、Khokhlov 和 Zabolotskaya，衍射之门如今已经打开。

== 1.2 1759–1860：经典时代

有限振幅声波的理论描述起源于 Euler 对以其名字命名的方程组的表述（Euler, 1755），

#eqn("1.1")[$ (D rho)/(D t) + rho nabla dot bold(u) = 0 $]

#eqn("1.2")[$ rho (D bold(u))/(D t) + nabla P = bold(F) $]

其中 $rho$ 是密度，$bold(u)$ 是质点速度，$P$ 是（总）压强，$bold(F)$ 是单位体积上的外部体力，$t$ 是时间。物质导数 $D/D t$ 表示组合 $partial/partial t + bold(u) dot nabla$。（若要得到波动方程，还必须为 Euler 方程补充一个压强—密度关系，详见下文。）这个时代大约在一个世纪后以 Earnshaw（1860）和 Riemann（1860）的优美结果而告终。这一时期的工作范围仅限于无损耗气体中的平面波。此外，除了显著的例外 Riemann 之外，研究者们只关注行波。尽管如此，这个时代仍意义重大：它给出了有限振幅连续扰动的基本传播定律。

=== 1.2.1 预备知识：气体定律与声速

某些气体定律及其所蕴含的声速在我们的故事中占有重要地位。Boyle 定律

#eqn("1.3")[$ P/P_0 = rho/rho_0 $]

其中 $P_0$ 和 $rho_0$ 分别是环境压强和环境密度，在 Newton（十七世纪）和 Euler（十八世纪）的时代已广为人知。将其用于声传播可得到如下声速公式：

#eqn("1.4")[$ b = sqrt(P_0/rho_0) $]

我们现在知道这是等温气体的声速；符号 $b$ 表示它与 Boyle 定律的联系。常规符号 $c$ 保留给等熵流体中的声速，定义为

#eqn("1.5")[$ c^2 = (partial P/partial rho)_s $]

其中 $s$ 是单位质量的熵。于是，对于所谓的绝热气体

#eqn("1.6")[$ P/P_0 = (rho/rho_0)^gamma $]

其中 $gamma$ 是比热比，声速为

#eqn("1.7")[$ c = sqrt(gamma P/rho), quad c_0 = sqrt(gamma P_0/rho_0) $]

第一式适用于任意振幅的波；第二式仅限于小信号。注意，对于等温气体无需作此区分；无论波的强弱如何，式（1.4）都给出声速。

对空气中波速的首次计算由 Newton（1686）完成，他得到了式（1.4）。#footnote[Newton 常被错误地批评使用了 Boyle 定律，从而假设声传播是等温的而非绝热的。首先，Newton 并未援引 Boyle 定律；他显然没有意识到自己的预测与 Boyle 定律之间的联系（Truesdell, 1956）。更重要的是，等温与绝热热力学压强的概念直到 Newton 时代很久之后才被建立起来（Hunt, 1978）。] Newton 的预测比测量值低约 16%，这一偏差在一个多世纪里一直是物理学的谜团之一。事实上，研究有限振幅波的动机之一就是怀疑这一偏差可能源于小信号假设。测得的声速是否也许可以用有限振幅效应来解释？

声速测量值的正确解释最终在一个多世纪之后才给出。Laplace（1816）论证了声传播时热量并不流动，相反，局部温度随空气的压缩与膨胀而变化。这使得“空气的弹性”大于 Newton 所假设的值。因此，Newton 的公式应当乘以 $sqrt(gamma)$ 加以修正。Laplace 由此得到了式（1.7）的第二种形式。尽管 Laplace 的公式如今已被普遍接受（并被解释为绝热声速），但古老的谜团并不轻易消散。十九世纪上半叶的一些研究者否定了 Laplace 的论证，继续寄望于有限振幅波来解释这一偏差。

在此引入最后一项预备内容。对于任意的（等熵）压强—密度关系，用如下定义的量 $lambda$ 来表示流体的热力学状态是方便的：#footnote[在本章中，$lambda$ 不表示波长。]

#eqn("1.8")[$ lambda = integral_(rho_0)^rho (c/rho) dif rho $]

两个特殊情形如下：

- 等温气体：#eqn("1.9")[$ lambda = b ln(rho/rho_0) $]
- 绝热气体：#eqn("1.10")[$ lambda = 2/(gamma - 1)(c - c_0) $]

若将 $lambda$ 代入欧拉方程的平面波形式并忽略体积力，则得到如下对称的方程组：

- 连续性方程：#eqn("1.11")[$ (partial lambda)/(partial t) + u (partial lambda)/(partial x) + c (partial u)/(partial x) = 0 $]
- 动量方程：#eqn("1.12")[$ (partial u)/(partial t) + u (partial u)/(partial x) + c (partial lambda)/(partial x) = 0 $]

这种形式的方程由 Riemann（1860）引入，在 Earnshaw（1860）的文章中也可以找到类似的方法，尽管所用记号大不相同。

=== 1.2.2 从欧拉到泊松

如前所述，我们的故事从欧拉开始。欧拉（1759）除了奠定经典流体力学的基础并对线性声学做出诸多贡献之外，还曾短暂涉足有限振幅波的方程。他采用物质坐标 $a, t$（今天通常称为“拉格朗日”坐标），从基本原理出发导出了如下空气中平面波的方程：

#eqn("1.13")[$ b^2 (partial^2 xi)/(partial a^2) - (1 + (partial xi)/(partial a))^2 (partial^2 xi)/(partial t^2) = 0 $]

其中 $xi$ 为质点位移，$a$ 为质点静止位置。系数 $b^2$ 表明空气具有玻意耳定律的性质。#footnote[欧拉对 $partial^2 xi / partial a^2$ 的系数所用的记号是 $2 G h$，其中 $G$ 是一个质量在 1 s 内下落的距离（因此他的 $2G$ 就是重力加速度 $g$），$h = P_0/rho_0 g$ 是均匀大气的高度，而 $P_0$ 和 $rho_0$ 分别是海平面处的压强和密度值。式（1.13）可如下导出：在物质坐标中，连续性方程为 $rho_0 = rho (1 + partial xi/partial a)$，动量方程为 $rho_0 partial^2 xi/partial t^2 + partial P/partial a = 0$，或者对玻意耳定律气体为 $rho_0 partial^2 xi/partial t^2 + b^2 partial rho/partial a = 0$。在连续性方程与动量方程之间消去 $rho$ 即得式（1.13）。]在他 1759 年的推导中，欧拉出现了一个笔误，把 $1 + (partial xi/partial a)^2$ 写成了本应为 $(1 + partial xi/partial a)^2$ 的形式（Truesdell, 1954）。欧拉于 1765 年发表了正确的方程（Euler, 1765），形式略更一般（允许非均匀环境密度 $rho_0$），并在一年后给出了空间坐标中的相应版本（Euler, 1766）。

虽然超出了时间顺序，这里仍给出适用于绝热气体的式（1.13）的版本以供参考：

#eqn("1.14")[$ c_0^2 (partial^2 xi)/(partial a^2) - (1 + (partial xi)/(partial a))^((gamma+1)) (partial^2 xi)/(partial t^2) = 0 $]

该方程由 Earnshaw（1860）得到，但 Truesdell（1956）指出，Brandes（1805）也已知道该方程的形式。

欧拉除了试探性地提出：若考虑非线性项，则预言的传播速度将高于牛顿值 $b$，即更接近实验测得的速度之外，没有再对这一精确波动方程做进一步的工作。这种论证在之后近一百年间被一再提出，作为解决声速难题的手段。

Lagrange（1760–1761）在重新推导出另一个不正确的方程之后［式（1.13）中把 $(1 + partial xi/partial a)^2$ 写成了 $1 + partial xi/partial a$］，仍然得到了一个有效到二阶的非常有趣的解：$xi = psi(a - b t) + 1/4 b t [psi'(a - b t)]^2$，其中 $psi$ 为任意函数，$psi'$ 为其导数。Lagrange 巧妙地看出，这是下式的两项展开：

#eqn("1.15")[$ xi = psi(a - (b + 1/4 u) t) $]

其中 $u$ 为质点速度。Lagrange 正确地把因子 $b + 1/4 u$ 解释为传播速度。然而，在领悟到这一重要成果之后，他立即将其抛弃，因为“新公式将破坏声速的均匀性，并使声速在某种程度上依赖于原始扰动的性质，这与所有实验相矛盾”。他得出结论：“无限小扰动的假设是声传播理论中唯一可接受的假设。”#footnote[如果 Lagrange 一开始就使用正确的方程，即式（1.13），并且他把解用 $u$ 而不是 $xi$ 表示，那么他将得到 $u = g[a - (b + u) t]$，这与泊松的正确结果，即式（1.17），非常相似。然而这两个表达式并不完全相同，因为 Lagrange 使用的是物质坐标，而泊松使用的是空间坐标。物质坐标下的精确结果为 $u = g[a - b (rho/rho_0) t]$（Blackstock, 1962）。另一方面，在 Lagrange 方法的精度范围内，该精确结果约化为 $u = g[a - (b + u) t]$。]

泊松（1808）极为重要的贡献是找到了有限振幅行波的精确解。他假设玻意耳定律成立，并使用空间坐标 $x, t$（今天通常称为“欧拉”坐标）。虽然泊松使用的是速度势 $phi$，其定义为 $u = partial phi/partial x$，这里仍以质点速度的形式来介绍他的工作。此情形下的波动方程为（见 Euler, 1766）#footnote[为得到式（1.16），从式（1.11）和（1.12）出发，注意对玻意耳定律气体有 $c = b$，然后在两方程之间消去 $lambda$。]

#eqn("1.16")[$ b^2 (partial^2 u)/(partial x^2) - (partial^2 u)/(partial t^2) = partial/(partial x)((partial u^2)/(partial t) + u^2 (partial u)/(partial x)) $]

泊松的精确解——即 Lagrange 所抛弃的那个略有错误的形式——为

#eqn("1.17")[$ u = g[x - (u + b) t] $]

其中 $g$ 为任意函数。该解对出射波（沿 $x$ 增大方向传播的波）成立。泊松认为必须将此方程与辅助关系

#eqn("1.18")[$ (partial u)/(partial t) + b (partial u)/(partial x) + u (partial u)/(partial x) = 0 $]

耦合起来才能完成求解。今天我们把式（1.18）视为对出射扰动成立的约化波动方程。泊松还求出了入射波（沿 $x$ 减小方向传播的波）的解：$u = G[x - (u - b) t]$。

具有讽刺意味的是，泊松未能理解他的解所蕴含的深远意义。他把注意力集中于一个以零质点速度开始和结束的脉冲。由于传播显然不会改变脉冲的长度，他得出结论：所有“声音，无论强弱，都以相同的速度传播”。

实际上，应当把泊松的解解释为给出了如下平面行波传播定律的一种特殊形式，我们称之为第一定律：

#eqn("1.19")[$ (dif x / dif t)|_u = u plus.minus b $]

其中 + 号对应出射波，- 号对应入射波。#footnote[以下当出现多重符号时，上面的符号对应出射波。]因此，虽然泊松脉冲的起点和终点确实以小信号速度 $b$ 传播，但在脉冲内部传播速度是变化的。#footnote[因此，“声速”这一名称只对小信号才合适。对于有限振幅波，声速与传播速度并不相同。]

及其深远影响直到 40 多年后才被认识到（Stokes, 1848）。

为便于后文引用，这里以适用于任意无耗流体的更一般形式重述第一定律（Earnshaw, 1860）：

#eqn("1.20")[$ .(dif x)/(dif t)|_u = u plus.minus c, $]

其中 $c$ 由式（1.5）定义。

=== 1.2.3 无耗理论的巅峰

尽管 19 世纪的声学总体上属于欧洲科学家，但在世纪中叶，一位名叫 Eli W. Blake（1848）的美国人发表了一篇论文，其中包含一条关于有限振幅声波的重要定律。Blake 是另一位仍未被拉普拉斯声速计算说服的人，他推断脉冲的传播速度取决于脉冲的强度。当脉冲经过一群粒子时，它会或多或少地按照其振幅压缩这些粒子。粒子被压缩得越多，脉冲在给定时间内越过的粒子就越多。因此，传播速度取决于密度 $rho$。用我们的记号，Blake 的公式为 $dif a/(dif t)|_u = b(rho/rho_0)$。量 $dif a/(dif t)|_u$ 是物质坐标中的传播速度，即单位时间内越过的粒子数。实际上，这正是等温气体第一定律（式（1.19），外行波）在物质坐标下的正确形式。对 Blake 而言，其结果的意义在于有机会使声速的理论值与测量值相符。人们只需假设一个足够大的 $rho$ 值。反之，与较小的 $rho$ 值相联系的扰动是人耳听不见的。按现代计算，这意味着听阈在 180 dB（相对于 20 $mu$Pa）附近！Blake 的工作未受重视，几乎无人注意（Helmholtz, 1852）。

Poisson 给出了确定性但尚未被诠释的解之后漫长的沉寂期，于 1848 年随着一阵研究活动的爆发而终结。在与 Airy 关于平面声波是否存在的争论中，Challis（1848）引用了 Poisson 对初始为正弦形状的平面波的精确解 $u = u_0 sin k[x - (b + u)t]$，其中 $k = omega/b$ 是波数，$omega$ 是角频率，$u_0$ 是振幅。他证明，在时刻 $t = pi/(2 k u_0)$，预测波峰与一个零点位于空间中同一位置。用 Challis 的话说，“无速度的点同时也是最大速度的点。这显然是荒谬的。”他得出结论：“因此平面波被证明在物理上是不可能的。”

这为 Stokes（1848）的一项非凡贡献搭建了舞台，他立即抓住了 Challis 指出的“非常值得注意的困难”。他首次对 Poisson 解所蕴含的波形畸变给出了清晰的描述。波形上 $u$ 为正的点比 $u$ 为负的点传播得更快。Stokes 的草图（转载于图 1.1）展示了这种畸变。它们是如今教科书中常见的“波形变陡”的最早图示。

#fig("1.1")[最早展示由传播速度对质点速度的依赖所引起的波形畸变的草图（Stokes, 1848）。上迹线为原始波形；下迹线为经过一段时间后的波形。]

对 Poisson 解所蕴含的畸变的认识开辟了全新的视野。首先，Stokes 计算了连续波形成竖直斜率所需的最短时间 $overline(t)$。#footnote[对于 Challis 所考虑的周期波，Stokes 发现 $overline(t) = 1/(k u_0)$，这是紧随零点之后的一个点追上该零点所需的时间。Challis 所取的时间 $t = pi/(2 k u_0)$ 是其后的波峰追上零点所需的时间。]此后，波动在性质上将不得不有所不同。他以极为克制的措辞沉思道：

#bquote[当然，在[斜率]变为无穷大的时刻之后，某种运动总会继续进行，我们或许想知道……那种运动的性质。]

激波的概念首次出现，Stokes 称之为“间断面”。他推导了两个必须跨越间断成立的守恒定律——质量守恒和动量守恒。后来这些被称为三个 Rankine–Hugoniot 激波关系中的两个[见式（1.34）和（1.35）]，但 Stokes 作为最早推导它们的人并未获得应有的声誉。他的分析缺乏热力学的必要工具，而热力学在当时尚未充分发展。特别是，他没有意识到激波传播伴随着能量耗散，且膨胀激波是不可能的（Rayleigh, 1910）。#footnote[这个错误显然沉重地压在 Stokes 心头。在他的文集（Stokes, 1883）所收录的 1848 年论文版本中，Stokes 删去了文章的后半部分，代之以一段解释其错误的文字。然而从现代视角看，Stokes 没有什么可羞愧的。他的 1848 年论文不仅是非线性声学发展中的一个转折点，而且其中包含的观察领先其时代多达一个世纪。]即便如此，Stokes 的评论仍具有先见之明。他得出结论，激波的形成破坏了波动的行波性质：“显然，必定会发生某种类似反射的现象。”他还看到，黏性会限制激波的形成，阻止真正的间断形成，或者“在运动出现瞬间间断时使其重新变为连续”。

Stokes 的论文引发了一场争论的洪流；在随后的十二个月里，Challis、Stokes 和 Airy 共发表了十二篇论文。其中意义最大的大概是 Airy（1849）的一篇，他通过类比论证

水波中类似涌潮的现象必然是声波累积畸变的结果。他斥责了 Challis，指出“‘空气中的平面波是不可能的’这一说法，与‘塞文河的潮汐是不可能的’这一说法完全处于同一立足点。”利用逐次近似，Airy 还发现，当波动由正弦振动的源产生时，会产生一个随距离增长的二次谐波分量。事实上，他的表达式换算成压力后，给出了如今人们熟知的结果：二次谐波的相对压力幅值随距离、源频率和源幅值线性增长。

然而，Airy 论文最重要的部分，也许是关于精确微分方程的一个新的部分解。Airy 将这一关系的首次发现归功于 De Morgan。对于等温气体中的声波，该关系对出射波为

#eqn("1.21")[$ u = b ln(rho/rho_0) $]

更一般的形式，对任意（等熵）流体均成立，由 Earnshaw（1860）以及独立地由 Riemann（1860）得到：

#eqn("1.22")[$ lambda = plus.minus u $]

我们将式（1.22）称为平面行波第二定律。对于等温气体[$lambda$ 由式（1.9）给出]，式（1.22）退化为 Airy 的结果，即式（1.21）。对于绝热气体[$lambda$ 由式（1.10）给出]，则得到

#eqn("1.23")[$ c = c_0 plus.minus 1/2 (gamma - 1) u $]

描述这一定律最简单的方式，或许是说它是特性阻抗关系的一种先导形式。例如，在绝热气体的情形下，将式（1.6）、（1.7）和（1.22）结合起来可得

#eqn("1.24")[$ P/P_0 = (1 + 1/2 (gamma - 1) u/c_0)^(2 gamma/(gamma - 1)) $]

这就是精确的压力—质点速度关系。它表明，一般而言，特性阻抗（定义为出射波的 $p/u$，其中 $p = P - P_0$ 为声压）沿波在各个点上是变化的。只有当幅值低到使式（1.24）的一阶展开足够精确时，特性阻抗才等于常数 $rho_0 c_0$。

Earnshaw 的工作（1860）代表了那个时代行波研究的最高水准，堪称一篇恰当的告别之作。在用一种新方法重新导出这两条定律之后，Earnshaw 将它们应用于如今已成为经典的问题——无损管中活塞任意运动所产生的波动。他的处理是详尽无遗的。他首先考虑了服从玻意耳定律（这是此前研究者最常用的状态方程）的气体中的波，继而转向绝热气体的情形，最后将他的分析推广到任意的压力—密度关系 $P = P(rho)$。这里我们给出他对绝热气体活塞问题的解。设活塞初始位于 $x = 0$，其位移为 $X(t)$，速度为 $U(t) = d X / d t$，则解为

#eqn("1.25")[$ u = U(phi), quad t > plus.minus x/c_0 $]

#eqn("1.26")[$ phi = t - (x + X(phi))/(beta U(phi) plus.minus c_0) $]

其中 $beta = 1/2 (gamma + 1)$，如今称为非线性系数[见式（3.16）—（3.18）]。这里假定活塞从静止开始运动，且气体初始处于静止状态。Earnshaw 解中的参数 $phi$ 表示波形上某一给定点——例如波峰、波谷或过零点——离开活塞的时刻。求出质点速度后，再用式（1.24）得到压力。

由式（1.26），或由式（1.20）和（1.23），可以看出，对于绝热气体，传播速度为

#eqn("1.27")[$ (d x / d t)|_u = beta u plus.minus c_0 $]

对于这种情形，取代式（1.18）的约化波动方程为

#eqn("1.28")[$ (partial u)/(partial t) plus.minus c_0 (partial u)/(partial x) + beta u (partial u)/(partial x) = 0 $]

其“Poisson”解，对出射波而言，为

#eqn("1.29")[$ u = g[x - (beta u + c_0) t] $]

尽管 Poisson 解与 Earnshaw 解看起来截然不同，它们实际上是等价的。注意，式（1.29）适用于初值问题，其中 $g(x)$ 表示 $t = 0$ 时刻空间中各处的质点速度。而 Earnshaw 求解的是源问题，其中活塞的速度在活塞面上对所有时间都是给定的。为了把 Poisson 解改造成适用于活塞问题的形式，考虑其等价形式

#eqn("1.30")[$ u = f(t - x/(beta u + c_0)) $]

现在令 $phi$ 表示 $f$ 的宗量，即 $u = f(phi)$，其中 $phi = t - x/(beta u + c_0)$。在这种形式下，Poisson 解与 Earnshaw 解非常相似。唯一的区别在于，$f$ 表示原点 $x = 0$ 处的源速度，而在 Earnshaw 解中 $U(t)$ 表示运动点 $X(t)$ 处的速度。只要给定相同的源条件，两个解便可重合，如 4.2.1 节所示。

从物理上讲，传播速度为什么会偏离 $c_0$？Earnshaw 是第一个尝试给出解释的人。对于服从玻意耳定律的气体，超出的速度

$(d x/d t|_u  -  b)$ 就是 u。Earnshaw 认为对流正是解释所在。用他的话说，“我们可以把速度 u 看作介质中该部分的风速……并把速度 [b] 叠加在这股风之上。”然而他指出，对于绝热气体，这个简单的解释并不充分。在这种情况下，超出的传播速度为 $beta u = 1/2 (gamma + 1) u$（见式（1.20）和（1.23），外行波），他认为这一结果“使得[风叠加]的性质在此不适用”。实际上，超出速度可以表示为两项之和，$beta u = u + 1/2 (gamma - 1) u$，这表明风仍然在起作用；第二项来自压强–密度关系的非线性。#footnote[要理解为什么畸变的第二个原因是 P–$rho$ 关系的非线性，请注意：若 P–$rho$ 关系是线性的，例如玻意耳定律，或 $gamma = 1$ 的绝热气体，第二项就会消失。] 在这方面，常用的说法“介质的非线性”是恰当的。

在这篇长文中，Earnshaw 的其他贡献包括：

+ 对激波（他称之为 bores）形成的讨论，包括对激波首次出现的时间和位置的计算。但 Earnshaw 认为稀疏激波是可能的。
+ 一个相当含糊的论证，认为激波速度会超过 $c_0$。
+ 对产生真空所需活塞抽离速度的计算，即 $2 c_0/(gamma - 1)$，如今称为逃逸速度。
+ 一个推论：形状不变的波只有在压强–密度关系具有 $P = A - B/rho$ 的形式时才可能存在。这后来被称为“Earnshaw 定律”（Rayleigh, 1910）。在这种流体中不发生畸变这一事实，可以利用式（1.5）、（1.8）和（1.22）（外行波）得到 $c = c_0 - u$ 来证明，此时第一定律简化为 $d x/d t|_u = c_0$。

与第 2 条相关联的是一段颇为有趣的事件。Earnshaw 于 1858 年在英国科学促进会第 28 次会议上报告了他论文的要点。下面我们引用一段显然出自某位听众之手的记述（Earnshaw, 1858）：

#bquote[声音在大气中传播的速度取决于它产生时的剧烈程度……因此，如果各种音调的声音产生时的剧烈程度相差不大，它们将以相同的速率传播；但剧烈的声音，如枪炮的轰鸣，其传播速度将明显快于柔和的声音，如人的说话声。作者声称，这最后一个性质曾给他带来极大困扰，因为它与几乎所有实验者的证词直接相悖。许多人根据其观测的直接结果断言，另一些人则想当然地认为，所有声音都以相同的速率传播。幸运的是，在这次会议上透露，在 Parry 上尉的北极探险中[1819–20 年]，进行声学实验时，需要按一名军官下达的口令开炮，结果发现，布置在三英里外记录炮声到达的观测者，总是在听到开炮口令之前就听到了炮声，从而证明炮声超过了军官说话的声音；这以显著的方式印证了作者数学研究的结果，即声速在某种程度上取决于声音的强度。]

因此 Earnshaw 有坚持自己信念的勇气，而 Lagrange 则没有。#footnote[上述记述有些误导。Parry 的日志（Anon., 1825）中确实包含用大炮测量声速的实验描述。然而，只有在某一个特定的晚上（1822 年 2 月 9 日，传播距离 5645 英尺，而非 3 英里），听者才数次在炮声之后听到“开火”的口令。延迟约为 $3/8$ 秒。利用关于激波传播速度以及弱信号与激波相互作用的现代知识，本文作者对这些实验进行了分析，并得出结论：两个声音接收次序颠倒极不可能是由有限振幅效应造成的（Blackstock, 1983）。尽管对 1822 年实验的 1858 年解释很可能是错误的，但它给予 Earnshaw 的支持却是重要的。当时没有其他实验证据可以证实传播速度对波强度的依赖关系。]

到目前为止，所给出的所有结果都仅限于行波，有时也称为简单波。Riemann（1860）找到了处理复合波场的方法，即同时存在双向传播的波的场，例如在反射中。他得到了第一传播定律的一个重要而精确的推广。在复合波场中，传播速度 u plus.minus c 仍然适用，但意义更为一般。构造 u 和 $lambda$ 的如下两个线性组合：

#eqn("1.31")[$ J_+ = 1/2 (lambda + u), quad J_- = 1/2 (lambda - u), $]

它们如今被称为 Riemann 不变量（Riemann 分别用符号 r 和 s 代替 $J_+$ 和 $J_-$）。第一定律即式（1.20）的推广为

#eqn("1.32")[$ cases(d x/d t|_(J_+) = u + c, d x/d t|_(J_-) = u - c,) $]

这意味着是 Riemann 不变量 $J_+$ 和 $J_-$，而不是 u 或 $lambda$ 本身，分别以速度 u + c 和 u - c 传播。当然，行波运动作为特例包含在式（1.32）之中。

对于复合波场，第二定律不存在普遍的对应物；相反，u 和 $lambda$ 以一种依赖于波运动的方式相互关联。叠加原理不再适用；外行波与内行波彼此非线性地相互作用。也不存在与 Poisson 或 Earnshaw 解类似的简单解。原则上解是可能的。Riemann 给出的方法是将微分方程反演，使 x 和 t 成为因变量，而 $J_+$ 和 $J_-$ 成为自变量。这样得到一个单独的二阶线性（！）偏微分方程，但在这个系统中，源或初始条件纠缠得如此厉害，以至于解极其复杂。已解出的解析例子寥寥无几。

经典时代末期悬而未决的重大问题是：“激波形成之后会发生什么？”参见前面引用的 Stokes 那句“绝妙的轻描淡写”。当时已发展出一个相当成功的理论。但正是它的成功也导致了它的失败。作为该理论唯一基础的无损耗运动方程，内在地假定了函数的连续性。然而，除了

在纯膨胀波的情形下，理论预言间断总会形成。此外，尽管或许可以修改理论以解释间断，但另一个复杂问题又浮现出来：当间断形成时，会产生反射波（Stokes, 1848）。因此，即使波场起初是行波，从而可以采用 Poisson 或 Earnshaw 的相对简单的理论，一旦激波形成，原则上就必须把流动当作复合流动来处理。1860 年之后的挑战在于找到处理波形中发展出的激波的方法。

归根结底，问题出在对耗散的忽略（Stokes, 1848）。耗散阻止真正间断的形成。换句话说，激波传播总是伴随着能量损失。从那时起，成功与否通常取决于研究者能否以某种方式计入耗散。

== 1.3 1870–1910：激波

在 Earnshaw 和 Riemann 之后的半个世纪里，唯一实质性的进展是在激波方面。如今所称的 Rankine–Hugoniot 激波关系（Rankine, 1870; Hugoniot, 1887, 1889）的建立，为激波理论奠定了坚实的基础。与此同时，黏性、导热气体中定常激波剖面问题也被证明是可解的（Rankine, 1870; Rayleigh, 1910; Taylor, 1910）。

Rankine 和 Hugoniot 是相互独立、且从截然不同的出发点得到激波关系的。Rankine 想要求出气体内部为使波形不发生变化——即 Earnshaw 定律得以满足——所必需的热量传递。他最终不仅得到了激波关系，还得到了导热但无黏气体中定常激波的剖面。而 Hugoniot 则只是寻求定常间断存在所必需的关系。由于没有认识到耗散对激波传播是必不可少的，Hugoniot 一开始就假设气体无黏且不导热。

我们在此插入一段题外话，因为它与 20 世纪 30 年代的工作有关。除了激波关系方面的工作之外，Hugoniot（1889）还考虑了在管内以速度 $u_0 sin omega t$ 振动的活塞所产生的平面波的无损耗传播问题，其中 $u_0$ 为速度幅值，$omega$ 为角频率。利用一个与式（1.29）类似的解（但采用物质坐标），Hugoniot 构造了图 1.2，它给出了活塞前方波场的空间波形（Hugoniot 的 $v$ 即质点速度）。该图说明了畸变的累积性质：畸变在活塞附近最小，在波头处最大。他还计算了激波最初形成的那一点到活塞的距离，即激波形成距离：

#eqn("1.33")[$ overline(x) = c_0^2/(beta u_0 omega) = 1/(beta epsilon k) , $]

#fig("1.2")[正弦振动活塞前方质点速度的空间波形（Hugoniot, 1889）。虚线波形表示线性理论。]

它对应于 Stokes 的激波形成时间 $overline(t)$（回顾一下，Stokes 的计算是针对等温气体的，此时 $beta = 1$）。这里 $epsilon = u_0/c_0$ 为峰值质点速度马赫数，$k = omega/c_0$ 为波数。现在回到正题。

Rankine–Hugoniot 关系是把激波后方的流场（$P_b, rho_b, T_b, u_b$，其中 $T$ 为绝对温度）与激波前方的流场（$P_a, rho_a, T_a, u_a$）联系起来的守恒方程。设激波以恒定速度 $U_"sh"$ 运动。守恒方程在激波静止的参考系中表述最为简单，因为此时流动是定常的。在该参考系中，激波后方的质点速度为 $v_b = u_b - U_"sh"$，前方为 $v_a = u_a - U_"sh"$。此情形下的质量守恒与动量守恒为

#eqn("1.34")[$ "质量：" quad rho_a v_a = rho_b v_b = m , $]

#eqn("1.35")[$ "动量：" quad P_a + rho_a v_a^2 = P_b + rho_b v_b^2 , $]

其中 $m$ 为通过激波的质量流量（单位面积）。如前所述，Stokes（1848）是第一个得到这些方程某种形式的人。他落入的陷阱——Riemann（1860）随后也落入同样的陷阱——是通过补充一个无损耗的压强–密度关系（如 Boyle 定律）来封闭方程组。Kelvin 以及后来的 Rayleigh（Truesdell, 1966）向 Stokes 指出，由此得到的结果违反能量守恒。如果采用无损耗的能量方程 $integral d P/rho = (v_a^2 - v_b^2)/2$（可压缩流体的 Bernoulli 方程），并采用 Boyle 定律［式（1.3）］作为状态方程，那么这些表达式与式（1.34）和（1.35）的组合除平凡解 $rho_b = rho_a$ 之外无解（Stokes, 1883）。因此，若流动无损耗，则不可能存在激波或任何形状永久不变的波形。

由 Rankine（1870）（针对理想气体）和 Hugoniot（1887, 1889）各自找到的关键，是使用一个可以计入损耗的能量方程。对于一般情形（不限于理想气体），第三个 Rankine–Hugoniot 关系为

#eqn("1.36")[$ "能量：" quad v_a^2/2 + e_a + P_a/rho_a = v_b^2/2 + e_b + P_b/rho_b , $]

其中 e 为单位质量的内能。若流体为理想气体，则下列关系成立：$P = R rho T$，以及 $e_b - e_a = c_v (T_b - T_a) = (P_b/rho_b - P_a/rho_a)/(gamma - 1)$，其中定容比热 $c_v$ 与气体常数 $R$ 满足 $R/c_v = gamma - 1$。此时，能量方程变为

#eqn("1.37")[$ v_b^2 - v_a^2 = (2 gamma)/(gamma - 1) (P_a/rho_a - P_b/rho_b) . $]

尽管此处是针对定常激波给出的，Rankine–Hugoniot 关系对非定常激波同样成立。

此处值得简要介绍一下 Rankine–Hugoniot 关系在现代非线性声学中的用法。若将式（1.34）、（1.35）和（1.37）联立以消去压强和密度，并为简单起见取 $u_a = 0$（激波传入静止流体），则可得到如下激波速度关系：$U_"sh"^2 - beta u_b U_"sh" - c_0^2 = 0$。其解 $U_"sh" = [c_0^2 + (beta u_b/2)^2]^(1/2) + beta u_b/2$ 表明激波的传播速度快于小信号声波，Rankine（1870）曾用一个不同但等价的方程得到了这一结果。一个重要的特例是弱激波（$u_b/c_0 << 1$），此时对 $U_"sh"$ 的表达式作两项展开可得 $U_"sh" = c_0 + beta u_b/2$。更一般的表达式（当 $u_a != 0$ 时成立）为

#eqn("1.38")[$ U_"sh" = c_0 + beta (u_a + u_b)/2 , $]

其中同样略去了 $u_(a,b)^2$ 量级的项。式（1.38）表明，弱激波以激波前后两侧的普通有限振幅传播速度[见式（1.27）]的平均值行进。这一关系是弱激波理论（4.3.2 节和 4.4.1 节）的基础之一。

下面讨论平面定常激波的剖面。关键词是“平面”和“定常”。尽管一般守恒方程[见式（3.1）–（3.3）#footnote[若需要，可利用关系 $T D s/D t = D e/D t + P D(rho^(-1))/D t$ 把熵方程即式（3.3）化为能量方程。]]非常复杂，但应用于定常激波——其流动是平面且与时间无关的——时可以大大简化，从而得到一组常微分方程。这些方程已在多种不同情形下被求解，某些情形还得到了解析解。最早着手解决激波剖面问题的是 Rankine（1870），他考虑的是热传导但无黏的气体。对于这种情形，他得到了剖面的精确表达式。然而 Rayleigh（1910）后来指出，Rankine 的结果仅限于压强比 $P_b/P_a$ 不超过 $(gamma + 1)/(3 - gamma)$（对空气约为 1.5）的激波。因此，热传导不足以提供足够的耗散来使强激波保持单值。Rayleigh（1910）是第一个把黏性考虑进来的人。#footnote[Rayleigh 1910 年的文章除了是对有限振幅声波的出色综述与评述之外，还包含许多精彩之处。其一是 Rayleigh 驳斥了当时许多人持有的错误观念，即空气中可能出现膨胀激波。Rayleigh 证明膨胀激波不可能存在，因为它们违反热力学第二定律。Kelvin 向 Rankine 提出的一个更简单的论证（Rankine, 1870）是：膨胀激波本质上是不稳定的。如果膨胀激波真的存在，它会立即“解体”，因为激波顶部会脱离底部跑掉[见式（1.27）]。]对于他在热黏性气体中激波剖面所导出的三阶微分方程，他遗憾地评论道：“我想……完整的解析解是不必指望了。”然而，他通过数值方法确实证明了即使对最强的激波也存在单值解。例如对空气中 $P_b/P_a = 5.67$ 的情形，他算得激波厚度为 30 $mu$m 量级，他认为这“远低于微观尺度极限”。

在同一卷 1910 年的《Proceedings of the Royal Society》中，仅隔不到 100 页便是 Taylor 关于黏性、导热气体中激波剖面的文章。通过把讨论限于弱激波，Taylor 得到了剖面方程的解析解，并由此计算了激波厚度。从那时起，热黏性气体中弱激波的厚度就被称为“Taylor 激波厚度”。对于传入静止气体（$u_a = 0$）的激波，剖面的现代表达式为

#eqn("1.39")[$ u = u_b/2 (1 - tanh (beta u_b chi)/(2 delta)) . $]

其中 $chi = x - U_"sh" t$ 是激波在其中静止的运动坐标（激波中心 $u = 1/2 u_b$ 位于原点 $chi = 0$ 处），$delta = (mu/rho_0)[4/3 + mu_B/mu + (gamma - 1)/P r]$ 是声扩散率（代表流体的热黏性耗散），$mu$ 是剪切黏度，$mu_B$ 是体积黏度，$P r$ 是 Prandtl 数。若把激波厚度 $h$ 取为质点速度从其终值 $u_b$ 的 10% 上升到 90% 所经过的距离（Taylor 判据），则可得#footnote[相应的激波上升时间——即用传声器测量波形时所关心的量——为 $t_"rise" = h/c_0$，因为对弱激波有 $U_"sh" approx c_0$。]

#eqn("1.40")[$ h = (2 delta ln 9)/(beta u_b) . $]

因此，非常弱的激波（低振幅或强耗散）较厚，而较强的激波（高振幅或低耗散）较薄。正如 Lighthill（1956）所指出的，式（1.40）是非线性与耗散之间斗争的最清晰的例证之一。由超传播速度 $beta u_b$ 所代表的非线性倾向于使压缩变陡，而由 $delta$ 所代表的耗散则倾向于把它展宽。简而言之，非线性使波变得有趣，耗散使波保持诚实。如今我们比以往任何时候都更能体会 Poisson、Stokes 和 Earnshaw 等早期研究者的工作。尽管他们手中只有半副牌（无损耗理论），他们仍在有限振幅波问题上取得了进展。

== 1.4 20 世纪 30 年代：现代时代的前驱

用 Beyer（1984）的话说，在 Rayleigh 和 Taylor 的论文之后出现了“一段长长的停顿”。激波理论已经起步，但除了阶跃激波这一非常特殊的情形外，仍然没有人知道如何求解包含耗散的守恒方程。无损耗理论仍停留在 Earnshaw 和 Riemann 当年搁下的地方。这段长长的停顿在 20 世纪 30 年代被一些重要贡献所终结，这些贡献为第二次世界大战之后兴起的非线性声学热潮奠定了基础。本节评述 Fay（1931）和 Fubini（1935）的理论论文、Thuras、Jenkins 和 O'Neil（1935）的实验工作，以及由 Biquard（1936）报道的 Langevin 的理论与实验相结合的工作。每篇论文讨论的都是由正弦振动源产生的平面波这一传统声学问题。尽管 Airy（1849）以及后来的 Hugoniot（1889）已经对这一问题做了开端［见式（1.33）］，但 20 世纪 30 年代的研究者们做了远为广泛的工作。他们的结果可以普遍地表示为由基波和各高次谐波分量组成的傅里叶级数：

#eqn("1.41")[$ u(x, tau) = u_0 sum_(n=1)^infinity B_n (x) sin n omega tau, $]

其中 $u_0$ 是参考振幅（通常取源处基波的振幅），$B_n$ 是各谐波分量的相对振幅，$omega$ 是源的角频率，而 $tau = t - x/c_0$ 是延迟时间。问题在于求出振幅 $B_n$ 的表达式。

在介绍这三项研究的结果之前，我们先指出累积非线性效应与局部非线性效应之间的区别（见 3.6 节和 4.2.3 节）。累积效应是指由传播速度沿波形的变化所引起的效应［见式（1.27）］，它导致随传播距离不断累积的畸变。其他导致偏离小信号行为的效应，例如空间坐标与物质坐标之间的差异、振动源的有限位移，以及压强—质点速度（阻抗）关系的非线性，被称为局部效应，因为它们产生的畸变不随传播距离增大。由于局部畸变与累积畸变相比很小（在紧邻源处除外），因此常常可以忽略（Blackstock, 1962）。这一事实在 20 世纪 30 年代并未被认识到，因此那个时期的解往往显得比实际需要的更为复杂。于是，只报道这些解的累积部分便成了传统。例如，尽管这里所述的四项研究都使用了物质坐标，我们仍以空间坐标报道其解，因为对于大多数实验室实验而言，空间坐标是合适的，而两者的差别通常微不足道。再举一例，Fubini（1935）批评 Fay（1931）用物质坐标表述动量方程，却用空间坐标描述黏性力。虽然 Fubini 是对的，但我们现在认识到 Fay 所犯的误差是微不足道的。

Fay 的卓越解（1931）在几乎不考虑源的情况下导出，唯一的条件是源是周期性的。他寻求黏性气体中最接近稳定的波形。由于畸变一般倾向于以低次谐波为代价使高次谐波分量增强（能量转移效应），而黏性对高次分量的衰减又快于低次分量，他推断应当达到一种平衡：某一给定分量因吸收而损失的能量恰好等于它从非线性畸变中获得的能量。然而他也认识到，由于稳定条件依赖于波的振幅，而振幅随传播距离缓慢减小，所以波永远不可能完全稳定，只能是相对稳定。多年来，Fay 解已被推广到适用于具有任意状态方程的热黏性流体，对其中的一个数值作了修正，并对一个未指明的系数给出了解释（例如参见 Blackstock, 1964）。现在所称的 Fay 解的谐波振幅如下：

#eqn("1.42")[$ B_n = 2 / sinh[n(1 + sigma)] . $]

这里 $Gamma = beta epsilon k / alpha$ 是 Gol'dberg 数（非线性强度相对于耗散强度的度量），$alpha = delta omega^2 / 2 c_0^3$ 是基波的小信号吸收系数，而 $sigma = x / overline(x)$ 是相对于激波形成距离的距离［见式（1.33）］。

在 Fay 解的若干有趣性质中，这里指出两点。第一，对于不太远处的强波［$n(1 + sigma) << 1$］，双曲正弦函数可以用其宗量代替。所得的谐波振幅 $B_n = 2 / n(1 + sigma)$ 正是锯齿波形的谐波振幅（见 4.4.3.2 节）。而且，锯齿波的振幅随距离按反比衰减，而不是按指数衰减。虽然 Fay 并未给出这里所示的极限表达式，但他确实认识到了其解的近锯齿性质，也认识到吸收因能量转移效应而大大增强这一事实。第二，虽然 Fay 没有提及，他的解表明，当波受到非线性的强烈影响时，波会“忘记”它的来源。基波分量的有量纲振幅为 $u_1 equiv u_0 B_1 = 2 alpha c_0 / beta k sinh[(1 + sigma) Gamma]$。在很远处（$sigma >> 1$），它化为 $u_1 = (4 alpha c_0 / beta k) e^(-alpha x)$，这一数值与源振幅 $u_0$ 无关。这就是如今所称的饱和现象，将在 4.4.3.4 节中讨论。

Fubini 对振动活塞问题导出的解是显式的，即具有 $u = u(x, t)$ 的形式。相比之下，Hugoniot（1889）先前给出的解是隐式的，即具有 Poisson 形式 $u = u(x, t, u)$（但用的是物质坐标）。Fubini 的解属于那种被历史筛选得只剩下最重要部分的解。#footnote[由于 Fubini 的文章是用意大利文写成并发表在一份知名度不高的期刊上，它在许多年里未受到重视。事实上，20 世纪 50 年代有几位研究者在不知情的情况下重复了 Fubini 巧妙的推导。Fubini 解中通常不被报道的部分与局部效应有关。]其谐波振幅为

#eqn("1.43")[$ B_n = 2/(n sigma) J_n(n sigma) $]

其中 $J_n$ 是普通贝塞尔函数。由于该解是针对无损耗气体的，因此仅在激波形成点之前，即 $sigma$ 值不超过 1 的范围内有效。若将二次谐波幅值的表达式展开，其首项为 $B_2 = sigma/2 = beta epsilon k x/2$，这与 Airy（1849）用逐次近似法求得的解一致。注意，Fay 解在黏性趋于零的极限下并不退化为 Fubini 解。Fubini 对此感到困惑。我们现在知道，两个解在极限下不一致的原因在于：Fubini 解适用于靠近声源的区域，$sigma <= 1$，而 Fay 解适用于锯齿波区域，大致为 $sigma >= 3$（Blackstock, 1966）。

关于由正弦振动活塞产生的空气中有限振幅波的最早已知实验是由 Thuras、Jenkins 和 O'Neil（1935）完成的。测量在平面波管中进行，管子远端做了端接处理以防止反射。他们在各种（音频）频率、距离和源幅值下测量了二次谐波幅值（声压）与基波幅值之比 $B_2/B_1$；以 $sigma$ 表示，范围为 $0.01 < sigma < 0.4$。他们的理论模型是式（1.14）的二阶解，但经过修正以包含管壁损耗的微小影响。尽管测量结果证实了 $B_2/B_1$ 随距离、频率和源幅值线性增长——正如 Airy 和 Fubini 所预言的那样——但测量值始终比预测值低约 3 dB。这一令人困惑的偏差（Blackstock, 1962）在第二次世界大战后才得以澄清，当时其他几位研究者的实验表明理论与实验符合良好。Thuras、Jenkins 和 O'Neil 的论文中还包含以下测量：（1）声源发射双频波时产生的和频与差频分量；（2）指数形喇叭中的二次谐波失真。

最后我们来到朗之万（Langevin）的工作，这项工作长期被忽视。朗之万的理论与实验工作报道于 Biquard（1936）一篇关于超声吸收的长文的第 5 章。Biquard 将第 5 章归功于 Rayleigh（1945）以及朗之万 1923 年在法兰西公学院（College of France）一门课程中的讲演。由于 Rayleigh 的工作广为人知，因此很容易辨认出朗之万那些极为卓越的成果，其中若干成果在 20 世纪 40 年代、50 年代和 60 年代被重新发现。对于液体，推导出了一个与现今使用的表达式等价的非线性系数 $beta$ 的表达式（$beta = 1 + B/2A$，其中 $A$ 和 $B$ 是等熵压力—密度关系级数展开中的系数；见 2.2 节和 2.3 节）。测量了水、苯、氯仿和乙醚的 $beta$ 值。#footnote[对于水，朗之万得到 $beta = 3$，该值与现今公认的 3.5 相当接近。] 还求得了液体中稳定激波剖面的表达式。该剖面被用来替代理想锯齿波形中的间断，从而得到真实的锯齿波，它看起来与 Fay 的稳定波形相同。此外，还观察到幅值衰减伴随着激波增厚，最终会使波形恢复为正弦形式。最后，还求得了理想锯齿波的幅值衰减公式，它等价于上文针对 Fay 解指出的渐近结果。

朗之万的工作是为这篇历史回顾作结的一个很好的注脚。它建立在以往所有研究者的工作之上，同时又预示了第二次世界大战之后一些最重要的研究课题。

== 参考文献
- Airy, G. B. (1849). On a difficulty in the problem of sound. Phil. Mag. (Series 3) 34, 401–405, or Beyer (1984), 37–41.
- Anon. (1825). Abstract of experiments to determine the velocity of sound at low temperature. Appendix to Captain Parry's Journal of a Second Voyage for the Discovery of a North-West Passage from the Atlantic to the Pacific; Performed in the Years 1821-22-23, in His Majesty's Ships Fury and Hecla (John Murray, London), 237–239.
- Beyer, R. T. (1984). Nonlinear Acoustics in Fluids (Van Nostrand Reinhold, New York), p. 63.
- Biquard, P. (1936). Sur l'absorption des ondes ultra-sonores par les liquides. Ann. Physique (Ser. 11) 6, 195–304.
- Blackstock, D. T. (1962). Propagation of plane sound waves of finite amplitude in nondissipative fluids. J. Acoust. Soc. Am. 34, 9–30.
- Blackstock, D. T. (1964). Thermoviscous attenuation of plane, periodic, finite-amplitude sound waves. J. Acoust. Soc. Am. 36, 534–542.
- Blackstock, D. T. (1966). Connection between the Fay and Fubini solutions for plane sound waves of finite amplitude. J. Acoust. Soc. Am. 39, 1019–1026.
- Blackstock, D. T. (1983). Propagation of a weak shock followed by a tail of arbitrary waveform. Proceedings, 11th Int. Cong. Acoustics, Paris, France, I, 305–308.
- Blake, E. W. (1848). A determination of the general law according to which pulses differing in intensity are propagated in elastic media, with remarks on the received theory of the velocity of sound. Silliman's Amer. J. (now Amer. J. Sci.) 5, 372–377.
- Brandes, H. W. (1805). Die Gesetze des Gleichgewichts und der Bewegung flüssiger Körper. Dargestellt von Leonhard Euler, German translation of Euler's Treatise on Fluid Mechanics (Leipzig).
- Challis, J. (1848). On the velocity of sound, in reply to the remarks of the Astronomer Royal. Phil. Mag. (Series 3) 32, 494–499.
- Earnshaw, S. (1858). On the mathematical theory of sound. Brit. Assn. Adv. Sci., Report of the 28th Meeting, Notices and Abstracts Sec., 34–35.
- Earnshaw, S. (1860). On the mathematical theory of sound. Trans. Roy. Soc. (London) 150, 133–148.
- Euler, L. (1755). Principes généraux du mouvement des fluides. Mém. acad. sci. Berlin 11 (1755), 274–315 (1757),#footnote[按照本书采用的惯例，给出的第一个日期（此处为 1755）指该材料首次披露的时间，第二个日期（此处为 1757）指印刷出版的时间。] or Euleri Opera Omnia II, 12, 54–91. For English translation of, and helpful commentary on, pertinent parts, see Truesdell (1954), pp. LXXXIV–LXXXV.
- Euler, L. (1759). De la propagation du son. Mém. acad. sci. Berlin 15 (1759), 185–209 (1766), or Euleri Opera Omnia II, Series III, 1, 428–451. See Truesdell (1954), p. CXXI.

- Euler, L. (1765). Eclaircissements plus détailés sur la génération et la propagation du son, et sur la formation de l'écho. Mém. acad. sci. Berlin 21 (1765), 335–363 (1767), or Euleri Opera Omnia II, Series III, 1, 540–567. See Truesdell (1956), pp. LIX–LX.
- Euler, L. (1766). Sectio quarta de motu aëris in tubis. Novi comm. acad. sci. Petrop. 16 (1771), 281–425 (1772) (Euler's Treatise on Fluid Mechanics, Fourth Section, Chap. I, Arts. 1–5). See Truesdell (1956), p. LXIII.
- Fay, R. D. (1931). Plane sound waves of finite amplitude. J. Acoust. Soc. Am. 3, 222–241.
- Fubini, E. (1935). Anomalie nella propagazione di ande acustiche de grande ampiezza. Alta Frequenza 4, 530–581. English translation: Beyer (1984), 118–177.
- Helmholtz, H. (1852). 1. Theoretische Akustik. Fortschritte der Physik im Jahre 1848 4, 101–118.
- Hugoniot, H. (1887, 1889). Mémoire sur la propagation du mouvement dans les corps et spécialement dans les gaz parfaits. J. l'école polytech. (Paris) 57, 3–97, and J. l'école polytech. (Paris) 58, 1–125. English translation of Sections 90–92, 110–112, 123–127 of 1889 article: Beyer (1984), 77–89.
- Hunt, F. V. (1978). Origins in Acoustics (Yale University Press, New Haven), 148–161.
- Lagrange, J. L. (1760–1761). Sec. 42 in Nouvelles recherches sur la nature et la propagation du son. Miscellanea Taurinensis II, 11–172, or Oeuvres de Lagrange I (Gauthier-Villars, Paris, 1867), 151–316.
- Laplace, P. S. (1816). On the velocity of sound through air and through water. Ann. Chim. Phys. (2) 3, 338–241. English translation: Lindsay (1972), 180–182.
- Lighthill, M. J. (1956). Viscosity effects in sound waves of finite amplitude. In Surveys in Mechanics, G. K. Batchelor and R. M. Davies, eds. (Cambridge University Press, Cambridge, England), 250–351.
- Lindsay, R. B. (1972). Acoustics: Historical and Philosophical Development (Dowden, Hutchinson & Ross, Stroudsburg, Pa.).
- Lindsay, R. B. (1974). Physical Acoustics (Hutchinson & Ross, Stroudsburg, Pa.).
- Newton, I. (1686). Principia Mathematica, Sec. VIII. Of motion propagated through fluids. English translation by Andrew Motte (1729), first American edition (1848) (D. Adee, New York), 356–357. Reprint: Lindsay (1972), 75–86. See Pierce, A. D. (1989), Acoustics (Acoustical Society of America, New York), 4–5 for other references.
- Poisson, S. D. (1808). Mémoire sur la théorie du son. J. l'école polytech. (Paris) 7, 319–392. See Secs. 24–25, pp. 365–370. English translation of Sections 23–25: Beyer (1984), 23–28.
- Rankine, W. J. M. (1870). On the thermodynamic theory of waves of finite longitudinal disturbance. Phil. Trans. Roy. Soc. 160, 277–288, or Beyer (1984), 65–76.
- Rayleigh, Lord (1910). Aerial plane waves of finite amplitude. Proc. Roy. Soc. A 84, 247–284, or Scientific Papers of Lord Rayleigh V (Dover, New York, 1964), or Lindsay (1974), 135–173.
- Rayleigh, Lord (1945). Theory of Sound (Dover, New York).
- Riemann, B. (1860). Ueber die Fortpflanzung ebener Luftwellen von endlicher Schwingungsweite. Abhandl. Ges. Wiss. Göttingen, Math.-physik. 8, 43–65 (1858–1859), reprinted in The Collected Works of Bernard Riemann (Dover, New York, 1953), 156–175. English translation of Sections 1–10; Beyer (1984), 42–60.
- Stokes, G. G. (1848). On a difficulty in the theory of sound. Phil. Mag. (Series 3) 33, 349–356, or Beyer (1984), 29–36.
- Stokes, G. G. (1883). Mathematical and Physical Papers II (Cambridge University Press, Cambridge, England), 51–55.
- Taylor, G. I. (1910). The conditions necessary for discontinuous motion in gases. Proc. Roy. Soc. A 84, 371–377.
- Thuras, A. L., Jenkins, R. T., and O'Neil, H. T. (1935). Extraneous frequencies generated in air carrying intense sound waves. J. Acoust. Soc. Am. 6, 173–180.
- Truesdell, C. (1954). Rational Fluid Mechanics 1687–1765, Editor's Introduction to Vol. II 12 of Euler's Works (Orell Füssli, Zürich).
- Truesdell, C. (1956). I. The First Three Sections of Euler's Treatise of Fluid Mechanics 1766. II. The Theory of Aerial Sound 1687–1788. III. Rational Fluid Mechanics 1765–1788, Editor's Introduction to Vol. II 13 of Euler's Works (Orell Füssli, Zürich).
- Truesdell, C. (1966). Mathematical and Physical Papers, Editor's Preface to Vol. I of Stokes's collected works (Johnson reprint, New York).

#footnote[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。该协议允许以任何媒介或格式使用、共享、改编、分发和复制本章，只要给予原作者和来源适当的署名，提供知识共享许可协议的链接，并注明是否作了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。如果材料未包含在本章的知识共享许可协议中，且您的预期用途不被法律法规允许或超出了允许的用途，您需要直接从版权持有者处获得许可。]
