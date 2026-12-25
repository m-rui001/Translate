#import "../template.typ": *
#ch-title[第 9 章　迷失太空！定位与建图]
#chapinfo([Damith Herath#super[1]], [(1)坎培拉大学协作机器人实验室，澳大利亚堪培拉 \\ Damith Herath 电子邮箱：Damith.Herath\@Canberra.edu.au])
#sec[9.1　学习目标]
在本章中，你将学习：

#blist([机器人定位问题], [机器人建图问题], [同时定位与建图（Simultaneous Localisation and Mapping, SLAM）问题], [常用概率状态估计技术], [卡尔曼滤波，以及扩展卡尔曼滤波在非线性系统中作为递推状态估计器的作用。])

#sec[9.2　引言]
想象你正在造访一座陌生的城市或国家。也许，如果你和我一样，最先做的事情之一就是下载或打印一份当地地图。或者，确保手机上的导航应用或 GPS 已更新到最新地图。可是，当你穿行于这座新城市时，还记得自己迷路的那次经历吗？即便有了最新地图？同样，你是否想过，自动驾驶汽车是如何知道自己要去哪里的？

图 9.1 展示了一个典型的移动机器人系统架构。它由若干传感器、规划与控制模块以及执行器组成。虽然这些组件的具体实现会因应用和平台而异，但典型的移动机器人系统需要这些基本模块才能运行。首先，内部和外部传感器提供有关机器人及其所处物理世界的信息。接着，各类算法对这些信息进行解释，以估计车辆状态及其环境。然后，利用状态估计来规划机器人的动作，并为执行器生成指令。前面的章节已经介绍了传感器、控制、路径规划和避障。

#fig("figures/472420_1_En_9_Fig1_HTML.svg", "9.1", [移动机器人系统的高层概览：从传感器到算法再到执行器], w: 82%)

本章探讨定位与建图——它们曾被视为机器人学的圣杯，也是任何自主移动机器人在真实环境中导航所需的两种基本能力，自动驾驶汽车（还有火星车！）也不例外。

#subsec[行业视角]
#strong[Guillaume Charland-Arcand]，ARA Robotics。我第一次接触机器人学是在读 CEGEP 期间，当时参加了一个小俱乐部，我们在那里制作相扑机器人参加机器人竞赛。比赛规则很简单：两个机器人在一个圆形黑色擂台上相对而立，擂台边缘由一条白色窄条标出边界，目标是把对方推出场外。我的机器人非常简单：大电机、大轮子、几个传感器、一块 8 位微控制器、我自己设计的电路板，以及几行代码。我在比赛中成绩不算好，但亲手做出一个东西，把机械、电子和软件结合在一起，再看着它自己动起来，这种感觉非常酷。但我觉得自己知道得还不够，于是上大学后决定加入一个专注于多旋翼无人机（UAV）的科研俱乐部，当时这个方向还相当新。我立刻爱上了机器人学的这个分支。它也是移动机器人，就像我当年那台相扑机器人，但可以说是全面强化版。一切都更难：振动更大、非线性动力学更复杂、有效载荷能力有限，而且它还会飞！读硕士时，由于资源匮乏，研究无人机很困难。我说服导师购买了设备，但受预算限制，我们只买得起 1 架无人机。这让事情对我来说复杂得多，因为只要犯一个错误、写错一行代码，无人机就会坠毁。从事控制律设计让这个问题更加棘手。凡是接触过一点控制理论的人都经历过这种情况：在纸上和仿真中总是没问题，但总有一个小小的麻烦，那就是要找到控制器增益，而这通常需要通过实验来完成。挑战在于，既要整定我的控制器并验证控制器软件，又不能弄坏我唯一的那架无人机。正是在这里，我开始接触安全关键工程（safety-critical engineering）及其实践，也就是如何系统化地设计软件和硬件，以保证其不会失效。我并没有严格遵循 DO-178 标准，但它让我对如何开发机器人产品和应用有了新的认识。我开始研究时，SLAM 刚刚开始应用于无人机。当时已有一些 ROS 包，但大多局限于二维，使用 Hokuyo 扫描激光测距仪。也有一些自主无人机在 GNSS 拒止环境中运行的成功演示，但主要还只是在实验环境中做原型验证。如今，Exyn Technologies 和 Skydio 等公司已为工业应用提供具有很高自主性的产品。这些系统能够生成极其精确的三维地图，检测静态和动态障碍物，并在未知环境中以高速规划路径。我认为过去 5 年的技术进步非常重大，为未来的创新奠定了坚实基础，因为自主性任务非常复杂，至今尚未完全解决。

#sec[9.3　机器人定位问题]
任何自主移动机器人要成功部署，都需要回答“我在哪里？”这一问题。例如，图 9.2 给出了一个在局部坐标系中运动的机器人。图 9.2 展示了一个在时刻 $t = k$ 处于未知位置的机器人。机器人定位问题就是确定机器人相对于给定局部坐标系的当前坐标和朝向（机器人面朝的方向）。局部坐标系通常固定在机器人在时刻 $t = 0$ 所在的位置，不过也可以任意选取。机器人还携带自身的坐标系。朝向通常定义为局部坐标系 x 轴与机器人坐标系 x 轴之间的角度差。当机器人在给定时刻 $t = k$ 相对于给定局部坐标系的当前 $(x \, y \, z)$ 坐标和朝向 $(Psi)$ 完全已知时，就称该时刻的定位问题已解决。

#fig("figures/472420_1_En_9_Fig2_HTML.svg", "9.2", [在局部坐标系中运动的机器人], w: 82%)

在所示示例中，机器人已知其起始位置。此时，定位问题可视为一个#emph[跟踪问题]，要求从起点开始相对于初始位置跟踪机器人的运动。反之，若初始位置未知，则定位问题被视为#emph[全局定位问题]。例如，机器人在任意位置开机，且不知道其初始位置。另一个相关问题是#emph[“绑架”]机器人问题：一个已完成正确定位的机器人突然被移动到另一位置，而机器人对此毫不知情。例如，扫地机器人从充电座（已知局部坐标系）出发，突然被用户拿起并放到另一个房间（谁会这么做呢？）。

#subsec[9.3.1　基于里程计的定位]
机器人学中用于获取机器人当前位置的最常用技术之一是使用轮式编码器。里程计（odometry）一词源自希腊语词根（odos——街道，metron——测量），泛指任何利用运动信息推导机器人相对位置估计的技术。类似于车辆上的里程表可指示车辆行驶的距离（自出厂以来的绝对距离，或从任意起点算起的相对距离），轮式编码器可用于根据已知的车轮几何结构和动力学特性计算机器人的相对行驶距离和朝向。这一过程有时称为#emph[航位推算]（dead reckoning）。然而，由于此类系统固有的传感器误差、打滑和其他噪声因素，里程计会随时间累积误差。如图 9.3 所示，如果机器人仅依赖里程计，其位置可能会较快丢失。尽管如此，里程计在机器人学中被广泛用于获取短期定位信息。

#fig("figures/472420_1_En_9_Fig3_HTML.svg", "9.3", [机器人的真实路径（蓝色）与基于里程计的路径估计对比], w: 82%)

#subsec[9.3.2　基于 IMU 的里程计]
惯性测量单元（IMU）是将若干传感器集成于单一封装内的装置，其中包括加速度计和陀螺仪。IMU 可用于测量机器人在三维空间中的线加速度（使用三轴加速度计）以及旋转角速率（使用陀螺仪）。通过对这些信息进行适当积分，可以推算出机器人的速度和行进距离，从而确定机器人的相对位置与航向信息。然而，IMU 存在“漂移”问题，即其误差会随时间不断累积。

#subsec[9.3.3　视觉里程计]
#emph[视觉里程计]是一种利用相机和计算机视觉来获取里程计信息的替代技术。人们已采用多种计算机视觉技术来估计机器人的运动。一般而言，这些技术试图理解相邻帧之间因运动而产生的图像相对变化。一种常见方法是跨帧跟踪一组图像特征（见第 7 章）。这些技术有时会与 IMU 结合使用，以改进估计结果。此类系统通常称为视觉惯性里程计。

#subsec[9.3.4　基于地图的定位]
前述用于解决定位问题的技术只能提供相对信息。换言之，这些技术需要将一系列测量值进行积分，才能推算出机器人的当前位置。另一种替代技术是利用外部地图，通过安装在机器人上的传感器对一系列外部#emph[路标]（也称#emph[信标]或#emph[特征]）进行直接观测，并依据先验地图推断机器人相对于这些路标的当前位置。也就是说，如果已知环境中一组先前已识别路标相对于全局/局部坐标系的坐标（即已经有人构建了该环境的局部地图），并且拥有一台能够重新识别这些路标并测量其相对于自身位置的相对位置的传感器，那么就可以利用#emph[三角测量]在给定坐标系中确定机器人的位置。三角测量利用两个已知位置，通过几何关系“三角测量”或推算出第三个点的位置。要进行三角测量，必须测量未知位置到已知位置（路标）的距离和角度（见图 9.4）。

#fig("figures/472420_1_En_9_Fig4_HTML.svg", "9.4", [基于地图的定位], w: 82%)

考虑一个机器人利用有噪声的传感器观测环境中 $n$ 个位置已知的路标，而机器人当前位置未知；机器人当前位置（未知）为：$upright(bold(x))_r = [x_r \, y_r]$ 到已知路标的测量方位角：$bold(theta) = [theta_1 \, theta_(2 \,) dots.h \, theta_n]^(upright("T"))$ 路标的实际位置（已知）：$upright(bold(x))_i = [x_i \, y_i]^(upright("T"))$ 到路标的实际方位角（未知）：$overline(upright(bold(theta))) (upright(bold(x))_r) = lr([overline(theta)_1 (upright(bold(x))_r) \, overline(theta)_2 (upright("x")_r) \, dots.h \, overline(theta)_n (upright(bold(x))_r))) \]^(upright("T"))$ 其中 $upright("tan") overline(theta)_i (upright(bold(x))_r) = frac(y_i - y_r, x_i - x_r)$

假设测量误差为 $(delta theta_i)$，则可以为每个被观测特征写出测量方位角与实际方位角之间的关系：$theta_i = overline(theta)_i (upright(bold(x))_r) + delta theta_i$ 或

#eqn(none, $bold(theta) = overline(upright(bold(theta))) (upright(bold(x))_r) + delta theta$)
其中

#eqn(none, $delta theta = [delta theta_1 \, delta theta_(2 \,) dots.h \, delta theta_n]^(upright("T"))$)
并假设测量噪声为零均值高斯且相互独立，则协方差矩阵为

#eqn(none, $Sigma = upright("diag") (sigma_1^2 \, sigma_2^2 \, dots.h \, sigma_n^2)$)
于是我们可以构造机器人位置的最大似然（maximum likelihood，ML）估计器：

#eqn(none, $hat(upright(bold(x)))_r = upright("argmin") 1 / 2 [overline(upright(bold(theta))) (hat(upright(bold(x)))_r) - bold(theta)]^(upright("T")) Sigma^(- 1) [overline(upright(bold(theta))) (hat(upright(bold(x)))_r) - bold(theta)]$)
这一问题现在可以作为一个非线性最小二乘问题，采用诸如高斯–牛顿算法之类的技术递归求解。大多数常见的定位算法都假设地标在整个机器人运行期间保持静止。这被称为#emph[静态环境]假设。如果环境中包含移动的地图元素（机器人除外），例如人、车辆和其他机器人，则该环境被视为#emph[动态]的。显然，这类动态元素不适合作为定位地标，而应被视为噪声。在机器人学中，这类地标可以是给定环境中自然出现的视觉显著特征（例如角点和边缘），也可以是人工放置的特征（例如激光逆反射信标）。应使用合适的传感器（前者用相机，后者用激光测距仪）以及相关的信号处理技术，来检测这些特征并测量其相对于传感器坐标系的距离和角度（#emph[方位角]）。#emph[全球定位系统]（GPS）利用机器人与卫星之间的距离信息（通过飞行时间和卫星特定数据获得）进行定位，所采用的是称为#emph[三边测量]的三角测量技术的一种轻微变体，它只需要知道到地标（或卫星）的距离。理想情况下，使用两个以上的地标有助于提高位置估计的精度。前面描述的三角测量情形同样如此。一个相关的问题称为#emph[数据关联]问题，它处理已检测特征的去歧义以及将这些特征与已知地图特征正确关联的问题。GPS 不存在这个问题，因为星座中的每颗卫星都会向接收器发送可唯一识别的信息。

#sec[9.4　机器人建图问题]
在上一节中，我们讨论了如何利用机器人环境中的物体来对机器人进行定位。特别值得关注的是地图的可获得性。这些地图是如何生成的呢？图 9.5 展示了一幅古代塔普罗巴纳（Taprobana，即今斯里兰卡）的地图，由古代数学家兼制图学家克劳狄乌斯·托勒密（Claudius Ptolemy）绘制。该地图使用由当时可用的工具和技术导出的地理坐标绘制而成。如今，这类地图则使用现代测量技术、现代工具和 GPS 位置数据绘制。然而，总体思想仍然相同：对感兴趣的特征（例如等高线、树木、建筑物）进行测量，并将其绘制在固定的坐标系中。你可能会注意到，托勒密的地图与今天该国的地图只有些许相似之处。在古代，由于没有 GPS 可用于定位，水手和制图学家依靠六分仪等仪器观测太阳和星辰，这导致测量和定位存在显著误差。要精确绘制此类地图，就需要精确地测量到这些特征的相对量，并能够精确地在坐标系中定位执行测量的仪器。

#fig("figures/472420_1_En_9_Fig5_HTML.png", "9.5", [托勒密的塔普罗巴纳地图，载于《Cosmographia Claudii Ptolomaei Alexandrini》（1535 年）（今斯里兰卡）（图像作者：Laurent Fries——（Bailey and Durrant-Whyte (2006)），公有领域，#link("https://commons.wikimedia.org/w/index.php?curid=16165526")[https:\/\/commons.wikimedia.org/w/index.php?curid=16165526]）], w: 82%)

部署机器人时，许多情况下可以获得先验地图。例如，在室内建筑中，可以参照建筑师绘制的建筑蓝图，或者在已知且固定的位置放置人工信标（例如对激光有响应的逆反射标记）。然而，这种做法假设建筑结构自原始蓝图以来未发生变化；对于前一种情况，这一假设未必准确；而在大型环境中，人工信标的布置与测量也会变得十分繁琐。此外，建筑物内还有家具等半永久性元素，它们的位置会随时间变化，从而增加地图的时变性。另外，机器人可能需要部署在不存在预先构建地图的环境中。在这种情况下，机器人需要自行建图。定位问题因其低维特性而相对容易处理，但建图问题则困难得多，尤其是在大型环境中。

#subsec[9.4.1　占据栅格地图]
机器人学中用于建图的较简单技术之一是占据栅格地图。占据栅格地图常用于二维建图场景，利用栅格布局描述机器人所在环境的平面图。图 9.6 展示了一个室内环境的小型占据栅格地图。灰色阴影表示传感器（此处为激光测距仪）检测到障碍物的位置。“地图”中较稀疏的区域表示这些位置存在障碍物的确定性较低。蓝线表示建图过程中机器人的路径。如果你想知道机器人的路径是如何生成的，我们使用了一种单独的定位算法，并在环境中放置了已知的激光信标。如果使用里程计数据生成占据栅格地图，结果就会像托勒密地图一样糟糕。

#fig("figures/472420_1_En_9_Fig6_HTML.svg", "9.6", [占据栅格地图（左）与所建图区域的实际平面图（右）（图片来源：Rafael Gomes Braga）], w: 82%)

#subsec[9.4.2　其他类型的地图]
像占据栅格地图（图 9.6）这样使用几何表示来描述环境的地图称为#emph[度量地图]。其他类型的地图还包括：使用一组显著特征（如边缘和角点）来表示环境的#emph[特征地图]；将几何信息与高层语义信息（例如环境中人类可辨识的物体（如书籍、桌子）及其相互关系）结合起来的#emph[语义地图]。度量地图和特征地图对人类而言相对不够直观。语义地图提供了信息更丰富、人类可以解释的环境表示。当人类与机器人需要交互时，此类地图很有帮助。例如，语义地图实现更适合自动驾驶汽车场景，而度量地图在地下采矿应用中可能效率更高。

#sec[9.5　同时定位与建图（SLAM）问题]
当机器人拥有先验地图时，就可以在环境中定位自身——就像本章开头我们举的你带着地图造访新城市的例子。反之，若机器人的位姿已知，就能构建环境地图——例如测量员利用 GPS 位置信息绘制新地图。但如果机器人既没有地图，也不知道自身位置，会怎样呢？这就是机器人学中令人头疼的先有鸡还是先有蛋的问题。问题在于，如何在构建地图的同时，利用同一张地图进行定位。该问题通常称为同时定位与建图（Simultaneous Localisation and Mapping, SLAM）问题。20 世纪 90 年代末的研究表明，机器人确实可以从未知环境中的未知位置出发，在逐步构建环境地图的同时，利用正在构建的地图计算自身位姿。

#subsec[9.5.1　定位、建图与 SLAM 问题的估计理论方法]
然而，正如前几章所见，机器人所用传感器可能存在噪声，环境也可能难以预测，从而使对环境所做的测量本身带有不确定性。因此，在任何规范的问题表述中都必须考虑这些不确定性。

为了容纳系统的潜在不确定性，可以探索一类利用概率论显式建模系统不确定性的算法。因此，定位、建图或 SLAM 问题可表述为带有噪声测量的多元#emph[状态估计问题]：

#eqn(none, $hat(upright(bold(x)))_(upright("MAP")) eq.delta\
\
 upright("argmax")\
upright(bold(x))\
 p (upright(bold(x)) \| upright(bold(z)))$)
其中 $upright(bold(x))$ 表示状态变量，$upright(bold(z))$ 为测量向量。假设每个多元状态服从正态分布。

若进一步假设 $upright(bold(x))$ 存在先验分布 $p$，则上述问题可利用#emph[贝叶斯定理]重新表述（见第 6 章）：

#eqn(none, $hat(upright(bold(x)))_(upright("MAP")) eq.delta\
\
 upright("argmax")\
upright(bold(x))\
 p (upright(bold(z)) \| upright(bold(x))) p (upright(bold(x)))$)
这里，$p (upright(bold(z)) \| upright(bold(x)))$ 是测量似然，$p (upright(bold(x)))$ 是先验。这样设定后，问题便能够以递归方式求解，正如前面讨论的简单三角定位问题那样。现在，我们可以从给定的起点反复估计机器人状态与地图。为此，应先定义机器人及环境的相关状态向量

在二维环境中运行的移动机器人，其状态可表示为

#eqn(none, $upright(bold(x))_r = mat(delim: "[", x_r; y_r; phi.alt_r; #none)$)
其中，$x_r$ 和 $y_r$ 表示机器人坐标系原点相对于局部坐标系的当前位置，$phi.alt_r$ 是机器人航向相对于机器人坐标系 x 轴的夹角。

假设地图要使用度量特征地图构建，则第 $i upright("th")$ 个地图特征的位置可定义为向量，

#eqn(none, $upright(bold(x))_(f i) = mat(delim: "[", x_i; y_i; z_i; #none)$)
其中，$(x_i \, y_i \, z_i)$ 是第 $i upright("th")$ 个特征相对于局部坐标系的三维坐标。若假设整个环境地图由 $n$ 个此类特征构成，则地图向量可定义为，

#eqn(none, $upright(bold(x))_m = mat(delim: "[", bold(x)_(f 1); dots.v; bold(x)_(f n); #none)$)
随后，根据具体问题，可针对给定时刻 $t = k \,$ 按如下方式组装待估计的状态向量 $upright(bold(x))$：

#blist([对于定位问题，$upright(bold(x)) (k) = [upright(bold(x))_r (k)]$])

#blist([对于建图问题，$upright(bold(x)) (k) = [upright(bold(x))_m (k)]$])

#blist([对于同时定位与建图（Simultaneous Localisation and Mapping，SLAM）问题，$upright(bold(x)) (k) = mat(delim: "[", upright(bold(x))_r (k); upright(bold(x))_m (k); #none)$])

一旦定义了状态向量，估计过程在任意给定时间步 $t = k$ 都分为三个步骤（见图 9.8）：

#nlist([预测阶段])

在预测阶段，我们将使用机器人运动模型（控制输入）来预测机器人的状态在所考虑的时间步内将如何演化。

#nlist([观测阶段])

在此阶段，机器人利用其机载传感器对环境中的地图特征进行测量。例如，可使用深度相机和计算机视觉算法检测环境中的显著特征，并测量它们相对于机器人坐标系的位置。需要注意的是，所用算法应当能够反复识别这些特征，并随时间将它们正确匹配（即新观测到的特征应正确匹配到已在地图中的特征）。这种将观测与相应地图特征进行匹配的能力称为数据关联（图 9.7）。当然，如果观测到的特征尚未在地图中，则需要先对该特征进行初始化（即将其添加到地图向量中）。

#fig("figures/472420_1_En_9_Fig7_HTML.png", "9.7", [视觉算法用于检测环境中的显著特征。上方和下方图像显示在机器人行程的两个不同时间间隔捕获的同一环境的两个视图。连线表示两幅图像之间匹配的特征（数据关联）。你能发现任何数据关联失败的实例吗？], w: 44%)

#fig("figures/472420_1_En_9_Fig8_HTML.svg", "9.8", [未知状态可以在贝叶斯框架内利用传感器信息进行递推估计], w: 82%)

这些测量由于其物理性质以及算法的局限性而本质上带有噪声。因此，基于这些传感器输入得到的状态估计受限于用于观测的传感器的精度。不过，在估计过程的最后阶段，这类噪声会被滤除。

#nlist([更新阶段])

在更新阶段，将预测信息和观测相结合，以得到对状态的改进估计。该过程可表示为：

#eqn(none, $hat(upright(bold(x))) = (1 - w) upright(bold(x))_(upright("predicted")) + w upright(bold(x))_(upright("observed"))$)
其中 $w$ 是用于确定观测与预测相对重要性的权重因子。如果机器人所用传感器提供的观测测量非常精确，该参数将设置得接近 1。如果传感器噪声较大、必须依赖预测，则该值需设置得接近 0。为了给权重因子选择最佳值，重要的是理解观测测量的性质（称为传感器模型）以及机器人的运动模型（也称为车辆模型或控制模型）。假设该权重未针对系统进行恰当的“调参”，那么估计结果可能要么偏保守——此时状态估计会带有较大的不确定性，要么偏乐观——即在并不具备足够依据的情况下对估计过度自信。无论哪种情形，都会导致状态估计在最坏情况下毫无用处，甚至相当危险。后一种情形的一个例子可见于在建筑密集的环境中使用 GPS 系统进行定位时，例如穿行于高楼之间的狭窄通道。此时你会注意到 GPS 位置估计突然开始跳动，有时甚至显示在建筑物内部。但它仍可能表示对该估计具有高置信度（通常用估计位置周围的圆或椭圆表示——圆越小，置信度越高）。这是因为 GPS 信号存在多径问题。在此情形下，GPS 信号在到达接收机之前会先从高大建筑物反射，从而导致飞行时间计算出现较大误差。由于内置算法并不知道外部发生了什么，它继续信任这些观测，从而产生这些错误的状态估计。对于自动驾驶汽车或类似机器人而言，这至少可以说是灾难性的！

人们已经提出了多种算法来求解多变量状态估计问题。其中最流行的算法之一是卡尔曼滤波。

#sec[9.6　卡尔曼滤波]
卡尔曼滤波是一种用于估计感兴趣状态的递推线性统计方法。基本卡尔曼滤波处理线性系统，而非线性系统则通过扩展卡尔曼滤波（extended Kalman filter，EKF）进行线性近似来处理。卡尔曼滤波在不同学科中有多种应用。例如，在机器人导航和数据融合中，卡尔曼滤波是文献中经常讨论的方法之一，并伴有各种改编与修正。

#subsec[9.6.1　线性离散时间卡尔曼滤波]
对于受高斯、不相关、零均值测量噪声与过程噪声影响的线性系统，卡尔曼滤波是最优的最小均方误差估计器。为了推导这类系统的滤波器，必须定义其模型以及观测模型。于是问题可以表述为具有未知增益的递推线性估计器。这些增益可利用最小均方误差准则（minimum mean-squared error，MMS）确定。

卡尔曼滤波由上一节讨论过的同样三个递推阶段组成。

#nlist([预测阶段], [观测阶段], [更新阶段。])

对于线性离散时间系统，状态转移方程可写为：

#eqn(none, $upright(bold(x)) (k) = upright(bold(F)) (k) upright(bold(x)) (k - 1) + upright(bold(B)) (k) upright(bold(u)) (k) + upright(bold(G)) (k) upright(bold(v)) (k)$)
其中

#blist([$upright(bold(x)) (k)$ 为 $k$ 时刻的状态], [$upright(bold(u)) (k)$ 为 $k$ 时刻的控制输入向量], [$upright(bold(v)) (k)$ 为附加运动噪声], [$upright(bold(B)) (k)$ 为控制输入转移矩阵], [$upright(bold(G)) (k)$ 为噪声转移矩阵], [$upright(bold(F)) (k)$ 状态转移矩阵])

而线性量测方程可写为：

#eqn(none, $upright(bold(z)) (k) = upright(bold(H)) (k) upright(bold(x)) (k) + upright(bold(w)) (k)$)
其中

#blist([$upright(bold(z)) (k)$ 在时刻 $k$ 得到的观测], [$upright(bold(x)) (k)$ 时刻 $k$ 的状态], [$upright(bold(H)) (k)$ 量测模型], [$upright(bold(w)) (k)$ 加性观测噪声])

如前所述，假设系统噪声与量测噪声均为零均值且相互独立。因此，

#eqn(none, $E [upright(bold(v)) (k)] = E [upright(bold(w)) (k)] = upright(bold(0)) \, thin forall upright("k")$)
且

#eqn(none, $upright("E") [upright(bold(v)) (i) bold(w)^T (j)] = 0 \, thin forall i \, j$)
运动噪声和量测噪声具有如下相应的协方差：

#eqn(none, $upright("E") \[ upright(bold(v)) (i) bold(v)^T (j) \] = delta_(i j) upright(bold(Q)) (i), upright("E") \[ upright(bold(w)) (i) bold(w)^T (j) \] = delta_(i j) R (i)$)
在给定截至时刻 $k$ 的全部信息时，对时刻 $k$ 的状态估计记为 $hat(upright(bold(x))) \( k \| k \)$；在给定截至时刻 $k - 1$ 的信息时，对时刻 $k$ 的状态估计记为 $hat(upright(bold(x))) \( k \| k - 1 \)$，称为预测。因此，给定第 $(k - 1) upright("th")$ 时间步的估计，第 $k upright("th")$ 时间步的状态预测方程可写为

#eqn(none, $hat(upright(bold(x))) (k \/ k - 1) = upright(bold(F)) (k) hat(upright(bold(x))) \( k - 1 \| k - 1 \) + upright(bold(B)) (k) upright(bold(u)) (k)$)
相应的协方差预测为：

#eqn(none, $upright(bold(P)) \( k \| k - 1 \) = upright(bold(F)) (k) upright(bold(P)) \( k - 1 \| k - 1 \) upright(bold(F))^T (k) + upright(bold(G)) (k) upright(bold(Q)) (k) upright(bold(G))^T (k)$)
那么，无偏线性估计为：

#eqn(none, $hat(upright(bold(x))) \( k \| k \) = hat(upright(bold(x))) \( k \| k - 1 \) + upright(bold(W)) (k) \[ upright(bold(z)) (k) - upright(bold(H)) (k) hat(upright(bold(x))) \( k \| k - 1 \) \]$)
注意，估计值与真实状态之间的条件期望误差为零。

$upright(bold(W)) (k)$ 称为第 k 时间步的卡尔曼增益。其计算方式为：

#eqn(none, $upright(bold(W)) (k) = upright(bold(P)) \( k \| k - 1 \) upright(bold(H))^T (k) upright(bold(S))^(- 1) (k)$)
其中，$upright(bold(S)) (k)$ 称为第 k 时间步的新息方差，由下式给出：

#eqn(none, $upright(bold(S)) (k) = upright(bold(H)) (k) upright(bold(P)) \( k \| k - 1 \) upright(bold(H))^T (k) + upright(bold(R)) (k)$)
而协方差估计为：

#eqn(none, $upright(bold(P)) \( k \| k \) = (upright(bold(I)) - upright(bold(W)) (k) upright(bold(H)) (k)) upright(bold(P)) \( k \| k - 1 \) (upright(bold(I)) - upright(bold(W)) (k) upright(bold(H)) (k))^T + upright(bold(W)) (k) upright(bold(R)) (k) upright(bold(W))^T (k)$)
本质上，卡尔曼滤波器将基于先前估计 $hat(upright(bold(x))) \( k - 1 \| k - 1 \)$ 的预测 $hat(upright(bold(x))) \( k \| k - 1 \)$ 与新的观测 $upright(bold(z)) (k)$ 进行加权平均，以估计所关注的状态 $hat(upright(bold(x))) \( k \| k \)$。

案例分析：我们可以用一个简单的一维简化示例来说明这一过程（图 9.9）。假设机器人只能沿一个方向 $(x)$ 运动。在时刻 $t = k - 1$，机器人位于位置 $x (k - 1)$。尽管机器人无法直接获知这一精确值，但它有一个位置估计，记为 $hat(upright(bold(x))) \( k - 1 \| k - 1 \)$。由于这是对真实值的估计，机器人对其位置存在不确定性，由其上方的曲线表示——曲线的展宽表示不确定性的程度。现在，在时刻 $t = k$，机器人利用控制输入 $upright(bold(u)) (k)$ 向前运动到位置 $upright(bold(x)) (k)$。利用这些信息，机器人现在可以预测其在新时间步的位置为 $hat(upright(bold(x))) \( k \| k - 1 \)$。然而，这会导致位置估计的误差增大，如新曲线所示。在此阶段，机器人使用其车载传感器观测到一个地标（用星形符号表示）。假设机器人已知该星形标记的精确位置 $x_(upright("star"))$（即已有地图可用）。机器人使用内部传感器测量星形标记与其当前位置之间的距离 $upright(bold(z)) (k)$。由于我们现在掌握了关于机器人在时刻 $t = k$ 位置的额外信息，因此可以将新信息融合进来，得到对当前位置更好的估计。如果我们信任进行距离测量的传感器，就可以赋予该信息更大的权重。前面卡尔曼滤波器的推导有助于我们作出这一决策，并按照我们对传感器的“信任”程度对新传感器信息加权融合。最后，可以求出改进后的位置估计 $hat(upright(bold(x))) \( k \| k \)$，从而降低机器人位置的不确定性。这个新的估计随后可用于预测机器人在 $t = k + 1$ 时的位置，并且该过程可以重复进行。

#fig("figures/472420_1_En_9_Fig9_HTML.svg", "9.9", [一维机器人定位示例], w: 82%)

#subsec[9.6.2　扩展卡尔曼滤波器（EKF）]
尽管卡尔曼滤波器是线性系统的最优最小均方误差估计器，但任何实际机器人都是非线性的。扩展卡尔曼滤波器（EKF）为这一问题提供了解决方案：它使用对非线性模型的线性化近似。不过，非线性函数的线性近似必须谨慎处理；如果处理得当，EKF 在许多应用中都能取得很好的结果。扩展卡尔曼滤波器算法与线性卡尔曼滤波器算法非常相似，只需作以下替换：

#eqn(none, $upright(bold(F)) (k) arrow.r nabla upright(bold(f))_(upright(bold(X))) (k) thin upright("and") thin bold(H) (k) arrow.r nabla upright(bold(h))_(upright(bold(X))) (k)$)
其中，$nabla upright(bold(f))_(upright(bold(X))) (k)$ 和 $nabla upright(bold(h))_(upright(bold(X))) (k)$ 是同时关于状态与时间步的非线性函数。它们称为雅可比矩阵（Jacobians），即分别为状态转移函数和测量函数对状态变量的偏导数（见第 6 章）。这意味着这些函数是可微的。

于是，主要方程可概括如下：

#nlist([预测方程：$hat(upright(bold(x))) (k \/ k - 1) =  upright(bold(f)) \( \( k - 1 \| k - 1 \) \, upright(bold(u)) (k) \)$ $upright(bold(P)) \( k \| k - 1 \) = nabla upright(bold(f))_(upright(bold(X))) (k) upright(bold(P)) \( k - 1 \| k - 1 \) nabla^T upright(bold(f))_(upright(bold(X))) (k) + upright(bold(Q)) (k)$])

#nlist([更新方程：$hat(upright(bold(x))) \( \( k \| k \) = hat(upright(bold(x))) \( k \| k - 1 \) + upright(bold(W)) (k) \[ upright(bold(z)) (k) - upright(bold(h)) \( hat(upright(bold(x))) \( k \| k - 1 \) \) \]$ $upright(bold(P)) \( k \| k \) = upright(bold(P)) \( k \| k - 1 \) - upright(bold(W)) (k) upright(bold(S)) (k) upright(bold(W))^T (k)$，其中 $upright(bold(S)) (k) = nabla upright(bold(h))_(upright(bold(X))) (k) upright(bold(P)) \( k \| k - 1 \) nabla^T upright(bold(h))_(upright(bold(X))) (k) + upright(bold(R)) (k)$])

#subsec[9.6.3　数据关联]
在机器人导航场景的数据融合过程中，出现的问题之一是将传感器观测与被观测对象对应起来。如前所述，该问题通常称为数据关联问题。有多种方法可用于辨别观测。最直接的方法是使观测具有自识别性。前面已给出一个计算机视觉中的例子，其中使用特征匹配算法进行数据关联。此外还有统计方法可用来确定某个给定观测来自被认为被观测对象的可能性。下文讨论一种称为马氏距离（Mahalanobis distance）的方法的方程推导。

对于一组传感器数据，观测值与预测观测值之差称为新息（innovation）$(bold(v))$，可用前面卡尔曼滤波部分引入的记号表示如下：

#eqn(none, $bold(nu) (k) = upright(bold(z)) (k) - hat(upright(bold(z))) \( k \| k - 1 \)$)
其中，$hat(upright(bold(z))) \( k \| k - 1 \)$ 是在给定截至时间步 $k - 1$ 的观测信息时，时间步 $k$ 的预测观测值。可以证明，新息是均值为零、方差为如下所示 $upright(bold(S)) (k)$ 的白噪声：

#eqn(none, $upright(bold(S)) (k) = upright(bold(R)) (k) + upright(bold(H)) (k) upright(bold(P)) \( k \| k - 1 \) upright(bold(H))^T (k)$)
上述信息随后可用于数据关联问题。归一化新息平方 $upright(bold(q)) (k)$ 定义为：

#eqn(none, $upright(bold(q)) (k) = bold(nu)^(bold(T)) (k) upright(bold(S))^(- 1)  bold(nu) (k)$)
如果假定相关滤波器是一致的，则上述方程可证明服从具有 $m$ 个自由度的 $chi^2$ 随机分布，其中 $m = upright("dim") (upright(bold(z)) (k))$，即观测序列的维数。可从 $x^2$ 表中选取置信度值，并与观测序列中每个观测的 $upright(bold(q))$ 值进行比较。如果某个给定观测的 $upright(bold(q))$ 值小于阈值，则该观测很可能与正确的被观测对象关联。如果多个观测都满足上述条件，则忽略这些观测更为安全，因为不当的数据关联可能导致滤波器性能不稳定。

#sec[9.7　案例研究：使用扩展卡尔曼滤波器的机器人定位]
下面考虑扩展卡尔曼滤波器在求解定位问题中的一个实际应用。

#subsec[9.7.1　假设]
所采用的运动模型是决定所用滤波器能否成功的一个非常重要的参数。因此，需要将其与传感器的选择一并妥善考虑。本案例研究中所用的算法利用刚体约束和滚动运动约束来简化分析。刚体约束假设机器人的机架是刚性的，滚动运动约束假设车辆上的所有点都以相同的角速度绕瞬时旋转中心转动。对于 TurtleBot 这类简单结构，这可以是一个合理的模型。为进一步简化分析，假设轮胎与地面之间无滑动，并且车辆运动可以充分表示为一个运动被限制在平面内的二维模型。

#subsec[9.7.2　基于 EKF 的定位算法推导]
推导沿用第 6 节中的方程。可根据截至时间步 k 的信息，推导时间步 $(k + 1)$ 的状态预测：

#eqn(none, $upright(bold(X)) (k + 1) = f (upright(bold(X)) (k) \, upright(bold(u)) (k))$)
注意此处采用的简写表示：$X (k + 1)$ 表示在给定截至时间步 $(k)$ 的信息时，对时间步 $(k + 1)$ 状态的预测。$X (k)$ 表示时间步 $(k)$ 可获得的最佳估计。$u (k)$ 表示时间步 $(k)$ 对机器人驱动器的控制输入：

#eqn(none, $u \( k \) = mat(delim: "[", V \( k \); omega \( k \); #none)$)
其中，$V (k)$ 是机器人在时间步 $(k)$ 的前进速度，$omega (k)$ 是时间步 $(k)$ 的转向速率（角速度）。因此，完整的过程模型可描述如下：

#eqn(none, $mat(delim: "[", x \( k + 1 \); y \( k + 1 \); phi \( k + 1 \); #none) = mat(delim: "[", x \( k \) + Delta T V \( k \) cos \( phi \( k \) \); y \( k \) + Delta T V \( k \) sin \( phi \( k \) \); phi \( k \) + Delta T omega; #none)$)
假设机器人在时间步 $(k + 1)$ 利用机载传感器对环境中某一特定特征进行观测。该传感器安装在机器人上，在中线方向上的偏移量为 a 个单位；观测得到与所观测特征相关的距离 $(r_(upright("i")))$ 和方位角 $\( theta_(upright("i")) \)$ 信息，如图 9.10 所示。

#fig("figures/472420_1_En_9_Fig10_HTML.svg", "9.10", [安装在机器人上的传感器观测第 #emph[i] 个特征], w: 62%)

环境中散布着 n 个特征，其绝对位置坐标是先验已知的（即地图已给定）。对第 i 个特征 $B_(upright("i")) (X_(upright("i")) \, Y_(upright("i")))$ 的一般观测可表示如下：

#eqn(none, $r_(upright("i")) (k + 1) = sqrt(\( X_i - x_r (k + 1) \)^2 + \( Y_i - y_r (k + 1) \)^2)$)
#eqn(none, $theta_(upright("i")) (k + 1) = tan^(- 1) (frac(\( Y_i - y_r \( k + 1 \), \( X_i - x_r \( k + 1 \))) - phi \( k + 1 \)$)
其中

#eqn(none, $x_(upright("r")) = x (k) + a upright(" cos") \( phi.alt (k) \)$)
#eqn(none, $y_(upright("r")) = y (k) + a upright(" sin") \( phi.alt (k) \)$)
由先前信息推导出的该观测的最佳估计 $upright(bold(Z)) (k + 1 \| k)$ 可表示为如下形式：

#eqn(none, $upright(bold(Z)) (k + 1) = mat(delim: "[", hat(Z)_r \( k + 1 \| k \); hat(Z)_theta \( k + 1 \| k \); #none) = mat(delim: "[", sqrt(\( X_i - hat(x) \( k + 1 \| k \) \)^2 + \( Y_i - hat(y) \( k + 1 \| k \) \)^2); tan^(- 1) (frac(\( Y_i - hat(y) \( k + 1 \| k \), \( X_i - hat(x) \( k + 1 \| k \))); #none)$)
协方差的预测可按下式求得：

#eqn(none, $P (k + 1 \| k) = nabla f_x \( k \) P \( k \| k \) nabla f_x^T \( k \) + nabla f_w \( k \) Sigma \( k \) nabla f_w^T \( k \)$)
其中，$nabla f_x$ 表示 $f (.)$ 在时刻 k 关于状态求值的雅可比矩阵梯度，$nabla f_w$ 是 $f (.)$ 关于噪声源的雅可比矩阵，$Sigma \( k \)$ 是由下式给出的噪声强度：

#eqn(none, $Sigma \( k \) = \[sigma_V^2\
0\
 0\
sigma_omega^2\
\]$)
#eqn(none, $nabla f_x \( k \) = mat(delim: "[", 1, 0, Delta T V \( k \) sin \( phi.alt \( k \| k \) \); 0, 1, Delta T V \( k \) cos \( phi.alt \( k \| k \) \); 0, 0, 1; #none)$)
#eqn(none, $nabla f_w \( k \) = mat(delim: "[", Delta T cos \( phi \( k \| k \) \), 0; Delta T sin \( phi \( k \| k \) \), 0; 0, Delta T; #none)$)
新息（观测预测误差）协方差 $S (k)$ 用于计算卡尔曼增益，可通过将估计的观测误差平方，并对截至 $k upright("th")$ 时间步的测量取期望来计算，可写为如下形式：

#eqn(none, $S (k + 1) = nabla h_x \( k + 1 \) P \( k + 1 \| k \) nabla h_x^T \( k + 1 \) + R \( k + 1 \)$)
其中，$R (k + 1)$ 是观测方差（在大多数机器人应用中，由于测量之间相互独立，其为对角矩阵）

#eqn(none, $R \( k \) = \[sigma_r^2\
0\
 0\
sigma_theta^2\
\]$)
#eqn(none, $nabla h_x \( k + 1 \) = mat(delim: "[", frac(hat(x) \( k + 1 \| k \) - X_i, d), frac(hat(y) \( k + 1 \| k \) - Y_i, d), 0; frac(- hat(y) \( k + 1 \| k \) - Y_i, d^2), frac(hat(x) \( k + 1 \| k \) - X_i, d^2), - 1; #none)$)
其中

#eqn(none, $d = sqrt(\( X_i - hat(x)_r \( k + 1 \) \)^2 + \( Y_i - hat(y)_r \( k + 1 \) \)^2)$)
最后，EKF 的状态更新方程由下式给出（套用上一节中的一般方程）：

#eqn(none, $hat(x) (k + 1 \/ k + 1) = hat(x) (k + 1 \| k) + W (k + 1) \[ z (k + 1) - h \( hat(x) (k + 1 \| k) \) \]$)
其中

#eqn(none, $W (k + 1) = P (k + 1 \| k) nabla h_x^T (k + 1) S (k + 1)^(- 1)$)
是#emph[卡尔曼增益]。

该算法现已完整；随着机器人从时刻 $t = 0$ 开始观测环境并不断推进，可以递归地应用该算法来确定当前位置。必须首先初始化一组地图特征。在图 9.11 的示例中，我们使用了一组散布在环境中的逆反射信标。这些信标的位置经过测量并记录下来，用于初始化。使用了一台 SICK 激光测距仪来检测并测量到这些信标的距离和方位。

#fig("figures/472420_1_En_9_Fig11_HTML.svg", "9.11", [基于 EKF 的定位算法的一种实现。蓝色实线表示 EKF 对机器人路径的估计。红色点线是里程计。星号表示经过测量的信标位置], w: 82%)

#sec[9.8　小结]
本章简要探讨了机器人导航中的一组基本问题。定位问题回答“我在哪里？”这一问题，而建图问题则是在机器人位置已知的前提下，提出“如何生成机器人环境的地图？”这一问题。同时定位与建图（SLAM）问题涉及同时求解定位与建图问题。我们讨论了利用概率技术解决这些问题的估计理论方法。扩展卡尔曼滤波器被提出作为该方法的一种实现，它使用对非线性系统模型的线性近似。这些算法与技术相结合，应当能让你的机器人永远不会在空间（或地球！）中迷失方向。

#sec[9.9　复习题]
#blist([假设机器人配备了一个能够检测门状态的传感器。为简单起见，我们假设门只能处于两种可能状态之一：打开或关闭。现在假设机器人的传感器有噪声。噪声由以下条件概率表征：（#strong[Z]-观测，#strong[X]-门状态） $p (upright(bold(Z)) = upright(bold(s e n s e)) \_ upright(bold(o p e n)) \| upright(bold(X)) = upright(bold(i s)) \_ upright(bold(o p e n))) = 0 . 63$ $p (upright(bold(Z)) = upright(bold(s e n s e)) \_ upright(bold(c l o s e d)) \| upright(bold(X)) = upright(bold(i s)) \_ upright(bold(c l o s e d))) = 0 . 95$])

条件概率 $p (upright(bold(Z)) = upright(bold(s e n s e)) \_ upright(bold(c l o s e d)) \| upright(bold(X)) = upright(bold(i s)) \_ upright(bold(o p e n)))$ 的值是多少？

#blist([机器人定位问题是指什么？], [为什么数据关联对成功定位很重要？])

#sec[9.10　延伸阅读]
本章仅触及了定位与建图问题的表层。自 20 世纪 90 年代以来，已有大量研究，如今许多成功的实现已应用于大规模环境中的各种产品化平台。Thrun 等人（Thrun et al., 2005）所著的一本优秀著作对该主题进行了深入探讨。Bailey 和 Durrant-Whyte 的 SLAM 基础教程（Bailey & Durrant-Whyte, 2006; Durrant-Whyte & Bailey, 2006）为 SLAM 问题提供了很好的快速参考。Dissanayake 等人（Dissanayake et al., 2001; Durrant-Whyte, & Csorba, 2001）的开创性工作给出了 SLAM 问题存在解的证明。如果你有兴趣理解底层的概率估计技术与理论，强烈推荐（Bar-Shalom et al., 2001）。

#oanote[#strong[开放获取] 本章采用知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）授权，允许在任何媒介或格式下进行非商业性使用、共享、分发和复制，前提是您须适当署名原作者及来源、提供知识共享许可协议的链接，并说明是否修改了许可材料。根据该许可协议，您无权共享由本章或其部分内容改编而来的材料。本章中的图像或其他第三方材料同样包含在本章的知识共享许可协议之内，除非在材料的署名行中另有说明。如果某材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定法规许可或超出许可使用范围，则需直接向版权持有人取得许可。]
#sec[参考文献]
#reflist([Bailey, T., & Durrant-Whyte, H. (2006). Simultaneous localization and mapping (SLAM): Part II. #emph[IEEE Robotics & Automation Magazine, 13]#h(0em)\(3), 108–117. Retrieved from #link("https://doi.org/10.1109/MRA.2006.1678144.")[https:\/\/doi.org/10.1109/MRA.2006.1678144.]], [Bar-Shalom, Y., Li, X.-R., & Kirubarajan, T. (2001). #emph[Estimation with applications to tracking and navigation]. Wiley InterScience.], [Dissanayake, M. W. M. G., Newman, P., Clark, S., Durrant-Whyte, H. F., & Csorba, M. (2001). A solution to the simultaneous localization and map building (SLAM) problem. #emph[IEEE Transactions on Robotics and Automation], #emph[17]#h(0em)\(3), 229-241.], [Durrant-Whyte, H., & Bailey, T. (2006). Simultaneous localisation and mapping (SLAM): Part I the essential algorithms.], [Elfes, A. (1989). Using occupancy grids for mobile robot perception and navigation. #emph[Computer,] #emph[22]#h(0em)\(6), 46–57.https:\/\/doi.org/10.1109/2.30720], [Grisetti, G., Stachniss, C., & Burgard, W. (2007). Improved techniques for grid mapping with rao-blackwellized particle filters.#emph[IEEE Transactions on Robotics], #emph[23]#h(0em)\(1), 34–46. Retrieved from #link("https://doi.org/10.1109/TRO.2006.889486.")[https:\/\/doi.org/10.1109/TRO.2006.889486.]], [Thrun, S., Burgard, W., & Fox, D. (2005). #emph[Probabilistic robotics cambridge]. MIT Press.zbMATH])
#biohead()
#authorname[Damith Herath]
是堪培拉大学机器人与艺术方向的副教授。Damith 是一位屡获殊荣的创业者和机器人学家，拥有二十多年领导多学科研究团队开展复杂机器人集成、工业及研究项目的丰富经验。他于 2011 年创办了澳大利亚首家协作机器人初创公司，并于 2014 年入选澳大利亚最具创新力的年轻科技公司之一。他率领的团队在 2015 年和 2016 年连续入围备受瞩目的 Amazon Robotics Challenge 决赛，并在 2016 年成为该竞赛前十名分类冠军；这项竞赛以产业应用为导向，汇聚了机器人研究领域的精英。此外，Damith 还主持了多个机器人与艺术国际研讨会，并担任#emph[Robots and Art: Exploring an Unlikely Symbiosis]一书的主编，该书是机器人艺术领域首部将顶尖机器人学家与艺术家汇聚一堂的重要著作。

