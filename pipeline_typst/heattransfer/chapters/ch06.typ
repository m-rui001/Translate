#import "../template.typ": *
#import "../figures.typ": *

#part-page("III", "对流传热", "Convective Heat Transfer")

#ch[第 6 章　层流与湍流边界层]

#quote-block[
  在寒冷天气里，如果空气静止，我们受的寒意远不如刮风时那么强；因为无风时，我们的衣服以及缠在衣服里的空气会从身体吸热，这热量……使它们比周围空气更接近皮肤的温度。但在刮风时，这热量无法积聚；冷空气凭借它的冲击，既更快地冷却我们的衣服，又带走缠在衣服里的暖空气。\
  #align(right)[——约瑟夫·布莱克《热的一般效应》，约 1790 年代]
]

== 6.1　一些初步概念

约瑟夫·布莱克几个世纪前对热对流的描述听上去有些奇怪，却出人意料地准确。冷空气确实会扫走附着在热物体上的暖空气，也确实会取代暖空气。布莱克所说的“附着”，是我们在分析对流加热与冷却之前必须处理的一种流体力学过程。

本章的目标是预测各种情况下的 $h$ 与 $overline(h)$。第一步是了解流体如何从被它加热或冷却的物体周围流过，然后才能预测这些流体运动造成多少热流。

*流动边界层。* 流体流过物体时会粘附在物体上，速度从自由来流速度降到壁面处的零。这一变化发生在物体周围形成的薄层内，如图 6.1 所示。我们称这一层为边界层（b.l.）。边界层厚度 $delta$ 定义为：在表面上方该距离处，流体具有外部“自由来流”速度 $u_infinity$ 的 99%。边界层相对于物体尺寸通常非常薄。

#fig("6.1", [厚度为 $delta$ 的边界层。])
#fig("6.2", [路德维希·普朗特（1875–1953）。照片由 *Appl. Mech. Rev.* [6.1] 提供。])

路德维希·普朗特及其学生在 1904 年首次预测了边界层行为。我们先从平板上边界层厚度的有量纲函数方程开始：

$ delta = f n(u_infinity, rho, mu, x) $

其中 $x$ 是沿表面的距离，$rho$ 与 $mu$ 分别是流体密度与动力黏度。五个变量涉及 kg、m、s 三个量纲，因此有两个 $pi$ 组：

#eqn("6.1", $ delta/x = f n("Re"_x), quad "Re"_x equiv (rho u_infinity x)/mu = (u_infinity x)/nu $)

这里 $nu = mu\/rho$ 是运动黏度；$"Re"_x$ 称为雷诺数，表征惯性力与黏性力的相对影响，下标表示以什么长度为基础。普朗特的分析给出平表面、$u_infinity$ 为常数时式 (6.1) 的具体形式：

#eqn("6.2", $ delta/x = 4.92/sqrt("Re"_x) $)

因此，当雷诺数较大（约大于 1000）时，$delta\/x$ 将很小。除非常靠近前缘、流体速度很慢或黏度很高之外，这一条件通常满足。边界层越薄，对热流的阻力越小；布莱克所说“附着”的空气正是带走热量的流体。

#fig("6.3", [奥斯本·雷诺（1842–1912）及其层流–湍流转变实验。（引自曼彻斯特大学的一幅肖像局部。）])

雷诺数得名于奥斯本·雷诺，他在圆管内首次发现层流–湍流转变。他向平稳流动的水中注入墨水，发现当平均速度超过某一值后，墨线先摆动，再破碎成越来越无序的涡旋，最后完全混入水中，如图 6.3 的草图所示。转变时的平均速度 $(u_"av")_"crit"$ 只取决于管径 $D$、黏度 $mu$ 与密度 $rho$，于是只形成一个 $pi$ 组：

#eqn("6.3", $ "Re"_"critical" equiv (rho D (u_"av")_"critical")/mu $)

无论背景扰动多大，圆管层流保持稳定的最大雷诺数是 2100；在相当仔细的实验中，层流可维持到 $"Re" = 10000$；极其小心时可再提高一个数量级。但保证层流的临界值仍是 2100。

边界层中也有类似现象。图 6.4 显示锐缘平板上边界层的演化：在 $x_l$ 之前为层流，到 $x_u$ 之后才成为充分发展的湍流边界层：

#eqn("6.4", $ "Re"_"critical" = (u_infinity x_l)/nu $)

转变的起点与终点受自由来流湍流度、前缘形状、表面粗糙度以及声学或结构振动等影响。层流可能在 $"Re"_x > 30000$ 就破坏；风洞中转变通常始于 $2 times 10^5 < "Re"_x < 5 times 10^5$；精心实验可推迟到 $"Re"_x approx 2.8 times 10^6$，充分湍流到 $4 times 10^6$。这些数都对应平表面；若表面远离来流弯曲（如图 6.1），湍流可在更低雷诺数开始。转变区长度与层流区大致相当。湍流转变的这种不确定性给工程预测带来很大困难，第 6.9 节将进一步讨论。

#fig("6.4", [具有锐利前缘的长平表面上的边界层。])
#fig("6.5", [冷流体流过热平板时的热边界层。热边界层厚度 $delta_t$ 是外推厚度 $delta_t'$ 的几倍。])

*热边界层。* 当壁温 $T_w$ 不同于自由来流温度 $T_infinity$ 时，存在厚度为 $delta_t$ 的热边界层，如图 6.5 所示。把流体从壁面导走的热流与用对流换热系数表示的热流相等：

#eqn("6.5", $ -k_f (partial T)/(partial y)|_(y=0) equiv h (T_w - T_infinity) $)

其中 $k_f$ 是流体热导率。注意两点：第一，贴壁流体速度为零，因此傅里叶导热定律正确表达了壁面散热；第二，式 (6.5) 虽像第三类边界条件，却并非边界条件，它只是定义尚待确定的 $h$。写成无量纲形式：

#eqn("6.5a", $ (partial[(T_w - T)/(T_w - T_infinity)])/(partial(y\/L))|_(y\/L=0) = (h L)/k_f equiv "Nu"_L $)

其中 $L$ 是物体特征尺寸，例如平板长度或圆柱直径；$"Nu"_L$ 称为努塞尔数。沿表面某点 $x$ 处有 $"Nu"_x equiv h x\/k_f$。由图 6.5 立即看出努塞尔数的物理意义：

#eqn("6.6", $ "Nu"_L = L/(delta_t') $)

即努塞尔数与热边界层厚度成反比。努塞尔数得名于威廉·努塞尔，他在对流换热方面的工作与普朗特在流体力学方面的工作同样具有奠基性。

#fig("6.6", [恩斯特·kraft·威廉·努塞尔（1882–1957）。此照片由其学生 G. Lück 提供，摄于 1912 年凯塞尔山瀑布；努塞尔是登山爱好者。])

== 6.2　平表面上的层流不可压缩边界层

我们通过求解动量守恒与质量守恒方程来预测边界层流场。首先建立连续性方程。二维或三维速度场可写成

$ arrow(u) = u arrow(i) + v arrow(j) + w arrow(k) $

图 6.7 显示二维定常流动的流线，可用流函数 $psi(x, y) = "常数"$ 表示，每条曲线对应不同的流线。由于流线与速度矢量相切，没有流体穿过流线，两条相邻流线间的质量流量为

#eqn("6.7", $ d dot(m) = rho arrow(u) dot arrow(n) d A = rho d psi $)

在流线上取微元 $d A_s$，其法向 $arrow(n)_s$，法向面积对应 $arrow(n)_s d A_s = -d y arrow(i) + d x arrow(j)$。由质量流量为零得

#eqn("6.8", $ d dot(m) = -rho v d x + rho u d y = 0 $)

又沿流线 $psi(x, y) = "常数"$，所以 $d psi = (partial psi \/ partial x)_y d x + (partial psi \/ partial y)_x d y = 0$。比较可得流函数与速度的关系：

#eqn("6.10", $ v equiv -(partial psi)/(partial x)|_y, quad u equiv (partial psi)/(partial y)|_x $)

由混合偏导数相等可推出

#eqn("6.11a", $ (partial u)/(partial x) + (partial v)/(partial y) = 0 $)

这是不可压缩流动的二维连续性方程；三维形式为

#eqn("6.11b", $ nabla dot arrow(u) equiv (partial u)/(partial x) + (partial v)/(partial y) + (partial w)/(partial z) = 0 $)

#fig("6.7", [用流线（即 $psi$ 等值线）表示的定常、不可压缩二维流场。])
#fig("6.8", [均匀水平流场中的流线，$psi = u_infinity y$。])

#example("6.1", [均匀流的流函数])[
  流体以均匀速度 $u_infinity$ 沿 $x$ 方向运动。求流函数并检查其行为是否合理（图 6.8）。

  *解*　$u = u_infinity$、$v = 0$。由式 (6.10)，$u_infinity = (partial psi \/ partial y)_x$，$0 = -(partial psi \/ partial x)_y$，积分得

  $ psi = u_infinity y + f n(x) quad "和" quad psi = 0 + f n(y) $

  比较得 $f n(x) = "常数"$、$f n(y) = u_infinity y + "常数"$，所以 $psi = u_infinity y + "常数"$。这是一组等间距水平流线；取常数为零便得到图 6.8。
]

*动量守恒。* 黏性流动的动量方程是纳维–斯托克斯方程。这里只针对图 6.9 的二维不可压缩边界层作简化推导。考虑控制体中的微元 $A$，水平方向外力之和应等于 $x$ 方向动量流出率。外力为

$ (tau_(y x) + (partial tau_(y x))/(partial y) d y) d x - tau_(y x) d x + p d y - (p + (d p)/(d x) d x) d y = ((partial tau_(y x))/(partial y) - (d p)/(d x)) d x d y $

$x$ 方向动量净流出率为

$ (rho u^2 + (partial(rho u^2))/(partial x) d x) d y - rho u^2 d y + [u(rho v) + (partial(u rho v))/(partial y) d y] d x - u(rho v) d x = ((partial(rho u^2))/(partial x) + (partial(rho u v))/(partial y)) d x d y $

利用牛顿黏性剪应力定律 $tau_(y x) = mu (partial u)/(partial y)$，在密度与黏度近似常数的范围内，得到定常二维不可压缩边界层动量方程：

#eqn("6.12", $ (partial u^2)/(partial x) + (partial u v)/(partial y) = -1/rho (d p)/(d x) + nu (partial^2 u)/(partial y^2) $)

把式 (6.11a) 乘以 $u$ 并从式 (6.12) 左边减去，得到另一种形式：

#eqn("6.13", $ u (partial u)/(partial x) + v (partial u)/(partial y) = -1/rho (d p)/(d x) + nu (partial^2 u)/(partial y^2) $)

式 (6.13) 已包含以下边界层近似：$abs(partial u\/partial x) << abs(partial u\/partial y)$，即 $tau_(y x) >> tau_(x y)$；$v << u$，$y$ 方向动量可忽略；$p != f n(y)$，$y$ 方向压力梯度可忽略。

由边界层上方无黏性剪切区的伯努利方程 $p\/rho + u_infinity^2\/2 = "常数"$ 求导，得压力梯度与自由来流速度梯度的关系：

$ 1/rho (d p)/(d x) = -u_infinity (d u_infinity)/(d x) $

代入式 (6.13)：

#eqn("6.14", $ u (partial u)/(partial x) + v (partial u)/(partial y) = u_infinity (d u_infinity)/(d x) + nu (partial^2 u)/(partial y^2) $)

若流动中没有压力梯度，即 $u_infinity$ 与 $p$ 为常数（如流过平板的流动），则

#eqn("6.15", $ u (partial u)/(partial x) + v (partial u)/(partial y) = nu (partial^2 u)/(partial y^2) $)

*无压力梯度层流边界层的速度分布——精确解。* 普朗特的学生 H. 布拉修斯在第一次世界大战前给出了精确解。把流函数代入式 (6.15)，令

#eqn("6.17", $ psi(x, y) equiv sqrt(u_infinity nu x) f(eta), quad eta equiv sqrt(u_infinity/(nu x)) y $)

得到布拉修斯常微分方程：

#eqn("6.18", $ f (d^2 f)/(d eta^2) + 2 (d^3 f)/(d eta^3) = 0 $)
#eqn("6.19", $ u/u_infinity = (d f)/(d eta), quad v/sqrt(u_infinity nu/x) = 1/2 (eta (d f)/(d eta) - f) $)

边界条件为

#eqn("6.20", $ u(y=0)=0 quad "或" quad (d f)/(d eta)|_(eta=0)=0, quad u(y=infinity)=u_infinity quad "或" quad (d f)/(d eta)|_(eta=infinity)=1, quad v(y=0)=0 quad "或" quad f(eta=0)=0 $)

数值求解结果列于表 6.1，无量纲速度分量绘于图 6.10。$u$ 分量从壁面 $eta = 0$ 处的零增加到 $eta = 4.92$ 处的 $0.99 u_infinity$。因此边界层厚度为 $delta = 4.92 sqrt(nu x\/u_infinity)$，即式 (6.2)。

#tab("6.1", [无压力梯度平表面上边界层的精确速度分布。], [
#table(
  columns: (auto, auto, auto, auto, auto),
  stroke: 0.4pt + luma(180),
  inset: (x: 5pt, y: 2.6pt),
  align: center + horizon,
  table.header([$eta = y sqrt(u_infinity\/nu x)$], [$f(eta)$], [$u\/u_infinity = f'(eta)$], [$v sqrt(x\/nu u_infinity) = (eta f'-f)\/2$], [$f''(eta)$]),
  [0.00], [0.00000], [0.00000], [0.00000], [0.33206],
  [0.20], [0.00664], [0.06641], [0.00332], [0.33199],
  [0.40], [0.02656], [0.13277], [0.01322], [0.33147],
  [0.60], [0.05974], [0.19894], [0.02981], [0.33008],
  [0.80], [0.10611], [0.26471], [0.05283], [0.32739],
  [1.00], [0.16557], [0.32979], [0.08211], [0.32301],
  [2.00], [0.65003], [0.62977], [0.30476], [0.26675],
  [3.00], [1.39682], [0.84605], [0.57067], [0.16136],
  [4.00], [2.30576], [0.95552], [0.75816], [0.06424],
  [4.918], [3.20169], [0.99000], [0.83344], [0.01837],
  [6.00], [4.27964], [0.99898], [0.85712], [0.00240],
  [8.00], [6.27923], [1.00000], [0.86039], [0.00001],
)
])

#fig("6.10", [层流边界层中的无量纲速度分量。])
#fig("6.11", [式 (6.29) 的三次多项式拟合与精确边界层速度剖面的比较。注意近似结果在 $y = delta$ 处被强制取 $u\/u_infinity = 1$，而不是 0.99。])

*相似性概念。* 精确解表明 $u$ 可表示为单变量 $eta$ 的函数：

$ u/u_infinity = f'(eta) = f'(y sqrt(u_infinity/(nu x))) $

把式 (6.2) 代入可得

#eqn("6.21", $ f' = u/u_infinity = f n[y/delta(x)] $)

也就是说，不同 $x$ 处的速度剖面相对于边界层厚度具有相同形状，称为相似解。半无限体导热中也出现过同样的行为：热扰动区外缘处 $x\/sqrt(t)$ 总是同一数值（式 5.51）。相似性使得动量积分法等近似方法大为方便。

#example("6.2", [平板边界层厚度])[
  27 °C 空气以 1.5 m/s 吹过锐缘平表面。求距前缘 0.5 m 处的边界层厚度，并检验该处 $u >> v$ 的假设。取 $nu = 1.575 times 10^(-5) "m"^2\/"s"$。

  *解*　$"Re"_x = u_infinity x\/nu = 1.5(0.5)\/(1.575 times 10^(-5)) = 47619$，流动为层流。于是

  $ delta = 4.92 x/sqrt("Re"_x) = 4.92(0.5)/sqrt(47619) = 0.01127 "m" = 1.127 "cm" $

  $delta\/x = 1.127\/50 = 0.0225$。由表 6.1 取 $eta = 8$，$v = 0.8604 sqrt(nu u_infinity\/x) = 0.00591 "m/s"$，而 $u\/u_infinity -> 1$，所以 $v\/u approx 0.00394$。由于 $v$ 随 $x$ 减小而增大，非常靠近前缘时 $v << u$ 不成立，边界层近似本身失效。
]

*动量积分法。* 我们不必关心边界层内速度或温度剖面的细节，只关心壁面斜率：它们给出壁面剪应力 $tau_w = mu (partial u\/partial y)_(y=0)$ 与壁面热流 $q_w = -k (partial T\/partial y)_(y=0)$。因此可把边界层方程从 $y = 0$ 积分到 $y = delta$，得到较简单的常微分方程。取 $d p\/d x = 0$，积分式 (6.12)：

$ integral_0^delta (partial u^2)/(partial x) d y + integral_0^delta (partial(u v))/(partial y) d y = nu integral_0^delta (partial^2 u)/(partial y^2) d y $

在 $y = delta$ 处取 $u approx u_infinity$；并利用连续性方程积分得到的 $v_infinity = -integral_0^delta (partial u\/partial x) d y$，可得

#eqn("6.24", $ d/(d x) integral_0^(delta(x)) u(u - u_infinity) d y = -tau_w/rho $)

这就是积分形式的线性动量守恒。其无量纲形式为

#eqn("6.25", $ d/(d x)[delta integral_0^1 u/u_infinity (u/u_infinity - 1) d(y/delta)] = -tau_w/(rho u_infinity^2) equiv -1/2 C_f(x) $)

其中 $tau_w\/(rho u_infinity^2\/2)$ 称为局部摩擦系数 $"C"_f$。布拉修斯精确解也精确满足式 (6.25)，但积分法的目的在于：即使没有精确解，也可通过假定速度剖面来近似求解。

假设相似解 $u\/u_infinity = f n(y\/delta)$，并满足四个条件：

#eqn("6.26", $ u/u_infinity = 0 quad ("在" y/delta = 0), quad u/u_infinity approx 1 quad ("在" y/delta = 1), quad (partial u)/(partial y) approx 0 quad ("在" y/delta = 1) $)

再加上在壁面处由式 (6.15) 得

#eqn("6.27", $ (partial^2 u)/(partial y^2) = 0 quad ("在" y/delta = 0) $)

用三次多项式拟合：

$ u/u_infinity = a + b (y/delta) + c (y/delta)^2 + d (y/delta)^3 $

代入四个条件，得 $a = 0$、$b = 3\/2$、$c = 0$、$d = -1\/2$，即

#eqn("6.29", $ u/u_infinity = 3/2 (y/delta) - 1/2 (y/delta)^3 $)

它与精确剖面最大误差为 8%（图 6.11）。把式 (6.29) 代入式 (6.25) 积分：

#eqn("6.30", $ -d/(d x)[delta (39/280)] = -nu/(u_infinity delta) (3/2) $)

结合 $x = 0$ 时 $delta = 0$，解得

#eqn("6.31a", $ delta^2 = 280/13 (nu x)/u_infinity $)
#eqn("6.31b", $ delta/x = 4.64/sqrt("Re"_x) $)

函数形式正确，常数只比精确值低 5.6%。

*摩擦系数。* 由壁面剪应力 $tau_w = mu (partial u\/partial y)|_(y=0)$ 得

#eqn("6.32", $ tau_w = 0.332 mu u_infinity/x sqrt("Re"_x) $)

积分法给出系数为 0.323，而非 0.332。局部摩擦系数为

#eqn("6.33", $ C_f(x) = tau_w/(rho u_infinity^2/2) = 0.664/sqrt("Re"_x) $)

按长度 $L$ 平均的摩擦系数为

$ overline(tau)_w = 1/L integral_0^L tau_w d x = (1.328 rho u_infinity^2)/2 sqrt(nu/(u_infinity L)) $

所以

#eqn("6.34", $ overline(C)_f = overline(tau)_w/(rho u_infinity^2/2) = 1.328/sqrt("Re"_L) $)

$C_f(x)$ 在前缘趋于无穷，意味着要立即阻止最先接触平板的流体需要无限剪应力；实际上边界层近似在前缘附近失效。条件是 $x > 600 nu\/u_infinity$，即 $"Re"_x > 600$；例 6.2 中约 $x > 6 "mm"$。

#example("6.3", [平均剪应力与摩擦系数])[
  对例 6.2 的平表面，若总长 $L = 0.5 "m"$，求平均剪应力与总摩擦系数，并与后缘处剪应力比较；求 $tau_w = overline(tau)_w$ 的位置及边界层理论适用的表面比例。

  *解*　$overline(C)_f = 1.328\/sqrt(47619) = 0.00609$，

  $ overline(tau)_w = (rho u_infinity^2/2) overline(C)_f = 1.177(1.5)^2/2 (0.00609) = 0.00806 "N/m"^2 $

  后缘处 $C_f(L)$ 为此平均值的一半，故 $tau_w(L) = 0.5 overline(tau)_w$。令局部值等于平均值：$0.664\/sqrt(x) = 1.328\/sqrt(0.5)$，得 $x = 1\/8 "m"$，即 $x\/L = 1\/4$。边界层近似在 $x > 600 nu\/u_infinity = 0.0063 "m"$ 成立，故几乎整个 0.5 m 表面（99%）都可用上述分析。
]

== 6.3　能量方程

*推导。* 现在需要把导热方程扩展到有流体运动的情形，再求边界层中的温度场，并用傅里叶定律求 $h$：

#eqn("6.35", $ h = q/(T_w - T_infinity) = -k/(T_w - T_infinity) (partial T)/(partial y)|_(y=0) $)

#fig("6.9", [二维不可压缩边界层中作用的力。])
#fig("6.12", [热流与水流场中的控制体。])

图 6.12 中控制体含运动流体 $arrow(u)(x, y, z)$。作如下近似：压力变化不足以影响热力学性质；密度变化只由温度引起且足够小，流动近似不可压缩；温度变化不足以显著改变 $k$ 与 $mu$；势能与动能变化相对热能为小；黏性耗散不足以显著加热流体。对控制体写能量守恒：

#eqn("6.36", $ d/(d t) integral_R rho hat(u) d R = -integral_S (rho hat(h)) arrow(u) dot arrow(n) d S - integral_S (-k nabla T) dot arrow(n) d S + integral_R dot(q) d R $)

其中第二项是内能与流动功流出率，第三项是净导热率，第四项是内热源。应用高斯定理，因被积函数恒为零：

$ (partial(rho hat(u)))/(partial t) + nabla dot (rho arrow(u) hat(h)) - nabla dot k nabla T - dot(q) = 0 $

在忽略压力影响时 $d(rho hat(u)) approx d(rho hat(h))$，整理得

#eqn("6.37", $ rho c_p (partial T)/(partial t + arrow(u) dot nabla T) = k nabla^2 T + dot(q) $)

更准确地说，上式括号中分别是能量储存与焓对流项，右边分别是导热与内热源。括号中的量称为物质导数：

#eqn("6.38", $ (partial T)/(partial t) + arrow(u) dot nabla T = (partial T)/(partial t) + u (partial T)/(partial x) + v (partial T)/(partial y) + w (partial T)/(partial z) equiv (D T)/(D t) $)

在定常二维、无内热源的边界层中：

#eqn("6.39", $ u (partial T)/(partial x) + v (partial T)/(partial y) = alpha ((partial^2 T)/(partial x^2) + (partial^2 T)/(partial y^2)) $)

因边界层中 $partial^2 T\/partial x^2 << partial^2 T\/partial y^2$，得边界层能量方程：

#eqn("6.40", $ u (partial T)/(partial x) + v (partial T)/(partial y) = alpha (partial^2 T)/(partial y^2) $)

*$nu = alpha$ 时的热质类比。* 令 $Theta = (T - T_w)\/(T_infinity - T_w)$，动量方程与能量方程具有相同形式：

#eqn("6.41", $ u (partial(u/u_infinity))/(partial x) + v (partial(u/u_infinity))/(partial y) = nu (partial^2(u/u_infinity))/(partial y^2) $)

#eqn("6.42", $ u (partial Theta)/(partial x) + v (partial Theta)/(partial y) = alpha (partial^2 Theta)/(partial y^2) $)

两者边界条件也相同。因此若 $nu = alpha$，必有 $(T - T_w)\/(T_infinity - T_w) = f'(eta)$。代入式 (6.5) 得

#eqn("6.43", $ ("Nu"_x = h x/k) = 0.33206 sqrt("Re"_x) quad (nu = alpha) $)

通常，使用式 (6.43) 或其他强制对流公式时，物性应在膜温 $T_f = (T_w + T_infinity)\/2$ 下取值。

#example("6.4", [水的平板平均热流])[
  15 atm、440 K 的水以 2 m/s 流过 0.06 m 长的平板加热器，壁温 460 K。求平均热流密度。

  *解*　在 $T_f = 450 "K"$ 时 $nu = 1.725 times 10^(-7) "m"^2\/"s"$、$alpha = 1.724 times 10^(-7) "m"^2\/"s"$，故 $nu approx alpha$，可用式 (6.43)。平均热流

  $ overline(q) = 1/L integral_0^L h Delta T d x = (0.332 k Delta T)/L integral_0^L sqrt(u_infinity/(nu x)) d x = 2 (0.332 k/L sqrt("Re"_L)) Delta T $

  取 $k = 0.674 "W/m·K"$，得 $overline(q) = 124604 "W/m"^2 approx 125 "kW/m"^2$。它是后缘局部热流的两倍。
]

== 6.4　普朗特数与边界层厚度

*量纲分析。* 由动量方程 (6.15)、能量方程 (6.40)、式 (6.35) 及边界条件，应有 $h = f n(nu, alpha, k, x, u_infinity)$。强制对流中 $h$ 与 $Delta T$ 无关，故略去温差。六个变量涉及 J/K、m、s 三个量纲，得到三个无量纲组：

$ Pi_1 = h x/k equiv "Nu"_x, quad Pi_2 = rho u_infinity x/mu equiv "Re"_x, quad Pi_3 = (mu c_p)/k = nu/alpha equiv "Pr" $

因此

#eqn("6.44", $ "Nu"_x = f n("Re"_x, "Pr") $)

式 (6.43) 是 $"Pr" = 1$ 的特例，其形式与式 (6.44) 一致。

#fig("6.13", [存在速度或温度梯度时气体中的动量与能量传递。])

*$mu$ 与 $k$ 的分子运动论。* 图 6.13 中分子平均自由程为 $ell$。通过 $y$ 平面的分子质量通量正比于 $rho C$，$C$ 是平均分子速率，且 $C >> u, v$。于是剪应力

$ tau_(y x) = C_1 (rho C)(ell (d u)/(d y)) = mu (d u)/(d y) $

同样，热流 $q_y = C_2 (rho c_v C)(ell (d T)/(d y)) = -k (d T)/(d y)$。因此 $mu = C_1 rho C ell$，$nu = C_1 C ell$，$k = C_2 rho c_v C ell$，$alpha = C_2 C ell\/gamma$，其中 $gamma = c_p\/c_v$。所以气体中 $"Pr" = nu\/alpha$ 是量级为 1 的常数。更详细的气体分子运动论给出：单原子气体 $"Pr" = 2\/3$；室温下振动未激发的双原子气体 $"Pr" = 5\/7$；分子越复杂，$"Pr"$ 越接近 1；最简单分子的 $"Pr"$ 对温度最不敏感。

液体中动量与能量传递机制复杂得多：非金属液体 $"Pr"$ 约 $1~10$；液态金属 $"Pr"$ 约 $10^(-2)$ 或更小；结构复杂的长链油类 $"Pr"$ 可达 $10^5$；液体中 $"Pr"$ 对温度远比气体敏感，常随温度升高而迅速下降。因此 $"Pr"$ 可横跨近八个数量级，它仍是分子传热与动量传递机制的结果。

*边界层厚度与普朗特数。* 当 $"Pr" = 1$ 时，平表面上无量纲速度与温度剖面相同，故 $delta = delta_t$。还可推出：$"Pr" > 1$ 时 $delta > delta_t$；$"Pr" < 1$ 时 $delta < delta_t$。因为高黏度 $nu$ 导致速度边界层厚，而高热扩散率 $alpha$ 导致热边界层厚。由于两个控制方程除 $alpha$ 与 $nu$ 外完全相同，应有

$ delta_t/delta = f n(nu/alpha "（仅此）") $

令 $phi equiv delta_t\/delta$，则

#eqn("6.46", $ phi = "仅随" "Pr" "单调递减的函数" $)

$phi$ 与 $x$ 无关这一点将极大简化积分法求 $h$。

== 6.5　平表面上层流不可压缩流动的换热系数

*能量方程的积分法。* 把边界层能量方程 (6.40) 从 $0$ 积分到 $delta_t$，利用连续性方程，可得积分形式：

#eqn("6.47", $ d/(d x) integral_0^(delta_t) u(T - T_infinity) d y = q_w/(rho c_p) $)

它表示边界层流动带走热能的速率等于壁面传入边界层的热量。

*温度剖面的近似。* 已知壁面与边界层外缘温度，且剖面在 $y = delta_t$ 处平滑过渡到 $T_infinity$，所以该处 $partial T\/partial y = 0$；在壁面处由式 (6.40) 得 $partial^2 T\/partial y^2 = 0$。四个无量纲条件为

#eqn("6.48", $ (T-T_infinity)/(T_w-T_infinity) = 1 quad ("在" y\/delta_t=0), quad = 0 quad ("在" y\/delta_t=1) $)
$ (partial[(T-T_infinity)\/ (T_w-T_infinity)])/(partial(y\/delta_t)) = 0 quad ("在" y\/delta_t=1), quad (partial^2[(T-T_infinity)\/ (T_w-T_infinity)])/(partial(y\/delta_t)^2) = 0 quad ("在" y\/delta_t=0) $

用三次多项式拟合：

#eqn("6.49", $ (T - T_infinity)/(T_w - T_infinity) = a + b (y/delta_t) + c (y/delta_t)^2 + d (y/delta_t)^3 $)

代入四个条件得 $a = 1$、$b = -3\/2$、$c = 0$、$d = 1\/2$，所以

#eqn("6.50", $ (T - T_infinity)/(T_w - T_infinity) = 1 - 3/2 (y/delta_t) + 1/2 (y/delta_t)^3 $)

*层流边界层中的热流。* 把式 (6.50) 与速度剖面 (6.29) 代入积分能量方程 (6.47)，得

#eqn("6.51", $ u_infinity (T_w - T_infinity) d/(d x)[delta_t integral_0^1 u/u_infinity ((T-T_infinity)/(T_w-T_infinity)) d(y/delta_t)] = -(alpha(T_w-T_infinity))/delta_t (partial[(T-T_infinity)\/(T_w-T_infinity)])/(partial(y/delta_t))|_(y\/delta_t=0) $)

令 $phi = delta_t\/delta$、$eta = y\/delta_t$，在 $delta_t <= delta$ 的假设下可得

#eqn("6.52", $ delta_t d/(d x)[delta_t (3/20 phi - 3/280 phi^3)] = (3 alpha)/(2 u_infinity) $)

分离变量并以 $x = 0$ 时 $delta_t = 0$ 积分：

#eqn("6.53", $ delta_t = sqrt((3 alpha x)/u_infinity) / sqrt(3/20 phi - 3/280 phi^3) $)

配合积分法的 $delta = 4.64 x\/sqrt("Re"_x)$，得

#eqn("6.54", $ delta_t/delta = 1/(1.025 "Pr"^(1\/3) [1 - (delta_t^2\/(14 delta^2))]^(1\/3)) approx 1/(1.025 "Pr"^(1\/3)) $)

图 6.14 将其与 Pohlhausen 1921 年的精确解比较：$"Pr" >= 0.3$ 时误差小于 0.4%。更简单的精确近似为

#eqn("6.55", $ delta_t/delta = "Pr"^(-1\/3) quad ("Pr" >= 0.6) $)

对气体与非金属液体（$"Pr" >= 0.67$）上式很准确；液态金属 $"Pr"$ 为 0.005~0.05，此时图 6.14 给出 $3 < delta_t\/delta < 9$，积分假设完全失效。

#fig("6.14", [壁温恒定时精确解与近似解给出的普朗特数对边界层厚度比的影响。])

用傅里叶定律，

#eqn("6.56", $ q = -k (partial T)/(partial y)|_(y=0) = -k (T_w - T_infinity)/delta_t (partial[(T-T_infinity)\/(T_w-T_infinity)])/(partial(y\/delta_t))|_(y\/delta_t=0) $)

代入式 (6.50) 得

#eqn("6.57", $ q = 3/2 k (T_w-T_infinity)/delta_t, quad h = (3 k)/(2 delta_t) = 3/2 (k/delta)(delta/delta_t) $)

可见热边界层越薄，$h$ 越大。代入式 (6.54)、(6.31b)：

$ "Nu"_x = (3/2) (sqrt("Re"_x)/(4.64 times 1.025)) "Pr"^(1\/3) = 0.3314 "Re"_x^(1\/2) "Pr"^(1\/3) $

该式非常接近 Pohlhausen 精确解：

#eqn("6.58", $ "Nu"_x = 0.332 "Re"_x^(1\/2) "Pr"^(1\/3) quad ("Pr" >= 0.6) $)

对 $"Pr" >= 0.6$ 误差小于 2%，对 $0.6 <= "Pr" <= 2$ 误差小于 1%。适用于恒壁温层流二维平板边界层。

*其他层流边界层换热关系式。*

高 $"Pr"$ 极限：

#eqn("6.59", $ "Nu"_x -> 0.3387 "Re"_x^(1\/2) "Pr"^(1\/3), quad "Pr" -> infinity $)

对 $"Pr" >= 2$ 误差小于 1%。

低 $"Pr"$ 极限：此时 $delta_t >> delta$，热边界层内几乎处处 $u = u_infinity$，黏性影响可忽略（图 6.15）。问题变为 $h = f n(k, x, u_infinity, rho c_p)$，只有两个 $pi$ 组：$"Nu"_x = h x\/k$ 与 $Pi_2 = "Re"_x "Pr" = u_infinity x\/alpha$，后者称为佩克莱数 $"Pe"_x$：

#eqn("6.61", $ "Pe"_x equiv (u_infinity x)/alpha = (rho c_p u_infinity Delta T)/(k Delta T) = "边界层内流体的热容率"/"边界层的轴向导热率" $)

只要 $"Pe"_x$ 足够大，$partial^2 T\/partial x^2 << partial^2 T\/partial y^2$ 就成立；当 $"Pe"_x << 100$ 时边界层解不适用。低 $"Pr"$ 极限为

#eqn("6.62", $ "Nu"_x -> sqrt("Pe"_x\/pi) = 0.565 "Pe"_x^(1\/2), quad "Pr" -> 0 $)

对 $"Pr" <= 0.05$ 精确解比该式最多大 20%，且需 $"Pe"_x > 100$。

图 6.15 低 Pr 液体中的层流边界层。速度边界层太薄，使得热边界层内几乎处处 $u approx u_infinity$。

适用于任意 $"Pr"$ 的经验关联式（Churchill 与 Ozoe）：

#eqn("6.63", $ "Nu"_x = (0.339 "Re"_x^(1\/2) "Pr"^(1\/3))/[1 + (0.0468/"Pr")^(2\/3)]^(1/4) quad ("Pe"_x > 100, T_w = "常数") $)

该式相当准确，并在高低 Pr 极限分别趋近式 (6.59) 与 (6.62)。

*前段未加热的边界层。* 若加热区从前缘后方 $x_0$ 处开始（图 6.16），积分法给出

#eqn("6.64", $ "Nu"_x = (0.332 "Re"_x^(1\/2) "Pr"^(1\/3))/[1 - (x_0/x)^(3\/4)]^(1\/3) quad (x > x_0, "Pr" >= 0.6, T_w = "常数") $)

#fig("6.16", [前缘存在未加热区的边界层。])

*平均换热系数。* 对恒壁温问题，$overline(h)$ 定义为

#eqn("6.65", $ overline(h) equiv overline(q)/(Delta T) = 1/(Delta T)[1/L integral_0^L q d x] = 1/L integral_0^L h(x) d x $)

对恒热流问题：

#eqn("6.66", $ overline(h) equiv q/overline(Delta T) = q/[1/L integral_0^L Delta T(x) d x] $)

用它定义 $"Nu"_L$。对 $x_0 = 0$ 的恒温平板：

#eqn("6.67", $ overline(h) = 1/L integral_0^L k/x "Nu"_x d x = (0.332 k "Pr"^(1\/3))/L sqrt(u_infinity/nu) integral_0^L (d x)/sqrt(x) = 0.664 "Re"_L^(1\/2) "Pr"^(1\/3)(k/L) $)

于是层流时 $overline(h) = 2 h(x = L)$，且

#eqn("6.68", $ "Nu"_L = (overline(h) L)/k = 0.664 "Re"_L^(1\/2) "Pr"^(1\/3) quad ("Pr" >= 0.6, T_w = "常数") $)

液态金属在式 (6.62) 相同条件下：

#eqn("6.69", $ "Nu"_L = 1.13 "Pe"_L^(1\/2) $)

*适用范围与性质影响。* 上述结果限于二维、不可压缩、层流平板边界层，且速度不太高：$"Re"_x$ 或 $"Re"_L$ 不超过湍流转变值；马赫数 $"Ma" equiv u_infinity\/"声速" < 0.3$；埃克特数 $"Ec" equiv u_infinity^2\/[c_p(T_w - T_infinity)] << 1$，使黏性耗散可忽略。它们满足

#eqn("6.70", $ h "或" overline(h) prop x^(-1\/2) "或" L^(-1\/2), k^(2\/3), (rho u_infinity)^(1\/2), c_p^(1\/3), mu^(-1\/6) $)
$ "Nu"_x "或" "Nu"_L prop x^(1\/2) "或" L^(1\/2), k^(-1\/3), (rho u_infinity)^(1\/2), c_p^(1\/3), mu^(-1\/6) $

所以 $h -> infinity$、$"Nu"_x -> 0$ 于前缘；但前缘附近边界层描述失效，$h$ 实际不会无穷大。物性若随温度变化，只要在膜温 $T_f = (T_w + T_infinity)\/2$ 下取值，结果通常相当准确。

#example("6.5", [风洞中的平板加热])[
  20 °C、15 m/s 的空气流过长 0.5 m、宽 0.5 m 的 110 °C 等温蒸汽加热板。求平均换热系数、总传热量，以及后缘的 $h$、$delta_t$、$delta$。

  *解*　在 $T_f = 65 °"C"$ 下 $"Pr" = 0.703$，$"Re"_L = 15(0.5)\/(1.95 times 10^(-5)) = 384600$，故 $"Nu"_L = 0.664 "Re"_L^(1\/2) "Pr"^(1\/3) = 366.2$，$overline(h) = 366.2(0.0292)\/0.5 = 21.4 "W/m"^2 "K"$。总热流 $Q = overline(h) A Delta T = 21.4(0.5)^2(110-20) = 482 "W"$。后缘 $h = overline(h)\/2 = 10.7 "W/m"^2 "K"$。$delta = 4.92(0.5)\/sqrt(384600) = 3.97 "mm"$；$delta_t = delta\/sqrt(3) "Pr"^(1\/3)$（按式 6.55 取 $delta "Pr"^(-1\/3)$），约 $4.46 "mm"$。$delta_t\/L = 0.0089$。
]

*恒壁面热流问题。* 若给定热流 $q_w$ 而非壁温，需求 $T_w$。精确结果可由下式表示到 1% 精度：

#eqn("6.71", $ "Nu"_x = 0.4587 "Re"_x^(1\/2) "Pr"^(1\/3) quad ("Pr" >= 0.7) $)

平均温差为

#eqn("6.72", $ overline(T_w - T_infinity) = (q_w L/k)/(0.688 "Re"_L^(1\/2) "Pr"^(1\/3)) $)

即 $"Nu"_L = 0.688 "Re"_L^(1\/2) "Pr"^(1\/3)$。对任意 Pr，Churchill 与 Ozoe 的修正式为

#eqn("6.73", $ "Nu"_x = (0.464 "Re"_x^(1\/2) "Pr"^(1\/3))/[1 + (0.0205/"Pr")^(2\/3)]^(1/4) quad ("Pe"_x > 100, q_w = "常数") $)

#example("6.6", [恒热流加热板温度])[
  15 °C、1.8 m/s 的空气流过 0.6 m 长加热板，热流密度 420 W/m²；壁面不得超过约 110 °C。求最高与平均板温，是否安全？

  *解*　在约 50 °C 物性下，由式 (6.71)

  $ Delta T_max = (q L/k)/(0.4587 "Re"_L^(1\/2) "Pr"^(1\/3)) = (420(0.6)\/0.0281)/(0.4587 [0.6(1.8)\/1.797 times 10^(-5)]^(1\/2)(0.705)^(1\/3)) = 89.6 "K" $

  最高壁温为 $15 + 89.6 = 104.6 °"C"$，接近但低于 110 °C，故安全。由式 (6.72)，平均温差 $Delta overline(T) = (0.4587\/0.6795) Delta T_max = 60.5 "K"$，平均壁温 $75.5 °"C"$。
]

== 6.6　雷诺–科尔本类比

分子尺度上，动量与能量传递机制非常相似，层流热边界层与速度边界层以相似方式发展。等温壁层流边界层中，两者差异最终只归结为普朗特数。因此可问：传热速率与壁面剪应力是否也通过 Pr 相联系？比较式 (6.33) 与式 (6.58)：

#eqn("6.74", $ ("Nu"_x)/("Re"_x "Pr"^(1\/3)) = 0.332 sqrt("Re"_x) $)

右端恰为 $C_f\/2$。这就是传热与动量传递之间的雷诺–科尔本类比。

通常用斯坦顿数表达：

#eqn("6.75", $ "St" equiv ("Nu"_x)/("Re"_x "Pr") = h/(rho c_p u_infinity) $)

其物理意义是

#eqn("6.76", $ "St" = (h Delta T)/(rho c_p u_infinity Delta T) = "实际热流密度"/"最大可能焓变化" $)

于是雷诺–科尔本类比可写成

#eqn("6.77", $ "St" "Pr"^(2\/3) = C_f/2 $)

该式可直接由传热测量推断剪应力，或反之。但若把恒热流壁的式 (6.71) 代入：

#eqn("6.78", $ ("Nu"_x)/("Re"_x "Pr"^(1\/3)) = 0.4587 sqrt("Re"_x) != C_f/2 = 0.332 sqrt("Re"_x) $)

类比不成立，因为恒热流壁与恒温壁上层流热边界层的增长率不同。压力梯度或液态金属（极低 Pr）也可使类比失效。湍流中湍动传递热与动量对壁面边界条件不那么敏感，因此雷诺–科尔本类比在湍流中适用得更广（第 6.8 节将给出更一般形式）。雷诺 1874 年提出该类比，后来 Colburn 在 1933 年正式引入 Pr 的依赖关系。

== 6.7　湍流边界层

*湍流。* 英国流体力学家里查森用一首打油诗描述湍流：

#quote-block[
  大涡生出小涡，\
  小涡以自身速度为食。\
  小涡又生出更小涡，\
  如此直至黏性。
]

可把流体湍动看作涡旋谱：动能从大涡逐级传递到小涡，最终由黏性剪切耗散。围绕树站立的感受、北美大平原上的尘卷风、卫星云图中的气旋涡旋，都体现这种从大陆尺度到毫米、微米尺度的级联。

#fig("6.17", [湍流管流中 $u$ 等量的脉动。])

在充分发展的湍流管流中，大涡尺度可达管半径的一部分，小至微米；靠近壁面时速度和涡强度必须趋于零。图 6.17 显示速度随位置与时间的脉动。局部时均值定义为

#eqn("6.79", $ overline(u) equiv 1/T_u integral_0^(T_u) u d t $)

其中 $T_u$ 远大于典型脉动周期。若 $u = overline(u) + u'$，$u'$ 是脉动幅度，则 $overline(u') = 0$。湍流涡尺度可用两个相距很近的速度探头测相关得到；普朗特还提出混合长度 $ell$，表示流体质团在两次相互作用间移动的平均距离，基本相当于典型湍流涡的尺寸，类似但远大于分子平均自由程。

#fig("6.18", [层流或湍流中的剪应力 $tau_(y x)$。])

湍流剪应力来源于与分子黏性类似的动量交换。把分子尺度公式 (6.45a) 中的平均自由程换成混合长度、分子速率换成流体微团垂直瞬时速度 $v = overline(v) + v'$，速度脉动换成 $u' = ell (partial overline(u)\/partial y)$，即得

#eqn("6.82", $ tau'_(y x) = ("常数") [rho (overline(v) + v')] u' $)

由纳维–斯托克斯方程严格推导可得常数为 $-1$。时均后：

#eqn("6.84", $ overline(tau)'_(y x) = -rho overline(v' u') $)

总时均剪应力为平均流与湍流贡献之和：

#eqn("6.85c", $ tau_(y x) = mu (partial overline(u))/(partial y) - rho overline(v' u') = rho (nu + epsilon_m)(partial overline(u))/(partial y) $)

其中

#eqn("6.87", $ epsilon_m = ell^2 abs((partial overline(u))/(partial y)) $)

是动量涡扩散率。

*近壁湍流。* 与传热有关的主要是壁面附近。近壁区 $y\/delta < 0.2$ 时平均速度很小，对流项可忽略，$partial tau_(y x)\/partial y approx 0$，总剪应力近似等于壁面剪应力：

#eqn("6.91", $ tau_w approx tau_(y x) = rho (nu + epsilon_m)(partial overline(u))/(partial y) $)

于是近壁速度剖面只由 $tau_w, rho, nu, y$ 决定：

#eqn("6.93", $ u/u^* = f n(u^* y/nu) $)

其中 $u^* equiv sqrt(tau_w/rho)$ 称为摩擦速度，是边界层内湍流脉动的特征速度。积分式 (6.91) 得

#eqn("6.94", $ u(y) = tau_w/rho integral_0^y (d y)/(nu + epsilon_m) $)

测量表明小 $y$ 时 $ell = kappa y$（$y\/delta < 0.2$），$kappa = 0.41$ 为冯·卡门常数。

*黏性底层。* 极靠近壁面时 $ell$ 很小，$epsilon_m << nu$，湍流剪应力相对黏性剪应力可忽略，积分得线性速度剖面：

#eqn("6.96", $ u(y) approx (tau_w/rho)(y/nu) = (u^*)^2 y/nu $)

实验表明 $u^* y\/nu < 7$ 时成立。黏性底层厚度约几十到几百微米，是湍流边界层热阻的主要部分，因此即使很小的壁面粗糙度也会破坏热底层、显著降低热阻，同时增大壁面剪应力。

*对数层。* 离壁较远处 $ell$ 较大，湍流剪应力占主导：

#eqn("6.97", $ tau_w approx rho epsilon_m (partial u)/(partial y) = rho ell^2 abs((partial u)/(partial y)) (partial u)/(partial y) $)

假设速度梯度为正，积分得

#eqn("6.100", $ u(y) = u^(*) / kappa ln y + "常数" $)

实验确定常数后：

#eqn("6.101", $ u(y)/u^* = 1/kappa ln(u^* y/nu) + B, quad B approx 5.5 $)

称为对数律，适用于 $u^* y\/nu > 30$ 且 $y\/delta < 0.2$。在 $7 < u^* y\/nu < 30$ 的缓冲层内，需要用更复杂的公式衔接黏性底层与对数层；外层（$y\/delta > 0.2$）混合长度近似为常数 $ell approx 0.09 delta$。

#fig("6.19", [式 (6.111) 与空气实验数据的比较（数据来自多位研究者 [6.26–6.30]），包含恒 $T_w$ 与恒 $q_w$ 数据。$u'_r$ 为自由来流湍流脉动均方根 [6.6]。])

*摩擦系数。* White 给出适用于任意 $"Re"_x$、精度 1–2% 的公式：

#eqn("6.102", $ C_f(x) = 0.455 / [ln(0.06 "Re"_x)]^2 $)

== 6.8　湍流边界层中的传热

湍流热边界层与速度边界层一样有内层与外层，且结束于湍流消失、自由来流均匀处，因此两者厚度相同。这似乎说明 Pr 不影响湍流传热，但实际上 Pr 决定近壁底层中的行为，那里分子黏性与导热仍控制传递。

*湍流的雷诺–科尔本类比。* Boussinesq 在 1877 年引入动量涡扩散率，相应地可写出湍流热流：

#eqn("6.103", $ q = -rho c_p (alpha + epsilon_h) (partial overline(T))/(partial y) $)

定义湍流普朗特数

#eqn("6.104", $ "Pr"_t equiv epsilon_m/epsilon_h $)

则

#eqn("6.105", $ q = -rho c_p (nu/"Pr" + epsilon_m/"Pr"_t) (partial overline(T))/(partial y) $)

$"Pr"$ 是流体物性；气体 $"Pr" approx 1$ 且对温度很不敏感，非金属液体可达远大于 1 且强依赖温度。$"Pr"_t$ 更属于流场，通常接近 1、在 2 倍以内，非金属流体常约 0.85。

时均能量方程为

#eqn("6.106", $ rho c_p (overline(u) (partial overline(T))/(partial x) + overline(v) (partial overline(T))/(partial y)) = -(partial q)/(partial y) = partial/(partial y)[rho c_p (nu/"Pr" + epsilon_m/"Pr"_t)(partial overline(T))/(partial y)] $)

近壁对流项可忽略，$q approx q_w$，积分得

#eqn("6.108", $ (T_w - T(y))/(q_w/(rho c_p u^*)) = cases("Pr"(u^* y/nu) & "热底层", 1/kappa ln(u^* y/nu) + A("Pr") & "热对数层") $)

热底层延伸到 $u^* y\/nu < 7$，随后过渡到热对数层（$u^* y\/nu > 30$ 至 $y\/delta < 0.2$）。$A("Pr")$ 反映近壁热阻，对 $"Pr" >= 0.5$ 的近似拟合为

#eqn("6.109", $ A("Pr") approx 12.7 "Pr"^(2\/3) - 7.2 $)

把对液对数律 (6.101) 从热对数律 (6.108) 中减去，在外缘近似 $T(y) approx T_infinity$、$u(y) approx u_infinity$，并用 $u^*\/u_infinity = sqrt(C_f\/2)$，得

#eqn("6.110e", $ q_w/[(rho c_p u_infinity)(T_w - T_infinity)] = (C_f\/2)/(1 + [A("Pr") - B] sqrt(C_f\/2)) $)

左端即斯坦顿数。代入 $B = 5.5$ 与 $A("Pr")$，得到湍流雷诺–科尔本类比：

#eqn("6.111", $ "St" = ("Nu"_x)/("Re"_x "Pr") = (C_f\/2)/(1 + 12.7 ("Pr"^(2\/3) - 1) sqrt(C_f\/2)) quad ("Pr" >= 0.5) $)

此式可与式 (6.102) 或实测 $C_f$ 配合计算局部换热系数，对恒 $T_w$ 或恒 $q_w$ 都有效，适用于光滑壁、零或缓和压力梯度。分母中的 $12.7("Pr"^(2\/3) - 1)$ 项反映底层热阻；粗糙壁会破坏底层，需换用粗糙度修正（见第 7.3 节）。图 6.19 中 328 个空气数据点有 326 个落在 ±15% 内；标准偏差 ±5.5%，95% 置信区间约为 ±11%。

*局部湍流换热的幂律关系式。* 对气体（恒温板）：

#eqn("6.112", $ "Nu"_x = 0.0296 "Re"_x^(0.8) "Pr"^(0.6) quad ("气体") $)

对非金属液体（水、油，$"Pr"$ 至 85）：

#eqn("6.113", $ "Nu"_x = 0.032 "Re"_x^(0.8) "Pr"^(0.43) quad ("非金属液体") $)

两式都适用于恒 $T_w$ 或恒 $q_w$。液体物性变化较大时，可将右端乘以 $(Pr_infinity\/Pr_w)^(1\/4)$；气体可乘以 $(T_infinity\/T_w)^(0.4)$。

#example("6.7", [驱逐舰船首的湍流换热])[
  驱逐舰以 5 节（$u_infinity = 2.572 "m/s"$）从 24 °C 河口水域驶入 10 °C 海洋，求距船首 1 m 处的 $C_f$ 与 $h$。假设船体金属暂维持河水温度，物性取 $T_f = 17 °"C"$：$nu = 1.085 times 10^(-6)$、$k = 0.5927$、$rho = 998.8$、$c_p = 4187$、$"Pr" = 7.66$。$"Re"_x = 2.371 times 10^6$，为充分湍流。由式 (6.102) 得 $C_f(x) = 0.003232$；由式 (6.111) 得 $h(x) = 7028 "W/m"^2 "K"$；由幂律式 (6.113) 得 $h(x) = 5729 "W/m"^2 "K"$。两者相差约 22%，与幂律的不确定度一致。
]

== 6.9　湍流转变与总体传热

图 6.20 与 6.21 显示水、空气边界层经历湍流转变的数据及层流、充分湍流曲线。转变区 $"Nu"_x$ 陡增，在双对数坐标上近似为直线：

#eqn("6.114a", $ "Nu"_"trans" approx a "Re"_x^c $)

$c$ 是双对数图的斜率（图 6.20 中 $c = 1.75$）。转变线与层流曲线交于 $"Re"_l$，图 6.20 中 $"Re"_l approx 68000$，故

#eqn("6.114b", $ "Nu"_"trans" = "Nu"_"lam"("Re"_l, "Pr")(("Re"_x)/("Re"_l))^c $)

$c$ 与 $"Re"_l$ 需由具体数据拟合。它们强依赖来流湍流度、表面粗糙度、系统振动等。Lienhard 发现 $c$ 随转变起点 $"Re"_l$ 增大而增大；当 $30000 <= "Re"_l <= 500000$，实测 $c$ 为 1.4~2.6，其关联式为

#eqn("6.115", $ c = 0.9922 log_10 "Re"_l - 3.013 quad ("Re"_l <= 500000) $)

更大 $"Re"_l$ 时 $c$ 更高（图 6.22 最右曲线可达 6）。

#fig("6.20", [水流过恒热流平板时跨越转变区的努塞尔数（Žukauskas 与 Šlančiauskas 数据 [6.23]，改编自 [6.6]）。])
#fig("6.21", [空气流过恒温平板时跨越转变区的努塞尔数（数据来自 [6.27–6.29, 6.32]，改编自 [6.6]）。])

*自由来流湍流与未加热起始段的影响。* Blair 在精心控制的风洞中测量了恒热流壁的 $h$。他的加热器有一段未加热起始段，使层流区 $h$ 高于式 (6.71) 的预测；他通过上游格栅改变自由来流湍流度，从而改变转变位置。图中显示三种湍流度下的转变范围：自由来流湍流度越高，转变越早；转变开始得越晚，进展越陡（最低湍流度 0.25% 时 $c = 6$）。Blair 的结果与式 (6.111)、(6.112) 在低湍流度下吻合极好。带未加热起始段的层流恒热流壁可用式 (6.64)，把常数 0.332 换成 0.4587：

#eqn("6.116", $ "Nu"_x = (0.4587 "Re"_x^(1\/2) "Pr"^(1\/3))/[1 - (x_0/x)^(3\/4)]^(1\/3) quad (q_w = "常数", x > x_0, "层流", "Pr" > 0.6) $)

一般扰动（$u'_r\/u_infinity > 3%$）下转变多始于 $4 times 10^4 < "Re"_l < 10^5$；只有极低湍流度（$u'_r\/u_infinity < 0.5%$）时 $"Re"_l$ 才可能超过 $10^6$；Schubauer 与 Skramstad 报告极限约 $2.8 times 10^6$。

#fig("6.22", [恒热流壁的 Blair 数据 [6.30] 与式 (6.111) 的比较；三种自由来流湍流度下 $u'_r$ 为脉动均方根。图中还给出层流式 (6.71) 与幂律式 (6.112)。未加热起始段使层流区 $h$ 提高，如式 (6.116) 所预测 [6.6]。])

*层流、转变与湍流的统一关联式。* Churchill 建议用单一公式平滑衔接三个区域，Lienhard 将其简化：

#eqn("6.117", $ "Nu"_x("Re"_x, "Pr") = ["Nu"_(x,"lam")^5 + ("Nu"_(x,"trans")^(-10) + "Nu"_(x,"turb")^(-10))^(-1\/2)]^(1\/5) $)

三项分别按恒壁温式 (6.58)/恒热流式 (6.71)、式 (6.114b)、式 (6.111) 或幂律计算；因为指数会削弱各项在所属区域外的影响，所以三项在每个 $"Re"_x$ 都保留。

#example("6.8", [拟合转变区数据])[
  用式 (6.117) 拟合图 6.21 的转变数据。空气、恒壁温，故层流项用式 (6.58)，湍流项用式 (6.111) 或 (6.112)。例如对空心三角形数据，双对数图上转变段斜率约 1.75，与层流曲线交于 $"Re"_x approx 61000$，此时 $"Nu"_"lam" approx 73$，所以

  $ "Nu"_"trans" = 73 ("Re"_x/61000)^1.75 $

  对每组数据确定 $c$、$"Re"_l$ 后代入式 (6.117)，所得曲线见图 6.21，与数据吻合良好。
]

*整块平板的平均努塞尔数。* 对恒 $T_w$：

#eqn("6.119", $ overline(h) = 1/L [integral_0^(x_l) h_"lam" d x + integral_(x_l)^(x_u) h_"trans" d x + integral_(x_u)^L h_"turb" d x] $)

其中 $x_l = (nu\/u_infinity) "Re"_l$，$x_u = (nu\/u_infinity) "Re"_u$。气体湍流区用式 (6.112)，积分得

#eqn("6.120", $ "Nu"_L = 0.037 "Pr"^(0.6) ("Re"_L^(0.8) - "Re"_u^(0.8)) \
  + 0.664 "Re"_l^(1\/2) "Pr"^(1\/3) + 1/c (0.0296 "Re"_u^(0.8) "Pr"^(0.6) - 0.332 "Re"_l^(1\/2) "Pr"^(1\/3)) quad ("气体") $)

最后一项是转变区的贡献。液体可把式 (6.113) 用于湍流区得到类似公式。

#example("6.9", [平板总散热量])[
  2.0 m 长、1.0 m 宽、310 K 的铝板一面被 290 K、10 m/s 的空气冷却（1 atm），转变起止雷诺数为 400000 与 870000。物性取 300 K：$nu = 1.575 times 10^(-5)$、$k = 0.0264$、$"Pr" = 0.708$。$"Re"_L = 1.270 times 10^6$。由式 (6.115) 得 $c = 0.9922 log_10(400000) - 3.013 = 2.55$。代入式 (6.120)，各贡献为 $"Nu"_"turb" = 599.9$、$"Nu"_"lam" = 374.3$、$"Nu"_"trans" = 459.2$，合计 $"Nu"_L = 1433$；转变区贡献达 35%。$overline(h) = 1433(0.0264)\/2.0 = 18.92 "W/m"^2 "K"$，散热量 $Q = (2.0)(1.0)(18.92)(310 - 290) = 756.0 "W"$。若计辐射（$epsilon_"Al" = 0.09$），$h_"rad" = 0.55 "W/m"^2 "K"$，附加热损失约 22 W。
]

#example("6.10", [由交点求终点雷诺数])[
  若例 6.9 未给出 $"Re"_u$，令转变曲线式 (6.114b) 与气体湍流式 (6.112) 相等：

  $ (0.332 "Re"_l^(1\/2) "Pr"^(1\/3))(( "Re"_u)/("Re"_l))^c = 0.0296 "Re"_u^(0.8) "Pr"^(0.6) $

  代入例 6.9 数据并整理，解得 $"Re"_u = 870300$。
]

#example("6.11", [忽略转变区的误差])[
  若例 6.9 忽略转变区、在某一 $"Re"_"trans"$ 处由层流突变为湍流，则

  $ "Nu"_L = 0.037 "Pr"^(0.6) ("Re"_L^(0.8) - "Re"_"trans"^(0.8)) + 0.664 "Re"_"trans"^(1\/2) "Pr"^(1\/3) $

  取 $"Re"_"trans" = "Re"_l = 400000$ 得 $"Nu"_L = 1760$（偏高 23%）；取 $"Re"_u = 870000$ 得 $"Nu"_L = 1152$（偏低 20%）。
]

湍流边界层理论已发展出许多积分法及基于湍动能与黏性耗散的数值模型（$k$–$epsilon$ 模型），广泛用于商业流体计算软件。下一章将处理更复杂的构型。

#fig("6.15", [低 Pr 液体中的层流边界层。速度边界层极薄，使热边界层内几乎处处 $u approx u_infinity$。])

#h2[习题]

#prob("6.1")[验证式 (6.13) 可由 (6.11a) 与 (6.12) 推出。]
#prob("6.2")[完成式 (6.16) 到 (6.20) 之间的代数运算。]
#prob("6.3")[用计算机求解式 (6.18) 并满足边界条件 (6.20)。需全部三个边界条件在 $eta=0$，但一个在 $eta=infinity$；可用打靶法猜 $(d f'\/d eta)|_(eta=0)$。正确值约为 0.33206。]
#prob("6.4")[验证表 6.1 的布拉修斯解满足式 (6.25)（提示：$y\/delta = eta\/4.92$）。]
#prob("6.5")[验证式 (6.30)。]
#prob("6.6")[用积分法速度剖面计算 $tau_w$，并与式 (6.32) 比较。]
#prob("6.7")[用 $u\/u_infinity = y\/delta$ 近似层流速度剖面，以动量积分法求 $delta$ 与 $C_f$，精度如何？[$C_f$ 约低 13%]。]
#prob("6.8")[40 °C 水流过平板，$delta = 0.005 sqrt(x)$（m）。在同一图上按比例绘出水流的 $delta$、$delta_t$ 以及同温同速空气的 $delta$、$delta_t$。]
#prob("6.9")[厚 $delta_0$ 的薄液膜沿竖直板下落，达到终端速度，黏性剪应力与重力平衡：$u partial u\/partial x + v partial u\/partial y = -1\/rho d p\/d x + g + nu partial^2 u\/partial y^2$。忽略空气阻力，写出边界条件并求速度分布。]
#prob("6.10")[由式 (6.63) 证明恒温平板层流边界层平均努塞尔数为 $"Nu"_L = 0.677 "Re"_L^(1\/2) "Pr"^(1\/3)\/[1+(0.0468\/"Pr")^(2\/3)]^(1\/4)$（式 6.121）。]
#prob("6.11")[用积分法预测恒热流平板层流边界层的 $"Nu"_x$，并与式 (6.71) 比较；你的结果在前缘给出多大温差？]
#prob("6.12")[(a) 验证式 (6.120) 由式 (6.119) 推出；(b) 推导液体的类似公式。]
#prob("6.13")[流速 $U$ 的流体进入间距 $d$ 的平行平板通道，两板各有层流边界层生长。(a) 两边界层初次相遇的距离约多少？(b) 若仍为层流，定性画出边界层相遇后远处的速度分布（质量流量沿通道不变）。[(a) $x\/d approx 0.01(U d\/nu)$]。]
#prob("6.14")[用莱布尼茨积分求导法则展开式 (6.24)，验证其前面的式子。]
#prob("6.15")[23 °C 液体以 2 m/s 流过 12 cm 长、57 °C 的光滑锐缘平板，求后缘 $h$：(a) 水；(b) 甘油；(c) 比较两种阻。[(b) $h=346 W/m²K$；(c) 甘油阻力为 23.4 倍]。]
#prob("6.16")[−10 °C 空气以 240 km/h 流过光滑锐缘近平面，表面 10 °C，转变 $"Re"_l=140000$ 至 $"Re"_u=315000$。求：(a) 转变发生的 $x$ 范围；(b) 2 m 平板平均 $h$；(c) 后缘 $h$；(d) $x_l$ 处 $delta$ 与 $h$。[$delta_(x_l) approx 0.4 "mm"$]。]
#prob("6.17")[用式 (6.120) 以 $"Re"_l = 80000$ 重算例 6.9 的 $overline(h)$，并与原例比较。提示：见例 6.10。]
#prob("6.18")[对例 6.9 系统，用式 (6.117) 绘制全板局部 $h$，并画出 $"Re"_x < 800000$ 的式 (6.58) 与 $"Re"_x > 400000$ 的式 (6.112)，讨论。]
#prob("6.19")[25 °C 汞以 0.7 m/s 流过 4 cm 长、60 °C 平板加热器，层流。求 $h$、$tau_w$、$h(x=0.04 "m")$、$delta(x=0.04 "m")$。]
#prob("6.20")[15 °C 水中的大平板突然以 1.5 m/s 平行于自身开始运动，速度剖面沿全板均匀发展，满足 $1\/nu partial u\/partial t = partial^2 u\/partial y^2$。求 $t = 1$、10、1000 s 时板面上方 0.015 m 处速度；先列出边界与初始条件，再与第 5.6 节半无限体导热解比较。[$t=10$ s 时 $u approx 0.003 "m/s"$]。]
#prob("6.21")[大 $"Pr"$ 时等温平板速度边界层远厚于 $delta_t$，热边界层内 $u\/u_infinity approx (3\/2) y\/delta = (3\/2) phi (y\/delta_t)$。用积分能量方程由此求 $"Nu"_x$。]
#prob("6.22")[对空气流过等温平板，在可能层流或湍流的 $"Re"_x$ 范围内，绘出 $h_"lam"/h_"turb"$ 随 $"Re"_x$ 的变化，说明对强化换热的启示。]
#prob("6.23")[7 °C 水以 0.38 m/s 流过 0.207 m 长薄铜板上方，87 °C 甲醇以同速反向流过下方。先对板温作明显初估以取物性，然后绘板温随位置变化（暂不作物性修正，见题 6.24），并判断局部热流最小处。]
#prob("6.24")[考虑物性变化重做题 6.23。]
#prob("6.25")[例 6.6 中 $q_w = 420 "W/m"^2$；若改为壁温固定在其平均值 76 °C，平均热流密度是多少？]
#prob("6.26")[第 6.4 节指出分子运动论预测单原子理想气体 $"Pr"=2\/3$、复杂分子 $"Pr"=1$。用表 A.6 的 400 K 气体数据说明这一点。]
#prob("6.27")[2 ft 见方、厚 0.25 in.、1000 °C 的低碳钢板平放在绝热底座上，27 °C 空气以 30 m/s 吹过顶面。冷到 200 °C 需多久？假设层流并说明物性取值假设。[25.3 min]。]
#prob("6.28")[数值求解题 6.27，逐时重新计算物性，比较结果。]
#prob("6.29")[对例 6.9 画出 $q_w$ 随 $x$ 的变化。]
#prob("6.30")[例 6.9 平板若壁面条件改为 $q_w = 500 "W/m"^2$，绘出 $T_w$ 随 $x$ 的变化。]
#prob("6.31")[薄金属板隔开 44 °C、48 m/s 空气与 4 °C、0.2 m/s 水，两者均从同一前缘同向流动。绘出至 $x=0.1$ m 的 $q_w(x)$，并说明板温如何变化。]
#prob("6.32")[60% 甘油–40% 水混合物以 20 °C 流过 1 m 长、40 °C 平板。后缘上方 1 mm 处温度传感器读数为 35 °C，求 $u_infinity$ 与该处速度 $u$。]
#prob("6.33")[根据表 A.3 数据，5 m 平板层流换热的 $h$ 最大约为多少？需要怎样的物理条件才能达到？]
#prob("6.34")[17 °C、初始厚 $Delta_1 = 0.01$ m 的水层以均匀速度 $u_infinity$ 沿水平板从锐缘流动。对距前缘 $L = 0.1$ m 处厚度 $Delta_2$ 建立无量纲方程（假设 $delta << Delta_2$），并对 $u_infinity=1$ m/s、27 °C 水求值。]
#prob("6.35")[气体黏度的苏泽兰公式为 $mu\/mu_"ref" = (T\/T_"ref")^(1.5) (T_"ref" + S)\/(T + S)$（式 6.122）。用空气两个温度点数据求 $S$，预测第三点并比较。]
#prob("6.36")[由质量守恒推导随时间变化的三维可压缩连续性方程 $partial rho\/partial t + nabla dot (rho arrow(u)) = 0$（式 6.123），并证明其在定常等密度时化为式 (6.11b)。]
#prob("6.37")[充分湍流中最小尺度运动承担主要黏性耗散，耗散率 $epsilon$（W/kg）与 $nu$ 决定小尺度运动。(a) 用量纲分析求小尺度特征长度 $eta$ 与速度 $u_eta$（柯尔莫哥洛夫尺度）；(b) 求其雷诺数并解释；(c) 若 $epsilon = 10$ W/kg，1 bar、20 °C 空气分子平均自由程 67 nm，说明湍流是连续介质现象。]
#prob("6.38")[气温 35 °F，风寒温度 24 °F，你忘了戴帽子，长时间在室外会冻伤耳朵吗？为什么？]
#prob("6.39")[风洞中用一组电加热镍铬合金 V 薄带加热气流，每条 20 cm × 2.5 cm，薄边迎风，两侧受风，竖直间距 1 cm。1 atm、20 °C 空气以 10 m/s 进入。(a) 每条需多大功率才能把气流平均温度升至 30 °C？(b) 若电耗散均匀，热流密度多少？(c) 薄带平均与最高温度多少？]
#prob("6.40")[气流传感器为长 5 cm 的加热铜块，平滑嵌入距平板前缘 10 cm 处，板总长 15 cm，宽 10 cm。铜块内部电加热，因导热好其迎风面温度近似均匀。(a) 空气 280 K、铜块 300 K、功率 5.0 W，假设层流求风速（提示：$x_1\/x_0 = 1.5$ 时积分式为 $1.0035 sqrt(x_0)$）；(b) 若前缘扰动使边界层全板变湍流，粗略估计所需功率。]
#prob("6.41")[由积分能量方程 (6.47)、式 (6.29)、(6.50) 与 (6.31a) 推导带未加热起始段的式 (6.64)：由式 (6.52) 忽略 $3 phi^3\/280$，以 $phi delta$ 代 $delta_t$，得 $x^(4\/3) (d\/d x) phi^3 + phi^3 = 13\/(14 "Pr")$，解为 $phi^3 = C x^(-3\/4) + 13\/(14 "Pr")$，再定 $C$ 得式 (6.64)。]
#prob("6.42")[用电子表格比较式 (6.111)、(6.112)、(6.113) 在 $"Pr"=0.7, 6, 50, 80$ 与 $2 times 10^5 <= "Re"_x <= 10^7$ 的结果（注意各公式适用范围），能得出什么结论？]
#prob("6.43")[液态金属流过平板，轴向导热可忽略、动量边界层极薄。(a) 恒温板时用式 (5.54) 推导式 (6.62)；(b) 恒热流板时推导局部 $"Nu"_x$；(c) 求两种情况下的平均努塞尔数。]
#prob("6.44")[由式 (6.73) 证明恒热流平板层流边界层全 Pr 范围的平均式为 $"Nu"_L = 0.696 "Re"_L^(1\/2) "Pr"^(1\/3)\/[1+(0.0205\/"Pr")^(2\/3)]^(1\/4)$（式 6.124）。]
#prob("6.45")[对 $"Pr" > 0.6$ 的层流平板，比较恒 $T_w$ 与恒 $q_w$ 时的 $h$。恒 $q_w$ 板上何处局部壁温等于平均壁温？恒 $T_w$ 板上何处局部热流等于平均热流？]
#prob("6.46")[湍流摩擦系数有两个幂律：$C_f = 0.027 "Re"_x^(-1\/7)$（White）与 $0.059 "Re"_x^(-1\/5)$（Prandtl）。式 (6.102) 更准确、范围更广。对 $10^5 <= "Re"_x <= 10^9$ 在半对数坐标上绘出三式，判断幂律与式 (6.102) 吻合的范围；再绘出 $"Re"_x <= 10^6$ 的层流式 (6.33) 并讨论。]
#prob("6.47")[Reynolds 等 [6.27] 给出空气以 127 ft/s 流过平板（$T_infinity = 86 °"F"$, $T_w = 63 °"F"$）的下列测量值。在双对数坐标上绘 $"Nu"_x$ 对 $"Re"_x$ 并拟合幂律，与式 (6.112) 比较。

#table(
  columns: (auto, auto, auto, auto, auto, auto),
  stroke: 0.35pt + luma(185), inset: 2.5pt, align: center + horizon,
  table.header([$"Re"_x times 10^(-6)$], [$"St" times 10^3$], [$"Re"_x times 10^(-6)$], [$"St" times 10^3$], [$"Re"_x times 10^(-6)$], [$"St" times 10^3$]),
  [0.255], [2.73], [1.045], [2.02], [1.823], [1.84],
  [0.423], [2.41], [1.196], [1.97], [1.970], [1.78],
  [0.580], [2.13], [1.353], [2.01], [2.28], [1.73],
  [0.736], [2.11], [1.507], [1.85], [2.44], [1.74],
  [0.889], [2.06], [1.661], [1.79], [2.60], [1.75],
  [1.045], [2.02], [2.75], [1.72], [3.18], [1.67],
  [1.196], [1.97], [2.90], [1.68], [3.36], [1.54],
)
]
#prob("6.48")[Blair 与 Werle [6.37] 报告恒热流、$x_0 = 4.29$ cm、$u_infinity = 30.2$ m/s、$T_infinity = 20.5 °"C"$ 的边界层数据。(a) 双对数绘 $"Nu"_x$–$"Re"_x$ 并识别层流、转变、湍流区；(b) 绘层流理论式；(c) 绘湍流式 (6.112)；(d) 求转变起始 $"Re"_x$ 及适合的 $c$、$"Re"_l$，绘式 (6.114b)；(e) 绘全范围式 (6.117)。数据表略，见原书。]
#prob("6.49")[Kestin 等 [6.29] 的空气数据（板温 100 °C，自由来流 20–30 °C）已用于拟合图 6.21。按题 6.48 步骤复现拟合。数据表略，见原书。]
#prob("6.50")[分子运动论给出 1 atm、20 °C 空气平均自由程 67 nm、平均速率 467 m/s。用空气物性与式 (6.45) 求 $C_1$、$C_2$，是否量级为 1？]
#prob("6.51")[用附录 A 数据，绘出空气与饱和液态水在 280–650 K 的 $"Pr"$（水至 644 K），评论变化趋势。]

#refs-head()

#refs((
  "6.1", [S. Juhasz. Notes on Applied Mechanics Reviews – Referativnyi Zhurnal Mekhanika exhibit at XIII IUTAM, Moscow 1972. *Appl. Mech. Rev.*, 26(2):145–160, 1973],
  "6.2", [J. H. Lienhard. Prandtl, Ludwig. In *Complete Dictionary of Scientific Biography*, 2018],
  "6.3", [R. H. Kargon. Reynolds, Osborne. In *Complete Dictionary of Scientific Biography*, 2018],
  "6.4", [F. M. White. *Viscous Fluid Flow*. McGraw-Hill, New York, 2nd ed., 1991],
  "6.5", [G. B. Schubauer and H. K. Skramstad. Laminar-boundary-layer oscillations and transition on a flat plate. Report 909, NACA, Washington, DC, 1948],
  "6.6", [J. H. Lienhard V. Heat transfer in flat-plate boundary layers: a correlation for laminar, transitional, and turbulent flow. *J. Heat Transfer*, 142(6):061805, June 2020. doi: 10.1115/1.4046795],
  "6.7", [J. H. Lienhard. Nusselt, Ernst Kraft Wilhelm. In *Complete Dictionary of Scientific Biography*, 2018],
  "6.8", [H. Schlichting. *Boundary-Layer Theory* (trans. J. Kestin). McGraw-Hill, New York, 7th ed., 1979],
  "6.9", [F. M. White. *Viscous Fluid Flow*. McGraw-Hill, New York, 1974],
  "6.10", [C. L. Tien and J. H. Lienhard. *Statistical Thermodynamics*. Hemisphere Publishing Corp., Washington, D.C., revised ed., 1978. url: #link("https://www.uh.edu/engines/StatisticalThermodynamics.pdf")[https://www.uh.edu/engines/StatisticalThermodynamics.pdf]],
  "6.11", [E. Pohlhausen. Der wärmeaustausch zwischen festen Körpern und Flüssigkeiten mit kleiner reibung und kleiner Wärmeleitung. *ZAMM*, 1(2):115–121, 1921. doi: 10.1002/zamm.19210010205],
  "6.12", [H. L. Evans. Mass transfer through laminar boundary layers—7. Further similar solutions to the b-equation for the case B = 0. *Int. J. Heat Mass Transfer*, 5(1):35–57, 1962. doi: 10.1016/0017-9310(62)90100-X],
  "6.13", [Y.-M. Chen. Heat transfer of a laminar flow passing a wedge at small Prandtl number: a new approach. *Int. J. Heat Mass Transfer*, 28(8):1517–1523, August 1985. doi: 10.1016/0017-9310(85)90254-6],
  "6.14", [S. W. Churchill and H. Ozoe. Correlations for laminar forced convection in flow over an isothermal flat plate and in developing and fully developed flow in an isothermal tube. *J. Heat Transfer*, 95(3):416–419, February 1973. doi: 10.1115/1.3450078],
  "6.15", [S. W. Churchill. A comprehensive correlating equation for forced convection from flat plates. *AIChE J.*, 22(2):264–268, March 1976. doi: 10.1002/aic.690220207],
  "6.16", [O. Reynolds. On the extent and action of the heating surface for steam boilers. *Proc. Manchester Lit. Phil. Soc.*, 14:7–12, 1874. doi: 10.1016/0017-9310(61)90087-4],
  "6.17", [A. P. Colburn. A method of correlating forced convection heat transfer data and a comparison with fluid friction. *Trans. Amer. Inst. Chem. Engrs.*, 29:174–206, 1933. doi: 10.1016/0017-9310(64)90125-5],
  "6.18", [J. A. Schetz. *Foundations of Boundary Layer Theory for Momentum, Heat, and Mass Transfer*. Prentice-Hall, Englewood Cliffs, NJ, 1984],
  "6.19", [P. S. Granville. A modified Van Driest formula for the mixing length of turbulent boundary layers in pressure gradients. *J. Fluids Engr.*, 111(1):94–97, March 1989. doi: 10.1115/1.3243606],
  "6.20", [P. S. Granville. A near-wall eddy viscosity formula for turbulent boundary layers in pressure gradients suitable for momentum, heat, or mass transfer. *J. Fluids Engr.*, 112(2):240–243, June 1990. doi: 10.1115/1.2909395],
  "6.21", [F. M. White. A new integral method for analyzing the turbulent boundary layer with arbitrary pressure gradient. *J. Basic Engr.*, 91:371–378, September 1969. doi: 10.1115/1.3571122],
  "6.22", [J. Boussinesq. Essai sur la théorie des eaux courante. *Mem. Pres. Acad. Sci.*, XXIII(1):1–680, 1877],
  "6.23", [A. Žukauskas and A. Šlančiauskas. *Heat Transfer in Turbulent Fluid Flows*. Hemisphere Publishing Corp., Washington, D.C., 1987],
  "6.24", [B. S. Petukhov. Heat transfer and friction in turbulent pipe flow with variable physical properties. In *Advances in Heat Transfer*, Vol. 6, pp. 504–564. Academic Press, New York, 1970. doi: 10.1016/S0065-2717(08)70153-9],
  "6.25", [T. G. Beckwith, R. D. Marangoni, and J. H. Lienhard. *Mechanical Measurements*. Pearson/Prentice Hall, Upper Saddle River, NJ, 6th ed., 2007],
  "6.26", [R. A. Seban and D. L. Doughty. Heat transfer to turbulent boundary layers with variable free-stream velocity. *Trans. ASME*, 78(1):217–223, January 1956. doi: 10.1115/1.4013621],
  "6.27", [W. C. Reynolds, W. M. Kays, and S. J. Kline. Heat transfer in the incompressible turbulent boundary layer. I—constant wall temperature. Memorandum 12-1-58W, NASA, Washington, D.C., December 1958],
  "6.28", [G. H. Junkhan and G. K. Serovy. Effects of free-stream turbulence and pressure gradient on flat-plate boundary-layer velocity profiles and on heat transfer. *J. Heat Transfer*, 89(2):169–175, May 1967. doi: 10.1115/1.3614346],
  "6.29", [J. Kestin, P. F. Maeder, and H. E. Wang. The influence of turbulence on the transfer of heat from plates with and without a pressure gradient. *Int. J. Heat Mass Transfer*, 3:133–154, September 1961. doi: 10.1016/0017-9310(61)90076-X],
  "6.30", [M. F. Blair. Influence of free-stream turbulence on turbulent boundary layer heat transfer and mean profile development, Part I—experimental data. *J. Heat Transfer*, 105(1):33–40, February 1983. doi: 10.1115/1.3245555],
  "6.31", [A. A. Žukauskas and A. B. Ambrazyavichyus. Heat transfer from a plate in a liquid flow. *Int. J. Heat Mass Transfer*, 3(4):305–309, December 1961. doi: 10.1016/0017-9310(61)90045-X],
  "6.32", [W. C. Reynolds, W. M. Kays, and S. J. Kline. Heat transfer in the incompressible turbulent boundary layer. IV—Effect of location of transition and prediction of heat transfer in a known transition region. Memorandum 12-4-58W, NASA, Washington, D.C., December 1958],
  "6.33", [R. E. Mayle. The role of laminar-turbulent transition in gas turbine engines. In *Intl. Gas Turbine Aeroengine Congress & Exposition*, Orlando, FL. ASME, June 1991. doi: 10.1115/91-GT-261],
  "6.34", [M. F. Blair. Influence of free-stream turbulence on boundary layer transition in favorable pressure gradients. *J. Engineering for Power*, 104(4):743–750, October 1982. doi: 10.1115/1.3227340],
  "6.35", [S. B. Pope. *Turbulent Flows*. Cambridge University Press, Cambridge, 2000],
  "6.36", [P. A. Libby. *Introduction to Turbulence*. Taylor & Francis, Washington, D.C., 1996],
  "6.37", [M. F. Blair and M. J. Werle. The influence of freestream turbulence on the zero pressure and gradient fully turbulent boundary layer. UTRC Report R80-915388-12, United Technologies Research Center, East Hartford, CT, September 1980],
))
