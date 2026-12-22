#import "../template.typ": *
#import "../figures.typ": *

#ch[第 8 章　单相流体中的自然对流与膜状凝结]

#quote-block[
  万物各有其天然的归宿：重物向下，火焰向上，江河奔向大海。\
  #align(right)[——改编自 R. 伯顿《忧郁的解剖》，1621 年]
]

== 8.1　范围

本章其余的对流过程大多由重力驱动。与驱动力位于流体外部的强制对流不同，所谓自然对流过程是由加热或冷却直接在流体内部产生的体积力驱动的。两种机制异常相似：单相自然对流与膜状凝结。由于共性甚多，本章同时处理二者，先并排建立两套控制方程，再分别讨论：8.3、8.4 节讲对流，8.5 节讲凝结。第 9 章讲述涉及相变的其他自然与强制对流过程（膜状凝结之外），包括：

• 核态沸腾：与本章过程相比高度无序。

• 膜态沸腾：与膜状凝结非常相似，常只需修正膜状凝结预测。

• 滴状凝结：与核态沸腾类似。

== 8.2　膜状凝结与自然对流的性质

*描述。* 自然对流最简单的情形见图 8.1 左：竖直等温板冷却邻近平行流体，冷却后的流体变密而下沉形成边界层；若板比周围流体热，则图倒置，流体向上浮升。相应的膜状凝结见图 8.1b：等温竖直板冷却邻近蒸汽，蒸汽凝结并在壁上形成液膜。液膜通常很薄，流动方式很像边界层；自然对流可向上或向下携带流体，凝结液只能向下流。液膜温度从冷壁的 $T_w$ 升到外缘的饱和温度 $T_"sat"$。

两种问题中边界层或液膜通常足够薄，满足边界层近似。另一共同特点是 $delta$ 与 $delta_t$ 密切相关：凝结膜中二者相等，因为凝结膜外缘同时是两种边界层的外缘；自然对流中当 $"Pr"$ 约为 1 或更小时二者近似相等，因为所有被冷却（或加热）的流体都必须向下（或向上）浮沉。当 $"Pr"$ 很大时，高黏度浮升流体还会拖曳未加热流体，使 $delta$ 可大于 $delta_t$。下面分析假定 $delta approx delta_t$。

#fig("8.1", [自然对流与膜状凝结的对流边界层。两图中（尤其膜状凝结图）$y$ 坐标被拉伸，使各层看起来比实际厚。])

*控制方程。* 为描述层流膜状凝结与层流自然对流，必须在动量方程中加入重力项。在式 (6.13) 各项量纲一致的基础上，考虑 $x$ 方向的重力分量 $+g$（图 8.1 中 $x$ 与 $g$ 均向下）：

#eqn("8.2", $ u (partial u)/(partial x) + v (partial u)/(partial y) = -1/rho (d p)/(d x) + g + nu (partial^2 u)/(partial y^2) $)

两种问题的压力梯度均为边界层外的静水压力梯度：

#eqn("8.3", $ (d p)/(d x) = rho_infinity g quad ("自然对流"), quad (d p)/(d x) = rho_g g quad ("膜状凝结") $)

其中 $rho_infinity$ 是未受扰动流体密度，$rho_g$ 与 $rho_f$ 分别是饱和蒸汽与液体密度。于是

#eqn("8.4", $ u (partial u)/(partial x) + v (partial u)/(partial y) = (1 - rho_infinity/rho) g + nu (partial^2 u)/(partial y^2) quad ("自然对流") $)
#eqn("8.5", $ u (partial u)/(partial x) + v (partial u)/(partial y) = (1 - rho_g/rho_f) g + nu (partial^2 u)/(partial y^2) quad ("膜状凝结") $)

共同的壁面边界条件：

#eqn("8.6a", $ u(y = 0) = 0 quad ("无滑移"), quad v(y = 0) = 0 quad ("无流体流入壁面") $)

第三个边界条件不同：

#eqn("8.6b", $ (partial u)/(partial y)|_(y=delta) = 0 quad ("凝结：膜外缘剪应力可忽略"), quad u(y = delta) = 0 quad ("自然对流：边界层外流体静止") $)

两种情况的能量方程都是式 (6.40)：$u partial T\/partial x + v partial T\/partial y = alpha partial^2 T\/partial y^2$。关键在于动量方程现在与能量方程耦合：自然对流中速度由浮力项 $(1 - rho_infinity\/rho)g$ 驱动，而 $rho = rho(T)$；膜状凝结中动量方程的边界条件含膜厚 $delta$，而 $delta$ 又需由膜的能量平衡（潜热吸收量）求出，从而把 $(T_"sat" - T_w)$ 带入动量方程解中。这与强制对流平表面问题不同，后者可先完全解出动量方程再解能量方程。

== 8.3　竖直等温表面上的层流自然对流

*量纲分析与实验数据。* 利用热膨胀系数 $beta$ 把浮力项中的 $(rho - rho_infinity)$ 换成 $(T - T_infinity)$：

#eqn("8.7", $ beta equiv 1/hat(v) (partial hat(v))/(partial T)|_p = -1/rho (partial rho)/(partial T)|_p approx -1/rho (rho - rho_infinity)/(T - T_infinity) = -((1 - rho_infinity/rho))/(T - T_infinity) $)

液体与饱和蒸汽的 $beta$ 取附录 A 数据；理想气体 $beta = 1\/T$。对图 8.2 所示比环境热的竖直表面（或图 8.1a 冷板），把 $(1 - rho_infinity\/rho)g$ 换为 $-g beta(T - T_infinity)$，动量方程成为

#eqn("8.8", $ u (partial u)/(partial x) + v (partial u)/(partial y) = -g beta(T - T_infinity) + nu (partial^2 u)/(partial y^2) $)

密度 $rho$ 被消去，动量与能量方程的耦合显而易见。控制方程中 $g beta$ 只以乘积出现，而 $(T - T_infinity)$ 显式出现，因此自然对流中 $h$ 不能取为与 $Delta T$ 无关。

自然对流换热系数的量纲函数方程为

$ h "或" overline(h) = f n(k, abs(T_w - T_infinity), g beta, nu, alpha, x "或" L) $

七个变量涉及 W、m、s、K 四个量纲，因此有三个 $pi$ 组：

#eqn("8.9", $ "Nu"_L equiv (h L)/k, quad "Pr" equiv nu/alpha, quad "Gr"_L equiv (g beta Delta T L^3)/nu^2 $)

第三个是新出现的格拉晓夫数 $"Gr"_L$。预期自然对流关联式形式为

#eqn("8.10", $ "Nu"_L = f n("Gr"_L, "Pr") $)

$g beta Delta T$ 是单位质量流体所受浮力，忽略阻力时经距离 $L$ 加速可达速度 $sqrt(2 g beta Delta T L)$，故 $"Gr"_L$ 正比于 $"Re"^2$。层流强制对流 $"Nu"_L prop "Re"_L^(1/2)$，因此这里可预期 $"Nu"_L prop "Gr"_L^(1/4)$。乘积 $"Gr"_L "Pr"$ 称为瑞利数

#eqn("8.11", $ "Ra"_L equiv "Gr"_L "Pr" = (g beta Delta T L^3)/(alpha nu) $)

多数自然对流分析取

#eqn("8.12", $ "Nu" = f n("Ra" ("最重要自变量"), "Pr" ("次要参数")) $)

图 8.3 汇集 Churchill 与 Chu 整理的高质量竖直等温表面自然对流数据，瑞利数跨越 13 个数量级。数据在 $"Ra"_L\/[1 + (0.492\/"Pr"^(9\/16))^(16\/9)] approx 10^8$ 以内吻合数个百分点，这正是边界层开始呈现湍流行为之处；之后总努塞尔数数据明显散乱。对 $"Ra"_L < 10^9$ 的层流，Churchill 与 Chu 推荐

#eqn("8.13a", $ "Nu"_L = 0.68 + (0.670 "Ra"_L^(1\/4))/[1 + (0.492/"Pr")^(9\/16)]^(4\/9) $)

其形式与量纲分析及 Squire、Eckert 的经典理论一致，常数和 Pr 依赖由 13 个独立研究的数据拟合；附加常数 0.68 处理低 $"Ra"_L$ 时边界层行为开始破坏的情形。对更高瑞利数（$>10^9$ 边界层变湍流），推荐

#eqn("8.13b", $ "Nu"_L = {0.825 + (0.387 "Ra"_L^(1\/6))/[1 + (0.492/"Pr")^(9\/16)]^(8\/27)}^2 $)

适用于所有 $"Ra"_L$ 与 $"Pr"$，但对层流式 (8.13a) 更准确。两式对恒壁温或恒热流均可用，物性按平均膜温 $T_f = (T_infinity + T_w)\/2$ 取值。

#fig("8.2", [竖直受热板上的自然对流。])
#fig("8.3", [Churchill 与 Chu 对竖直等温表面数据的关联（适用全部 Pr 范围）。])

#example("8.1", [验证表 1.1 中的换热系数])[
  求 20 °C 空气邻近 0.30 m 高、50 °C 竖直壁时的 $h$。

  *解*　在 $T_f = 35 °"C" = 308 "K"$：$"Pr" = 0.710$，$nu = 1.643 times 10^-5$，$alpha = 2.315 times 10^-5$，$k = 0.02672$，$beta = 1\/308 = 0.00325 "K"^-1$。于是 $"Ra"_L = 9.8(0.00325)(30)(0.30)^3\/[(1.643 times 10^-5)(2.315 times 10^-5)] = 6.78 times 10^7$。由式 (8.13a) 得 $"Nu"_L = 47.33$，$h = 47.33(0.02672\/0.30) = 4.22 "W/m"^2 "K"$，与表 1.1 相符。
]

#example("8.2", [竖直薄板浸入电镀槽])[
  长 $L$ 的薄金属板竖直浸入电镀液，初温 $T_i$ 低于液温 $T_b$。它升温到 $T_b$ 有多快？

  *解*　金属薄而导热好，可假定 $"Bi" << 1$，用集中热容式 (1.20)。由式 (8.13a) 取

  $ h = 0.67 k/L [1 + (0.492/"Pr")^(9\/16)]^(-4\/9) (g beta L^3\/(alpha nu))^(1\/4) Delta T^(1\/4) equiv B Delta T^(1\/4) $

  于是 $d(T_b - T)\/d t = -(B A\/(rho c V))(T_b - T)^(5\/4)$，其中 $V\/A$ 是板半厚 $w$。积分得

  $ T_b - T = [1/(T_b - T_i)^(1\/4) + B/(4 rho c w) t]^(-4) $

  无量纲化后为 $(T_b - T)\/(T_b - T_i) = [1 + B(T_b - T_i)^(1\/4) t\/(4 rho c w)]^(-4)$，与常 $h$ 时的指数响应 (1.22) 不同。
]

*Squire–Eckert 对竖直壁层流自然对流的经典预测。* 20 世纪 30 年代的 Squire–Eckert 方法从积分动量与能量方程开始。考虑暖竖直壁（图 8.2，重力向下），假定 $delta = delta_t$，积分得

#eqn("8.14", $ d/(d x) integral_0^delta u^2 d y = -nu (partial u)/(partial y)|_(y=0) + g beta integral_0^delta (T - T_infinity) d y $)
#eqc($ d/(d x) integral_0^delta u(T - T_infinity) d y = q_w/(rho c_p) = -alpha (partial T)/(partial y)|_(y=0) $)

用二次多项式表示温度剖面并满足 $T(0) = T_w$、$T(delta) = T_infinity$、$partial T\/partial y|_delta = 0$：

#eqn("8.16", $ (T - T_infinity)/(T_w - T_infinity) = 1 - 2(y/delta) + (y/delta)^2 = (1 - y/delta)^2 $)

速度剖面用三次式 $u = u_c(x)[(y\/delta) + c(y\/delta)^2 + d(y\/delta)^3]$，由 $u(0) = 0$、$u(delta) = 0$、$partial u\/partial y|_delta = 0$ 得 $c = -2$、$d = 1$，即

#eqn("8.18", $ u/u_c(x) = (y/delta)(1 - y/delta)^2 $)

另设

#eqn("8.19", $ u_c(x) = C_1 (g beta(T_w - T_infinity))/nu delta^2(x) $)

代入动量方程：

#eqn("8.20", $ C_1^2 (g beta(T_w - T_infinity)/nu)^2 d/(d x)[delta^5 (1/105)] = -C_1 g beta(T_w - T_infinity) delta + g beta(T_w - T_infinity) delta (1/3) $)

积分得

#eqn("8.21", $ delta^4 = 84(1/3 - C_1)(C_1^2 g beta(T_w - T_infinity)\/nu^2)^(-1) x $)

同样由能量方程得

#eqn("8.22", $ delta^4 = 80(C_1 "Pr" g beta(T_w - T_infinity)\/nu^2)^(-1) x $)

联立解得

#eqn("8.23", $ C_1 = "Pr"/3 (20/21 + "Pr")^(-1) $)

#eqn("8.24", $ delta/x = 3.936((0.952 + "Pr")/"Pr"^2)^(1\/4) 1/("Gr"_x^(1\/4)) $)

由傅里叶定律 $q = -k partial T\/partial y|_0 = 2 k Delta T\/delta$，得局部努塞尔数：

#eqn("8.26", $ "Nu"_x equiv (q x)/(Delta T k) = (2 x)/delta = (2\/3.936) ("Pr" "Gr"_x)^(1\/4)(( "Pr"/(0.952 + "Pr")))^(1\/4) = 0.508 "Ra"_x^(1\/4)("Pr"/(0.952 + "Pr"))^(1\/4) $)

平均努塞尔数：

#eqn("8.27", $ "Nu"_L = (overline(h) L)/k = 0.678 "Ra"_L^(1\/4)("Pr"/(0.952 + "Pr"))^(1\/4) $)

Squire–Eckert 式对大 $"Ra"_L$ 和大 $"Pr"$ 与 Churchill–Chu 相关式相差 1.2%；对气体 $"Ra"_L > 10^5$ 相差仅 5.5%。在低 $"Pr"$ 时失效，且限于层流 $"Ra"_L < 10^9$。

#example("8.3", [薄壁金属罐自然冷却])[
  装有 40 °C 流体的薄壁金属罐在 14 °C 空气中冷却，罐内 $h$ 极大。若侧壁高 0.40 m，求 $h$、$q$ 及顶部 $delta$，并用 Squire–Eckert 分析检查边界层假设。

  *解*　在 $T_f = 27 °"C"$ 取物性，$beta = 1\/300 = 0.00333 "K"^-1$。$"Ra"_L = 9.8(0.00333)(40 - 14)(0.4)^3\/[(1.578 times 10^-5)(2.213 times 10^-5)] = 1.555 times 10^8$，为层流。由式 (8.27)，$"Pr" = 0.713$，得 $"Nu"_L = 61.25$，$h = 61.25(0.02623)\/0.4 = 4.02 "W/m"^2 "K"$，$q = 4.02(40 - 14) = 104 "W/m"^2$。顶部边界层厚度 $delta\/L = 3.936[(0.952 + 0.713)\/0.713^2]^(1\/4) \/("Ra"_L\/"Pr")^(1\/4) = 0.0431$，即 $delta = 1.7 "cm"$，仅为高度的 4%。
]

*边界层近似有效性。* 自然对流中边界层近似有时受到严峻考验，低 Gr 时热边界层很厚，薄边界层分析会有显著误差。图 8.5 用干涉图（或由干涉图推出的数据）说明这一点：图 8.5a 中 Koch 大学 Wang 与 Eichhorn 的实验以领头半径为准的 $"Gr" = 2250$，边界层比前缘半径还大；图 8.5b、c 引自 Kraus 的经典可视化研究，图 8.5c 在 $"Gr" = 585$ 时边界层假设已很不合理，因为圆柱相对于大的热扰动区很小。低 Gr 时边界层方程不再适用，需用全纳维–斯托克斯数值解或 $"Nu" = f n("Ra", "Pr")$ 的数据关联；图 8.3 表明 Churchill–Chu 式 (8.13a) 在低 $"Ra" = "Gr" "Pr"$ 时已起到这种作用。

#fig("8.4", [空气层流自然对流边界层中的温度与速度剖面（$"Pr" = 0.7$）。])
#fig("8.5", [低 Gr 时自然对流边界层增厚，由二维物体干涉图说明（图中暗线为等温线）。])

== 8.4　其他情形的自然对流

*水平等温圆柱。* Churchill 与 Chu 汇总的水平圆柱数据可用与式 (8.13a) 同形的公式关联（图 8.6）：

#eqn("8.28", $ "Nu"_D = 0.36 + (0.518 "Ra"_D^(1\/4))/[1 + (0.559/"Pr")^(9\/16)]^(4\/9) $)

推荐用于 $10^(-6) <= "Ra"_D <= 10^9$。当 $"Ra"_D > 10^9$ 时流动转湍流，更复杂但范围更广的公式为

#eqn("8.29", $ "Nu"_D = {0.60 + 0.387 ["Ra"_D/[1 + (0.559/"Pr")^(9\/16)]^(16\/9)]^(1\/6)}^2 $)

适用于 $10^(-6) <= "Ra"_D$（上限约 $10^12$）。

#fig("8.6", [许多研究者对水平等温圆柱自然对流的数据，由 Churchill 与 Chu 关联 [8.8]。])

#example("8.4", [航天器中的自然对流])[
  航天器受约 $10^(-6)$–$10^(-5)$ 地球重力的“重力抖动”影响，整体加速可产生短暂 $10^(-4)$–$10^(-2) g_e$。一根在空气中输送热油的 5 mm 直径管线保持 127 °C，空气 27 °C。散热量随 g 水平如何变化？

  *解*　膜温 350 K，$beta = 1\/T_f$，$"Ra"_D = 9.8(100\/350)(0.005)^3\/[(2.073 times 10^-5)(2.93 times 10^-5)] ("g-level") = 576.2 ("g-level")$。由式 (8.29)，$"Pr" = 0.707$，得 $"Nu"_D = {0.6 + 0.387[576.2\/[1+(0.559\/0.707)^(9\/16)]^(16\/9)]^(1\/6)("g-level")^(1\/6)}^2$。在 g-level 为 $10^{-6}$、$10^{-5}$、$10^{-4}$、$10^{-2}$ 时，$h$ 分别约 2.85、3.22、3.80、6.30 W/m²K，单位管长散热量分别约 4.47、5.06、5.97、9.90 W/m。低重力下对流传热极差。
]

#fig("8.7", [把竖直平板结果用于竖直圆柱时的 $h$ 与 $overline(h)$ 修正 [8.9]；右侧给出高度 $L$ 圆柱总努塞尔数的修正。])

*竖直圆柱。* 只要热边界层薄，竖直圆柱壁的传热与竖直平板相同；若边界层较厚，曲率会增强传热。Sparrow 与 Gregg 首先考虑此修正，Cebeci 用更精确数值方法扩展。图 8.7 为许多 $"Pr"$ 下 Cebeci 的修正：除液态金属外，若 $(x "或" L)\/R < 0.08 "Gr"_x^(1/4)$，修正小于 10%。

*任意浸没物体。*

球：当 $"Ra"_D -> 0$ 时，由表 5.4 形状因子 $S = 4 pi R = 2 pi D$ 得

#eqn("8.31", $ lim_("Ra"_D -> 0) "Nu"_D = (S k Delta T D)/(pi D^2 k Delta T) = (4 pi(D\/2))/(pi D) = 2 $)

因此一切正确的球体关联式都以 2 为常数项。典型例子 Yuge 对气体中球体：

#eqn("8.32", $ "Nu"_D = 2 + 0.43 "Ra"_D^(1\/4) quad ("Ra"_D < 10^5) $)

更复杂、包含其他 Pr 的表达式：

#eqn("8.33", $ "Nu"_D = 2 + (0.589 "Ra"_D^(1\/4))/[1 + (0.492/"Pr")^(9\/16)]^(4\/9) quad ("Ra"_D < 10^12) $)

空气中不确定度约 5%，高 Pr 时均方根误差约 10%。注意圆柱和平板在 $"Ra"_D -> 0$ 时不存在类似常数极限，因为无限大介质中的无限长圆柱或平板不存在稳态导热。

Lienhard 1973 年指出，对无分离的层流自然对流（$"Pr"$ 不很小），任意浸没物体的换热可用

#eqn("8.34", $ "Nu"_tau approx 0.52 "Ra"_tau^(1\/4) $)

预测到约 10% 以内，其中特征尺寸 $tau$ 是流体沿未分离边界层流动的长度，例如球体 $tau = pi D\/2$，代入得 $"Nu"_D = 0.464 "Ra"_D^(1\/4)$，与 Yuge 式在较大 $"Ra"_D$ 时相差 8% 以内。

#fig("8.8", [若干倾斜与水平表面上的自然对流边界层；图中 (a)、(b) 的不稳定工况所示的边界层分离仅在足够大 Gr 时发生。])

*倾斜与水平板。* Rich 1953 年指出，把 Gr 中的 $g$ 换成沿板面的分量 $g cos theta$（$theta$ 自竖直方向量起）即可用竖直板公式预测倾斜板传热，故换热率随 $(cos theta)^(1\/4)$ 减小。后续研究表明该结论对受热板下表面或冷却板上表面基本正确；对受热板上表面或冷却板下表面，边界层在较低 Gr 时就不稳定并分离，只能靠经验关联。水平板极限（$theta = 90°$）时热板上方或冷板下方必然形成一股或多股羽流。

#fig("8.9", [自然对流中 $Delta T equiv T_w - T_infinity$ 的平均值随 $x\/L$ 的变化。])

*不稳定情形（冷板下表面、热板上表面）：* 随 $"Ra"$ 增大边界层越来越不稳定，预测依具体情形而定。

• 当板倾角 $theta < 45°$、$105 <= "Ra"_L <= 10^9$ 时，在式 (8.13a) 中用 $g cos theta$ 代替 $g$。

• 水平板 $"Ra"_L >= 10^7$ 时，Raithby 与 Hollands 推荐

#eqn("8.35", $ "Nu"_L = 0.14 "Ra"_L^(1\/3) ((1 + 0.0107 "Pr")/(1 + 0.01 "Pr")) quad (0.024 <= "Pr" <= 2000) $)

该式与 $"Ra"_L = 2 times 10^11$ 以内的数据一致，可能还更高；长度 $L$ 的选择无关紧要（$"Nu"$ 与 $"Ra"^(1\/3)$ 都与 $L$ 成正比）。Fujii 与 Imura 的结果支持在 $60° <= theta <= 90°$ 时使用式 (8.35)，且 $"Ra"$ 中用 $g$ 而非 $g sin theta$。

气体高 $"Ra"$ 时温差和变物性影响可能很大。Clausing 与 Berton 建议向上的板按参考温度 $T_"ref" = T_w - 0.83(T_w - T_infinity)$（$1 <= T_w\/T_infinity <= 3$）评估所有气体物性。

• 对面积 $A$、周长 $P$ 的水平板，较低 $"Ra"$ 时 Raithby 与 Hollands 推荐

#eqn("8.37a", $ "Nu"_(L^*) = (0.560 "Ra"_(L^*)^(1\/4))/[1 + (0.492/"Pr")^(9\/16)]^(4\/9) $)

其中特征长度 $L^* = A\/P$。若 $"Nu"_(L^*) < 10$，边界层很厚，需修正：

#eqn("8.37b", $ "Nu"_"corrected" = 1.4 / ln(1 + 1.4\/"Nu"_(L^*)) $)

推荐用于 $1 < "Ra"_(L^*) < 10^7$。

• 一般情况下，不稳定倾斜板可分别用竖直板公式（$g cos theta$）与水平板公式（$g sin theta$）计算热流，取较大者。

*稳定情形（冷板上表面、热板下表面）：* 流动一般稳定，下列结果假定板边缘不阻挡流动；若边缘循环被绝热壁阻断，$h$ 会降低。

• 对 $theta < 88°$、$105 <= "Ra"_L <= 10^11$，把 $"Ra"$ 中的 $g$ 换为 $g cos theta$ 后式 (8.13a) 仍适用于冷板上表面和热板下表面。

• 对很轻微倾斜的向下热板或向上冷板（宽 $L$），Fujii 与 Imura 给出

#eqn("8.38", $ "Nu"_L = 0.58 "Ra"_L^(1\/5) $)

当 $87° <= theta <= 90°$ 时适用于 $10^6 <= "Ra"_L < 10^9$，当 $89° <= theta <= 90°$ 时延续到 $10^9 <= "Ra"_L < 10^11$；这里 $"Ra"_L$ 用 $g$（不用 $g cos theta$）。这些结果是二维板的（用抑制端部效应近似无限宽）。

• 稳定水平圆形板（直径 $D$）的数据（Kadambi 与 Drake）给出

#eqn("8.39", $ "Nu"_D = 0.82 "Ra"_D^(1\/5) "Pr"^(0.034) $)

*均匀热流时的自然对流。* 当 $q_w$ 给定而 $Delta T = T_w - T_infinity$ 未知时，$h equiv q_w\/Delta T$ 使因变量出现在 $"Nu"$ 中，而自然对流中它也出现在 $"Ra"$ 中，问题比强制对流复杂。由于 $"Nu"$ 常随 $"Ra"^(1\/4)$，可写

$ "Nu"_x = (q_w x)/(Delta T k) prop "Ra"_x^(1\/4) prop Delta T^(1\/4) x^(3\/4) $

于是 $Delta T = C x^(1\/5)$，整个加热器的平均温差为

#eqn("8.41", $ overline(Delta T) = 1/L integral_0^L C x^(1\/5) d x = 5/6 C $)

图 8.9 给出 $overline(Delta T)$ 与 $Delta T(x\/L = 0.5)$ 相差在 4% 内。因此若关心平均温差，可用板中点处的 $Delta T$ 计算 $"Ra"_L$ 和 $"Nu"_L = q_w L\/(k overline(Delta T))$。Churchill 与 Chu 表明其竖直板关联式 (8.13a) 在 $"Ra"_L > 1$（用板中点温差计算 $"Ra"_L$）时对恒热流数据拟合极好；这样避免了 $Delta T$ 随 $x$ 的变化，但中点温差仍需迭代求。

为避免迭代，可定义修正瑞利数

#eqn("8.42", $ "Ra"_x^* equiv "Ra"_x "Nu"_x equiv (g beta Delta T x^3)/(nu alpha) (q_w x)/(Delta T k) = (g beta q_w x^4)/(k nu alpha) $)

把式 (8.13a) 中的 $"Ra"_L$ 换为 $"Ra"_L^* \/"Nu"_L$，整理得

#eqn("8.43a", $ "Nu"_L^(1\/4)("Nu"_L - 0.68) = (0.67 ("Ra"_L^*)^(1\/4))/[1 + (0.492/"Pr")^(9\/16)]^(4\/9) $)

当 $"Nu"_L > 5$ 时可忽略 0.68：

#eqn("8.43b", $ "Nu"_L = (0.73 ("Ra"_L^*)^(1\/5))/[1 + (0.492/"Pr")^(9\/16)]^(16\/45) $)

Raithby 与 Hollands 对竖直恒热流板给出更简单关联：

#eqn("8.44a", $ "Nu"_x = 0.630 [("Ra"_x^* "Pr")/(4 + 9 sqrt("Pr") + 10 "Pr")]^(1\/5) $)
#eqn("8.44b", $ "Nu"_L = 6/5 [("Ra"_L^* "Pr")/(4 + 9 sqrt("Pr") + 10 "Pr")]^(1\/5) $)

适用于所有 $"Pr"$ 且 $"Nu" > 5$；更低 $"Nu"$ 或 $"Ra"^*$ 的公式见 [8.11]。

#example("8.5", [向下水平圆盘加热器的温度])[
  直径 0.17 m 的抛光铝水平圆盘（$epsilon = 0.05$）向下、在 27 °C 空气中散热 15 W。估计其平均表面温度。

  *解*　把式 (8.39) 中的 $"Ra"_D$ 换为 $"Ra"_D^*\/"Nu"_D$，得

  $ ("Nu"_D)^(6\/5) = 0.82 ("Ra"_D^*)^(1\/5) "Pr"^(0.034) $

  先忽略辐射：$q_w = 15\/(pi R^2) = 661 "W/m"^2$，物性取环境温度。整理得

  $ Delta T = [1.18(q_w D\/k)\/((g beta q_w D^4)\/(k nu alpha))^(1\/6)] "Pr"^(0.028) = 144 "K" $

  在 $T_m approx 372 "K"$ 下 $h_"rad" = 4 epsilon sigma T_m^3 = 0.584$，辐射热流约 $84 "W/m"^2$。取 $q_w = 577 "W/m"^2$、在 $T_f approx 99 °"C"$ 重算得 $Delta T = 131 "K"$，再迭代变化约 2%，表面温度约 $27 + 131 = 158 °"C"$。
]

*封闭空间中的自然对流。* 受热流体浮升后沿容器轮廓循环，把热量释放并回到热面；这种再循环使传热高于静止流体的纯导热。它在建筑（房间、阁楼、双层玻璃、未保温墙）、冷热液体储存、晶体生长与凝固中很常见。综述见 Yang、Raithby–Hollands、Catton。

*自然对流与强制对流并存。* 沿竖直壁低速、高加热率时，密度变化会叠加自然对流。$"Gr"_L^(1/2)$ 相当于自然对流的雷诺数，因此可用

#eqn("8.45", $ "Gr"_L/\("Re"_L^2) = "自然对流强度"/"强制对流强度" $)

判断：比值远小于 1 为强制对流主导，远大于 1 为自然对流主导，量级为 1 为混合对流。流动相对方向很重要：冷空气沿热壁向下为反向流，易导致边界层分离、传热恶化；向上为同向流。详见 [8.27–8.29]。

== 8.5　膜状凝结

*量纲分析与实验数据。* 膜状凝结中 $h$ 的量纲函数方程为

#eqn("8.46", $ h "或" overline(h) = f n[g(rho_f - rho_g), nu, k, (T_"sat" - T_w), h_"fg", rho_f, c_p, L "或" x] $)

九个变量涉及 J、kg、m、s、K 五个量纲，因此有四个 $pi$ 组：

#eqn("8.47", $ Pi_1 = "Nu"_L equiv (h L)/k, quad Pi_2 = "Pr" equiv nu/alpha $)
#eqn("8.48", $ Pi_3 = "Ja" equiv (c_p(T_"sat" - T_w))/h_"fg", quad Pi_4 equiv (g(rho_f - rho_g) h_"fg" L^3)/(nu k(T_"sat" - T_w)) $)

其中 $"Ja"$ 称为雅可比数，比较液体吸收的最大显热与潜热；$Pi_4$ 若乘以 $"Ja"$ 可看作凝结膜的瑞利数。1 atm 下壁温低于饱和温度 10 °C 的蒸汽凝结时，水的 $"Ja" = 4.21(10\/2257) = 0.0183$，显热不到潜热的 2%，因此工程上常可忽略显热；$"Pr"$ 的作用也常次要。于是

#eqn("8.49", $ "Nu"_L = f n(Pi_4 ("主要自变量"), "Pr", "Ja" ("次要自变量")) $)

该式不限于特定几何形状。例如图 8.10 的球体层流膜状凝结数据（Dhir）按式 (8.49) 整理，虽然 $"Ja"$ 变化范围较宽，数据仍在约 ±10% 内相关良好。

#fig("8.10", [Dhir 对 25.4 mm 直径铜球表面水蒸气凝结（$0.025 < "Ja" < 0.11$）的数据关联，物性在 $(T_"sat" + T_w)\/2$ 取值；预测曲线来自 [8.31]。])

*竖直平板上的层流膜状凝结。* 液体的汽化潜热通常很大，因此即使热流很高，液膜也很薄；膜流速度较慢，可在动量方程中忽略惯性项：

$ u (partial u)/(partial x) + v (partial u)/(partial y) = (1 - rho_g\/rho_f) g + nu (partial^2 u)/(partial y^2) approx nu (d^2 u)/(d y^2) $

积分时得到 $u = u(y, delta)$，其中 $delta = delta(x)$ 使 $u$ 非严格只依赖 $y$；但 $y$ 方向依赖占主导，可近似为常微分方程：

#eqn("8.50", $ (d^2 u)/(d y^2) = -((rho_f - rho_g)/rho_f) g/nu $)

这是 Nusselt 1916 年膜状凝结原始分析的简化。能量方程同样忽略对流项，积分得线性温度剖面：

#eqn("8.52", $ T = T_w + (T_"sat" - T_w) y/delta $)

由边界条件得抛物线速度剖面：

#eqn("8.51", $ u = ((rho_f - rho_g) g delta^2)/(2 rho_f nu)[2(y/delta) - (y/delta)^2] $)

单位宽度凝结液质量流量

#eqn("8.53", $ dot(m) = integral_0^delta rho_f u d y = (g(rho_f - rho_g))/(3 nu) delta^3 $)

忽略膜内冷却显热，局部热流等于凝结质量沿程增长率（图 8.11）：

#eqn("8.54", $ abs(q) = k (partial T)/(partial y)|_(y=0) = k(T_"sat" - T_w)/delta = h_"fg" (d dot(m))/(d x) $)

代入得

#eqn("8.55", $ (k(T_"sat" - T_w))/delta = (h_"fg" g(rho_f - rho_g))/nu delta^2 (d delta)/(d x) $)

以 $delta(0) = 0$ 积分：

#eqn("8.56", $ delta = [(4 nu k(T_"sat" - T_w) x)/(g(rho_f - rho_g) h_"fg")]^(1\/4) $)

Nusselt 及后来的 Rohsenow 建议用考虑液膜过冷修正的潜热 $h'_("fg")$ 代替 $"h"_"fg"$。于是

#eqn("8.57", $ h = (q)/(T_"sat" - T_w) = k/delta $)
#eqn("8.58", $ "Nu"_x = (h x)/k = x/delta $)
#eqn("8.59", $ "Nu"_x = 0.707 [(g(rho_f - rho_g) h'_("fg") x^3)/(nu k(T_"sat" - T_w))]^(1\/4) $)

其中 $Pi_4$ 的主要作用由理论导出，$"Ja"$ 通过 $h'_("fg")$ 隐式体现，$"Pr"$ 因忽略能量方程对流项而被消去。物性（除 $"h"_"fg"$）在平均膜温取值；若温差很小可在饱和温度取值。

Sparrow 与 Gregg 用完整边界层分析回答了 $"Pr"$ 与 $"Ja"$ 被忽略的影响：对 $"Pr" >= 0.6$，他们的结果可高精度地用潜热修正表示：

#eqn("8.61", $ h'_("fg") = h_"fg" [1 + (0.683 - 0.228/"Pr") "Ja"] $)

该修正与 Rohsenow 结果在 $"Pr" -> infinity$ 时一致；多数情形 $"h"_"fg"$ 与 $h'_("fg")$ 相差很小。Nusselt 分析对高于液态金属范围的所有 $"Pr"$ 都相当准确；大 $"Ja"$ 通常对应厚膜，而厚膜往往会转湍流，所以精确层流分析在 $"Ja"$ 大时适用性有限。

平均换热系数：

#eqn("8.62a", $ overline(h) = 1/L integral_0^L h(x) d x = 4/3 h(L) $)
#eqn("8.62b", $ "Nu"_L = 0.9428 [(g(rho_f - rho_g) h'_("fg") L^3)/(nu k(T_"sat" - T_w))]^(1\/4) $)

#fig("8.11", [凝结液膜微元中的热流与质量流。])
#fig("8.12", [竖直平板上层流膜状凝结精确边界层分析的结果 [8.34]。])

#example("8.6", [水蒸气在竖直钢带上凝结])[
  1 atm 下的水蒸气在 30 cm 高、90 °C 的竖直带上凝结。计算每米宽总传热量、底部膜厚和每米宽凝结质量流率。

  *解*　95 °C 取液膜物性，100 °C 取 $rho_g$ 与 $"h"_"fg"$。修正潜热 $h'_("fg") = 2257[1 + (0.683 - 0.228\/1.85)(4.21 times 10)\/2257] = 2281 "kJ/kg"$。代入式 (8.56)（以 $h'_("fg")$ 代 $"h"_"fg"$）：

  $ delta = [(4(3.091 times 10^-7)(0.6773)(10) x)\/(9.806(961.9 - 0.60)(2281 times 10^3))]^(1\/4) = 0.000140 x^(1\/4) "m" $

  底部 $delta(0.3) = 0.000104 "m" = 0.104 "mm"$。由式 (8.58)、(8.62a) 得 $"Nu"_L = (4\/3)(L\/delta) = 3846$，于是 $q = 8.68 times 10^4 "W/m"^2$，$Q = 26.1 "kW/m"$，$dot(m) = Q\/h'_"fg" = 0.0114 "kg/m·s"$。如此小的温差移走如此大的热流，正是膜状凝结的高效之处。
]

*其他物体上的凝结。* Nusselt 也把预测推广到其他物体，但受当时计算条件限制只能处理少数情形。1971 年 Dhir 与 Lienhard 表明，只需把式 (8.56)、(8.59) 中的重力 $g$ 换成有效重力

#eqn("8.63", $ g_"eff" equiv x/((g R)^(4\/3)) integral_0^x g^(1\/3) R^(4\/3) d x $)

即可预测多种物体的 $delta$ 与 $"Nu"_x$。式中 $x$ 自最高点沿膜测量；$g = g(x)$ 是沿 $x$ 的重力（或其他体积力）分量；$R(x)$ 是绕竖直轴的曲率半径（图 8.13a 中为常数，图 8.13c 中为无穷；轴对称时随 $x$ 变化）。当 $R$ 可提出时：

#eqn("8.64", $ g_"eff" = (x g^(4\/3))/integral_0^x g^(1\/3) d x $)

#fig("8.13", [各种物体上的凝结；$g(x)$ 为重力或其他体积力在 $x$ 方向的分量。])

#example("8.7", [倾斜板上的凝结])[
  求与竖直方向成 $theta$ 角的平板上表面层流膜状凝结的 $"Nu"_x$。

  *解*　此时 $g = g_e cos theta$、$R = infinity$，式 (8.63) 给出 $g_"eff" = g_e cos theta$，于是

  $ "Nu"_x = 0.707 [((g_e cos theta)(rho_f - rho_g) h'_"fg" x^3)/(nu k(T_"sat" - T_w))]^(1\/4) $
]

#example("8.8", [水平圆柱上的凝结])[
  求水平圆柱的总努塞尔数。

  *解*　注意此时 $R(x) = infinity$（不是圆柱半径），由平面几何 $g(x) = g_e sin(2 x\/D)$。代入 $g_"eff"$ 与表面平均积分，可得

  $ "Nu"_D = 0.728 [(g_e(rho_f - rho_g) h'_("fg") D^3)/(nu k(T_"sat" - T_w))]^(1\/4) $)

  （式 8.67；Nusselt 手算积分得到常数 0.725。）
]

类似结果：直径 $D$ 的球：

#eqn("8.68", $ "Nu"_D = 0.828 [(g_e(rho_f - rho_g) h'_("fg") D^3)/(nu k(T_"sat" - T_w))]^(1\/4) $)

顶点朝上、底部绝热、锥角为 $alpha$ 的竖直圆锥：

#eqn("8.69", $ "Nu"_x = 0.874 [cos(alpha\/2)]^(1\/4) [(g_e(rho_f - rho_g) h'_("fg") x^3)/(nu k(T_"sat" - T_w))]^(1\/4) $)

旋转水平圆盘（$g = omega^2 x$，$x$ 为距中心距离，$omega$ 为角速度）：以 $L = (mu\/rho_f omega)^(1\/2)$ 定义的努塞尔数为

#eqn("8.70", $ "Nu" = 0.9034 [(nu(rho_f - rho_g) h'_("fg"))/(k(T_"sat" - T_w))]^(1\/4) = "常数" $)

其原因是该构型下 $delta$ 恰好与 $x$ 无关。螺旋回流冷凝器（图 8.14）等复杂几何也可用 Nusselt 方法修正；Karimi 分析给出

#fig("8.14", [螺旋回流冷凝器内充分发展的膜状凝结传热 [8.37]。])

#eqn("8.71", $ "Nu" equiv (h d cos alpha)/k = [((rho_f - rho_g)/rho_f)(h'_("fg") g(d cos alpha)^3)/(mu k Delta T)]^(1\/4) f n(d/D, B) $)

其中 $B equiv [(rho_f - rho_g)\/rho_f](c_p Delta T\/h'_("fg")) tan^2 alpha \/"Pr"$，$alpha$ 为螺旋角；右端函数需数值计算。

*层流–湍流转变。* 单位宽度凝结液质量流量记作 $Gamma_c$（kg/m·s）：

#eqn("8.53a", $ Gamma_c = ((rho_f - rho_g) g delta^3)/(3 nu) $)

该式对任意形状物体沿膜任意位置都成立。定义膜雷诺数

#eqn("8.72", $ "Re"_c = (rho u_"av" delta)/mu = Gamma_c/mu = (rho_f(rho_f - rho_g) g delta^3)/(3 mu^2) $)

它决定膜不稳定的起始：$"Re"_c approx 7$ 时膜面出现扇形波纹，约 400 时发生完全层流–湍流转变。Gregorig、Kern 与 Turek 汇集水蒸气凝结实验，与 Nusselt 理论比较：直到 $"Re"_c approx 7$ 几乎完美吻合，之后因波纹传热率超过预测；在 $"Re"_c approx 400$ 完全转变前，增强约达 20%。超过 400 后 $"Nu"_L$ 随 $"Re"_c$ 上升并开始依赖 $"Pr"$。图 8.15 数据可直接用于 1 atm 水蒸气，其他流体见 [8.39, 8.40]。

#fig("8.15", [竖直板上的膜状凝结；水数据 $ "Pr" = 2.2 plus.minus 20%$ [8.38]。])

*管束中的凝结。* 若 $n$ 根水平管上下排列，凝结液从每根管直接流到下一根而不飞溅，则 Nusselt 得到

#eqn("8.73", $ "Nu"_(D,n "根管") = ("Nu"_(D,"1根管")) / n^a $)

Nusselt 给出 $a = 1/4$，更详细分析和测量建议 $a = 1/6$。实际管束中还常需考虑蒸汽对凝结液的剪应力和压降对饱和温度的影响。

*不凝性气体的影响。* 蒸汽中混有空气时，未凝空气必须不断从凝结膜扩散开，蒸汽则向膜扩散；这种耦合扩散会显著减慢凝结。蒸汽中混入仅 1% 质量的空气就可使 $h$ 降低一半 [8.41]。因此冷凝器设计要设法扫除不凝性气体；相关分析属于传质问题（见习题 11.42）。

#h2[习题]

#prob("8.1")[证明膜状凝结问题的 $Pi_4$ 可解释为 $"Pr" "Re"^2/"Ja"$。提示：需要特征速度，取液体自由下落距离 $L$ 所达速度。]
#prob("8.2")[20 cm 高竖直板保持 34 °C，房间 20 °C。按比例绘出 $delta$、$h$ 随高度及顶部 $T$、$u$ 随 $y$ 的分布，求 $delta$ 与 $u$ 最大值。提示：用 Squire–Eckert 结果。]
#prob("8.3")[忽略惯性重做 Squire–Eckert 分析，求高 Pr 的 $"Nu"_x$ 近似，与 Squire–Eckert 公式比较并解释差异。]
#prob("8.4")[对竖直等温板自然对流，假定线性温度剖面与简单三角形速度剖面（图 8.16），推导 $"Nu"_x = f n("Pr", "Gr"_x)$，与 Squire–Eckert 比较并讨论。提示：这种很粗的近似误差约 15%。]
#fig("8.16", [习题 8.4 的剖面。])
#prob("8.5")[未保温的菱形截面水平风管（图 8.17）输送 35 °C 空气，几乎全部热阻在外部自然对流边界层，取 $T_w approx 35 °"C"$，$T_infinity = 25 °"C"$。估计每米自然对流热损失；若边界层在角点分离，结果可能改变多少？[$Q = 24.0$ W/m]]
#fig("8.17", [习题 8.5 的构型。])
#prob("8.6")[墙上 3 m 高电加热板向 18 °C 静止空气提供 175 W/m²，板辐射可近似为均匀 100 W/m²。求板平均、顶部、底部温度。提示：板底部温度为 18 °C。]
#prob("8.7")[求使表 1.1 中膜状凝结换热系数有效的管径与壁温，假设蒸汽 1 atm。需查找苯的数据（附录 A 未列），这在工程中很常见。]
#prob("8.8")[对例 8.6，什么壁温（若有）或板高会使底部发生层流–湍流转变？]
#prob("8.9")[一平板如图 8.18 在与之同步旋转的蒸汽中旋转，忽略地球重力，计算膜状凝结的 $"Nu"_L$。提示：注意与旋转水平圆盘的相似之处。]
#fig("8.18", [习题 8.9 的构型。])
#prob("8.10")[温度 $T_"sat"$ 的层流液膜沿同为 $T_"sat"$ 的竖直壁流下，流动充分发展、膜厚 $delta_0$。某水平线以下壁温降到 $T_w$，令该线为 $x = 0$。若邻近为流动液体的饱和蒸汽，求 $delta(x)$、$"Nu"_x$、$"Nu"_L$（$x = L$ 为底边），忽略 $x=0$ 附近的转变。提示：从式 (8.55) 开始。]
#prob("8.11")[编制 $T_infinity = 27 °"C"$ 常压下空气和水中自然对流的 $h ("W/m"^2 "K") = C [Delta T/L ("K/m")]^(1/4)$ 公式表，假定 $T_w$ 接近 27 °C，包括竖直板、水平圆柱、球及其他几何，不必列出计算。]
#prob("8.12")[Squire–Eckert 边界层解中，$partial^2 u\/partial y^2|_(y=0) = g beta(T_w - T_infinity)\/nu$ 在什么 $"Pr"$ 下严格满足？[$"Pr" = 2.86$]]
#prob("8.13")[房屋侧墙高 10 m，室内空气到外表面对流总传热系数 2.5 W/m²K。寒冷无风冬夜 $T_"outside" = -30 °"C"$、室内空气 25 °C。若 $epsilon = 0.9$，外壁 $h_"conv"$ 多少？外部对流是层流还是湍流？[$h = 4.59$ W/m²K]]
#prob("8.14")[例 8.2 中薄板为 2 m 长、6 mm 厚低碳钢，水浴 60 °C，薄板初始 18 °C。(a) 绘板温随时间变化；(b) 取 $Delta T = [(60+18)\/2 - 18] °"C"$ 处常 $h$ 近似，在同图绘常规指数响应。]
#prob("8.15")[式 (8.7) 线性化了密度差的温度依赖。7 °C 水中壁温 $T_w$，用表 A.3 数据在 $7 <= T_w <= 100 °"C"$ 绘 $abs(rho_w - rho_infinity)$ 与 $abs(-rho_f beta_f(T_w - T_infinity))$，线性化效果如何？]
#prob("8.16")[77 °C 竖直壁加热 27 °C 空气。求图 8.3 中直线不再平直处的 $delta_"top"\/L$、$"Ra"_L$、$L$，评论结果。[$delta_"top"\/L approx 0.6$]]
#prob("8.17")[8 cm 外径水平管输送 150 °C 蒸汽，穿过 17 °C 房间，外包 1.5 cm 厚 85% 氧化镁保温层。求每米自然对流热损失。[$Q = 97.3$ W/m]]
#prob("8.18")[直径 0.01 mm 的水平细丝周围为 10 °C 水，为使其高出水温 30 °C 需供热多少 W/m？]
#prob("8.19")[5 mm 直径、20 cm 长竖直铜管输送 60 °C 凝结蒸汽，穿过 27 °C 空气。总散热多少？提示：哪些热阻可忽略？[$Q = 0.94$ W]]
#prob("8.20")[两锥底面相接的物体，直径 10 cm、总长 25 cm，轴竖直，保持 27 °C，周围 7 °C 空气。求自然对流散热量。[$Q = 3.38$ W]]
#prob("8.21")[对例 8.1 的板，热面从向上倾斜到向下倾斜 ±90° 时，绘 $h$ 随倾角变化；不同角度范围公式可能不连续。]
#prob("8.22")[为住宅设计高 1.5 m 的竖直墙板加热器，若墙面任一点都不超过 33 °C，热流应为多少？若板宽 7 m、$epsilon = 0.7$，向房间供热多少？提示：自然对流散热量取决于假设的房间温度，约 200 W。]
#prob("8.23")[14 cm 高竖直表面由 1 atm 凝结蒸汽加热。若用水以外的凝结流体加热该壁，给出换热量相对变化的表达式；选择一种有机流体，在壁温 30 °C 时计算两种流体 $h$ 的变化百分数。]
#prob("8.24")[1 cm 外径管水平穿过 1 atm 饱和蒸汽区 27 cm，外壁可保持 50–150 °C 任意温度。绘传热量随管温变化（不计辐射）。]
#prob("8.25")[2 m 高竖直板凝结 1 atm 水蒸气。壁温低于多少时 Nusselt 预测开始失准？低于多少时凝结膜变湍流？]
#prob("8.26")[0.8 cm 外径铜管制螺旋回流冷凝器，壁温 30 °C，凝结 1 atm 蒸汽。若 $alpha = 18°$、螺旋直径 7 cm，求 $h$。[$h = 9.5$ kW/m²K]]
#prob("8.27")[螺旋冷凝器直径 5 cm、管径 5 mm，管内 15 °C 水，外部 1 atm 饱和蒸汽。若要凝结 6 kg/h 蒸汽，确定圈数与合理螺旋角，$h_"inside" = 600$ W/m²K。[$4.4$ 圈]]
#prob("8.28")[公称 4 in.、Schedule 40 的 304 不锈钢蒸汽管输送 150 psia 饱和蒸汽，周围空气 68 °F 静止。裸管每单位长度热损失多少？包 1 in. 带护套玻璃纤维保温层后减少多少？$epsilon_"ss" = 0.55$、$epsilon_"gf" = 0.9$。]
#prob("8.29")[例 8.3 自然对流边界层中最大空气速度是多少？[$u_"max" = 0.35$ m/s]]
#prob("8.30")[本章若干恒 $T_w$ 自然对流关联式含小附加常数与复杂 Pr 因子：式 (8.13a)、(8.28)、(8.33)。假定 Pr 很大、Ra 大到可忽略附加常数，这些式成为什么形式？若用 Gr 替代 Ra 呢？在相同极限下湍流式 (8.13b)、(8.29) 是什么形式？]
#prob("8.31")[工业过程中 5 m 直径大水平圆柱浸在 27 °C 水池中，壁温 67 °C。先求 $h$，再设直径增至 10 m，新 $h$ 多少？解释湍流自然对流区中两答案的相似性。[$h approx 1000$ W/m²K]]
#prob("8.32")[直径 $d$、速度 $u_infinity$ 的竖直液体射流冲击以 $omega$ rad/s 旋转的水平圆盘，系统无传热。导出 $delta(r)$（$r$ 为盘上径向坐标），对比旋转盘上凝结膜的 $r$ 依赖并定性解释。提示：$delta prop r^(-2/3)$。]
#prob("8.33")[常物性自然对流 $h prop Delta T^(1/4)$。若考虑物性随 $T_w$ 相对 $T_infinity$ 升高的变化，空气和水中 $h$ 对 $Delta T$ 的依赖会更强还是更弱？]
#prob("8.34")[液膜沿竖直板流下，初始饱和、周围饱和蒸汽，厚 $delta_0$。某点 $x = 0$ 以下壁温升至略高于 $T_"sat"$ 的 $T_w$，推导 $delta(x)$、$"Nu"_x$ 及板变干距离 $x_f$。若 1 atm 水、$T_w = 105 °"C"$、$delta_0 = 0.1$ mm，计算 $x_f$。提示：略大于 0.5 m 处干燥。]
#prob("8.35")[某太阳能蒸汽发生器中含高吸收染料的水沿竖直板呈层流膜流下，初始厚 $delta_0$。太阳光穿过距液面不远的平行玻璃板（见 10.6 节），在膜面沉积 $q_s$ W/m²。假定水入口饱和、板后绝热，推导水蒸发时 $delta(x)$、最大润湿板长及层流解有效的最大 $delta_0$。]
#prob("8.36")[直径 0.01 mm 水平电阻丝在 27 °C 静止空气中，熔点 927 °C，忽略辐射，其表面最大热流密度多少？提示：答案大得惊人。]
#prob("8.37")[0.03 m 外径、3 m 长、$epsilon = 0.7$ 竖直管在 24 °C 低湿度房间中输送制冷剂，壁温 10 °C 时从房间吸热多少？[$Q = 25.8$ W]]
#prob("8.38")[1 cm 外径、50 °C 管水平置于 20 °C 空气中，85% 氧化镁保温层的临界半径多少？保温层涂覆后发射率很低。提示：需迭代求解。]
#prob("8.39")[25.4 mm（1 in.）冰块悬在 20 °C 空气中。估计滴水速率（g/min）。忽略离膜温差，顶部对流较差。$h_"sf" = 333.3$ kJ/kg。]
#prob("8.40")[1 mm 直径水平电阻加热器在 17 °C 水中散出 100 W/m，丝温多少？[$T_w approx 47 °"C"$]]
#prob("8.41")[用正确的换热系数公式解习题 5.39。]
#prob("8.42")[20 mm 长、5 mm 直径竖直杆在室温空气中通电流时烧红。若熔点 1000 °C，它最多耗散多少功率？说明假设与修正，用 $F_"rod-room" = 0.15$ 计辐射。提示：一半以上热量由辐射传递。]
#prob("8.43")[0.25 mm 直径、0.2 m 长铂丝水平保持 1035 °C，为黑体。需多少电功率？计算对流部分时把它当恒壁温加热器是否合理？环境 20 °C，房间有效黑体。]
#prob("8.44")[11.6 m 长竖直板凝结 1 atm 饱和蒸汽，希望膜保持层流。允许的最低板温是多少？该温度下 $q$ 多少？[$q = 25$ kW/m²]]
#prob("8.45")[直水平肋片靠周围空气自然对流换热。(a) 证明 $d^2 theta\/d xi^2 = m^2 L^2 theta^(5/4)$，其中 $m$ 按 $h_o equiv h(T = T_o)$ 定义；(b) 用适当软件求 $m^2 L^2 = 10^(-3)$ 至 $10^3$ 的数值解，以 $eta\/eta_o$ 表示（$eta_o$ 为整个肋片取常 $h_o$ 时的效率）。]
#prob("8.46")[2.5 cm 黑球（$F = 1$）与 20 °C 空气处于辐射–对流平衡，环境 1000 K。球温多少？提示：需迭代。]
#prob("8.47")[推导竖直圆板上凝结时 $h(D)$ 与 $"Nu"_D$ 的表达式。]
#prob("8.48")[直径 300 mm 的水平金属圆盘周围有 5 mm 边沿形成浅容器，盘温 95 °C，周围 100 °C 饱和水蒸气。(a) 估计盘稳态热流与凝结速率；(b) 若容器初始为空，估计装满时间。]
#prob("8.49")[某核电站设计用熔铅从堆芯取热，再去烧水驱动汽轮机。60 °C、70 bar 的水（$T_"sat" = 286 °"C"$）以 $dot(m) = 2$ kg/s 流过被铅加热的管段。管为不锈钢（$k_s = 15$ W/m·K），壁厚 12 mm、外径 62 mm，管外铅几乎静止、温度 477 °C。(a) 在主流水温 $T_b = 80 °"C"$ 处估计管内、外壁温 $T_(w i)$、$T_(w o)$（误差约 5 °C），忽略入口段和变物性，取 $beta_"lead" approx 0.000118 "K"^-1$；提示：计算铅的 $h$ 时先猜外壁温高于 370 °C。(b) 距入口多远管内壁达 $T_"sat"$？设计需作何改变？]
#prob("8.50")[10 cm 长、40 cm 宽平板与竖直成 30°，均匀 250 K。260 K 饱和 HCFC-22 蒸汽在板上凝结。求：(a) $h'_("fg")\/"h"_"fg"$；(b) 平均换热系数与板需移走的功率（W）；(c) 板底部膜厚与凝结速率（g/s）。]
#prob("8.51")[某汽车空调系统“储液器”为小型竖直圆筒罐，内装液态 HFC-134a 及其上方蒸汽，与 330 K 环境平衡。罐内 5 mm 直径球形热敏电阻监测液位，通小电流消耗 0.1 W。满充时热敏电阻浸在液面下，泄漏后液位下降、热敏电阻露出蒸汽中。热敏电阻相对罐很小，功率不足以影响罐内主体温度。(a) 满充时热敏电阻温度？提示：$"Nu"_D >> 2$。(b) 泄漏到露在蒸汽中时温度？忽略辐射。]
#prob("8.52")[300 K、1.062 MPa 氨蒸汽在水平管外凝结，管外径 19.1 mm。(a) 若外壁均匀 290 K，求平均凝结换热系数；(b) 管由冷水冷却，薄铜管热阻可忽略。若某处水温 275 K、外壁 290 K，求管内 $h$；(c) 用所得 $h$ 估计管壁热阻可忽略的最大壁厚，描述管壁温沿周向和轴向的变化。]
#prob("8.53")[某工艺设备中倾斜板与水平面成 30°，沿斜面长 20 cm、宽 25 cm，底面被液体冷却保持 280 K，制冷系统只能移走 12 W，超过则液体与板温上升。板上表面接触 300 K、压力可变的氨蒸汽。工程师提出液温上升可指示压力超过约 $p_"crit" = 551$ kPa。(a) 解释气压如何影响向冷却剂的传热，$p_"crit" = 551$ kPa 有何意义？(b) 若压力 255.3 kPa、板温 280 K，求气体向板传热（W），冷却剂温度会升高吗？(c) 压力升到 1062 kPa 且板仍 280 K，传热多少？会升温吗？给出 255.3 kPa、290 K 气态氨物性：$beta = 0.0040 "K"^-1$、$rho = 1.86$、$c_p = 2314$、$mu = 9.75 times 10^-6$、$k = 0.0247$，其他数据见附录 A。]
#prob("8.54")[式 (8.72) 的膜雷诺数基于厚度 $delta$，证明若基于膜的水力直径则雷诺数大 4 倍。]
#prob("8.55")[下落液膜的特征长度尺度为 $ell = (nu^2\/g)^(1\/3)$。若竖直壁层流膜凝结的努塞尔数写成 $"Nu"_ell equiv h ell\/k$，推导其与 $"Re"_c$ 的关系；证明当 $rho_f >> rho_g$ 时 $"Nu"_ell = (3 "Re"_c)^(-1\/3)$。]
#prob("8.56")[在图 8.3 坐标上绘出式 (8.13a)、(8.13b)（取 $"Pr" = 0.7$）。两式在什么范围吻合良好？从图 8.3 取横坐标 $10^9$、$10^10$、$10^11$、$10^12$ 的数据点加到图上，比较。]
#prob("8.57")[完成例 8.8 的积分并得到式 (8.67)。提示：用伽马函数积分 $integral_0^(pi\/2) cos^(2m-1) theta sin^(2n-1) theta d theta = Gamma(m)Gamma(n)\/[2 Gamma(m+n)]$（$m, n > 0$）。]
#prob("8.58")[若例 8.4 的输油管是抛光不锈钢（$epsilon = 0.17$），总散热量随 g-level 如何变化？]
#prob("8.59")[用表 A.4、A.5 数据，在 200–380 K 绘出饱和氨蒸汽的 $beta$ 及理想气体式 $beta_"IG" = 1\/T$，并计算 $Z = P\/(rho R T)$。氨蒸汽更接近理想气体的区域是三重点附近还是临界点附近？]

#refs-head()

#refs((
  "8.1", [W. Nusselt. Das grundgesetz des wärmeüberganges. *Gesund. Ing.*, 38:872, 1915],
  "8.2", [C. J. Sanders and J. P. Holman. Franz Grashof and the Grashof Number. *Int. J. Heat Mass Transfer*, 15(3):562–563, March 1972. doi: 10.1016/0017-9310(72)90220-7],
  "8.3", [S. W. Churchill and H. H. S. Chu. Correlating equations for laminar and turbulent free convection from a vertical plate. *Int. J. Heat Mass Transfer*, 18(11):1323–1329, November 1975. doi: 10.1016/0017-9310(75)90243-4],
  "8.4", [S. Goldstein, editor. *Modern Developments in Fluid Mechanics*, Vol. 2, Chapter 14. Oxford University Press, New York, 1938],
  "8.5", [E. R. G. Eckert and R. M. Drake, Jr. *Analysis of Heat and Mass Transfer*. Hemisphere Publishing Corp., Washington, D.C., 1987],
  "8.6", [A. Bejan and J. L. Lage. The Prandtl number effect on the transition in natural convection along a vertical surface. *J. Heat Transfer*, 112(3):787–790, August 1990. doi: 10.1115/1.2910457],
  "8.7", [W. Kraus. *Messungen des Temperatur- und Geschwindigkeitsfeldes bei freier Konvektion*. Verlag G. Braun, Karlsruhe, 1955],
  "8.8", [S. W. Churchill and H. H. S. Chu. Correlating equations for laminar and turbulent free convection from a horizontal cylinder. *Int. J. Heat Mass Transfer*, 18(9):1049–1053, September 1975. doi: 10.1016/0017-9310(75)90222-7],
  "8.9", [T. Cebeci. Laminar-free-convective-heat transfer from the outer surface of a vertical slender circular cylinder. In *Proc. Fifth Int. Heat Transfer Conf.*, Vol. 3, pp. 15–19, Tokyo, September 1974],
  "8.10", [T. Yuge. Experiments on heat transfer from spheres including combined forced and natural convection. *J. Heat Transfer*, 82(3):214, August 1960. doi: 10.1115/1.3679912],
  "8.11", [G. D. Raithby and K. G. T. Hollands. Natural convection. In *Handbook of Heat Transfer*, Chapter 4. McGraw-Hill, New York, 3rd ed., 1998],
  "8.12", [J. H. Lienhard. On the commonality of equations for natural convection from immersed bodies. *Int. J. Heat Mass Transfer*, 16(11):2121–2123, November 1973. doi: 10.1016/0017-9310(73)90116-6],
  "8.13", [B. R. Rich. An investigation of heat transfer from an inclined flat plate in free convection. *Trans. ASME*, 75(4):489–499, May 1953. doi: 10.1115/1.4015329],
  "8.14", [T. Fujii and H. Imura. Natural convection heat transfer from a plate with arbitrary inclination. *Int. J. Heat Mass Transfer*, 15(4):755–767, April 1972. doi: 10.1016/0017-9310(72)90118-4],
  "8.15", [G. C. Vliet. Natural convection local heat transfer on constant heat transfer inclined surface. *J. Heat Transfer*, 91(4):511–516, November 1969. doi: 10.1115/1.3580235],
  "8.16", [L. Pera and B. Gebhart. On the stability of natural convection boundary layer flow over horizontal and slightly inclined surfaces. *Int. J. Heat Mass Transfer*, 16(6):1147–1163, June 1973. doi: 10.1016/0017-9310(73)90127-0],
  "8.17", [M. Al-Arabi and M. K. El-Riedy. Natural convection heat transfer from isothermal horizontal plates of different shapes. *Int. J. Heat Mass Transfer*, 19:1399–1404, December 1976. doi: 10.1016/0017-9310(76)90069-7],
  "8.18", [L. Pera and B. Gebhart. Natural convection boundary layer flow over horizontal and slightly inclined surfaces. *Int. J. Heat Mass Transfer*, 16(6):1131–1147, June 1973. doi: 10.1016/0017-9310(73)90126-9],
  "8.19", [B. Gebhart, Y. Jaluria, R. L. Mahajan, and B. Sammakia. *Buoyancy-Induced Flows and Transport*. Hemisphere Publishing Corp., Washington, D.C., 1988],
  "8.20", [J. R. Lloyd and W. R. Moran. Natural convection adjacent to horizontal surface of various planforms. *J. Heat Transfer*, 96(4):443–447, November 1974. doi: 10.1115/1.3450224],
  "8.21", [A. M. Clausing and J. J. Berton. An experimental investigation of natural convection from an isothermal horizontal plate. *J. Heat Transfer*, 111(4):904–908, November 1989. doi: 10.1115/1.3250804],
  "8.22", [F. Restrepo and L. R. Glicksman. The effect of edge conditions on natural convection heat transfer from a horizontal plates. *Int. J. Heat Mass Transfer*, 17(1):135–142, January 1974. doi: 10.1016/0017-9310(74)90046-5],
  "8.23", [D. W. Hatfield and D. K. Edwards. Edge and aspect ratio effects on natural convection from the horizontal heated plate facing downwards. *Int. J. Heat Mass Transfer*, 24(6):1019–1024, June 1981. doi: 10.1016/0017-9310(81)90132-0],
  "8.24", [V. Kadambi and R. M. Drake, Jr. Free convection heat transfer from horizontal surfaces for prescribed variations in surface temperature and mass flow through the surface. Tech. Rept. Mech. Eng. HT-1, Princeton Univ., June 1959],
  "8.25", [K. T. Yang. Natural convection in enclosures. In *Handbook of Single-Phase Convective Heat Transfer*, Chapter 13. Wiley-Interscience, New York, 1987],
  "8.26", [I. Catton. Natural convection in enclosures. In *Proc. Sixth Int. Heat Transfer Conf.*, Vol. 6, pp. 13–31, Toronto, August 1978],
  "8.27", [S. W. Churchill. A comprehensive correlating equation for laminar, assisting, forced and free convection. *AIChE J.*, 23(1):10–16, January 1977. doi: 10.1002/aic.690230103],
  "8.28", [T. S. Chen and B. F. Armaly. Mixed convection in external flow. In *Handbook of Single-Phase Convective Heat Transfer*, Chapter 14. Wiley-Interscience, New York, 1987],
  "8.29", [W. Aung. Mixed convection in internal flow. In *Handbook of Single-Phase Convective Heat Transfer*, Chapter 15. Wiley-Interscience, New York, 1987],
  "8.30", [V. K. Dhir. Quasi-steady laminar film condensation of steam on copper spheres. *J. Heat Transfer*, 97(3):347–351, August 1975. doi: 10.1115/1.3450377],
  "8.31", [V. K. Dhir and J. H. Lienhard. Laminar film condensation on plane and axisymmetric bodies in non-uniform gravity. *J. Heat Transfer*, 93(1):97–100, February 1971. doi: 10.1115/1.3449773],
  "8.32", [W. Nusselt. Die oberflächenkondensation des wasserdampfes. *Z. Ver. Dtsch. Ing.*, 60:541 and 569, 1916],
  "8.33", [W. M. Rohsenow. Heat transfer and temperature distribution in laminar-film condensation. *Trans. ASME*, 78(8):1645–1648, November 1956. doi: 10.1115/1.4014125],
  "8.34", [E. M. Sparrow and J. L. Gregg. A boundary-layer treatment of laminar-film condensation. *J. Heat Transfer*, 81(1):13–18, February 1959. doi: 10.1115/1.4008118],
  "8.35", [P. Sadasivan and J. H. Lienhard. Sensible heat correction in laminar film boiling and condensation. *J. Heat Transfer*, 109(2):545–547, May 1987. doi: 10.1115/1.3248122],
  "8.36", [E. M. Sparrow and J. L. Gregg. A theory of rotating condensation. *J. Heat Transfer*, 81(2):113–120, May 1959. doi: 10.1115/1.4008150],
  "8.37", [A. Karimi. Laminar film condensation on helical reflux condensers and related configurations. *Int. J. Heat Mass Transfer*, 20(11):1137–1144, November 1977. doi: 10.1016/0017-9310(77)90122-3],
  "8.38", [R. Gregorig, J. Kern, and K. Turek. Improved correlation of film condensation data based on a more rigorous application of similarity parameters. *Wärme- und Stoffübertragung*, 7:1–13, March 1974. doi: 10.1007/BF01438315],
  "8.39", [P. J. Marto. Condensation. In *Handbook of Heat Transfer*, Chapter 14. McGraw-Hill, New York, 3rd ed., 1998],
  "8.40", [J. Rose, H. Uehara, S. Koyama, and T. Fujii. Film condensation. In *Handbook of Phase Change: Boiling and Condensation*, Chapter 19. Taylor & Francis, Philadelphia, 1999],
  "8.41", [V. E. Denny, A. F. Mills, and V. J. Jusionis. Laminar film condensation from a steam-air mixture undergoing forced flow down a vertical surface. *J. Heat Transfer*, 93(3):297–304, August 1971. doi: 10.1115/1.3449814],
  "8.42", [E. T. Whittaker and E. N. Watson. *A Course of Modern Analysis*. Cambridge University Press, Cambridge, 4th ed., 1927],
))
