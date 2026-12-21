#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 4 章　相对论回旋加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍 AVF（方位变场）、等时相对论回旋加速器以及模拟练习所需的理论材料。简要回顾历史背景，然后是基于第 3 章中引入的回旋加速器概念的进一步基本理论考虑，包括托马斯聚焦和AVF回旋加速器、正聚焦指数、等时光学、分离扇形回旋加速器、AVF回旋加速器中的自旋动力学。

  Thomas 聚焦和 AVF 回旋加速器，

  正聚焦指数，

  等时光学，

  分离扇形回旋加速器，

  自旋动力学。

  模拟练习使用之前遇到的光学元件和关键词：分析场建模 DIPOLE、TOSCA（在使用场图的情况下优先）、CAVITE 加速、SPNTRK 解决自旋运动、FAISCEAU、FAISTORE、FIT 等。练习进一步发展径向和螺旋扇形磁体、边缘聚焦和颤振、等时光学、分离扇形环回旋加速器及其在 DIPOLE、DIPOLES 和其他中的建模CYCLOTRON 关键字功能。
]

#heading(level: 2, outlined: true, bookmarked: true)[4.1　引言]

等时回旋加速器目前有数千台在运行，每年生产数十台。应用主要包括放射性同位素的生产、质子治疗（图 4.1）、加速器驱动系统的高功率束、二次粒子束生产（图 4.2）等 \[1\]。该技术及其应用受到低温和高场的促进，进一步实现了紧凑性（图 4.1）以及最高的梁刚度（图 4.3）。

#fig("4.1", [PSI 的 COMET 质子治疗回旋加速器。 250 MeV、500 nA、4 扇区等时 AVF 回旋加速器。螺旋磁极增强轴向聚焦。直径 3 m 的超导线圈提供偶极场 \[2\]], "figures/fig_4_0.jpg", width: 86%)

#fig("4.2", [PSI 590 MeV 环形回旋加速器可提供 1.4 MW 质子束。加速需要$tilde.op #h(-0.17em) #h(-0.17em) 180$圈；提取效率为$> 99.99$%；总直径为15 m。束流用于产生二次中子和μ子束 \[3\]], "figures/fig_4_1.jpg", width: 86%)

#fig("4.3", [RIKEN K2500，超导线圈，分扇区，8,300吨环形回旋加速器\[4\]。偶极场为3.8 T，刚度8 T m，直径18.4 m。束流注入半径为3.56 m，引出半径为5.36 m。回旋加速器是放射性离子束加速器综合体的一部分], "figures/fig_4_2.jpg", width: 86%)

回旋加速器技术的发展（导致 20 世纪 30 年代末的 AVF 创新）的起源是经典回旋加速器的能量限制，为几十 MeV/核子 (第 3 章)。后者的轴向聚焦是由于电磁体磁极之间的宽间隙中引导场随半径缓慢减小而产生的。该负场指数$- 1 < k < 0$（式（3.11），3.12）导致径向和轴向周期稳定性（式（3.18））。等时性要求场随半径增加，即场指数$k > 0$，这是$B ( R ) prop gamma ( R )$（第 4.2 节）。L.H. Thomas于1938年提出的AVF概念#footnote[Thomas-BMT 自旋运动微分方程的 L.H. Thomas，八年前《自然》杂志文章的作者 \[7\]。];\[5\]（图4.4），解决了问题：只要场调制参数$F > beta gamma$，AVF就需要轴向周期稳定性。 (第 4.2.1 节)。径向增加的场引起的垂直散焦效应通过 AVF 的聚焦效应在 1954 年被进一步引入\[8\]以增加轴向聚焦，因此允许更大的 k 和更高能量的等时加速度 (第 4.2.2 节)，直到 1950 年代末。 3.4），托马斯的概念得以实现并导致实际实现#footnote[例如，1959年代文献\[10\]，回旋加速器和同步回旋加速器，关于工程方面，“此外，没有考虑AVF回旋加速器，因为这种类型都没有达到高级设计阶段”。]; \[9, 10\]，而经典回旋加速器则倾向于退出场景（图 3.4）。从偏振离子源诞生的那一刻起，偏振离子束就成为了景观的一部分。可用\[11\]。

#fig("4.4", [4周期AVF回旋加速器设计（文献\[5\]之后）。左：中平面方位角调制场。右图：围绕回旋加速器的封闭轨道具有方位变化的曲率，山上曲率较大，山谷中曲率较弱], "figures/fig_4_3.jpg", width: 86%)

分离扇形法是在 20 世纪 60 年代初发展起来的，例如今天的高功率 PSI 590 MeV 螺旋扇形回旋加速器（图 4.2），于 1974 年投入运行，及其喷射器-II，径向扇形设计（图 4.5）。分离的扇形偶极子之间的无铁区域为多个高 Q 值射频谐振器提供了空间，从而在提取时实现更大的匝间距，从而实现更高效率的提取系统，从而获得更高的束流，以及插入束流仪器。回旋加速器能量随后增加，达到目前的近 GeV 范围。低温技术于 20 世纪 60 年代初在密歇根州立大学超导线圈 K500 回旋加速器#footnote[$K = E thin A / Z^2$，其中 A 为质量数，Z 为电荷数，是等效质子能量的度量，在本例中为 500 MeV。]; \[12\] 中引入。超导技术可实现更高的场强和更小的尺寸，今天 RIKEN 的 K2500 SRC 达到了顶峰（图 4.3 和表 4.1）。

#fig("4.5", [PSI 注入器 II，四个独立的径向扇区，0.87 MeV 注入能量，在大约 100 圈内将质子加速到 72 MeV \[6\]。漂移包括 50.7 MHz 加速射频系统和平顶腔。注射是从顶部中央区域进行的], "figures/fig_4_4.jpg", width: 86%)

#tabcap("4.1")[AVF 与同能量 72 MeV 的分体扇形回旋加速器的比较，即以前的 AVF 注入器和现在的 PSI 高功率回旋加速器注入器 II，文献\[11，第 126 页\]]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (15fr, 3fr, 10fr, 11fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], [AVF], [分离扇区],
    [注入能量], [keV], [ 14 ], [ 870 ],
    [提取能量], [MeV], [ 72 ], [ 72 ],
    [束流], [毫安], [ 0.2 ], [ 1.6 ],
    [磁铁], [], [单偶极子], [4 个扇区],
    [重量], [吨], [ 470 ], [ $4 times 180$ ],
    [偶极子间隙高度], [毫米], [ 240–450 ], [ 35 ],
    [ $⟨B⟩$; $B_(upright("max"))$ ], [T], [ 1.6; 2 ], [ 0.36; 1.1 ],
    [射频系统], [], [180$""^compose$迪斯], [2 个谐振器],
    [加速电压], [kV], [ $2 times 70$ ], [ $4 times 250$ ],
    [射频], [兆赫], [ 50 ], [ 50 ],
    [归一化束流发射度，水平；垂直。], [$pi mu$m], [ 2.4; 1.2 ], [ 1.2; 1.2 ],
    [波束相位宽度], [度], [ 16–40 ], [ 12 ],
    [能量传播], [ % ], [ 0.3 ], [ 0.2 ],
    [提取时旋转分离], [毫米], [ 3 ], [ 18 ],
    table.hline(stroke: 0.7pt),
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[4.2　基本概念与公式]

质量随能量增加会导致经典回旋加速器失去同步，而轴向周期运动稳定性所需的负场指数（引导场随半径减小）会增加这种影响。相反，等时性，即常数 $omega_(upright("rev")) = q B / gamma m_0$，给定轨道半径 $R = beta c / omega_(upright("rev"))$，导致正指数

#eqn("4.1", $
k = R / B frac(partial B, partial R) = beta / gamma frac(partial gamma, partial beta) = beta^2 gamma^2
$)

要求k跟随能量增加：不能满足弱聚焦条件$- 1 < k < 0$，失去横向周期稳定性。

等时性要求公转周期$T_(upright("rev")) = 2 pi gamma m_0 / q B$ 与动量无关；在这种情况下，对该表达式进行微分可得出径向场依赖性

#eqn("4.2", $
B ( R ) = B_0 / gamma_0 gamma ( R )
$)

与 $B_0$ 和 $gamma_0$ 一些参考条件，

这导致 H.A. Bethe 和 M.E. Rose 在 1938 年得出结论：“……建造比现有回旋加速器更大的回旋加速器似乎毫无用处……半径 37 厘米的加速室将足以产生 11 MeV 能量的氘核，这是可能的最高能量……”\[13\]。还有《金融时报》 Cole 评论道，“如果你在 20 世纪 40 年代读研究生，这种不等式 \[$- 1 < r ( d B / d r ) / B < 0$\] 就是加速器理论讨论的终结”\[14, 第 1.4 节\]。

#heading(level: 3, outlined: true, bookmarked: true)[4.2.1　托马斯聚焦]

经典的回旋加速器方法假定场的旋转对称性，而 1938 年的一份出版物指出：“\[...\] 磁场随角度的变化，\[...\] 数量级为 v/c；加上 Bethe 和 Rose 的相对量 $1 / 2 v^2 / c^2$ 几乎径向增加；给出了处于共振且不散焦的稳定轨道”\[5\]。换句话说，适量的AVF（图4.4）补偿了由于磁场随半径增加而产生的轴向散焦（式（4.2））。方位角场调制和径向增加可以通过磁极整形来获得，如图4.6所示。

#fig("4.6", [AVF 回旋加速器中的极整形，电子模型，此处 \[15\]。聚焦模式为 FfFfFf，强（丘陵区域）和弱（山谷）径向聚焦的交替 \[16\]], "figures/fig_4_5.jpg", width: 86%)

#heading(level: 4, outlined: true, bookmarked: true)[方位角场调制与颤动]

$2 pi / N$周期性轴对称和场调制的简单方法可以假设正弦方位角形状因子

#eqn("4.3", $
upright("cal")(F) ( theta ) = 1 + f sin ( N theta )
$)

例如，图 4.4 就是这种情况。因此，中平面场可以表示为以下形式

#eqn("4.4", $
B ( R thin theta ) = B_0 upright("cal")(R) ( R ) upright("cal")(F) ( theta )
$)

与 $upright("cal")(R) ( R )$ 径向依赖性。轨道曲率沿着$frac(2 pi, N)$周期轨道变化，这需要区分局部聚焦指数$n = frac(rho ( s ), B ( s )) frac(d B, d rho)$和几何指数k（式（4.1），决定波数的全局量（式（4.6））。可以引入“颤振”因子来量化方位角调制的影响聚焦场，

#eqn("4.5", $
F = (frac(< ( upright("cal")(F) - < upright("cal")(F) > )^2 >, < upright("cal")(F) >^2))^(1 / 2) arrow.r^(h a r d\
e d g e) (R / rho - 1)^(1 / 2)
$)

其中$< * > = integral.cont ( * ) thin d theta / 2 pi$。如果轨道的扇形（即其在 R 附近的偏移）幅度较小，则 $R approx rho$ ，并且考虑到等时性条件（式（4.1）），波数的近似值可写为

#eqn("4.6", $
nu_R approx sqrt(1 + k) =^(upright(i s o c h r .)) gamma thin #h(2em) nu_y approx sqrt(- k + F^2) =^(upright( i s o c h r .)) sqrt(- beta^2 gamma^2 + F^2)
$)

因此，水平波数在加速过程中增加，与能量呈线性关系，而在没有对策的情况下，轴向波数将减少 - 参见第 4.2.2 节。另一个属性是

#eqn("4.7", $
nu_R^2 + nu_y^2 = 1 + F^2 arrow.r^(h a r d\
e d g e) R / rho
$)

颤振允许设计$- k + F^2 > 0$（而$k > 0$），从而确保轴向运动的周期性稳定性。在正弦方位角场调制的假设中（式（4.3） 有 $F = f / sqrt(2)$ 且

#eqn("4.8", $
nu_y approx sqrt(- k + f^2 / 2) thin #h(2em) nu_R^2 + nu_y^2 = 1 + f^2 / 2
$)

偏离动量轨道

旋转对称场中的色散函数$D = delta x / thin delta p / p$（式（3.20） 的形式为$D = frac(R_0, 1 + k)$。给定等时条件$k = beta^2 gamma^2$，可以写成

#eqn("4.9", $
D = R / gamma^2
$)

另一种方法在于考虑等时条件$2 pi R / beta c = T_(upright("rev"))$，一个常数，得到$frac(d R, R) = frac(d beta, beta) = 1 / gamma^2 frac(d p, p)$。

AVF 建模

第 14.3.3 节（式（14.11），14.15）中讨论了超越式（4.3）简单正弦调制的方位角调制数值方法。它提供了整个束流偏移区域的$upright("cal")(F) ( theta )$建模，可能包括R依赖性$upright("cal")(F) ( R thin theta )$。该方法确保了相邻磁扇区之间$upright("cal")(F) ( R thin theta )$及其衍生物的连续性。在模拟练习中会用到它。

楔形聚焦

在弯曲扇区的入口和出口区域，闭合轨道与等场线成一定角度，这会导致“楔形聚焦”，如图 4.7 所示的效果：在 AVF 配置的情况下，正楔角$epsilon$，径向聚焦减小，而偏离中面粒子速度矢量与楔形区域中场的方位角分量的角度导致轴向聚焦。

#fig("4.7", [60 度弯曲扇区确保闭合轨道（曲率中心位于 O）的 120 度弯曲。这会导致山谷和丘陵之间的过渡区域出现楔角（按照该配置的惯例，$epsilon > 0$），从而导致径向聚焦（实线入射轨迹，与虚线轨迹相比）的减少，以及在轨迹角对方位角场分量的影响下轴向聚焦的减少], "figures/fig_4_6.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[4.2.2　螺旋扇形]

螺旋扇形几何结构于 1954 年在固定场交变梯度加速器 (FFAG) 研究背景下引入\[8\]，并在回旋加速器中得到应用（如 PSI 的 COMET 回旋加速器，图 4.1）。螺旋边缘（图 4.8）导致更强的轴向聚焦（式（4.12） 与径向扇区（式（4.6））相比，它还允许楔角随半径增加，因此保持对 k(R) 增加的适当补偿（式（4.1）。在螺旋扇区弯曲中，楔角在扇区的一侧为正，在另一侧为负（图 4.8），具有全局与径向扇区中的周期性场调制类似的方法（式（4.3））中，螺旋扇区 AVF 的便捷方法使用方位角形状因子。

#eqn("4.10", $
upright("cal")(F) ( R thin theta ) = 1 + f sin [N (theta - tan ( zeta ( R ) ) ln R / R_0)]
$)

螺旋角 $zeta ( R )$ 是半径 R 的增函数，而中平面场现在写成以下形式

#eqn("4.11", $
B ( R thin theta ) = B_0 thin upright("cal")(R) ( R ) thin upright("cal")(F) ( R thin theta )
$)

#fig("4.8", [螺旋扇形偶极子的几何参数。环的中心位于 O，$zeta$ 是螺旋角（随半径增大），$epsilon$ 是楔角。在硬边场模型中，扇区内部的恒定场线是半径为R的圆弧；因此曲率半径$rho$沿着偶极子的闭合轨道变化], "figures/fig_4_7.jpg", width: 86%)

R 处的局部磁体边缘几何形状满足$r = r_0 exp ( theta / tan ( zeta ) )$，即以环中心为中心的对数螺旋线，以及螺旋边缘的切线与环半径之间的角度$zeta$（图 4.8）。这导致颤振项对轴向波数的贡献更大，

#eqn("4.12", $
nu_y approx sqrt(- k + F^2 ( 1 + 2 tan^2 zeta ))
$)

随着场索引 k 随 R 增加以确保等时性（式（4.1）），螺旋角随之保持$- k + F^2 ( 1 + 2 tan^2 zeta ) > 0$。这里的限制是可实现的最大螺旋角，显然是$zeta arrow.r 90$ 度。

作为示例，在 TRIUMF 回旋加速器中，$zeta$ 在 500 MeV 区域达到 72 度（在 100 MeV 区域从零开始），而$1 + 2 tan^2 zeta$ 增加到 20（在 100 MeV 区域从 1 开始）并补偿低$F < 0.07$（低于$F = 0.3$）。在 PSI 590 MeV 回旋加速器$zeta$ 达到外半径上的$35^o$。大多数几十 MeV 的等时回旋加速器都使用螺旋扇区，以受益于更有效的轴向聚焦 \[16\]。

有关螺旋扇区及其数值模拟的更多信息，请参阅标度 FFAG 章节 (第 10.2.2 节)。

#heading(level: 3, outlined: true, bookmarked: true)[4.2.3　等时性]

在等时性假设下，公转角频率满足$omega_(upright("rev")) = c beta ( gamma ) / R ( gamma ) = upright("constant")$。轨道半径$R_(upright(oo)) = c / omega_(upright("rev"))$渐近达到$beta = v / c = R / R_(upright(oo)) arrow.r 1$。就射频和谐波数而言，

#eqn("4.13", $
R_(upright(oo)) = h c / omega_(upright("rf"))
$)

给定$B R_(upright(oo)) = gamma m_0 c / q$并使用$gamma = (1 - ( R / R_(upright(oo)) )^2)^(- 1 / 2)$，场的径向相关性可以用$R_(upright(oo))$来表示，即，

#eqn("4.14", $
B_0 upright("cal")(R) ( R ) = gamma B_0 = B_0 / sqrt(1 - ( R / R_(upright(oo)) )^2) #h(2em) upright("with") B_0 = frac(m_0 omega_(upright("rev")), q) = m_0 / q omega_(upright("rf")) / h
$)

并随着$R arrow.r R_(upright(oo))$ 走向无穷大。以质子为例，$m_0 / q = 1.6726 times 10^(- 27) [ upright("kg") ] thin / thin 1.6021 times 10^(- 19) [ C ] approx 10^(- 8)$、$B R_(upright(oo)) [ T thin m ] = gamma m_0 c / q approx 3 gamma$。假设例如在上场值$B = 1.64$ T 的区域中存在上$gamma = 1.64$ (600 MeV)，即可获得$R_(upright(oo))$ 的典型值，从而产生$R_(upright(oo)) approx 3$ m。

径向场

从方程 4.14 可以得出 式（4.4）, 4.11 的径向场形状因子可以写成

#eqn("4.15", $
upright("cal")(R) ( R ) = (1 - (R / R_(upright(oo)))^2)^(- 1 / 2)
$)

一种可能的方法是使用 $upright("cal")(R) ( R )$ 的泰勒展开式（在该级数收敛半径的限制内），即

#eqn("4.16", $
upright("cal")(R) ( R ) = 1 + 1 / 2 (R / R_(upright(oo)))^2 + 3 / 8 (R / R_(upright(oo)))^4 + 5 / 16 (R / R_(upright(oo)))^6 + . . .
$)

$R / R_(upright(oo))$ 多项式中的系数是场指数及其导数，它们可以作为进一步细化等时性的起点，包括例如方位角场形状因子$upright("cal")(F) ( R thin theta )$（式（4.3），4.10）的副作用。

AVF 回旋加速器中的径向场指数 k(R) 设计为满足等时性条件 (式（4.1）)。然而，将加速周期内的 RF 相位滑移降低到远低于$plus.minus pi / 2$，需要轨道偏移区域上的场值的公差低于$10^(- 5)$。这种严格的约束需要极点加工、匀场和其他校正线圈策略以满足式（4.1）。

加速快

固定场和固定射频允许快速加速，主要限制是环周围可以施加的电压量。例如，在 PSI 590 MeV 环形回旋加速器中，每匝电压达到 4 MV，其中束团在不到 200 匝的时间内从 72 MeV 加速到 590 MeV。

有害共振，包括“沃金肖共振”$nu_R = 2 nu_y$为$nu_R approx gamma$，而轴向波数跨度为$nu_y approx 1$–$tilde.op$1.5。这种耦合共振可能会导致垂直束流尺寸的增加和随后的粒子损失，快速交叉可以减轻这种影响。

快速加速可提高提取效率，因为匝间距 dR/dn 与每匝能量增益成正比 (第 4.2.4 节)。

#heading(level: 3, outlined: true, bookmarked: true)[4.2.4　回旋加速器引出]

提取隔片所在的最后两圈之间的最小径向距离由束流损耗容差决定，在某些情况下（例如高功率束流）可能很紧，在 $10^(- 4)$ 范围或更小。空间电荷尤其重要，因为它增加了能量扩散，从而增加了束团的径向范围。在相对论性回旋加速器中，两个连续匝之间的间隔满足

#eqn("4.17", $
Delta R approx frac(gamma, gamma + 1) frac(Delta E, E) R / nu_R^2
$)

与 $Delta E$ 每转有效加速度。这表明提取时更大的匝间距是由于环尺寸增加造成的。事实上，尺寸是小型回旋加速器强度的限制。它还表明，通过将径向波数移近$nu_R = 1$，可以提高提取效率。

#heading(level: 3, outlined: true, bookmarked: true)[4.2.5　共振自旋运动]

在经典回旋加速器偶极子的准均匀、准垂直场 $arrow(B) approx arrow(B)_y$ 中，安静地自旋，围绕矢量 $arrow(omega)_(upright("sp")) upright("parallel") arrow(B)$ 进动（式（3.30），当粒子速度完成一个$2 pi$ 绕环进动 (第 3.2.5 节) \[17\]。

由于强径向场指数（式（4.1）和方位角场调制（式（4.3），4.10）），在 AVF 回旋加速器中可能会发生更多情况：方位角和径向场分量$B_(upright(theta))$和$B_R$在中平面外不为零， $arrow(B) ( R thin theta thin y )$ 可能会以显着的方式局部偏离垂直方向，并且局部进动矢量 $arrow(omega)_(upright("sp")) ( R thin theta thin y )$ 也会周期性变化，因为粒子绕中位平面经历周期性垂直运动（以自旋调谐 $nu_(upright("sp")) = G gamma$ 为特征），如果两个运动的频率重合，则出现式（3.33）和周期性扰动场分量（以轴向波数$nu_y$、式（4.6）、4.12为特征）。该条件可以用以下形式表示。

#eqn("4.18", $
nu_(upright("sp")) plus.minus nu_y = i n t e g e r quad upright("or, equivalently") quad G gamma = i n t e g e r plus.minus nu_y
$)

自旋进动轴$arrow(omega)_(upright("sp"))$远离垂直方向（例如在$G gamma$变化的加速过程中），最终到达共振的中平面\[18，第 3.6 节\]。

现在考虑一个离子束，远离任何去极化共振。它的偏振是$⟨S_(upright("y"))⟩$，自旋在垂直方向上的投影的平均值。如果在加速过程中穿过去极化共振，则初始偏振（共振的远上游；指数 i）和最终偏振（共振的远下游；指数 f）满足 Froissart-Stora 定律 \[19\]，

#eqn("4.19", $
⟨S_(upright("y"))⟩_f / ⟨S_(upright("y"))⟩_i = 2 e^(- pi / 2 frac(| epsilon.alt_R |^2, a)) - 1
$)

，其中$| epsilon.alt_R |$是共振强度：去极化场强度的度量，其计算将在下一章中讨论； a 是共振穿越速度，

#eqn("4.20", $
a = G frac(d gamma, d theta) plus.minus frac(d nu_y, d theta)
$)

Froissart-Stora 公式表明，如果缓慢地穿过共振（$a arrow.r 0$），$⟨S_(upright("y"))⟩_f / ⟨S_(upright("y"))⟩_i arrow.r - 1$：自旋静静地跟随进动轴的翻转运动，极化被翻转并保留。如果交叉速度快（$a arrow.r oo$），$⟨S_(upright("y"))⟩_f / ⟨S_(upright("y"))⟩_i arrow.r 0$，偏振不受影响。中间的交叉速度会导致极化损耗：谐振后$lr(|⟨S_(upright("y"))⟩|)$最终变小。

#heading(level: 2, outlined: true, bookmarked: true)[4.3　练习]

练习 4.2–4.4 使用在 练习 4.1 中设计的场图来模拟 AVF 回旋加速器偶极子。请注意，它们可以使用 DIPOLE\[S\] 分析场模型来执行，如练习 4.5（类似的模拟可以参考练习 3.2，经典回旋加速器章节）。提醒一下，关于两种方法中的一种或另一种的兴趣：场图允许接近真实的场模型（例如测量的场图，或来自磁体计算机代码）；使用分析场模型可以在磁体参数方面提供更大的灵活性，例如可以使用匹配程序来优化磁体参数。

注意：这些模拟的一些输入数据文件可在 ZGOUBI SourceForge 存储库中找到，网址为

\[路径\]/branches/examples/book/ZGOUBIMaterial/cyclotron\_relativistic/

#exer("4.1", [建模 Thomas AVF 回旋加速器])

解：4.1。

在本练习中，受 Thomas 1938 年文章 \[5\] 的启发，构建了 2D 中平面场图。建图方法为练习 3.1，采用TOSCA\[MOD.MOD1=22.1\]关键字进行光线追迹，推导4周期AVF回旋加速器的光学参数。

(a) 构建$360^compose$ 中平面场$B_Z ( R thin theta )$ 的二维图，模拟图 4.4 的 4 周期托马斯回旋加速器中的场，假设如下：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [$B_Z ( R thin theta ) = B_0 [ thin 1 + f sin ( 4 ( theta - theta_i ) ) thin ]$（式（4.3），$theta_i$ 方位角的某个任意原点，待确定。提示：根据 $theta_i$ 值，闭合轨道可能与极半径成一定角度，如图 4.4 所示；在这种情况下TOSCA\[MOD.MOD1=22.1\] 需要非零的进出定位角 TE 和 TS，使用 KPOS 选项 \[20\] 来确定和说明；相反，正确选择 $theta_i$ 值可以实现更简单的 TE $=$ 0；],
    [•], [200 keV 半径上的平均轴向场$B_0 = 0.5$ T（后者$R_0 ( B_0 )$，待确定）、$B_Z > 0$ 和$0 < f < 1$ 调制。],
    [•], [任意场指数 k——一个好主意是在案例 $k = 0$ 中开始构建和测试 AVF；],
    [•], [极坐标系$( R thin theta )$如图3.17所示，覆盖R$=$1到100cm；取网格的径向增量$Delta R = 0.5$ cm，方位角增量$Delta theta = 0.5 thin upright("cm") / R_M$，以及$R_M$一些参考半径，例如$R_M = 50$ cm，位于地图边界之间的中间位置；],
    [•], [供 TOSCA 读取的场映射数据的适当 6 列格式，如下所示：],
  )
]

经典回旋加速器方法假设场旋转对称，而 1938 年的一份出版物指出：“

与 $theta$ 首先变化，R 在该列表中第二变化。 Z 是垂直方向（垂直于地图网格），因此在此 2D 网格中为 $Z equiv 0$。

提供$B_Z ( R thin theta )$ 在现场地图范围内的图表。

(b) 射线追踪一些以偶极子中心为中心的同心闭合轨迹，范围在 $10 lt.eq R lt.eq 80$ cm 内。提供 (O; X, Y) 实验室框架中这些同心轨迹的图，以及沿轨迹的场图。初始坐标可以使用 OBJET 定义，逐步光线跟踪过程中沿轨迹的粒子坐标可以通过在 TOSCA 下设置 IL $=$ 2 记录在 ZGOUBI.plt 中。

(c) 通过考虑 \[0.1,10\] cm 中的一些 $Delta s$ 值以及 200 keV 到几十 MeV 范围内的能量（考虑质子），检查积分步长对轨迹和飞行时间计算精度的影响。

(d) 绘制波数的能量或半径依赖性图。

(e) 根据颤振计算轴向波数的数值$nu_y$ (式（4.5）, 4.6)。与数值比较，发现差异：对 f $=$ 0.1, 0.2, 0.3, 0.6 重复 (d)，检查该差异的演变。

#exer("4.2", [设计等时 AVF 回旋加速器])

解：4.2。

(a) 在练习 4.1设计的AVF回旋加速器中引入半径相关场指数k(R)，以确保在三种不同调制情况下与R无关的旋转周期：f $=$ 0（无调制）、f $=$ 0.2和f $=$ 0.9。

通过计算作为动能 $E_k$ 或半径 R 的函数的旋转周期 $T_(upright("rev"))$ 来检查此属性。在常用图表上，将 $T_(upright("rev"))$ 和 $d T_(upright("rev")) / T_(upright("rev"))$ 显示为半径的函数，包括第四种情况以进行比较：B $=$ 常数 $=$ 5 kG。

(b) 提供波数能量依赖性图。

#exer("4.3", [在 AVF 回旋加速器中加速至 200 MeV])

解：4.3。

在此练习中，质子在 AVF 回旋加速器中被加速到超过 100 MeV：远远超出经典回旋加速器中达到的约 20 MeV 能量（参见练习 3.10）。

(a) 在练习 4.2设计的AVF回旋加速器中产生从0.2到100 MeV的质子加速循环。请注意，必须创建专用场图才能获得更高的最大能量 - 3 m 场图外半径即可工作。假设轴向聚焦的调制系数 f 一直到 300 MeV。假设采用双 Dee 设计，并且间隙中的峰值电压为 400 keV，请使用 CAVITE\[IOPT $=$ 7\] 进行加速，以考虑 RF 相位。

(b) 给出波数在加速范围内的能量依赖性图。

#exer("4.4", [Thomas 回旋加速器中的 Thomas-BMT 自旋进动])

解：4.4。

本练习使用练习 4.3的场映射和输入数据文件。使用 CAVITE\[IOPT $=$ 3\] \[20\] 消除了能量提升对 RF 相位的依赖性。考虑氦离子：使用 PARTICUL\[Name $=$ HELION\] 定义质量、电荷和 G 因子，以及 Thomas-BMT 微分方程积分所需的所有量 (式（3.30）.

(a) 通过扫描轴向波数，找到满足自旋运动共振条件（式（4.18））的$G gamma$值。

(b) 考虑一个具有非零轴向运动的粒子，因此它在绕行时会经历水平磁场分量。通过共振跟踪其自旋，取初始自旋垂直$arrow(S) equiv arrow(S)_Z$。提供 $S_Z$ 作为 $G gamma$ 或能量的函数的图表。

(c) 模拟一系列不同垂直运动幅度的共振交叉$Z_0$；生成这些共振交叉的图表$S_Z ( t u r n )$。

绘制比率$S_(upright("y,f")) / S_(upright("y, i")) ( Z_0 )$。从$S_(upright("y,f")) / S_(upright("y, i"))$系列与式（4.19）的匹配，可以看出共振强度随垂直偏移成比例变化。

(d) 对一系列不同的共振交叉速度重复 (c)（式（4.20），保持 $Z_0$ 不变。

表明此$S_(upright("y,f")) / S_(upright("y, i"))$系列可以与式（4.19）搭配。

#exer("4.5", [分离扇形回旋加速器中的等时性和边缘聚焦])

解：4.5。

本练习使用 DIPOLE 模拟 4 周期回旋加速器的 30 度扇形偶极子，并允许在偶极子 EFB 处处理场衰减范围。回旋加速器的配置通常是 PSI 72 MeV 注入器的配置（图 4.5）。 DIPOLE 允许径向场指数高达三阶 ($partial^3 B_Z / partial R^3$) \[20, 式（6.3.18）\]。然而，在问题（b）中，需要更高阶的指数来改善等时性，需要使用 DIPOLES \[20, 式（6.3.20）, 21\]。

考虑边缘场（参见第 14.3.3 节），

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [$lambda = 7$ cm 条纹范围（改变$lambda$ 会改变颤振，式（4.5），],
    [•], [$C_0 = 0.1455$、$C_1 = 2.2670$、$C_2 = - 0.6395$、$C_3 = 1.1558$ 和 $C_(upright("4")) = C_(upright("5")) = 0$，用于真实的场衰减模型。],
  )
]

(a) 此处假设$k = 0$。使用 DIPOLE 生成一个时期的模型。

生成几个不同刚性的一段时间内的闭合轨道图（可以使用 FIT 来找到它们），以及沿着这些轨道的场图。

(b) 在这个问题中，引入了适合确保能量独立旋转周期的中面磁场的R依赖性。此处使用 DIPOLES，因为它允许 $b_i$ 场指数达到更高阶，这是在整个能量范围内达到严格等时性所必需的。

假设偶极子半径 3.5 m 处的峰值场值 $B_0 = 1.1$ T。求能量为 72 MeV 时的平均轨道半径 R 和平均场 B（使得 $B R = p / q$）。

确定模型\[20, 式（6.3.19）\]中的一系列指标值$b_(upright(i = 1 thin n))$

#eqn("4.21", $
B_Z ( R thin theta ) = B_0 thin upright("cal")(F) ( R thin theta ) thin (1 + b_1 frac(R - R_0, R_0) + b_2 (frac(R - R_0, R_0))^2 + . . .)
$)

在能量范围 0.9–72 MeV 内，适当地使旋转周期最接近 R 无关（提示：使用 式（4.15） 的泰勒展开，并与 式（4.21） 中与 R 相关的因子进行识别。

(c) 使用$lambda$ 的值，同时使用适当的$b_i$ 值保持等时性。检查径向和轴向聚焦的演变 - OBJET\[KOBJ $=$ 5\] 和 MATRIX\[IORD $=$ 1, IFOC $=$ 11\] 或 TWISS，或 OBJET\[KOBJ $=$ 6\] 和 MATRIX\[IORD $=$ 2, IFOC $=$ 11\]，可用于获取波数。

从射线追踪试验中观察到 (i) $lambda$ 对径向聚焦的影响较弱（粒子坐标中的二阶效应）； (ii) 较大（较小）$lambda$ 值会导致较小（较大）颤动和较弱（较强）轴向聚焦（一阶效应）。注意：DIPOLE\[S\]中的积分步长必须与场衰减程度（$lambda$值）一致，以保证数值积分收敛。

(d) 对于$lambda$的某个合理值（通常约为磁隙的高度，例如几厘米），计算$F^2 = frac(⟨( B ( theta ) - < B > )^2⟩, < B >^2)$。检查$nu_y = sqrt(- beta^2 gamma^2 + F^2)$（式（4.6）。OBJET\[KOBJ $=$ 5\]和MATRIX\[IORD $=$ 1, IFOC $=$ 11\]的有效性可以是用于计算$nu_y$，或多圈射线追踪和傅立叶分析。

(e) 检查规则$F^2 arrow.r^(upright(h a r d e d g e)) R / rho - 1$（式（4.5），来自DIPOLES现场$B ( theta )$），给出该规则的理论证明。

#exer("4.6", [使用 CYCLOTRON 的 PSI 环形回旋加速器模型])

解：4.6。

表4.2中的模拟输入数据文件是基于使用CYCLOTRON，模拟八扇区PSI环形回旋加速器的一个周期并进行等时性工作。该文件是本练习的起点。

#tabimg("4.2", [模拟输入数据文件：八扇区PSI型回旋加速器的周期。数据文件设置用于扫描周期轨道，从半径 R $=$ 204.1171097 cm 到 R $=$ 383.7131468 cm，分 15 个步骤], "figures/tab_4_1.jpg", width: 90%)

(a) 拿着 ZGOUBI 用户指南，解释该模拟输入数据文件中数据的含义。

(b) 计算并绘制沿扇区的一些轨迹和场。提供该扇区的场密度图。

(c) 计算并绘制旋转周期的半径相关性。

(d) 场索引$b_1 thin b_2 thin . . .$旨在实现等时性； 4、$b_1 - b_4$在(a)和(b)中说明，它们是从PSI回旋加速器螺旋扇形磁场图数据中得出的。问题（c）证明这一小组索引会导致轨道等时性较差。

添加更高阶的索引，直到找到足够数量且具有适当值的索引，使 FIT 达到最终的等时性提高一个数量级。提供修订后的输入数据文件，其中包含更新的索引系列及其值。

#heading(level: 2, outlined: true, bookmarked: true)[4.4　本章习题解答：相对论回旋加速器]

#exer("4.1", [建模 Thomas AVF 回旋加速器])

(a) $360^compose$ AVF 回旋加速器偶极子的场图。

一个 Fortran 程序，geneAVFMap.f，如表 4.3 所示，构造所需的场分布图 $B_Z ( r thin theta )$，记录在名称geneAVFMap.out 下，供 TOSCA 关键字使用。保留极坐标网格（图 3.19），而不是笛卡尔网格，与回旋加速器磁体对称性一致。

#tabimg("4.3", [Fortran 程序，geneAVFMap.f，它生成$360^compose$ 中平面场图。该角度以及场振幅（$B_0 =$ 5 kG，$R_0 = 50$ cm，此处）及其调制（$f = 0.2$，此处）可以更改为任何其他值，可以考虑场索引（ak，此处设置为零）。生成的场图记录在geneAVFMap.out中，或者出于练习的目的以不同的名称记录，具体取决于f、k或AT值，例如geneAVFMap\_90deg\_f2\_k0.out、geneAVFMap\_360deg\_f9\_k0.out...], "figures/tab_4_2.jpg", width: 90%)

请注意以下事项：

(i) 场图方位角范围（在geneAVFMap 中设置为$360^compose$，表 4.3）可以更改，例如模拟 90 度扇区，用四个序列模拟完整的环。

(ii) 假设中面对称，(O;X,Y) 平面中的场是轴向的。在本练习的第一部分中，场取径向恒定：$k = 0$，因此式（4.11）中的$upright("cal")(R) ( R ) = 1$。

(iii) $B_Z ( R thin theta ) = B_0 [ thin 1 + f sin ( 4 ( theta - theta_i ) ) thin ]$ 中的方位角原点取于 $theta_i = pi / 2$，得出（表 4.3）

#eqblock($
B_Z ( R thin theta ) = B_0 [ thin 1 + f cos ( 4 theta ) thin ]
$)

有了这种余弦依赖性，并且$theta$覆盖$0 arrow.r 2 pi$，$360^compose$场图的入口和出口面将是最大场（山脊）的位置，因此，由于$2 pi / 4$圆柱由于场的对称性，闭合轨道垂直于这些入口面和出口面，因此产生 TE $=$ TS $=$ 0 作为 TOSCA 下的 KPOS 参数。在使用 90 度场图（$theta$ 覆盖 $0 arrow.r pi / 2$）的情况下，同样的属性也成立：沿山脊获取场图的入口面和出口面，即垂直于闭合轨道。

作为该场图计算的预期结果的指示，geneAVFMap 生成的文件的顶部和底部部分以 TOSCA\[MOD $=$ 22.1\] 吞咽所需的格式给出，如表 4.3 所示。 图 4.4 显示了如此获得的中平面场（它使用表 4.3 底部给出的 gnuplot 脚本）

(b) 同心轨迹。

表 4.4 中给出了具有不同刚度（此处为 4）的射线追踪轨迹的输入数据文件。计算分两步进行

(1) 第一步，FIT 找到给定刚度的周期坐标；请注意，对于第一步，包含 90 度场图（通过 Fortran 表 4.3 中的 $A T = 90$ deg 获得；并在后续练习中使用）；

(2) FIT完成后，第二步计算$360^compose$上的闭合轨迹；注意：这种双步操作是减少 ZGOUBI.plt 文件体积的一种方法，因为它仅在第二步写入，盎司闭合轨道已由 FIT 找到（注意：这可以在一步中完成，参见练习 4.2）。使用 REBELOTE\[IOPT=1\] 重复此过程以获得额外的刚性（即不同能量的额外轨道）。

#tabimg("4.4", [模拟输入数据文件 FieldMapAVFMag.inc：射线追踪一系列具有不同刚性、跨度为 200 keV–5 MeV 的离子。该文件还定义了光学段\#S\_AVFMag\_90d到\#E\_AVFMag\_90d，以供后续练习使用], "figures/tab_4_3.jpg", width: 90%)

在输入数据文件中找到以下关键字：

(i) OBJET：定义一个参考刚度（任意，取64.624444 kG cm，这里对应200 keV质子），并定义单个离子的初始坐标（场图框内初始半径$Y_0$，其他空间坐标为零；相对刚度D $= B rho / B O R O$),

(ii) TOSCA：读取场图和射线追踪； IL $=$ 2 标志导致 ZGOUBI.plt 中的粒子数据日志，在每个积分步骤$Delta s$之后，

(iii) FAISCEAU：在 ZGOUBI.res 执行列表中记录局部粒子坐标，

(iv) 系统：射线追踪完成后运行两个 gnuplot 脚本，第一个脚本绘制轨迹，第二个脚本绘制沿轨迹的场，

(v) MARKER：定义两个“LABEL\_1”类型标签，用于后续练习中的 INCLUDE 语句。

#fig("4.9", [4 周期 AVF 回旋加速器中的扇形闭合轨道，调制因子为 $f = 0.2$（左）和 $f = 0.9$（右）], "figures/fig_4_8.jpg", width: 86%)

由表 4.4 中的数据文件得出的四个闭合轨道（对应相对刚度 D $=$ 1、1.5、3.25、5，径向跨度约 70 cm）如图 4.9 所示。检查 ZGOUBI.res 可以发现以下由“‘FAISCEAU’CHECK”（表 4.4）记录的粒子坐标，初始值（左侧）等于 FIT 过程的最终值（右侧），如预期的那样：

#codefig("figures/fig_4_9.jpg", width: 90%)

扇形（围绕参考圆的轨道振荡）很小，通过下面与恒定场情况下的闭合轨道半径的比较可以看出。后者是使用$f = 0$生成的场图通过类似的计算获得的；也可以从 $R = p thin / thin q B$ 获得，B $=$ 5 kG，$p = q times D times B rho_(upright("ref"))$ 和 $B rho_(upright("ref")) = 64.6244440$ kG cm 为参考刚度，在 OBJET 下，得出：

#codefig("figures/fig_4_10.jpg", width: 90%)

#fig("4.10", [沿闭轨道的四周期场$B_Z ( theta )$，调制因子为$f = 0.9$的情况。由于场索引为零，因此所有四个轨道的场都相同。沿闭合轨道的场平均值为 $2 / pi integral_(upright(Delta theta = pi / 2)) B_Z ( R thin theta ) thin d theta = 5$ kG], "figures/fig_4_11.jpg", width: 86%)

图 4.9 还显示了该闭合轨道计算的迭代，但对于调制因子 f $=$ 0.9 的情况（因此使用不同的场图，例如命名为geneAVFMap\_90deg\_f9\_k0.out和geneAVFMap\_360deg\_f9\_k0.out，以替换为$f = 0.2$ 表 4.4 中的场映射名称）；由于更深的调制，扇形增加。检查 ZGOUBI.res 执行清单中的“‘FAISCEAU’CHECK”，然后找到 4 种不同刚度的以下粒子坐标：

#codefig("figures/fig_4_12.jpg", width: 90%)

沿这些轨道的磁场如图 4.10 所示，由于此处的场指数为零，因此所有四个轨道的磁场都是相同的。

(c) 数值收敛。

使用与 (b) 中相同的输入数据文件测试逐步积分的数值收敛性（表 4.4，f $=$ 0.2 和 k $=$ 0），仅需要更改积分步长 $Delta s$，以及由此产生的变化精度转化为 FIT 发现的闭合轨道坐标的变化。尝试了两个$Delta s$值（除了之前计算中的$Delta s = 0.2$cm，参见表4.4）。对于四种不同相对刚度 D $=$ 1, 1.5, 3.25, 5 的闭合轨道，它们产生以下 FAISCEAU 结果（出现在表 4.4 底部，早于 REBELOTE）：

$diamond.stroked.small$ $Delta s = 1$ cm 的外壳

#codefig("figures/fig_4_13.jpg", width: 90%)

$diamond.stroked.small$ $Delta s = 5$ cm 的外壳

#codefig("figures/fig_4_14.jpg", width: 90%)

闭轨道坐标的变化对于最低能轨迹来说是相当大的，周长较小$upright("cal")(C) approx 2 pi times 13 approx 80$ cm，在$Delta s = 5$ cm 的情况下仅用16步覆盖。由于曲率较大，场矢量的高阶导数取很大的值，从而危及位置和速度矢量泰勒级数的收敛性\[20, 式（1.2.4）\]。 $Delta s = 5$ cm 情况还具有 FIT 程序收敛性差的特点，无法在小半径情况下将闭合轨道角归零，这是网格场插值的影响。

(d) 波数对能量和半径的依赖性。

使用表 4.5 中给出的输入数据文件执行相对刚度区间 $D = frac(B rho, B O R O) : 1 arrow.r 5$ 上的波数扫描（BORO 是 OBJET 下的参考刚度，D 是 OBJET\[KOBJ $=$ 5\] 下定义的参考粒子的第六个坐标）。波数使用 MATRIX 计算。

#tabimg("4.5", [模拟输入数据文件：针对特定参考刚度对一组 13 个粒子（由 OBJET\[KOBJ $=$ 5\] 定义）进行射线追踪，以执行 MATRIX 计算。 FIT 用于查找闭合轨道，先于 MATRIX。 REBELOTE 对一系列 35 个附加刚度（相对刚度 D：1.1$arrow.r$5.00639，分 35 个步骤）进行迭代。该输入文件包括文件 FieldMapAVFMag.inc 的段 \[\#S\_AVFMag\_360d:\#E\_AVFMag\_360d\]（表 4.4）], "figures/tab_4_4.jpg", width: 90%)

OBJET\[KOBJ $=$ 5\] 生成13个近轴径向和轴向坐标的粒子，并进行刚性采样，用于MATRIX计算传输矩阵和波数。 REBELOTE 针对一系列不同的刚度重复此矩阵计算序列。它之前是找到闭合轨道的 FIT，这是必要的，因为 (i) 不同的刚度意味着不同的轨道半径，(ii) MATRIX 计算相对于粒子 1 的输运系数，这要求在 MATRIX 计算之前将后者放置在参考轨道上。

对执行列表 ZGOUBI.res 的检查显示了 FIT 过程末尾的 FIT 结构，其中变量的状态（此处仅一个变量）位于顶部块中，随后是底部块中的约束状态。以下是 ZGOUBI.res 中 FIT 部分的摘录，由 REBELOTE 进行最后一次迭代（相对刚性 D $=$ 5.00639 的情况）：

#codefig("figures/fig_4_15.jpg", width: 90%)

有关 FIT\[2\] 输入、算法和结果的详细信息，请参阅 \[20\]。

对执行列表的进一步检查显示了 MATRIX 命令的结果，其形式为两个 $6 times 6$ 块，顶部一个是从光学序列开始到结束的传输矩阵 $[ T_(upright("ij")) ]$（参见第 14.5.2 节），底部一个是从周期性假设绘制的“束流矩阵”，允许写入（参见第 14.5.2 节）$[ T_(upright("ij")) ] = I cos ( mu ) + J sin ( mu )$。以下是 REBELOTE 最后一次迭代中 ZGOUBI.res 执行列表中 MATRIX 部分的摘录（相对刚性 D $=$ 5.00639）：

#codefig("figures/fig_4_16.jpg", width: 90%)

径向波数$nu$ 与$1 - nu$ 的不确定性可以通过考虑$k = 0$ 来解除，从而$nu_R approx sqrt(1 + k) approx 1$，因此，实际上，$nu_R = 1 - 0.054102699 = 0.945897301$。

MATRIX 允许 PRINT 命令（表 4.5），这会导致传输系数在 REBELOTE 迭代时记录在 ZGOUBI.MATRIX.out 中；从后者（表 4.5 底部给出的 gnuplot 脚本）读取得到图 4.11。结果看起来相当接近理论近似值 $nu_R approx sqrt(1 + k) = 1$、$nu_y approx F = 0.6364$ 和 $( nu_R^2 + nu_y^2 )^(1 / 2) approx ( 1 + F^2 )^(1 / 2) = 1.185$ (式（4.6）)。轨道扇形越小（调制$f arrow.r 0$），一致性越好（见表 4.6）。

#fig("4.11", [波数扫描作为回旋加速器中质子能量的函数，其中 f $=$ 0.9 和 k $=$ 0。波动源于场图的使用 - 使用 DIPOLE 分析场模型执行扫描，将产生平滑的曲线], "figures/fig_4_17.jpg", width: 86%)

(e) 颤振。

轴向波数写为(式（4.8）$nu_y approx sqrt(- k + F^2) = F$。颤振由$F = (frac(< ( upright("cal")(F) - < upright("cal")(F) > )^2 >, < upright("cal")(F) >^2))^(1 / 2)$(式（4.5）)给出。这里使用的场调制表示为$upright("cal")(F) = 1 + f thin cos N theta$，f $=$ 0.9。

#eqblock($
< upright("cal")(F) > = 2 / pi integral_0^(pi / 2) ( 1 + f cos N theta ) thin d theta = 1
$)

#eqblock($
< upright("cal")(F)^2 > = 2 / pi integral_0^(pi / 2) ( 1 + f cos N theta )^2 thin d theta = 1 + f^2 / 2
$)

#eqblock($
F = (frac(< upright("cal")(F)^2 > - < upright("cal")(F) >^2, < upright("cal")(F) >^2))^(1 / 2) = f / sqrt(2) = 0.6364
$)

#eqblock($
upright("theoretical") nu_y = F = 0.6364
$)

为了评估不同 f 值的波数，需要计算一系列场图，如 (a) 所示，每个 f 值一个。对于不同的场调制因子 f 值，数值积分（如（d））和理论计算的结果总结在表 4.6 中。差异随着调制的增大而增大，因为式（4.6）是弱调制近似\[11，第 3 节\]。

#tabcap("4.6")[k $=$ 0 情况下的波数值，取决于场调制 f，来自数值射线追踪（“ray-tr.”列）和式（4.6），4.7，即$nu_R = 1$ 和 $nu_y = F = f / sqrt(2)$]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (6fr, 8fr, 5fr, 8fr, 9fr, 8fr, 8fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], table.cell(colspan: 4)[波数], [],
    [], table.cell(colspan: 2)[径向，$nu_R$], table.cell(colspan: 2)[轴向，$nu_y$], table.cell(colspan: 2)[ $( nu_R^2 + nu_y^2 )^(1 / 2)$ ],
    [f], [射线-tr。], [式（4.6）], [射线-tr。], [ $f / sqrt(2)$ ], [射线-tr。], [ $( 1 + f^2 / 2 )^(1 / 2)$ ],
    [ 0.05 ], [ 0.9999 ], [ 1 ], [ 0.0365 ], [ 0.03535 ], [ 1.0006 ], [ 1.0006 ],
    [ 0.1 ], [ 0.9993 ], [ 1 ], [ 0.0730 ], [ 0.0707 ], [ 1.0020 ], [ 1.0025 ],
    [ 0.2 ], [ 0.997 ], [ 1 ], [ 0.1459 ], [ 0.1414 ], [ 1.0076 ], [ 1.0100 ],
    [ 0.34 ], [ 0.994 ], [ 1 ], [ 0.2185 ], [ 0.2121 ], [ 1.0177 ], [ 1.0223 ],
    [ 0.6 ], [ 0.975 ], [ 1 ], [ 0.4338 ], [ 0.4243 ], [ 1.0671 ], [ 1.0863 ],
    [ 0.9 ], [ 0.945 ], [ 1 ], [ 0.6433 ], [ 0.6364 ], [ 1.1432 ], [ 1.1853 ],
    table.hline(stroke: 0.7pt),
  )
]

#exer("4.2", [设计等时 AVF 回旋加速器])

(a) R 相关场指数。

适当的场索引 k(R) 以确保 R 独立的旋转周期必须导致 (式（4.14）

#eqn("4.22", $
B ( R ) = gamma B_0 = B_0 / sqrt(1 - ( R / R_oo )^2) #h(2em) upright("with") quad B_0 = frac(M omega_(upright("rev")), c^2) = M / c^2 omega_(upright("rf")) / h
$)

为了与经典回旋加速器第 3 章中的类似模拟保持一致，考虑以下假设：

(i) 注入能量$E_(upright("inj")) = 200$ keV，

(ii) 在该能量下的平均半径 $R_(upright("inj")) = 0.129248888$ m，

(iii) 平均场$B_(upright("inj")) = B ( R = R_(upright("inj")) ) = 0.5$ T.

由此得到 $omega_(upright("rev"))$，假设等时性，R 完全相同，因此特别

#eqblock($
omega_(upright("rev")) = frac(c^2 B_(upright("inj")), M gamma_(upright("inj"))) = 2 pi times 7.62096882 times 10^6 thin upright(r a d / s) #h(2em) upright("wherein") quad M gamma_(upright("inj")) = M + 200 times 10^3
$)

与 $M = 938.27208 times 10^6 thin e V / c^2$，质子静止质量。在本练习中，假设 h $=$ 1，因此 (式（4.13）

#eqblock($
R_oo = c / omega_(upright("rf")) = frac(2.99792458 times 10^8, 7.62096882 times 10^6) = 6.2608118 thin upright("m")
$)

使用式（4.22）值$B_0 equiv B ( R = 0 )$结果，即$B_0 = B_(upright("inj")) sqrt(1 - ( R_(upright("inj")) / R_oo )^2) = 4.9989344$，所以，最后，

#eqblock($
B ( R ) = B_0 / sqrt(1 - ( R / R_oo )^2) = 4.9989344 / sqrt(1 - ( R / 6.2608118 )^2)
$)

Fortran 程序geneAVFMapIsochro.f 构建了$B ( R thin theta )$ 场分布图。它是通过考虑上述等时性场依赖属性而从练习 4.1（表4.3）的Fortran程序导出的。在该文件中，可以更改调制因子 f、场索引 k 和场图 AT 的角度范围。所得到的 360 度范围内的场分布基本上如图 4.4 所示，因为场的径向依赖性很弱：$B ( R ) = gamma B_0$ 而$gamma approx 1$，在$R : 10 arrow.r 76$ cm 上从 1.00000128 到 1.00745 变化。

为了进行比较，创建并使用了四个场地图。三种仅在调制系数值上有所不同（表 4.7）：$f = 0, quad 0.2$ 和 0.9，另外一种是“经典回旋加速器”情况（“Bcst”指数，对于常数 $B ( R thin theta )$）。在后一种情况下，另外

\- BR = 1 替换为 BR = 1/sqrt(1-(R/Rinfty)\*\*2) 并且

\- B0 = T2kG/2 替换为 B0 = T2kG\*Bp2k\*sqrt(1-(Rp2k/Rinfty)\*\*2)。

在下文中，这些场映射按以下各自的名称进行处理：

geneAVFMap\_360deg\_f0\_isochro.out、geneAVFMap\_360deg\_f.2\_isochro.out、geneAVFMap\_360deg\_f.9\_isochro.out 和geneAVFMap\_360deg\_Bcst.out。

#tabimg("4.7", [Fortran 程序geneAVFMapIsochro.f，它生成等时回旋加速器的$A T = 360^compose$ 中平面场图。 AT 以及场振幅（$B_0 =$ 5 kG，此处）及其调制（$f = 0.2$，此处）可以更改，可以考虑场指数（$a k = 0$，此处）。生成的场图记录在geneAVFMapIsochro.out中，出于练习的目的，它可以以不同的名称保存，具体取决于f、k或AT值], "figures/tab_4_6.jpg", width: 85.7%)

射线追踪离子轨道的输入数据文件在表 4.9 中给出。 FIT 过程找到 OBJET 定义的粒子的闭合轨道，REBELOTE 对 1.1–5$times$BORO (BORO $=$ 64.624444037 kG cm) 范围内的一系列附加刚度重复。

该练习针对调制因子 f $=$ 0、0.2 或 0.9 以及恒定场 $B_Z ( R thin theta ) = 5$ kG 进行，如上所述。与两种等时情况相比，后一种模拟显示了旋转时间对 R 的依赖性存在很大差异。唯一的案例$f = 0.2$和$f = 0.9$模拟AVF回旋加速器，产生稳定的轴向运动；另外两种情况（f$=$0和常数B）没有轴向聚焦，轴向运动不稳定。

所得的闭合轨迹集如图 4.12 所示，四种情况下旋转周期的 R 依赖性如图 4.13 所示。表 4.8 给出了四种情况中每种情况下注入轨道上的公转周期。

#fig("4.12", [回旋加速器场中的二十八个闭合轨道。左上：恒定磁场$B_Z = 5$ kG；右上：等时 B(R) 场分布（式（4.15） 以及 4 周期调制（式（4.3） 与 N $=$ 4），f $=$ 0.9；右下：相同，f $=$ 0.2；左下：相同，f $=$ 0。f $=$ 0.9 和 f $=$ 0.2 情况（右列）满足 AVF 聚焦原理，另外两种（常数 B 的情况和 f 的情况） $=$ 0，左栏）由于缺乏轴向聚焦而产生不稳定的光学元件], "figures/fig_4_18.jpg", width: 86%)

#fig("4.13", [左侧垂直刻度，实心标记：在恒定场$B_Z = 5$ kG 的情况下偏离等时性 $( R thin theta )$（顶部曲线；这是“经典回旋加速器”情况）和（从下到上）等时 B(R)（式（4.14） 与 f） $=$ 0, f $=$ 0.2 和 f $=$ 0.9 (式（4.3）。右侧垂直刻度，空标记：旋转时间；“经典回旋加速器”情况（顶部曲线）的特点是由于质量增加，旋转时间稳定增加], "figures/fig_4_19.jpg", width: 86%)

(b) 波数。

波数的能量依赖性可以通过应用练习 4.1\-d 的过程获得。

#exer("4.3", [在 AVF 回旋加速器中加速至 200 MeV])

(a) 必须考虑足够的调制，以使轴向聚焦效率达到最高$gamma$（补偿 k(R) 的增加），即（式（4.8），

#eqblock($
f > beta gamma sqrt(2)
$)

假设质子加速度超过 100 MeV，即$beta gamma gt.tilde 0.474$，则轴向聚焦需要$f > beta gamma sqrt(2) = 0.67$。这里取 f $=$ 0.9 的值。

#tabcap("4.8")[轨道长度 ($upright("cal")(C)$)、旋转周期 ($T_(upright("rev"))$) 和旋转频率 ($f_(upright("rev")) = T_(upright("rev"))^(- 1)$)，作为 AVF 调制的函数。闭合轨道长度以及公转周期往往会随着调制的增加而减小]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (5fr, 10fr, 12fr, 11fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header([f], [$upright("cal")(C)$（厘米）], [$T_(upright("rev"))$ ($mu$s)], [$f_(upright("rev"))$ (MHz)]),
    table.hline(stroke: 0.4pt),
    [常数B], [ 81.20948 ], [ 0.13121691 ], [ 7.6209688 ],
    [ 0 ], [ 81.20948 ], [ 0.13121691 ], [ 7.6209688 ],
    [ 0.2 ], [ 81.1014 ], [ 0.13104242 ], [ 7.6311163 ],
    [ 0.9 ], [ 79.12344 ], [ 0.12784631 ], [ 7.8218917 ],
    table.hline(stroke: 0.7pt),
  )
]

#tabimg("4.9", [模拟输入数据文件：射线追踪一系列不同刚度的闭合轨道，跨度为 200 keV 至 5 MeV], "figures/tab_4_8.jpg", width: 87.8%)

这导致表 4.10 中给出的 90 度扇区定义，它使用具有足够大径向范围的场图，geneAVFMap\_90deg\_f.9\_isochro.out，使用表 4.7 程序创建。请注意，一些回旋加速器设计具有负谷场 \[21\]，以进一步增加颤振（式（4.5）），从而增加轴向聚焦（式（4.6），因此可能允许更高的 k(R) 和更高的能量（式（4.1））。

#tabimg("4.10", [该文件提供 90 度 AVF 扇区的模拟，调制 f $=$ 0.9。它定义了 \#S\_AVFMag\_90d\_f9 到 \#E\_AVFMag\_90d\_f9 段，该段受表 4.11 的输入数据文件中的 INCLUDE 约束。 END 语句在 INCLUDE 文件末尾是必需的], "figures/tab_4_9.jpg", width: 90%)

使用 CAVITE\[IOPT=7\] 模拟电压间隙。参考表 4.8 或图 4.14，RF 频率必须在 7.82 MHz 左右，稍加调整即可发现 $f_(upright("rf")) = 7.7952$ MHz 可以有效利用 RF。将 400 kV 峰值电压施加到电极间隙。这将产生表 4.11 中给出的输入数据文件。加速周期（以及减速，超出$pi$ RF 阶段）如图 4.15、4.16 所示。

#fig("4.14", [左侧垂直刻度，实心标记：作为闭轨道半径函数的等时性偏差，f $=$ 0.9 的情况。右垂直刻度，空标记：旋转频率], "figures/fig_4_20.jpg", width: 86%)

#tabimg("4.11", [模拟输入数据文件：在两个 180 度扇区之间添加加速度间隙（两个 CAVITE）], "figures/tab_4_10.jpg", width: 90%)

(b) 波数的能量依赖性。

波数的能量依赖性。该模拟是使用表 4.12 的输入数据文件执行的。为此目的，使用表 4.7 中的 Fortran 程序和适当的 f 值生成了两个场映射（后者与 练习 4.2 中使用的相同）。 MATRIX 下的参数 PRINT 导致将 MATRIX 计算结果记录在 ZGOUBI.MATRIX.out 中，包括如图 4.17 所示的波数。

轴向稳定性的理论能量上限由 $beta gamma < f / sqrt(2)$ 确定，即

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [f $=$ 0.1 的理论 2.4 MeV，在此模拟中得到证实，并且],
    [•], [要高得多的 175 MeV，而此模拟产生 280 MeV（因为 式（4.6） 是弱调制近似）。],
  )
]

#exer("4.4", [先加速后减速，f $=$ 0.9 的情况，对于三种不同的 RF：7.7942、7.7952 和 7.7962 MHz])

Thomas 回旋加速器中的 Thomas-BMT 自旋进动

#fig("4.15", [先加速后减速，f $=$ 0.9 的情况，对于三种不同的 RF：7.7942、7.7952 和 7.7962 MHz], "figures/fig_4_21.jpg", width: 86%)

#fig("4.16", [左：加速和减速期间的径向偏移，f $=$ 0.9 的情况，对于三种不同的 RF 7.7942、7.7952 和 7.7962 MHz。右：轴向偏移，$f_(upright("rf")) = 7.7952$ MHz 的情况], "figures/fig_4_22.jpg", width: 86%)

#fig("4.17", [左图和右图分别针对 f $=$ 0.1 和 f $=$ 0.9 调制因子。左垂直刻度：径向波数。右纵坐标：轴向波数和$nu_R^2 + nu_y^2 - f^2 / 2$，后者是预期常数，在小扇贝/弱调制近似（式（4.8））中接近1。能量上限由$nu_y$减小到零决定，即f约为2.4 MeV $=$ 0.1，f $=$ 0.9 约为 280 MeV], "figures/fig_4_23.jpg", width: 86%)

模拟使用在 练习 4.3 中开发的文件，并进行了临时修改。

#tabimg("4.12", [模拟输入数据文件：波数的能量依赖性。 INCLUDE 使用表 4.10 中定义的 TOSCA 段], "figures/tab_4_11.jpg", width: 90%)

Helion 使用 PARTICUL 指定。这决定了旋磁异常的值，以及求解自旋运动微分方程所需的质量和电荷（式（3.30））。ZGOUBI.res 执行列表中的打印结果如下：

#codefig("figures/fig_4_24.jpg", width: 90%)

(a) 谐振$G gamma$。

使用表 4.13 的输入文件执行运动波数的初步扫描。该扫描显示，在动能范围 $E_k : 50 arrow.r 300$ MeV 上，轴向波数 $nu_Z$ 从 0.6 降至 0.25 左右，而$G gamma : - 4.25 arrow.r - 4.65$（图 4.18）。结果是，在该能量范围内的特定位置，关系

#tabimg("4.13", [模拟输入数据文件：波数扫描，使用 OBJET\[KOBJ $=$ 5\] 和 MATRIX 计算，在相对刚度范围 $D : thin 1 arrow.r 36$ 上分 74 个步骤，即氦刚度 $B rho : thin 64.624444 arrow.r 36 times 64.624444$ T m，能量$E : thin 0.267292 arrow.r 2.326479$ MeV。 INCLUDE 使用表 4.10 中定义的 TOSCA 段。 FIT 在 MATRIX 计算之前找到粒子闭合轨道和自旋 $arrow(n)_0$ 向量], "figures/tab_4_12.jpg", width: 90%)

#eqblock($
G gamma + nu_Z = upright("integer") = - 4
$)

满意，即这里：$G gamma = - 4.4375$。

(b) 日利子自旋进动。

在$B rho = 64.624444$ T m 闭轨道附近注入氦离子，即$R_(upright("inj")) approx 13$ cm 和角度$T_(upright("inj")) = 0$ 进行自旋跟踪，轴向振幅非零，以激发自旋共振，即$Z_(upright("inj")) = 2$ cm（垂直起飞角$P_(upright("inj")) = 0$）。仿真文件如表 4.14 所示。加速度超过$G gamma : - 4.18 arrow.r - 4.75$，轴向波数从0.64312减小到0.23011。

#tabimg("4.14", [仿真输入数据文件：通过$G gamma + nu_Z = - 4$ 共振进行自旋跟踪], "figures/tab_4_13.jpg", width: 90%)

图4.18显示垂直旋转分量，从$+$1翻转到-1；对射线追踪结果的仔细检查确认了共振位置位于$G gamma_R = - 4 - 0.4375$。

#fig("4.18", [自旋共振穿越。该图显示了轴向波数 $nu_Z$ 和数量 $| G gamma | - 4$（左纵轴）以及最初垂直的日离子自旋 $S_Z = 1$（右纵轴）随 $G gamma$（下横轴）和能量的变化（上部水平轴）。 $nu_Z$ 和 $| G gamma | - 4$ 曲线在 $G gamma = - 4.4375$ 交叉], "figures/fig_4_25.jpg", width: 86%)

(c) 自旋共振交叉。共振强度。

本练习是通过对一系列不同的 $Z_0$ 值重复表 4.14 的模拟来进行的；结果如图 4.19 所示。

#fig("4.19", [对于初始轴向粒子坐标 $Z_0$ 的一系列值，$S_Z$ 在共振穿越过程中的演化。自旋翻转发生在较大的$Z_0$值处], "figures/fig_4_26.jpg", width: 86%)

#fig("4.20", [$S_(upright("Z,f")) / S_(upright("Z, i"))$ 向自旋翻转演化], "figures/fig_4_27.jpg", width: 86%)

正如预期的那样（式（4.19） $S_(upright("Z,f")) / S_(upright("Z, i"))$ 趋向于 1（分别趋于 -1），因为共振强度趋于零（分别趋于 $gt.double 0$），图 4.20。前一种情况对应于没有共振，即， $B_Z$ 始终为轴向，如 $Z_0 equiv 0$：离子运动位于回旋加速器偶极子的中平面内。增加 $Z_0$ 会增加离子绕加速器循环时所经历的非垂直场的强度，并导致自旋在穿越共振时经历更大的倾斜，朝向具有足够垂直的自旋翻转。游览。

$S_(upright("Z,f")) / S_(upright("Z, i")) ( Z_0 )$ 与式（4.19） 的匹配表明这些射线追踪结果满足$| epsilon.alt_R | prop Z_0$。

(d) 改变穿越速度。

回答此题的方法与(c)相同，在CAVITE中对表中一系列不同的加速度（即间隙电压，V）重复4.14的模拟，得到$S_(upright("y,f")) / S_(upright("y, i")) ( V )$。

最后，可以使用(b)中产生的$d nu_Z / d t$数据建立与穿越速度的关系（式（4.20））（图4.18）。

#exer("4.5", [分离扇形回旋加速器中的等时性和边缘聚焦])

使用 DIPOLE 建模的分离扇形等时回旋加速器。

(a) DIPOLE 可以考虑偶极子 EFB 处的场衰减范围，这决定了颤振。表 4.15 给出了该模拟的输入数据文件。

穿过 30 度扇形偶极子，无论刚性如何，4 周期闭合轨道都会经历 90 度弯曲。由于周期性和场对称性（偶极子相对于与其 EFB 成 15 度的垂直平面对称），闭合轨道以角度 $T E = T S = 0$ 进入和离开磁区。

FIT 用于寻找特定刚度下的闭合轨道，对于一系列不同的刚度，重复该过程（使用 REBELOTE\[IOPT $=$ 1\]），具体方式如下：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [FIT 下的第一个约束要求粒子 1 处于周期轨道上。该约束以 0.1 的权重强制执行，即大于第二个约束的 1；],
    [•], [为此，FIT 允许改变 $B_0$，并最终得到相同的 $B_0$，正如给定 $k = 0$ 所预期的那样。第一个约束在 REBELOTE 过程中保持不变（以不同的刚度重复，但首先更改第二个粒子的相对刚度 D - OBJET 中位置 45 处的 D 数据）；],
    [•], [第二个约束涉及闭轨道的径向坐标：它要求粒子 1 的初始 Y 坐标（OBJET 处的 Y 坐标）等于其最终坐标（DIPOLE 之后），即闭轨道条件（图 4.21 和 4.22）。],
  )
]

#tabimg("4.15", [仿真输入数据文件 90degEdgeFocusSector.inc：4 周期分离扇形回旋加速器的 30 度扇形磁区的分析建模。该模拟文件包括对 $[ 0.87 thin thin 72 ]$ MeV 中八种不同能量的回旋加速器轨道的搜索。 LABEL\_1s \#S\_90degCycloSector 和 \#E\_90degCycloSector 定义偶极子段，以便在后续练习中进一步使用], "figures/tab_4_14.jpg", width: 90%)

#fig("4.21", [射线追踪在几个不同的刚度下穿过象限的闭合轨迹], "figures/fig_4_28.jpg", width: 86%)

#fig("4.22", [沿着不同刚度的封闭轨道的场，在象限上，来自射线追踪], "figures/fig_4_29.jpg", width: 86%)

(b) 等时 B(R)。

练习 4.6 中处理了类似的问题，因此这里仅给出指示，以确定等时性的适当径向场定律。

式（4.21）中的索引可以表示为$b_1 = R_0 / B_0 frac(partial B, partial R) thin b_2 = frac(R_0^2, 2 B_0) frac(partial^2 B, partial R^2) thin b_3 = frac(R_0^3, 6 B_0) frac(partial^3 B, partial R^3)$等形式。将式（4.21）中的$( R - R_0 )^i$项展开，并按R的递增幂重新组织，因此将场的径向相关性写成以下形式

#eqn("4.23", $
& upright("cal")(R) ( R ) = ( 1 - b_1 + b_2 - b_3 + b_4 + . . . ) + R / R_0 ( b_1 - 2 b_2 + 3 b_3 - 4 b_4 + . . . )\
 & + (R / R_0)^2 ( b_2 - 3 b_3 + 6 b_4 + . . . ) + (R / R_0)^3 ( b_3 - 4 b_4 + . . . ) + . . .
$)

另一方面，等时性磁场 R 相关因子的泰勒级数展开，式（4.14），写道

#eqn("4.24", $
upright("cal")(R) ( R ) approx 1 / sqrt(1 - ( R / R_oo )^2) = 1 + frac(( R / R_oo )^2, 2) + frac(3 ( R / R_oo )^4, 8) + frac(5 ( R / R_oo )^6, 16) + . . .
$)

使用 式（4.23） 逐项识别，这会根据 $1 / R_0$ 的幂（$R_0$ 是已知量）产生索引 $b_i$，这些值用于定义 DIPOLES 中的场和索引。使用 FIT\[2\] 可以提高等时性的准确性：要求等时性（FIT\[2\] 中的约束）并允许从如上所述获得的初始值开始改变 DIPOLES 中的$b_i$ 索引（FIT\[2\] 中的变量）。

(c) 改变场衰减范围。

适应症：

改变边缘场范围$lambda$ 会影响闭合轨道景观和等时性。然后可以通过 FIT 重新优化后者，改变 $b_i$ 系数并同时在关注的能量范围内限制这些轨道的轨道周期和等时性。在练习 4.6中进行这样的FIT，这里可以应用相同的方法。

(d, e) 颤振，轴向波数。

适应症：

图，可以在此处应用相同的技术。

#exer("4.6", [使用 CYCLOTRON 的 PSI 环形回旋加速器模型])

CYCLOTRON 提供了分离扇形回旋加速器的径向或螺旋扇形磁体中的场的真实分析模型 \[20、第 6.3 节 和 B 部分\]。 CYCLOTRON 关键字属于 DIPOLE\[S\] 和 FFAG\[-SPI\] 系列，具有一些特殊性。大量可用的场指数就是其中之一，它模拟磁极成形并允许对等时性进行微调。

(a) 回旋加速器数据列表。

此处模拟的 PSI 回旋加速器螺旋扇区的草图，对应于表 4.2 的回旋加速器输入数据列表，如图 4.23 所示。表 4.16 给出了回答问题 (a) 的注释版本。表 4.2 中关于用于模拟回旋加速器扇区的数据来源的注释：

#fig("4.23", [CYCLOTRON 中 EFB 的表示，包含 AT 角的扇区。离子位置 $P ( R thin theta )$ 处的颤振值 $upright("cal")(F) ( R thin theta )$ 由到 EFB 的距离 d 确定。如果 AT 中有多个偶极子，则在计算 $P ( R thin theta )$ 处的场时，会考虑所有 EFB \[23\]], "figures/fig_4_30.jpg", width: 86%)

#tabimg("4.16", [仿真输入数据文件：一段PSI八扇区CYCLOTRON模型。数据文件设置用于扫描闭合轨道，从半径 R $=$ 204.1171097 cm 到 R $=$ 383.7131468 cm，分 15 个步骤。已逐行添加注释作为导引], "figures/tab_4_15.jpg", width: 90%)

(i) 螺旋有效场边界方程\[20，式（6.3.15）\]所需的参数以及确定有效磁场长度所需的参数，已使用PSI回旋加速器的磁场图获得\[22\]。特别是

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [入口 EFB：$omega = 11$ deg 和 $xi thin [ d e g ] = 3.5 + 35.10^(- 3) thin r + 3.10^(- 8) thin r^3$；],
    [•], [：$omega = - 8.5$ 度和$xi thin [ d e g ] thin = 2 + 12.10^(- 3) thin r + 75.10^(- 6) thin r^2$。],
  )
]

(ii) 通过沿磁场图中不同半径的一系列闭合轨道拟合场衰减，得到径向场定律$upright("cal")(R) ( R )$，从而得到多项式系数$b_0$至$b_4$。特别是对 137 MeV 闭合轨道的拟合提供了边缘场系数 $C_0$ 至 $C_5$。

(b) 极场剖面，闭合轨道。

CYCLOTRON 输入数据文件，表 4.16，可以针对各种粒子刚度运行（改变 OBJET\[KOBJ=2\] 下粒子坐标中的 D），可能有多个粒子 (OBJET\[KOBJ=2,IMAX\>1\])。 CYCLOTRON 下的 IL=2 负责将逐步粒子数据存储在 ZGOUBI.plt 中，以生成图表。

结果如图 4.24 所示，它比较了闭合轨道偏移，无论是使用解析 CYCLOTRON 模型还是从中绘制的 PSI 场图 \[22\]。

#fig("4.24", [左：对于一些闭合轨道（137、156、176、196、218 和 240 MeV），分析模型 CYCLOTRON 中的射线追踪与 PSI 场图 \[22\] 中的射线追踪之间的细胞径向偏移的相对差异。右图：沿这些轨道的场剖面，使用分析模型 CYCLOTRON 或 PSI 场图：在此比例下差异并不明显], "figures/fig_4_31.jpg", width: 86%)

#fig("4.25", [EFB 和场比例，通过使用 CYCLOTRON 进行射线追踪获得，或者无关紧要地使用 PSI 扇形场图 \[22\]。 B 为 137 MeV 轨道上场最大值的位置，C 为场谷中最小值的位置], "figures/fig_4_32.jpg", width: 86%)

可以对大量不同刚度的闭合轨道进行射线追踪（使用 OBJET\[KOBJ=2,IMAX$gt.double$1\]），通过从 ZGOUBI.plt 读取，可以生成等磁力线图。这样可以生成图 4.25，其中 EFB 和一系列闭合轨道叠加在场尺度背景上。注意：可以使用 FIT 找到特定刚度的闭合轨道，可以使用 REBELOTE\[IOPT=1\] 重复该过程（如表 4.16 所示）。

(c) 革命时期。

表 4.16 的模拟输入数据文件执行此处所需的扫描，其中的注释解释了该方法，该方法基于 FIT 为 OBJET 定义的具有周期性半径的粒子找到适当的刚度和周期性轨道角，并在 REBELOTE\[IOPT=1\] 上重复 FIT 过程以获得新的轨道半径值 NPASS 次。

图4.26检查了FIT程序的正确完成，显示最终轨道半径$R = Y$（磁扇区下方）与初始$R = Y_0$（OBJET处）相同，最终轨道角T与初始$T_0$相同。请注意，全局检查由惩罚值提供，这也是 FIT 过程的结果。

图 4.27 显示了与参考轨道的相对时间差，参考轨道取为 R $=$ 314 cm 处的轨道编号 7，位于范围的中间区域，飞行时间抛物线的底部。

#fig("4.26", [检查 FIT 程序是否正确完成：最终轨道半径 $R = Y$（磁扇区下方）与初始 $R = Y_0$（在 OBJET 处）相同。轨道角的约束类似：最终轨道角 T 与初始 $T_0$ 相同], "figures/fig_4_33.jpg", width: 86%)

#fig("4.27", [飞行时间差作为闭合轨道半径的函数，相对于飞行时间 $T ( R = 314.46264 thin upright("cm") ) = 0.01473792 thin mu$s], "figures/fig_4_34.jpg", width: 86%)

(d) 改善等时性。

$upright("cal")(R) ( R )$（建立CYCLOTRON建模时式（4.21）中所占的场指数数量（仅问题（a）和（b）中为4个，$b_1$至$b_4$）迭代增加，1个每次都会重新运行 FIT 程序，直到显示收敛到一系列指标值，从而达到所需的等时性程度。额外的八个指标可以将等时性提高 50 倍。主场$B_0$ 也是变量的一部分，因为它允许轨道调整到周期性条件（闭合轨道）。包括在场指数数量迭代的最后阶段的 FIT 过程。

注意FIT程序约束：以轨道4、范围中间区域、飞行时间抛物线底部的飞行时间作为参考。它不会充当 FIT 中的约束，因为与 $10^(- 4)$ 相比，其权重为 $10^9$，并且其他 6 个轨道的权重更小。该轨道 4 最终达到旋转时间值$T_(upright("ref")) = 0.0147442157 upright(thin) mu s$。

由此产生的相对飞行时间差 $d T_(upright("rev")) / T_(upright("ref")) = ( T_(upright("rev")) - T_(upright("ref")) ) / T_(upright("ref"))$ 作为闭合轨道半径的函数如图 4.29 所示，与 4 指数情况（图 4.27 和 4.28）相比，有很大改进。

#tabimg("4.17", [模拟输入数据文件：一段PSI分离扇形回旋加速器，使用CYCLOTRON对场进行分析建模。该文件设置为 FIT 12 个场指数，$b_1$ 到 $b_(upright("12"))$，以改进等时性。常数场$B_0$是FIT变量的一部分，以考虑轨道周期性的约束。 OBJET\[KOBJ $=$ 2, IMAX $=$ 7\] 通过 $D : 1.4 arrow.r 2.1$ 创建 7 个跨越感兴趣动量范围的粒子], "figures/tab_4_16.jpg", width: 90%)

#fig("4.28", [检查 12 索引 FIT 程序是否正确完成：最终轨道半径 $R = Y$（磁扇区下方）与初始 $R = Y_0$（在 OBJET 处）相同。轨道角的约束相同：最终轨道角 T 与初始 $T_0$ 相同], "figures/fig_4_35.jpg", width: 86%)

#fig("4.29", [使用 12 个场索引（圆形和左垂直轴，以及放大：三角形和右轴；数据从文件 FITted.fai 中读取）改进的等时性图，与使用 4 个索引的问题 (b)（正方形）中获得的结果进行比较。等时性提高了$tilde.op$50 倍], "figures/fig_4_36.jpg", width: 86%)

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [A link to accelerator conference proceedings and its search tool: https:\//www.jacow.org/Main/Proceedings])

#bibitem("2", [J.M. Schippers, The superconducting cyclotron and beam lines of PSI’s new proton therapy facility “PROSCAN”, in 17th International Conference on Cyclotrons and their Applications, Tokyo, Japan (2004). Accessed from 18–22 Oct 2004. http:\//accelconf.web.cern.ch/c04/data/CYC2004\_papers/20B2.pdf. Figure 4.1: https:\//accelconf.web.cern.ch/cyclotrons2019/talks/tub04\_talk.pdf Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("3", [M. Seidel, Production of a 1.3 megawatt proton beam at PSI, in Proceedings of IPAC’10, Kyoto, Japan, TUYRA03. http:\//accelconf.web.cern.ch/IPAC10/talks/tuyra03\_talk.pdf. Figure 4.2: https:\//indico.psi.ch/event/3484/attachments/5948/7494/Cyclotrons\_PSI.pdf Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("4", [T. Kawaguchi et al., Design of the sector magnets for the RIKEN superconducting ring cyclotron, in Proceedings of the 15th International Conference on Cyclotrons and their Applications, Caen, France (2003). https:\//accelconf.web.cern.ch/c98/papers/b-14.pdf. Figure 4.3: the picture, and the permission to use it in this publication, have been granted by RIKEN])

#bibitem("5", [L.H. Thomas, The paths of ions in the cyclotron. Phys. Rev. 54, 580 (1938)ADShttps:\//doi.org/10.1103/PhysRev.54.580])

#bibitem("6", [W. Joho, Potential of cyclotrons. https:\//indico.in2p3.fr/event/115/timetable/?print=1&view=standard])

#bibitem("7", [L.H. Thomas, Motion of the spinning electron. Nature 117(2945), 514 (1926)ADShttps:\//doi.org/10.1038/117514a0])

#bibitem("8", [K.R. Symon et al., Fixed-field alternating-gradient particle accelerators. Phys. Rev. 103, 1837 (1956)ADShttps:\//doi.org/10.1103/PhysRev.103.1837])

#bibitem("9", [A.I. Yavin, The AVF cyclotron. Phys. Today 15(5), 19–25 (1962). https:\//doi.org/10.1063/1.3058175])

#bibitem("10", [L.B. Cohen, Cyclotrons and synchrocyclotrons, in Encyclopedia of Physics, ed. by S. Flūgge, Vol. XLIV, Nuclear Instrumentation I. (Springer, 1959)])

#bibitem("11", [T. Stammbach, Introduction to cyclotrons. CERN accelerator school, cyclotrons, linacs and their applications, IBM International Education Centre, La Hulpe, Belgium (1994). Accessed from 28 April–5 May 1994. Copyright/License CERN CC-BY-3.0. https:\//creativecommons.org/licenses/by/3.0])

#bibitem("12", [P.S. Miller et al., The magnetic field of the K500 cyclotron at MSU including trim coils and extraction channels, in Proceedings of 9th International Conference on Cyclotrons and their Applications, September 1981, Caen, France. http:\//accelconf.web.cern.ch/c81/papers/ep-05.pdf])

#bibitem("13", [H.A. Bethe, M.E. Rose, Phys. Rev. 54, 588 (1938)https:\//doi.org/10.1103/PhysRev.54.588])

#bibitem("14", [F.T. Cole, A memoir of the MURA years (1994). Accessed from April 11 1994. https:\//epaper.kek.jp/c01/cyc2001/extra/Cole.pdf])

#bibitem("15", [© The Regents of the University of California, Lawrence Berkeley National Laboratory])

#bibitem("16", [M.K. Craddock, AG focusing in the Thomas cyclotron of 1938, in Proceedings of PAC09, Vancouver, BC, Canada, FR5REP1. http:\//accelconf.web.cern.ch/PAC2009/papers/fr5rep113.pdf])

#bibitem("17", [F. Méot, Spin dynamics, in Polarized Beam Dynamics and Instrumentation in Particle Accelerators, USPAS Summer 2021 Spin Class Lectures. Springer Nature, Open Access (2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

#bibitem("18", [F. Méot, Spinor methods, in Polarized Beam Dynamics and Instrumentation in Particle Accelerators, USPAS Summer 2021 Spin Class Lectures. Springer Nature, Open Access (2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

#bibitem("19", [M. Froissart, R. Stora, Depolarisation d’un faisceau de protons polarises dans un synchrotron. Nucl. Instrum. Methods. 7(3), 297–305 (1960). (June)ADShttps:\//doi.org/10.1016/0029-554X(60)90033-1])

#bibitem("20", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("21", [P. Mandrillon, Single Stage Cyclotron for an ADS Proceedings of Cyclotrons 2016, Zurich, Switzerland. http:\//accelconf.web.cern.ch/cyclotrons2016/talks/fra01\_talk.pdf])

#bibitem("22", [M. Haj Tahar, Tutorial - Case Study: PSI Cyclotron, using CYCLOTRON and TOSCA commands in Zgoubi. Zgoubi and OPAL Users Mini-workshop, in FFAG’14 Workshop, BNL (2014). https:\//www.bnl.gov/ffaworkshop/events/index.php\#2014])

#bibitem("23", [F. Lemuet, F. Méot, Developments in the raytracing code Zgoubi for 6-D multiturn tracking in FFAG rings. NIM A 547, 638–651 (2005)ADShttps:\//doi.org/10.1016/j.nima.2005.03.156])

Thomas-BMT 自旋运动微分方程的 L.H. Thomas，八年前《自然》杂志文章的作者 \[7\]。

例如，1959年代文献\[10\]，回旋加速器和同步回旋加速器，关于工程方面，“此外，没有考虑AVF回旋加速器，因为这种类型都没有达到高级设计阶段”。

$K = E thin A / Z^2$，其中 A 为质量数，Z 为电荷数，是等效质子能量的度量，在本例中为 500 MeV。
