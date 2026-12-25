#import "../template.typ": *
#import "../figures.typ": *

#ch[第 7 章　各种构型中的强制对流]

#quote-block[
  床铺还算柔软，挺合我的意……但我很快发现，窗台那里有一股冷风直吹到我身上，这计划实在行不通，尤其是那扇摇摇晃晃的门又送来另一股气流，与窗风相遇，在我原想借宿的地方近旁掀起一连串小旋风。\
  #align(right)[——H. 梅尔维尔《白鲸》，1851 年]
]

== 7.1　引言

想象壳管式换热器（图 3.5）中的流动：壳程流体从一块折流板到下一块折流板上下横掠管束，每根管子周围的流动都受到前一根管子复杂流场的影响，平均流相对于各管的方向也在变化。确定这种情形的传热虽然困难，却必须完成。管程流动相对容易处理，但也带有平表面流动所没有的问题。换热器因而成为内部与外部强制对流问题的缩影。类似问题出现在核燃料元件的水流、太阳能集热器液体加热管、某些计算机的低温冷却液流动，以及登月航天员航天服中的制冷剂循环中。

第 6 章处理过平表面流动这一简单构型。现在研究更复杂的流动。不可压缩强制对流问题通常有一个重要简化：流场可在不参考温度场的情况下先求解，然后把速度代入能量方程求出温度场。不过有两个困难：其一，若流体的 $mu$、$rho$ 等物性随温度显著变化，速度与温度问题相互耦合；其二，无论流场解还是温度解本身都可能极难获得，此时需要借助量纲分析对实验数据作关联。本章先分析少数简单问题，再展示随着问题愈发复杂而愈发依赖经验关系的进程。我们从最简单的圆管内层流换热开始。

== 7.2　圆管内层流的传热

工业界圆管流动大多为湍流，但层流加热与冷却出现在越来越多的现代仪器中，如微机电系统（MEMS）、激光冷却管路和紧凑换热器。

*圆管内层流流动的发展。* 图 7.1 显示从管入口开始的定常层流速度剖面的演化。沿整个管长，质量流率和平均（主体）速度 $u_"av"$ 不变：

#eqn("7.1", $ dot(m) = integral_(A_c) rho u d A_c = rho u_"av" A_c $)

速度剖面在入口附近变化很大：边界层从前方发展，使原本未受扰动的核心区加速，最终边界层占据整个流通截面。此后速度剖面几乎不再变化的流动称为充分发展流动。流体力学上，充分发展指在截面各径向位置

#eqn("7.2", $ (partial u)/(partial x) = 0 quad "或" quad v = 0 $)

其流线彼此平行。

热学上充分发展的概念稍复杂，先要理解混合杯（或主体）焓与温度 $hat(h)_b$、$T_b$：

#eqn("7.3", $ dot(m) hat(h)_b equiv integral_(A_c) rho u hat(h) d A_c $)

在管内压力变化不大、$c_p$ 近似常数的条件下，

#eqn("7.5", $ T_b = (integral_(A_c) rho c_p u T d A_c)/(dot(m) c_p) = "截面焓流率"/"截面热容流率" $)

若在截面处把管切开流入杯中，混合后流体的焓即等于截面平均焓，杯内温度就是 $T_b$。该定义对层流与湍流都适用。对圆管 $d A_c = 2 pi r d r$：

#eqn("7.6", $ T_b = (integral_0^R rho c_p u T 2 pi r d r)/(integral_0^R rho c_p u 2 pi r d r) $)

热学上充分发展指温度剖面的相对形状不随 $x$ 改变：

#eqn("7.7", $ partial/(partial x)((T_w - T)/(T_w - T_b)) = 0 $)

也就是说，剖面随温差 $T_w - T_b$ 伸缩。显然，热充分发展前必须先实现流体力学充分发展。

#fig("7.1", [圆管内层流速度剖面的发展。])
#fig("7.2", [管内流动在均匀壁面热流与均匀壁温下的热发展（入口区）。])
#fig("7.3", [管内流动在均匀壁面热流与均匀壁温下的热行为（热充分发展区）。])

图 7.2 显示水力充分发展剖面在施加均匀热流或改变壁温后的响应；图 7.3 显示更下游、入口行为充分演化后的情况：恒 $q_w$ 时温度剖面只是进一步平移或拉伸，恒 $T_w$ 时则均匀拉伸。对长 $d x$、周长 $P$ 的管段作能量平衡：

#eqn("7.8", $ d Q = q_w P d x = dot(m) d hat(h)_b $)
#eqn("7.9", $ = dot(m) c_p d T_b $)

因此

#eqn("7.10", $ (d T_b)/(d x) = (q_w P)/(dot(m) c_p) $)

该式不论 $q_w$ 是否恒定都成立，对湍流主体温度也成立。流动充分发展后边界层不再变化，$h$ 为常数。恒 $q_w$ 时 $T_w - T_b$ 在充分发展段也恒定，温度剖面保持形状不变而整体以恒定速率上升：

#eqn("7.11", $ (partial T)/(partial x) = (d T_b)/(d x) = (q_w P)/(dot(m) c_p) = "常数" $)

恒壁温时剖面形状不变但幅度及 $q_w$ 随 $x$ 减小，正如图 7.3 右下角所画。

*圆管内层流速度剖面。* 水力入口段长度 $x_e$ 满足

$ x_e/D = f n("Re"_D), quad "Re"_D equiv (rho u_"av" D)/mu $

White [7.1] 引用

#eqn("7.12", $ x_e/D approx 0.03 "Re"_D $)

系数 0.03 保证 $x > x_e$ 时壁面剪应力（阻力）与充分发展值相差 5% 以内；若允许 1.4% 偏差可用 0.05。热入口段长度 $x_(e t)$ 与 $x_e$ 不同，稍后讨论。以接近临界雷诺数 2100 的速度流动时，入口段可超过 100 倍管径，而实际管长又常短于此，因此必须处理入口区。

充分发展圆管层流速度剖面可由轴对称动量方程求得：

#eqn("7.13", $ u (partial u)/(partial x) + v (partial u)/(partial r) = -1/rho (d p)/(d x) + nu/r partial/(partial r)(r (partial u)/(partial r)) $)

充分发展时可令 $v = 0$、$partial u\/partial x = 0$，积分两次并满足 $r = 0$ 处速度有限、$u(R) = 0$，得哈根–泊肃叶抛物线剖面：

#eqn("7.14", $ u(r) = (R^2)/(4 mu)(-(d p)/(d x))[1 - (r/R)^2] $)
#eqn("7.15", $ u/u_"av" = 2[1 - (r/R)^2] $)

其中管中心最大速度 $u_"max" = 2 u_"av"$。

*壁面均匀热流时的热行为。* 充分发展圆管层流能量方程为

#eqn("7.16", $ u (partial T)/(partial x) = alpha 1/r partial/(partial r)(r (partial T)/(partial r)) $)

对恒 $q_w$，$T_w$ 与 $T_b$ 随 $x$ 线性增加：

#eqn("7.17", $ T_b(x) - T_(b,"in") = (q_w P x)/(dot(m) c_p) = (q_w P x)/(dot(m) c_p) $)

由式 (7.11)、(7.1)，

$ (partial T)/(partial x) = (d T_b)/(d x) = (q_w (2 pi R))/(rho c_p u_"av" (pi R^2)) = (2 q_w alpha)/(u_"av" R k) $

代入式 (7.16) 得

#eqn("7.18", $ 4[1 - (r/R)^2] (q_w)/(R k) = 1/r d/(d r)(r (d T)/(d r)) $)

积分两次并利用 $r = 0$ 处温度有限及式 (7.6) 的主体温度条件，得

#eqn("7.20", $ T - T_b = (q_w R)/k [(r/R)^2 - 1/4 (r/R)^4 - 7/24] $)

在 $r = R$ 处：

#eqn("7.21", $ T_w - T_b = 11/24 (q_w R)/k = 11/48 (q_w D)/k $)

因此恒热流充分发展圆管的局部努塞尔数为

#eqn("7.22", $ "Nu"_D equiv (q_w D)/[(T_w - T_b) k] = 48/11 = 4.364 quad (q_w = "常数") $)

如此简单的原因是量纲分析：此时 $h = f n(D, k)$，只剩一个无量纲组 $"Nu"_D$，故必为常数。

#example("7.1", [细管中水的层流加热])[
  20 °C 水以 0.2 m/s 流过直径 1 mm 的细管，在充分发展段施加 $6000 "W/m"^2$ 的恒热流。水最热点达 74 °C 还需多长？

  *解*　在 47 °C 取物性：$k = 0.6396$、$alpha = 1.546 times 10^(-7)$、$nu = 5.832 times 10^(-7)$。$"Re"_D = 343$，为层流。壁温最高，故设 $x = L$ 处 $T_w = 74 °"C"$。由式 (7.17) 与 (7.21)：

  $ 74 = 20 + (4 q_w alpha)/(u_"av" D k) L + (11 q_w D)/(48 k) $

  解得 $L\/D = 1788$，$L = 1.788 "m"$。热入口段远小于 1788 倍管径。
]

此时 $h = 4.364 k\/D = 2791 "W/m"^2 "K"$。小管径使热边界层薄、热阻低，因而 $h$ 很大；这正是微通道换热器的出发点。直径约 100 µm 的微通道，水可获得 $10^4 "W/m"^2 "K"$ 量级的 $h$；若用液态钠（$k approx 80$），层流 $h$ 可达 $10^6$ 量级，通常只有沸腾过程才有这样的值。

*等温管中的热行为。* 等温壁时量纲分析不变，$"Nu"_D$ 仍为常数，但数值改为

#eqn("7.23", $ "Nu"_D = 3.657 quad (T_w = "常数") $)

$T_b$ 的变化将在第 7.4 节讨论。

*热入口区。* 对高 $"Pr"$ 流体，热入口区极长。若速度入口前已充分发展，则

#eqn("7.24", $ x_(e t)/D approx cases(0.034 "Re"_D "Pr" & (T_w = "常数"), 0.043 "Re"_D "Pr" & (q_w = "常数")) $)

$ x > x_(e t)$ 后 $"Nu"_D$ 与充分发展值差 5% 以内。冷水（$"Pr" approx 10$）接近转变雷诺数时入口段可超 600 倍管径；$"Pr"$ 达 $10^4$ 的油几乎得不到充分发展剖面。局部 $h$ 取决于 $u_"av", mu, rho, D, c_p, k, x$，于是

#eqn("7.25", $ "Nu"_D = f n("Re"_D, "Pr", x/D) $)

恒壁温问题最初由 Graetz 于 1885 年提出，Sellars、Tribus 与 Klein 在 1956 年给出便利用法，其中这些组可合并为格拉茨数

#eqn("7.26", $ "Gz" equiv "Re"_D "Pr" D/x $)

图 7.4 给出恒壁温和恒热流两种情况下 $"Nu"_D$ 随 $2\/"Gz" = x\/(R "Re"_D "Pr")$ 的变化，以及恒温壁的平均努塞尔数

#eqn("7.27", $ overline("Nu")_D = D/k(1/L integral_0^L h d x) = 1/L integral_0^L "Nu"_D d x $)

恒温壁局部 $"Nu"_D$ 的精确解按误差小于 1% 拟合为

#eqn("7.28", $ "Nu"_D = cases(3.657 + 0.2362 "Gz"^(0.488) e^(-57.2\/"Gz") & quad ("Gz" <= 1000), 1.077 "Gz"^(1\/3) - 0.7 & quad ("Gz" > 1000)) $)

若需全区间光滑公式：

#eqn("7.29", $ overline("Nu")_D = (3.657)/tanh(2.264 "Gz"^(-1\/3) + 1.7 "Gz"^(-2\/3)) + 0.0499 "Gz" tanh("Gz"^(-1)) $)

对恒 $q_w$，局部努塞尔数精度 1% 的拟合为

#eqn("7.30", $ "Nu"_D = cases(4.364 + 0.263 "Gz"^(0.506) e^(-41\/"Gz") & quad ("Gz" <= 667), 1.302 "Gz"^(1\/3) - 0.5 & quad (667 <= "Gz" <= 2 times 10^4), 1.302 "Gz"^(1\/3) - 1 & quad (2 times 10^4 <= "Gz")) $)

#fig("7.4", [水力充分发展层流圆管热入口区的局部与平均努塞尔数。])

#example("7.2", [空气的电加热管])[
  27 °C 空气在 1 cm 内径管中以 2 m/s 充分发展流动。管末 20 cm 装有电阻加热器，使出口主体温度达 40 °C。求所需功率及出口壁温。

  *解*　在约 34 °C 物性下，$ "Gz" = "Re"_D "Pr" D\/x = (2)(0.01)\/(1.63 times 10^-5) (0.710)(0.01\/0.2) = 43.56 $。由式 (7.30) 得 $"Nu"_D = 5.06$。由能量平衡

  $ q_w (2 pi R x) = rho c_p u_"av" (T_b - T_"entry") pi R^2 $

  得 $q_w = 376 "W/m"^2$；于是

  $ T_(w,"exit") = 40 °"C" + (376)(0.01)/(5.06(0.0267)) = 67.9 °"C" $
]

== 7.3　湍流管流

*湍流入口段长度。* 湍流入口段通常远短于层流。表 7.1 给出不同 $"Pr"$ 与 $"Re"_D$ 下的热入口段长度（水力充分发展后施加均匀热流，$"Nu"_D$ 与充分发展值差 5% 以内）。对气体与非金属液体典型 $"Pr"$，入口段对雷诺数不很敏感，$"Pr" > 1$ 时仅数倍管径，因为换热由壁面薄热底层控制并迅速发展。只有液态金属入口段较长，且同时复杂依赖 Re 与 Pr。

#tab("7.1", [湍流管流热入口段长度 $x_(e t)\/D$，超过此长度后 $"Nu"_D$ 不超过充分发展值的 5%。], [
#table(columns: (auto, auto, auto, auto), stroke: 0.4pt + luma(185), inset: 4pt, align: center + horizon,
  table.header([$"Pr"$], [20,000], [100,000], [500,000]),
  [0.01], [7], [22], [32], [0.7], [10], [12], [14], [3.0], [4], [3], [3])
])

入口形状强烈影响入口段：急弯或收缩产生的涡旋可能需 20~40 倍管径才衰减。Bhatti 与 Shah 对 $L\/D > 3$ 的空气（$"Pr" approx 0.7$）给出

#eqn("7.31", $ "Nu"_D/"Nu"_infinity = 1 + C/(L/D)^n quad ("Pr" = 0.7) $)

其中 $C$、$n$ 依入口构型由表 7.2 给出。虽然入口对局部 $"Nu"$ 的影响仅数十倍管径，但对平均 $"Nu"$ 的影响可延续到上百倍管径。

#tab("7.2", [气体同时发展入口段关联式 (7.31) 对不同入口构型的常数。], [
#table(columns: (1fr, auto, auto), stroke: 0.4pt + luma(185), inset: 4pt, align: (left + horizon, center + horizon, center + horizon),
  table.header([入口构型], [$C$], [$n$]),
  [长直管], [0.9756], [0.760], [方形入口], [2.4254], [0.676], [180° 圆弯], [0.9759], [0.700], [90° 圆弯], [1.0517], [0.629], [90° 尖弯], [2.0152], [0.614])
])

#fig("7.5", [空气在 1 in. 内径、60 in. 长管道中的传热，引自 Kreith [7.10]。])

图 7.5 为 Kreith 给出的空气在 1 in. 内径、60 in. 长等温管中的平均传热数据。对 $"Re"_D = 750$ 的层流，$"Nu"_D approx 3.66$，与充分发展等温管一致；但管太短，沿程多未充分发展，故层流区 $"Nu"$ 非常数。转变区在 $"Re"_D$ 约 2100 到 5000 之间，$"Nu"_D$ 随 $"Re"_D$ 急剧上升；$"Re"_D > 5000$ 后为湍流，$"Nu"_D approx "Re"_D^(0.8)$。

*雷诺–科尔本类比与管内传热。* 把式 (6.111) 中的 $u_infinity$ 换成 $u_"av"$、$C_f(x)$ 换成充分发展管流的常数摩擦系数，得

#eqn("7.32", $ "St" = h/(rho c_p u_"av") = (C_f\/2)/(1 + 12.7 ("Pr"^(2\/3) - 1) sqrt(C_f\/2)) $)

适用于 $"Pr" > 0.7$、恒 $q_w$ 或恒 $T_w$、光滑壁。范宁摩擦系数与达西–魏斯巴赫摩擦因子 $f$ 的关系为

#eqn("7.33", $ f equiv "水头损失" / [("管长"/D)(u_"av"^2\/2)] = (Delta p)/[(L/D)(rho u_"av"^2\/2)] $)
#eqn("7.34", $ f = tau_w/(rho u_"av"^2\/8) = 4 C_f $)

代入式 (7.32) 得光滑管充分发展湍流：

#eqn("7.35", $ "Nu"_D = ((f\/8) "Re"_D "Pr")/(1 + 12.7 ("Pr"^(2\/3) - 1) sqrt(f\/8)) $)

$f$ 可由图 7.6（穆迪图）按 $"Re"_D$ 与相对粗糙度 $epsilon\/D$ 查得。

#fig("7.6", [圆管摩擦系数（穆迪图）。粗糙壁曲线按式 (7.50)，光滑管曲线按式 (7.42)；粗壁区虚线标出与极限值差 1% 内的摩擦系数。高 $"Re"_D$ 时 $f$ 只取决于 $epsilon\/D$。])

*基于幂律的经典公式。* Colburn 于 1933 年提出

#eqn("7.36", $ "St" = C_f/2 "Pr"^(-2\/3) = f/8 "Pr"^(-2\/3) quad ("Nu"_D = "Re"_D "Pr"^(1\/3) f/8) $)

光滑管 $f\/4 = C_f = 0.046\/"Re"_D^(0.2)$（$"Re"_D >= 10^4$），于是

#eqn("7.39a", $ "Nu"_D = 0.023 "Re"_D^(0.8) "Pr"^(1\/3) quad ("Colburn 公式") $)

Dittus–Boelter 加热管公式为 $"Nu"_D = 0.0243 "Re"_D^(0.8) "Pr"^(0.4)$，McAdams 公式为 $0.0225 "Re"_D^(0.8) "Pr"^(0.4)$。Sieder 与 Tate 对物性变化较大的液体提出修正：

#eqn("7.40", $ "Nu"_D = 0.023 "Re"_D^(0.8) "Pr"^(1\/3)(mu_b/mu_w)^(0.14) $)

其中除 $mu_w$ 按壁温取值外，其余物性按主体温度取值。这些早期公式在 $0.67 <= "Pr" <= 100$ 的最大误差为 +25% 到 −40%，通常更准确。它们对 20 世纪传热学影响深远，但幂律指数并非真正独立于 $"Pr"$。

*现代公式。* Petukhov 与同事在 1950–60 年代结合实验与边界层结构理论，使充分发展湍流公式精度达 ±6% 至 ±10%。Gnielinski [7.16] 进一步扩展到更广的实验数据与 Pr、Re 范围，提出

#eqn("7.41", $ "Nu"_D = ((f\/8)("Re"_D - 1000) "Pr")/(1 + 12.7 sqrt(f\/8)("Pr"^(2\/3) - 1)) $)

适用于 $2300 <= "Re"_D <= 5 times 10^6$、$0.6 <= "Pr" <= 10^5$。光滑管摩擦因子可用 Filonenko 公式：

#eqn("7.42", $ f = 1/(1.82 log_10 "Re"_D - 1.64)^2 $)

Gnielinski 公式再现了 90% 以上液体数据至 ±20% 以内，对气体更准确，适用于恒壁温或恒热流。

对光滑管还提出适用于有限 Pr 范围的两个幂律：

#eqn("7.43a", $ "Nu"_D = 0.0214("Re"_D^(0.8) - 100) "Pr"^(0.4) quad (0.6 <= "Pr" <= 1.5) $)
#eqn("7.43b", $ "Nu"_D = 0.012("Re"_D^(0.87) - 280) "Pr"^(0.4) quad (1.5 <= "Pr" <= 500) $)

*物性变化修正。* 先按主体温度 $T_b$ 用式 (7.41) 计算 $"Nu"_D$，然后：

液体（$0.025 <= mu_b\/mu_w <= 12.5$）：

#eqn("7.44", $ "Nu"_D = "Nu"_D|_(T_b)(mu_b/mu_w)^n, quad n = cases(0.11 & quad (T_w > T_b), 0.25 & quad (T_w < T_b)) $)

气体（$0.27 <= T_b\/T_w <= 2.7$）：

#eqn("7.45", $ "Nu"_D = "Nu"_D|_(T_b)(T_b/T_w)^n, quad n = cases(0.47 & quad (T_w > T_b), 0 & quad (T_w < T_b)) $)

摩擦因子也需修正：液体 $0.5 <= mu_b\/mu_w <= 3$ 时

#eqn("7.46", $ f = f|_(T_b) K, quad K = cases((7 - mu_b\/mu_w)\/6 & quad (T_w > T_b), (mu_b\/mu_w)^(-0.24) & quad (T_w < T_b)) $)

气体 $0.14 <= T_b\/T_w <= 3.3$ 时 $f = f|_(T_b)(T_b\/T_w)^m$，$m approx 0.23$（加热与冷却均同）。

#example("7.3", [管内水的湍流换热])[
  21.5 kg/s 水在 12 cm 内径管中流动并充分发展，壁温 90 °C，$epsilon\/D = 0$。求主体温度达 50 °C 处的 $h$ 与 $f$。

  *解*　在 50 °C：$u_"av" = 21.5\/[988 pi (0.06)^2] = 1.924 "m/s"$，$"Re"_D = 412,300$，$"Pr" = 3.61$，$mu_b\/mu_w = 1.75$。由式 (7.42) $f = 0.0136$，因 $T_w > T_b$ 取 $n = 0.11$。由式 (7.41) 得 $"Nu"_D = 1570$，$h = 1570(0.642)\/0.12 = 8400 "W/m"^2 "K"$。按式 (7.46) 修正后 $f = (0.0136)(7 - 1.74)\/6 = 0.0119$。
]

*粗糙壁管。* 足够大的壁面粗糙度会破坏边界层底部的黏性与热底层。图 7.6 显示粗糙高度 $epsilon$ 对 $f$ 的影响：雷诺数越高，黏性底层越薄，越小粗糙度就能影响 $f$；Re 足够高时粗糙度完全主导，$f$ 只由 $epsilon\/D$ 决定。典型新管粗糙度见表 7.3。

#tab("7.3", [市售新管的代表性壁面粗糙度。], [
#table(columns: (1fr, auto, 1fr, auto), stroke: 0.4pt + luma(185), inset: 4pt, align: (left + horizon, center + horizon, left + horizon, center + horizon),
  table.header([管材], [$epsilon$ (µm)], [管材], [$epsilon$ (µm)]),
  [玻璃], [0.31], [沥青铸铁], [120], [拉制管], [1.5], [镀锌铁], [150], [钢或锻铁], [46], [铸铁], [260])
])

用摩擦速度 $u^(*) = sqrt(tau_w\/rho)$ 定义粗糙度雷诺数

#eqn("7.48a", $ "Re"_epsilon equiv (u^(*) epsilon)/nu = "Re"_D (epsilon/D) sqrt(f/8) $)

实验表明：

#eqn("7.48b", $ "Re"_epsilon < 5 quad "水力光滑"; quad 5 <= "Re"_epsilon <= 70 quad "过渡粗糙"; quad 70 < "Re"_epsilon quad "完全粗糙" $)

完全粗糙区 Bhatti 与 Shah 给出

#eqn("7.49", $ "Nu"_D = ((f\/8) "Re"_D "Pr")/[1 + sqrt(f\/8)(4.5 "Re"_epsilon^(0.2) "Pr"^(0.5) - 8.48)] $)

适用于 $"Re"_D >= 10^4$、$0.5 <= "Pr" <= 10$、$0.002 <= epsilon\/D <= 0.05$。摩擦因子可用 Haaland 公式：

#eqn("7.50", $ f = 1/{1.8 log_10[6.9/"Re"_D + (epsilon\/D \/ 3.7)^(1.11)]}^2 $)

适用于 $0 <= epsilon\/D <= 0.05$、$4000 <= "Re"_D <= 10^8$。粗糙壁的 $h$ 可为同雷诺数光滑壁的数倍，但 $f$、压降和泵功也更大。工程上有时故意制出周期性肋等粗糙结构以强化传热。

#example("7.4", [粗糙管的强化传热])[
  重做例 7.3，但管壁粗糙度 $epsilon = 360 "µm"$。

  *解*　$"Re"_D$ 与物性不变。由式 (7.50) 得 $f = 0.02651$。粗糙度雷诺数 $"Re"_epsilon = 71.2$，属完全粗糙区。由式 (7.49) 得 $"Nu"_D = 2959$，$h = 15.8 "kW/m"^2 "K"$。粗糙度使 $h$ 提高 1.9 倍、$f$ 与泵功提高 2.2 倍。
]

*液态金属管内充分发展湍流。* 液态金属热导率远高于其他液体，$"Pr"$ 通常为 $10^(-2)$ 到 $10^(-3)$ 量级，因而换热系数很大；低蒸气压使其可在高温下少加压或无加压使用，广泛用于船舶核反应堆、聚光太阳能、储能等。常用冷却剂包括汞、钠、铅、钠钾共晶合金（NaK）、铅铋共晶。NaK 在室温下仍为液体，且最高可在 785 °C 下无需加压使用，但液态金属可能有毒、腐蚀、易燃，封装设计困难。

低 $"Pr"$ 时黏性影响限于极近壁区，热边界层远超出速度边界层（图 7.7），温度剖面受近壁慢速流体影响不大，因此管流 $"Nu"_D$ 主要依赖 $"Pe"_D = u_"av" D\/alpha$。Lubarsky 与 Kaufman 1956 年汇集了恒热流管内液态金属数据（图 7.8，14 组数据，$"Pr"$ 约 0.005–0.04），发现虽然大部分数据在 $"Nu"_D$–$"Pe"_D$ 图上相关性尚可，但部分数据散乱严重，原因包括测量小温差困难、高绝对温度下热损失大、金属不润湿管壁形成附加热阻、腐蚀或氧化层、纯度不够，以及低 $"Pe"_D$ 时流动并非完全湍流、浮力驱动自然对流等。剔除问题数据后，他们给出经验曲线

#eqn("7.52", $ "Nu"_D = 0.625 "Pe"_D^(0.4) quad ("Pe"_D > 200) $)

理论分析预期形式

#eqn("7.53", $ "Nu"_D = C_1 + C_2 "Pe"_D^n $)

Lyon 的早期理论曲线与数据不符；Seban 与 Shimazaki 对恒壁温给出简化湍流模型结果

#eqn("7.54", $ "Nu"_D = 5.0 + 0.025 "Pe"_D^(0.8) $)

1960 年代后续测量一致性更好、散差更小（图 7.9）。Skupinski 等给出

#eqn("7.55", $ "Nu"_D = 4.82 + 0.0185 "Pe"_D^(0.827) $)

物性可按进出口主体平均温度取值，且应充分发展（$L/D > 30$）。Pacio 等 2015 年综合评述指出式 (7.55) 预测最好，68% 的可接受数据在 ±20% 内；Taler 用现代湍流模型也得到类似结论。

#fig("7.7", [圆管充分发展湍流中的速度与温度剖面。])
#fig("7.8", [长管均匀热流加热液态金属的测量与预测努塞尔数历史比较。])
#fig("7.9", [多位研究者给出的均匀壁面热流液态金属数据（图例见原书）。])

#example("7.5", [铅铋共晶的壁温])[
  Johnson 等测得 16.6 mm 内径管中铅铋共晶以 1.75 m/s 流动、$q_w = 50.4 "kW/m"^2$、主体温度 441.5 K 时的换热系数。求壁温。

  *解*　该温度下 $alpha approx 6.5 times 10^(-6) "m"^2\/"s"$，故 $"Pe"_D = 4470$。由式 (7.55) 得 $"Nu"_D = 24.2$。$k = 10.9$，$h = 24.2(10.9)\/0.0166 = 15.9 times 10^3 "W/m"^2 "K"$。于是 $T_w = 441.5 + 50.4 times 10^3\/(15.9 times 10^3) = 444.7 "K"$。Johnson 等报告值 446.0 K（$h = 11.1 times 10^3$），温差只差 1.3 K，说明高热流实验中精确测小温差之难。
]

== 7.4　把传热面看作换热器

考虑流体在壁温恒为 $T_w$ 的管内流动。若已知 $h$ 与管长，求总传热量时，由于主体温度 $T_b$ 沿程变化，问题稍复杂；只需把该管段看作以 $h$ 为总传热系数、在 $T_w$ 与 $T_b$ 之间的换热器。若需把主体温度从 $T_(b,"in")$ 升到 $T_(b,"out")$，所需面积由式 (3.12)–(3.13) 给出：

#eqn("7.56", $ Q = (dot(m)c_p)_b (T_(b,"out") - T_(b,"in")) = h A ("LMTD"), quad A = (dot(m)c_p)_b (T_(b,"out") - T_(b,"in"))/h ln[(T_(b,"out") - T_w)/(T_(b,"in") - T_w)] / [(T_(b,"out") - T_w) - (T_(b,"in") - T_w)] $)

若出口温度未知，可用效能法。对任意截面写能量平衡 $d Q = h P(T_w - T_b) d x = dot(m) c_p d T_b$，积分得

#eqn("7.57", $ (T_(b,"out") - T_(b,"in"))/(T_w - T_(b,"in")) = 1 - exp(-(overline(h) P L)/(dot(m) c_p)) $)

此式对层流或湍流都成立；把 $T_(b,"out")$ 换成 $T_b(x)$、$L$ 换成 $x$、$h$ 换成 $0$ 到 $x$ 的平均值，即得主体温度沿程变化。当一侧热容率极大时，它相当于单流换热器；本情形恒温壁可看作热容率无穷大的流体。于是左端是换热器效能，右端用 $C_"min" = dot(m) c_p$、$U = h$、$P L = A$ 得 $"NTU" = h P L\/(dot(m) c_p)$，

#eqn("7.58", $ epsilon = 1 - exp(-"NTU") $)

与式 (3.22) 相同。用 $dot(m) = rho u_"av" A_c$ 和水力直径 $D_h equiv 4 A_c\/P$ 改写：

#eqn("7.59a", $ (T_(b,"out") - T_(b,"in"))/(T_w - T_(b,"in")) = 1 - exp(-(h P L)/(rho c_p u_"av" A_c)) $)
#eqn("7.59b", $ = 1 - exp(-(h/(rho c_p u_"av")) 4 L/D_h) $)

圆管 $D_h = D$。非圆管需用相应形状的 $h$，见下节。

#example("7.6", [入口充分发展空气的加热])[
  20 °C 空气在 1 cm 内径管中以 0.7 m/s 充分发展流动，进入壁温 60 °C 的管段。求下游 0.25 m 处主体温度。

  *解*　在 40 °C 取物性：$"Re"_D = 417$，层流。$ "Gz" = (421)(0.709)(0.01)\/0.25 = 11.8 $，由式 (7.29) 得 $"Nu"_D = 4.27$，$h = 11.5 "W/m"^2 "K"$。由式 (7.59b)：

  $ (T_b - 20)\/(60 - 20) = 1 - exp[-(11.5\/(1.13(1007)(0.7)))(4(0.25)\/0.01)] = 0.764 $

  故 $T_b = 50.6 °"C"$。
]

== 7.5　非圆管道的换热系数

水力直径

#eqn("7.60", $ D_h equiv (4 A_c)/P $)

其中 $A_c$ 为流通截面积，$P$ 为湿周（图 7.10）。它衡量单位壁周长对应的流通面积。湍流时，大多数对流热阻位于壁面底层，用 $D$ 换 $D_h$ 后可将圆管公式用于多种管道形状，误差约 ±20%。充分发展层流时热阻延伸到整个流道，$h$ 依赖截面形状细节，仅靠 $D_h$ 不能确定，但 $D_h$ 仍是整理层流努塞尔数的合适特征长度。常见情形：

#eqn("7.61a", $ "矩形管" (a times b): quad D_h = (4 a b)/(2 a + 2 b) = (2 a b)/(a + b) $)
#eqn("7.61b", $ "环形管" (D_i, D_o): quad D_h = D_o - D_i $)
#eqn("7.61c", $ "两平行板间距" b: quad D_h = 2 b $)

#fig("7.10", [非圆管道中的流动。])

*非圆管湍流。* 可在计算湍流换热系数和主体温度变化时直接用 $D_h$ 代替圆管直径：在 Re 中换为 $"Re"_(D_h)$，再由圆管公式求 $f$ 与 $"Nu"_(D_h)$。质量流量和主体速度必须按真实截面积计算，它通常不等于 $pi D_h^2\/4$。

#example("7.7", [矩形风管的散热])[
  处理过的冷空气以 $T_(b,"in") = 17 °"C"$、$u_"av" = 1 "m/s"$ 进入 0.3 m × 0.3 m 光滑薄镀锌钢方风管，未保温。一段 15 m 风管位于室外，周围干空气 37 °C，外部自然对流与辐射的换热系数为 $5 "W/m"^2 "K"$。求空气主体温度变化。

  *解*　由式 (7.61a) $D_h = a = 0.3 "m"$。入口 290 K 物性下 $"Re"_(D_h) = 19,011$，为湍流。由式 (7.42) $f = 0.02646$；由 Gnielinski 式 (7.41) 得 $"Nu"_(D_h) = 49.82$，$h = 4.371 "W/m"^2 "K"$。考虑风管外对流热阻，以内部面积为基准的总传热系数

  $ U = (1\/4.371 + 1\/5)^(-1) = 2.332 "W/m"^2 "K" $

  把式 (7.59b) 中 $h$ 换为 $U$、$T_w$ 换为 $T_infinity$：

  $ (T_(b,"out") - 17)\/(37 - 17) = 1 - exp[-(2.332\/(1.217(1)(1007)))(4(15)\/0.3)] = 0.3165 $

  得出口主体温度 $T_(b,"out") = 23.3 °"C"$。
]

非圆管用 $D_h$ 替代 $D$ 的误差一般 ±20%，常 ±10%。尖角截面（如锐角三角形）误差较大；专用“有效水力直径”公式可将精度提高到 5–10%。若只有部分周长被加热，$D_h$ 仍按整个湿周定义，但式 (7.59a) 中 $P$ 应为加热周长，式 (7.59b) 不适用于非均匀加热。环形管只有内管作加热元件时，$D_h$ 法预测外管 $h$ 通常 ±10% 内，但内表面 $h$ 对直径比和加热构型敏感。

*非圆管层流。* 层流入口与速度剖面发展与圆管相似，充分发展速度剖面一般呈抛物面。两平行板 $y = +- b\/2$ 时

#eqn("7.62", $ u/u_"av" = 3/2[1 - 4(y/b)^2] $)

与圆管式 (7.15) 类似。两平行板间温度剖面分析也给出常数努塞尔数：

#eqn("7.63", $ "Nu"_(D_h) = (h D_h)/k = cases(7.541 quad "两板定温", 8.235 quad "两板定热流", 5.385 quad "一板定热流、一板绝热") $)

更多情形见表 7.4，文献中还包括各种三角形、扇形、梯形、六边形乃至新月形截面。

#tab("7.4", [按式 (7.61) 水力直径定义的充分发展层流努塞尔数。], [
#table(columns: (1fr, auto, auto), stroke: 0.4pt + luma(185), inset: 4pt, align: (left + horizon, center + horizon, center + horizon),
  table.header([截面], [$T_w$ 固定], [$q_w$ 固定]),
  [圆形], [3.657], [4.364], [正方形], [2.976], [3.608], [矩形 $a = 2b$], [3.391], [4.123], [矩形 $a = 4b$], [4.439], [5.331], [矩形 $a = 8b$], [5.597], [6.490], [平行板], [7.541], [8.235])
])

小管道中 $h$ 可能很大，必须注意：若管壁导热热阻与管内对流热阻相当，沿周向温度和热流会有变化，显著影响层流 $"Nu"$。表 7.4 中矩形管恒热流值假设沿管周温度均匀，相当于铜管按每米管长的固定功率加热。

== 7.6　横掠圆柱的传热

*流动图案。* 图 7.11 显示 $"Re"_D = u_infinity D\/nu$ 从 5 以下增至近 $10^7$ 时圆柱绕流的发展。流动逐级失稳而愈发无序，却在很高 $"Re"_D$ 时重新恢复一定秩序。尾流中大多数形态伴随涡脱落频率 $f_v$，定义斯特劳哈尔数

#eqn("7.64", $ "Str" equiv (f_v D)/u_infinity = f n("Re"_D) $)

图 7.12 由约 550 个数据点给出该关系；在大部分 $"Re"_D$ 范围内 $"Str"$ 略大于 0.2，因此涡脱落频率几乎随流速线性增加。

#fig("7.11", [横掠圆柱的流体流动区域。])
#fig("7.12", [圆柱的斯特劳哈尔数–雷诺数关系（根据数据 [7.39] 确定）。])

#keybox[
  *实验 7.1*　微风时走到室外，找一棵树干笔直的大树或一根电话线杆。把手指弄湿，放在下游数倍直径、离中心线约一个半径处，估计涡脱落频率，用 $"Str" approx 0.21$ 估计 $u_infinity$，是否合理？　◆
]

*传热。* 涡脱落使取热过程大为复杂。Giedt 的局部测量数据（图 7.13）显示圆柱后方不断脉动的流动如何随 $"Re"_D$ 改变。第 6 章的边界层方法无法直接预测。Churchill 与 Bernstein 对全部可用数据范围给出

#eqn("7.65", $ "Nu"_D = 0.3 + (0.62 "Re"_D^(1\/2) "Pr"^(1\/3))/[1 + (0.4/"Pr")^(2\/3)]^(1/4) [1 + ("Re"_D\/282000)^(5\/8)]^(4\/5) $)

在 $40,000 < "Re"_D < 400,000$ 时该式低估大多数数据约 20%，但在其他 $"Re"_D$ 及 $"Pe"_D = "Re"_D "Pr" > 0.2$ 时表现良好。更高精度可分段：

#eqn("7.66", $ "Nu"_D = 0.3 + (0.62 "Re"_D^(1\/2) "Pr"^(1\/3))/[1 + (0.4/"Pr")^(2\/3)]^(1\/4) quad ("Re"_D < 4000) $)
#eqn("7.67", $ "Nu"_D = 1/[0.8237 - ln("Pe"^(1\/2))] quad ("Pe" <= 0.2) $)
#eqn("7.68", $ "Nu"_D = 0.3 + (0.62 "Re"_D^(1\/2) "Pr"^(1\/3))/[1 + (0.4/"Pr")^(2\/3)]^(1/4) [1 + ("Re"_D\/282000)^(1\/2)] quad (40,000 < "Re"_D < 400,000) $)

所有物性按膜温 $T_f = (T_w + T_infinity)\/2$ 取值。

#fig("7.13", [Giedt 对空气横掠圆柱时沿周向局部传热的测量。])
#fig("7.14", [Churchill 与 Bernstein 关联式与多国多位研究者数据的比较（数据来源见 [7.41]），包括空气、水和钠，恒 $q_w$ 与恒 $T_w$。])

#example("7.8", [热线风速仪])[
  直径 0.1 mm 的电阻丝垂直于空气流，在 20 °C 气流中保持 40 °C，并向气流散出 17.8 W/m。求空气流速。

  *解*　$h = 17.8\/[pi(0.0001)(40 - 20)] = 2833 "W/m"^2 "K"$，在 30 °C 下 $k = 0.0265$，故 $"Nu"_D = 10.69$。由图 7.14 知 $"Re"_D$ 约数百，可用式 (7.66) 反解：

  $ "Re"_D = {(("Nu"_D - 0.3)[1 + (0.4\/"Pr")^(2\/3)]^(1\/4))/(0.62 "Pr"^(1\/3))}^2 = 457 $

  $"Pr" = 0.712$，于是 $u_infinity = (nu\/D) "Re"_D = (1.602 times 10^-5\/10^-4)(457) = 73.2 "m/s"$。校准时精度还可提高，这就是热线风速仪的原理。
]

*横掠管束的传热。* 管束为平行圆柱的排列，流体可垂直、平行或以其他角度流过。常规水冷核反应堆中流动平行于燃料棒；多数壳管式换热器壳程则基本垂直于管束。图 7.15 给出两种基本排列：顺排与叉排。两种情形均可用幂律关联

#eqn("7.69", $ "Nu"_D = C "Re"_D^n "Pr"^(1\/3) $)

其中 $"Re"_D$ 以管间最小流通截面处的最大平均速度为准：

#eqn("7.70", $ u_"max" = u_infinity S_T/(S_T - D) = u_infinity/(1 - D\/S_T) $)

$"Nu"_D = h D\/k$，$"Re"_D = u_"max" D\/nu$。立陶宛科学院 Žukauskas 综述了大量数据，对很宽的 $"Pr"$、$"Re"_D$、$S_T\/D$、$S_L\/D$ 范围给出

#eqn("7.72", $ "Nu"_D = "Pr"^(0.36)("Pr"/"Pr"_w)^n f n("Re"_D), quad n = cases(0 quad "气体", 1\/4 quad "液体") $)

除 $"Pr"_w$ 按均匀壁温取值外，物性按局部主体温度取值。函数 $f n("Re"_D)$ 为：

$ 100 <= "Re"_D <= 10^3$：顺排 $f n = 0.52 "Re"_D^(0.5)$；叉排 $0.71 "Re"_D^(0.5)$。

$10^3 <= "Re"_D <= 2 times 10^5$：顺排 $f n = 0.27 "Re"_D^(0.63)$（$S_T\/S_L >= 0.7$；$S_T\/S_L < 0.7$ 时换热很差，工程上不采用，也不再给关联式）；叉排 $f n = 0.35(S_T\/S_L)^(0.2) "Re"_D^(0.6)$（$S_T\/S_L <= 2$），$S_T\/S_L > 2$ 时 $f n = 0.40 "Re"_D^(0.6)$。

$"Re"_D > 2 times 10^5$：顺排 $f n = 0.033 "Re"_D^(0.8)$；叉排 $f n = 0.031(S_T\/S_L)^(0.2) "Re"_D^(0.8)$（$"Pr" > 1$），$"Pr" = 0.7$ 时 $"Nu"_D = 0.027(S_T\/S_L)^(0.2) "Re"_D^(0.8)$。

上述关系适用于管束内部各排；前排迎流管排的 $h$ 较小，可用图 7.16 修正。流向与管轴不垂直时，可用图 7.17 的角度修正。对液态金属，Kalish 与 Dwyer 对等边三角形排列、均匀热流管束给出

#eqn("7.74", $ "Nu"_D = (4.60 + 0.193 "Pe"_D^(0.614)) sqrt((C(P - D))/(P) [ (sin phi + sin^2 phi)/(1 + sin^2 phi) ]) $)

其中 $"Pe"_D$ 按管间最窄流通截面平均速度计算，$C$ 为图 7.18 的常数，$P$ 为管距，角度在 30° 到 90° 之间。平行于燃料棒流动的数据与关联式见 El-Genk 与 Schriener 的综述；管束压降与设计可查 Hewitt 手册。

#fig("7.15", [管束中的顺排与叉排管列。])
#fig("7.16", [管束前排换热系数修正 [7.43]。])
#fig("7.17", [流动不严格垂直于换热管时的换热系数修正 [7.43]。])
#fig("7.18", [Kalish–Dwyer 公式 (7.74) 的几何修正系数。])

== 7.7　寻找并评估其他构型的关联式

即使是第 7.6 节中最经验的关系，也由深知理论框架的作者所构造。例如式 (7.66) 在 Pr 变小时趋于 Nu_D 与 Pe_D 的平方根成正比，这并非从数据图中偶然蹦出，而是作者为使经验式在低 Pr 极限与理论一致而设计的。理论考虑指导有限数据的关联。

遇到陌生对流情形时，首先查阅已有关系式：管束或棒束轴向流、球/立方体/圆锥等钝体绕流、电子器件散热器中的流动、强化通道中的流动等。可查《单相对流换热手册》、专题教材、传热期刊或《Advances in Heat Transfer》综述，也可用 Scopus、Web of Science、Compendex 等数据库检索近期论文或追溯数据来源；高校图书馆参考咨询员也是很好的起点，部件制造商有时也提供其产品使用范围内的简单关系式。

找到关联式后必须批判性思考：

– 我的情形是否落在该关联式所依据的无量纲参数范围内，还是需要外推？外推通常不安全。

– 关联式所代表的几何与我的几何有何差异？入口条件、管道弯曲或凸起、不匹配的纵横比、干扰流动的硬件等都可能是差异。

– 关联式的边界条件是否与我的一致？层流对边界条件尤其敏感，湍流相对不敏感。

– 数据在关联式周围的散差有多大？是否说明了不确定度（数据本身或预测实测的能力）？

– 关联式是否有理论基础？若只是有量纲数据的最小二乘拟合，可能只能用于插值。

– 该关联式来自单一实验室还是多个独立研究？基于数百个数据点还是少数几个？

– 物理变量范围是否足够宽？例如仅用空气测得的数据如何确定 Pr 依赖？即使有理论依据，也不应外推到差别很大的 Pr 范围（如从空气到液态金属或油），因为 Pr 与 Re 依赖关系会随范围改变。

– 我能看到数据点吗？要注意线性或对数坐标；对数坐标上的误差通常显得比实际小（比较图 8.3 与 8.10）。

– 我看的是原始文献还是二手报道？若是二手，信息是否足够质疑其结论？使用互联网时尤其重要。

– 关联式是否经作者署名、是否经同行专家批判性审查？

– 有哪些“干扰变量”可能使我的系统不同？表面粗糙度、流体纯度、润湿问题、强烈振动与压力脉动等。

#h2[习题]

#prob("7.1")[证明充分发展圆管层流中 $(-d p\/d x)R^2\/(4 mu)$ 是平均速度的两倍。令管质量流量等于 $(rho u_"av")("面积")$。]
#prob("7.2")[27 °C、1 atm 空气在 1 cm 内径管中充分发展，$u_"av" = 2 "m/s"$。按比例绘出：(a) $T_w$ 变为 68.4 °C 后；(b) $q_w$ 设为 378 W/m² 后，沿 $x$ 的 $T_w$、$q_w$、$T_b$，并标出 $x_(e t)$。]
#prob("7.3")[证明充分发展圆管层流 $C_f = 16\/"Re"_D$。]
#prob("7.4")[200 °C 空气以 4 m/s 垂直流过 3 cm 外径管，管壁 240 °C。(a) 求 $h$；(b) 若换成 200 °C 加压水，给出相同 $"Nu"_D$ 或相同 $"Re"_D$ 的速度是多少？[$u_infinity = 0.0156$ m/s 对应相同 $"Nu"_D$] (c) 用空气实验模拟水流会有问题吗？]
#prob("7.5")[把例 7.3 的 $h$ 与 Dittus–Boelter、Colburn、McAdams、Sieder–Tate 公式比较并评论。]
#prob("7.6")[10 °C 水在 3 cm 内径管中以 10 m/s 充分发展流动，壁温 70 °C。求 $h$ 与局部 $d T_b\/d x$；$epsilon\/D = 0.006$。]
#prob("7.7")[10 °C 水以 1 m/s 垂直流过 3 cm 外径、70 °C 圆柱，求 $h$。[6 kW/m²K]]
#prob("7.8")[对例 7.8 的热线风速仪，若输入功率恒为 17.8 W/m，绘出 $u_infinity$ 对 $T_"wire"$ 的关系（流速视为不可压缩，Ma < 0.3）。]
#prob("7.9")[20 °C 水以 2 m/s 流过 2 m 长、35 mm 外径管。60 °C 水在管内同速。比较垂直管流与管内充分发展流的 $h$。若为壁厚 1.4 mm 铜管，总传热系数多少？三个热阻中哪个最大？]
#prob("7.10")[热充分发展的 NaK 在 5 cm 内径管中以 $u_"av" = 8 "m/s"$ 流动，层流还是湍流？在 $T_b = 395 °"C"$、$T_w = 403 °"C"$ 处局部换热系数和热流密度多少？]
#prob("7.11")[水以 5 °C、0.86 m/s 进入光滑 7 cm 内径管，壁温由外部低压蒸汽凝结保持 73 °C。绘出 $T_b$ 随位置变化，直至 $(T_w - T_b)\/68 = 0.01$。忽略入口段但考虑物性变化。提示：用电子表格。]
#prob("7.12")[20 °C 空气以 4.3 m/s 流过大管束表面（2 cm 外径、100 °C 管，来流偏法向 15°，叉排 $S_L = 3.5$ cm、$S_T = 2.8$ cm）。求第一排及深入管束的 $h$。[$h_"deep" = 136$ W/m²K]]
#prob("7.13")[在 $5 + 3\/4(73-5) = 56 °C$ 取单一 $h$，把管当换热器重做题 7.11；何处管不再有效率？解释。]
#prob("7.14")[找一份传热期刊，任取一个传热关联式，按第 7.7 节标准评估其适用性。]
#prob("7.15")[24 °C 水以 0.8 m/s 在光滑 1.5 cm 内径、30 °C 管中流动，系统极洁净安静，保持层流；实验室空气压缩机一开，振动使流动突然变湍流。求湍流与层流 $h$ 之比。[$h_"turb" = 4430$ W/m²K]]
#prob("7.16")[实验室中 27 °C 空气以 2 m/s 与 18 m/s 流过 12 cm 宽、77 °C 的钝体，测得热流分别为 646 与 3590 W/m²。第二次用 17 °C 水以 0.4 m/s，$q_w = 131,000$ W/m²。试由这些有限数据建立 $"Nu"_L = C "Re"^a "Pr"^b$，估计 $C$、$a$、$b$（可在双对数坐标上交叉作图）。]
#prob("7.17")[1.38 MPa 空气以 12 m/s 流过 11 cm 内径管，某处主体温度 40 °C、壁温 268 °C。若 $epsilon\/D = 0.002$，求 $h$。[$h = 397$ W/m²K]]
#prob("7.18")[当 $"Re"_D$ 很大时，横掠圆柱加热器的 $h$ 如何随直径变化？]
#prob("7.19")[20 °C 空气以平均 0.8 m/s 进入 0.8 cm 内径、40 °C 管。绘出 $T_b(x)$ 直至 39 °C。全题物性取 30 °C，但最后报告局部 $h$ 误差，体会常物性假设误差。]
#prob("7.20")[把管流 $"Re"_D$ 写成质量流率 $dot(m)$ 的表达式，说明为何对可压缩管流特别有用。等温气体流动中压力下降时 $"Re"_D$ 如何变化？]
#prob("7.21")[394 °C NaK 以 0.57 m/s 垂直流过 1.82 m 长、0.036 m 外径管，壁温 404 °C。求 $h$ 与管散热量。[25.3 kW]]
#prob("7.22")[验证题 3.22 给出的 $h$。]
#prob("7.23")[比较例 7.3 的 $h$ 与用式 (7.37) 雷诺–科尔本类比所得值，相差百分之几？]
#prob("7.24")[自制换热器：0.5 m 见方铜板上焊有 20 根 1.5 cm 内径铜管，上面 10 根均匀平行排列，下面 10 根均匀排列但方向与上管垂直 90°。甲醇以 0.48 m/s 从 73 °C 流过上管，水以 0.91 m/s、7 °C 流过下管。混合后甲醇出口温度多少？设计得好吗？[$T_"meth,out" approx 65 °"C"$]]
#prob("7.25")[用连续性方程证明圆管中 $partial u\/partial x = 0$ 意味着径向速度 $v = 0$，反之亦然。提示：查柱坐标散度算子。]
#prob("7.26")[报告图 7.14 中数据的最大散差百分数；散差最大区域的流动发生了什么？]
#prob("7.27")[27 °C 水以 2.2 m/s 流过 0.04 m 内径薄壁铜管，227 °C 空气以 7.6 m/s 横掠。求管壁温度。[$T_"pipe" = 28 °"C"$]]
#prob("7.28")[新涂漆的 0.02 m 直径铝棒从 150 °C 干燥炉取出，在 23 °C、3 m/s 横流空气中冷却。冷到可搬运的 40 °C 需多久？[10.4 min]]
#prob("7.29")[20 °C 空气以多大速度 $u_infinity$ 横掠 6 mm 直径、60 °C 管时，外覆 12 mm 直径、$k = 0.08$ 的保温层才开始有益？[5 cm/s]（原书另讨论保温最有害的速度）]
#prob("7.30")[37 °C 水以 3 m/s 横掠 6 cm 外径、97 °C 管；第二种构型中 37 °C 水以平均 3 m/s 流过 6 cm 外径、97 °C 的叉排管束，$S_T\/S_L = 2$。比较两种情形的 $h$。]
#prob("7.31")[很旧的空气冷却器设计用于冷却 64 °C 空气：空气以 $u_"av" = 30 "m/s"$ 在 1 m 长、8 cm 内径光滑高导热管内充分发展；制冷剂为已禁用的 Freon 12，以 $u_"av" = 0.5 "m/s"$ 反向流过沿大管外侧均匀布置的 8 根 1 cm 内径光滑管，入口 −15 °C，几乎全程充分发展。假设小管与大管焊接触良好、忽略管壁导热热阻，求出口空气温度，评价该换热器并提出更好设计。]
#prob("7.32")[由图 7.13 Giedt 数据计算空气横掠圆柱 $"Re"_D = 140,000$ 时的 $"Nu"_D$，与相应关联式及图 7.14 比较。]
#prob("7.33")[25 mph 风吹过 0.25 in.（6.35 mm）电话线，发出的嗡鸣音高是什么？提示：许多成年男子能舒服地唱出这个音。]
#prob("7.34")[厚 0.2 m 的大块镍铬合金 V 中钻有两个平行 1 cm 内径孔，中心距 8 cm。一孔通 −13 °C 液态 CO₂（1.2 m/s），另一孔通 47 °C 甲醇（1.9 m/s）。考虑中间镍铬合金，求传热率，CO₂ 会被甲醇显著加热吗？提示：回忆表 5.4。]
#prob("7.35")[考虑题 4.37 情形，但不知 $h$，改为已知 27 °C 空气以 10 m/s 横向流过圆杆，重新求解。[温度约低 11 °C]]
#prob("7.36")[未知液体以 20 m/s 横掠 40 cm 外径管，测得 $h = 8000$ W/m²K，可确信 $"Re"_D$ 很大。若 $D = 53$ cm，$h$ 多少？若 $u_infinity = 28$ m/s，$h$ 多少？提示：做题 7.18。[11.2 kW/m²K]]
#prob("7.37")[100 °C 水以 4 m/s 流过 6 cm 内径薄壁管，外包 2 cm 厚 85% 氧化镁保温层，外部 $h = 6$、环境 20 °C。求：(a) 以内部面积为基准的 $U$；(b) 每米散热量 $Q$；(c) 保温层两侧温度。强制对流热阻多重要？[$Q = 47.3$ W/m]]
#prob("7.38")[向 20 °C 混合罐的水中加入甘油，混合物经 4 m 长、0.04 m 内径管在 3 m 恒水头下排出。绘排出流量（m³/h）对甘油百分比的变化（表 A.3）。提示：包括离开管口射流的动能头。]
#prob("7.39")[对题 7.38 的排出管，绘 $h$ 随甘油百分比变化，假设温差很小。]
#prob("7.40")[不假设 $"Bi"$ 很大，重做题 5.40。]
#prob("7.41")[24 °C 水进入 0.5 cm 内径、30 °C 壁的管。若 $u_"av" = 0.27$ m/s，忽略入口行为绘 $T_b$ 随距入口距离变化，但在图上标出入口区。]
#prob("7.42")[为边长 $a$ 方管层流速度分布与摩擦系数设计数值方法：$N times N$ 网格，对 $N=2,3,4$ 手工解差分方程。提示：先证明速度满足 $partial^2 u\/partial x^2 + partial^2 u\/partial y^2 = 1$（$u = 0$ 于方管边界，定义 $x = x\/a$、$y = y\/a$、$u = u\/[(a^2\/mu)(d p\/d z)]$），再证明 $f = (-2\/(rho u_"av" a))(mu integral integral u d x d y)$，双重积分可写成 $sum_(i,j=1)^N u_(i,j)\/N^2$。]
#prob("7.43")[15 °C、1 m/s 冷空气进入未保温薄镀锌钢水平风管，30 m 管段位于 30 °C 湿空气中。外壁若达到或低于露点 20 °C 会结露，不希望如此。(a) 方形截面 0.3 m × 0.3 m、静止空气外部 $h = 5$ W/m²K，是否结露？(b) 改为四根平行水平圆管，各直径 0.17 m，竖直排列中心距 0.5 m，外包 6 cm 厚玻璃纤维保温（$k_i = 0.04$），入口空气温度与速度相同；若 15 m/s 风垂直吹向管排平面，求出口空气主体温度。]
#prob("7.44")[X 射线单色器（只反射宽谱中的单一波长）中 99% 以上能量被吸收，产生高热流。考虑 10 mm 长、3 mm × 3 mm 截面硅块，在 6 mm² 细长椭圆区吸收 12.5 W/mm²（总 75 W）。拟在硅块中心钻 10 mm 长、1 mm 直径圆通道通液氮（LN₂，入口 80 K、1.6 MPa，$T_"sat" = 111.5$ K），入口为同径长直通道。(a) 质量流率在什么范围内 LN₂ 主体温升小于 1.5 K？(b) 在最小流率下估计通道最高壁温；先假设硅导热足够好使 75 W 均匀分布到通道表面，通道内会沸腾吗？讨论入口段与变物性影响。]
#prob("7.45")[恒温热线风速仪可测湍流脉动速度：长 1.25 mm、直径 4 µm 的铂丝焊在两根大针之间，电桥快速调节加热电压 $V_w$ 使电阻/温度恒定，电功率 $V_w^2\/R_w$ 被流动对流带走。分析散热以证明 $V_w^2 = (T_"wire" - T_"flow")(A + B u^(1/2))$（King 定律），其中 $u$ 为垂直于丝的瞬时流速，假设 2–100 m/s、等温气体，$A$、$B$ 由物性、尺寸、电阻决定，通常实验标定。]
#prob("7.46")[20 °C 橄榄油以 0.3 kg/s 泵入螺旋盘管。盘管由 1 cm 内径、1 mm 壁厚铜管制成，10 圈、直径 50 cm，总管长 17 m，浸在 50 °C 搅拌水浴中，外部 $h = 3000$ W/m²K。(a) 求出口主体温度；(b) 工程师建议加翅片提高出口温度，是否明智？解释。]
#prob("7.47")[薄膜制造工艺：将乳液喷到聚合物膜表面并升温固化。设计让连续涂层膜通过 0.5 m 长风道，膜从右侧 20 °C 进入，60 °C 热空气从左侧进入；膜面须达 40 °C 固化但不得超过 55 °C。膜宽 70 mm、厚 150 µm、速度 40 mm/s，涂层物性与膜相同。风道宽同膜，膜上下各高 10 mm（总高 20 mm），壁绝热、亮铝表面（$epsilon approx 0.15$）。膜物性 $k=0.2$、$c_p=1300$、$rho=1380$，$epsilon approx 0.9$。(a) 若空气主体速度 0.5 m/s，计算空气与膜的热容率，据此定性画出空气与膜主体温度沿风道的分布；(b) 比较膜速与空气主体流速，是否可作合理简化以估计膜–空气换热系数？(c) 按膜厚定义 $"Bi"$ 是多少？说明什么？(d) 计算膜的出口温度；(e) 空气速度提高到 4 m/s 对性能有何影响？估计出口膜温。]
#prob("7.48")[(a) 证明圆管雷诺数可写成 $"Re"_D = 4 dot(m)\/(pi mu D)$；(b) 证明该式不适用于非圆管，具体说明 $"Re"_(D_h) != 4 dot(m)\/(pi mu D_h)$。]
#prob("7.49")[查看图 7.14、8.3、8.6、9.7、9.13，各选偏离相应关联式最大的数据点，按比例量出点与曲线距离，报告关联式与该点的偏差百分数。]
#prob("7.50")[空气以 2 m/s、57 °C 在 10 mm 内径管中充分发展流动，某处壁温降至 27 °C。(a) 壁温下降后 200 mm 处主体温度多少？(b) 绘出 200 mm 管长上换热系数，并同图画出同速度同温度下 200 mm 平板的 $h$。[$T_b = 44.3 °"C"$]]
#prob("7.51")[考虑题 2.49（图 2.24）的水冷环形电阻器：长 1 m，耗散 9.4 kW，水从内管以 47 °C、0.39 kg/s 进入，流经内管后反向流过外环隙。(a) 求离开外环隙的水主体温度。[52.8 °C] (b) 若未做题 2.49 请先做，比较电阻器与两股水流之间的热阻 $R_i$、$R_o$。(c) 用热阻建立内外主体温度沿 $x$ 变化的微分方程及局部电阻器温度方程，并求 $T_(b,o) - T_(b,i)$ 随 $x$ 的方程。(d) 定性画出两流道主体温度及电阻器温度分布，讨论电阻器与主体温差及各流体温升大小；电阻器温度沿程变化大吗？(e) 老板建议把管内表面粗糙化到等效砂粒 500 µm，会显著降低电阻器温度吗？(f) 若出口水压为 1 bar，会沸腾吗？提示：见题 2.48。(g) 解 (c) 方程求 $T_(b,i)(x)$ 与 $T_r(x)$，以 $"NTU"_o equiv 1\/(dot(m)c_p R_o)$、$"NTU"_i equiv 1\/(dot(m)c_p R_i)$ 表示，并评估 $T_r$ 沿程恒定的近似。]

#refs-head()

#refs((
  "7.1", [F. M. White. *Viscous Fluid Flow*. McGraw-Hill, New York, 1974],
  "7.2", [S. S. Mehendale, A. M. Jacobi, and R. K. Shah. Fluid flow and heat transfer at micro- and meso-scales with application to heat exchanger design. *Appl. Mech. Revs.*, 53(7):175–193, 2000. doi: 10.1115/1.3097347],
  "7.3", [W. M. Kays, M. E. Crawford, and B. Weigand. *Convective Heat and Mass Transfer*. McGraw-Hill, New York, 4th ed., 2005],
  "7.4", [R. K. Shah and M. S. Bhatti. Laminar convective heat transfer in ducts. In *Handbook of Single-Phase Convective Heat Transfer*, Chapter 3. Wiley-Interscience, New York, 1987],
  "7.5", [R. K. Shah and A. L. London. *Laminar Flow Forced Convection in Ducts*. Academic Press, New York, 1978. doi: 10.1016/C2013-0-06152-X],
  "7.6", [L. Graetz. Über die wärmeleitungfähigkeit von flüssigkeiten. *Ann. Phys.*, 261(7):337–357, 1885. doi: 10.1002/andp.18852610702],
  "7.7", [S. R. Sellars, M. Tribus, and J. S. Klein. Heat transfer to laminar flow in a round tube or a flat plate—the Graetz problem extended. *Trans. ASME*, 78(2):441–448, February 1956. doi: 10.1115/1.4013701],
  "7.8", [H. D. Baehr and K. Stephan. *Heat and Mass Transfer*. Springer-Verlag, Berlin, 1998],
  "7.9", [M. S. Bhatti and R. K. Shah. Turbulent and transition flow convective heat transfer in ducts. In *Handbook of Single-Phase Convective Heat Transfer*, Chapter 4. Wiley-Interscience, New York, 1987],
  "7.10", [F. Kreith. *Principles of Heat Transfer*. Intext Press, New York, 3rd ed., 1973],
  "7.11", [A. P. Colburn. A method of correlating forced convection heat transfer data and a comparison with fluid friction. *Trans. Amer. Inst. Chem. Engrs.*, 29:174–206, 1933. doi: 10.1016/0017-9310(64)90125-5],
  "7.12", [E. C. Koo. Mechanisms of isothermal and non-isothermal flow of fluids in pipes. Sc.D. thesis, MIT, Cambridge, 1932],
  "7.13", [L. M. K. Boelter, V. H. Cherry, H. A. Johnson, and R. C. Martinelli. *Heat Transfer Notes*. McGraw-Hill, New York, 1965],
  "7.14", [W. H. McAdams. *Heat Transmission*. McGraw-Hill, New York, 1933],
  "7.15", [E. N. Sieder and G. E. Tate. Heat transfer and pressure drop of liquids in tubes. *Ind. Eng. Chem.*, 28(12):1429–1435, December 1936. doi: 10.1021/ie50324a027],
  "7.16", [V. Gnielinski. New equations for heat and mass transfer in turbulent pipe and channel flow. *Int. Chemical Engineering*, 16:359–368, 1976. doi: 10.1007/BF02559682],
  "7.17", [B. S. Petukhov. Heat transfer and friction in turbulent pipe flow with variable physical properties. In *Advances in Heat Transfer*, Vol. 6, pp. 504–564. Academic Press, New York, 1970. doi: 10.1016/S0065-2717(08)70153-9],
  "7.18", [G. K. Filonenko. Hydraulic resistance in pipes. *Teploenergetika*, 1(4):40–44, 1954],
  "7.19", [J. McGovern. Friction factor diagrams for pipe flow. Technical note, Dublin Institute of Technology, October 2011],
  "7.20", [L. F. Moody. Friction factors for pipe flow. *Trans. ASME*, 66(8):671–684, November 1944. doi: 10.1115/1.4018140],
  "7.21", [D. M. McEligot. Convective heat transfer in internal gas flows with temperature-dependent properties. In *Advances in Transport Processes*, Vol. IV, pp. 113–200. Wiley, New York, 1986],
  "7.22", [M. F. Taylor. Prediction of friction and heat-transfer coefficients with large variations in fluid properties. Technical Memorandum X-2145, NASA, Washington, D.C., December 1970],
  "7.23", [S. E. Haaland. Simple and explicit formulas for the friction factor in turbulent pipe flow. *J. Fluids Engr.*, 105(1):89–90, March 1983. doi: 10.1115/1.3240948],
  "7.24", [T. S. Ravigururajan and A. E. Bergles. Development and verification of general correlations for pressure drop and heat transfer in single-phase turbulent flow in enhanced tubes. *Exptl. Thermal Fluid Sci.*, 13:55–70, July 1996. doi: 10.1016/0894-1777(96)00014-3],
  "7.25", [R. L. Webb. Enhancement of single-phase heat transfer. In *Handbook of Single-Phase Convective Heat Transfer*, Chapter 17. Wiley-Interscience, New York, 1987],
  "7.26", [C. Amy et al. Pumping liquid metal at high temperatures up to 1,673 kelvin. *Nature*, 550:199–203, October 2017. doi: 10.1038/nature24054],
  "7.27", [C. Amy et al. Thermal energy grid storage using multi-junction photovoltaics. *Energy Environ. Sci.*, 12:334–343, 2019. doi: 10.1039/C8EE02341G],
  "7.28", [B. Lubarsky and S. J. Kaufman. Review of experimental investigations of liquid-metal heat transfer. Report NACA-TR-1270, NACA Lewis Flight Propulsion Lab., Cleveland, OH, January 1956],
  "7.29", [R. N. Lyon, editor. *Liquid Metals Handbook*. A.E.C. and Dept. of the Navy, Washington, D.C., 1952],
  "7.30", [R. A. Seban and T. T. Shimazaki. Heat transfer to a fluid flowing turbulently in a smooth pipe with walls at a constant temperature. *Trans. ASME*, 73(6):803–907, August 1951. doi: 10.1115/1.4016437],
  "7.31", [E. Skupinski, J. Tortel, and L. Vautrey. Determination des coefficients de convection d'un alliage sodium-potassium dans un tube circulaire. *Int. J. Heat Mass Transfer*, 8(6):937–951, June 1965. doi: 10.1016/0017-9310(65)90077-3],
  "7.32", [V. I. Subbotin, A. K. Papovyants, P. L. Kirillov, and N. N. Ivanovskii. A study of heat transfer to molten sodium in tubes. *Soviet J. Atomic Energy*, 13(4):991–994, June 1963. doi: 10.1007/BF01480861],
  "7.33", [H. A. Johnson, J. P. Hartnett, and W. J. Clabaugh. Heat transfer to molten lead-bismuth eutectic in turbulent pipe flow. *Trans. ASME*, 75(6):1191–1198, August 1953. doi: 10.1115/1.4015579],
  "7.34", [V. I. Subbotin et al. Heat transfer to liquid metals in round tubes. *J. Engineering Physics*, 6(4):19–27, 1963],
  "7.35", [J. Pacio, L. Marocco, and T. Wetzel. Review of data and correlations for turbulent forced convective heat transfer of liquid metals in pipes. *Heat Mass Transfer*, 51:153–164, 2015. doi: 10.1007/s00231-014-1392-3],
  "7.36", [D. Taler. Semi-empirical heat transfer correlations for turbulent tube flow of liquid metals. *Int. J. Numerical Methods for Heat & Fluid Flow*, 28(1):151–172, 2018. doi: 10.1108/HFF-09-2017-0367],
  "7.37", [S.-L. Lee. Liquid metal heat transfer in turbulent pipe flow with uniform wall heat flux. *Int. J. Heat Mass Transfer*, 26(3):349–356, March 1983. doi: 10.1016/0017-9310(83)90039-X],
  "7.38", [Nuclear Energy Agency. Handbook on lead-bismuth eutectic alloy and lead properties, materials compatibility, thermal-hydraulics and technologies. NEA No. 7268, OECD, Paris, August 2015],
  "7.39", [J. H. Lienhard. Synopsis of lift, drag, and vortex frequency data for rigid circular cylinders. Bulletin 300, Wash. State Univ., Pullman, WA, 1966],
  "7.40", [W. H. Giedt. Investigation of variation of point unit-heat-transfer coefficient around a cylinder normal to an air stream. *Trans. ASME*, 71(4):375–381, May 1949. doi: 10.1115/1.4017081],
  "7.41", [S. W. Churchill and M. Bernstein. A correlating equation for forced convection from gases and liquids to a circular cylinder in crossflow. *J. Heat Transfer*, 99(2):300–306, May 1977. doi: 10.1115/1.3450685],
  "7.42", [S. Nakai and T. Okazaki. Heat transfer from a horizontal circular wire at small Reynolds and Grashof numbers—1 pure convection. *Int. J. Heat Mass Transfer*, 18(3):387–396, March 1975. doi: 10.1016/0017-9310(75)90028-9],
  "7.43", [A. Žukauskas. Heat transfer from tubes in crossflow. In *Advances in Heat Transfer*, Vol. 8, pp. 93–160. Academic Press, New York, 1972. doi: 10.1016/S0065-2717(08)70038-8],
  "7.44", [A. Žukauskas. Heat transfer from tubes in crossflow. In *Advances in Heat Transfer*, Vol. 18, pp. 87–159. Academic Press, New York, 1987. doi: 10.1016/S0065-2717(08)70118-7],
  "7.45", [S. Kalish and O. E. Dwyer. Heat transfer to NaK flowing through unbaffled rod bundles. *Int. J. Heat Mass Transfer*, 10(11):1533–1558, November 1967. doi: 10.1016/0017-9310(67)90006-3],
  "7.46", [M. S. El-Genk and T. M. Schriener. A review of experimental data and heat transfer correlations for parallel flow of alkali liquid metals and lead-bismuth eutectic in bundles. *Nucl. Eng. Des.*, 317:199–219, June 2017. doi: 10.1016/j.nucengdes.2017.03.028],
  "7.47", [G. F. Hewitt, editor. *Heat Exchanger Design Handbook 2008*. Begell House, New York, 2008],
  "7.48", [S. Kakaç, R. K. Shah, and W. Aung, editors. *Handbook of Single-Phase Convective Heat Transfer*. Wiley-Interscience, New York, 1987],
  "7.49", [R. L. Webb and N.-H. Kim. *Principles of Enhanced Heat Transfer*. Taylor & Francis, New York, 2nd ed., 2005],
))
