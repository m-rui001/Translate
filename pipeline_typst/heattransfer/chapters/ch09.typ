#import "../template.typ": *
#import "../figures.typ": *

#ch[第 9 章　沸腾与其他相变构型中的传热]

#quote-block[
  为了一锅强力的灾祸，像地狱的浓汤般沸腾冒泡……再用狒狒的血把它冷却，这符咒便坚固灵验。\
  #align(right)[——威廉·莎士比亚《麦克白》]
]

俗话说“盯着水壶水不开”——水壶里的水要热到沸腾往往要等很久，因为起初自然对流加热得相当慢；一旦开始沸腾，余下的升温过程就极快。沸腾之所以重要，是因为它能把热量极高效地从加热器送入液体。加热器可以是一块投入水桶的红热马蹄铁，也可以是让冷却剂流过其中的核反应堆堆芯。我们的目标是掌握沸腾过程，以处理利用沸腾冷却的系统。先考虑池沸腾——静止加热器向静止液体传热时发生的沸腾。

== 9.1　Nukiyama 实验与池沸腾曲线

*池沸腾 $q$–$Delta T$ 关系中的滞后。* 1934 年，Shiro Nukiyama [9.1] 做了图 9.1 的实验。他在一根既是电阻加热器又是电阻温度计的水平细丝上煮沸饱和水；事先标定镍铬丝电阻随温度的变化，于是能从测得的电流与电压同时得到热流密度和丝温。他发现，增大输入功率时热流急剧上升而丝温上升相对较小；当热流达到某个很高值时，丝突然熔化。随后他改用铂丝重试：这次达到同样的极限热流后丝变得几乎白热而不熔化。减小白热丝的电功率，温度连续下降（图 9.1），直到热流远低于第一次温度跃升处的值，温度才突然跌回原来的 $q$–$Delta T$ 曲线。Nukiyama 猜测，若能把 $Delta T$ 作为独立控制变量，滞后就不会发生，并猜想两者之间会由一条连接线相连。1937 年 Drew 与 Mueller [9.2] 在管外沸腾有机液体，通过控制管内高压蒸汽压力改变壁温，使 $Delta T$ 成为自变量，得到少量散点，似乎证实了 Nukiyama 的猜想。这类测量本身极难准确，多年来少量数据被解释为沸腾曲线连续。

#fig("9.1", [Nukiyama 的沸腾滞后环。])
#fig("9.2", [未指定加热面的典型沸腾曲线与沸腾区域。])

图 9.2 是饱和水在 1 atm、某特定水平平加热面上的完整沸腾曲线，横坐标为独立变量 $Delta T$；图中各区域故意画成不连接，原因后述。

*池沸腾的形态。*

*自然对流。* 未与自身蒸汽接触的水并不在所谓正常沸点 $T_"sat"$ 沸腾，而是继续升温直到气泡开始形成；在普通机加工金属表面上，表面高出 $T_"sat"$ 数度才开始沸腾。气泡起始点以下，热量由第 8 章的自然对流方法带走。

*核态沸腾。* 核态沸腾包含气泡起始与 Nukiyama 第一转变点之间的两个不同区域：

1. 孤立气泡区：气泡从孤立核化点上升，如图 9.1；随 $q$ 与 $Delta T$ 增大，越来越多核化点被激活（图 9.3a）。

2. 汽柱与汽块区：活性核化点极多时，气泡开始合并，蒸汽以另一种路径逸出——表面生成的蒸汽立即并入射流，再汇入上方大汽泡或“汽块”（图 9.3b）。

#fig("9.3", [图 9.2 中四种沸腾区域的典型照片：(a) 孤立气泡区——水；(b) 汽柱与汽块区两视图；(c) 丙酮在 3.2 mm 管上转变沸腾的两个视图；(d) 丙酮在 0.645 mm 细丝上常重力膜态沸腾。])

*峰值热流 $q_"max"$。* 工程上希望设备运行在汽柱汽块区上端：温差低而热流很大，换热系数极大。但对 $q$ 为独立变量的系统（如核反应堆），在 $q_"max"$ 附近运行很危险；一旦 $q$ 超过核态沸腾上限，就会发生图 9.1 所示的突然破坏性温升。这一转变有多种名称：烧毁点、峰值热流、沸腾危机（俄文术语）、DNB（偏离核态沸腾）与 CHF（临界热流，多用于流动沸腾）。我们称之为峰值热流，记作 $q_"max"$。

*转变沸腾区。* 达到 $q_"max"$ 后热流反而随 $Delta T$ 下降，看似奇怪，但此区蒸汽逸出过程越来越差。随 $Delta T$ 增大，热表面被蒸汽完全覆盖，$q$ 达到最小热流 $q_"min"$（图 9.3c 为刚好超过峰值热流的转变沸腾）。

*膜态沸腾。* 稳定汽膜建立后，$q$ 又随 $Delta T$ 增大。膜态沸腾的取热机制和规则气泡脱离与膜状凝结有很多共同点，但换热系数低得多，因为热量须穿过汽膜而不是液膜（图 9.3d）。

#keybox[
  *实验 9.1*　把一锅冷水放上炉子加热，观察以下阶段：最初似乎没动静，随后锅底出现许多小而静止的气泡——这是溶解在水中的空气析出；接着锅开始发出较高音调的嗡嗡声，第一批蒸汽泡在热面上生成，上升遇到上方冷水时突然凝结，这种空化溃灭伴随反复的轻微“叮”声；随着主体水温升高，嗡鸣逐渐减弱，锅底出现若干羽毛状模糊点，那是一串串上升极快的小气泡，它们在距加热面一定高度处完全凝结；最后嗡鸣让位于全面的翻滚沸腾（气泡到达液面并释放蒸汽）；完全翻滚沸腾的主体水已饱和，属于孤立气泡过程。家用炉子供热不够快，无法使水进入汽柱汽块区。　◆
]

#keybox[
  *实验 9.2*　用玻璃烧杯重做实验 9.1，在烧杯后放一片毛玻璃或纸巾，再后面放每秒闪 6–10 次的频闪灯，可观察从最初鸣响到翻滚沸腾的气泡柱演化，也可在沸腾前通过光的折射看到自然对流。背光与毛玻璃法线约成 15° 时效果最佳。　◆
]

== 9.2　核态沸腾

*沸腾起始。* 图 9.4 是放大画出的金属表面。大多数金属表面加工会留下微小沟槽和小凹坑；表面被液体润湿时，表面张力阻止液体进入这些孔洞，于是液体填入容器后孔内残留小气泡或汽囊。这些汽囊就是气泡核化的位置。

#fig("9.4", [典型金属表面的放大示意。])
#fig("9.5", [汽泡同时满足力学与热学平衡的条件；$p$–$v$ 图比例已夸大。])

考虑图 9.5 的理想化问题：纯饱和蒸汽的球形气泡与无限过热液体平衡。热平衡要求整个液体均匀处于 $T_"sup"$；力学平衡要求泡内饱和蒸汽压略高于环境压力，因为表面张力附加压力，且该内压必须等于 $T_"sup"$ 下的饱和压力。平衡气泡半径为

#eqn("9.1", $ R_b = (2 sigma)/(p_"sat"(T_"sup") - p_"ambient") $)

图 9.5 的 $p$–$v$ 图中用黑点标出平衡的两个状态：泡外液体在其环境压力沸点以上过热度为 $T_"sup" - T_"sat"$；泡内蒸汽因表面张力维持略高压力，处于饱和。

*表面张力。* 水与蒸汽接触时的表面张力由下式精确给出：

#eqn("9.2a", $ sigma_"water" = 235.8 (1 - T_"sat"/T_c)^(1.256) [1 - 0.625(1 - T_"sat"/T_c)] quad "mN/m" $)

其中 $T_"sat"$ 与临界温度 $T_c = 647.096 "K"$ 均用 K，$sigma$ 单位为 mN/m。表 9.1 列出其他纯物质的表面张力。多数表达式是温度小幅范围内的线性拟合；式 (9.2b) 是简单且相当精确、广泛使用的半经验式：

#eqn("9.2b", $ sigma = sigma_0 (1 - T_"sat"/T_c)^(11\/9) $)

表 9.1 底部还给出 CO₂、丙烷与一些制冷剂的类似关联。由式 (9.1) 描述的平衡气泡是不稳定的：半径小于平衡值时表面张力 ${p_"sat" - p_"ambient"}$ 过度平衡，泡内蒸汽凝结、气泡溃灭；半径稍大时界面液体蒸发、气泡开始生长。因此随壁温升高，$p_"sat"(T_"sup") - p_"ambient"$ 增大，平衡半径 $R_b$ 减小，越来越小的汽囊变得不稳定，触发气泡生长。可近似用式 (9.1) 估计变为活性核化点的汽囊半径；更精确的估计用 Hsu 气泡起始理论 [9.9] 或近期文献。

#tab("9.1", [各种物质的表面张力（Jasper [9.4] 汇集及其他来源）。], [
#table(columns: (1fr, auto, auto, auto), stroke: 0.35pt + luma(185), inset: 3pt, align: (left + horizon, center + horizon, center + horizon, center + horizon),
  table.header([物质], [温度范围/温度 (°C)], [$sigma$ (mN/m)], [线性式 $sigma = a - b T$]),
  [丙酮], [25–50], [26.26], [a=26.26, b=0.112], [氨], [−70/−60/−50/−40], [42.39/40.25/37.91/35.38], [—],
  [苯胺], [15–90], [44.83], [a=44.83, b=0.1085], [苯], [10/30/50/70], [30.21/27.56/24.96/22.40], [—],
  [正丁醇], [10–100], [27.18], [a=27.18, b=0.08983], [四氯化碳], [15–105], [29.49], [a=29.49, b=0.1224],
  [环己醇], [20–100], [35.33], [a=35.33, b=0.0966], [乙醇], [10–100], [24.05], [a=24.05, b=0.0832],
  [乙二醇], [20–140], [50.21], [a=50.21, b=0.089], [氢], [−258/−255/−253], [2.80/2.29/1.95], [—],
  [异丙醇], [10–100], [22.90], [a=22.90, b=0.0789], [汞], [5–200], [490.6], [a=490.6, b=0.2049],
  [甲烷], [90/100/115], [18.877/16.328/12.371], [—], [甲醇], [10–60], [24.00], [a=24.00, b=0.0773],
  [萘], [100–200], [42.84], [a=42.84, b=0.1107], [烟碱], [−40–90], [41.07], [a=41.07, b=0.1112],
  [氮], [−195–−183], [26.42], [a=26.42, b=0.2265], [辛烷], [10–120], [23.52], [a=23.52, b=0.09509],
  [氧], [−202–−184], [−33.72], [a=−33.72, b=−0.2561], [戊烷], [10–30], [18.25], [a=18.25, b=0.11021],
  [甲苯], [10–100], [30.90], [a=30.90, b=0.1189], [水], [10–100], [75.83], [a=75.83, b=0.1477],
  [二氧化碳], [−56–31], [75.00], [$sigma_0$, $T_c=304.26$, $n=1.25$], [CFC-12 (R12)], [−148–112], [56.52], [$T_c=385.01$, $n=1.27$],
  [HCFC-22 (R22)], [−158–96], [61.23], [$T_c=369.32$, $n=1.23$], [HFC-134a], [−30–101], [59.69], [$T_c=374.18$, $n=1.266$],
  [丙烷 (R290)], [−173–96], [53.13], [$T_c=369.85$, $n=1.242$])
])

#example("9.1", [活性核化点尺寸])[
  估计 1 atm 下水在壁面过热度 8 K 与 16 K 时的活性核化点尺寸。

  *解*　$p_"sat"$ 在 108 °C 为 $1.340 times 10^5 "N/m"^2$，116 °C 为 $1.769 times 10^5$；由式 (9.2a) $sigma = 57.36$ 与 $55.77 "mN/m"$。由式 (9.1) 得 $R_b approx 0.0035 "mm"$（108 °C）或 $0.0016 "mm"$（116 °C）。活性核化点直径大致几微米，正落在市售金属表面粗糙度范围内。
]

*孤立气泡区。* 第二次世界大战后，孤立气泡区内强化传热的机理曾有激烈争论。气泡像小泵，把壁面被加热的液体换成冷液体（图 9.6）。活性核化点数显然强烈影响 $q$。Yamagata 1955 年由实验得

#eqn("9.3", $ q prop Delta T^a n^b $)

其中 $Delta T equiv T_w - T_"sat"$，$n$ 为活性核化点面密度；$a approx 1.2$、$b approx 1\/3$。式中的 $n$ 是工程上的“讨厌变量”，随系统而变且难以求值。正常 $n$ 随 $Delta T$ 增大；若所有点位尺寸相同则同时激活，$q$ 成为 $Delta T$ 的不连续函数；实际尺寸分布使 $n$（从而 $q$）强烈依赖于 $Delta T$。对一大类工厂加工表面，$n$ 约随 $Delta T^(5 "或" 6)$，故 $q$ 约随 $Delta T^3$。Dhir 综述了多种关联式。

Rohsenow 1952 年提出最早、最耐久的核态沸腾关联式：

#eqn("9.4", $ (c_p(T_w - T_"sat"))/(h_"fg" "Pr"^s) = C_"sf" [(q/(mu h_"fg") sqrt(sigma/(g(rho_f - rho_g))))]^(0.33) $)

其中除特别说明外，物性均取饱和液体 $T_"sat"$ 下的值。$C_"sf"$ 是典型表面条件的经验修正，$s$ 为 Prandtl 数指数，见表 9.2；更广泛的汇编见 Pioro 1999。Yamagata 式仅适用于第一区，Rohsenow 式两区均适用，但纯经验，精度不高：典型热流误差 100%、$Delta T$ 误差约 25%（图 9.7）。不过工程上更多是已知 $Delta T$ 求 $q$ 的反问题——好在核态沸腾中常不需求 $q$，更重要的问题是避免超过 $q_"max"$；由于 $q prop Delta T^3$，$q$ 的大误差对应 $Delta T$ 小得多。预测 $q(Delta T)$ 的主要障碍是讨厌变量 $n$。

#fig("9.6", [沸腾中气泡作用带走的夹热：饱和液体中气泡生长、离开并卷吸冷液体；过冷液体中气泡上部凝结形成冷却壁面的短路。])
#fig("9.7", [Rohsenow 关联式用于 0.61 mm 直径铂丝上水沸腾数据的示例。])

#tab("9.2", [式 (9.4) 的表面修正系数 $C_"sf"$ 与指数 $s$ [9.13]。], [
#table(columns: (1fr, auto, auto), stroke: 0.35pt + luma(185), inset: 3pt, align: (left + horizon, center + horizon, center + horizon),
  table.header([表面–流体], [$C_"sf"$], [$s$]),
  [水–镍], [0.006], [1.0], [水–铂], [0.013], [1.0], [水–铜], [0.013], [1.0], [水–黄铜], [0.006], [1.0],
  [CCl₄–铜], [0.013], [1.7], [苯–铬], [0.010], [1.7], [正戊烷–铬], [0.015], [1.7], [乙醇–铬], [0.0027], [1.7],
  [异丙醇–铜], [0.0025], [1.7], [35% K₂CO₃–铜], [0.0054], [1.7], [50% K₂CO₃–铜], [0.0027], [1.7], [正丁醇–铜], [0.0030], [1.7])
])

#example("9.2", [由图 9.2 反求 $C_"sf"$])[
  由图 9.2 在 $q = 800 "kW/m"^2$、$Delta T = 22 "K"$ 处，查 100 °C 水物性：$c_p = 4.22$、$"Pr" = 1.75$、$rho_f - rho_g = 958$、$sigma = 0.0589$、$h_"fg" = 2257$、$mu = 0.000282$，$s = 1.0$。由式 (9.4) 算得系数 $q\/(Delta T^3 C_"sf"^3) = 3.10 times 10^-7$，于是

$ C_"sf" = [3.10 times 10^-7 (22)^3/800]^(1/3) = 0.016 $

与表中铂表面水的值相当。
]

== 9.3　峰值池沸腾热流

*转变沸腾区与泰勒不稳定性。* 高 $q$ 转变沸腾时，加热器周围充满蒸汽，蒸汽要上浮却没有清晰逸出通道；汽柱汽块区带汽的汽柱在此区失稳，大汽块上浮后液体落下短暂接触表面，又形成新汽块（图 9.3c）。低热流转变沸腾几乎与膜态沸腾难以区分，但两者共同概念是：加热器几乎完全被汽膜覆盖，且都是“液体在蒸汽之上”的不稳定构型。例如倒置蜂蜜罐、冷水管下方凝结水：重流体蜂蜜/水在一个波节点下坠，轻流体上升，这就是泰勒不稳定性；膜态沸腾中则是轻气体上升入重液体。泰勒最先预测该过程，最快增长的波长称为泰勒波长 $lambda_d$：

#eqn("9.5", $ lambda_d = f n[sigma, g(rho_f - rho_g)] $)

量纲分析给出 $lambda_d sqrt(g(rho_f - rho_g)\/sigma) = "常数"$。Bellman 与 Pennington 对一维波、Sernas 对二维波解析给出

#eqn("9.6a", $ lambda_d sqrt(g(rho_f - rho_g)/sigma) = 2 pi/sqrt(3) quad ("一维波"), quad 2 pi/sqrt(6) quad ("二维波") $)

#eqn("9.6b", $ lambda_"min" sqrt(g(rho_f - rho_g)/sigma) = 2 pi quad ("一维波") $)

#fig("9.8", [常见的两种泰勒不稳定性：倒置蜂蜜罐中的蜂蜜表面；小冷水管下侧凝结水的界面。])

射流在交错方格上排列（图 9.9），基本网格间距为二维波长 $lambda_(d 2) = sqrt(2) lambda_(d 1)$，故基本模块间距为 $lambda_(d 1)$。1 atm 水取例 9.2 物性得 $lambda_(d 1) = 2.72 "cm"$。

#fig("9.9", [无限水平加热面上气泡呈列的蒸汽射流：a. 气泡上升的平面视图；b. 其下波形。])
#fig("9.10", [旗帜因亥姆霍兹不稳定性而飘动。])

*蒸汽射流的亥姆霍兹不稳定性。* 旗帜在风中之所以不断拍打，是因低速区压力较高、高速区压力较低；射流壁同理，但表面张力会平衡流动诱导压力，故射流速度须达极限值 $u_g$ 才失稳。Lamb 给出射流速度 $u_g$ 与扰动波长 $lambda_H$ 的关系：

#eqn("9.8", $ u_g = sqrt((2 pi sigma)/(rho_g lambda_H)) $)

#fig("9.11", [蒸汽射流的亥姆霍兹不稳定性。])

#example("9.3", [竖直管内蒸汽使下降液膜失稳])[
  1 atm 饱和水沿 10 cm 内径竖直管内壁缓缓流下，蒸汽在中心快速上升；管壁有轴向波长 4 cm 的周向波纹。忽略径向曲率与液膜有限厚度，估计使液膜失稳的蒸汽速度。

  *解*　忽略液速，由式 (9.8) $u_g = sqrt(2 pi(0.0589)\/[0.598(0.04)]) = 3.93 "m/s"$。超过此速度液面会起白浪并被向上吹回。
]

#example("9.4", [倒置容器中汞的临界宽度])[
  长窄矩形容器盛 300 K 汞后突然倒置。毛细力能托住汞而不使其溃落的最小宽度是多少？

  *解*　当间距达到式 (9.6b) 的波长时发生泰勒溃落：$lambda_"min" = 2 pi sqrt(sigma\/[g(rho_f - rho_g)]) = 2 pi sqrt(0.485\/[9.8(13530)]) = 0.012 "m" = 1.2 "cm"$。因此最小宽度约为 1.2 cm。
]

*$q_"max"$ 的预测。* 饱和液体时，热流必须由射流带走的潜热平衡：

#eqn("9.9", $ q_"max" = rho_g h_"fg" u_g (A_j/A_h) $)

其中 $A_j$ 是射流截面积，$A_h$ 是供给每个射流的加热面积。预测 $q_"max"$ 归结为确定触发亥姆霍兹失稳的扰动波长 $lambda_H$（决定 $u_g$）和面积比 $A_j\/A_h$。

*无限水平平板上的 $q_"max"$。* Zuber 1958 年博士论文估计射流半径为 $lambda_(d 1)\/4$，于是

#eqn("9.10", $ A_j/A_h = [pi(lambda_(d 1)/4)^2]/(lambda_(d 1))^2 = pi/16 $)

Lienhard 与 Dhir 猜 $lambda_H = lambda_(d 1)$，代入式 (9.9)：

#eqn("9.11", $ q_"max" = 0.149 rho_g^(1\/2) h_"fg" [g(rho_f - rho_g) sigma]^(1\/4) $)

其适用条件：水平平板；不能有侧向补流（有限加热器需有侧壁）；表面充分润湿（高接触角）；加热器须足够大以容纳几个波长。She 与 Dhir 2021 年用圆柱侧壁下加热器重新研究，表明小尺寸会提高 $q_"max"$，部分润湿表面会提高 $q_"max"$，无侧壁小加热器的诱导对流也会提高 $q_"max"$。图 9.12 将式 (9.11) 与四组来源、八种流体、1–17.5 倍地球重力的方板数据比较：宽度或直径大于约 $3 lambda_(d 1)$ 时预测很准；更小时整数值射流落在板上，面积可大于或小于每射流 $16\/pi$；$q_"max"$ 随尺寸减小先低于式 (9.11)，随后因单根汽柱服务越来越小的面积而升高。

#fig("9.12", [无限水平加热器 $q_"max"$ 预测与四种流体、8 位研究者、重力 1–17.5 g 数据的比较（见 [9.19]）。])
#fig("9.13", [若干加热器上的峰值池沸腾热流；加热器尺寸低于 $lambda_(d 1)$ 时 $q_"max"$ 增大。])

Bonilla 1941 年最早提出 CHF 是上升蒸汽使液膜溃入汽柱的不稳定性，类似蒸馏塔液泛；Kutateladze 也认识到烧毁与塔液泛类似；Borishansky 用量纲分析得到同一形式并得 $C = 0.131$。Zuber 读俄国文献后分析液泛：塔内蒸汽上升、液体下降，过载时流动亥姆霍兹失稳、液体无法下降而“液泛”。他的分析给出 $C = pi\/24 = 0.1309$，与俄国值相同但比式 (9.11) 低 14%（俄国值基于有问题的数据，Zuber 为迎合俄国结果调整了假设）。于是定义 Zuber–Kutateladze 方程：

#eqn("9.12", $ q_"maxZ" equiv 0.131 rho_g^(1\/2) h_"fg" [g(rho_f - rho_g) sigma]^(1\/4) $)

它不能直接用于实际有限物体。

#example("9.5", [预测图 9.2 的 $q_"max"$])[
  对 100 °C 水在无限平板：

  $ q_"max" = 0.149(0.597)^(1\/2)(2,257,000)[9.8(958.2 - 0.6)(0.0589)]^(1\/4) = 1.260 times 10^6 "W/m"^2 $

  图 9.2 给出约 $1.16 times 10^6$，仅低 8%。
]

#example("9.6", [1 atm 汞的 $q_"max"$])[
  汞正常沸点 355 °C：$h_"fg" = 294,900$、$rho_f = 12,740$、$rho_g = 4.0$、$sigma approx 0.418$，代入式 (9.11) 得 $q_"max" = 1.328 "MW/m"^2$，与水接近——密度和表面张力的增大被低得多的潜热抵消。
]

*其他池沸腾构型的峰值热流。* 有限构型需引入特征长度 $L$，量纲分析得两个 $pi$ 组：

#eqn("9.13", $ Pi_1 = q_"max"/[(pi/24)rho_g^(1\/2) h_"fg" (sigma g(rho_f - rho_g))^(1\/4)] = q_"max"/q_"maxZ" $)
#eqn("9.14", $ Pi_2 = L sqrt(g(rho_f - rho_g)/sigma) = 2 pi L/(sqrt(3) lambda_(d 1)) equiv L' $)

预测与关联取形式 $q_"max"\/q_"maxZ" = f n(L')$，其中 $L'$ 可用无量纲半径 $R'$、直径 $D'$ 或高度 $H'$ 表示；表 9.3 列出常用结果，精度约 ±15–20%。适用条件：主体饱和、无极端或人工表面织构、无强制对流。当 $L' < 0.15$ 时邦德数 $"Bo" = L'^2 < 0.02$，过程完全由表面张力主导，泰勒–亥姆霍兹波机制不再起作用；随 $L'$ 减小，$q_"max"$ 与 $q_"min"$ 消失，沸腾曲线变为单调；Bakhru 与 Lienhard 表明足够细的丝上核化后立即被蒸汽包裹，从自然对流直接进入膜态沸腾，无核态沸腾。

#tab("9.3", [池沸腾峰值热流预测。], [
#table(columns: (auto, auto, auto, auto, auto, auto), stroke: 0.35pt + luma(185), inset: 2.6pt, align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  table.header([情形], [$q_"max"\/q_"maxZ"$], [$L'$ 依据], [$L'$ 范围], [来源], [式号]),
  [1. 无限平板], [1.14], [加热器宽或直径], [$L' >= 30$], [[9.20]], [(9.16)],
  [2. 小平板†], [$1.14 (lambda_(d 1)^2 N_j\/A_"heater")$], [宽或直径], [$10 < L' < 20$], [[9.20]], [(9.17)],
  [3. 水平圆柱], [$0.89 + 2.27 e^(-3.44 sqrt(R'))$], [半径 $R$], [$R' >= 0.15$], [[9.27]], [(9.18)],
  [4. 大水平圆柱], [0.90], [半径 $R$], [$R' >= 1.2$], [[9.21]], [(9.19)],
  [5. 小水平圆柱], [$0.94\/(R')^(1\/4)$], [半径 $R$], [$0.15 <= R' <= 1.2$], [[9.21]], [(9.20)],
  [6. 大球], [0.84], [半径 $R$], [$R' >= 4.26$], [[9.28]], [(9.21)],
  [7. 小球], [$1.734\/(R')^(1\/2)$], [半径 $R$], [$0.15 <= R' <= 4.26$], [[9.28]], [(9.22)],
  [8. 竖直小窄带], [$1.18\/(H')^(1\/4)$], [侧边高度 $H$], [$0.15 <= H' <= 2.96$], [[9.21]], [(9.23)],
  [9. 一侧绝热], [$1.4\/(H')^(1\/4)$], [侧边高度 $H$], [$0.15 <= H' <= 5.86$], [[9.21]], [(9.24)],
  [10. 任意大有限体], [$approx 0.90$], [特征长度 $L$], [一般不可指定；$L' > 4$], [[9.21]], [(9.25)],
  [11. 任意截面细长圆柱], [$1.4\/(P')^(1\/4)$], [横向周长 $P$], [$0.15 <= P' <= 5.86$], [[9.21]], [(9.26)],
  [12. 小钝体], ["常数"\/$(L')^(1\/2)$], [特征长度 $L$], [一般不可指定；$L' < 4$], [[9.21]], [(9.27)]),
#text(size: 8pt)[注：$N_j$ 为加热器上汽射流数，可按 $lambda_(d 1)$ 与尺寸估计或实验观察。]
])

#example("9.7", [淬火时的最大取热率])[
  一形状大致为球形、表面积 $400 "cm"^2$、体积 $600 "cm"^3$ 的金属体在 1 atm 饱和水中淬火。最大取热率多少？

  *解*　冷却沿沸腾曲线经过膜态沸腾、$q_"min"$、转变沸腾、$q_"max"$、核态沸腾，最后自然对流结束。最快热流 $Q = q_"max" A$，对大体按表 9.3 式 (9.25)：$q_"max" = 0.9 q_"maxZ"$，于是

  $ Q = 0.9(0.131)(0.597)^(1\/2)(2,257,000)[9.8(0.0589)(958)]^(1\/4) times 400 times 10^-4 = 39,900 "W" = 39.9 "kW" $

  检查 $L' = (V\/A) sqrt(g(rho_f - rho_g)\/sigma) = (0.0006\/0.04) sqrt(9.8(958)\/0.0589) = 6.0 > 4$，确实可视为大体。
]

== 9.4　膜态沸腾

膜态沸腾与膜状凝结惊人相似。1950 年 Bromley [9.29] 几乎直接套用水平圆柱膜状凝结式 (8.67)：他把液–汽界面边界条件从凝结时 $(partial u\/partial y)|_delta = 0$ 改为介于 $(partial u\/partial y)|_delta = 0$ 与 $u(delta) = 0$ 之间（因为外部液体不易被带动），并把 $k$、$nu$ 换为蒸汽物性，常数从 0.729 变为 0.512，最后与数据比较取中间常数 0.62。于是

#eqn("9.28", $ "Nu"_D = 0.62 [((rho_f - rho_g) g h'_"fg" D^3)/(nu_g k_g(T_w - T_"sat"))]^(1\/4) $)

蒸汽物性按 $T_"sat" + Delta T\/2$、液体物性按 $T_"sat"$ 取值。潜热修正形式类似膜状凝结但常数不同：

#eqn("9.29", $ h'_"fg" = h_"fg" [1 + (0.968 - 0.163\/"Pr"_g) "Ja"_g] quad ("Pr"_g >= 0.6) $)

其中 $"Ja"_g = c_(p g)(T_w - T_"sat")\/h_"fg"$。20 年后 Dhir 与 Lienhard 对球得到

#eqn("9.30", $ "Nu"_D = 0.67 [((rho_f - rho_g) g h'_"fg" D^3)/(nu_g k_g(T_w - T_"sat"))]^(1\/4) $)

上述都只计入汽膜导热。水在远超 $q_"min"$ 的膜态沸腾中加热器可呈暗樱桃红至白热，辐射巨大。简单地把辐射换热系数 $h_"rad" = epsilon sigma(T_w^4 - T_"sat"^4)\/(T_w - T_"sat")$ 加到沸腾项并不正确，因为辐射增强会增厚汽膜、降低 $h_"boiling"$。Bromley 对圆柱建议

#eqn("9.31", $ h_"total" = h_"boiling" + 3/4 h_"rad" quad (h_"rad" < h_"boiling") $)

更精确修正如 Pitschmann–Grigull 很复杂，加热器低于 300 °C 时辐射通常不重要。

膜态沸腾与膜状凝结类比在竖直面上存在问题：液–汽界面在距前缘不远即亥姆霍兹失稳；Leonard 等发现用 $lambda_(d 1)\/sqrt(3)$ 代替式 (9.28) 中的 $D$ 可很好预测竖直板。小弯曲物体上蒸汽膜远厚于凝结液膜，曲率修正不可忽略；Westwater 与 Breen 对圆柱给出

#eqn("9.32", $ "Nu"_D = [(0.715 + 0.263\/R')(R')^(1\/4)] "Nu"_(D,"Bromley") quad (R' < 1.86) $)

否则直接用 Bromley 式。

== 9.5　最小热流

Zuber 也预测了最小热流 $q_"min"$：当膜态沸腾中 $T_w - T_"sat"$ 降低，蒸汽产生率最终不足以维持泰勒波。其平水平加热器结果含任意常数：

#eqn("9.34", $ q_"("min,"Berenson") = 0.09 rho_g h_"fg" [sigma g(rho_f - rho_g)\/(rho_f + rho_g)^2]^(1\/4) $)

Lienhard 与 Wong 对水平细丝给出

#eqn("9.35", $ q_"min" = 0.515 [18/(R'^2(2 R'^2 + 1))]^(1\/4) q_"("min,"Berenson") $)

问题在于高于最小热流时液体与壁面仍会局部接触，使沸腾曲线高于膜态沸腾曲线，实际最小值可能更高，故上述常数为实际下限。

#example("9.8", [检验图 9.2 的 $q_"min"$])[
  对平板，用式 (9.34) 及例 9.5 物性：

  $ q_"min" = 0.09(0.597)(2,257,000)[9.8(0.0589)(958)\/(959)^2]^(1/4) = 19.0 "kW/m"^2 $

  图 9.2 读得 $20.0 "kW/m"^2$，在图的精度内一致。
]

== 9.6　转变沸腾

池沸腾转变区比核态或膜态沸腾研究得少，因为热流随温度下降时本质不稳定，只有在壁温能完全固定时才能维持。已有研究表明它对加热器表面状态尤其润湿性极敏感。Berenson 1960 年首次系统准确测量转变沸腾（图 9.14，上组不同表面状态、下组不同粗糙度）。上组说明表面状态变化对转变沸腾和膜态沸腾起始影响很大：氧化急剧改变接触角，使液体接触表面时更易润湿；转变沸腾比其他机制更易受接触角变化影响。下组说明粗糙度对核态沸腾影响极强（因为增大了活性核化点数 $n$），而对膜态沸腾无影响（液体不接触加热器）；两者之所以影响低热流膜态沸腾的起点，是因为它们会在低热流下引发液–固接触而使膜提前破坏。Witte 与 Lienhard 给出考虑润湿接触角的实际沸腾曲线（图 9.15），区分出核态–转变区和膜态–转变区，它们常由突跳连接，升降温方向不同会造成滞后。Ramilison 与 Lienhard 给出膜态转变区关联式；Ghiaasiaan 综述了近期工作。

#fig("9.14", [Berenson [9.35] 研究表面状态对铜板沸腾曲线影响的典型数据。])
#fig("9.15", [转变沸腾区。])

== 9.7　其他系统影响

*池沸腾表面效应。* Ramilison 等对大型平板用均方根粗糙度 $r$（µm）与后退接触角 $beta$（度）关联：

#eqn("9.36", $ q_"max"/q_"maxZ" = 1.042(1 - beta\/180)^(3.0) r^(0.125) quad (2 <= r <= 12 quad "µm", 0 <= beta <= 40 "°") $)

该式使 Berenson 数据收缩到 ±6% 以内；粗糙度与润湿性使偏离流体力学理论预测可达 40%。Liaw 与 Dhir 表明增大接触角会降低竖直壁上的 $q_"max"$，但良好润湿表面仍在流体力学理论范围内。近期很多工作关注微制造“结构化表面”（复杂微织构），可在较低温差下获得更高热流并保持高 $q_"max"$，尤以利用多孔子层向受热区泵入额外液体的结构最有前景。Reed 与 Dhir 及 Shoji 与 Mori 指出，虽然潜力大，但数据常混入小尺寸流体力学效应，未必分离出织构、接触角与尺寸的独立影响；无侧壁小加热器实验还受诱导对流影响：侧向诱导对流通常降低大平板 $q_"max"$、提高很小加热器 $q_"max"$。仍需研究诱导流动与 $lambda_(d 1)$ 以下尺寸对常见表面 $q_"max"$ 的影响。

*过冷。* 静止池不会长期低于饱和温度；但升温前或小流量强制对流持续用冷液替换热液时，主体过冷的影响值得研究。图 9.16 显示 $T_"bulk" < T_"sat"$ 时沸腾曲线移动：层流自然对流中 $q$ 约按 $(T_w - T_"bulk")^(5\/4)$ 增大；核态沸腾中过冷对 $q$ 影响较小；$q_"max"$ 与 $q_"min"$ 随过冷度 $Delta T_"sub" = T_"sat" - T_"bulk"$ 线性增大且增幅显著；膜态沸腾热流增强较强，尤其低热流；转变沸腾受 $Delta T_"sub"$ 影响资料不足。

#fig("9.16", [过冷度对沸腾曲线的影响。])

*重力。* 旋转或加速系统中的沸腾需考虑超重力影响；航天器上重力降低对沸腾影响显著。$q_"max"$、$q_"min"$ 与膜态沸腾式中 $g$ 显式出现：有限物体中 $q_"max"$、$q_"min"$ 直接随 $g^(1\/4)$ 增大，且通过 $L'$ 还有额外影响；但当 $R'$ 低于约 0.15 时流体力学转变退化消失。虽然重力对核态沸腾气泡脱离很关键，数据表明核态沸腾传热率对重力依赖很弱，可能仅为 $g^(1\/8)$（Rohsenow 经验式中的 $g^(1\/2)$ 是其弱点，不能外用于非地球重力）。核态沸腾起始则受重力排开低 $Delta T$ 自然对流区的影响。

*强制对流。* 叠加流动通常改善各沸腾区的传热，尤其显著提高 $q_"max"$。

#fig("9.17", [外表面上的强制对流沸腾。])

核态流动沸腾（净产汽仍较小）时，Bergles 与 Rohsenow 建议

#eqn("9.37", $ q = q_"FC" sqrt(1 + [q_B/q_"FC" (1 - q_i/q_B)]^2) $)

其中 $q_"FC"$ 是单相强制对流热流（第 6、7 章方法）；$q_B$ 是按式 (9.4) 的池沸腾热流；$q_i$ 是在流动沸腾开始时的 $(T_w - T_"sat")$ 于池沸腾曲线上对应的热流。开始沸腾的温差可由强制对流线 $q = h_"FC"(T_w - T_b)$ 与下式相交估计：

#eqn("9.38", $ (T_w - T_"sat")_"onset" = [8 sigma T_"sat" q/(rho_g h_"fg" k_f)]^(1\/2) $)

式 (9.37) 对多数沸腾构型给出一阶近似，但限于过冷流或产汽不很大的情形。

*浸没物体横向流动的峰值热流。* 外流会显著强化 $q_"max"$。量纲分析：

#eqn("9.39", $ q_"max"/(rho_g h_"fg" u_infinity) = f n("We"_D, rho_f/rho_g) $)

其中韦伯数 $"We"_L = rho_g u_infinity^2 L\/sigma = ("惯性力"\/L)\/("表面力"\/L)$。Kheyrandish 与 Lienhard 对横掠圆柱给出较复杂式；Sharan 与 Lienhard 对冲击加热圆盘的圆柱液体射流给出

#eqn("9.40", $ q_"max"/(rho_g h_"fg" u_"jet") = (0.21 + 0.0017 rho_f/rho_g)(d_"jet"/D)^(1\/3) (1000 rho_g\/(rho_f "We"_D))^A $)

其中令 $r = rho_f\/rho_g$，$A = 0.486 + 0.06052 ln r - 0.0378 (ln r)^2 + 0.00362 (ln r)^3$，在全部数据范围 ±20% 内拟合。

强制流动膜态沸腾：Bromley 等表明横掠圆柱时，在 $u_infinity^2\/(g D) >= 4$ 下

#eqn("9.42", $ q = "常数" [(k_g rho_g h'_"fg" Delta T u_infinity\/D)]^(1\/2) $)

数据定常数为 2.70；Witte 对球得同一关系，建议常数 2.98。结合强制对流与过冷可获得极高冷却速率。

== 9.8　管内强制对流沸腾

*传热与温差的关系。* 管内流动沸腾形态繁多，比池沸腾更复杂。Collier 与 Thome 的专著《对流沸腾与凝结》有全面讨论。图 9.18 为均匀壁热流、可忽略体积力的竖直管中两相流发展示意：蒸汽份额（干度）$x$ 稳步增加直到壁面“蒸干”，随后壁温迅速上升；壁热流很高时可能在蒸干前烧毁。图 9.19 显示各流型在热流与管长上的分布：足够高热流可在任一位置烧毁。过冷核态沸腾区（B）与低干度饱和区（C）可用式 (9.37) 预测；随后的弹状流与环状流（D、E、F）中传热机制显著变化：核化逐渐受抑，汽化主要发生在管壁液膜的自由表面——称为对流沸腾。

#fig("9.18", [均匀壁热流竖直管内两相流的发展（未按比例）。])
#fig("9.19", [热流对两相流行为的影响。])

多数流动沸腾模型区分核态沸腾控制与对流沸腾：在充分发展核态沸腾（C 后段），换热系数基本不受质量流率与干度影响，局部条件类似池沸腾；对流沸腾时汽化远离壁面，液相对流主导壁面传热（环状区 E、F 中液膜从壁面取热，在液–汽界面汽化）。低热流或高流量时壁面核化受抑，对流沸腾也可能主导，汽化主要发生在管芯携带的气泡上；此时换热系数基本与热流无关，但强烈依赖质量流率和干度。Chen 早期模型用核态沸腾与对流沸腾换热系数的加权和，权重依赖局部流动条件；水数据精度约 ±30%，但其他流体不太好。Steiner 与 Taborek 显著改进了 Chen 的机理预测。

*量纲分析关联。* 因液、汽速度可不同，用表观质量流率 $G$：

#eqn("9.43", $ G equiv dot(m)/A_"pipe" quad ("kg/m"^2 "s") $)

定义“全液”雷诺数 $"Re"_"lo" = G D\/mu_f$，用它和液体物性由 Gnielinski 式计算全液换热系数 $h_"lo"$。竖直管饱和流动沸腾换热系数为

#eqn("9.45", $ h_"fb" = f n(h_"lo", G, x, h_"fg", q_w, rho_f, rho_g) $)

八个变量、四个量纲，得四个无量纲组：

#eqn("9.46", $ h_"fb"/h_"lo" = f n(x, q_w\/(G h_"fg"), rho_g/rho_f) $)

事实上可更简：由压力梯度论证，干度与密度比可合并为对流数

#eqn("9.47", $ "Co" equiv ((1 - x)/x)^(0.8) (rho_g/rho_f)^(0.5) $)

另一个组为沸腾数

#eqn("9.48", $ "Bo"_i equiv q_w/(G h_"fg") $)

故

#eqn("9.49", $ h_"fb"/h_"lo" = f n("Bo"_i, "Co") $)

当 "Co" 大（低干度），核态沸腾主导：$h_"fb"\/h_"lo"$ 随 "Bo" 增大且几乎与 "Co" 无关；"Co" 较小时（高干度），"Bo" 影响减弱，$h_"fb"\/h_"lo"$ 随 "Co" 减小而增大。Schrock–Grossman、Shah、Gungor–Winterton 提出过此形式关联。Kandlikar 进一步发展，计算下列两式并取较大值：

#eqn("9.50a", $ (h_"fb"/h_"lo")_("nbd") = (1 - x)^(0.8)[0.6683 "Co"_"fo"^(-0.2) + 1058 "Bo"_i^(0.7) F] $)
#eqn("9.50b", $ (h_"fb"/h_"lo")_("cbd") = (1 - x)^(0.8)[1.136 "Co"_"fo"^(-0.9) + 667.2 "Bo"_i^(0.7) F] $)

"nbd" 表示核态沸腾主导，"cbd" 表示对流沸腾主导；$F$ 是流体相关参数（表 9.4）， $f_o$ 描述管方向：竖直管 $f_o = 1$。表 9.4 数值适用于商用铜管；不锈钢管 Kandlikar 建议所有流体取 $F = 1$。式 (9.50) 适用于饱和沸腾区（C–F），$0 < x <= 0.8$；过冷情形见习题 9.21。

#tab("9.4", [Kandlikar 关联式中铜管的流体参数 $F$。], [
#table(columns: (1fr, auto, 1fr, auto), stroke: 0.35pt + luma(185), inset: 3pt, align: (left + horizon, center + horizon, left + horizon, center + horizon),
  table.header([流体], [$F$], [流体], [$F$]),
  [水], [1.0], [R-124], [1.90], [丙烷], [2.15], [R-125], [1.10], [R-12], [1.50], [R-134a], [1.63], [R-22], [2.20], [R-152a], [1.10], [R-32], [1.20], [R-410a], [1.72])
])

#example("9.9", [竖直管中饱和水流动沸腾壁温])[
  0.6 kg/s、$T_b = 207 °C$ 饱和水在直径 5 cm 竖直管中以 $q_w = 184,000 "W/m"^2$ 加热，求干度 $x = 20%$ 处的壁温。

  *解*　先算 $G = dot(m)\/A_"pipe" = 0.6\/0.001964 = 305.6 "kg/m"^2 "s"$，$"Re"_"lo" = G D\/mu_f = 1.178 times 10^5$。由式 (7.42)、(7.41) 得 $f = 0.01736$，$"Nu"_D = 236.3$，$h_"lo" = (0.6590\/0.05)(236.3) = 3115 "W/m"^2 "K"$。水 $F = 1$，竖直管 $f_o = 1$。计算

  $ "Co" = ((1 - 0.2)\/0.2)^(0.8)(9.014\/856.5)^(0.5) = 0.3110, quad "Bo"_i = 184,000\/[305.6(1,913,000)] = 3.147 times 10^-4 $

  代入式 (9.50) 得 $(h_"fb")_"nbd" = 11,950$、$(h_"fb")_"cbd" = 14,620 "W/m"^2 "K"$，取后者。于是

  $ T_w = 207 + (184,000)/(14,620) = 220 °"C" $

  Kandlikar 关联式对水平均偏差水 16%、制冷剂 19%。
]

*水平管内的两相流动与传热。* 前述竖直管讨论在水平管中会改变（图 9.20）：尤其低干度时液体沿管底流、蒸汽沿管顶流。冷凝或绝热两相流也可观察到类似流型。具体流型取决于多个参数，Dukler、Taitel 等总结了流型图。传热预测中最重要的附加参数是弗劳德数 $"Fr"_"lo" = G^2\/(rho_f^2 g D)$，表征惯性力与促使液汽分离的重力之比。当 $"Fr"_"lo" < 0.04$ 时管顶相对变干，$h_"fb"\/h_"lo"$ 随 Fr 继续减小而下降。Kandlikar 通过修改式 (9.50) 中的  $f_o$ 考虑水平管重力效应：

#fig("9.20", [水平管内沸腾、凝结或绝热流动从左到右可辨识的流型。])

#eqn("9.52", $ f_o = cases(1 & quad ("Fr"_"lo" >= 0.04), (25 "Fr"_"lo")^(0.3) & quad ("Fr"_"lo" < 0.04)) $)

*峰值热流。* 管内流动沸腾有两个极限热流：蒸干与烧毁；后者更危险，因为热流更高、温升更具灾难性。Katto 用量纲分析表明

$ q_"max"/(G h_"fg") = f n(rho_g/rho_f, sigma rho_f\/(G^2 L), L/D) $

其中 $L$ 为管长、$D$ 为直径；$G^2 L\/(sigma rho_f)$ 为韦伯数，故此式与式 (9.39) 同形。Katto 识别了饱和与过冷液体进入管道的若干流动沸腾区，并与 Ohno 对每个区拟合了成功关联式。

流动沸腾中的压力梯度与流型、空隙率相互作用，并改变局部饱和温度。重力、流动加速与摩擦都贡献压降，其中摩擦最难预测：当干度从纯液到纯汽增加时，摩擦压力梯度可增大两个数量级以上（低压时）。通常用数据关联估计摩擦压损，最好精度约 ±30%；Whalley 有较好的入门介绍，复杂计算模型可用于更准确预测。

== 9.9　强制对流凝结传热

蒸汽被迫流过冷壁时对凝结膜施加剪应力。若强制流动向下，会拖着凝结膜、使其变薄并强化传热。容易证明

#eqn("9.53", $ (4 mu k(T_"sat" - T_w) x)/(g h'_"fg" rho_f(rho_f - rho_g)) = delta^4 + 4/3 [tau_delta delta^3/((rho_f - rho_g) g)] $)

其中 $tau_delta$ 是蒸汽对凝结膜的剪应力。该式是外部表面强制对流凝结分析的起点。若 $tau_delta$ 为负（剪应力逆重力方向），会使 $delta$ 增厚、传热减弱；当 $tau_delta = -[3 g(rho_f - rho_g)\/4] delta$ 时，剪应力会暂时完全阻止凝结液流动，直到 $delta$ 增大。

基于式 (9.53) 的求解很复杂，因为要先解蒸汽边界层求 $tau_delta$，并与凝结膜外表面速度匹配。Shekriladze 与 Gomelauri 对水平圆柱外凝结得到显式结果：

#eqn("9.55", $ "Nu"_D = 0.64 {(rho_f u_infinity D\/mu_f)[1 + (1 + 1.69 (g h'_"fg" mu_f D)/(u_infinity^2 k_f(T_"sat" - T_w)))^(1/2)]}^(1/2) $)

$"Nu"_D$ 以液体热导率为基准，适用于 $"Re"_D = rho_f u_infinity D\/mu_f <= 10^6$。适当流动条件（如大 $u_infinity$）下重力可忽略，$"Nu"_D -> 0.64 sqrt(2 "Re"_D)$。管内强制对流凝结随流型不同而异，详见 [9.54, §10.5] 或 [9.70]。

== 9.10　滴状凝结

汽车挡风玻璃小雨时布满水滴、难以看清，必须不停开雨刷。水表面张力高，除非很纯，否则与玻璃形成显著接触角，通常成滴；在洗涤水中加表面活性剂降低表面张力可使水滴铺展成膜，或用润湿剂降低接触角也可改善能见度。金属凝结表面也会出现类似行为，但有重要区别：金属表面通常润湿，蒸汽凝结时形成连续膜。滴状凝结是极高效的取热机制，可惜常规凝结多半成膜。

图 9.21 显示滴状凝结：液滴在表面活性核化点生长，这与核态沸腾很相似；液滴继续生长、接触并合并，直大到重力拉落，沿路扫去小液滴并留下干带，核化点上立即重新生长。早期液滴生长循环反复重建形成极高效取热机制，相同温差下通常比膜状凝结有效十倍；1 atm 水可获得 $200,000 "W/m"^2 "K"$ 的凝结换热系数。若能维持滴状凝结，冷凝器尺寸与成本可显著降低。用油、煤油、脂肪酸或硅烷处理清洁表面（或蒸汽）可暂时抑制润湿、促进滴状凝结；金属离子注入氮也可产生滴状凝结，但这些处理易被冲走或分解（尤其蒸汽环境）。永久性方法很难；用薄的不润湿聚合物膜（如 PTFE/特氟龙）曾需 20–30 µm 厚，附加热阻使总换热系数降到与膜状凝结相近，完全失去意义；新近接枝聚合物膜可做到约 40 nm 且耐用，对蒸汽凝结接触角 130°，报道换热系数超过 $35 "kW/m"^2 "K"$；石墨烯涂层接触角 90°，约 $60 "kW/m"^2 "K"$。大多数制冷剂与碳氢化合物表面张力比水低，更易铺展成膜，促进滴状凝结更难。贵金属金、铂、钯可作不润湿涂层且导热足够高，但金的有效最小厚度约 0.2 µm（约每平方米 1/8 金衡盎司），对大多数工业应用太贵。

与膜状凝结一样，少量不凝性气体（空气）会显著降低滴状凝结；因其换热系数更高，对不凝气体更敏感。Rose 对短竖直壁上无空气时的水蒸气滴状凝结给出

#eqn("9.57", $ q = T^(0.8)(5 Delta T + 0.3 Delta T^2) quad ("kW/m"^2) $)

其中 $T$ 为 °C，$Delta T$ 为主体蒸汽与表面温差；适用压力从近大气压到 1 kPa、接触角约 90°，数据温差一般小于 8 K。

#fig("9.21", [滴状凝结：a. 滴状凝结时液体排除过程；b. 滴状凝结典型照片，注意左侧和中间液滴尾迹中的干路（Mikić 教授提供）。])

== 9.11　热管

热管结合沸腾与凝结的高效性，名副其实地把热从热区“管”到冷区。图 9.22 显示热管：管可弯成任意方便形状，内壁衬有吸液芯层，芯被合适液体润湿。一端受热使芯中液体蒸发，蒸汽从热端流向冷端并凝结；毛细作用使凝结液沿芯轴向回流到蒸发段再汽化。因此热管相当于用极高热导率的材料连接冷热区——可比任何固体高数个数量级。它可用于获得高热流，也可用于许多不那么显然的用途，例如使系统温度均匀化，因为它几乎等温、热阻极小。

设计热管要点：选择合适工质，其饱和温度须覆盖设计温度范围（可为低温剂、有机物、水、液态金属等）；应具有高汽化潜热、高表面张力、低液体黏度、高热导率，以限制单位瓦特的蒸汽质量流、提供良好毛细作用、控制壁与芯之间温升。水与汞很符合，但汞有毒且润湿困难；氨适用于水嫌太低的温度；高温可用钠、锂，低温用氮。工质可用品质数 $M = h_"fg" sigma\/nu_f$ 比较，$M$ 随温度先升到最大后下降，应选在最大值附近工作；良好工质 $M$ 约 $10^10$–$10^12 "kg/s"^3$。管材须与工质相容：铜广泛用于水、甲醇、丙酮，但不能用于氨；不锈钢可用于氨和许多液态金属，但不适合长期用于水；铝因轻可用于航天（常用氨）。吸液芯材料也须相容且被液体润湿，可由金属网、烧结珠层或管内壁沟槽制成。热管传热受以下限制：低温时芯内黏性阻力；蒸汽声速（阻塞）速度；蒸汽对芯内回流液体的拖曳；芯内毛细力能否克服蒸发段–凝结段压差泵液；蒸发段沸腾烧毁热流。热管性能可通过引入不凝性气体控制：气体聚集在凝结段限制蒸汽可达面积；改变气体量即可调节热阻；无主动控制时蒸发段热负荷增大会提高管内压力、压缩不凝气、降低热阻，于是即使热负荷增减，蒸发段温度仍基本恒定。

热管已用于高功率密度电子器件冷却：蒸发段位于待冷却的小电子元件（如微处理器），凝结段带翅片用强制气流冷却（台式/大型机），或不带翅片靠导热到外壳/结构框架（笔记本电脑）；这类应用靠凝结段面积远大于蒸发段面积，使凝结段热流较低，最终散热只需小风扇吹风。典型计算机热管散热器见图 9.23。Dunn 与 Reay 的专著可供选型设计参考。

#fig("9.22", [典型热管构型。])
#fig("9.23", [两种热管冷却的计算机散热器：上为 Cooler Master CPU 散热器，右端铜盘贴 CPU，可见热管把热量带到左侧风扇冷却的翅片阵列；下为 Dell nVidia 显卡，由中央风扇下方铜块引出四根热管，把热量带到风扇两侧翅片阵列。])

#h2[习题]

#prob("9.1")[带绝热侧壁的大方槽有 1.27 cm 厚铜底，加热到 650 °C 后突然倒入饱和水。根据图 9.2 绘出底温随时间变化（底部绝热），标出沸腾区域及冷却最快温度。注意这是淬火过程（回忆例 9.7）。]
#prob("9.2")[预测图 9.3b 两个加热器的 $q_"max"$，各在多少百分比 $q_"max"$ 下运行？提示：两者都接近烧毁。]
#prob("9.3")[一非常洁净的 70 °C 水玻璃容器降压至过冷 30 °C，然后突然爆炸性“闪蒸”（沸腾）。发生压力是多少？约多大的气泡或其他扰动引起闪蒸？]
#prob("9.4")[对 1 atm 水，绘不稳定气泡半径随液体过热度变化。曲线画到多远合理，为什么？]
#prob("9.5")[化学课上试管“暴沸”会炸得满屋，而厨房锅里从未见到，解释原因。]
#prob("9.6")[用范德瓦耳斯状态方程估计水在低压下可达到的最高对比温度。据此 1 atm 低压下水能承受多少度过热？（计算准确到约 10%）该过热度下 $R_b$ 多大？]
#prob("9.7")[用 Yamagata 式 (9.3) 由图 9.14 Berenson 曲线求核化点密度随 $Delta T$ 增长：求 $n = "常数" Delta T^c$ 中的 $c$。提示：所有情况下核化点密度都极强依赖 $Delta T$。]
#prob("9.8")[若某表面 $C_"sf"$ 偏高 50%，估计给定 $Delta T$ 下 $q$ 的百分误差。[低 70%]]
#prob("9.9")[100 atm 水在高于 $T_"sat"$ 6 °C 的镍加热器上沸腾，估计 $h$ 与 $q$。]
#prob("9.10")[1 atm 水在大平板上沸腾，若在月球表面（1/6 地球重力）运行，$q_"max"$ 多少？航天器经历 $10^-4$ 地球重力时呢？]
#prob("9.11")[1 atm、沸点的水由直径 2 mm 水平铜丝电加热。绘 $q$ 随 $Delta T$ 从 0 到铜熔点；注意曲线部分不可达。]
#prob("9.12")[对 30 mm 直径球在 10 atm 水中重做题 9.11。]
#prob("9.13")[验证式 (9.17)。]
#prob("9.14")[绘池沸腾 $q$–$(T_w - T_"sat")$ 草图，说明用图解法求 $h$ 最大、最小点的位置；由图 9.2 得这两个 $h$ 数值多少？[$h = 48,000$ 与 $680$ W/m²K]]
#prob("9.15")[2 mm 直径甲醇射流以 1 m/s 垂直冲击 1.5 cm 直径圆盘加热器中心，加热器最多安全供给多少瓦？[$Q_"max" = 6450$ W]]
#prob("9.16")[1 atm 饱和水在 ½ cm 直径铂棒上沸腾，估计烧毁时棒温。[$T_"rod" = 119 °"C"$]]
#prob("9.17")[对例 9.9 条件，绘 $(T_w - T_"sat")$ 与干度 $x$ 随位置 $z$ 变化；令 $x=0$ 处 $z=0$，画到 $x=80%$。提示：需试算。]
#prob("9.18")[8 cm 内径管中 0.3 kg/s、100 °C 水以 $q_w = 200,000 "W/m"^2$ 加热，绘 $(T_w - T_"sat")$ 与 $x$ 随位置变化。提示：需试算。]
#prob("9.19")[用量纲分析验证式 (9.8) 的形式。]
#prob("9.20")[把习题 5.6 数据算出的峰值热流与相应预测比较。[预测在 11% 内]]
#prob("9.21")[Kandlikar 关联式 (9.50a) 可推广到过冷流动沸腾，取 $x=0$（图 9.19 的 B 区）。注意 $q_w = h_"fb"(T_w - T_"sat")$，证明过冷流动沸腾中 $q_w = [1058 h_"lo" F (G h_"fg")^(-0.7)(T_w - T_"sat")]^(10\/3)$。]
#prob("9.22")[把式 (8.50) 后分析中的边界条件 $(partial u\/partial y)|_delta = 0$ 换成 $(partial u\/partial y)|_delta = tau_delta\/mu$，验证式 (9.53) 及含式 (9.54) 的结论。]
#prob("9.23")[7 cm 外径冷却水管外壁 40 °C，80 °C 饱和蒸汽横掠。绘 $h_"condensation"$ 在 $0 <= "Re"_D <= 10^6$ 内变化。$"Re"_D = 0$ 时值是否符合第 8 章预期？]
#prob("9.24")[(a) 金属加热面有直径约 2 µm 的凹坑，压力 20 atm 时水约在什么温度沸腾？(b) 测量表明 1 atm 水可过热到正常沸点以上约 200 °C，触发核化需多大初始气泡？提示：(b) 结果约为铜原子晶格间距的十倍。]
#prob("9.25")[用量纲分析求池沸腾 $q_"max"$ 与外部表面流动沸腾 $q_"max"$ 无量纲函数形式，与正文公式比较。]
#prob("9.26")[某化学家发明 1 atm 下使水 $sigma$ 增大 10 倍且不降解的添加剂。对 (a) 无限平板、(b) 小水平圆柱，池沸腾 $q_"max"$ 提高多少倍？对射流冲击圆盘烧毁热流提高多少？[$q_"max"$ 约翻倍]]
#prob("9.27")[1 atm 蒸汽以 26 m/s 吹过 1 cm 外径、90 °C 圆柱，求 $h$；圆柱内可有何种物理过程维持此温度？]
#prob("9.28")[图 9.17 照片中的水为 1 atm，镍铬加热器可近似为镍。$T_w - T_"sat"$ 多少？提示：需从图中读一个缺失尺寸。]
#prob("9.29")[水平圆柱膜态沸腾时式 (9.6a) 应改为 $lambda_d = 2 pi\/sqrt(3) [g(rho_f - rho_g)\/sigma + 2\/("直径")^2]^(-1\/2)$。饱和丙酮 $rho_f = 748$，把此 $lambda_d$ 与无限平板值同图 9.3d 比较。提示：波形扰动沿水平移动使照片中可提取多个波长；该式应远好于平板值。]
#prob("9.30")[47 °C 水以 8 m/s 流过 13 cm 直径薄壁管，1 atm 饱和水蒸气以 50 m/s 横掠。求 $T_"tube"$、$U$、$q$。[$T_"tube" = 69 °"C"$]]
#prob("9.31")[1 cm 直径薄壁管输送液态金属穿过 1 atm 饱和水，逐渐增大金属流量直到烧毁；此时金属 250 °C，管内 $h = 9600$ W/m²K。烧毁时壁温多少？[$T_"wall" = 132 °"C"$]]
#prob("9.32")[若金属为汞，题 9.31 中液态金属流速约多大时烧毁？]
#prob("9.33")[用物理术语解释式 (9.23)、(9.24) 为何几乎相等而非相差 2 倍；$H'$ 大时如何变化？提示：烧毁取决于产汽量。]
#prob("9.34")[液体在 $z=0$ 处进入加热管段，比焓 $hat(h)_"in"$，壁热流 $q_w(z)$，管径 $D$。证明下游 $L$ 处焓为 $hat(h) = hat(h)_"in" + (pi D\/dot(m)) integral_0^L q_w(z) d z$；干度定义为 $x = (hat(h) - hat(h)_(f,"sat"))\/h_"fg"$，证明恒 $q_w$、$x >= 0$ 时 $x = (hat(h)_"in" - hat(h)_(f,"sat"))\/h_"fg" + 4 q_w L\/(G D h_"fg")$。]
#prob("9.35")[再考虑题 7.44 的 X 射线单色器。设液氮质量流率 0.023 kg/s，进入加热段时饱和温度 110 K，通道水平。若氮在式 (9.50) 中 $F = 4.70$，估计加热段末的干度与壁温；仍假设硅导热良好、热负荷均匀分布到通道表面。]
#prob("9.36")[用附录 A 与表 9.1 数据，以 100 K 间隔计算 200–600 K 内水、汞、甲醇、氨、HCFC-22 作为热管工质的品质数 $M$；缺数据处注明。哪些流体适合哪些温度范围？]
#prob("9.37")[用 Rose 滴状凝结式 (9.57)，绘 1、10、100 kPa 蒸汽压力下 $q$ 随 $Delta T$（$Delta T <= 8 "K"$）的变化，计算各压力 $h$ 范围，评论数值大小。]
#prob("9.38")[Cercignani 用非平衡气体动力论导出过热液面 $T_0$ 向较冷蒸汽蒸发速率 $dot(m)'' = rho_(g,0) sqrt(R T_0\/(2 pi)) (alpha sigma\/(sigma + alpha(1 - sigma)))(Delta p_g\/p_(g,0))$（式 9.58），其中 $alpha = 32 pi\/(32 + 9 pi)$，$R$ 为蒸汽气体常数，$p_(g,0)$ 为 $T_0$ 下饱和蒸汽压，$Delta p_g$ 为饱和蒸汽压与远离表面蒸汽压之差，$0 < sigma <= 1$ 为适应系数（蒸汽分子撞击液面后不弹开的概率）。Lu 等测得 $Delta p_g\/p_(g,0) < 0.4$ 时 22–50 °C 界面 $sigma = 0.31$，式 (9.58) 与数据很吻合。假设更高温下 $sigma$ 仍约 0.31，绘 100–110 °C 水面进入 100 °C 饱和蒸汽的蒸发潜热热流。]

#refs-head()

#refs((
  "9.1", [S. Nukiyama. The maximum and minimum values of the heat q transmitted from metal to boiling water under atmospheric pressure. *J. Jap. Soc. Mech. Eng.*, 37:367–374, 1934. Translation: *Int. J. Heat Mass Transfer*, 9:1419–1433, 1966. doi: 10.1016/0017-9310(66)90138-4],
  "9.2", [T. B. Drew and C. Mueller. Boiling. *Trans. AIChE*, 33:449, 1937],
  "9.3", [International Association for the Properties of Water and Steam. Revised release on surface tension of ordinary water substance. Technical Report IAPWS R1-76, June 2014],
  "9.4", [J. J. Jasper. The surface tension of pure liquid compounds. *J. Phys. Chem. Ref. Data*, 1(4):841–1010, 1972. doi: 10.1063/1.3253106],
  "9.5", [M. Okado and K. Watanabe. Surface tension correlations for several fluorocarbon refrigerants. *Heat Transfer: Japanese Research*, 17(1):35–52, 1988],
  "9.6", [A. P. Fröba, S. Will, and A. Leipertz. Saturated liquid viscosity and surface tension of alternative refrigerants. *Int. J. Thermophys.*, 21(6):1225–1253, November 2000. doi: 10.1023/A:1006689724974],
  "9.7", [V. G. Baidakov and I. I. Sulla. Surface tension of propane and isobutane at near-critical temperatures. *Russ. J. Phys. Chem.*, 59(4):551–554, 1985],
  "9.8", [P. O. Binney, W.-G. Dong, and J. H. Lienhard. Use of a cubic equation to predict surface tension and spinodal limits. *J. Heat Transfer*, 108(2):405–410, 1986],
  "9.9", [Y. Y. Hsu. On the size range of active nucleation cavities on a heating surface. *J. Heat Transfer*, 84(3):207–216, August 1962. doi: 10.1115/1.3684339],
  "9.10", [G. F. Hewitt. Boiling. In *Handbook of Heat Transfer*, Chapter 15. McGraw-Hill, New York, 3rd ed., 1998],
  "9.11", [V. K. Dhir. Nucleate pool boiling. In *Handbook of Thermal Science and Engineering*, Chapter 41, pp. 1645–1694. Springer, Cham, 2018. doi: 10.1007/978-3-319-26695-4_41],
  "9.12", [K. Yamagata, F. Hirano, K. Nishiwaka, and H. Matsuoka. Nucleate boiling of water on the horizontal heating surface. *Mem. Fac. Eng. Kyushu*, 15:98, 1955],
  "9.13", [W. M. Rohsenow. A method of correlating heat transfer data for surface boiling of liquids. *Trans. ASME*, 74(6):969, August 1952. doi: 10.1115/1.4015984],
  "9.14", [I. L. Pioro. Experimental evaluation of constants for the Rohsenow pool boiling correlation. *Int. J. Heat. Mass Transfer*, 42(11):2003–2013, June 1999. doi: 10.1016/S0017-9310(98)00294-4],
  "9.15", [R. Bellman and R. H. Pennington. Effects of surface tension and viscosity on Taylor instability. *Quart. Appl. Math.*, 12:151–162, 1954. doi: 10.1090/qam/63198],
  "9.16", [V. Sernas. Minimum heat flux in film boiling—a three dimensional model. In *Proc. 2nd Can. Cong. Appl. Mech.*, pp. 425–426, Canada, 1969],
  "9.17", [H. Lamb. *Hydrodynamics*. Dover Publications, New York, 6th ed., 1945],
  "9.18", [N. Zuber. Hydrodynamic aspects of boiling heat transfer. Report AECU-4439, US Atomic Energy Commission, June 1959. doi: 10.2172/4175511],
  "9.19", [J. H. Lienhard and V. K. Dhir. Extended hydrodynamic theory of the peak and minimum pool boiling heat fluxes. Contractor Report NASA-CR-2270, NASA, Washington, D.C., July 1973],
  "9.20", [J. H. Lienhard, V. K. Dhir, and D. M. Riherd. Peak pool boiling heat-flux measurements on finite horizontal flat plates. *J. Heat Transfer*, 95(4):477–482, November 1973. doi: 10.1115/1.3450092],
  "9.21", [J. H. Lienhard and V. K. Dhir. Hydrodynamic prediction of peak pool-boiling heat fluxes from finite bodies. *J. Heat Transfer*, 95(2):152–158, May 1973. doi: 10.1115/1.3450013],
  "9.22", [Z. She and V. K. Dhir. Parametric effects of heater size, contact angle, and surrounding vessel size on pool boiling critical heat flux from horizontal surfaces. *Journal of Electronic Packaging*, 143(4):041113, December 2021. doi: 10.1115/1.4052716],
  "9.23", [C. F. Bonilla and C. W. Perry. Heat transmission to boiling binary liquid mixtures. *Trans. AIChE*, 37:269–290, 1941],
  "9.24", [J. H. Lienhard and L. C. Witte. An historical review of the hydrodynamic theory of boiling. *Rev. Chem. Engr.*, 3(3):187–280, 1985],
  "9.25", [S. S. Kutateladze. On the transition to film boiling under natural convection. *Kotloturbostroenie*, 3:10, 1948],
  "9.26", [N. Bakhru and J. H. Lienhard. Boiling from small cylinders. *Int. J. Heat Mass Transfer*, 15:2011–2025, 1972],
  "9.27", [K. H. Sun and J. H. Lienhard. The peak pool boiling heat flux on horizontal cylinders. *Int. J. Heat Mass Transfer*, 13(9):1425–1439, September 1970. doi: 10.1016/0017-9310(70)90178-X],
  "9.28", [J. S. Ded and J. H. Lienhard. The peak pool boiling heat flux from a sphere. *AIChE J.*, 18(2):337–342, March 1972. doi: 10.1002/aic.690180215],
  "9.29", [A. L. Bromley. Heat transfer in stable film boiling. *Chem. Eng. Progr.*, 46:221–227, 1950],
  "9.30", [P. Sadasivan and J. H. Lienhard. Sensible heat correction in laminar film boiling and condensation. *J. Heat Transfer*, 109(2):545–547, May 1987. doi: 10.1115/1.3248122],
  "9.31", [V. K. Dhir and J. H. Lienhard. Laminar film condensation on plane and axisymmetric bodies in non-uniform gravity. *J. Heat Transfer*, 93(1):97–100, February 1971. doi: 10.1115/1.3449773],
  "9.32", [P. Pitschmann and U. Grigull. Filmverdampfung an waagerechten Zylindern. *Wärme- und Stoffübertragung*, 3:75–84, June 1970. doi: 10.1007/BF01108028],
  "9.33", [J. E. Leonard, K. H. Sun, and G. E. Dix. Low flow film boiling heat transfer on vertical surfaces: Part II. In *Proc. ASME-AIChE Nat. Heat Transfer Conf.*, St. Louis, August 1976],
  "9.34", [J. W. Westwater and B. P. Breen. Effect of diameter of horizontal tubes on film boiling heat transfer. *Chem. Eng. Progr.*, 58:67–72, 1962],
  "9.35", [P. J. Berenson. Transition boiling heat transfer from a horizontal surface. Heat Transfer Lab. Tech. Rep. 17, MIT, Cambridge, MA, 1960],
  "9.36", [J. H. Lienhard and P. T. Y. Wong. The dominant unstable wavelength and minimum heat flux during film boiling on a horizontal cylinder. *J. Heat Transfer*, 86(2):220–226, May 1964. doi: 10.1115/1.3687103],
  "9.37", [L. Feng et al. Petal effect: A superhydrophobic state with high adhesive force. *Langmuir*, 24(8):4114–4119, March 2008. doi: 10.1021/la703821h],
  "9.38", [W. Barthlott and C. Neinhuis. Purity of the sacred lotus, or escape from contamination in biological surfaces. *Planta*, 202(1):1–8, April 1997. doi: 10.1007/s004250050096],
  "9.39", [L. C. Witte and J. H. Lienhard. On the existence of two transition boiling curves. *Int. J. Heat Mass Transfer*, 25(6):771–779, June 1982. doi: 10.1016/0017-9310(82)90089-8],
  "9.40", [J. R. Ramilison and J. H. Lienhard. Transition boiling heat transfer and the film transition region. *J. Heat Transfer*, 109(3):746–752, August 1987. doi: 10.1115/1.3248153],
  "9.41", [S. M. Ghiaasiaan. Transition and film boiling. In *Handbook of Thermal Science and Engineering*, Chapter 42, pp. 1695–1746. Springer, Cham, 2018],
  "9.42", [J. M. Ramilison, P. Sadasivan, and J. H. Lienhard. Surface factors influencing burnout on flat heaters. *J. Heat Transfer*, 114(1):287–290, February 1992. doi: 10.1115/1.2911261],
  "9.43", [S. P. Liaw and V. K. Dhir. Void fraction measurements during saturated pool boiling of water on partially wetted vertical surfaces. *J. Heat Transfer*, 111(3):731–738, August 1989. doi: 10.1115/1.3250744],
  "9.44", [J. Reed and V. K. Dhir. Assessment of critical heat flux on finite size surfaces under pool boiling. In *2019 35th Thermal Measurement, Modeling Management Symposium (SEMI-THERM)*, San Jose, CA, March 2019],
  "9.45", [S. Mori and Y. Utaka. Critical heat flux enhancement by surface modification in a saturated pool boiling: A review. *Int. J. Heat Mass Transfer*, 108:2534–2557, May 2017. doi: 10.1016/j.ijheatmasstransfer.2017.01.090],
  "9.46", [J. H. Lienhard and J. B. Keeling. An induced-convection effect upon the peak-boiling heat flux. *J. Heat Transfer*, 92(1):1–5, February 1970. doi: 10.1115/1.3449633],
  "9.47", [A. E. Bergles and W. M. Rohsenow. The determination of forced-convection surface-boiling heat transfer. *J. Heat Transfer*, 86(3):365–372, August 1964. doi: 10.1115/1.3688697],
  "9.48", [E. J. Davis and G. H. Anderson. The incipience of nucleate boiling in forced convection flow. *AIChE J.*, 12:774–780, July 1966. doi: 10.1002/aic.690120426],
  "9.49", [K. Kheyrandish and J. H. Lienhard. Mechanisms of burnout in saturated and subcooled flow boiling over a horizontal cylinder. In *Proc. ASME-AIChE Nat. Heat Transfer Conf.*, Denver, August 1985],
  "9.50", [A. Sharan and J. H. Lienhard. On predicting burnout in the jet-disk configuration. *J. Heat Transfer*, 107(2):398–401, May 1985. doi: 10.1115/1.3247428],
  "9.51", [L. A. Bromley, N. R. LeRoy, and J. A. Robbers. Heat transfer in forced convection film boiling. *Ind. Eng. Chem.*, 45(12):2639–2646, December 1953. doi: 10.1021/ie50528a027],
  "9.52", [L. C. Witte. Film boiling from a sphere. *Ind. Eng. Chem. Fund.*, 7(3):517–518, August 1968. doi: 10.1021/i160027a026],
  "9.53", [L. C. Witte. External flow film boiling. In *Handbook of Phase Change: Boiling and Condensation*, Chapter 13, pp. 311–330. Taylor & Francis, Philadelphia, 1999],
  "9.54", [J. G. Collier and J. R. Thome. *Convective Boiling and Condensation*. Oxford University Press, Oxford, 3rd ed., 1996],
  "9.55", [J. C. Chen. Correlation for boiling heat transfer to saturated fluids in convective flow. *Ind. Eng. Chem. Process Design and Development*, 5(3):322–329, 1966. doi: 10.1021/i260019a023],
  "9.56", [S. G. Kandlikar. A general correlation for saturated two-phase flow boiling heat transfer inside horizontal and vertical tubes. *J. Heat Transfer*, 112(1):219–228, February 1990. doi: 10.1115/1.2910348],
  "9.57", [D. Steiner and J. Taborek. Flow boiling heat transfer in vertical tubes correlated by an asymptotic model. *Heat Transfer Engr.*, 13(2):43–69, 1992. doi: 10.1080/01457639208939774],
  "9.58", [V. E. Schrock and L. M. Grossman. Forced convection boiling in tubes. *Nucl. Sci. Engr.*, 12:474–481, 1962. doi: 10.13182/NSE62-A26094],
  "9.59", [M. M. Shah. Chart correlation for saturated boiling heat transfer: equations and further study. *ASHRAE Trans.*, 88:182–196, 1982],
  "9.60", [A. E. Gungor and R. S. H. Winterton. Simplified general correlation for flow boiling heat transfer inside horizontal and vertical tubes. *Chem. Engr. Res. Des.*, 65:148–156, 1987],
  "9.61", [S. G. Kandlikar and H. Nariai. Flow boiling in circular tubes. In *Handbook of Phase Change: Boiling and Condensation*, Chapter 15, pp. 367–402. Taylor & Francis, Philadelphia, 1999],
  "9.62", [S. G. Kandlikar et al. Further assessment of pool and flow boiling heat transfer with binary mixtures. In *Two-Phase Flow Modeling and Experimentation*. Edizioni ETS, Pisa, 1999],
  "9.63", [Y. Taitel and A. E. Dukler. A model for predicting flow regime transitions in horizontal and near horizontal gas-liquid flows. *AIChE J.*, 22(1):47–55, January 1976. doi: 10.1002/aic.690220105],
  "9.64", [A. E. Dukler and Y. Taitel. Flow pattern transitions in gas–liquid systems measurement and modelling. In *Advances in Multi-Phase Flow*, Vol. II. Hemisphere/McGraw-Hill, New York, 1985],
  "9.65", [Y. Katto. A generalized correlation of critical heat flux for the forced convection boiling in vertical uniformly heated round tubes. *Int. J. Heat Mass Transfer*, 21(12):1527–1542, December 1978. doi: 10.1016/0017-9310(78)90009-1],
  "9.66", [Y. Katto and H. Ohno. An improved version of the generalized correlation of critical heat flux for convective boiling in uniformly heated vertical tubes. *Int. J. Heat. Mass Transfer*, 27(9):1641–1648, September 1984. doi: 10.1016/0017-9310(84)90276-X],
  "9.67", [P. B. Whalley. *Boiling, Condensation, and Gas-Liquid Flow*. Oxford University Press, Oxford, 1987],
  "9.68", [B. Chexal et al. Two-phase pressure drop technology for design and analysis. Technical Report 113189, Electric Power Research Institute, Palo Alto, CA, August 1999],
  "9.69", [I. G. Shekriladze and V. I. Gomelauri. Theoretical study of laminar film condensation of flowing vapour. *Int. J. Heat. Mass Transfer*, 9(6):581–591, June 1966. doi: 10.1016/0017-9310(66)90092-5],
  "9.70", [P. J. Marto. Condensation. In *Handbook of Heat Transfer*, Chapter 14. McGraw-Hill, New York, 3rd ed., 1998],
  "9.71", [J. W. Rose. Film and dropwise condensation. In *Handbook of Thermal Science and Engineering*, Chapter 50, pp. 2031–2074. Springer, Cham, 2018. doi: 10.1007/978-3-319-26695-4_50],
  "9.72", [M. H. Rausch, A. Leipertz, and A. P. Fröba. Dropwise condensation of steam on ion implanted titanium surfaces. *Int. J. Heat and Mass Transfer*, 53(1):423–430, 2010. doi: 10.1016/j.ijheatmasstransfer.2009.09.014],
  "9.73", [J. W. Rose. Dropwise condensation theory and experiment: A review. *Proc. Instn. Mech. Engrs., Part A: J. Power and Energy*, 216(2):115–128, 2002. doi: 10.1243/09576500260049034],
  "9.74", [A. T. Paxson, J. L. Yagüe, K. K. Gleason, and K. K. Varanasi. Stable dropwise condensation for enhancing heat transfer via the initiated chemical vapor deposition (iCVD) of grafted polymer films. *Advanced Materials*, 26(3):418–423, 2014. doi: 10.1002/adma.201303065],
  "9.75", [D. J. Preston, D. L. Mafra, N. Miljkovic, J. Kong, and E. N. Wang. Scalable graphene coatings for enhanced condensation heat transfer. *Nano Letters*, 15(5):2902–2909, March 2015. doi: 10.1021/nl504628s],
  "9.76", [K. Khalil et al. Grafted nanofilms promote dropwise condensation of low-surface-tension fluids for high-performance heat exchangers. *Joule*, 3(5):1377–1388, June 2019. doi: 10.1016/j.joule.2019.04.009],
  "9.77", [D. W. Woodruff and J. W. Westwater. Steam condensation on electroplated gold: effect of plating thickness. *Int. J. Heat. Mass Transfer*, 22(4):629–632, April 1979. doi: 10.1016/0017-9310(79)90066-8],
  "9.78", [P. D. Dunn and D. A. Reay. *Heat Pipes*. Pergamon Press, Oxford, 4th ed., 1994],
  "9.79", [C. Cercignani. *Rarefied Gas Dynamics*. Cambridge University Press, Cambridge, 2000],
  "9.80", [Z. Lu, I. Kinefuchi, K. L. Wilke, G. Vaartstra, and E. N. Wang. A unified relationship for evaporation kinetics at low Mach numbers. *Nature Comm.*, 10:2368, May 2019. doi: 10.1038/s41467-019-10209-w],
))
