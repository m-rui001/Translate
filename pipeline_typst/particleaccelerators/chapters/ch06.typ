#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 6 章　微加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍 microtron，以及模拟练习所需的理论材料。它首先简要提醒历史背景，然后继续介绍 microtron 方法所依赖的束流光学和加速技术，依赖于前面章节中介绍的基本带电粒子光学和加速概念。它还讨论了以下方面：在加速间隙处相切的螺旋加速轨道、通过加速系统、通过返回弧的束流再循环、周期运动稳定性的方法、谐波数跳跃加速度。

  螺旋加速轨道与加速间隙相切，

  束流通过加速系统再循环，通过返回弧，

  周期性运动稳定性方法，

  谐波数跳跃加速度。

  经典微电子管的模拟只需要一个光学元件：DIPOLE 和用于加速的 CAVITE。赛道 microtron 的模拟添加了 DRIFT 来模拟漂移部分，可能还添加了 BEND 来模拟沿再循环路径的小型转向偶极子，以及一系列 CAVITE 来模拟直线加速器部分。颗粒物监测需要前面章节中介绍过的关键字，例如 FAISCEAU、FAISTORE、PICKUPS 等。束流路径和光学优化使用 FIT\[2\]。 SYSTEM 大多数情况下使用 gnuplot，以便通过从输出文件（如 ZGOUBI.fai（由使用 FAISTORE 产生）、ZGOUBI.plt（由 IL $=$ 2 产生）或由 PRINT 产生的其他 ZGOUBI.\*.out 文件）读取数据来结束模拟。命令。
]

#heading(level: 2, outlined: true, bookmarked: true)[6.1　引言]

虽然与经典回旋加速器具有相似的几何形状和均匀的固定场结构（图 6.1），并且也基于使用固定频率振荡电压的共振加速\[1-3\]，但直到 1944 年，即劳伦斯回旋加速器十多年后，最初的经典微加速器概念，即超相对论电子束加速器，才出现在文献中 \[1\]。四年后，第一个样本在加拿大建成\[4\]。 图 6.1 显示了经典微电子管的早期原理示意图，典型参数如表 6.1 所示。

这一概念演变为赛道 microtron (RTM)，并且使用 AVF 聚焦的 4 扇区 RTM 在十年后投入运行 \[5\]。该技术在特定能量范围和应用中至今仍然是热门话题 \[6\]。在此期间，理论研究和发展涉及注入效率、谐振加速度和相位聚焦、横向聚焦、操作模式等\[7\]。典型的 RTM 原理图如图 6.2 所示：返回直管通过一对 180$""^compose$ 偶极子确保束流通过直线加速器部分的再循环。后者具有垂直稳定性所需的弱折射率聚焦功能。如今，MAMI（美因茨 微加速器）是能量最高的 微加速器 装置，它是一个四 RTM 级联，可提供 100 $mu$A CW 偏振电子束，高达 1.6 GeV \[8\]。 RTM 是当今循环直线加速器 (RLA) 的早期阶段，但其循环弧是水平放置的，而不是垂直放置的。在其“双面”设计中（参见 MAMI-C，15 MeV 步长内 43 次再循环），RTM 可以被视为类似于 CEBAF 型双直线加速器 RLA。

#fig("6.1", [经典微电子管示意图 \[2\]。 1个真空室； 2个磁铁； 3加速谐振器； 4波导； 5 铁氧体； 6个磁控管； 7电子发射器； 8高真空泵； 9 提取通道], "figures/fig_6_0.jpg", width: 86%)

#tabcap("6.1")[早期经典微电子管的典型参数 \[2\]]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (8fr, 15fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [能源], [$10 - 18$ MeV],
    [磁场], [$1 - 2$ 公斤],
    [磁极直径], [75 厘米],
    [射频], [3GHz],
    [空腔电压], [$approx$511 keV],
    [重复率], [400 赫兹],
    [平均电流], [50 $mu$A],
    [束发射率，H，V], [$2 times 1.5$, $4 times 15$ 毫米$times$mrad],
    [束长], [ $gt.tilde lambda_(upright("rf")) / 20$ ],
    table.hline(stroke: 0.7pt),
  )
]

#fig("6.2", [赛道微电子管的原理示意图\[3\]。为高能量升压直线加速器部分留有空间], "figures/fig_6_1.jpg", width: 86%)

微加速器 是固定场、固定射频束列加速器。它们只需通过空腔或短直线加速器进行几次再循环即可提供快速加速，从而基本上保留了源外束团的特性，即具有小横向发射度和小动量扩散的短束团。等时性约束要求加速束团从第一次再循环开始就具有超相对论性，因此该方法对于轻子束很有意义。该方法对于极化电子束的加速也很有意义：RTM 微加速器本质上是一条长束流线，具有加速部分，因此可以避免循环加速器中遇到的共振去极化的不利影响（参见第 4.2.5 节、8.2.4、9.2.7），因此保留了来自源的电子束极化。

经典 microtron 使用 X 波段 (9.4 GHz)、C 波段 (5.9 GHz) 或 S 波段 (2.8 GHz) 高梯度射频系统，允许几十 MeV 的电子能量范围。跑道微管有多种设计，它们使用短 S 波段或 L 波段 (1.3 GHz) 驻波直线加速器。重复频率为脉冲直线加速器的数十Hz范围，占空比高达百分之几，电流高达100$mu$A。跑道微电子管可以使用高磁场，正常导电弯曲时可达 2-3 T，低温磁体可达 7-8 T，这使得它们成为紧凑的电子再循环器 \[9\]。

它提供的小型 6D 发射电子束使 microtron 成为许多应用的合适选择，例如同步加速器光源的注入器 \[9-11\]、自由电子激光器（图 6.3）；工业电子束； $gamma$射线源 \[13, 14\];放射治疗;同位素的光核生产等

#fig("6.3", [经典微管注入器（白色箭头；黑色箭头指向其射频腔磁控管），Kaeri 远红外自由电子激光器，一个 2 m 波荡器（黄色箭头）沿着短束流线（红色箭头）\[12\]], "figures/fig_6_2.jpg", width: 86%)

#heading(level: 2, outlined: true, bookmarked: true)[6.2　基本概念与公式]

microtron的基本原理如下：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [固定频率加速射频系统，],
    [•], [基于谐波数跳跃的束加速，],
    [•], [一个固定磁场，用于通过射频系统再循环束，在经典微电子管（图6.1）的情况下使用：一个360$""^compose$均匀场偶极子，径向指数为$- 1 < k < 0$；对于 RTM（图 6.2）：两个或多个 \[5\] 分割扇区（可能具有场索引）返回直线以再循环束流，再循环路径长度为 RF 波长的整数倍。],
  )
]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.1　经典微加速器]

参考图 6.1，并假设$beta approx 1$，为了保持旋转时间和振荡电压之间的等时性，任何返回轨道的长度都是 RF 波长$lambda_(upright("rf"))$ 的倍数。随着能量$E = m_0 c^2$增加，m增加，因此旋转频率降低，这是经典回旋加速器（第 3 章）的已知特性。

第一个轨道的长度是

#eqn("6.1", $
upright("cal")(C)_1 = m lambda_(upright("rf")) thin #h(2em) m gt.eq 2 thin upright(" integer")
$)

具有必须清除空腔的约束。顺便说一句，从这个约束可以算出 RF 的数量级：假设 $upright("cal")(C)_1 approx 30$ cm，即 $f_(upright("rf")) = c / lambda_(upright("rf")) approx 2 c / upright("cal")(C)_1 = upright("cal")(O) ( 10^9 )$，在 GHz 范围内。

假设轨道长度增量为$l lambda_(upright("rf"))$，l为整数（注意$l = 1$最小化整体轨道偏移），则第n个轨道的长度为

#eqn("6.2", $
upright("cal")(C)_(upright("n")) = [m + ( n - 1 ) l] lambda_(upright("rf"))
$)

由$B R = p / e$和$p = beta E / c$，并假设$beta approx 1$为所有轨道等时性的必要条件，可得到腔的能量增量，

#eqn("6.3", $
Delta E = c e B Delta R = frac(c e B, 2 pi) l lambda_(upright("rf")) = frac(c^2 e B, 2 pi) Delta T_(upright("rev"))
$)

与

#eqn("6.4", $
Delta T_(upright("rev")) = Delta upright("cal")(C) / c = l lambda_(upright("rf")) / c
$)

旋转时间增量。第n个轨道的能量为

#eqn("6.5", $
E_(upright("n")) = frac(c e B, 2 pi) [m + ( n - 1 ) l] lambda_(upright("rf")) = Delta E (m / l + n - 1)
$)

结合第一圈能量的表达式

#eqn("6.6", $
E_1 = E_0 + E_i + Delta E
$)

与$Delta E$产生加速间隙处的能量增益，

#eqn("6.7", $
Delta E = frac(E_0 + E_i, m / l - 1)
$)

场强对 m 和 l 结果的依赖性，即

#eqn("6.8", $
B = frac(2 pi, c e thin lambda_(upright("rf"))) frac(Delta E, l) = frac(2 pi, c e lambda_(upright("rf"))) frac(E_0 + E_i, m - l)
$)

引导场 B 最大化，因此磁体尺寸最小化，对于$m - l = 1$，适用于$m = 2$（第一轨道长度为 2 个波长）和$l = 1$（轨道长度增量为 1 个波长）。对于$m gt.tilde 2$和$l < m$，式（6.7）表明，为了保持同步性，加速间隙处的能量增量与粒子的其余质量具有数量级。排除考虑这种离子加速方法的约束。

弱聚焦，如经典回旋加速器 (第 3.2.2 节)，确保横向运动稳定性：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [几何聚焦将水平束流限制在闭合轨道附近，],
    [•], [小视场指数（式（3.11）保证垂直聚焦，几何聚焦略有下降，对同步和微管的边际影响式（6.1）–6.8。],
  )
]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.2　跑道型微加速器]

在跑道微加速器中，循环偶极子被分成两半（图 6.2）。这为更长的直线加速器和更大的能量增益、高效的电子注入系统以及轨道校正器和束位置监视器（BPM）等束流仪器留出了空间。直线加速器占据两个磁体之间的直线部分，而一系列返回直线部分连接半径/能量增加的轨迹弧。

与经典微加速器一样，等时加速要求任何返回轨道的飞行时间是 RF 周期$T_(upright("rf")) = 2 pi / lambda_(upright("rf"))$ 的倍数。因此，只要$beta approx 1$，两个轨道之间的时间差（式（6.4）

#eqblock($
Delta T_(upright("rev")) = Delta upright("cal")(C) / c = l lambda_(upright("rf")) / c
$)

仍然成立。通过两个 180$""^compose$ 弯曲之间增加的漂移长度 L，直线加速器的能量增益写入 \[15\]

#eqn("6.9", $
Delta E = frac(E_0 + E_i, m / l - 1 - 2 L / l lambda_(upright("rf")))
$)

，如果$L = 0$，则减少为式（6.7）。场强对 m 和 l 的依赖性与经典 microtron 相比没有变化，即 (式（6.8），

#eqn("6.10", $
B = frac(2 pi, c e thin lambda_(upright("rf"))) frac(Delta E, l)
$)

前两个方程表明，弯曲场和直线加速器升压必须适应注入能量才能满足等时性条件。显然，n经过直线加速器后的顶部能量$E_n$，注入能量$E_i$和直线加速器升压$Delta E$满足

#eqn("6.11", $
E_n = E_i + n times Delta E
$)

另外还有$E_i$ 和$Delta E$ 通过式（6.9） 连接。

稳定的射频相位间隔满足

#eqn("6.12", $
tan ( Delta phi.alt ) = frac(2, pi l)
$)

第一圈时$beta < 1$ 可能会产生相位滑移，预计会出现几度的滑移，并且应该完全在稳定相位区间内。关于能量变化容差和纵向接受度的其他考虑因素可以在例如\[15\]中找到，它解决了可变能量 RTM 的设计和属性。

轨道修正至关重要。需要确保在多次再循环中正确的束流转向，特别是在直线加速器轴上的束流对准。其技术包括沿返回直道放置水平和垂直舵机以及 BPM。严格的轨道控制可以允许放松偶极子场均匀性及其定位约束。

根据赛道的总体设计，可以采用各种方法来实现垂直聚焦和横向稳定性。它们可能包括

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [楔形聚焦 \[5\]（参见 第 14.4.1 节），],
    [•], [主偶极边缘的有源场钳位，],
    [•], [主偶极子中的场指数，如经典 microtron 中那样，],
    [•], [AVF 聚焦 \[16\] 在 RTM 扇区（参见第 4.2.1 节），如相对论回旋加速器，],
    [•], [在回程直道上额外聚焦。],
  )
]

#heading(level: 3, outlined: true, bookmarked: true)[6.2.3　同步辐射]

同步加速器辐射 (SR) 在高能微加速器中很重要，就像它在束线 \[17\] 和再循环直线加速器中的重要性一样，如 CEBAF \[18\]。

SR 的影响包括能量损失以及径向和纵向发射度增长。 SR 首次在电子感应加速器中（视觉）观察到，它对轨道的影响也超过 300 MeV，需要通过特设 RF 系统进行补偿。为此在Betatron章节（第 5 章）中有介绍，可以参考。在高$gamma$ RTM 中，SR 造成的能量损失导致轨道螺旋上升（参见“能量损失”部分，式（5.14）），需要采取补偿措施。

SR 的发射增长在高$gamma$ 环中很重要，其未来可能包括 μ 子对撞机 \[19\] 和其他 FCC 轻子和强子对撞机环 \[20\]。在强聚焦同步加速器章节第 9.2.5 节中对此进行了介绍，可以参考。事实上，在 GeV 范围内，微加速器 SR 诱导的发射增长也很重要，例如与直线加速器管孔径的关系。

#heading(level: 2, outlined: true, bookmarked: true)[6.3　练习]

注意：这些模拟的一些输入数据文件可在 ZGOUBI SourceForge 存储库中找到，网址为

#eqblock($
upright("[pathTo]/branches/exemples/book/zgoubiMaterial/microtron/")
$)

#exer("6.1", [打造经典 微加速器])

解答6.1

本练习中使用 S 波段 RF 进行了 10 次经典微电子管模拟。首先通过射线追踪检查机器参数。然后在一个加速周期内跟踪一堆。

(a) 为经典微电子管构建一个输入数据文件（遵循图 6.1 的原理图），参数取自表 6.2（文献 \[14\] 之后）。 DIPOLE可用于引导场模拟（回旋加速器练习可参考第3章和第4章，场模拟类似）。一定要引入弱场指数，以保证垂直运动的稳定性。 CAVITE\[IOPT $= 3$\]可以用作零长度加速系统。

#tabcap("6.2")[9.5 MeV经典微电子管参数，文献\[14\]。注射能量$E_i$位于型腔入口处]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (15fr, 9fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [注入能量 ($E_i$)], [0.409 MeV],
    [提取能量 ($E_x$)], [9.6 MeV],
    [轨道数 (n)], [ 10 ],
    [加速时的能量增益。间隙（$Delta E$）], [待定],
    [射频 ($f_(upright("rf"))$)], [2.8GHz],
    [第一轨道长度 ($upright("cal")(C)_1$)], [ $2 times lambda_(upright("rf"))$ ],
    [$n upright("th")$ 轨道长度 ($upright("cal")(C)_(upright("n")) )$], [ $( n + 1 ) lambda_(upright("rf"))$ ],
    table.hline(stroke: 0.7pt),
  )
]

通过跟踪参考轨道上的动量电子从注入能量到提取能量来验证输入数据文件。从射线追踪结果中，检查

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [第 n 个轨道的预期周长，$upright("cal")(C)_(upright("n"))$ (式（6.2）,],
    [•], [第n个轨道的能量$E_(upright("n"))$（式（6.5）。],
  )
]

(b) 在整个加速周期内跟踪$2 thin times 10^3$电子束。取初始束横向发射度$epsilon_x = epsilon_y = 0.1 thin pi mu$m，动量扩散$delta p / p = 10^(- 3)$。

在实验室框架中生成一些轨迹图。

生成最终横向和纵向相空间的图。

#exer("6.2", [建造 100 MeV 跑道型微加速器])

解答6.2

本练习中考虑了图 6.2 的 microtron 原理图。采用以下参数\[23，第 3.1 节\]：5 MeV 直线加速器，3 GHz RF，注入能量 50 keV，半偶极子之间的间距 1 m，20 次直线加速器通过时最终能量 100 MeV。

DIPOLE 可用于 180$""^compose$ 弯头部分。为简单起见，假设为硬边。 BEND 可以方便地模拟返回直线中的校正偶极子，例如，如有必要，可以在两端各一个。 DRIFT 用于无场空间。一系列 6 个 CAVITE 单元可用于模拟直线加速器部分。

(a) 组装 RTM：两个双扇区 180$""^compose$ 弯曲、带校正偶极子的漂移部分、直线加速器部分。通过生成加速轨道图来检查几何形状。无需设置全部 20 个通道，3-4 个通道就足以确定模拟的有效性并评估要执行的各种参数调整以使其发挥作用。

(b) 检查光学元件的横向稳定性。

(c) 加速 6D 束。检查其参数的演变：能量、横向和纵向相空间。

#heading(level: 2, outlined: true, bookmarked: true)[6.4　本章习题解答：微加速器]

#exer("6.1", [打造经典的 微加速器])

(a) 经典的 microtron，输入数据文件。

#tabimg("6.3", [仿真输入数据文件 microtron\_one360degDipole.dat。使用 DIPOLE 对偶极磁场进行分析建模。该文件定义了后续问题中 INCLUDE 的标签（LABEL1 类型 \[21, 第 7.7 节\]）\#S\_pi微加速器Sector 和 \#E\_pi微加速器Sector。它还加速在参考轨道附近发射的单个粒子], "figures/tab_6_2.jpg", width: 87.6%)

根据表 6.2 给出的 microtron 参数，得到表 6.3 结果的仿真输入文件。特别是，

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在OBJET下发射单个粒子；根据其几何定义\[21，图9\]，其发射半径取为（图6.4）DIPOLE发挥作用的必要条件；],
    [•], [DIPOLE 中的积分步长远小于$upright("cal")(C)_1 = 2 lambda_(upright("rf")) = 21.4$ cm，以确保运动方程的精确数值积分；],
    [•], [CAVITE 下的能量增益为（式（6.7）与 $l = m - l = 1$）$Delta E = E_0 + E_i lt.tilde 2 E_i$；],
    [•], [REBELOTE\[IPASS $= 9$\]保证10转加速周期；],
    [•], [另外：增加弱场指数（式（3.11），保证垂直运动稳定性。该值取自经典回旋加速器第 3 章，练习 3.6，即，这个值足够小，一般微加速器式（6.1）–6.8仍然保持，有边际扰动。注意k是相对于定义的偶极子的中心，因此旋转一周的磁场不均匀；],
    [•], [添加边缘垂直运动（$Z_0 = 0.1$ mm），用于监控垂直聚焦。它足够小，使得粒子的轨迹仅略微偏离中平面中的参考加速轨道。因此，该轨迹仍可用于根据理论式（6.1）–6.8 检查射线追踪结果。],
  )
]

#eqblock($
0 < Y_0 < upright("cal")(C)_1 / pi = 2 lambda_(upright("rf")) / pi arrow.r.double 0 < Y_0 < 6.8 thin upright("cm")
$)

#eqblock($
k = R_0 / B_0 frac(partial B_y, partial R)|_(R = R_0 thin y = 0) = - 0.03
$)

#fig("6.4", [在微加速器操作的经典回旋加速器磁体中从 0.4 到 9.5 MeV 加速轨道], "figures/fig_6_3.jpg", width: 86%)

输入数据文件（表 6.3）设置为对在参考轨道附近发射的单个粒子进行 10 圈跟踪。由此产生的加速轨道，从注入能量到提取能量，如图 6.4 所示。轨道周长和能量对匝数的依赖性如图 6.5 所示，并与理论进行了比较。 图 6.6 和 6.7 显示了加速轨道沿线经历的场和坐标。

#fig("6.5", [轨道周长（方形标记）和能量（圆）对匝数的依赖性，来自射线追踪，从 ZGOUBI.fai \[21，第 8.2 节\] 读取的数据。实线：理论，分别为式（6.2）和6.5。注意：如果场索引 k 设置为零，轨道长度会更接近理论长度], "figures/fig_6_4.jpg", width: 86%)

#fig("6.6", [磁场在横向场指数的影响下沿加速轨道变化，但变化幅度很小，因此与射频电压保持近乎同步], "figures/fig_6_5.jpg", width: 86%)

#fig("6.7", [加速粒子在 10 圈内的水平（红色，快速振荡）和垂直（蓝色，慢速振荡）坐标], "figures/fig_6_6.jpg", width: 86%)

(b) 6D 束的加速。

仿真文件如表 6.4 所示。可用变量中的一个或另一个或多个： RF 系统参数（CAVITE 下的同步相位和电压）；初始束条件（通过MCOBJET下坐标$s_0$的注入阶段，注入能量）；偶极场，需要调整以最大化传输。

#tabimg("6.4", [用于 6D 束加速的模拟输入数据文件。 CAVITE\[IOPT $= 2$\] 用于加速，考虑 RF 相位运动], "figures/tab_6_3.jpg", width: 90%)

这个优化练习留给读者。一种可能性是开发或使用现有算法来进行束流转向和纵向运动。也可以使用蛮力方法，包括扫描变量，目的是最大化传输的粒子数量，并具有适当的最终能量。 ZGOUBI的FIT程序也可以采用，它允许诸如粒子最终坐标之一或另一个的平均值（FIT\[IC $= 3$\]）\[21\]等约束，包括它们的动量。可以在相关的 ZGOUBI 源子例程 ff.f \[22\] 中添加更多适合这种特定类型问题的约束。

#exer("6.2", [建造 100 MeV 跑道型微加速器])

设置此模拟并检查它，留给读者。上一个练习的输入数据文件（表 6.3）可用作再循环路径中分离 DIPOLE 的起点。

设置该 RTM 光学参数的指南可在 \[23, 第 3.1 节\] 中找到。

对于在单个作业中从头到尾进行此类再循环器模拟，采用 GOTO 关键字是一个好主意。在这种情况下，GOTO 用于将波束切换到适当的子系统（即返回直线、180$""^compose$ 偶极子、直线加速器）。在这种情况下，可能需要使用 FINISH 来结束作业（END 在这种情况下可能不起作用）。当出现在这些子系统中时，AUTOREF 也可用于使束流居中。

使用这些关键字设置输入数据文件的指南可以在 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/didacticExercises/LR-eRHIC/ 文件夹中的现有完整再循环直线加速器模拟、能量回收直线加速器 (ERL)、12 次向上 11 次向下找到。此 ERL 模拟基于关键字

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [REBELOTE\[IOPT $= 1$\] 结合 GOTO\[PASS\#\] 和 GOTO\[GOBACK\] 将波束切换到适当的子系统（返回环路、扩展器、组合器和直线加速器），],
    [•], [REBELOTE\[IOPT $= 1$, LMNT $=$ DRIFT\[DltaPhase\]\] 在直线加速器入口处按 pi 翻转 RF 相位，以便从第 14 号通道开始进行能量回收，],
    [•], [大量使用 INCLUDE，以便为循环通道、扩展器、组合器和直线加速器提供单独的数据文件，这具有简化主输入数据文件的优点，],
    [•], [FINISH，结束作业，代替在此上下文中不能使用的 END。],
  )
]

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [V.I. Veksler: Proc. USSR Acad. Sci. 43, 346 (1944); J. Phys. USSR 9, 153 (1945)])

#bibitem("2", [S.P. Kapitsa, The microtron and areas of its application. Translated from Atomnaya Énergiya 18(3), 203–209 (1965)])

#bibitem("3", [P. Lidbjörk, The microtron, in CERN Accelerator School, Fifth General Accelerator Physics Course, Proceedings, University of Jyväskylä, Finland, 7–18 September 1992, vol. 2. Report number: CERN-94-01, CERN-YELLOW-94-01. http:\//cds.cern.ch/record/235242/files/CERN-94-01-V2.pdf. Figure 7.18: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("4", [W.J. Henderson, H. Le Caine, R. Montalbetti, A magnetic resonance accelerator for electrons. Nature 162, 699–700 (1948). https:\//doi.org/10.1038/162699a0])

#bibitem("5", [E. Brannen, H. Froelich, Preliminary operation of a four-sector racetrack microtron. J. App. Phys. 32, 1179 (1961)ADShttps:\//doi.org/10.1063/1.1736192])

#bibitem("6", [C. Hori, et al., Optical design of AVF weak-focusing accelerator, in TUP036, Proceedings of the 22nd International Conference on Cyclotrons and Their Applications, Cape Town, South Africa (2019), pp. 242–244. https:\//accelconf.web.cern.ch/cyclotrons2019/papers/tup036.pdf])

#bibitem("7", [A.P. Grinberg, The microtron. Soviet Physics Uspekhi 4(6), 857–879 (1962). https:\//doi.org/10.1070/PU1962v004n06ABEH003391ADS])

#bibitem("8", [M. Dehn, K. Aulenbacher, R. Heine, et al., The MAMI-C accelerator. Eur. Phys. J. Spec. Top. 198, 19 (2011). https:\//doi.org/10.1140/epjst/e2011-01481-4. https:\//www.blogs.uni-mainz.de/fb08-nuclear-physics/accelerators-mami-mesa/the-mainz-microtron/])

#bibitem("9", [T. Hori, Ten years of compact synchrotron light source AURORA, in WEP55, Proceedings of the 1999 Particle Accelerator Conference, New York (1999). https:\//accelconf.web.cern.ch/p99/PAPERS/WEP55.PDF])

#bibitem("10", [Nadji, et al., Status of SESAME project. Proceedings of PAC09, Vancouver, BC, Canada WE5RFP022. https:\//accelconf.web.cern.ch/PAC2009/papers/we5rfp022.pdf])

#bibitem("11", [W.H.C. Theuws, et al., The 75 MeV racetrack microtron Eindhoven, in Proceedings of the Linac 96 Conference. https:\//accelconf.web.cern.ch/l96/PAPERS/MOP18.PDF])

#bibitem("12", [Y.U. Jeong, Compact terahertz free-electron laser as a users facility, in Proceedings of APAC 2004, Gyeongju, Korea. Fig. 6.3: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("13", [R. Hajima, et al., Compact gamma-ray source for non-destructive detection of nuclear material in cargo. THPS098, in Proceedings of IPAC2011, San Sebastián, Spain. https:\//accelconf.web.cern.ch/IPAC2011/papers/thps098.pdf])

#bibitem("14", [R.J. Abrams, et al., Compact, microtron-based gamma source, in THPMR052, Proceedings of IPAC2016, Busan, Korea. https:\//accelconf.web.cern.ch/ipac2016/papers/thpmr052.pdf])

#bibitem("15", [W.H.C. Theuws, et al., Continuous electron-energy variation of the Eindhoven racetrack microtron, in 17th IEEE Particle Accelerator Conference (PAC 97). https:\//accelconf.web.cern.ch/pac97/papers/pdf/7W020.PDF])

#bibitem("16", [H.R. Frœlich, J.J. Manca, Performance of a multicavity racetrack microtron. IEEE Trans. Nucl. Sci. (Proceedings of PAC75) NS-22(3) (1975). https:\//accelconf.web.cern.ch/p75/PDF/PAC1975\_1758.PDF])

#bibitem("17", [G. Leleux, et al., Synhrotron radiation perturbations in long beam lines, in Proceeding of the PAC 1991 Accelerator Conference, May 6–9, 1991 San Francisco, California, USA. https:\//accelconf.web.cern.ch/p91/PDF/PAC1991\_0517.PDF])

#bibitem("18", [D.R. Douglas, et al., Control of synchrotron radiation effects during recirculation, in IPAC2015, Richmond, VA, USA. https:\//accelconf.web.cern.ch/IPAC2015/papers/tupma035.pdf])

#bibitem("19", [B.J. King, Further studies on the prospects for many-TeV muon colliders, inProceedings of the PAC 2001 Accelerator Conference, 18–22 Jun 2001, Chicago, IL, USA. https:\//accelconf.web.cern.ch/p01/PAPERS/RPPH314.PDF])

#bibitem("20", [M. Benedikt, F. Zimmermann, Status of the future circular collider study, in Proceedings of RuPAC2016, St. Petersburg, Russia. https:\//accelconf.web.cern.ch/rupac2016/papers/tuymh01.pdf])

#bibitem("21", [F. Méot, Zgoubi users’ guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("22", [https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/zgoubi/ff.f])

#bibitem("23", [P. Lidbjörk, The microtron, in CERN Accelerator School, Fifth General Accelerator Physics Course, Proceedings, University of Jyväskylä, Finland, 7–18 September 1992, vol. 2. Report number: CERN-94-01, CERN-YELLOW-94-01. http:\//cds.cern.ch/record/235242/files/CERN-94-01-V2.pdf])
