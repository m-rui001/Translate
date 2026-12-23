#import "../template.typ": *

#chapter-head("A", [电磁场与波], [Electromagnetic Fields and Waves])

这里我们总结初等电动力学的一些基本概念。这也作为本书所用记号与单位的介绍。

== A.1　洛伦兹力与麦克斯韦方程组

带电粒子在电场（$bold(E)$）和磁场（$bold(B)$）中的运动由牛顿第二定律支配，其中力为作用在电荷为 $q$、速度为 $bold(v)$ 的粒子上的洛伦兹力：
#eqn("A.1")[$ (dif bold(p))/(dif t) = bold(F) = q (bold(E) + bold(v) times bold(B)) $]
电场和磁场满足麦克斯韦方程组，我们以 SI 单位写为
#eqn("A.2")[$ nabla dot bold(E) = rho/epsilon_0 $]
#eqn("A.3")[$ nabla dot bold(B) = 0 $]
#eqn("A.4")[$ nabla times bold(E) = -(partial bold(B))/(partial t) $]
#eqn("A.5")[$ nabla times bold(B) = mu_0 bold(J) + 1/c^2 (partial bold(E))/(partial t) , $]
其中电荷密度（$rho$）和电流密度（$bold(J)$）由粒子分布函数确定（第 3 章）。它们的 SI 单位是 $[rho] = "A s m"^(-3) = "C m"^(-3)$，$[J] = "A m"^(-2)$。

电场的 SI 单位是 $[E] = "V m"^(-1)$，磁场的 SI 单位是 $[B] = "V s m"^(-2) equiv "T"$。$B$ 可以描述为通过面积 $S$ 的磁通量密度：
#eqn("A.6")[$ Phi = integral_S bold(B) dot dif bold(S) . $]
麦克斯韦方程组中的自然常数在 SI 单位下为
$ epsilon_0 &approx 8.854 times 10^(-12) "A s V"^(-1) "m"^(-1) , quad "vacuum permittivity" \ mu_0 &= 4 pi times 10^(-7) "V s A"^(-1) "m"^(-1) , quad "vacuum permeability" \ c &= 1/sqrt(epsilon_0 mu_0) = 299 792 458 "m s"^(-1) , quad "definition of the speed of light" . $
电场和磁场常方便地用标量势（$phi$）和矢势（$bold(A)$）表示为
#eqn("A.7")[$ bold(E) = -(partial bold(A))/(partial t) - nabla phi $]
#eqn("A.8")[$ bold(B) = nabla times bold(A) . $]
矢势在第 2 章作用积分和绝热不变量的定义中起核心作用。

麦克斯韦方程组构成一组 8 个偏微分方程。如果我们知道源项，就有绰绰有余的方程来求解六个未知场分量。然而，如果我们想自洽地处理所有 10 个函数（$bold(E), bold(B), bold(J), rho$），需要更多关于介质的信息。在导电介质中，习惯上使用欧姆定律
#eqn("A.9")[$ bold(J) = bold(sigma) dot bold(E) , $]
其中电导率 $bold(sigma)$（$[sigma] = "A (V m)"^(-1) = (Omega "m")^(-1)$）一般为张量，在非线性介质中也可能依赖于 $bold(E)$ 和 $bold(B)$。

欧姆定律不像麦克斯韦方程组那样是自然界的基本定律。它是描述介质电导率的经验关系，类似于电位移（$bold(D)$）或磁场强度（电气工程师的磁场，$bold(H)$）的本构关系 $bold(D) = bold(epsilon) dot bold(E)$ 和 $bold(B) = bold(mu) dot bold(H)$，其中介电常数和磁导率 $bold(epsilon)$、$bold(mu)$ 一般为张量。

如果 $epsilon$、$mu$ 和 $sigma$ 是标量且在空间和时间上恒定，介质称为线性的。注意即使在介质中，它们通常也是其中传播的电磁波的波数和频率的函数。等离子体物理的很大一部分研究 $epsilon(omega, bold(k))$ 的性质，例如我们在第 4–6 章对磁层等离子体波及其与辐射带粒子相互作用的讨论。

地球辐射带中很大一部分高能电子以及能量最高的内带质子是相对论性的，运动方程必须相对论性地写出：
#eqn("A.10")[$ dif/(dif tau) p_mu = K_mu , $]
其中 $p_mu$ 是四动量，$K_mu$ 是电磁四维力，$tau$ 是固有时，$mu = {0, 1, 2, 3}$ 是闵可夫斯基空间的坐标。四动量的空间分量构成动量矢量 $bold(p) = gamma m bold(v)$，运动方程为
#eqn("A.11")[$ dif/(dif t) (gamma m bold(v)) = q (bold(E) + bold(v) times bold(B)) , $]
其中 $gamma = (1 - beta^2)^(-1\/2)$ 是洛伦兹因子，$beta = v\/c$。

（A.10）的时间分量给出电磁场对带电粒子做功引起的能量 $W$ 变化率：
#eqn("A.12")[$ (dif W)/(dif t) = dif/(dif t) (gamma m c^2) = q bold(E) dot bold(v) . $]
因此，在没有外力的情况下，只有电场能改变带电粒子的能量，因为
#eqn("A.13")[$ bold(v) dot bold(F) = q (bold(v) dot bold(E) + bold(v) dot bold(v) times bold(B)) = q (bold(v) dot bold(E)) . $]
注意我们写 $bold(p) = gamma m bold(v)$，其中 $m$ 是在其静止参考系中测量的粒子质量（例如电子质量 $m_e = 511 "keV" c^(-2)$，质子质量 $m_p = 931 "MeV" c^(-2)$）。我们倾向于避免使用“静质量”或“相对论质量”的概念，在相对论运动情况下简单地用 $gamma m$ 代替 $m$。

这里也有必要回忆相对论动能的表达式
#eqn("A.14")[$ W = m c^2 (gamma - 1) $]
即总能量减去静止能量 $m c^2$。这个公式提供了计算相对论粒子速度的便捷工具。例如，对 1 MeV 电子 $gamma approx 3$，由此 $v^2 = (8\/9) c^2 => v = 0.94 c$。

有时用动量表示洛伦兹因子很有用：
#eqn("A.15")[$ gamma = sqrt(1 + (p/(m c))^2) . $]
由（A.14）和（A.15）得到相对论动量与能量的关系
#eqn("A.16")[$ c^2 p^2 = W^2 + 2 m c^2 W , $]
这在例如计算带电粒子刚度（第 2.5 节）或从观测粒子通量计算相空间密度（第 3.5 节）时很有用。

== A.2　线性介质中的电磁波

为引入电磁波，让我们从真空中电荷和电流密度 $rho$ 和 $bold(J)$ 为零的波开始。由麦克斯韦方程组得到
#eqn("A.17")[$ nabla^2 bold(H) - 1/c^2 (partial^2 bold(H))/(partial t^2) = 0 $]
#eqn("A.18")[$ nabla^2 bold(E) - 1/c^2 (partial^2 bold(E))/(partial t^2) = 0 , $]
其中为记号方便我们写 $bold(H) = bold(B)\/mu_0$。

这些方程的解给出以光速传播的波。我们论述的大部分涉及平面波，对于平面波存在一个平面，波电场在该平面上恒定。一个重要例外是准偶极磁场中的大尺度 ULF 波，它们不能描述为平面波。沿 $z$ 方向传播的平面波可以用正弦函数表示：
#eqn("A.19")[$ E_x (z, t) = E_0 cos(k z - omega t) , $]
其中 $E_0$ 是振幅，$omega = 2 pi f$ 是角频率，$k = 2 pi\/lambda$ 是波数。$f$ 表示振荡频率，$lambda$ 表示波长。波的相速度为 $omega\/k = c$。

注意通常只用“频率”一词来同时指 $omega$ 和 $f$。理论处理用角频率写更合逻辑，而观测则用振荡频率表示。因此应注意因子 $2 pi$。我们对角频率使用 SI 单位 $"s"^(-1)$，对振荡频率使用赫兹（Hz）。

在矢量形式中，波电场为
#eqn("A.20")[$ bold(E)(bold(r), t) = bold(E)_0 cos(bold(k) dot bold(r) - omega t) , $]
其中 $bold(k)$ 是指向波传播方向的波矢。

贯穿本书，我们对平面波使用复记号，指数函数的自变量采用以下符号约定：
#eqn("A.21")[$ bold(E) = bold(E)_0 e^(i(bold(k) dot bold(r) - omega t)) ; quad bold(B) = bold(B)_0 e^(i(bold(k) dot bold(r) - omega t)) . $]
当 $bold(E)_0$ 和 $bold(B)_0$ 为常数时，时间和空间依赖称为谐和的，包括源项的麦克斯韦方程组可以变换为代数形式：
#eqn("A.22")[$ i bold(k) dot bold(D) &= rho , quad bold(k) dot bold(B) = 0 , quad bold(k) times bold(E) = omega bold(B) , quad i bold(k) times bold(H) = bold(J) - i omega bold(D) , $]
其中我们引入了电位移 $bold(D) = bold(epsilon) dot bold(E)$，以使方程适用于电介质。回想在一般电介质中 $bold(epsilon)$ 是张量。由（A.22）清楚可见 $bold(k) perp bold(E)$，$bold(k) perp bold(H)$，且 $bold(E) perp bold(H)$。这样的波称为横波。在等离子体中，纵向（$bold(k) parallel bold(E)$）静电波也可以传播（第 4.2 节）。

接下来假设 $rho = 0$，$bold(J) = 0$，$sigma = 0$，且 $epsilon$ 和 $mu$ 是常数标量，但不一定等于 $epsilon_0$ 和 $mu_0$。现在电磁波的相速度变为 $v_p = 1\/sqrt(epsilon mu)$，而不是真空中的光速。$omega$ 和 $k$ 通过色散方程（或色散关系）相联系：
#eqn("A.23")[$ k = omega/v_p = sqrt(epsilon mu) omega = n/c omega , $]
其中
#eqn("A.24")[$ n = sqrt((epsilon mu)/(epsilon_0 mu_0)) $]
是介质的折射率。在稀薄空间等离子体中 $mu approx mu_0$ 是很好的近似，我们可以写 $n = sqrt(epsilon\/epsilon_0)$。由于介电函数 $epsilon(omega, bold(k))$ 描述介质对波传播的响应，习惯上说所讨论波的折射率。

波的群速度定义为
#eqn("A.25")[$ bold(v)_g = (partial omega)/(partial bold(k)) . $]
在这个特殊情况下 $v_g = v_p = c\/n$，与频率和波数无关。因此介质是非色散的。等离子体则是具有更复杂色散方程的色散介质（第 4 章）。

在三维空间中，相速度和群速度是矢量。我们把波矢写为 $bold(k) = k bold(e)_n$，其中 $bold(e)_n$ 是定义波法线方向的单位矢量，垂直于等相位面。波法线方向就是波传播方向，即相速度作为矢量的方向：
#eqn("A.26")[$ bold(v)_p = omega/k bold(e)_n . $]
在各向同性介质中，波传播方向与坡印廷矢量表示的能量通量方向相同：
#eqn("A.27")[$ bold(S) = 1/2 bold(E) times bold(H)^* , $]
其中 $*$ 表示复共轭。

背景磁场使磁层等离子体各向异性。在各向异性介质中，波电场可能有平行于 $bold(k)$ 的分量，意味着 $bold(S)$ 不平行于 $bold(k)$。射线追踪是一种跟踪波的射线以找到能量和信息传播方向的方法。“射线”一词源自光学中的光线。射线的传播速度是群速度
#eqn("A.28")[$ bold(v)_g = (partial omega)/(partial bold(k)) , $]
即频率在 $bold(k)$ 空间中的梯度。射线追踪的各种结果在第 5 章讨论。

== A.3　冷非磁化等离子体中的色散方程

由完整麦克斯韦方程组（A.22）和欧姆定律，可以推导冷等离子体近似中等离子体波的色散方程。当波的相速度远大于等离子体中的热速度 $sqrt(2 k_B T\/m)$ 时可以使用该近似（$k_B = 1.38065 times 10^(-23) "m"^2 "kg s"^(-2) "K"^(-1)$ 是玻尔兹曼常数）。

考虑电子在平面波电场中的运动。由于平面波电场的时间依赖是谐和的，我们可以假设电子速度也如此，并用 $-i omega$ 代替 $dif \/dif t$。于是运动方程变为
#eqn("A.29")[$ m_e (dif bold(v))/(dif t) = -i omega m_e bold(v) = -e bold(E) . $]
速度与电流的关系为
#eqn("A.30")[$ bold(J) = -n_e e bold(v) = (omega_(p e)^2)/(omega^2) i omega epsilon_0 bold(E) , $]
其中 $n_e$ 是电子数密度，我们引入了电子等离子体频率（第 3.1.2 节）：
#eqn("A.31")[$ omega_(p e)^2 = (n_e e^2)/(epsilon_0 m_e) . $]
把（A.30）解释为欧姆定律，电导率的表达式为
#eqn("A.32")[$ sigma = (omega_(p e)^2)/(omega^2) i omega epsilon_0 . $]
假设除电导率外，介质具有真空的电磁性质（$epsilon = epsilon_0$ 且 $mu = mu_0$）。安培–麦克斯韦定律现在可以写为
#eqn("A.33")[$ i bold(k) times bold(H) = (omega_(p e)^2)/(omega^2) i omega epsilon_0 bold(E) - i omega epsilon_0 bold(E) = -i omega (1 - (omega_(p e)^2)/(omega^2)) epsilon_0 bold(E) . $]
因此介质看起来像具有电容率
#eqn("A.34")[$ epsilon = (1 - (omega_(p e)^2)/(omega^2)) epsilon_0 $]
的电介质。注意与电子束缚在原子核上的普通电介质相反，在自由电子等离子体中 $epsilon < epsilon_0$。

在等离子体物理中我们常写 $omega_(p e)^2\/omega^2 equiv X$。因此折射率（A.24）为
#eqn("A.35")[$ n = sqrt(1 - X) . $]
这是联系 $omega$ 和 $k$ 的色散方程：
#eqn("A.36")[$ c = omega/k sqrt(1 - X) . $]
相速度和群速度为
#eqn("A.37")[$ v_p = omega/k = c/sqrt(1 - X) $]
#eqn("A.38")[$ v_g = (partial omega)/(partial k) = c sqrt(1 - X) . $]
在这种情况下相速度大于真空中的光速。由于群速度是能量传播速度，它不能超过光速。

当 $k$ 增大（短波长）时，色散方程趋近于自由空间中电磁波的方程 $omega = c k$，因为高频下电子的响应由于其有限惯性而减弱#footnote[即使在远高于电子等离子体频率的频率下，电磁波仍通过汤姆孙散射与电子相互作用，尽管很弱。汤姆孙散射是广泛使用的电离层非相干散射雷达背后的基本机制。]。在长波长极限（$k -> 0$）下，我们得到驻波等离子体振荡 $omega = omega_(p e)$。如果频率变得小于局地等离子体频率（$X > 1$），频率变为虚数。波不能传播进入这样的区域并被反射。等离子体频率被称为该波的截止，低于它波变为倏逝的#footnote[截止现象也用于电离层物理。发射频率逐渐增高的信号的电离层测高仪，通过测量不同频率信号从不同高度反射回来的时间延迟，来确定电离层等离子体密度的高度剖面。]。背景磁场中的冷等离子体波在第 4.3 节讨论，并在之后波–粒相互作用的讨论中广泛使用。
