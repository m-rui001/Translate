#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 2 章　静电系统]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍束流光学中使用的静电系统，以及模拟练习所需的理论材料。首先简要回顾历史和技术背景，然后介绍束流处理、引导和聚焦所依赖的静电光学方法。 ZGOUBI光学元件库提供多种静电元件的分析建模。例如ELCYLDEF：静电偏转器； ELMULT：多极，最多 20 极； WIENFILTER：平面电容器，可能结合磁偶极子； ELMIR、ELMIRC：N 电极反射镜和聚光透镜，带有直缝或圆缝。静电元素也可以通过关键字 TOSCA、MAP2D-E 或 ELREVOL 使用场图进行模拟。运行模拟会生成各种输出文件，包括始终执行列表ZGOUBI.res，以及按需生成的文件，如ZGOUBI.plt、ZGOUBI.fai、ZGOUBI.MATRIX.out，旨在查找程序执行情况、存储图形等后处理数据等。练习中根据需要引入其他关键字，例如匹配程序FIT\[2\]； FAISCEAU 和 FAISTORE 在 ZGOUBI.res 或用户定义的辅助文件中记录本地粒子数据；标记； “系统调用”命令 SYSTEM；用于多次传递或参数扫描的 REBELOTE do-loop；还有更多。本章除了介绍静电场中的自旋运动之外，还介绍了由关键字 SPNTRK 触发的模拟。 SPNPRT 或 FAISTORE 分别在 ZGOUBI.res 或辅助文件中记录自旋向量分量。 “IL = 2”标志在 ZGOUBI.plt 文件中记录逐步粒子数据，包括自旋向量。模拟包括使用 MATRIX 和 TWISS 关键字从光线导出传输矩阵、束流矩阵、光学函数。
]

#notation-box([文本中使用的符号])[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.75em, align: (left + top, left + top),
    [$bold("A")$], [矢量势],
    [a], [电子旋磁异常，$a = 1.15965 times 10^(- 3)$],
    [B], [磁场],
    [$B rho$], [磁刚性，$B rho = p / q$],
    [E; $m_0 c^2$; $E_i$], [能量，$E = m c^2$；休息时；注入能量],
    [$bold("E")$; $E_(s thin x thin y)$; $E_perp$], [电场矢量；它的组成部分；正常组件$bold("v")$],
    [$E rho$], [电刚性，$E rho / v = p / q = B rho$],
    [$bold("F")$], [洛伦兹力],
    [FOFDOD], [聚焦-漂移-聚焦-散焦-漂移-散焦晶格单元],
    [G], [强子旋磁异常。质子：$G = 1.7928474$],
    [米； $m_0$], [粒子质量；休息时],
    [$( O wide r thin theta thin z )$], [圆柱形框架],
    [(O; s, x, y)], [笛卡尔坐标系],
    [$bold("p")$; $p_(s thin x thin y)$], [粒子的动量矢量；它的组成部分],
    [q], [粒子电荷],
    [$R_0 wide r_0$], [冷凝器等势半径],
    [s], [路径变量 $( * )' = d ( * ) / d s$],
    [T], [动能],
    [t], [时间变量 $std.math.accent(( * ), ̇) = d ( * ) / d t$],
    [U], [势能],
    [$bold("v")$; $v_(s thin x thin y)$], [粒子的速度矢量；它的组成部分],
    [V; $V_i$], [电压],
  )
]

#notation-box([希腊符号])[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.75em, align: (left + top, left + top),
    [$alpha$], [轨迹偏转，$alpha = integral frac(E_perp thin d s, E rho)$],
    [$beta$], [v/c],
    [$delta p / p$, $delta$], [相对动量抵消],
    [$phi.alt$], [静电标量势],
    [$rho$], [曲率半径],
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[2.1　引言]

历史上的静电束线是一列静电管，在 1932 年，它可以引导和加速质子束到达目标，从而产生第一个人工原子分裂反应，$upright("p") + ""^7 upright("Li") arrow.r 2 thin ""^4 upright("He")$，科克罗夫特-沃尔顿实验 \[1\]。高电压是由特设二极管和电容器级联对变压器的交流电压进行整流而产生的。这种高直流电压被施加到一串导电圆柱体上（图 2.1），确保束流引导、（充分）聚焦和加速到 700 keV，这个能量足够高，足以打破核反应中的库仑势垒。其作者因此获得 1951 年诺贝尔奖。

#fig("2.1", [与 1930 年代早期 Cockcroft-Walton 实验同名加速系统类似的管级联：费米实验室的 750 keV $upright(H)^(-)$ 注入器 \[2\]], "figures/fig_2_0.jpg", width: 76.5%)

静电系统在 20 世纪 60 年代初在巴塞尔大学实现了里程碑式的进步，首次实现了偏振束流的加速，这一时期偏振质子和氘核源开始运行 \[3, 4\]。实验使用200 keV静电加速器。 “巴塞尔小组 \[...\] 在巴塞尔 I960 第一次极化会议上展示了第一个正在运行的氘核源”\[5\]。极化符号公约被称为“巴塞尔公约”。附近苏黎世联邦理工学院 6 MV Van de Graaff 发电机的偏振束流加速也不甘落后。旋即，从回旋加速器开始，循环加速器中的极化离子加速，以达到更高的能量\[4\]。

#fig("2.2", [离子源区域（BNL AGS 注射器）中的典型束流处理。多个静电系统在短距离内工作：聚焦单透镜、维恩滤波器质量选择器、预加速管、用作串联离子线开关的偏转器、用于控制束流的静电聚光器、更多加速管], "figures/fig_2_1.png", width: 86%)

物理学上的里程碑：电子柱。第一台电子显微镜和扫描隧道显微镜的设计为它们的作者赢得了 1986 年诺贝尔奖——事实上，这些设计使用了磁透镜。然而，结合了静电和磁性元件的电子镜筒是一种广泛使用的系统，具有多种变体，例如透射电子显微镜、扫描电子显微镜或光电发射电子显微镜以及电子束光刻镜筒。电子束能量范围为 0.1–1 MeV \[6\]。电子光学领域一个世纪的设计和技术改进使这些系统达到了光学完美。

#fig("2.3", [相当流行的 Einzel 镜头 \[7\]。这里有三个样本，直径从 10 到 40 mm，工作电压 10 到 30 kV], "figures/fig_2_2.png", width: 86%)

#fig("2.4", [3 路球形静电偏转器 \[9\]。束流可以向左或向右切换，或者直接放开], "figures/fig_2_3.jpg", width: 86%)

#fig("2.5", [250 kV 隔膜，用于在 SPS 处缓慢提取 \[8\]。电场位于提取束流一侧], "figures/fig_2_4.jpg", width: 86%)

#fig("2.6", [Cornell ESR 3 m 长卧式椒盐卷饼分离机，工作电压$plus.minus 85$ kV (2 MV/m)。电极被分开以让同步加速器辐射通过], "figures/fig_2_5.jpg", width: 86%)

#fig("2.7", [Elisa，一个 25 keV、周长 7.6 m 的分子和原子物理赛道 \[10\]。其晶格结合了球形偏转器、平面偏转器和四极子], "figures/fig_2_6.jpg", width: 86%)

静电光学元件是轻物体。偏转器和透镜构造简单，简单的机械形式形成所需的场，电极电压可高达MV的几分之一，梯度可达到几个MV/m，没有剩磁，功耗低。这是在能量允许的情况下使用静电光学元件的所有原因，特别是在低能束流线中（图 2.2）。引导和聚焦元件包括棱镜、平面聚光镜、多极镜、反射镜等\[12\]，图2.3、2.4和2.6。然而，静电元件并不是低能线的特殊性，它们的应用范围很广，能量和尺寸也相应变化。小的一侧是粒子源区域使用的 Einzel 透镜（图 2.3）。束线中的主要弯曲可能具有较大的体积（图2.4）。更大的米级范围是 GeV 同步加速器中的注入和提取隔膜（图 2.5），或 GeV e+ e– 对撞机中的椒盐卷饼轨道分离器，例如 LEP 和 CESR \[13, 14\]（图 2.6）。

静电隔膜（图 2.5）尤其常用于引导束流进入或离开圆形加速器。兆伏/米梯度允许处理高束流刚度，并实现目标毫弧度偏转的分数。为了给出危险量的概念，例如图 2.5 中的隔膜是一个 80 cm 长的设备，隔膜厚度为 100$thin mu$m，工作电压 260 kV（17 mm 间隙上 15 MV/m），偏转角为 0.28 mrad。

#fig("2.8", [UMER 环\[11\]。 10 keV、周长 11.5 m 束流光学和束流动力学测试加速器], "figures/fig_2_7.jpg", width: 86%)

#fig("2.9", [“Electron Analog”，BNL AGS 的原理教授，强大的 $n = 225$ 指数 FOFDOD 晶格，直径 45 英尺，建于 1954 年 \[15\]。左栏显示了构成晶格的静电光学元件的横截面], "figures/fig_2_8.png", width: 86%)

静电光学元件也进入了环领域。每隔一段时间就会使用静电环来进行原理验证。第一个出现是“电子模拟”（图 2.9），建于 1954 年，用于评估强聚焦和过渡伽马交叉的新概念（参见第 8 章和第 9 章），然后在布鲁克海文国家实验室建造 AGS \[15\]。 20世纪90年代，静电环被提升为物理研究工具，能量为keVs至10 s keVs。例如离子存储环 ELISA（图 2.7）、束物理环 UMER（图 2.8）等。

#heading(level: 2, outlined: true, bookmarked: true)[2.2　基本概念与公式]

从数学上来说，静电元件利用了标量势分量

#eqblock($
bold("E") = - bold("grad") phi.alt - frac(partial bold("A"), partial t)
$)

允许沿直流电压间隙进行局部偏转和/或聚焦和/或加速。一个基本方面是由此产生的洛伦兹力起作用。粒子以 $bold("F") dot.op bold("v") = q bold("E") dot.op bold("v")$ 的速率与场交换能量，该速率通常不为零，因此质量和速度沿轨迹变化。这是与磁性元件的主要区别，其中$bold("F") dot.op bold("v") = q ( bold("v") times bold("B") ) dot.op bold("v") equiv 0$，磁力不起作用，$| bold("v") |$，质量不变。

需要空间电场分布。后者源自拉普拉斯方程$nabla^2 phi.alt = 0$的潜在解，求解它所需的边界条件取决于器件的电气特性、其形状、对称性和各种组件。例如，电极是电场垂直的等电位；电场沿圆柱管内的轴线方向；两个相同等势管之间的横向平面是对称平面等。在简单系统中，或者通过一些临时近似，可以找到拉普拉斯方程的解析解，从中可以导出场矢量$bold("E") = - bold("grad") phi.alt$分量的解析表达式。在某些复杂的情况下，仍然可以找到沿对称轴或对称平面的场分量的解析解，并使用泰勒展开式和麦克斯韦方程从那里进行推断。对于复杂的几何形状，最简单的方法可能最终是计算场图。然而，由于网格的场插值，场图中的射线追踪会牺牲积分的准确性。密集的网格和与网格大小相称的积分步长可以缓解这个问题。

#heading(level: 3, outlined: true, bookmarked: true)[2.2.1　动力学]

#heading(level: 4, outlined: true, bookmarked: true)[圆周运动；刚性]

在电场$bold("E")$ 中，电荷为 q、质量为 m 的粒子所受的洛伦兹力为

#eqn("2.1", $
bold("F") = frac(d bold("p"), d t) = frac(d ( m bold("v") ), d t) = q bold("E")
$)

圆周运动需要速度 $bold("v")$ 垂直于电场 $bold("E")$。导流板允许这样做，见下文。此外，与回旋加速器一样，它还需要向心力等于 $bold("F")$。将其写在表格$q E = - m v^2 / rho$下。忽略符号，这会产生电刚度

#eqn("2.2", $
E rho = frac(p^2, q m) = T / q frac(1 + gamma, gamma) = frac(m_0 c^2, q) frac(gamma^2 - 1, gamma)
$)

其中$T = m c^2 - m_0 c^2$ 是粒子的动能。垂直于场地的长度为 $integral d s$ 的弧上的轨迹偏转为

#eqn("2.3", $
alpha = frac(integral E thin d s, E rho) = 1 / v frac(integral E thin d s, p / q) = 1 / v frac(integral E thin d s, ( B rho ))
$)

其中$( B rho )$ 表示颗粒刚度。与磁偏转 $alpha = B L / B rho$ 相比，速度 v 出现在偏转角表达式中。

#heading(level: 4, outlined: true, bookmarked: true)[力所做的功]

力$bold("F")$在时间间隔$t_1$、$t_2$、超过$d bold("M") = bold("v dt")$的功为

#eqn("2.4", $
cal(T)_(1 thin 2) = integral_(t_1)^(t_2) bold("F") ( M thin t ) dot.op d bold("M")
$)

提高产量

#eqblock($
cal(T)_(1 thin 2) = integral_(t_1)^(t_2) frac(d, d t) (frac(m_0 bold("v"), ( 1 - v^2 / c^2 )^(1 / 2))) dot.op bold("v dt ") = integral_(t_1)^(t_2) frac(m_0 bold("v") dot.op d bold("v"), ( 1 - v^2 / c^2 )^(3 / 2))
$)

#eqn("2.5", $
= integral_(t_1)^(t_2) d (frac(m_0 c^2, sqrt(1 - v^2 / c^2))) = integral_(t_1)^(t_2) d ( m c^2 ) = [ m_2 - m_1 ] c^2
$)

因此，动能定义为 $T = m c^2 - m_0 c^2 = E - m_0 c^2$ 工作写道

#eqn("2.6", $
cal(T)_(1 thin 2) = E_2 - E_1 = T_2 - T_1
$)

如果 $bold("F")$ 由与时间无关的势 V 导出，即 ，那么，与 $U = q V$，

#eqn("2.7", $
cal(T)_(1 thin 2) = E_2 - E_1 = T_2 - T_1 = - integral_(t_1)^(t_2) bold("grad") U dot.op d bold("M") = U_2 - U_1
$)

因此

#eqn("2.8", $
E_1 + U_1 = E_2 + U_2 thin #h(2em) T_1 + U_1 = T_2 + U_2
$)

在非相对论极限$v / c lt.double 1$，$gamma approx 1 + beta^2 / 2$ 因此，正如预期的那样

#eqn("2.9", $
cal(T)_(1 thin 2) = E_2 - E_1 arrow.r^(beta arrow.r 0) 1 / 2 m_0 ( v_2^2 - v_1^2 )
$)

#heading(level: 4, outlined: true, bookmarked: true)[均匀场中的运动]

取 x 轴平行于$bold("E")$、$bold("E") = E_x bold("x")$。运动方程写成

#eqn("2.10", $
frac(d bold("p"), d t) = q bold("E") arrow.r.double mat(delim: "|", frac(d p_s, d t) = 0; frac(d p_x, d t) = q E_x; frac(d p_y, d t) = 0) quad upright(" thus ") quad mat(delim: "|", p_s = p_(s 0); p_x = q E_x t + p_(x 0); p_y = p_(y 0))
$)

通过在时间 $t = 0$ 进行平行于 s 轴的运动来简化开发，

#eqn("2.11", $
bold("p")_0 = mat(delim: "|", p_(s 0); 0; 0)
$)

积分 式（2.10） 并不简单，因为 m 是 v 的函数，使得

#eqblock($
p_(s thin x thin y) = frac(m_0 v_(s thin x thin y), sqrt(1 - frac(v_s^2 + v_x^2 + v_y^2, c^2)))
$)

困难可以分两步克服\[16\]：

(i) 取$E^2 = p^2 c^2 + m_0^2 c^4$，与$p^2 = p_s^2 + p_x^2 + p_y^2 = p_(s 0)^2 + ( q E_x t )^2$，注意$E ( t = 0 ) = E_i$。因此

#eqn("2.12", $
E^2 ( t ) = ( m_0 c^2 )^2 + p_(s 0)^2 c^2 + ( q E_x t )^2 c^2 = E_i^2 + ( q E_x t )^2 c^2
$)

(ii) 将$bold("v") = bold("p") / m = c^2 bold("p") / E$和$p_(s 0) = beta_i E_i / c$作为$bold("p") ( t = 0 ) = p_(s 0) bold("s")$，则得到

#eqn("2.13", $
mat(delim: "|", frac(d s, d t) = v_s = frac(p_(s 0) c^2, sqrt(E_i^2 + ( q E_x c t )^2)) = frac(beta_i E_i c, sqrt(E_i^2 + ( q E_x c t )^2)); frac(d x, d t) = v_x = frac(q E_x c^2 t, sqrt(E_i^2 + ( q E_x c t )^2)); frac(d y, d t) = v_y = 0)
$)

这里一个有趣的结果是纵向速度随着时间的推移而减小。横向加速度引起纵向减速度。径向速度 $v_x$ 增加，其中 c 为上限：

#eqblock($
frac(d x, d t) = v_x = frac(q E_x c^2 t, sqrt(E_i^2 + ( q E_x c t )^2)) arrow.r^(t arrow.r oo) frac(q E_x c^2 t, sqrt(( q E_x c t )^2)) = plus.minus c
$)

轨迹斜率随时间线性增加，

#eqn("2.14", $
frac(d x, d s) = frac(d x / d t, d s / d t) = frac(q E_x, p_(s 0)) t = frac(q E_x c, beta_i E_i) t
$)

对微分积分式（2.13）：

#eqn("2.15", $
mat(delim: "|", d s = frac(p_(s 0) c^2 d t, sqrt(E_i^2 + ( q E_x c t )^2)) = frac(p_(s 0) c, q E_x) frac(d t, sqrt(a^2 + t^2)) thin quad upright("with ") a = frac(E_i, q E_x c); d x = frac(q E_x c^2 t d t, sqrt(E_i^2 + ( q E_x c t )^2)) = frac(c t d t, sqrt(a^2 + t^2)); d y = 0)
$)

一方面$integral frac(d t, sqrt(a^2 + t^2)) = upright("Asinh") t / a$；另一方面$integral frac(t d t, sqrt(a^2 + t^2)) = sqrt(a^2 + t^2)$，所以

#eqn("2.16", $
mat(delim: "|", align: #left, s = frac(p_(s 0) c, q E_x) integral_0^t frac(d t, sqrt(a^2 + t^2)) = frac(p_(s 0) c, q E_x) [upright("Asinh") frac(t, a)]_0^t = frac(p_(s 0) c, q E_x) upright("Asinh") frac(q E_x c t, E_i); x = c integral_0^t frac(t d t, sqrt(a^2 + t^2)) = c [sqrt(a^2 + t^2)]_0^t = frac(1, q E_x) [sqrt(E_i^2 + (q E_x c t)^2) - E_i]; y = 0 quad "运动在 (O; s, x) 平面内")
$)

轨迹 x(s) 是通过消除 x 和 s 之间的时间得到的

#eqn("2.17", $
q E_x c t = E_i sinh frac(q E_x s, p_(s 0) c)
$)

这样（占$cosh^2 - sinh^2 = 1$）

#eqn("2.18", $
x = frac(E_i, q E_x) (cosh frac(q E_x s, p_(s 0) c) - 1) = frac(E_i, q E_x) (cosh frac(q E_x s, beta_i E_i) - 1)
$)

运动是一条悬链线——在重力作用下两端悬挂的链条形状（图2.11）。对于足够小的偏转有效的近轴近似采用 $cosh$ 的泰勒展开，产生抛物线轨迹

#eqn("2.19", $
x_(upright("paraxial")) approx 1 / 2 frac(q E_x, beta_i^2 E_i) s^2 approx frac(s^2, 2 rho_0)
$)

其中 $rho_0 = beta_i^2 E_i / q E_x$ 是抛物线的切圆的半径。

#heading(level: 3, outlined: true, bookmarked: true)[2.2.2　光学元件]

当粒子在静电元件的电场中行进时，其能量会发生变化，因为沿路径的场通常与速度不垂直，$bold("F") dot.op d bold("M") eq.not 0$。这会影响速度和质量（式（2.4）和2.5）。

在光学元件中，根据设备定义了直的或弯曲的参考光轴。分析形式通常假设近轴光学，即与光轴的轨迹角保持很小。

#fig("2.10", [工作坐标系 (O; s, x, y)。 $bold("E") upright("parallel") bold("x")$ 和 $bold("v") ( s = 0 ) upright("parallel") bold("s")$], "figures/fig_2_9.png", width: 86%)

#fig("2.11", [左：悬链线，350 keV 电子在 $E_s = 980$ kV/m 场中超过 1 m 的轨迹。右：其相对动量偏移$delta p / p_0$从$s = 0$到$s = 1$ m的演变], "figures/fig_2_10.png", width: 86%)

在各种光学元件中，例如维恩滤波器（参见第 12.2.4 节）、四极透镜、环形偏转器，电场垂直于光轴。含义是

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [场也被认为垂直于轨迹，假设纵向速度具有恒定大小，],
    [•], [横向偏移很小，能量变化可以忽略不计。],
  )
]

圆柱透镜和镜子的情况有所不同，其中电场可能与轨迹接近平行或远离法线。

这些假设旨在为了分析建模而简化假设，但如果使用数值积分来求解洛伦兹方程，则无论如何都是无关紧要的。

#heading(level: 4, outlined: true, bookmarked: true)[横向场]

平面聚光镜

平面聚光镜是一个简单的概念（图2.12）：一对平行板，向其施加电压，使带电粒子束偏转。该器件用于各种光学系统：用于低能束线、电子柱和离子环中的束流引导；用于束流切换；用于剥离或切换束流的高刚性加速器；例如，高能 e+ e- 对撞机中的轨道分离。

#fig("2.12", [用作静电隔膜的平面聚光镜的草图，未受影响的循环束流与在场效应下偏转的提取束流之间的分离], "figures/fig_2_11.png", width: 86%)

在均匀场中经过距离 L 的偏转 $alpha approx tan alpha$ 的近轴近似可以从 $tan alpha = d x / d s$ 获得（式（2.14），使用 式（2.17） 去除时间，得到

#eqn("2.20", $
alpha = frac(q E_x L, beta_i p_(s 0) c) = frac(q E_x L, beta_i^2 E_i)
$)

在这一点上，与磁力的等效效果进行比较很有趣，写作$q E = q c beta B$。因此，

#eqblock($
E = c beta B quad upright("or") quad E_(upright([ G V / m ])) approx 0.3 beta B_(upright([ T ]))
$)

对于 $beta = 0.01$ 粒子来说，在 9 MV/m 的电场下可以实现与 1 T 磁场相当的偏转，但对于 $beta approx 1$ 粒子则无法实现。

在近轴抛物线近似（式（2.19））中，径向运动写为\[9\]

#eqn("2.21", $
x ( s ) = x_0 + x'_0 s + [frac(delta p, p) ( 2 - beta^2 ) - 1] frac(s^2, 2 rho_0)
$)

其中s为聚光镜框架中的纵坐标（图2.10）。

从 (X = 0,Y = 0) 处的原点（假设该位置为 $bold("v") upright("perp") bold("E")$）沿聚光器到 (X, Y(X)) 的轨迹长度为 (式（2.18）

#eqn("2.22", $
& l ( X ) #h(-0.17em) = #h(-0.17em) integral_0^X #h(-0.17em) #h(-0.17em) [1 + Y' ""^2 ( X )]^(1 / 2) #h(-0.17em) #h(-0.17em) d X\
 & = integral_0^X #h(-0.17em) [1 + (1 / beta_i sinh X / a)^2]^(1 / 2) #h(-0.17em) #h(-0.17em) #h(-0.17em) d X = - i a thin E i ( i X / a thin beta_i^(- 2) )\
 & approx X + frac(1, 6 beta^2) X^3 / a^2 + ( 1 / 3 - frac(1, 4 beta^2) ) frac(1, 10 beta^2) X^5 / a^4 + dots.h.c
$)

其中 Ei(x, k) 是第二类椭圆积分，i 是虚数单位，右侧是级数近似。

第 12.2.4 节 进一步解决了维恩滤波器问题，它是静电平面电容器和磁偶极子的组合，具有$bold("E")$ 和$bold("B")$ 场分量彼此垂直且垂直于纵轴。

#heading(level: 4, outlined: true, bookmarked: true)[环形偏转器]

环形聚光镜的草图，其中还定义了$r_0$（参考轴半径）和$R_0$（垂直曲率半径）。参考轴位于中平面，沿着电极之间的等电位$phi.alt = r_0 E_0 / 2$。此类静电弯曲包括

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [球形电容器，$R_0 = r_0$，静电势$phi.alt = E_0 r ( 1 / 2 - ln r / r_0 )$，以及],
    [•], [圆柱形电容器，$1 / R_0 = 0$，，静电势$phi.alt = E r ( r_0 / r - 1 / 2 )$。],
  )
]

#fig("2.13", [静电弯曲草图。径向电场区域定义在具有轴向和径向对称的同心电极（等电位面）之间。参考轨迹曲率半径$rho_0 = r_0$], "figures/fig_2_12.png", width: 86%)

沿参考轴的偏转角$alpha$满足式（2.3）。理想粒子沿光轴的能量满足式（2.2）。可以定义移动坐标系中的粒子坐标（参见第 3.2.2 节，图3.8），即弯曲平面中的$x = ( r - r_0 )$，沿垂直于后者的轴的y，以及$s = r_0 theta$。

A $delta p / p$ 非动量粒子的质量和速度与参考粒子不同。后两者随着粒子穿过弯曲处而变化，与场交换能量。结合这些效应，适当的近似可得出圆柱形冷凝器中的线性运动方程 ($1 / R_0 = 0$) \[9\]

#eqn("2.23", $
frac(d^2 x, d s^2) + frac(2 - beta^2, rho_0^2) x = frac(2 - beta^2, rho_0) frac(delta p, p) thin quad frac(d^2 y, d s^2) = 0
$)

通过与均匀磁场中的运动方程比较（参见第 3.2.2 节、式（3.15）与场索引$k = 0$），出现一个因子$2 - beta^2$，在相对论能量处趋向于1，如下$beta arrow.r 1$。

在环形偏转器 ($r_0 / R_0 eq.not 0$) 中，在非相对论情况下 ($beta approx 0$)，环形偏转器中的运动方程写为 \[12\]

#eqn("2.24", $
frac(d^2 x, d s^2) + frac(2 - c, rho_0^2) x = 2 / rho_0 frac(delta p, p) thin quad frac(d^2 y, d s^2) + c / rho_0^2 y = 0 thin #h(2em) upright("with") c = r_0 / R_0
$)

#heading(level: 4, outlined: true, bookmarked: true)[四极透镜 \[17\]]

当力平行于电场时，横向聚焦需要（在横向于四极轴的（x，y）平面中）

#eqn("2.25", $
E_x = - K x = - frac(partial phi.alt, partial x) thin #h(2em) E_y = + K y = - frac(partial phi.alt, partial y)
$)

$E_x$ 的“–”符号是一种约定。因此 $bold("E")$ 来自标量势

#eqn("2.26", $
phi.alt = K / 2 ( x^2 - y^2 )
$)

如果在电极上施加电势$plus.minus V / 2$（图 2.14），极尖半径为 a，则$K = - V / a^2$。

等势方程为

#eqn("2.27", $
y = plus.minus sqrt(x^2 - frac(2 phi.alt, K))
$)

一条双曲线，其轴与坐标轴成 45 度角。事实上，暂停一下

#eqblock($
vec(u, v) = mat(delim: "(", cos 45^compose, - sin 45^compose; sin 45^compose, cos 45^compose) vec(x, y) thin quad upright("so that") vec(x, y) = mat(delim: "(", cos 45^compose, sin 45^compose; - sin 45^compose, cos 45^compose) vec(u, v)
$)

在本次轴变更中，$phi.alt$ 变更为$phi.alt^(*) = K u v$。因此，倾斜 45 度的静电四极透镜实现了与磁性四极透镜相同的聚焦。

#fig("2.14", [静电四极透镜\[18\]。这是专为 50 keV 离子环设计的，工作电压范围为 kV], "figures/fig_2_13.jpg", width: 86%)

运动方程与磁四极透镜具有相同的形式（参见第 14.4.2 节），即

#eqn("2.28", $
cases(delim: "[", frac(d^2 x, d s^2) + K_x x & = 0, frac(d^2 y, d s^2) + K_y y & = 0) quad upright(" with ") K_x = - K_y = frac(- q, m v^2) V / a^2 = underbrace(frac(plus.minus 1, | E rho |), upright("electric") thin upright(r i g i d i t y ( E q . 2.2 ))) #h(-0.17em) #h(-0.17em) V / a^2
$)

静电四极透镜的相对效率

从 $bold("F") = q ( bold("E") + bold("v") times bold("B") )$ 得出 E 和 $beta c B$ 之间的等价性。技术确实允许电梯度超过 30 MV/m。以$beta = 0.1$为例，该电场的效果与$B = 30 times 10^6 / 0.1 c = 1$T等效；对于$beta = 1$，它对应于$B = 30 times 10^6 / c = 0.1$ T。这种相对低效率限制了静电透镜在低能束流线中的使用。

光学像差

有关电四极透镜的更多信息可以在\[17\]中找到。后者报告的模拟结果证明了数值积分在高阶光学像差方面的准确性。

该出版物还解决了通过集总 $( bold("E") thin bold("B") )$ 四极透镜消除二阶消色差的问题。使用其中的一对作为纳米探针中的终聚焦四极透镜双峰是第 12.2.2 节的主题。

#heading(level: 4, outlined: true, bookmarked: true)[静电镜]

平面聚光镜包括静电镜\[19\]。这些设备可用于较大的轨迹偏转，包括镜像。在后一种情况下，速度的纵向分量抵消并改变符号，这是逐步射线追踪有效处理的运动。

ZGOUBI 光学元件库中提供了两个此类器件的草图，如图 2.15 所示。

#fig("2.15", [静电 N 电极透镜聚光镜（此处 N = 3 个电极），左侧为直缝，右侧为圆形缝。它们在此示意图中用作偏转器，但该设备也可以在镜子模式下使用，或者在传输模式下用作聚焦或散焦透镜。 $( Z thin X thin Y = 0 )$ 是折弯平面。定义这些系统的参数包括电压$V_(1 - 3)$、板长度$L_(1 - 3)$和狭缝位置$Z_(1 thin 2)$或$R_(1 thin 2)$], "figures/fig_2_14.png", width: 86%)

直缝镜中的电势可以通过以下方式建模（在\[19\]之后，使用图2.15的符号）

#eqn("2.29", $
V ( Z thin Y ) = sum_(i = 2)^N frac(V_i - V_(i - 1), pi) arctan frac(sinh ( pi ( Z - Z_(i - 1) ) / D ), cos ( pi Y / D ))
$)

其中 N 是板对的数量，D 是它们的间隙。该模型假设中平面对称，以及宽度可忽略不计的无限狭缝。中平面场分量$E_Z$（以及导数，如果需要）通过微分获得，$E_Z = - d V ( Z ) / d Z$。

#fig("2.16", [用作多转飞行时间质谱仪的低能静电存储环。三板聚光镜用于聚焦（LH1-4，水平和 LV1-4，垂直）和弯曲（M1A-B 和 M2A-B）], "figures/fig_2_15.png", width: 86%)

圆形狭缝镜的势可以通过以下方式建模

#eqn("2.30", $
V ( r ) = sum_(i = 2)^N frac(V_i - V_(i - 1), pi) arctan (sinh frac(pi ( r - R_(i - 1) ), D))
$)

该模型假设中平面对称，并且狭缝的宽度可以忽略不计。首先通过微分导出中平面场$E_r ( r )$（及其 r 导数，如果需要）。然后使用对称性和麦克斯韦关系通过 Y 中的泰勒展开获得$bold("E") ( r thin Y )$ \[20\]。

图 2.16 显示了基于这些光学元件的用于质量分离的飞行时间环设计示例。有关该设备的更多信息可以在\[21\]中找到。

#heading(level: 4, outlined: true, bookmarked: true)[圆柱透镜]

使用圆柱透镜是因为其聚焦特性，在某些情况下与纵向加速度相结合。聚焦源于通过管之间间隙的径向速度的变化。可以写成

#eqblock($
Delta v_r = integral_(upright(( g a p ))) frac(q E_r ( r thin z ), m v_z) d z thin
$)

，z 为纵轴，r 为径向坐标，并假设旋转对称。

洛伦兹方程沿轨迹的数值积分需要了解势。产生电场，提供施加在带电粒子上的力。许多出版物一直在讨论圆柱透镜的分析建模以及这些模型的测试。以下是ZGOUBI光学元件库中的两个示例。

单电位透镜 \[17\]

单电位透镜的示意图如图 2.17 所示。这里假设绕 z 轴旋转对称。沿轴的静电势的各种模型可以在文献中找到，无论如何都没有那么不同。一种可能性是\[22\]

#eqn("2.31", $
V ( z ) = frac(V_2 - V_1, 2 omega D) [ln thin frac(cosh frac(omega (z + 1 / 2 L_2 + D), R_0), cosh frac(omega (z + 1 / 2 L_2), R_0)) + ln thin frac(cosh frac(omega (z - 1 / 2 L_2 - D), R_0), cosh frac(omega (z - 1 / 2 L_2), R_0))]
$)

z 的原点取于中心电极的中间，且 $omega$ = 1.318。

#fig("2.17", [单电位透镜，具有旋转对称性。这些管子的距离为 D，它们具有相同的直径，$2 R_0$。它们的长度和电势分别为$L_1 thin V_1$、$L_2 thin V_2$和$L_3 thin V_1$], "figures/fig_2_16.png", width: 86%)

微分提供沿纵轴的静电场分量$E_z ( z thin r = 0 ) = - d V ( z ) / d z$。径向和方位角场分量沿纵轴为零。它们的导数不是，离轴泰勒展开提供$bold("E") ( r thin z )$\[20，第 1.3.2 节\]。

关于单势透镜的更多信息可以在\[17\]中找到，包括射线追踪结果以及与径向运动微分方程 r(z) 数值解的比较，即

#eqn("2.32", $
frac(d^2 R, d z^2) + 3 / 16 (1 / V frac(d V ( z ), d z)|_(upright(r = 0)))^2 R = 0
$)

与 $R ( z ) = r ( z ) thin V^(1 / 4) ( z )$ 音高变量。

双电位透镜

这是一系列管子的基本光学模块，包括多间隙加速柱。在图 2.18 的几何结构中，在两个管之间的距离可以忽略不计的情况下，沿图 2.18 几何结构中的轴的电势分析模型为 \[23, 第 5 章, 第 5.1.2 节\] \[20, cf. EL2TUB\]

#eqn("2.33", $
V ( z ) = frac(V_2 - V_1, 2) thin upright("tanh") thin frac(omega z, R_0) + frac(V_1 + V_2, 2) #h(2em) ( D = 0 )
$)

使得$E_z ( z thin r = 0 ) = - d V ( z ) / d z$。 z 的原点是电极之间的中间位置，$omega = 1.318$。

#fig("2.18", [双电位透镜。这些管具有相同的直径$2 R_0$，其长度分别为$L_1$和$L_2$，电势为$V_1$和$V_2$], "figures/fig_2_17.png", width: 86%)

#fig("2.19", [20 keV 质子的会聚轨迹，双势透镜几何参数$L_1 = L_2 = 36$ cm，$R_0 = 10$ cm，$D = 1.2 thin R_0$，间隙电压$V_2 - V_1 = - 13$ kV], "figures/fig_2_18.png", width: 86%)

第二个模型假设两个管之间的距离 D 足够大，使得两个透镜的场衰减不会重叠。上面写着

#eqn("2.34", $
V ( z ) = frac(V_2 - V_1, 2) thin frac(1, 2 omega D / R_0) thin ln thin frac(upright("cosh") thin omega thin frac(z + D, R_0), upright("cosh") thin omega thin frac(z - D, R_0)) quad + frac(V_1 + V_2, 2) #h(2em) ( D > R_0 )
$)

图 2.19 显示了使用该模型计算的会聚质子轨迹的示例。

如果对超过 2 个管的串进行建模，例如加速柱、上游端透镜（分别为下游端），则使用 $V_1 = 0$（分别为 $V_2 = 0$）进行建模。

#heading(level: 3, outlined: true, bookmarked: true)[2.2.3　周期结构]

周期性静电结构通常出现在环中。 ELISA、UMER 和 Electron Analog 是三个示例，分别如图 2.7、2.8 和 2.9。

在上述近轴光学假设中，电场垂直于速度矢量，假设束流和电场之间的能量交换可以忽略不计，粒子运动遵循贝塔振荡运动原理。基本理论材料可以在章节中找到。 3-9。

然而，这些假设可能会产生误导，贝塔振荡运动过程中的加速或减速可能会产生明显的影响。边缘场也可能影响粒子运动。这另外转化为横向和纵向运动之间的耦合。逐步射线追踪不受这些限制，因为可以根据需要使场模型尽可能准确，而数值积分则考虑了可能的能量变化和耦合。

静电环是典型的同步加速器类型的束流仪器。纵向束流处理可以使用射频系统来进行束流聚集或加速或减速。弯曲电压和透镜电压在加速过程中呈斜坡状。请注意，后者原则上可能比涡流是限制因素的磁光学更快。

使用静电场进行循环加速？

是否可以使用直流电压在闭合轨道上加速？答案是“不”。

#fig("2.20", [顶部：静电力的作用仅取决于 A 和 B、$V_A$ 和 $V_B$ 处的电压，与路径无关。底部：闭合路径的情况，粒子沿 (2) 损失能量，沿 (1) 获得能量], "figures/fig_2_19.png", width: 86%)

力$bold("F") = q bold("E")$在从A到B的路径上（上图2.20）仅取决于初始状态和最终状态$U_A = q V_A$和$U_B = q V_B$（式（2.7），它不依赖于路径的细节。因此，使用静电场（$bold("E") = - bold("grad") V ( bold("R") )$）不可能像$integral.cont bold("F") . d bold("s") upright(=) 0$那样加速在闭合路径（下图2.20）上行进的粒子，因此，圆形机器中的直流电压间隙不会产生能量增益。

#heading(level: 3, outlined: true, bookmarked: true)[2.2.4　自旋进动]

考虑经典模型，该模型将电荷 q 和质量 m 的粒子的自旋角动量 $bold("S")$ 与自旋电荷的磁矩 $upright(bold(mu)) = ( 1 + G ) frac(q, 2 m) bold("S")$ 相关联 \[24, 第 2.2 节\]。在该模型中，在环境磁场$bold("B")_a$的作用下，$bold("S")$承受扭矩

#eqn("2.35", $
frac(d bold("S"), d t) = ( 1 + G ) frac(q, 2 m) bold("S") times bold("B")_a
$)

在光学系统的静电场$bold("E")$中行进的粒子在其静止坐标系中经历磁场（$bold("B")_a$），该磁场是前者的洛伦兹变换（它还经历一个不与$upright(bold(mu))$耦合的电场）。用实验室电场表达$bold("B")_a$可得出自旋进动的微分方程，

#eqn("2.36", $
frac(d bold("S"), d s) = bold("S") times frac(upright(bold(omega)), B rho)
$)

围绕进动矢量

#eqn("2.37", $
upright(bold(omega)) = gamma (a + frac(1, 1 + gamma)) frac(bold("E") times upright(bold(beta)), c)
$)

在这些表达式中，$bold("S")$ 在粒子系中，它没有经过洛伦兹变换，所有其他量，包括时间，都在实验室系中表达。

#heading(level: 2, outlined: true, bookmarked: true)[2.3　练习]

#exer("2.1", [平面聚光镜；旋转运动])

解答2.4

本练习考虑平行板冷凝器中的电子动力学。使用WIENFILTER来模拟它，硬边场模型。

取电容器长度1 m，电场$| E | = 0.98$ MV/m。注意：这个电场值的原因可以在练习 12.13等中找到，这是用作自旋旋转器的维恩滤波器的最佳场设置。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [绘制穿过冷凝器的对称悬链线图。对照理论检查粒子的横向偏移和轨迹长度。],
    [(b)], [生成 $( Y_(upright("num")) - Y_(upright("th")) ) / Y_(upright("th"))$ 作为积分步长函数的图表。 $Y_(upright("num"))$：冷凝器下游端的粒子偏移，来自数值积分。 $Y_(upright("th"))$：理论期望，式（2.18）。使用 REBELOTE\[IOPT=1\] 作为 do 循环，在每次传递时更改积分步长 WIENFILTER\[XPAS\]。],
    [(c)], [在开始时添加与电场$bold("E")$ 平行的自旋。以与 (b) 类似的方式生成 $( theta_(upright("num")) - theta_(upright("th")) ) / theta_(upright("th"))$ 作为积分步长函数的图。 $theta_(upright("num"))$：冷凝器下游端的自旋角，来自数值积分。 $theta_(upright("th"))$：理论期望，式（2.36）和2.37。],
  )
]

对于旋转跟踪，添加 SPNTRK。

#exer("2.2", [环形偏转器])

解答2.4

使用 ELCYLDEF 模拟环形偏转器。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [建立一个模拟，表明在近轴假设中，在圆柱形聚光镜中，发散束流在偏转 $alpha = pi / sqrt(2)$ 后重新聚焦。测试数值解的收敛性与积分步长的关系。],
    [(b)], [制作焦平面处的像差曲线T(Y)。可以使用 AUTOREF 将移动框架移动到后者。],
  )
]

#exer("2.3", [飞行时间质谱仪环])

解答2.4

多转存储是在紧凑的设备中实现高分辨率质量分离的便捷方法。静电镜是低能存储环的偏转器和聚焦光学元件的潜在候选者。图 2.16 中显示的设计是一个示例。本练习回顾了其各个方面。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [环的参数如表2.1所示。对聚焦镜头（LH，MOD = 22 和 LV，MOD = 21）和弯曲镜头（MA 和 MB，MOD = 11）使用带有适当 MOD 选项的 ELMIR。构建ZGOUBI输入数据文件。在实验室坐标中生成环的概要。产生铃声、色品。生成光学函数图。 TWISS 可以用于此目的。生成几十个转弯的水平或垂直轨迹图。],
    [(b)], [产生色品扫描（即波数作为动量偏移的函数）。],
    [(c)], [产生 1000 转水平和垂直相空间运动，直至最大稳定振幅。],
    [(d)], [在 20 圈后生成由两个质量组成的束的飞行时间直方图：$M 1 = 26.082$ GeV 和 $1.0004 times M 1$。两个束团的平均能量为 400 keV，均方根能量扩散$delta E / E = 10^(- 4)$，均方根发射度$epsilon.alt_x / pi = 0.02138 10^(- 6)$ m 和$epsilon.alt_z / pi = 0.0106 10^(- 6)$ m。所有粒子同时从 s = 0 离开。],
  )
]

#tabcap("2.1")[给出了环半单元的参数，因为该单元是对称的。参考图2.16：该参数列表从长漂中心（$s = 0$）开始，顺时针方向走]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (9fr, 9fr, 24fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [粒子], [], [ $upright(N)_2$ ],
    [弥撒], [乌玛], [ 28 ],
    [弥撒], [GeV], [ 26.082 ],
    [收费], [|e|], [ 1 ],
    [动能], [keV], [ 400 ],
    table.cell(colspan: 3)[几何],
    [环周长$""^(upright("a"))$], [厘米], [ 393.73658 ],
    [冷凝器间隙高度], [米], [ 0.012 ],
    [LH、LV 缝隙数], [], [ 2 ],
    [M 中的狭缝数量], [], [ 6 ],
    table.cell(colspan: 3)[长度，电极长度],
    [漂移], [（厘米）], [ 30.7 ],
    [LV1], [(3 $times$ 厘米)], [ 2.525, 1.25, 2.525 ],
    [漂移], [], [ 1.2 ],
    [LH1], [(3 $times$ 厘米)], [ 2.525, 1.25, 2.525 ],
    [漂移], [（厘米）], [ 11.6 ],
    [M1], [(7 $times$cm)], [ 4.275, 5 $times$ 0.4163, 10 ],
    [漂移], [（厘米）], [ 6.00217933 ],
    table.cell(colspan: 3)[电极电压，按顺序],
    [LV1], [(V)], [ 0, 115, 0 ],
    [LH1], [(V)], [ 0, 40, 0 ],
    [M1A], [(V)], [ 0, 5 $times$ 200, 400 ],
    table.hline(stroke: 0.7pt),
  )
]

使用 PARTICUL\[M=M1,M2\] 定义两个不同的质量 \[20，参见.特别\]。

#exer("2.4", [双电位圆柱透镜中的会聚光线])

解答2.4

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [使用分析模型 EL2TUB 重现图 2.19。检查整个透镜的质子刚性的演变。],
    [(b)], [重复，使用带有一维静电场图的 ELREVOL。],
  )
]

#exer("2.5", [AGS 电子模拟])

解答2.4

图 2.9 给出了 AGS 电子模拟的示意图。其参数如表2.2所示。请参阅章节。关于贝塔振荡运动的初步概念参见图8和图9。

#tabcap("2.2")[AGS电子模拟参数\[15\]]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (9fr, 3fr, 6fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [注入能量，$T_i$], [MeV], [ 1 ],
    [最大能量，$E_(upright("max"))$], [MeV], [ 10 ],
    [物理半径，R], [脚], [ 22.5 ],
    [曲率半径，$rho$], [英尺], [ 15 ],
    [晶格单元], [], [FOFDOD],
    [细胞数量，N], [], [ 40 ],
    [场指数，n], [], [ 225 ],
    [每个单元的相位超前], [], [ $approx pi / 3$ ],
    table.hline(stroke: 0.7pt),
  )
]

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [根据这些信息，构建电子模拟的模拟文件。绘制其光学函数图。],
    [(b)], [将电子束加速，从 1 MeV 到 10 MeV。生成水平和垂直相空间的图。],
  )
]

检查电子感应加速器阻尼，与理论值比较。

#heading(level: 2, outlined: true, bookmarked: true)[2.4　本章习题解答：静电系统]

2.1 平面聚光镜；旋转运动

(a) 悬链线

表 2.3 给出了悬链线的输入数据文件。 OBJET 下的初始坐标通过以下方式确定：

– 在一半长度（50 cm）内进行初步模拟，垂直于$bold("E")$发射电子。预期横向偏移为 Y = 22.8948628 (式（2.18），这就是射线追踪产生的结果

– 该模拟还给出了 50 厘米后的电子相对刚度 D，以及轨迹角 T。

1 m 长聚光镜的初始坐标为 Y、-T 和 D。

悬链线和电子动量的演化如图2.11所示。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； Y(X) 为 2/\[8, 2\]，D(X) 为 2/\[8, 1\]； 7 绘制。

#tabimg("2.3", [模拟输入数据文件：沿着悬链线推动电子通过电容器], "figures/tab_2_2.png", width: 90%)

#tabimg("2.4", [模拟输入数据文件：沿着悬链线推动电子通过电容器。重复 1,000 次，每次采用不同的积分步长], "figures/tab_2_3.png", width: 64.1%)

最终坐标可以在执行列表 ZGOUBI.res 的 DRIFT 下找到：

#codefig("figures/fig_2_20.png", width: 90%)

可以验证它们与输入数据文件中 OBJET 下的初始值非常接近，正如预期的那样。

此列表包括超过 $X : 0 arrow.r 1$ m 的轨迹长度 $S = 1.1275340$ m，或该值的一半，即 0.563767 m，超过 $X : 0 arrow.r 0.5$ m。这与 $X = 0.5$ m、$beta_i = 0.804837$ 和 $a = beta_i E_i / E_x$ 以及 $E_i = 860998$ eV 和 $E_x = 0.98$ MV 所采用的式（2.22）一致。

(b, c) 对步长的敏感度。自旋进动

表 2.4 给出了步长扫描的输入数据文件。扫描基于 REBELOTE\[IOPT = 1, LMNT = WIENFILT, KPRM = 8 0\]，这会导致 1,000 次通过聚光镜，每次初始条件相同，步长 XPAS 的值不同（WIENFILT 下的参数号 80）。步长值范围为 0.001 至 5 cm，增量为 $( 5 - 0.001 ) / ( 1000 - 1 ) approx 5 times 10^(- 3)$ cm

#fig("2.21", [悬链线运动。对数值积分收敛的步长大小的敏感性。左垂直轴，方形标记：径向偏移。右轴，圆圈：自旋旋转], "figures/fig_2_21.png", width: 86%)

#tabimg("2.5", [输入数据文件：通过圆柱形聚光镜跟踪以初始水平角$T_0 = 0 thin plus.minus 0.1$ mrad 发射的三个正电子], "figures/tab_2_4.png", width: 90%)

扫描结果如图2.21所示。旋转结果可以在 ZGOUBI.res 的“SPNTRK MATRIX”下找到，即（摘录）：

#codefig("figures/fig_2_22.png", width: 90%)

2.2 环形偏转器

(a) 重新聚焦于 $alpha = pi / sqrt(2)$ rad

表 2.5 给出了圆柱形聚光镜中 $alpha = pi / sqrt(2)$ rad 射线追踪的输入数据文件。 图 2.22 显示了一对轨迹，在 $pi / sqrt(2)$ 偏转后重新聚焦。

图2.23 显示了结果对积分步长的敏感性。无论$T_0 = plus.minus 0.1$ mrad 还是小一百倍，图表都保持不变。

(b) 焦平面处的像差曲线

可以使用之前的数据文件，但有以下变化：

– 使用 OBJET\[KOBJ = 1, IMAX = 41\] 生成使用 $T_0 i n [ - 20 thin 20 ]$ mrad 发射的 41 个粒子，如下所示：

#codefig("figures/fig_2_23.png", width: 90%)

– 在 ELCYLDEF 之后添加 AUTOREF\[I = 2\]，这将导致移动框架移动到由粒子 1、3 和 5 形成的腰部 \[20，参见.自动参考\]

– 在 AUTOREF 之后添加 FAISTORE\[FNAME = zoubi.fai\]，以记录该位置的粒子数据。

#fig("2.22", [圆柱形聚光镜中的近轴聚焦。显示的三个轨迹的发射角分别为 0 和 $plus.minus 0.1$ mrad。收敛位置在$alpha = pi / sqrt(2) = 2.22144$rad偏转之后], "figures/fig_2_24.png", width: 86%)

以下 gnuplot 脚本生成水平相空间图（图 2.24）：

#codefig("figures/fig_2_25.png", width: 90%)

2.3 飞行时间质谱仪环

(a) TOF 环数据文件。光学

$bullet$ 输入数据文件。概要。

该问题的输入数据文件如表 2.6 所示。

环的概要可以使用 zpop 获得，图 2.25。

#fig("2.23", [圆柱形聚光镜中的近轴聚焦。该图显示了腰部到轨迹 1（使 OBJET 的所有坐标均为空）的纵向 ($delta X$) 和径向 ($delta Y$) 距离的相对变化，作为积分步长的函数], "figures/fig_2_26.png", width: 86%)

#fig("2.24", [127.2 度偏转环形聚光镜焦点处的像差曲线：二阶（六极）像差，$Y prop T^2$，弯曲元件中典型的几何非线性], "figures/fig_2_27.png", width: 86%)

#tabimg("2.6", [模拟输入数据文件。左：TOF 环的一半，从长直道的中间开始。该文件还定义了序列段 half-ring\_S 到 half-ring\_E，用于后续文件中的 INCLUDE。右图：使用 TWISS 计算光学函数，SYSTEM 命令运行取自 \[pathTo\]/ZGOUBI-code/toolbox/gnuplotFiles/gnuplot\_TWISS/ 文件夹的 gnuplot 脚本，该脚本绘制从 ZGOUBI.TWISS.out 读取的光学函数], "figures/tab_2_5.png", width: 90%)

#fig("2.25", [半个 TOF 环的概要图（中心漂移除外，未显示），以及 400 keV 和 $+ / -$20% 的参考轨迹。使用 zpop 获得的图形：菜单 7, 2/\[48, 42\] 为 Y(X) 坐标，7 为绘图], "figures/fig_2_28.png", width: 86%)

$bullet$ 光学参数、光学功能。

表 2.6 中的输入数据文件运行 TWISS 命令。这会生成 ZGOUBI.TWISS.out，其中包含光学参数。摘录：

#codefig("figures/fig_2_29.png", width: 90%)

#fig("2.26", [TOF 环上的光学函数，从 ZGOUBI.TWISS.out 读取], "figures/fig_2_30.png", width: 86%)

该文件 ZGOUBI.TWISS.out 还包含沿结构的光学函数。它们是使用 gnuplot\_TWISS.gnu（表 2.6）、图 2.26 绘制的。

$bullet$ 环周围的轨迹。

沿结构的轨迹是使用先前的输入数据文件表 2.6 获得的，并进行了一些更改，如下所示。使用以下对象：

#codefig("figures/fig_2_31.png", width: 90%)

粒子数据记录在 ZGOUBI.plt 中，这是使用选项触发的：

#codefig("figures/fig_2_32.png", width: 90%)

多圈，这里80圈，使用REBELOTE：

#codefig("figures/fig_2_33.png", width: 90%)

结果如图 2.27 所示。

#fig("2.27", [粒子绕环超过 80 圈的垂直轨迹。 LH 和 LV 电位分别约为 38 V 和 76 V。 a：初始$z ( s = 0 ) = 0.07$毫米。 b：初始$z ( s = 0 ) = 0.25$mm，振幅失谐使分数调谐接近$nu_y = 0.5$，相空间中的岛结构（见图2.29），导致轨道在两圈内闭合。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2\[6, 4\]选择Z(S)； 7 绘制], "figures/fig_2_34.png", width: 86%)

(b) 色品扫描。

表 2.7 给出了波数扫描作为动量函数的输入数据文件。结果如图 2.28 所示。

#tabimg("2.7", [模拟输入数据文件：调谐扫描与动量。该文件包括表 2.6 中定义的序列段 half-ring\_S 到 half-ring\_E], "figures/tab_2_6.png", width: 90%)

#fig("2.28", [色品，$d nu_x / thin d p / p$（红色，方形标记）和$d nu_y / thin d p / p$（蓝色，圆形）。 LH 和 LV 电压分别为 40 伏和 115 伏], "figures/fig_2_35.png", width: 86%)

(c) 1000 转相空间。

初始轨迹坐标的定义可以使用OBJET\[KOBJ = 2\]。使用 REBELOTE\[NPASS = 999, K = 99\] 进行 1000 圈循环。结果如图 2.29 所示。

#fig("2.29", [水平（a）和垂直（b）相空间，绕环1000圈。 LH 和 LV 电位分别约为 38 V 和 76 V。非线性垂直运动导致振幅向分数$nu_y = 0.5$失谐并形成孤岛], "figures/fig_2_36.png", width: 86%)

(d) 直方图。

初始轨迹坐标的定义可以使用MCOBJET\[KOBJ = 3\]。使用 REBELOTE\[NPASS = 19, K = 99\] 进行 20 圈循环。结果如图 2.30 所示。

#fig("2.30", [质量 M1 和 M2 在 5 圈和 20 圈时的飞行时间直方图，在 s = 0 时观察到], "figures/fig_2_37.png", width: 86%)

2.4 双势圆柱透镜中的会聚光线

(a) 使用分析建模EL2TUB。

用于生成图 2.19 的输入数据文件如表 2.8 所示。

该图是使用zpop：菜单7获得的； 1/1 打开ZGOUBI.plt； 2/\[6, 2\]（Y 与 s）或 \[6, 4\]（Z 与 s）； 7 绘制

#tabimg("2.8", [模拟输入数据文件：在双电位圆柱透镜中跟踪 20 keV 质子], "figures/tab_2_7.png", width: 90%)

质子刚性预计将从$B rho_(upright("in")) = 0.020435$ T m (20 keV) 增加到$B rho_(upright("out")) = 0.026249$ T m (33 keV)，比率为$B rho_(upright("out")) / B rho_(upright("in")) = 1.2845$，如图 2.31 所示。

#fig("2.31", [穿过镜头的动量偏移$( p - p_0 ) / p_0$ 的演变。使用 zpop 获得的图表：菜单 7, 2/\[6, 1\] 的 $( p - p_0 ) / p_0$ 与 s； 7 绘制], "figures/fig_2_38.png", width: 86%)

(b) 使用 ELREVOL 和一维静电场图。

继续执行以下步骤：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [使用单个粒子运行上一个问题，所有初始坐标和动量偏移设置为 EL2TUB\[IL = 2\]],
    [•], [从 ZGOUBI.plt 中通过 EL2TUB 读取生成的粒子的逐步 X 坐标和电子组件$E_X ( X )$],
    [•], [在 ascii 文件中重写它，例如 el2tub.map，采用 ELREVOL 可以读取的正确格式（两列，第 1 列是$X upright(() s t e p )$，第 2 列是$E_X upright(() s t e p )$）],
    [•], [使用适当的数据列表将 EL2TUB 更改为 ELREVOL，并使用 el2tub.map 作为场映射数据文件（有关 ELREVOL 数据列表及其格式，请参阅\[20, Lookup INDEX for EL2TUB\]）],
  )
]

运行该新文件。预期结果基本相同。可能会出现一些差异，原因是

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [场图网格大小（即 EL2TUB 上的积分步长）：根据轨迹结果收敛所需增加网格密度],
    [•], [ELREVOL 场映射的积分步长。使其小于网格尺寸大多是无效的。],
  )
]

2.5 AGS 电动模拟

构建 AGS 电气模拟并操作它是留给读者的。有关实验和环的所有详细信息可以在 \[25，D 部分，第 38 节\] 中找到。

ELCYLDEF 可用于弯曲，零磁场的 WIENFILTER 可能会工作，因为偏转很小（因此遵守式（2.20），有待证实。ELMULT 可用于两个四极透镜系列，聚焦和散焦。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [J.D. Cockcroft, E.T.S. Walton, Experiments with High velocity positive ions. Proc. R. Soc. Lond. A136, 619–630 (1932)])

#bibitem("2", [Figure 2.1: Credit Reider Hahn, Fermilab])

#bibitem("3", [T. Roser, A. Zelensky, Private Communication (BNL, 2021)])

#bibitem("4", [A.I. Yavin, The AVF cyclotron. Phys. Today 15(5), 19–25 (1962). https:\//doi.org/10.1063/1.3058175])

#bibitem("5", [G. Clausnitzer, History of polarized ion source developments, in International Workshop on Polarized Ion Sources and Polarized Gas Jets. ed. by Y. Mori (KEK, Tsukuba, Japan, 1990). https:\//inis.iaea.org/collection/NCLCollectionStore/\_Public/22/051/22051667.pdf])

#bibitem("6", [W. Wan, Aberration correction in microscopes, in TU4PBI02 Proceedings of PAC09 (Vancouver, BC, Canada)])

#bibitem("7", [Figure 2.3: © Dreebit GmbH])

#bibitem("8", [M. Paraliev, in Proceedings of the CAS-CERN Accelerator School:Beam Injection, Extraction and Transfer. ed. by B. Holzer (Erice, Italy, 2017); CERN Yellow Reports: School Proceedings, Vol. 5/2018, CERN-2018-008-SP (CERN, Geneva, 2018), pp. 363–394, https:\//doi.org/10.23730/CYRSP-2018-005 Figure 2.5: CERN, 2018. https:\//creativecommons.org/licenses/by/4.0; no change to the material])

#bibitem("9", [P.J. Bryant, Transverse motion and electrostatic elements, Lecture 3, in Introduction to Particle Accelerators. (Joint Universities Accelerator School, Archamps, 2010). Figure 2.4: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("10", [S. Pape Møller, Design and first operation of the electrostatic storage ring, ELISA, in Proceedings of EPAC’98 Accelerator Conference (Stockholm, 1998). https:\//accelconf.web.cern.ch/e98/PAPERS/THZ01A.PDF Figure 2.7: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("11", [R.A. Kishek et al., Benchmarking space charge codes against UMER experiments, in WEA3MP03 Proceedings ICAP 2006 (Chamonix, France, 2006). http:\//accelconf.web.cern.ch/icap06/HTML/AUTHOR.HTM Figure 2.8: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("12", [A. Septier (ed.), Focusing of Charged Particles, vol. I, II (Academic, 1967)])

#bibitem("13", [W. Kalbreier, N. Garrel, R. Guinard, R.L. Keizer, K.H. Kissler, Layout, design, and construction of the electrostatic separator system of the LEP e+ e– Collider, in Proceedings of EPAC, vol. 2 (1988) or CERN SPS/88-20 (ABT)])

#bibitem("14", [J.J. Welch et al., Commissioning and performance of low impedance electrostatic separators for high luminosity at CESR, in Proceedings of the 1999 Particle Accelerator Conference (New York, 1999). https:\//accelconf.web.cern.ch/p99/PAPERS/TUA156.PDF Figure 2.3: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("15", [G.K. Green, E.E. Courant, The proton synchrotron. Part D, Sect. 38, The electron analog, in Handbuch der Physik, Band XLIV (Springer, Berlin 1959), p. 319. Figure 2.9: Springer, All rights reserved])

#bibitem("16", [G. Leleux, Accélérateurs Circulaires, in INSTN Lectures (Saturne, CEA Saclay, 1978). ((unpublished))])

#bibitem("17", [F. Méot, Generalization of the Zgoubi method for ray-tracing to include electric fields. NIM A 340, 594–604 (1994)ADShttps:\//doi.org/10.1016/0168-9002(94)90143-0])

#bibitem("18", [C.P. Welsch, Design studies of an electrostatic storage ring, in Proceedings of the 2003 Particle Accelerator Conference. Figure 2.14: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("19", [S.P. Karetskaya et al., Mirror-bank energy analyzers, in Advances in Electronics and Electron Physics, vol. 89 (Academi, 1994), pp. 391–491])

#bibitem("20", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. An up-to-date version of the guide can be found at: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("21", [M. Baril, F. Méot, D. Michaud, Design study of a compact multiturn time of flight mass spectrometer. Internal Report CEA DSM DAPNIA/SEA-00-08 (2008)])

#bibitem("22", [A. Septier, Cours du DEA de physique des particules, optique corpusculaire, in Electron Beams, Lenses, and Optics, Université d’Orsay 1966–1967, vol. I, ed. by J.C. El-Kareh (Academic, New York and London, 1970), pp.38–39])

#bibitem("23", [A. Galejs, P.H. Rose, Optics of electrostatic tubes, in Focusing of Charged Particles, vol. 2, ed. by A. Septier (Academic, 1967)])

#bibitem("24", [F. Méot, Spin dynamics, in Polarized Beam Dynamics and Instrumentation in Particle Accelerators, USPAS Summer 2021 Spin Class Lectures. (Springer Nature, Open Access, 2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

#bibitem("25", [G.K. Green, E.E. Courant, The electron analog, in Handbuch der Physik, vol. XLIV, (Springer, Berlin, 1959), p.319])
