#import "../template.typ": *

== 3.6　驾驭不确定性的示例技术系统

#authors[马克西米利安·舍夫纳（Maximilian Schaeffner）]

理论上的考虑同样应当在实践上有效、可验证、可证伪。这尤其适用于前几节概述的、用于驾驭机械工程承载结构中不确定性的方法和策略。特别是，我们介绍了从设计经生产到使用的整个产品生命周期中分析、量化、评价并最终驾驭不确定性的方法与策略。为研究和证明我们方法的有效性，把这些方法与技术应用于示例技术系统至关重要。因此，设计了一些技术演示样机，并对其进行了数值与实验研究。更多细节将在后续各章中披露。

下面几小节将更详细地介绍其中三个技术演示样机。第 3.6.1 节介绍模块化主动弹簧—阻尼器系统（MAFDS），它是一个类似于飞机起落架的通用承载系统，涵盖极为广泛的应用。第 3.6.2 节介绍主动空气弹簧，它是用于实现汽车悬架扰动补偿的主动模块。最后，第 3.6.3 节介绍三维伺服压力机，这是一种提高成形工艺灵活性与生产率的新型压力机方案。

第 3.6.1–3.6.3 节所述的三个技术演示样机代表了本书中介绍的所有技术——以部分代全体。它们使人们能够应用本书的方法与策略，以在生命周期的所有阶段分析、量化、评价并最终驾驭不确定性。例子包括第 4.2 节中的数据诱发冲突识别、第 4.3 节中的模型不确定性量化以及第 6.3 节中的韧性评价。

=== 3.6.1　模块化主动弹簧—阻尼器系统

#authors[克里斯托弗·M. 格布（Christopher M. Gehb）、马克西米利安·舍夫纳（Maximilian Schaeffner）、罗伯特·费尔德曼（Robert Feldmann）、约纳坦·伦茨（Jonathan Lenz）、托比亚斯·梅尔茨（Tobias Melz）]

模块化主动弹簧—阻尼器系统（德语缩写 MAFDS——Modulares aktives Feder-Dämpfer System）是一个通用承载系统，作为应用和测试驾驭不确定性方法与技术的平台，参见第 2 章。其动机源于飞机起落架，特别是反映了在保持主要动态特性——承载、载荷分配、结构稳定与振动控制——与轻量化设计相结合时的冲突。用于描述、评价和驾驭不确定性的研究，既建立在采用唯象与数学模型的虚拟 MAFDS 上，也建立在物理实现的 MAFDS 结构上，参见图 3.21。

MAFDS 以现实而直观的方式展示了驾驭不确定性的可能性，服务于科学研究目的。MAFDS 的机械要求很大程度上（但并非完全）基于飞机起落架的要求，也可以涵盖汽车底盘的四分之一车辆动态行为。尽管如此，MAFDS 及其试验环境并不打算取代、补充或扩展商用飞机起落架与汽车底盘现有的面向工业与产品的试验程序，也不打算取代飞机起落架与汽车底盘本身。事实上，把驾驭承载系统中不确定性的方法与技术应用于并检验于 MAFDS 所得的结论，应当能够在科学尺度上迁移到许多其他承载系统。这些结论有助于提高所研究的驾驭不确定性方法与技术的接受度与可信度。这里要驾驭的不确定性包括第 2 章引入的所有形式的不确定性。

#fig("3.21", [通用承载系统 MAFDS 中驾驭不确定性的方法与技术])

虚拟部分包括描述、量化与评价不确定性的方法与技术，即检验唯象与数学模型及仿真，以最终驾驭不确定性 [19]。这包括例如研究承载结构的拓扑变化，由于可能的变体数量巨大，这些变化无法通过实验实现。此外，这一部分还涉及应用和检验诸如稳健设计、第 5.2.1 节中的不确定性模式与影响分析（UMEA）、过程与不确定性建模以及第 4 章中的模型参数标定等方法。

物理实现部分包括经设计、制造并已通过实验测试的部件，如桁架结构、支承、梁与弹簧—阻尼器，参见图 3.22。由于其模块化结构，虚拟的与物理实现的 MAFDS 都允许集成不同技术，通过例如载荷重分配、稳定化与振动控制来驾驭不确定性。因此，对于每一种预期的过程操纵，都可以采用各种被动、传感、半主动与主动部件。下面在详细介绍试验台与 MAFDS 之后，介绍 MAFDS 的传感、半主动与主动过程操纵的可能性。

==== 3.6.1.1　MAFDS 的试验台

MAFDS 是一个既可作为被动系统使用、又因其模块化结构而允许集成半主动与主动部件的承载系统 [11]。其被动结构及部件见图 3.22a。它由上桁架结构、带弹性支脚的下桁架结构、导向元件与弹簧—阻尼器组成。上桁架的三个支承固定在载荷框架上，载荷框架在竖直方向引导 MAFDS 以进行落锤试验，参见图 3.22b。此外，还可以把 MAFDS 安装在伺服液压试验台上以施加基础激励，参见图 3.29 右上角照片。借此可实现规定的频率激励以及例如路面激励。但本节聚焦于落锤试验装置。

#fig("3.22", [a MAFDS；b 带 MAFDS 的试验台；未画出 MAFDS 在伺服液压试验台中的安装])

上桁架由四个带细长梁与实心节点的四面体模块组成，其中一个在图 3.22a 中标出。各梁可以方便地替换为传感、半主动或主动梁，见第 5.3.6、5.4.6 与 5.4.7 节。四个四面体模块相互连接，构成上桁架结构。MAFDS 的下桁架由一个四面体模块组成。下节点上装有弹性支脚与附加质量，用以表征飞机起落架或汽车车轮的刚度与惯性。

MAFDS 的动态行为由弹簧—阻尼器的特性决定。在 MAFDS 应用中，采用一辆中级轿车的被动悬架支柱作为弹簧—阻尼器，通过无扭矩连接与上、下桁架相连。

为了实现上、下桁架结构在竖直方向的相对平动，两者通过三个运动学导向元件相连。三个导向元件的设计与位置允许在下桁架与上桁架之间同时传递横向力与弯矩。这样，弹簧—阻尼器不受横向力或弯矩的作用。因此，冲击能量的吸收与耗散以及低频减振主要经由弹簧—阻尼器实现。第 4.3.3 节将给出一个用于捕捉 MAFDS 动态行为的简单二自由度（2 DOF）模型。

#fig("3.23", [MAFDS 及其传感器与选定的测量量 [13]])

MAFDS 实验测试所用的试验台见图 3.22b。它由一个固定在振动基础上的刚性试验台架组成。试验台架上安装有平行导轨，使载荷框架可沿导轨作低摩擦的竖直运动。该试验台可以施加静态载荷以及动态载荷，后者通过 MAFDS 的落锤试验施加。落锤试验的实施方式与起落架试验类似。当装有 MAFDS 的载荷框架被提升到所需落锤高度 $h$（如图 3.23 所示）后，释放载荷框架进行落锤试验。可以向载荷框架添加附加配重 $m_("add")$，以模拟飞机或车辆的变化载荷。这些确定但变化的输入量将按第 2.1 节的定义向系统引入数据不确定性。因此，落锤高度 $h$ 与附加质量 $m_("add")$ 构成实验落锤试验的输入。

#tab("3.1", [附加质量 $m_("add")$ 与落锤高度 $h$ 的输入组合及相应的落锤试验次数，可采用直立与倾斜两种构型], table(
  columns: (auto, auto, auto),
  align: center + horizon,
  inset: (x: 10pt, y: 5pt),
  stroke: (x, y) => (top: 0.6pt, bottom: 0.6pt),
  table.header([$m_("add")$ / kg], [$h$ / mm], [落锤试验次数]),
  [$0$], [10, 20, 30, 40, 50, 60, 70, 80, 90], [9 × 5],
  [$10$], [10, 20, 30, 40, 50, 60, 70], [7 × 5],
  [$20$], [10, 20, 30, 40, 50, 60], [6 × 5],
  [$40$], [10, 20, 30, 40, 50], [5 × 5],
  [$60$], [10, 20, 30, 40], [4 × 5],
  [$80$], [10, 20, 30], [3 × 5],
  [$100$], [10, 20], [2 × 5],
  table.cell(colspan: 2, align: right)[合计], [$N = 180$],
))

此外，MAFDS 可以绕上桁架三个固定支承中每个支承的方向倾斜一定角度。这样，就可以向弹性支脚引入侧向力。在本书介绍的研究中，共进行了 $N = 180$ 次落锤试验并相应采集了测量数据。表 3.1 给出了输入组合及相应的测量重复次数。表 3.1 所列的落锤试验对 MAFDS 既在直立位置进行，也在沿三个不同方向倾斜的位置进行。

为捕捉落锤试验期间的动态行为，MAFDS 配备了成套传感器，用于测量力、弯矩、应变与位移。选定的传感器位置见图 3.23。MAFDS 上桁架与载荷框架相连处的三个固定支承（图 3.22a）上的力通过三轴压电式力传感器测量。法向应变与弯曲应变采用粘贴在上、下桁架选定梁上的应变片测量。应变片的位置在图 3.23 中用椭圆标出。弹簧—阻尼器与上桁架之间的力由单轴应变式力传感器测量，记为弹簧—阻尼器力 $F_("sd")$。落锤试验期间 MAFDS 弹性支脚施加在振动基础上的冲击力由三轴应变式力传感器测量，其竖直分量记为弹性支脚力 $F_("ef")$。此外，上、下桁架之间的相对位移用位移传感器测量，记为 $z_r$。作为示例，图 3.24 展示了附加质量 $m_("add") = 0$ kg、落锤高度 $h = 0.09$ m 的一次落锤试验中相对压缩量 $z_r$、弹簧—阻尼器力 $F_("sd")$ 与弹性支脚力 $F_("ef")$ 的测量结果，并标出了峰值 $z_(r,"peak")$、$F_("ef,peak")$ 与 $F_("sd,peak")$。

利用 MAFDS 的测量数据，第 4.2.3 节与第 4.3.3 节将进一步研究动态行为以及与数据不确定性和模型不确定性相关的方面（见第 2.1 与 2.2.2 节）。

#fig("3.24", [一次落锤试验测量的输出：a 相对压缩量 $z_r$；b 弹性支脚中的力 $F_("ef")$；c 弹簧—阻尼器上的力 $F_("sd")$])

==== 3.6.1.2　MAFDS 中通过半主动与主动过程操纵驾驭不确定性

到目前为止，我们介绍了用于量化与评价通用承载系统中不确定性的被动 MAFDS 设计。此外，MAFDS 的模块化结构允许模块式地替换传感、半主动与主动部件，以在使用阶段驾驭不确定性，参见第 3.1 节。这些技术作为独立系统开发，并在部件试验中得到验证，详见第 5.4 节。作为示例，图 3.25 展示了可集成到 MAFDS 中以驾驭使用阶段不同不确定性来源的三种不同技术。

在一种新的载荷重分配概念中（参见第 5.4.8 节），图 3.25a 所示的半主动运动学导向元件用于影响 MAFDS 的载荷路径，例如在一次落锤试验中。这样，MAFDS 上、下桁架结构之间的导向元件在原有运动学功能之外增加了一项新的动态功能。图 3.25b 展示了用于圆形截面梁的创新压电弹性梁支承。在其一种应用中，压电弹性支承用于 MAFDS 上桁架中受轴向载荷梁柱的主动屈曲控制，以提高上桁架结构的承载能力，见第 5.4.7 节。在另一种应用中，它们通过压电分流阻尼用于衰减 MAFDS 桁架结构内的梁横向振动，见第 5.4.6 节。图 3.25c 绘出了集成应变片传感器的传感杆，用于监测 MAFDS 桁架结构中各梁的载荷状态，该传感杆采用增量成形工艺制造，见第 5.3.6 节。

其他可集成到 MAFDS 中但此处未展示的技术包括：采用带集成液压减振器的弹簧—阻尼器进行被动振动控制，它是对 MAFDS 被动弹簧—阻尼器的一种替代，见第 5.4.4 节；以及采用主动空气弹簧对 MAFDS 进行主动振动控制，详见第 3.6.2 节与第 5.4.5 节。

因此，MAFDS 的模块化结构允许对被动、传感、半主动与主动技术措施进行数值与实验检验，以驾驭 MAFDS 使用阶段的不确定性。这些技术被集成到 MAFDS 中，并在类似于被动 MAFDS 的不同载荷情景下进行测试，参见表 3.1。通过把被动结构与 MAFDS 的传感、半主动与主动版本进行比较，在 MAFDS 中验证了不确定性的驾驭。

#fig("3.25", [通过半主动与主动过程操纵在 MAFDS 中驾驭不确定性的技术：a 用于载荷重分配的半主动导向元件，第 5.4.8 节；b 用于主动屈曲控制的带压电弹性支承的梁，第 5.4.7 节，以及（半）主动压电分流阻尼，第 5.4.6 节；c 用于状态监测的传感杆，第 5.3.6 节；未展示第 3.6.2 节介绍的主动空气弹簧])

=== 3.6.2　主动空气弹簧

#authors[曼努埃尔·雷克塞尔（Manuel Rexer）、彼得·F. 佩尔茨（Peter F. Pelz）]

汽车悬架系统既决定乘员的乘坐舒适性，也决定车辆的行驶安全性。目前，有两种趋势对未来的悬架系统至关重要。第一，自动驾驶趋势正在提高对乘坐舒适性的要求，因为乘客可以做其他事情，从而可能更频繁地出现运动病 [26, 48]。第二，未来车辆有限的电化学储能要求采用能效高的被动或主动悬架系统。本节讨论主动空气弹簧如何满足这两项功能要求；该空气弹簧在过去的 12 年中得到了开发与验证。

在开始建模甚至设计之前，了解悬架系统的功能是有帮助的。车辆的悬架系统执行四项功能：（i）承载车辆载荷；（ii）调平车身与路面之间的距离；（iii）把车身与路面或车辆动态激励隔离开；（iv）限制车轮的动态力幅值。这四项功能应在安装空间、重量、能量与成本最小的情况下实现。此外，这四项功能应稳健地实现，即即使在载荷或激励不确定时，更一般地说，即使在客户期望不确定时也能实现。有两个重要的质量度量：第一，作为可接受性度量的功能质量；第二，为实现功能要求所需能量消耗衡量的努力。二者都将在下一节中讨论。

==== 3.6.2.1　现有的被动与半主动系统

出于经济原因，常规被动悬架系统通常不实现调平功能（ii）。螺旋弹簧能以最低成本实现功能（i）与（iii）。由于刚度为 $k_b$ 的螺旋弹簧的势能周期性地转变为质量为 $m_b$ 的车身动能及其逆过程，系统表现出固有频率 $omega_b = sqrt(k_b \/ m_b)$。在激励频率 $Omega > sqrt(2) omega_b$ 时，路面激励如所希望地被隔离。为限制在 $Omega approx omega_b$ 处的共振振荡并实现功能要求（iv）即限制车轮载荷振荡，一个液压减振器作为耗散元件并联连接。显而易见，上述现有方案对车身质量 $m_b$ 的不确定性并不稳健，这是因为功能（i）与（iii）未被分离。

空气悬架与油气悬架是更复杂、更昂贵的悬架系统。两者都能实现调平功能（ii）。然而，如第 3.5 节所讨论的，作为七条固有稳健设计原则之一的真正功能分离仅在空气悬架中实现。即便在空气悬架中，功能（iii）把结构从路面或车辆动态激励中隔离与功能（iv）限制车轮动态力幅值也是相互冲突的，如下文用车辆动力学模型所表明的那样。只有作为第 3.5 节所讨论的智能模块的一个例子，主动空气弹簧才可能满足本节开头提到的趋势所产生的新要求。

==== 3.6.2.2　帕累托最优的被动与半主动系统与帕累托最优的主动悬架系统

在任务相互冲突的情况下，会产生帕累托最优解。事实上，我们将证明，任何现有的主动或半主动空气悬架或油气悬架系统都无法越过帕累托线。在这类系统中，弹簧力 $k_b(z, t) z$ 与阻尼力 $b_b(dot(z), t) dot(z)$ 可以通过气动阀或液压阀加以控制。这里，$z = z_w - z_b$ 表示悬架系统的压缩量，$t$ 为时间，参见图 3.26。

我们的研究在三种四分之一车辆模型上进行：一个虚拟模型、一个硬件在环系统（参见第 4.3.4 节）和一个真实系统。后者与第 3.6.1 节的 MAFDS 类似，同样是一个双质量振子。图 3.26 所示系统的运动方程由以下两个运动方程以及被动力变化 $F_p$ 的本构方程给出：

#eqn("3.14", $ m_b (dot.double(z)_b + g) = F_0 + F_p + F_a, $)
#eqn("3.15", $ m_w dot.double(z)_w + k_w (z_w - z_r) + b_w (dot(z)_w - dot(z)_r) = -(F_p + F_a), $)
#eqn("3.16", $ F_p = k_b (z_w - z_b) + b_b (dot(z)_w - dot(z)_b). $)

这里，$F_a$ 是车身与车轮之间的主动力，$F_0 = m_b g$ 是悬架系统的静态预载荷，$g$ 为质量的重力常数。我们假定弹簧（刚度 $k$）与阻尼器（阻尼常数 $b$）为线性，足点激励为 $z_r$。

被动系统（图 3.26a）与半主动系统（图 3.26b）由并联在车身质量 $m_b$ 与车轮质量 $m_w$ 之间的弹簧和阻尼器组成，没有主动力 $F_a = 0$。对于目前最先进的半主动空气弹簧，通过开关气动阀增大空气弹簧体积 $V_0$ 来调节刚度 $k_b$。对于半主动阻尼系统，通过开关液压阀来调节阻尼常数 $b_b$。

这里关注的是方程右侧的主动力 $F_a$。目前尚无投入使用的主动空气弹簧。图 3.26c 展示了主动悬架系统。主动系统能够对来自使用阶段的不确定性作出反应，例如补偿舒适性的损失，对此我们将在第 5.4.5 节以本文介绍的主动空气弹簧为例进行研究。在调整弹簧—阻尼器系统时，乘坐舒适性与行驶安全性这两个目标相互冲突，因为无法同时保持车轮与地面之间的力以及车身静止。例如，硬调的 sporty 车辆乘坐舒适性较低。因此，在调整过程中必须在两个目标参数之间找到一个折中。在数学上，这一冲突被描述为使车身加速度与车轮载荷波动的加权和最小：

#eqn("3.17", $ min [ sigma(dot.double(z)_b)^2 + alpha^2 sigma(F_w)^2 ]. $)

两个目标——乘坐舒适性与行驶安全性，分别由车身加速度的标准差 $sigma(dot.double(z)_b)$ 与车轮载荷波动的标准差 $sigma(F_w)$ 描述——通过参数 $alpha$ 加权。

图 3.27 给出了四分之一车辆的冲突图，其中车身加速度的标准差 $sigma(dot.double(z)_b)$ 相对于车轮载荷波动 $sigma(F_w \/ F_(w,0))$ 绘出，动态车轮载荷 $F_w = k_w(z_w - z_r) + b_w(dot(z)_w - dot(z)_r)$，静态车轮载荷 $F_(w,0) = (m_b + m_w) g$ [34]。表 3.2 列出了采用被动线性弹簧—阻尼器系统的被动参考车辆参数。该车受随机路面信号 $z_r$ 激励，对应于以 100 km/h 在高速公路上行驶 [34]。

图 3.27 所示的被动系统帕累托线表示按式（3.17）以曲线参数 $0 < alpha < infinity$ 对被动悬架弹簧—阻尼器系统进行最优调整的结果。改变系统的车身刚度与阻尼无法越过这条帕累托线，图中给出了车身刚度与阻尼的等值线。

图 3.27 还展示了理想控制主动系统的帕累托线。该系统对驱动功率 $P_a$ 没有限制，参见图 3.26c。如图所示，主动系统可以显著改善功能质量。然而，在调整该系统时，乘坐舒适性与行驶安全性两个目标之间仍然存在冲突。在系统受外部激励时无法同时保持车身与车轮静止。但采用主动系统仍可以同时改善乘坐舒适性与行驶安全性，从而突破被动系统帕累托线所设定的界限。此外，与被动或半主动系统相比，主动系统具有更大的工作范围。由于力设置的可变性，它们非常适合驾驭上述不确定性。

#fig("3.26", [用于被动 a、半主动 b 与主动 c 悬架系统竖直动力学的四分之一车辆模型及穿过系统边界的能量流])

#tab("3.2", [被动参考车辆（按中级轿车参数）四分之一车辆模型参数 [20]], table(
  columns: (auto, auto),
  align: left + horizon,
  inset: (x: 12pt, y: 4.5pt),
  stroke: (x, y) => (top: 0.6pt, bottom: 0.6pt),
  table.header([参数], [数值]),
  [车身质量 $m_b$], [290 kg],
  [车轮质量 $m_w$], [40 kg],
  [车身刚度 $k_b$], [10 000 N/m],
  [车身阻尼 $b_b$], [1140 Ns/m],
  [轮胎刚度 $k_w$], [200 000 N/m],
  [轮胎阻尼 $b_w$], [566 Ns/m],
))

#fig("3.27", [行驶安全性与乘坐舒适性的冲突图：给出了被动悬架与主动悬架的边界线，以及四分之一车辆以 100 km/h 在高速公路上行驶时被动悬架恒定刚度与恒定阻尼的等值线 [20]])

==== 3.6.2.3　可持续主动悬架要求低黏性或低库仑摩擦

由牛顿第三定律 "actioni contrariam semper et aequalem esse reactionem" [35]（简记为 "actio est reactio"）可得空气弹簧的轴向压缩力为

#eqn("3.18", $ F(t) = [p(t) - p_e] A(t). $)

只要部件内部的压力分布是均匀的（通常如此），该式即成立 [38]。无论如何，若静压力 $p(t)$ 是部件内的体积平均压力且 $p_e$ 为环境压力，则式（3.18）成立。对于活塞或柱塞，承载面积 $A(t)$ 等于柱塞截面积。对于滚动气囊或波纹气囊，承载面积 $A(t)$ 由一条闭合曲线界定，沿该曲线应力矢量在压缩方向上没有分量，参见图 3.28。对于本文关注的主动空气弹簧，承载面积确实依赖于时间 $t$。显然，这只能通过柔性部件实现。本文介绍的主动空气弹簧的创新核心在于波纹气囊的主动内部支承，参见图 3.28b。

#fig("3.28", [a 带承载面积半径 $r_l$ 的波纹气囊密封空气弹簧示意图；b 驱动的活塞；c 双波纹气囊主动空气弹簧 [20]])

对于设计点处静止的系统，弹簧力与车身质量的重力 $m_b g$ 相平衡：$F_0 = (p_0 - p_e) A = m_b g$。下标 0 标出设计点。

瞬态地，部件内的压力 $p(t)$ 可因柔度 $C$、阻力 $R$ 或惯性 $L$ 或这些效应的组合而发生变化。在气动或油气悬架中，上述承载功能（包括调平功能）由流体部件实现。压力 $p$ 为准稳态调节以实现载荷调平，参见第 3.4 节。对于空气弹簧，这由气体压缩机实现；对于油气悬架，则由容积泵实现。

在本文及第 5.4.5 节介绍的主动空气弹簧中，气体柔度 $C$ 实现了上述第二项功能，即储能功能。固有（被动）阻尼 $R$ 使每个主动系统在能量上效率低下，因为执行器不仅必须向系统提供所需的能量，还必须克服内部的摩擦即阻尼力。因此，下面在主动空气弹簧与第 5.4.4 节介绍的流体动力减振器（FDVA）语境中，黏性或库仑阻尼力通常被视为寄生的。

==== 3.6.2.4　被动、半主动与主动气动悬架系统

由式（3.18）给出的总力可分为三部分：$F(t) = F_0 + F_p(t, F_0) + F_a(t, F_0)$。力 $F_0 = m_b g$ 决定了悬架系统的承载功能。被动力的变化 $F_p(t, F_0)$ 主要是保守的，即导致势能的瞬态储存。若需要阻尼（例如对于被动或半主动系统），被动力变化也可以部分耗散。对于螺旋弹簧或油气悬架系统，被动力变化 $F_p(t, F_0)$ 即储能功能取决于系统的预载荷 $F_0$。因此，承载功能与储能功能未被分离。根据第 3.5 节，一种固有稳健设计概念是功能分离，另见第 3.5 节第 3 个案例研究。这种所要求的功分离仅在带调平的空气悬架中实现：

#eqn("3.19", $ F(t) = F_0 + F_p(t) + F_a(t). $)

如第 3.3 节所讨论的，主动悬架与被动或半主动悬架之间的区别，在考察穿过图 3.26c 中虚线所标出的系统边界的单位时间能量流时变得清晰。

必须考虑三种能量流。第一，机械功 $P_a = P_a(F_a)$，它每单位时间通过主动部件的执行器作用于悬架系统。功率 $P_a$ 可正可负，即输入或输出。第二，激振功 $P_r = P_r(F_r) = v D_s$ 每单位时间来自车辆以速度 $v$ 沿起伏路面的运动（波的幅值为 $hat(z)_r$）。在后一种情况下，能量取自驱动系统，用于克服附加阻力 $D_s$。该阻力与车轮的滚动阻力相叠加，后者主要由车轮弹性体内以及轮胎与路面之间的黏弹塑性变形以及空气阻力决定。第三，也是最后，每单位时间在阻尼器中耗散的能量为 $P_d(F_d) = -|dot(Q)|$。由热力学第二定律，该功率总是负的。它产生热流 $dot(Q)$。因此，任何承载系统的热力学第一定律为

#eqn("3.20", $ P_a(F_a) + P_r(F_r) = |dot(Q)| quad => quad cases(P_r(F_r) = |dot(Q)| & "被动/半主动", P_a(F_a) + P_r(F_r) = |dot(Q)| & "主动".) $)

式（3.20）是把主动系统与被动或半主动系统分类的基础，参见第 3.4 节。由第一个能量平衡 $v D_s = P_r(F_r) = |dot(Q)|$ 容易导出（a）被动或（b）半主动悬架系统所耗能量的上界。忽略轮胎耗散，两种情况下能量方程均为

#eqn("3.21", $ v D_s = integral_0^(2 pi) k_w (z_r - z_w) dot(z)_r dif (Omega t) = integral_0^(2 pi) b_b dot(z)^2 dif (Omega t). $)

角激励频率 $Omega = (2 pi v) \/ lambda$ 由路面起伏的波长 $lambda$ 与行驶速度 $v$ 确定。为简化计算，假定 $m_w << m_b$。因此，相对压缩量可近似为 $dot(z) = dot(z)_w - dot(z)_b approx dot(z)_w$。此时，最后一个积分即功率损失为 $|dot(Q)| = pi b_b hat(z)_w^2 Omega^2$。第一个积分即路面作用于悬架系统的功在任何情况下都小于或等于 $pi k_w hat(z)_w hat(z)_r$。车辆沿起伏路面行驶所需的功率为

#eqn("3.22", $ D = D_s + "空气阻力" + "滚动阻力", quad D_s <= pi/v dot (k_w^2 hat(z)_r^2)/b_b. $)

空气阻力与滚动阻力都随 $v$ 增大而增大，而由悬架系统引起的阻力则随 $v$ 增大而减小。这是因为被动阻尼器随速度升高而动态变硬。在 $Omega -> infinity$ 的渐近极限下，悬架系统在能量上变得保守：能量储存仅发生在轮胎中。

若只考虑能量效率，阻尼器就应被刚性杆取代。这当然没有意义，如图 3.27 的冲突图所示。图中给出了悬架系统此前被忽略的两项功能作为坐标：作为行驶安全性度量的相对车轮载荷变化，以及作为乘坐舒适性度量的车身加速度。在讨论这一点之前，我们先讨论上文图 3.26 中绘出的（a）被动系统与（b）半主动系统之间的区别。两种系统都没有主动力，$F_a equiv 0$。对于（a）被动系统，常微分方程（3.14）–（3.16）的参数 $b_b, k_b, b_w, k_w$ 是常数。对于（b）半主动系统，参数 $b_b(t), k_b(t)$ 可以随时间变化。半主动阻尼器或半主动空气弹簧使这一点成为可能。在第一种情况下，通过调节阀开度来改变阻尼常数。在第二种情况下，通过调节气体体积 $V_0$ 来调节弹簧常数，而不对气体做机械功。调节通过打开或关闭连接相邻容积的气动阀实现。对于循环激励，刚度为 $k_b(t) = k_b(t + T)$，其中 $T = 2 pi \/ Omega$ 为循环时间。因此，对于半主动空气弹簧，悬架系统由 Hill 与 Mathieu 微分方程描述 [18]：

#eqn("3.23", $ m_b dot.double(z) + k_b(t) z = 0. $)

必须强调，只有采用（c）主动系统，才能把车身运动理想地与车轮运动隔离开。这可以通过用受控主动力 $F_a(t)$ 动态平衡弹簧力（以及平衡寄生阻尼力）实现。由式（3.14）至（3.16）可知，若主动力按规则 $F_a(t) = k_b z = k_b(z_w - z_b)$ 控制，则存在理想隔振，即 $dot.double(z)_b = 0$。对于未来的自动驾驶车辆，理想隔振变得越来越重要。

被动与半主动系统中存在的附加阻力 $D_s$ 可以通过主动系统减小。理想主动系统中没有阻尼器。因此，对理想主动系统有 $|dot(Q)| -> 0$ 且 $D_s -> 0$。下面分析空气悬架或油气悬架所提供的可能性。

==== 3.6.2.5　改变压缩力的主动与被动途径

为区分改变压缩力的主动与被动物理效应，考察压缩力 $F$（式（3.18））的对数导数：

#eqn("3.24", $ (dif F)/F = (dif p)/(p - p_e) + (dif A)/A. $)

把微分记号 $dif$ 替换为设计点处的差分 $Delta$，得到

#eqn("3.25", $ (Delta F)/F_0 approx (Delta p)/(p_0 - p_e) + (Delta A)/A_0. $)

一般而言，对于主动系统，式（3.24）中 $dif p = dif p_p + dif p_a$，$dif A = dif A_p + dif A_a$。只有主动调节需要外部能量。压力与承载面积的被动调节都由弹簧的相对压缩 $z = z_w - z_b$ 引起。滚动气囊的型面支承（以型面活塞或型面外导向的形式）导致 $A(z)$，参见图 3.28。例如，承载面积通过预先规定的运动学关系成为压缩量 $z$ 的函数。由此可得

#eqn("3.26", $ dif A = dif A_p + dif A_a = (partial A)/(partial z) |_a dif z + dif A_a = A' dif z + dif A_a. $)

类似地，气体压力的变化 $dif p$ 可有被动与主动部分：$dif p = dif p_p + dif p_a$。在一个渐近的、因而简化的模型中，压力的变化可以是等熵的（$s = "const"$）或等温的（$theta = "const"$），参见第 4.3.5 节。前者是"快速"过程的良好模型，即循环时间 $T$ 必须远短于气体的热松弛时间；后者是"慢速"主动系统的良好模型。由压缩机实现的空气弹簧调平功能就是这样的慢速主动系统。这里，气体有足够的时间向环境温度热松弛。应当强调，等熵或等温渐近仅在初步设计研究中需要；对于观测器模型，热松弛可以很容易地计算，参见第 4.3.5 节。

对于"快速"与"慢速"两种过程，热力学状态的变化都是正压的，因为两种情况下压力都只是气体密度的函数：$p = p(rho, s = "const")$ 或 $p = p(rho, theta = "const")$。因此，体积平均压力 $p$ 只是气体体积 $V$ 与气体质量 $m$ 的函数。气体质量只能通过（iii）主动方式由压缩机把气体从环境输送到压力腔来改变：$dif m = dif m_a$。气体体积在空气弹簧被压缩时（i）被动地改变；通过打开或关闭连接气体容积与附加气体容积的阀，气体体积可以（ii）半主动地改变；最后，通过使活塞抵抗空气弹簧内的气体压力运动，气体体积可以（iii）主动地改变。被动与主动方式之和为 $dif V = dif V_p + dif V_a$。定义位移面积 $A_d := -dif V \/ dif z$，压力变化为

#eqn("3.27", $ dif p = (partial p)/(partial V) |_(m, s) (-A_d dif z + dif V_a) + (partial p)/(partial m) |_(V, theta) dif m_a. $)

由此，压缩力（式（3.18））的对数导数（式（3.24））变为

#eqn("3.28", $ (dif F)/F = [ -A_d/(p - p_e) (partial p)/(partial V) |_(m, s) + A'/A ] dif z + 1/(p - p_e) (partial p)/(partial V) |_(m, s) dif V_a + 1/(p - p_e) (partial p)/(partial m) |_(V, theta) dif m_a + (dif A_a)/A. $)

在设计点有 $A_d -> A_(d,0)$，$A -> A_0$，$A' -> A'_0$，$p -> p_0$，$F -> F_0 = p_0 A_0$，$m -> m_0$。因此，对于气体体积的"快速"变化与气体质量的"慢速"变化，由第 4.3.5 节有渐近极限

#eqn("3.29", $ (partial p)/(partial V) |_(m, s) -> -gamma p_0/V_0, quad (partial p)/(partial m) |_(V, theta) -> p_0/m_0. $)

这里，等熵指数记为 $gamma$。因此，对数导数变为

#eqn("3.30", $ (Delta F)/F_0 = F_p/F_0 + F_a/F_0 = k_b z/F_0 + F_a/F_0, $)

其中刚度简记为

#eqn("3.31", $ k_b := F_p/z = m_b g [ gamma p_0/(p_0 - p_e) A_(d,0)/V_0 + A'_0/A_0 ], $)

主动力贡献为

#eqn("3.32", $ F_a/F_0 = p_0/(p_0 - p_e) [ m_a/m_0 - gamma V_a/V_0 ] + A_a/A_0. $)

==== 3.6.2.6　主动空气弹簧的固有稳健设计概念

由刚度式（3.31）可知，在 $p_0 >> p_e$（此条件通常满足）且通过调平功能即作为执行器的压缩机把 $V_0$ 控制为恒定的条件下，车身固有频率与车身质量 $m_b$ 无关：

#eqn("3.33", $ omega_b := sqrt(k_b/m_b) = sqrt(g [ gamma A_(d,0)/V_0 + A'_0/A_0 ]). $)

因此，由于两项功能——第一是势能储存，第二是使车身相对于车轮调平到预定距离——的分离，系统是固有稳健的。这样，它对载荷变化是自适应的，即能补偿载荷中的不确定性。这就是空气悬架成为商用车与轨道车辆标准配置的原因。"功能分离""自适应"与"补偿"三条原则是第 3.5 节所讨论的七条固有稳健设计概念中的三条。

由式（3.20）至（3.25）可看出具有多个容积的空气弹簧的半主动性质：通过调节体积 $V_0$，刚度以及动态行为被改变。但半主动控制无法防止运动病。因此，下一节讨论如何实现主动力 $F_a$。

对于主动系统，相关循环时间为 $T = 2 pi \/ omega_b ~ 1$ s。在可比时间内改变气体质量 $m_a$ 是不可行的。因此，改变气体质量仅限于悬架系统的调平功能。动态地调节气体体积 $V_a$ 可以通过泵送油液（例如用齿轮泵）实现，油气悬架系统正是这样做的。对于空气悬架系统要成为主动空气弹簧，只有调节承载面积是可行的 [6]。因此，对于"快速"循环力 $F_a(t) = F_a(t + T)$，式（3.32）简化为

#eqn("3.34", $ F_a = p_0 A_a. $)

==== 3.6.2.7　主动空气弹簧十二年研发历程中的里程碑

图 3.29 以时间线的形式展示了主动空气弹簧十二年研发历程中的里程碑。从最初的想法出发，研发经由首个原型——它通过液压驱动的凸轮机构实现承载面积的调节 [4]——发展到采用两个相连的液压膜片执行器的第二个原型 [20]。我们能够显著减小原型的安装空间与重量。其结果是完全集成到主动空气弹簧活塞中的液压膜片执行器（图 3.32）。为确保相对力变化 $F_a \/ F_0$ 尽可能大，采用了双波纹气囊空气弹簧。图 3.28c 展示了由一根杆连接两个活塞的结构。此时承载面积描述一个圆环。

两个活塞都装有执行器，在 $F_0 = 2850$ N 的静载荷下允许总力变化 $F_a approx plus.minus 1$ kN。双波纹气囊主动空气弹簧的另一个优点是通过双作用缸实现两个执行器的液压耦合。因此，空气弹簧的能量需求得到降低，因为只需设置差分力，这与机械摇臂类似 [43]。此外，通过波纹气囊复位执行器可以回收能量。图 3.30 展示了包括两个执行器活塞与液压耦合的主动空气弹簧概念。执行器可由不同的工作原理驱动；技术原型采用液压驱动。

表 3.3 给出了所开发的主动空气弹簧的主要特性。图 3.31 展示了按这些参数设计的第二个原型。

两个执行器是主动空气弹簧的核心。它们作为单作用液压直线执行器工作。复位通过波纹气囊与空气弹簧中的压力完成。为把载荷分布到波纹气囊上，活塞被分为四个扇形段 [5]，每一段可沿径向移动至 $plus.minus 3$ mm [22]。这些扇形段由通过滑动衬套安装在活塞中的活塞杆引导。膜片织布以低摩擦且无泄漏的方式密封执行器 [22]。图 3.32 展示了上执行器的结构。

影响主动悬架系统性能的因素有：

1. 可以调节执行器力的最大速度；

2. 最大执行器力 $F_("a,max")$；

3. 控制概念与所选控制器。

#fig("3.29", [主动空气弹簧研发历程中的里程碑 [21, 22, 39]])

我们在技术原型的开发中考虑了所有这些因素。设计参数（例如车身质量）中的不确定性按照韧性产品开发的理念得到了考虑 [25]。

下面给出主动空气弹簧最优设计与运行所需的结果。

1. *执行器速度。* 主动悬架系统可分为工作频率高达 5 Hz 的慢速主动系统与工作频率高达 30 Hz 的快速主动系统。我们证明了慢速主动系统足以改善乘坐舒适性并避免运动病 [20]。所开发执行器的传递函数近似对应于截止频率为 5 Hz 的一阶低通滤波器 [23]。

2. *执行器力。* 我们证明，约 1 kN 的执行器力足以影响具有表 3.2 所示特性的汽车的竖直动力学 [20]。即使有更大的可用力，乘坐舒适性也不会进一步改善。

3. *控制器。* 控制概念由规定执行器力的主控制器与通过液压膜片执行器实现所需执行器力的副控制器组成 [20]。主控制回路的结构与参数决定主动系统的性能。我们通过 H2 优化设计了控制器 [32]。所得控制器结构包括一个结合预览功能的天空钩（skyhook）控制器。预览功能显著提高了主动系统的性能，从而得到几乎理想的主动系统 [32]。因此，路面激励 $z_r$ 及其速度 $dot(z)_r$ 与加速度 $dot.double(z)_r$ 以及车身速度 $dot(z)_b$ 被静态反馈。出于稳定性原因，未采用更复杂的动态控制器 [24]。表 3.4 列出了所实现的控制器参数。

所设计的控制器对不确定参数（如变化的车身质量 $m_b$ 或车轮刚度 $k_w$）是稳健的。图 3.33 表明结果总是接近主动帕累托线。控制器按黑色曲线所示的名义构型设计。对于每种构型，作为参考重新计算主动系统的帕累托线。如第 5.4.5 节与 [24] 所示，控制器对激励中的不确定性同样是稳健的。

主动空气弹簧的例子将在本书多个章节中使用。第 5.4.5 节介绍了采用主动悬架系统改善乘坐舒适性的可能途径。这些实验研究在硬件在环试验台上实现。这些试验的模型不确定性见第 4.3.4 节。该执行器还作为韧性过程链的例子（见第 6.3.7 节）。

#fig("3.30", [带相连液压执行器的双波纹气囊主动空气弹簧 [20]])

#fig("3.31", [主动空气弹簧的技术原型 [20]])

#fig("3.32", [带四个扇形段的液压膜片执行器剖视图 [20]])

#fig("3.33", [采用带预览的天空钩控制器时，以 100 km/h 在高速公路上行驶（方形）条件下不确定系统参数对主动空气弹簧的仿真影响 [20]])

#tab("3.3", [主动空气弹簧的重要特性 [20]], table(
  columns: (auto, auto),
  align: left + horizon,
  inset: (x: 12pt, y: 4pt),
  stroke: (x, y) => (top: 0.6pt, bottom: 0.6pt),
  table.header([参数], [数值]),
  table.cell(colspan: 2, align: left)[#text(weight: "bold")[总体参数]],
  [静载荷 $F_0$], [2850 N],
  [执行器力 $F_a(z = 0)$], [$plus.minus 1180$ N],
  [静压力 $p_0$], [14 bar(a.)],
  [总承载面积 $A_0$], [$(2195 plus.minus 910)$ mm²],
  [最大挠度 $z_("max")$], [$plus.minus 70$ mm],
  [空气弹簧体积 $V_0$], [2.2 l],
  table.cell(colspan: 2, align: left)[#text(weight: "bold")[上活塞]],
  [活塞直径 $d_(p,1)$], [$(105 plus.minus 6)$ mm],
  [外直径 $d_(o,1)$], [140 mm],
  [承载面积 $A_1$], [$(11.740 plus.minus 570)$ mm²],
  [扇形段高度 $h_("seg",1)$], [76 mm],
  table.cell(colspan: 2, align: left)[#text(weight: "bold")[下活塞]],
  [活塞直径 $d_(p,2)$], [$(94 minus.plus 5)$ mm],
  [外直径 $d_(o,2)$], [127 mm],
  [承载面积 $A_2$], [$(9545 minus.plus 340)$ mm²],
  [扇形段高度 $h_("seg",2)$], [76 mm],
))

#tab("3.4", [所实现的带预览天空钩控制器], table(
  columns: (auto, auto),
  align: left + horizon,
  inset: (x: 12pt, y: 4.5pt),
  stroke: (x, y) => (top: 0.6pt, bottom: 0.6pt),
  table.header([参数], [数值]),
  [$k_(dot(z)_b)$], [$-1750$ Ns/m],
  [$k_(z_r)$], [$-3860$ N/m],
  [$k_(dot(z)_r)$], [$-1016$ Ns/m],
  [$k_(dot.double(z)_r)$], [$-18.29$ Ns²/m],
))

=== 3.6.3　三维伺服压力机

#authors[马克西米利安·诺尔（Maximilian Knoll）、弗洛里安·霍佩（Florian Hoppe）、彼得·格罗歇（Peter Groche）]

成形机用于提供成形与引导模具所需的成形力与能量。根据要求的不同，采用不同类型的机器。由于下游市场的波动，对产品进而对成形工艺的要求可能变化极大。由于成形机投资高昂，预测未来需求并选择最优机型十分重要。

通常，机型分为力驱动、行程驱动与能量驱动机器。它们的共同点是都驱动一个沿水平或竖直轴引导模具的压力机滑块。能量驱动机器（如锻锤）以滑块动能的形式提供规定的成形能量；力驱动机器（如液压机）在整个滑块运动范围内提供规定的最大力，此时实际滑块运动由输入能量或力以及反作用力决定。相比之下，常规行程驱动机器由电驱动、离合器、飞轮与曲柄驱动组成，因此提供预定的滑块运动模式 [54]。不可修改的滑块运动模式（例如正弦运动）限制了应用领域。

通过集成伺服驱动，出现了新型压力机以克服这些局限。这些伺服压力机允许借助控制系统与算法调节滑块运动。然而，这些机器迄今只允许滑块沿一个方向运动。为获得更复杂的几何形状以利用难以变形的材料，往往不得不采用专用机器或复杂的模具设计。

专用工艺的一个突出例子是摆动成形。摆动成形时，具有小接触面积的模具在工件上滚动并逐步使其成形 [8]。摆动成形压力机的成形力大幅降低，其平移滑块运动上附加了旋转运动。平移滑块运动可以自由编程，而旋转运动则只能分有限档适应工艺。

经典的一维运动行程驱动压力机面向高生产率设计，并在过去几十年中证明了自身价值。特别是带飞轮的行程驱动压力机能每分钟生产大量零件。但它们仅限于一个自由度的滑块运动。如今的伺服压力机提供了更高的灵活性，如第 6.21 节所述；然而它们不能提供专用压力机为充分发挥个别成形工艺潜力所使用的运动模式。

由以上讨论可见，经典压力机与专用压力机要么提供高生产率，要么提供专用运动。一旦做出成形机的投资决策，在运动模式与生产率方面的灵活性就非常有限。由于上游与下游市场条件和要求的不确定性，现代生产系统应当能够切换到多种工艺与过程链。这只能通过高成本地购置不同机型来实现。

此外，生产中出现的扰动（如材料性能波动）难以控制。由于现有机器概念提供补偿这些扰动的可能性非常有限，因此对材料和工艺参数设定了严格的公差要求并持续监测。不过，提高工艺的自适应性一直伴随着生产率下降以及需要安装额外的驱动系统。

因此，我们的目标是结合不同压力机类型的优点，并在不损失生产率的前提下实现自适应性。一种新途径是对压力机滑块的三个点进行独立驱动 [16]。这三个点的独立运动允许滑块按任意期望的三自由度（dof）运动。机械压力机高度依赖刚性设计以获得高精度，而自由的三自由度滑块运动允许借助控制系统 [17] 补偿机械不精确性、弹性与扰动。因此，可以摆脱以往的设计约束并追求新的设计目标。

Scheitza [45] 用一个 1 吨压力机力的机械演示样机（图 3.34）证明了上述新三维伺服压力机概念的理论设想是可行的。三个滑块点各自由独立的压力机传动机构驱动，该机构由偏心运动学与改进的肘杆运动学组成。为调节模具的闭合高度，另有两个丝杠运动学机构修正压力机传动机构。多项研究表明，新压力机概念可以扩展工艺极限并组合多种工艺，从而提高灵活性与生产率。对扰动作出反应的能力为控制产品性能铺平了道路，参见第 5.3.2 节。

在成功验证三维伺服压力机概念后，它从 1 吨压力机力的原型放大到 160 吨压力机，如图 3.34 所示。压力机力放大 160 倍，而几何尺寸仅放大约 4 倍。这带来了许多具有挑战性的尺寸效应。原型中使用的滚动轴承在此尺度下在承载能力与尺寸方面达到技术极限。压力机设计中通常使用的滑动轴承存在轴承间隙，该间隙沿运动链累加。对这一尺寸效应的研究促成了新型滚动—滑动组合轴承的开发，如第 5.4.2 节所述。通过集成这种组合轴承设计，轴承尺寸减小，同时轴承的使用寿命与刚度得到提高 [47]。

放大安装较大模具的能力伴随着滑块尺寸的增大。但要在 1600 kN 压力机上获得相同的倾斜角，滑块驱动点必须覆盖更大的距离，即所谓行程高度。因此，行程高度必须从 41 mm 放大到 100 mm，同时附加 200 mm 的闭合高度调节。除技术约束与可放大性规律外，放大压力机时还必须遵守基础设施部门的要求与限制。由于相应的最大安装面积与高度，压力机运动学的线性放大被证明不可行。为在所需尺寸下实现三个传动机构，对各个杠杆进行了重新布置，参见图 3.34。行程高度的放大导致宽高比减小。

在放大传动机构尺寸的过程中，绝对制造公差增大并在运动链中累加。这些公差对滑块定位精度进而对产品质量有显著影响 [17]。挑战在于制造长度达 2000 mm ± 20 µm 且材料性能均匀的单个零件。

除制造单个零件外，装配与运输也带来新的放大挑战。由于基础设施限制，压力机无法在运行现场完全组装。创新产品的开发伴随大量不确定性，特别是在功能方面。这需要降低不确定性与成本的策略。因此，压力机必须在一个组装地点完成组装，且所有功能也必须在那里测试。为使运输成本与装配工时之间的总成本最小，压力机被设计为可拆卸为两部分，运输到运行现场后用专用设备在数小时内重新组装。

机电装置必须放大以驱动放大后的传动机构并提供压力力。压力机需要高扭矩，而典型电机提供高转速、低扭矩。原型配备了齿轮箱以增大扭矩传递，但这带来了效率降低、刚度下降、安装空间大、重量增加与维护等缺点。因此，160 吨压力机不能放大的齿轮箱；于是期望采用直接驱动设计，而这需要高扭矩驱动。高扭矩驱动的直径显著大于典型驱动，因为电机中的扭矩随定子长度线性缩放、随定子直径二次缩放。为在偏心轴上获得对称扭矩，160 吨压力机的每个偏心轴配备 2 个扭矩驱动，其轴与偏心轴正向联接。

典型的滑块运动（如压力机行程或摆动运动）可以采用现有压力机控制方式，即驱动运动决定滑块运动。但三维伺服压力机设计用于控制实际产品性能，如第 5.3.2 节所述。因此它允许滑块作任意三维运动，这需要控制上的范式转变。控制方法可以借用机器人控制，其中驱动在闭环过程中被控制，而运动学通过逆运动学以开环方式控制 [28]。最初的控制方法在仿真中进行了研究，并在原型上实现与验证。该方法对应于图 3.35 所示的 V 模型，其基础是把验证阶段的经验反馈到设计阶段。由于知识缺乏在创新研究项目中起主要作用，早期验证阶段对于能够适应新的认识至关重要。在原型上执行耗时的设计与验证步骤，可以显著减少 160 吨三维伺服压力机的这些步骤，从而缩短调试时间并降低风险。

早期验证阶段表明，由于有限的安装空间不允许采用具有最大机械刚度的压力机设计，压力机弹性对精度影响更大。因此，必须借助刚度模型与主动措施（即第 5.4.1 节所述的运动学闭环控制）来提高较低的被动刚度。运动学的闭环控制需要实时调整驱动运动，从而实时求解逆运动学。由于丝杠与滑块运动学没有显式解，采用了实时优化程序，但计算成本高昂。不过，更高的控制速度只能通过更短的采样时间实现 [28]，因此优化步骤必须与控制并行化。在原型上进行的稳定性分析实验证明了时至今日仍阻碍工业滑块闭环控制的不确定性效应。原型上的早期分析还促成新的稳健控制方法的开发，见第 6.1.7 节。

#fig("3.34", [1 吨与 160 吨三维伺服压力机的运动学对比])

压力机运动控制的一个重要方面是在三个自由度上测量实际滑块位置。接触式测量滑块位置虽然最精确，但必须布置在工作区域内，因此对潜在损伤而言稳健性较低，参见第 5.2.4 节。另一方面，视觉测量方法必须在采样率与精度之间权衡，并受油雾、照明条件等影响。为获得稳健且精确的位置 [7]，在靠近滑块的传动机构中布置了力传感器与位置传感器，并与观测器模型相结合。

对滑块力的附加测量有两个任务：（A）实现精确的力控制；（B）保护机器防止过载。由于力流中的直接力测量在放大时达到技术极限，只能采用间接力测量。这要求结构具有线弹性行为与连续截面。为减小不利影响，测量应靠近滑块。连接传动机构与滑块轴承的驱动杆由于其理想的线性非常适合这一任务。但由于其长度与几何不确定性，预计会出现轻微屈曲。若只在一个侧面测量，屈曲会扭曲力测量。因此，在驱动杆上安装了三只压电力传感器。补偿屈曲效应的一种方法是通过软件计算各传感器的平均值；另一种方法是把压电传感器用作电路来计算平均值：通过把压电晶体串联，其电荷在物理上相加，这实现了与取平均相同的功能，但精度提高到三倍。

除控制系统外，大多数软件模块同样基于原型进行开发与验证。这包括用户界面、传感器评估、逻辑、运动控制与实时通信等功能。用户界面由工业 PC 运行，通过非实时以太网与可编程逻辑控制器（PLC）通信；而 PLC、传感器与驱动之间的实时通信是必需的。这还涉及正向联接的扭矩驱动的同步。与原型不同，驱动偏心传动机构的每根轴都配备两个 3500 Nm 的扭矩驱动。为把两个驱动的扭矩相加并防止两个驱动相互对抗，两个驱动在主—从设置下同步其扭矩。主驱动由运动学压力机控制器控制，第二个驱动直接与测得的主动扭矩关联，从而支持其运动。

由于随时间变化的研究任务需要可修改的软件，安全功能必须外包给不可修改的硬件。因此，安全功能由传感器和额外的安全 PLC 执行。尽管三维伺服压力机的功能安全设计参照典型压力机以符合机械指令 2006/42/EC [12]，其机械安全仍需要多项创新。

一方面，实际压力机力用作过程与控制变量；另一方面，力传感器也防止过载。发生故障时达到最大力时，机器运动减速到零。由于运动涉及三个自由度，滑块简单地向上运动可能损坏模具。新的闭合力控制允许滑块安全地向上运动到有限力并在模具锁止后停止。与典型伺服压力机不同，三维伺服压力机的丝杠运动学设计为在工艺过程中连续调节死点。由于工艺过程中丝杠中的动能很高，对初始原型设计进行了多次改型。这涉及大量动能转化为热量。因此，三维伺服压力机安装了高效丝杠。然而，转化的热量取决于载荷与运动历程，这就是为什么两个丝杠螺母还额外配备温度传感器监测。与丝杠相关的第二个安全方面是维持机械工作区域。一方面，必须保护每个单独丝杠的机械限位。与原型不同，放大版的丝杠力大于机械承载能力，因此需要基于传感器的终点限位。然而，由于潜在动能很高，无法保证丝杠在到达终点限位时及时减速。因此，在终点限位之前集成了第二个用于减速的传感器。另一方面，工作窗口非线性地取决于两个丝杠位置。虽然控制软件保证保持这些边界条件，额外的非接触式传感器监测对工艺窗口的遵守情况。为提高控制性能与精度，在每个关节中集成了滚动—滑动组合轴承。这些轴承通过多个回路润滑，并对流量、压力与温度进行监测。

由于具有 8 个伺服驱动，三维伺服压力机需要最大 1.2 MW 的电功率，在最高 100 次/分钟的速度下产生 160 吨的名义机械压力机力。其中，偏心驱动各贡献 100 kW 以支持最大速度，而丝杠驱动各为 300 kW。丝杠运动学设计用于高力传递，允许在工艺过程中自由调节传动机构而不受反作用力干扰。但丝杠只能在规定的工艺窗口内运动，这决定了可实现的行程与闭合高度。丝杠位置的工艺窗口（图 3.36a）也可以映射到闭合高度与行程高度，见图 3.36b。由此得到 500 至 700 mm 的闭合高度范围以及 25 至 100 mm 的行程高度调节，见图 3.36b。

偏心运动学导致偏心驱动的力传递与位置相关，从而使最大滑块力也与位置相关。在假定系统为非弹性系统的条件下，上下死点处可达到无限传动比。三维伺服压力机的名义力在到达下死点之前 $phi_("ecc",i) = plus.minus 16 degree$ 处达到。最大力在两个死点之间达到最小值。

由于通过中心丝杠耦合的三个传动机构呈 120° 布置，偏心机构可以独立控制，如图 3.34 所示。因此，既可以实现平移行程，也可以实现摆动运动，以及介于两者之间的任何运动。

100 mm 的最大行程高度与滑块轴承之间的距离决定最大俯仰角为 3.44°、最大滚转角为 2.97°。

从 2008 年 1 吨压力机的初步设计开始，160 吨压力机得到开发，同时于 2011 年开始生产首批零件，参见图 3.37。在随后的几年中，随着单个零件生产的推进，压力机得到进一步细化。2015 年，随着首个齿轮箱的装配，达到了第一个重要里程碑。同年，三维伺服压力机的核心部件得以实现。上部分的制造始于 2017 年，并以最后一个齿轮箱的装配——形成完全集成的齿轮箱——而告完成。随后，在组装现场进行了下部分的装配与压力机的冷态调试，确保了三维伺服压力机的功能。冷态调试之后，压力机被运输到运行现场，在那里进行最终定位与调试。

#fig("3.35", [采用 V 模型的三维伺服压力机开发方法缩放与设计])

#fig("3.36", [三维伺服压力机在最大电机功率下最小工艺力组合下的工艺窗口：a 作为丝杠位置的函数；b 变换为闭合高度与行程高度])

#fig("3.37", [2008 年至 2019 年三维伺服压力机开发时间线])

#refs-head()

#refs((
  [1], [Ackermann J (2002) Robust control: the parameter space approach, 2nd edn. Communications and control engineering. Springer, London],
  [2], [Ashby MF, Jones DRH (2005) Engineering materials. Elsevier/Butterworth-Heinemann, Amsterdam],
  [3], [Baucells M, Borgonovo E (2013) Invariant probabilistic sensitivity analysis. Manag Sci 59(11):2536–2549. https://doi.org/10.1287/mnsc.2013.1719],
  [4], [Bedarff T (2017) Grundlagen der Entwicklung und Untersuchung einer aktiven Luftfeder für Personenkraftwagen. Forschungsberichte zur Fluidsystemtechnik, vol 10. Shaker, Herzogenrath. Dissertation, TU Darmstadt],
  [5], [Bedarff T, Hedrich P, Pelz PF (2014) Design of an active air spring damper. In: Murrenhoff H (ed) 9th international fluid power conference (9th IFK). HP – Fördervereinigung Fluidtechnik, Aachen, pp 356–365],
  [6], [Bretz A, Calmano S, Gally T, Götz B, Platz R, Würtemberger J (2015) Darstellung passiver, semi-aktiver und aktiver Maßnahmen im SFB 805-Prozessmodell. Preprint],
  [7], [Calmano S, Schmitt S, Groche P (2013) Prevention of over-dimensioning in light-weight structures by control of uncertainties during production. In: International conference on "New developments in forging technology". MAT INFO Werkstoff-Informationsgesellschaft mbH, Fellbach, pp 313–317],
  [8], [Calmano S, Hesse D, Hoppe F, Traidl P, Sinz J, Groche P (2015) Orbital forming of flange parts under uncertainty. In: Pelz PF, Groche P (eds) Uncertainty in mechanical engineering II, vol 807. Applied mechanics and materials. Trans Tech Publications, pp 121–129],
  [9], [de Secondat Montesquieu C (1750) The spirit of laws (Nourse J, Vaillant P in the Strand, London). Translated from the French of M. de Secondat, Baron de Montesquieu],
  [10], [Efron B (1979) Bootstrap methods: another look at the jackknife. Ann Stat 7(1):1–26. https://doi.org/10.1214/aos/1176344552],
  [11], [Enss GC, Gehb CM, Götz B, Melz T, Ondoua S, Platz R, Schaeffner M (2016) Device for optimal load transmission and load distribution in lightweight structures (Kraftübertragungsvorrichtung). Patent DE 10 2014 106 858 A1],
  [12], [European Parliament (2006) Council of the European Union: Directive 2006/42/EC of the European Parliament and of the council of 17 may 2006 on machinery, and amending directive 95/16/EC. Official J Eur Union. https://eur-lex.europa.eu/eli/dir/2006/42/oj],
  [13], [Feldmann R, Gehb CM, Schaeffner M, Matei A, Lenz J, Kersting S, Weber M (2020) A detailed assessment of model form uncertainty in a load-carrying truss structure. In: Model validation and uncertainty quantification, vol 3. Conference proceedings of the Society for Experimental Mechanics series. Springer],
  [14], [Fowlkes WY, Creveling CM (2012) Engineering methods for robust product design: using Taguchi methods in technology and product development. Engineering process improvement series, Addison-Wesley, Reading, Mass],
  [15], [Ghanem R, Higdon D, Owhadi H (2017) Handbook of uncertainty quantification. Springer, Cham],
  [16], [Groche P, Scheitza M, Kraft M, Schmitt S (2010) Increased total flexibility by 3D servo presses. CIRP Ann 59(1):267–270],
  [17], [Groche P, Hoppe F, Sinz J (2017) Stiffness of multipoint servo presses: mechanics vs. control. CIRP Ann 66(1):373–376],
  [18], [Hagedorn P (1982) Non-linear oscillations, vol 10. The Oxford engineering science series. Clarendon Press, Oxford],
  [19], [Hanselka H, Platz R (2010) Ansätze und Maßnahmen zur Beherrschung von Unsicherheit in lasttragenden Systemen des Maschinenbaus. Konstruktion 2010(11–12):55–62],
  [20], [Hedrich P (2018) Konzeptvalidierung einer aktiven Luftfederung im Kontext autonomer Fahrzeuge. Dissertation, TU Darmstadt. https://tuprints.ulb.tu-darmstadt.de/8469/],
  [21], [Hedrich P, Pelz PF (2018) Einzelradaufhängung für ein Kraftfahrzeug. Patent DE102018127301A1, 31 Oct 2018],
  [22], [Hedrich P, Johe M, Pelz PF (2015) Aktor mit einem linear verlagbaren Stellglied. Patent DE 102015120011 A1, 18 Nov 2015],
  [23], [Hedrich P, Lenz E, Pelz PF (2017) Modellbildung, Regelung und experimentelle Untersuchung einer aktiven Luftfederung in einer Hardware-in-the-Loop-Simulationsumgebung. VDI-Fachtagung Schwingungen 2017. VDI-Berichte Band 2295. VDI Verlag, Düsseldorf, pp 447–460],
  [24], [Hedrich P, Lenz E, Pelz PF (2018) Minimizing of kinetosis during autonomous driving. ATZ Worldwide 120(7–8):68–75],
  [25], [Hedrich P, Brötz N, Pelz PF (2018) Resilient product development – a new approach for controlling uncertainty. In: Pelz PF, Groche P (eds) Uncertainty in Mechanical Engineering III, vol 885. Applied mechanics and materials. Trans Tech Publications, pp 88–101. https://doi.org/10.4028/www.scientific.net/AMM.885.88],
  [26], [Heinrichs D (2015) Autonomes Fahren und Stadtstruktur. In: Maurer M, Gerdes JC, Lenz B, Winner H (eds) Autonomes Fahren: Technische, rechtliche und gesellschaftliche Aspekte. Springer, Berlin, pp 219–239. https://doi.org/10.1007/978-3-662-45854-9_11],
  [27], [Holl M, Rausch L, Pelz PF (2017) New methods for new systems - how to find the techno-economically optimal hydrogen conversion system. Int J Hydrog Energy 42(36):22641–22654. https://doi.org/10.1016/j.ijhydene.2017.07.061],
  [28], [Hoppe F, Pihan C, Groche P (2019) Closed-loop control of eccentric presses based on inverse kinematic models. Proc Manuf 29:240–247. https://doi.org/10.1016/j.promfg.2019.02.132],
  [29], [Ihn T (2016) Data analysis – Fehlerfortpflanzung. Lecture Notes, ETH Zürich],
  [30], [Iooss B, Saltelli A (2016) Introduction to sensitivity analysis. In: Ghanem R, Higdon D, Owhadi H (eds) Handbook of uncertainty quantification. Springer, Cham, pp 1–20. https://doi.org/10.1007/978-3-319-11259-6_31-1],
  [31], [Isermann R (2008) Mechatronische Systeme: Grundlagen, 2nd edn. Springer, Berlin],
  [32], [Lenz E, Hedrich P, Pelz PF (2018) Aktive Luftfederung – Modellierung, Regelung und Hardware-in-the-Loop-Experimente. Forschung in Ingenieurwesen 82:171–185. https://doi.org/10.1007/s10010-018-0272-2],
  [33], [Miner M (1945) Cumulative damage in fatigue. J Appl Mech 12:159–164],
  [34], [Mitschke M, Wallentowitz H (2014) Dynamik der Kraftfahrzeuge, 5th edn. Springer, Wiesbaden],
  [35], [Newton I (1726) Philosophiae naturalis principia mathematica. Tomus Primus, London],
  [36], [Pahl G, Beitz W, Feldhusen J, Grote KH (2007) Engineering design: a systematic approach, third edn. Springer, London. https://doi.org/10.1007/978-1-84628-319-2],
  [37], [Palmgren A (1924) Die Lebensdauer von Kugellagern. Verein Deutscher Ingenieure 68:339–341],
  [38], [Pelz P, Buttenbender J (2004) The dynamic stiffness of an air-spring. In: ISMA2004 international conference on noise & vibration engineering, pp 20–22],
  [39], [Pelz PF, Rösner J (2008) Schwingungsfluiddämpfung- und/oder -federung. Patent DE102008007566B4, 05 Feb 2008],
  [40], [Pelz PF, Holl M, Platzer M (2016) Analytical method towards an optimal energetic and economical wind-energy converter. Energy 94:344–351. https://doi.org/10.1016/j.energy.2015.10.128],
  [41], [Phadke MS (1989) Quality engineering using robust design. Prentice-Hall, London],
  [42], [Rams D, Klatt J (1995) Weniger, aber besser: Skizze für Phonokombination TP 1. Jo Klatt Design und Design Verlag, Hamburg],
  [43], [Rexer M, Brötz N, Pelz PF (2020) Much does not help much: 3D pareto front of safety, comfort and energy consumption for an active pneumatic suspension strut. In: 12th international fluid power conference, pp 37–42. https://doi.org/10.25368/2020.91],
  [44], [Saltelli A, Aleksankina K, Becker W, Fennell P, Ferretti F, Holst N, Li S, Wu Q (2019) Why so many published sensitivity analyses are false: a systematic review of sensitivity analysis practices. Environ Model & Softw 114:29–39. https://doi.org/10.1016/j.envsoft.2019.01.012],
  [45], [Scheitza M (2009) Konzeption eines flexiblen 3D-Servo-Pressensystems und repräsentative Basisanwendungen. Shaker],
  [46], [Sethi A, Sethi S (1990) Flexibility in manufacturing: a survey. Int J Flex Manuf Syst 2(4). https://doi.org/10.1007/BF00186471],
  [47], [Sinz J, Niessen B, Groche P (2018) Combined roller and plain bearings for forming machines: design methodology and validation. In: Congress of the German academic association for production technology. Springer, pp 126–135],
  [48], [Sivak M, Schoettle B (2015) Motion sickness in self-driving vehicles. Technical report, UMTRI-2015-12, Transportation Research Institute, University of Michigan. http://hdl.handle.net/2027.42/111747],
  [49], [Sivia DS, Skilling J (2006) Data analysis: a Bayesian tutorial, 2nd edn. Oxford University Press, Oxford],
  [50], [Stevin S (1582) Tafelen van interest. Christoffel Plantijn, Antwerpen. Neudruck],
  [51], [Sullivan LH (1922) The tall office building artistically considered. West Archit 1922(31):3–11],
  [52], [Vaughan D (2007) The Challenger launch decision: Risky technology, culture, and deviance at NASA. University of Chicago Press, Chicago. Reprint],
  [53], [Vergé A, Pöttgen P, Altherr LC, Ederer T, Pelz PF (2016) Lebensdauer als Optimierungsziel – Algorithmische Struktursynthese am Beispiel eines hydrostatischen Getriebes. O+P – Ölhydraulik und Pneumatik 60(1–2):114–121],
  [54], [Wegener K (2014) Forming presses (hydraulic, mechanical, servo). In: Laperrière L, Reinhart G (eds) CIRP Encyclopedia of production engineering. Springer, Berlin, pp 547–553. https://doi.org/10.1007/978-3-642-20617-7_16695],
))
