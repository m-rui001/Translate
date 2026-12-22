#import "../template.typ": *
#ch-title[第 10 章　如何操控？机械臂的运动学、动力学与架构]
#chapinfo([Bruno Belzile#super[1] 与 David St-Onge#super[1]], [(1) 加拿大蒙特利尔 ÉTS Montréal 机械工程系，1100 Notre-Dame Street West, Montreal, QC, H3C 1K3, Canada \\ Bruno Belzile（通讯作者）邮箱：bruno.belzile.1\@ens.etsmtl.ca \\ David St-Onge 邮箱：david.st-onge\@etsmtl.ca])
#sec[10.1　学习目标]
本章结束时，读者应能够：

#blist([辨认机械臂的架构与运动自由度；], [求解串联与并联机械臂的正运动学与逆运动学问题；], [求出联系关节速度与末端执行器速度的雅可比矩阵；], [分析雅可比矩阵以求出各类奇异位形并理解其物理意义；], [建立描述机器人机械臂动力学的方程。])

#sec[10.2　引言]
机械臂在运动学与动力学方面与其他机器人系统并无本质区别。机械臂由其自由度（degrees-of-freedom，DoF）数量和构型来界定，而这些参数对预期应用至关重要。本章将概述机械臂的运动学，包括正运动学问题（DKP）、逆运动学问题（IKP），以及不同类型的奇异点及其确定方法。仅凭运动学不足以实现高级控制，因此还需要理解机器人操作臂的动力学；本章将对此作简要介绍。#strong[行业视角] #strong[Juxi Leitner，联合创始人] LYRO Robotics。

#fig("figures/472420_1_En_10_Figa_HTML.jpg", "", [], w: 48%)

我的背景是计算机科学。我小时候就开始给计算机编程（当时我那个位于阿尔卑斯山深处的小镇上也没多少别的事可做）。大概 15、16 岁时，我意识到自己写的大部分代码都待在计算机里，并没有真正与现实世界交互，也没有改变现实世界。我开始对机器人学越来越感兴趣，并受到当时上映的电影启发，比如《The Matrix》《I robot》和《Minority Report》（我想造出那些蜘蛛机器人！）。于是，我寻找各种途径来进一步了解机器人学，并报读了欧洲空间机器人联合硕士项目。在加入目前的初创公司 LYRO Robotics、尝试把技术转化为实际应用之前，我已在学术界从事机器人研究十余年。起初，我研究机器人集群和多机器人协调（尤其是面向太空探索），但后来运气不错，得以参加里斯本的一个暑期项目，参与当时尚在研发中的 iCub 欧洲人形机器人。某些任务对我们来说轻而易举，对机器人系统却异常困难，这让我着迷，比如感知机器人周围的世界（甚至包括如何决定让“眼睛”/摄像头聚焦何处），或者抓取一个物体有多难，哪怕只是机器人面前桌子上的一个简单物体。这让我大开眼界，也让我对具身性这一课题，以及如何将感知与智能融入机器人系统的物理实体、使其能够与物理世界交互，产生了浓厚兴趣！17 年多后的今天，我仍然觉得它引人入胜 :) 另一个关键节点是我参加并最终赢得 2017 年 Amazon Robotics Challenge。工业机器人是为特定任务设计的，而从动态杂乱环境中抓取随机物体并不在其列。组建团队（我们有 20 多人）并设计机器人系统，真的非常有趣。用我们研究多年的基础技术解决现实世界问题，这部分尤其令人兴奋（同时也令人沮丧 ;)）。这次获胜表明，通盘考虑从硬件到软件的各种方案，对于设计真正能工作的机器人至关重要。因此，我们开始寻找实际应用，并于 2019 年创立 LYRO，把机器人带入那些目前因种种原因而尚未得到充分服务的市场（机器人过于昂贵或能力不足是主要原因）。本章讨论的许多理论都与现实世界息息相关。例如，iCub 的灵感来自幼儿的运动学结构。具体来说，这条手臂有很多自由度：肩部三个、肘部两个、腕部两个；手部另有九个（因为它有五根手指）。这让我注意到一个有趣的问题：正运动学相当直接（只要测量值正确），但逆运动学——例如已知想要抓取物体的位置，需要如何移动各个关节——却是一个极其困难且棘手的问题，处处存在奇异点和非线性。读博期间，我们经常不得不修理 iCub 手臂里的线缆，因为我们老是撞到（或越过）限位，把东西弄坏！我从事机器人抓取研究，20 年前机器学习的出现以及 10 年前深度学习的兴起，显然都产生了影响。然而，尽管“抓取已经解决”是一句常被引用的话，但要让机械臂抓起任意位姿的任意物体并用它完成某些有用的任务，仍然绝非易事。这一领域正在不断扩大，这是好事，但它缺乏可复现性，拖慢了进展。另一方面，现在进入这个领域非常令人兴奋，因为整个领域正更多地转向以智能方式执行任务的机器人，而不是“仅仅”一遍又一遍地重复同一个动作。

#sec[10.3　构型]
机器人操作机的物理实体（本章中对“机器人”一词的使用较为宽泛）是由一组称为#emph[连杆]的#emph[刚体]通过#emph[关节]（正式名称为#emph[运动副]）串联连接而成的运动链。换言之，关节约束两个物体之间的运动。关节有两类，即#emph[低副]（LKP）和#emph[高副]（HKP）。根据定义，前者涉及“沿两个物体的公共表面发生的接触”Angeles（2014）。你很可能已经接触过属于这一类别的两种最常见关节：转动副（rotation，R）和移动副（translation，P）。此外，低副还有另外四种类型，即螺旋副（screw，H）、圆柱副（C）、万向副（U）和球面副（S），它们都可以由转动副和移动副组合得到。因此，本章内容将几乎完全集中于这两类关节。机器人中常用的大多数关节只具有单个#emph[自由度]（DoF），即上述转动副和移动副；但也存在其他类型的关节，例如球面副和圆柱副，分别具有三个和两个自由度。正如在关于腕部分离型串联操作机的小节中将看到的，这类机器人的最后三个转动关节等效于一个球面关节。机器人操作机的构型可分为两大类：#emph[串联]和#emph[并联]。前者在制造业中更为常见，由简单且开式的运动链构成，以可达范围大和结构简单著称。图 10.1 所示的 Kinova Gen3 lite 就属于这一类，其运动链为 6R，#footnote[表示关节的字母若带下划线，表示该关节由驱动器驱动。]即由六个驱动转动关节串联排列组成的开环。后者即并联操作机，基于至少包含一个闭环的复杂运动链，以结构刚度、速度以及相对于机器人自身质量可承载更大有效载荷的能力著称。对于串联操作机，大多数驱动器在机器人运动过程中需要随之移动；而并联操作机的驱动器则可以全部刚性固定在基座上。操作机还可以按其#strong[运动能力]分类，这包括其自由度和所能产生的运动类型。例如，最重要的机器人操作机类型之一是舍恩弗利斯运动生成器（Schönflies-motion generators，SMG）。这类具有 4 个自由度、能够实现三个移动和一个绕固定方向轴（通常为竖直轴）的转动的机器人，通常被称为 SCARA 类机器人；这一名称源自最早且著名的 SMG 之一——选择顺应性装配机器人臂（Selective-Compliance Assembly Robot Arm，SCARA），它是一种具有一个移动副和三个转动副的串联机器人 Makino 等（2007）。这些操作机可以采用串联或并联构型。如今，大多数工业操作机具有 5–7 个自由度，例如 Kinova Gen3 和 Gen3 lite。

#sec[10.4　串联操作机的运动学]
串联操作机被视为简单运动链，即每个连杆可通过一个或两个关节与一个或两个连杆相连。第一个连杆是基座，最后一个连杆是末端执行器（end-effector，EE），有时也称为工具。下面，我们将进一步考察串联操作机的正运动学与逆运动学。

#fig("figures/472420_1_En_10_Fig1_HTML.png", "10.1", [Kinova Gen3 lite，一种 6 自由度串联机器人操作机], w: 58%)

#subsec[10.4.1　正运动学]
运动学用于描述机器人的运动，而不考虑动力学，即引起运动的力和力矩。因此，运动学问题本质上就是几何问题。首先，我们考虑串联机器人的正运动学（DK），有时也称为前向运动学（FK）。DK 方程用于将关节变量（称为机器人的位形或构型）映射为末端执行器（EE）的位置和姿态，即其位姿。最终，你将得到一个显式的非线性方程组，用于计算 $upright(bold(p)) = \[ p_x quad p_y quad p_z \]^T$（表示 EE 笛卡尔位置的三维向量），以及一个由三个平行于 EE 的 #emph[X]、#emph[Y]、#emph[Z] 轴（在基坐标系中表示）的单位向量构成的 $3 times 3$ 正交姿态（旋转）矩阵 $upright(bold(Q))$。你将会看到，$upright(bold(p))$ 和 $upright(bold(Q))$ 都可以组装成一个 $4 times 4$ 齐次矩阵。

#subsec[10.4.2　Denavit-Hartenberg 约定]
讨论串联机器人的正运动学，就不可能不提到 Denavit-Hartenberg 约定。它是一个强大的工具，能帮助你系统地求解串联机械臂的前向运动学。自从 Hartenberg 和 Denavit（1964）首次提出该方法以来，人们提出了若干变体。这里我们采用 Paul 的记法，也称为远端变体（Lipkin, 2008）。每个连杆从 0 到 n 编号，0 为基座，n 为第 n 个连杆，即机器人上安装末端执行器的法兰。第 i 个关节定义为连接第 $\( i - 1 \)$ 个和第 i 个连杆的关节。虽然串联机器人的前向运动学可以在不使用 DH 约定（或任何其他约定）的情况下求解，但 DH 约定大大简化了这一过程，并且易于被熟悉 DH 记法的其他工程师理解。做好准备，下面的内容涵盖若干定义和公式，但尝试几个例子之后，这一流程很快就会变得易于使用。为每个连杆定义一个笛卡尔坐标系。图 10.2 中给出了其中两个坐标系。你应当注意，$\( X_i \, Y_i \, Z_i \)$ 轴是刚性固连在第 $\( i - 1 \)$ 个连杆上的。采用如下约定：

#nlist([$Z_i$ 是第 #emph[i] 个运动副/关节的轴线。], [$X_i$ 是 $Z_(\( i - 1 \))$ 与 $Z_i$ 之间的公法线。与没有规定方向的 $Z_i$ 不同，$X_i$ 的方向从 $Z_(\( i - 1 \))$ 指向 $Z_i$。若两者相交，导致 $X_i$ 的方向未定义，则约定使用平行于 $Z_(\( i - 1 \))$ 和 $Z_i$ 的单位向量的叉积 $upright(bold(i))_i = upright(bold(k))_(\( i - 1 \)) times upright(bold(k))_i$。若前者与后者平行，则任意选择 $X_i$ 以补全笛卡尔坐标系，即与 $Z_(\( i - 1 \))$ 和 $Z_i$ 正交。], [根据右手定则，定义 $Y_i$。#footnote[如第 4 章所述，右手拇指指向 #emph[Z] 轴方向；握拳时手指的弯曲表示从 #emph[X] 轴向 #emph[Y] 轴的运动。]])

借助这些坐标系及其各自的轴，对 $i = 1 dots.h n$ 定义了四个参数：$theta_i$、$alpha_i$、$d_i$、$a_i$，$i = 1 dots.h n$，它们分别是关节角、连杆扭转角、连杆偏距和连杆长度。其定义如下：

#nlist([$a_i$ 是沿 $X_(\( i + 1 \))$ 方向 $Z_i$ 与 $Z_(\( i + 1 \))$ 之间的距离#footnote[按定义始终为正。]。], [$d_i$ 是沿 $Z_i$ 方向，从第 #emph[i] 个坐标系原点到与 $X_(\( i + 1 \))$ 交点的坐标#footnote[它是带符号的距离，因此可以为负。]。], [$alpha_i$ 是 $Z_i$ 与 $Z_(\( i + 1 \))$ 之间的夹角，相对于 $X_(\( i + 1 \))$ 的正方向度量。], [$theta_i$ 是 $X_i$ 与 $X_(\( i + 1 \))$ 之间的夹角，其度量以 $Z_i$ 的正方向为基准。])

由这些参数可得到如第 6 章（第 6.4.4 节）所定义的齐次变换矩阵，即

#eqn("10.1", $upright(bold(H))_(i - 1)^i equiv mat(delim: "[", cos theta_i, - sin theta_i cos alpha_i, sin theta_i sin alpha_i, a_i cos theta_i; sin theta_i, cos theta_i cos theta_i, - cos theta_i sin alpha_i, a_i sin theta_i; 0, sin alpha_i, cos alpha_i, d_i; 0, 0, 0, 1)$)
其中下标表示给出坐标时所参照的参考坐标系，按此记法即为 $\( i - 1 \)$。该矩阵也可分解为旋转矩阵 $upright(bold(Q))_(i - 1)^i$ 与位移向量 $upright(bold(a))_i$，即

#eqn("10.2", $upright(bold(H))_(i - 1)^i = mat(delim: "[", upright(bold(Q))_(i - 1)^i, upright(bold(a))_(i - 1)^i; upright(bold(0))^T, 1)$)
#fig("figures/472420_1_En_10_Fig2_HTML.png", "10.2", [DH 约定下坐标系的表示], w: 82%)

于是，末端执行器（EE）的方位与位置可通过将各 DH 参数对应的单个变换矩阵相乘而得到，即

#eqn("10.3a", $upright(bold(Q)) & = upright(bold(Q))_0^1 upright(bold(Q))_1^2 upright(bold(Q))_2^3 upright(bold(Q))_3^4 upright(bold(Q))_4^5 upright(bold(Q))_5^6$)
#eqn("10.3b", $upright(bold(p)) & = sum_(i = 1)^6 upright(bold(a))_0^i quad upright("or")$)
#eqn("10.3c", $upright(bold(p)) & = upright(bold(a))_0^1 + upright(bold(Q))_0^1 upright(bold(a))_1^2 + upright(bold(Q))_0^1 upright(bold(Q))_1^2 upright(bold(a))_2^3 + upright(bold(Q))_0^1 upright(bold(Q))_1^2 upright(bold(Q))_2^3 upright(bold(a))_3^4 + upright(bold(Q))_0^1 upright(bold(Q))_1^2 upright(bold(Q))_2^3 upright(bold(Q))_3^4 upright(bold(a))_4^5 + upright(bold(Q))_0^1 upright(bold(Q))_1^2 upright(bold(Q))_2^3 upright(bold(Q))_3^4 upright(bold(Q))_4^5 upright(bold(a))_5^6$)
#eqn("10.3d", $upright(bold(H)) & = mat(delim: "[", upright(bold(Q)), upright(bold(p)); upright(bold(0))^T, 1) = upright(bold(H))_0^1 upright(bold(H))_1^2 upright(bold(H))_2^3 upright(bold(H))_3^4 upright(bold(H))_4^5 upright(bold(H))_5^6$)
其中 $upright(bold(H))$ 是同时表示 EE 位置与方位的齐次变换矩阵。为简洁起见，下文若旋转矩阵或变换矩阵仅给出下标，则该矩阵是相对于前一个参考坐标系给出的。

对于单自由度关节，如转动关节或移动关节，四个参数（$a_i$、$d_i$、$theta_i$、$alpha_i$）中只有一个是变量，其余均为常量。如前所述，在三维空间中，一个齐次变换矩阵由六个参数刻画。而在此处，由于采用 DH 约定，参数数目缩减为四个，这是因为坐标系 #emph[i] 原点的位置并非任意选取。实际上，对每个后续坐标系的 #emph[X] 轴都有两个约束：(1) $X_i$ 必须垂直于 $Z_i$；(2) $X_i$ 还必须与 $Z_i$ 相交。该坐标系固连于连杆 #emph[i]，但它未必位于连杆末端，这与人们的直觉可能不同。事实上，它甚至可能位于连杆本体之外。定义变换矩阵所需的参数数目减少，正是 DH 记法的主要优点之一。

应用于 Kinova Gen3 lite 的 DH 坐标系如图 10.3 所示，相应的 DH 参数详见表 10.1。由于 Gen3 lite 的六个关节均为转动关节，因此所有 $theta_i$ 均为未知量。在第 18 章，更准确地说是在项目 3 中，你将需要求出该机械臂三自由度版本的 DH 参数#footnote[其六个关节中将有三个被锁定。]，并计算其正运动学与逆运动学。

#fig("figures/472420_1_En_10_Fig3_HTML.png", "10.3", [Kinova Gen3 lite 各关节的 DH 坐标系（摘自该机械臂用户手册）], w: 82%)

#subsec[10.4.3　逆运动学]
如本章开头所述，求解逆运动学问题（IKP）使工程师能够由末端执行器的位置与方位（即位姿）求得关节坐标的集合（即机器人的姿态）。与正运动学问题（DKP）不同——后者由一组关节坐标只给出一个 EE 位姿——逆运动学问题可能有不止一个解，即可能有不止一种姿态对应于 EE 的某一位置/方位。然而，取决于机械臂的构型，逆运动学的解析（符号化且精确的）解未必总是可以求得。在某些情况下，数值方法更为可取。数值方法也更适合与多种机械臂构型兼容的仿真器。逆运动学问题的不同解称为构型类型。通常，机械臂在运动过程中会保持同一种构型类型，因为从一种构型类型切换到另一种构型类型需要关节角发生很大变化，而最终却得到相同的 EE 坐标。切换构型还可能存在经过奇异点的风险，我们将在后文讨论奇异点。商用机械臂的控制器在计算机器人关节的位置与速度时会考虑这些因素。

#block(breakable: false, width: 100%)[
#tabcap("10.1", [Kinova Gen3 lite 的 DH 参数])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[i]], [#strong[1]], [#strong[2]], [#strong[3]], [#strong[4]], [#strong[5]], [#strong[6]]),
    [#strong[$a_i$]],
    [0],
    [$a_2$],
    [0],
    [0],
    [0],
    [0],
    [#strong[$d_i$]],
    [$d_1$],
    [$d_2$],
    [$d_3$],
    [$d_4$],
    [$d_5$],
    [$d_6$],
    [#strong[$alpha_i$]],
    [$pi \/ 2$],
    [$pi$],
    [$pi \/ 2$],
    [$pi \/ 2$],
    [$pi \/ 2$],
    [0])
]

]

为了符号化求解逆运动学问题（IKP）以获得显式方程，我们从上面用过的同一组方程出发，即由 $4 times 4$ 齐次变换矩阵（即 $upright(bold(H))$）所定义的方程。由于最后一行始终是 $\[ 0 quad 0 quad 0 quad 1 \]$，因此共有 12 个非线性方程，但对于非冗余#footnote[空间串联冗余机械臂具有多于六个关节。尽管存在关节的机械限制、可达工作空间的限制以及奇异位形，但要到达任意位置并使末端执行器（EE）具有任意姿态，只需六个关节。遇到“冗余”一词时应谨慎，因为其含义可能因语境而异。并联机器人可以采用冗余驱动，即执行器数量多于自由度数；而任何机械臂相对于其任务都可能是#emph[运动学冗余]的，例如仅需两个自由度的指向任务。]空间机械臂，只有 6 个未知量。当然，如果机器人具有额外关节，例如为了在杂乱工作空间中到达目标（如焊接作业），潜在解的数量就会增加。本章只考虑非冗余机械臂。如前所述，虽然末端执行器（EE）的姿态有 9 个方程，但其中只有 3 个独立，因此得到 6 个方程、6 个未知量的方程组（3 个姿态方程、3 个位置方程）。考虑到方程的非线性，求解一般串联机械臂的 IKP 因而是一个具有挑战性的数学问题。不过，你会发现大多数商用机械臂都属于腕部分离（wrist-partitioned）这一特殊类别，从而大大简化了该问题，如下文所示。#strong[腕部分离机械臂]

解耦串联机械臂的架构（腕部分离）使得将姿态问题与位置问题分离成为可能。因此，我们可以得到显式方程，无需用数值方法求解 IKP。这样，问题就被分解为逆位置运动学和逆姿态运动学。根据定义，解耦机械臂最后三个关节的轴线相交。该交点称为腕心。回顾 DH 参数，这意味着 $a_4 = a_5 = a_6 = 0$。这也意味着最后三个 DH 坐标系共享同一原点。后者在坐标系 0 中的坐标由向量 $upright(bold(p))_w$ 给出，即

#eqn("10.4", $upright(bold(p))_w = upright(bold(a))_1 + upright(bold(Q))_1 upright(bold(a))_2 + upright(bold(Q))_1 upright(bold(Q))_2 upright(bold(a))_3 + upright(bold(Q))_1 upright(bold(Q))_2 upright(bold(Q))_3 upright(bold(a))_4$)
由于 $a_4 = 0$，$upright(bold(a))_4$ 不是 $theta_4$ 的函数，如上文 $upright(bold(p))_w$ 的方程所示。利用式（10.3b），我们可以将上述方程改写为

#eqn("10.5", $upright(bold(p))_w = upright(bold(p)) - upright(bold(Q))_1 upright(bold(Q))_2 upright(bold(Q))_3 upright(bold(Q))_4 upright(bold(a))_5 - upright(bold(Q))_1 upright(bold(Q))_2 upright(bold(Q))_3 upright(bold(Q))_4 upright(bold(Q))_5 upright(bold(a))_6$)
已知对于解耦腕部有 $upright(bold(a))_5 = upright(bold(0))$，因此可将其简化为

#eqn("10.6", $upright(bold(p))_w = upright(bold(p)) - upright(bold(Q)) upright(bold(Q))_6^T upright(bold(a))_6$)
在 IKP 情形下，该方程仅是常量 DH 参数以及 EE 目标位置和姿态坐标的函数。因此，腕部位置 $upright(bold(p))_w$ 可以在基坐标系中无需关节坐标即可计算，从而将位置与姿态解耦。

简而言之，我们先利用式（10.6）计算腕部位置，再在式（10.4）中分离出前三个关节坐标，从而求解位置问题；这是一个更简单的 3 自由度问题，包含三个方程和三个未知量。#strong[例：3 自由度串联机械臂]

作为示例，我们可以求解具有三个转动关节的一般串联机械臂的 3 自由度逆位置问题。需要注意的是，在若干特殊情形下（DH 参数为零、特定角度、除以零等），下述步骤可能需要稍作调整。首先，我们需要改写式（10.4）：

#eqn("10.7", $upright(bold(Q))_1^T \( upright(bold(p))_w - upright(bold(a))_1 \) = upright(bold(a))_2 + upright(bold(Q))_2 upright(bold(a))_3 + upright(bold(Q))_2 upright(bold(Q))_3 upright(bold(a))_4$)
之所以可以这样处理，是因为旋转矩阵是正交的，因此 $upright(bold(Q))_i^(- 1) = upright(bold(Q))_i^T$。将上述方程按分量展开，可得

#eqn("10.8a", $A cos theta_2 + B sin theta_2 & = x_w cos theta_1 + y_w sin theta_1 - a_1$)
#eqn("10.8b", $A sin theta_2 - B cos theta_2 & = cos alpha_1 \( y_w cos theta_1 - x_w sin theta_1 \) + \( z_w - b_1 \) sin alpha_1$)
#eqn("10.8c", $C & = sin alpha_1 \( x_w sin theta_1 - y_w cos theta_1 \) + \( z_w - b_1 \) cos alpha_1$)
其中

#eqn("10.8d", $A = & a_2 + a_3 cos theta_3 + b_4 sin alpha_3 sin theta_3$)
#eqn("10.8e", $B = & - a_3 cos alpha_2 sin theta_3 + b_3 sin alpha_2 + b_4 cos alpha_2 sin alpha_3 cos theta_3 + b_4 sin alpha_2 cos alpha_3$)
#eqn("10.8f", $C = & b_2 + a_3 sin alpha_2 sin theta_3 + b_3 cos alpha_2 - b_4 sin alpha_2 sin alpha_3 cos theta_3 + b_4 cos alpha_2 cos alpha_3$)
可以看出，式（10.8a–10.8c）的右端仅是 $theta_1$、腕部位置和 DH 参数的函数。令

#eqn("10.9", $D = & x_w cos theta_1 + y_w sin theta_1 - a_1$)
#eqn("10.10", $E = & cos alpha_1 \( y_w cos theta_1 - x_w sin theta_1 \) + \( z_w - b_1 \) sin alpha_1$)
我们可以将式（10.8a–10.8b）写成矩阵形式，即

#eqn("10.11", $mat(delim: "[", A, - B; - B, A) mat(delim: "[", cos theta_2; sin theta_2) = mat(delim: "[", D; E)$)
现在可以计算 $sin theta_2$ 和 $cos theta_2$ 的显式函数：

#eqn("10.12", $cos theta_2 = \( A D - B E \) \/ \( A^2 + B^2 \)$)
#eqn("10.13", $sin theta_2 = \( B D - A E \) \/ \( A^2 + B^2 \)$)
由此得到

#eqn("10.14", $theta_2 = upright("arctan2") \( sin theta_2 \, cos theta_2 \)$)
显然，由于需要其余两个关节角的值，无法直接计算 $theta_2$。为此，需要消去 $theta_2$。做法是将式 (10.8a–10.8c) 各式的两边分别平方后相加。已知 $sin^2 theta_2 + cos^2 theta_2 = 1$，可得

#eqn("10.15", $A^2 + B^2 + C^2 = x_w^2 + y^2 + \( z_w - b_1 \)^2 + a_1^2 - 2 a_1 x_w cos theta_1 - 2 a_1 y_w sin theta_1$)
上式的左边仅是 DH 参数与 $theta_3$ 的函数，而右边仅依赖于 DH 参数与 $theta_1$。此外，式 (10.15) 关于 $sin theta_1$、$sin theta_3$、$cos theta_1$ 和 $cos theta_3$ 是线性的。此处，若要消去 $theta_2$，计算式 (10.8a–10.8b) 的平方和并无用处，因为所得方程关于上述各项将不再是线性的，而线性对于后续步骤是必要的。因此，将式 (10.15) 改写为

#eqn("10.16", $F_1 cos theta_1 + G_1 sin theta_1 + H_1 cos theta_3 + I_1 sin theta_3 + J_1 = 0$)
其中 $F_1$、$G_1$、$H_1$、$I_1$ 和 $J_1$ 仅是 DH 参数和腕部位置的函数，这些项在此阶段均已知。然后，将式 (10.8c) 改写成类似形式，即

#eqn("10.17", $F_2 cos theta_1 + G_2 sin theta_1 + H_2 cos theta_3 + I_2 sin theta_3 + J_2 = 0$)
同样，$F_2$、$G_2$、$H_2$、$I_2$ 和 $J_2$ 仅是 DH 参数和腕部位置的函数。现在有两个线性方程和四个未知量，下一步是像处理 $theta_2$ 时那样，求出 $cos theta_1$ 和 $sin theta_1$ 的显式表达式。于是可得

#eqn("10.18", $cos theta_1 = #h(0em) & frac(- G_2 \( H_1 cos theta_3 + I_1 sin theta_3 + J_1 \) + G_1 \( H_2 cos theta_3 + I_2 sin theta_3 + J_2 \), F_1 G_2 - F_2 G_1)$)
#eqn("10.19", $sin theta_1 = #h(0em) & frac(F_2 \( H_1 cos theta_3 + I_1 sin theta_3 + J_1 \) - F_1 \( H_2 cos theta_3 + I_2 sin theta_3 + J_2 \), F_1 G_2 - F_2 G_1)$)
#eqn("10.20", $theta_1 = #h(0em) & upright("arctan2") \( sin theta_1 \, cos theta_1 \)$)
最后，通过计算 $sin^2 theta_1$ 与 $cos^2 theta_1$ 之和消去 $theta_1$，得到

#eqn("10.21", $K cos^2 theta_3 + L sin^2 theta_3 + M cos theta_3 sin theta_3 + N cos theta_3 + P sin theta_3 + Q = 0$)
其中，$theta_3$ 的三角函数前的系数是 $F_i$、$G_i$、$H_i$、$I_i$ 和 $J_2 i$（$i = 1 \, 2$）的函数，而这些量又是 DH 参数和腕部位置的函数。因此，我们得到一个系数已知、唯一未知量为 $theta_3$ 的非线性方程。为求解该隐式方程，我们使用运动学领域一个著名的恒等式，即 Weierstrass 代换（也称正切半角代换）：

#eqn("10.22", $cos theta_3 equiv frac(1 - T_3^2, 1 + T_3^2) \, quad sin theta_3 equiv frac(2 T_3, 1 + T_3^2) \, quad T_3 = tan \( theta_3 \/ 2 \)$)
借助该代换，式 (10.21) 可改写为关于 $T_3$ 的四次方程：

#eqn("10.23", $R T_3^4 + S T_3^4 + U T_3^2 + V T_3 + W = 0$)
于是，通过求上述方程的根，可得到 $T_3$ 的全部四个可能取值。随后利用这些值，按以下公式计算 $theta_3$ 的解

#eqn("10.24", $theta_3 = 2 arctan T_3$)
然后，依次利用式 (10.20) 和式 (10.14) 分别计算 $theta_1$ 和 $theta_2$，从而得到其余关节坐标的值。因此，我们已求解 3 自由度串联机械臂的逆位置问题，得到四组关节坐标。若将转动关节替换为移动关节，问题求解的难度会降低：两个移动关节（和一个转动关节）使逆位置问题至多有两个解，而三个移动关节仅有一个解。此时腕部位置已知；下一步是求出其余三个关节的解。

#strong[球形腕]

前三个旋转矩阵 $upright(bold(Q))_1$、$upright(bold(Q))_2$、$upright(bold(Q))_3$ 现已完全已知；下一步是计算最后三个变换矩阵的解，它们是后三个关节坐标的函数。首先，回顾式 (10.3a)，并将所有已知量移到右边后改写为，即

#eqn("10.25a", $upright(bold(Q))_4 upright(bold(Q))_5 upright(bold(Q))_6 = & upright(bold(R))$)
#eqn("10.25b", $upright(bold(R)) = upright(bold(Q))_3^T upright(bold(Q))_2^T upright(bold(Q))_1^T upright(bold(Q))_d = & mat(delim: "[", r_11, r_12, r_13; r_21, r_22, r_23; r_31, r_32, r_33)$)
现在应记得，按照 DH 记法，轴 $Z_5$ 与 $Z_6$ 之间的夹角为 $alpha_5$。这两条轴由单位向量 $upright(bold(e))_5$ 和 $upright(bold(e))_6$ 定义。因此，根据点积，有

#eqn("10.26", $upright(bold(e))_5 dot.op upright(bold(e))_6 = cos alpha_5$)
我们需要将这两个向量表示在同一个参考坐标系中。选择 DH 坐标系 4，因为它能简化方程。在该坐标系中，$upright(bold(e))_5$ 就是 $upright(bold(Q))_4$ 的最后一列；而 $upright(bold(e))_6$ 则是 $upright(bold(Q))_4 upright(bold(Q))_5$ 的最后一列。为避免方程中引入多个未知量，我们利用如下事实：

#eqn("10.27", $upright(bold(Q))_4 upright(bold(Q))_5 = upright(bold(R)) upright(bold(Q))_6^T$)
因此，我们得到一个方程，其中 $theta_4$ 是唯一的未知变量：

#eqn("10.28a", $X cos theta_4 + Y sin theta_4 = Z$)
其中

#eqn("10.28b", $X = & - sin alpha_4 \( r_22 sin alpha_6 + r_23 cos alpha_6 \)$)
#eqn("10.28c", $Y = & sin alpha_4 \( r_12 sin alpha_6 + r_13 cos alpha_6 \)$)
#eqn("10.28d", $Z = & - cos alpha_4 \( r_32 sin alpha_6 + r_33 cos alpha_6 \) + cos alpha_5$)
利用前面介绍的 Wieirstrass 代换，上述方程随后转化为关于 $T_4$ 的二次方程；求出该方程的根并代入 $theta_4 = 2 arctan T_4$。为求出其余两个关节角的可能取值，需要回到式 (10.25a)。通过左乘 $upright(bold(Q))_4^T$，仅将含未知量的项保留在左侧，得到

#eqn("10.29", $upright(bold(Q))_5 upright(bold(Q))_6 = upright(bold(Q))_4^T upright(bold(R))$)
展开上述方程的各分量并直接观察，可得

#eqn("10.30a", $cos theta_6 = & frac(r_12 sin alpha_4 sin theta_4 - r_22 sin alpha_4 cos theta_4 + r_32 cos alpha_4 - cos alpha_5 sin alpha_6, sin alpha_5 cos alpha_6)$)
#eqn("10.30b", $sin theta_6 = & frac(r_11 sin alpha_4 sin theta_4 - r_21 sin alpha_4 cos theta_4 + r_31 cos alpha_4, sin alpha_5)$)
按照前面的做法，将两个值代入

#eqn("10.31", $theta_6 = upright("arctan2") \( sin theta_6 \, cos theta_6 \)$)
最后，以类似方式改用式 (10.27) 求得 $theta_5$。通过观察，可得

#eqn("10.32a", $cos theta_5 = & frac(cos alpha_4 cos alpha_5 - r_32 sin alpha_6 - r_33 cos alpha_6, sin alpha_4 sin alpha_5)$)
#eqn("10.32b", $sin theta_5 = & frac(r_31 cos theta_6 - r_32 cos alpha_6 sin theta_6 + r_33 sin alpha_6 cos theta_6, sin alpha_4)$)
并计算

#eqn("10.33", $theta_5 = upright("arctan2") \( sin theta_5 \, cos theta_5 \)$)
其他机械臂

对于没有解耦腕部的串联机械臂，求解 IKP 没有简单的固定方法。在某些情况下，需要数值求解器才能由一组末端执行器坐标求得关节坐标。在其他情况下，可以求得显式方程，例如 Kinova Gen3 lite，但这些方程仅适用于具有相同构型的机器人。然而，尽管解各不相同，求解非腕部分解型机械臂 IKP 的方法通常相似：将未知量减少到只有一个，通过求单变量多项式方程的根计算出一个关节坐标的值，再通过回代计算其他关节的值，正如我们处理腕部分解型机械臂的逆位置问题时所做的那样。事实上，该方法主要依赖三角恒等式，例如：

#blist([$sin^2 theta + cos^2 theta = 1$], [$sin alpha sin beta + cos alpha cos beta = cos \( alpha - beta \)$], [$cos alpha cos beta - sin alpha sin beta = cos \( alpha + beta \)$], [$sin alpha cos beta + cos alpha sin beta = sin \( alpha + beta \)$], [$sin alpha cos beta - cos alpha sin beta = sin \( alpha - beta \)$])

以及#strong[析取消元法]的概念。后者用于减少非齐次方程组中的未知量数目。该过程包括四个步骤：

#nlist([将方程改写为多项式表达式，使其中一个变量包含在系数中；该变量称为#emph[消去变量]。], [需要与未知量数目相同的方程；因此，我们可能需要通过将某个方程乘以某个未知量来生成一个新方程，例如，随后将方程写成矩阵形式 $upright(bold(A)) upright(bold(x)) = upright(bold(0))$，其中 $upright(bold(A))$ 仅是消去变量各次幂的函数，而 $upright(bold(x))$ 由其余未知量组成；应注意，$upright(bold(x))$ 的最后一个分量等于 1。], [由于按定义 $upright(bold(x))$ 的一个分量不等于零，$upright(bold(A))$ 必定奇异；因此，其行列式必须等于零；下一步便是求 $upright("det") \( upright(bold(A)) \) = 0$ 的根，以确定消去变量的可能取值。], [最后一步是计算 $upright(bold(A))$ 的零空间；已知最后一个分量必须等于 1，我们只需对求得的向量进行缩放，确保其最后一个分量等于 1。])

示例：Kinova Gen3 lite 的逆运动学问题

Kinova Gen3 lite 的逆运动学问题无需采用数值方法即可求解。考虑到关节数目，对于末端执行器（end-effector）的每个可行位置与姿态，都能得到大量解。Kinova Jaco 机械臂的逆运动学问题求解方法见文献 Gosselin and Liu (2014)，其结构与 Gen3 Lite 相似。图 10.4 给出了末端执行器任意选定姿态下的可行解。此处仅展示四个解，但若不考虑关节转动限制，还能得到更多解。可以根据特定准则选定唯一解，例如使关节转动量最小、使关节驱动器为抬升负载所产生的力矩最小、单纯避开障碍物等。本章不讨论逆运动学问题的最优解这一主题，但文献中可以找到众多相关准则。

#fig("figures/472420_1_En_10_Fig4_HTML.png", "10.4", [同一末端执行器姿态下的可能位形], w: 44%)

#strong[I​KP 的数值方法]

上文给出的求逆运动学问题符号解的方法，未必适用于所有实际情形。例如，对于具有多个自由度的机械臂，通常需要求高次多项式的根，这可能引起数值不稳定，从而导致求得的关节坐标值不精确。解析方法也可能不够快。因此，为避免数值不稳定并求出具有挑战性的逆运动学问题的符号解，工业界通常采用数值方法。为此，我们介绍牛顿-高斯算法（Newton-Gauss algorithm），当然也存在其他途径。首先需要利用末端执行器的姿态与位置建立一个非线性方程组，可写为

#eqn("10.34", $upright(bold(f)) \( upright(bold(x)) \) = upright(bold(0))$)
令期望姿态矩阵（例如由欧拉角定义）与期望位置向量分别为

#eqn("10.35", $upright(bold(Q))_d = mat(delim: "[", upright(bold(q))_(d \, 1), upright(bold(q))_(d \, 2), upright(bold(q))_(d \, 3)) \, quad upright(bold(p))_d = mat(delim: "[", p_(x \, d), p_(y \, d), p_(z \, d))^T$)
而正运动学的解则由式 (10.3a–10.3b) 给出。前者也可以采用与 $upright(bold(Q))_d$ 和 $upright(bold(p))_d$ 类似的格式表示：

#eqn("10.36", $upright(bold(Q)) = mat(delim: "[", upright(bold(q))_1, upright(bold(q))_2, upright(bold(q))_3) \, quad upright(bold(p)) = mat(delim: "[", p_x, p_y, p_z)^T$)
因此，对于一般的 6 自由度串联机械臂，我们得到一个包含 12 个方程的方程组：

#eqn("10.37", $upright(bold(f)) = mat(delim: "[", upright(bold(q))_1 - upright(bold(q))_(d \, 1); upright(bold(q))_2 - upright(bold(q))_(d \, 2); upright(bold(q))_3 - upright(bold(q))_(d \, 3); upright(bold(p)) - upright(bold(p))_d) = upright(bold(0))$)
其中 $upright(bold(f))$ 是 12 维向量，$upright(bold(0))$ 是同维零向量，六个未知量即为我们要求解的关节坐标。现在可以应用牛顿-高斯算法求出 $upright(bold(x))$。在此过程中，我们会得到一系列 $upright(bold(x))$ 的近似值，记作 $upright(bold(x))_1 \, upright(bold(x))_2 \, dots.h \, upright(bold(x))_k$，它们收敛于逆运动学问题的解。下一个估计值记作 $upright(bold(x))_(k + 1)$。该算法基于一阶泰勒级数，因此有

#eqn("10.38a", $upright(bold(x))_(k + 1) = upright(bold(x))_k + Delta upright(bold(x))_k$)
以及

#eqn("10.38b", $upright(bold(f)) \( upright(bold(x))_(k + 1) \) = upright(bold(f)) \( upright(bold(x))_k + Delta upright(bold(x))_k \) = upright(bold(f)) \( upright(bold(x))_k \) + upright(bold(J))_f \( upright(bold(x))_k \) Delta upright(bold(x))_k = upright(bold(0))$)
其中 $upright(bold(J))_f \( upright(bold(x))_k \)$ 是 $upright(bold(f))$ 关于 $upright(bold(x))$ 的数学雅可比矩阵（见第 6.6.2 节），即 $upright(bold(J))_f = partial upright(bold(f)) \/ upright(bold(x)) \)$，并在 $upright(bold(x))_k$ 处取值。它不应与机械臂的雅可比矩阵混淆，后者将在本章后文介绍。式 (10.38b) 可以改写为

#eqn("10.39", $upright(bold(J))_f \( upright(bold(x))_k \) Delta upright(bold(x))_k = - upright(bold(f)) \( upright(bold(x))_k \)$)
为了能够计算下一个增量 $Delta upright(bold(x))_k$ 以得到 $Delta upright(bold(x))_(k + 1)$，我们需要求解由上式定义的超定方程组（$upright(bold(J))_f$ 为高矩阵，即行数多于列数）。由于超定系统几乎从不存在精确解，我们将求使误差平方和最小的解，即最小二乘解。这通过左 Moore-Penrose 广义逆 $upright(bold(J))_f^L$（第 6.3.3 节）完成，即

#eqn("10.40a", $upright(bold(J))_f^L = & \( upright(bold(J))_f^T upright(bold(J))_f \)^(- 1) upright(bold(J))_f^T$)
#eqn("10.40b", $Delta upright(bold(x))_k = & - upright(bold(J))_f^L \( upright(bold(x))_k \) upright(bold(f)) \( upright(bold(x))_k \)$)
不应直接用上述方程计算广义逆本身，因为已知它会产生数值问题（$upright(bold(J))_f^T upright(bold(J))_f$ 的条件数大致是矩阵 $upright(bold(J))_f$ 自身条件数的平方，从而导致系统病态，见 Forsythe (1970)）。相反，可使用 QR 分解和 Householder 反射等算法，在最小化潜在数值问题的同时得到相同结果。#footnote[第 6.10 节。] 根据 $upright(bold(x))_1$ 的取值，算法会收敛到某个可行解（如果存在）。为了至少得到部分其他潜在解（即不同的构型类型），必须测试多个起始点 $upright(bold(x))_1$。

#subsec[10.4.4　雅可比矩阵]
前几节推导的正运动学和逆运动学将关节坐标与末端执行器的位置和姿态联系起来，反之亦然。现在，我们考虑末端执行器的速度和关节速率。在数学上，两者之间的关系就是定义正运动学问题的函数的雅可比矩阵。雅可比矩阵可用于规划平滑轨迹、计算末端执行器施加的力旋量、确定奇异位姿等。为便于理解，力旋量是力和力矩的六维向量表示；类似地，运动旋量是线速度和角速度的六维向量表示。运动旋量与力旋量的表达式分别为

#eqn("10.41", $upright(bold(t)) equiv mat(delim: "[", bold(omega); dot(upright(bold(p)))) \, quad upright(bold(w)) equiv mat(delim: "[", upright(bold(n)); upright(bold(f)))$)
其中 $dot(upright(bold(p)))$、$bold(omega)$、$upright(bold(f))$ 和 $upright(bold(n))$ 分别为三维线速度、角速度、力和力矩。

n 连杆串联机械臂的雅可比矩阵是一个 $\( 6 times n \)$ 矩阵，它将 n 个关节速度映射为由末端执行器的线速度和角速度组成的六维向量，即上述运动旋量。现在暂且假设仅含转动关节。给定每个连杆的角速度向量

#eqn("10.42a", $bold(omega)_0 & = upright(bold(0))$)
#eqn("10.42b", $bold(omega)_1 & = dot(q)_1 upright(bold(e))_1$)
#eqn("10.42c", $bold(omega)_2 & = dot(q)_2 upright(bold(e))_2 + omega_1$)
#eqn("10.42d", $bold(omega)_3 & = dot(q)_3 upright(bold(e))_3 + omega_2$)
#eqn("10.42e", $dots.h\
bold(omega)_n & = dot(q)_n upright(bold(e))_n + omega_(\( n - 1 \))$)
其中 $dot(q)_i$ 是第 i 个关节的速度，$upright(bold(e))_i$ 是与第 i 个关节轴线平行的单位向量，即第 i 个 DH 坐标系的 $Z_i$ 轴，而 $upright(bold(0))$ 是三维零向量。末端执行器的角速度 $bold(omega)$ 就等于 $bold(omega)_n$。如前所述，末端执行器的位置为

#eqn("10.43", $upright(bold(p)) = sum_(i = 1)^n upright(bold(a))_i$)
将上式对时间求导，可得

#eqn("10.44", $dot(upright(bold(p))) = sum_(i = 1)^n dot(upright(bold(a)))_i \, upright(" where ") dot(upright(bold(a)))_i = bold(omega)_i times upright(bold(a))_i \, quad i = 1 \, dots.h \, n$)
将式 (10.42a) 代入式 (10.44)，并经过一些整理，可得

#eqn("10.45", $dot(upright(bold(p))) = sum_(i = 1)^n dot(q)_i upright(bold(e))_i times upright(bold(r))_i \, quad upright(bold(r))_i equiv sum_(j = i)^n upright(bold(a))_j$)
其中 $upright(bold(r))_i$ 定义为从第 i 个 DH 坐标系指向固定在末端执行器上的最后一个 DH 坐标系的向量。我们可以将上述方程改写为更紧凑的矩阵形式：

#eqn("10.46", $bold(omega) = upright(bold(A)) dot(upright(bold(q))) \, quad dot(upright(bold(p))) = upright(bold(B)) dot(upright(bold(q)))$)
其中

#eqn("10.47", $upright(bold(A)) equiv mat(delim: "[", upright(bold(e))_1, upright(bold(e))_2, dots.h, upright(bold(e))_n) \, quad upright(bold(B)) equiv mat(delim: "[", upright(bold(e))_1 times upright(bold(r))_1, upright(bold(e))_2 times upright(bold(r))_2, dots.h, upright(bold(e))_n times upright(bold(r))_n)$)
因此，将 $dot(upright(bold(q)))$ 映射为 $upright(bold(t))$ 的雅可比矩阵为

#eqn("10.48", $upright(bold(J)) = mat(delim: "[", upright(bold(A)); upright(bold(B))) = mat(delim: "[", upright(bold(j))_1, upright(bold(j))_2, dots.h, upright(bold(j))_n) \, quad upright(bold(j))_i = mat(delim: "[", upright(bold(e))_i; upright(bold(e))_i times upright(bold(r))_i)$)
其中 $\( 3 times 6 \)$ 子矩阵 $upright(bold(A))$ 和 $upright(bold(B))$ 分别称为姿态雅可比矩阵和位置雅可比矩阵。

本节前面在计算串联机械臂的雅可比矩阵时，只假设了旋转关节。若第 i 个关节改为移动关节，则第 i 个连杆的角速度和线速度可写为

#eqn("10.49", $bold(omega)_i = bold(omega)_(i - 1) \, quad dot(upright(bold(a)))_i = bold(omega)_(i - 1) times upright(bold(a))_i + dot(d)_i upright(bold(e))_i$)
于是可以证明，第 i 个关节对雅可比矩阵的贡献分量，即第 i 列，可表示为

#eqn("10.50", $upright(bold(j))_i = mat(delim: "[", upright(bold(0)); upright(bold(e))_i)$)
例：6 自由度腕部分解型串联机械臂的雅可比矩阵

由于腕部分解型串联机械臂最后三个关节的轴线相交于一点，该点称为球形腕，因此其雅可比矩阵得以简化，结果为

#eqn("10.51", $upright(bold(J)) = mat(delim: "[", upright(bold(J))_11, upright(bold(J))_12; upright(bold(J))_21, upright(bold(0)))$)
其中 $upright(bold(0))$、$upright(bold(J))_11$、$upright(bold(J))_12$ 和 $upright(bold(J))_21$ 均为 $\( 3 times 3 \)$ 矩阵。应当注意，为简化方程，这里给出的雅可比矩阵将关节速率映射为 $P_w$ 的旋量，即最后三个关节轴线交点的位置。因此有

#eqn("10.52", $upright(bold(t))_w = upright(bold(J)) dot(upright(bold(q)))$)
其中 $upright(bold(t))_w = \[ bold(omega)^T quad dot(upright(bold(p)))_w^T \]^T$。可以看出，角速度向量 $bold(omega)$ 不是 $P_w$ 位置的函数。$P_w$ 的线速度仅是前三个关节速度的函数，可由下式计算，即

#eqn("10.53", $dot(upright(bold(p)))_w = dot(q)_1 upright(bold(e))_1 times upright(bold(r))_1 + dot(q)_2 upright(bold(e))_2 times upright(bold(r))_2 + dot(q)_3 upright(bold(e))_3 times upright(bold(r))_3$)
其中 $upright(bold(r))_i$ 定义为从第 i 个 DH 坐标系指向 $P_w$ 的向量，$upright(bold(e))_i$ 为与第 i 个关节轴线平行的单位向量，如上所述。末端执行器（EE）的角速度由本节前面给出的公式计算，即

#eqn("10.54", $bold(omega) = dot(q)_1 upright(bold(e))_1 + dot(q)_2 upright(bold(e))_2 + dot(q)_3 upright(bold(e))_3 + dot(q)_4 upright(bold(e))_4 + dot(q)_5 upright(bold(e))_5 + dot(q)_6 upright(bold(e))_6$)
因此，可以确定式 (10.51) 中包含的子矩阵为

#eqn("10.55a", $upright(bold(J))_11 & = mat(delim: "[", upright(bold(e))_1, upright(bold(e))_2, upright(bold(e))_3)$)
#eqn("10.55b", $upright(bold(J))_12 & = mat(delim: "[", upright(bold(e))_4, upright(bold(e))_5, upright(bold(e))_6)$)
#eqn("10.55c", $upright(bold(J))_21 & = mat(delim: "[", upright(bold(e))_1 times upright(bold(r))_1, upright(bold(e))_2 times upright(bold(r))_2, upright(bold(e))_3 times upright(bold(r))_3)$)
#subsec[10.4.5　奇异位形]
在机器人学中，当机械臂处于奇异位形（或简称奇异）时，它无法沿至少一个方向移动其末端执行器（EE）。在数学上，这对应于用于计算关节速度的#strong[奇异雅可比矩阵]。前面我们假设该矩阵非奇异，即对于六自由度机器人，其雅可比矩阵可逆且行列式不等于零（第 6.4 节）。但对某些构型而言，情况可能并非如此。除了奇异矩阵求逆的数值问题外，机器人相应的位形还具有物理意义，与如上所述的机器人#strong[工作空间的极限]或#strong[可动性丧失]有关。此外，若回顾本章前面讨论的构型类型，奇异位形对应于机器人工作空间中这些实体之间的#strong[边界]。

接近奇异位形的位形对机械臂乃至一般机器人而言也会造成问题，因为其雅可比矩阵的行列式将接近零，从而导致除以一个接近零的数。这会产生显著较高的关节速度，进而引发安全问题并降低轨迹跟踪精度。设

#eqn("10.56", $upright(bold(t)) = upright(bold(J)) \( upright(bold(q)) \) dot(upright(bold(q)))$)
其中 $dot(upright(bold(q)))$、$upright(bold(t))$ 和 $upright(bold(J)) \( upright(bold(q)) \)$ 分别为 n 维关节速率向量、六维末端执行器（EE）旋量和 $6 times n$ 雅可比矩阵，n 为关节数。因此显然，任意给定的可行 EE 旋量，即第 10.4.4 节所定义的其线速度与角速度，都是关节速度的线性组合。为了能够实现 $upright(bold(t))$ 的任意取值，对于三维空间中的机器人，$upright(bold(J))$ 的秩必须等于 6，而该秩是机器人位形即 $upright(bold(q))$ 的函数。若满足这一条件，则 EE 的任意给定旋量都是可行的。然而应当注意，由于雅可比矩阵依赖于位形，上述条件并非总是成立。如果 rank($upright(bold(J))$) 降到 6 以下，则称该位形为奇异位形，或简称为奇异。根据雅可比矩阵中产生奇异的部分不同，可分为位置奇异或姿态奇异，二者具有不同的物理解释。

#strong[位置雅可比矩阵的奇异]

对于 6 自由度腕部解耦串联机械臂，子矩阵 $upright(bold(J))_21$ 的奇异会导致位置奇异，意味着无法针对该位置计算关节速率。当 $upright(bold(J))_21$ 的行列式等于零时即发生这种情况。考虑式 (10.51)，该行列式可写为

#eqn("10.57", $det \( upright(bold(J))_21 \) = \( upright(bold(e))_1 times upright(bold(r))_1 \) times \( upright(bold(e))_2 times upright(bold(r))_2 \) times \( upright(bold(e))_3 times upright(bold(r))_3 \) = 0$)
这种情况会在两种情形下出现。第一，当 $upright(bold(J))_21$ 的某一列等于零时会出现此类奇异，例如 $upright(bold(e))_i$ 与 $upright(bold(r))_1$ 平行时，通常称为肩部奇异。这一特殊情形在物理上对应腕部中心位于第一个关节轴上，导致瞬时失去一个自由度。第二或第三个关节也可能出现同样情况（腕部中心位于第 i 个关节轴上），但通常通过精心设计机械臂来避免。

另外，当 $upright(bold(J))_21$ 的两列共面时，同样可得到 $det \( upright(bold(J))_21 \) = 0$，从而导致秩亏。机器人的多种位形/构型都可能引发这种情况，尤其包括但不限于手臂完全伸展于可达工作空间极限处的情形。这包括 #emph[肘部奇异]，它发生在垂直关节型#footnote[垂直关节型构型在商用腕部分离六轴串联机械臂中很常见：第二、三关节的轴线平行，第一、四关节的轴线与第二、三关节的轴线正交，第五关节的轴线与第四、六关节的轴线正交。]机械臂（如 Mecademics 出售的 Meca500）#footnote[#link("https://www.mecademic.com/en/what-are-singularities-in-a-six-axis-robot-arm")[https:\/\/www.mecademic.com/en/what-are-singularities-in-a-six-axis-robot-arm]。]的腕部中心位于通过第二和第三关节轴的平面上时。理论上，当机械臂折叠于自身时也可能发生，但机械限位通常会阻止这种情况出现。#strong[姿态雅可比矩阵的奇异] 对于腕部解耦机械臂，当 $det \( upright(bold(J))_12 \) = 0$ 时发生姿态奇异。这仅当 $upright(bold(e))_4$、$upright(bold(e))_5$ 和 $upright(bold(e))_6$ #strong[共面]时才会发生。在此构型下，EE 处只可能存在位于上述三个向量所生成平面内的角速度向量。考虑到腕部解耦串联机械臂的典型运动链，这通常发生在第四和第六转动关节的轴线重合时。这种奇异有时称为#strong[腕部奇异]。#strong[非腕部解耦机械臂的奇异]

现在，我们已通过对雅可比矩阵的分析，看到了串联腕部分离型机械臂工作空间内的各种奇异位形。在数学上，可以用同样的过程来求非腕部分离型机械臂工作空间中的奇异位形。不过，在这种情况下，我们会考察完整的雅可比矩阵，因为其姿态与位置的运动学并未解耦。为此，我们将用前文提到的 Kinova Gen3 lite 来演示这一过程。可能的奇异姿态如图 10.5 所示。

#fig("figures/472420_1_En_10_Fig5_HTML.png", "10.5", [Kinova Gen3 lite 的奇异姿态（摘自用户手册）], w: 82%)

从左到右，该图给出了对应雅可比矩阵奇异性的四种不同构型，它们都不同于手臂完全伸直这一另一种奇异构型。从左到右依次为（图中提到的所有轴均以红色标出）：

#nlist([第一关节的轴线与第三 DH 坐标系的 #emph[X] 轴（即关节 2 与关节 3 轴线之间的公垂线）平行；关节 4 与关节 6 的轴线也相互平行。], [第一关节与第四关节的轴线均平行于关节 2 与关节 3 轴线之间的公垂线。], [第三关节与第五关节的轴线平行；第四关节的轴线也平行于关节 2 与关节 3 轴线之间的公垂线。], [第三关节的轴线与第五关节的轴线平行，第四关节的轴线与第六关节的轴线平行。])

上述四种情况都涉及 Gen3 Lite 姿态中的双重对齐，使其暂时失去一个自由度。例如，在第二种情况下，末端执行器无法沿第四关节轴线方向运动。在第三和第四种情况下，无法沿第三关节轴线方向运动。

#sec[10.5　并联机械臂的运动学]
正如本章开头所述，与质量和尺寸相近的串联机械臂相比，并联机械臂以结构刚度高、速度快以及能够承载更大有效载荷而著称。其构型至少包含一个闭环，而且通常包含更多闭环。在知名的并联构型中，Clavel（1990）的三支链 #emph[Delta]（有时通过伸缩式万向传动轴增加第四个自由度）以及 Pierrot 等（2003）的四支链 #emph[Par4]（#emph[Adept Quattro]）都已获得专利并实现商业化。在开始讨论并联机械臂的运动学之前，应当了解：并联机器人的末端执行器通常称为动平台（或运动平台），因为它通过若干支链与基座相连。

#subsec[10.5.1　正运动学与逆运动学]
求解串联运动链的正运动学通常很简单，但并联机器人则不然。事实上，我们在第 10.4.2 节中使用的方法——Denavit-Hartenberg 约定——并不适用于并联机械臂，因为它对每个连杆最多只允许两个关节。一般而言，即使对于简单的并联机器人，也无法获得末端执行器笛卡尔坐标关于关节坐标的显式函数。因此，通常采用迭代方法求解。

与正运动学相反，并联机器人的逆运动学问题通常比串联机器人更容易求解。我们将得到一个等于零的隐函数，其中 $upright(bold(q))$ 和 $upright(bold(p))$ 是变量，即

#eqn("10.58", $upright(bold(f)) \( upright(bold(q)) \, upright(bold(p)) \) = upright(bold(0))$)
#fig("figures/472420_1_En_10_Fig6_HTML.png", "10.6", [PPR-2PRP 并联机器人，引自 Joubair 等（2012）], w: 82%)

#fig("figures/472420_1_En_10_Fig7_HTML.png", "10.7", [PPR-2PRP 并联机器人的几何结构，引自 Joubair 等人（2012）], w: 82%)

#strong[例：] #strong[P]#strong[PR-2] #strong[P]#strong[RP 并联机器人的运动学]

图 10.6 和图 10.7 展示了一种平面并联机器人：它有三个由移动副驱动的关节，这些关节与三条连接至动平台的支链相连。其中一条是 PPR 支链，另外两条是 PRP 支链。动平台的坐标为 $\( x \, y \, theta \)$，关节坐标为 $\( rho_1 \, rho_2 \, rho_3 \)$。因此，我们需要将前者表示为后者的函数。利用简单的几何关系，可得：

#eqn("10.59a", $theta = & arctan (frac(rho_3 + d_3 - rho_2, s))$)
#eqn("10.59b", $x = & rho_1 + d_1$)
对于最后一个笛卡尔坐标，已知

#eqn("10.60", $h / x = l / s$)
我们可以计算

#eqn("10.61", $y = rho_2 + \( rho_1 + d_1 \) frac(rho_3 + d_3 - rho_2, s)$)
上述三个表达式即为正运动学问题（FKP）的解。由此出发，逆运动学问题（IKP）的求解十分直接：

#eqn("10.62a", $rho_1 = & x - d_1$)
#eqn("10.62b", $rho_2 = & y - x tan theta$)
#eqn("10.62c", $rho_3 = & y + \( s - x \) tan theta - d_3$)
#subsec[10.5.2　雅可比矩阵]
如前所述，并联机器人的运动学模型通常表示为隐函数，即式（10.58）。对其关于时间求导，可得

#eqn("10.63", $upright(bold(J)) dot(upright(bold(p))) = upright(bold(K)) dot(upright(bold(q)))$)
其中 $upright(bold(J))$ 和 $upright(bold(K))$ 均为雅可比矩阵。

#subsec[10.5.3　奇异位形]
根据这两个雅可比矩阵，可以定义三类奇异位形：

#nlist([I 型：当 $upright(bold(K))$ 奇异，即 $det \( upright(bold(K)) \) = 0$ 时。这通常对应于可达工作空间的边界，或工作空间内部逆运动学问题（IKP）两个解支交汇的界限。因此，末端执行器（EE）的某些笛卡尔速度将无法产生。], [II 型：当 $upright(bold(J))$ 奇异，即 $det \( upright(bold(J)) \) = 0$ 时。这类奇异位形出现在可达工作空间内正运动学问题（FKP）两个解支交汇的位置。因此，即使关节坐标固定，末端执行器仍可能发生无穷小运动。这也意味着机器人无法平衡施加在末端执行器上的某些外力旋量，从而导致失控，必须绝对避免。], [III 型：上述两种类型的组合，即当 $det \( upright(bold(J)) \) = det \( upright(bold(K)) \) = 0$ 时。此时，式（10.58）退化，导致末端执行器无法使用。这类奇异位形仅存在于某些构型中。])

图 10.8 展示了缩放机构（pantograph）的奇异姿态；缩放机构是一种常见的五杆机构，可用作平面并联操作器。末端执行器位于中间的转动关节上，与基座相连的两个转动关节为驱动关节。从图中可以看出，对于所示的 I 型奇异位形，由于机构完全伸展，末端执行器无法继续向上运动。在所示的 II 型奇异姿态下，无法控制末端执行器的竖直运动。即使驱动基座关节的速度相同，微小的扰动也可能使末端执行器向上或向下运动。

#fig("figures/472420_1_En_10_Fig8_HTML.png", "10.8", [缩放机构：一种 2 自由度平面并联操作器], w: 82%)

#sec[10.6　动力学]
根据 Merriam-Webster 词典，动力学是“力学的一个分支，研究力及其主要与运动、有时也与物体平衡之间的关系”。#footnote[#link("http://www.merriam-webster.com/dictionary/dynamics")[www.merriam-webster.com/dictionary/dynamics]。] 力可以是线性的，也可以是旋转的，即力矩。牛顿第二定律在系统的动力学定量分析中尤为重要，因为它指出：“物体动量的时间变化率在大小和方向上均等于施加在物体上的力。”#footnote[定义引自#link("http://www.britannica.com/science/Newtons-laws-of-motion")[www.britannica.com/science/Newtons-laws-of-motion]。] 与运动学类似，我们可以定义两类不同的问题：

#blist([正动力学：由执行器输入求运动，适用于仿真；], [逆动力学——从运动求执行器输入，是控制的关键。])

本章简要概述计算机器人动力学模型的两种方法，即欧拉-拉格朗日法和牛顿-欧拉法。

#subsec[10.6.1　欧拉-拉格朗日]
欧拉-拉格朗日法基于能量。拉格朗日量定义为

#eqn("10.64", $cal(L) = T - V$)
其中 T 和 V 分别为系统的总动能和总势能。由拉格朗日量，可通过下式计算定义机器人运动的动力学方程

#eqn("10.65", $frac(upright("d"), upright("d") t) (frac(partial L, partial dot(q)_i)) - frac(partial L, partial q_i) = tau_i$)
其中各个 $q_i$ 和 $tau_i$ 分别为广义关节坐标和力矩（对移动关节则为力）。

例：将欧拉-拉格朗日法应用于 2 自由度平面机械臂

#fig("figures/472420_1_En_10_Fig9_HTML.png", "10.9", [2 自由度串联机器人的几何结构], w: 58%)

图 10.9 给出一个简单的 2 自由度串联平面机械臂。就本例而言，只考虑各连杆的质量，而不考虑其转动惯量。总动能的表达式为

#eqn("10.66", $K = K_1 + K_2 = 1 / 2 m_1 v_1^2 + 1 / 2 m_2 v_2^2$)
其中 $v_1$ 和 $v_2$ 分别为质量 $m_1$ 和 $m_2$ 的线速度大小。由几何关系可知

#eqn("10.67a", $v_1^2 = & dot(x)_1^2 + dot(y)_1^2 = r_1^2 dot(theta)_1^2$)
#eqn("10.67b", $v_2^2 = & dot(x)_2^2 + dot(y)_2^2$)
#eqn("10.67c", $dot(x)_2 = & \( - l_1 sin theta_1 - r_2 sin \( theta_1 + theta_2 \) \) dot(theta)_1 - r_2 sin \( theta_1 + theta_2 \) dot(theta)_2$)
#eqn("10.67d", $dot(y)_2 = & \( l_1 cos theta_1 + r_2 cos \( theta_1 + theta_2 \) \) dot(theta)_1 + r_2 cos \( theta_1 + theta_2 \) dot(theta)_2$)
其中 $m_1$ 和 $m_2$ 为质量，$r_1$ 和 $r_2$ 为各连杆原点与其质心之间的距离，$l_1$ 和 $l_2$ 为第一和第二连杆的长度，g 为重力加速度。于是总动能为

#eqn("10.68", $K = 1 / 2 m_1 r_1^2 dot(theta)_1^2 + 1 / 2 m_2 (\( l_1^2 + 2 l_1 l_2 cos theta_2 + l_2^2 \) dot(theta)_1^2 + 2 \( l_2^2 + l 1 l_2 cos theta_2 \) dot(theta)_1 dot(theta)_2 + l_2^2 dot(theta)_2^2 \))$)
最后，再次根据几何关系，总势能为

#eqn("10.69", $T = T_1 + T_2 = m_1 g l_1 sin theta_1 + m_2 g (l_1 sin theta_1 + l_2 sin \( theta_1 + theta_2 \))$)
读者可以将其作为练习完成整个过程。

#subsec[10.6.2　牛顿-欧拉]
牛顿-欧拉法是一种递推方法。首先从基座开始，在惯性系中逐个计算各连杆的角速度、线速度以及角加速度、线加速度。然后从末端执行器开始，计算各连杆作用在前一连杆上的力和力矩。这里用它求解串联机械臂的逆动力学。#strong[速度与加速度]

首先应注意，在此过程中需要计算的是每个物体质心（CoM）的速度和加速度，而不是坐标系的。速度与加速度由算法 1 求得。下表中，向量 $upright(bold(a))_i$ 和 $upright(bold(e))_i$（参见图 10.2）在坐标系 $\( i + 1 \)$ 中的分量为

#eqn("10.70a", $\[ upright(bold(e))_i \]_(i + 1) = mat(delim: "[", 0, sin alpha_i, cos alpha_i)^T$)
#eqn("10.70b", $\[ upright(bold(a))_i \]_(i + 1) = mat(delim: "[", a_i, b_i sin alpha_i, b_i cos alpha_i)^T$)
#algobox([算法 1　速度与加速度], [#strong[所需：] $[omega_0]_1, [dot(c)_0]_1, [dot(omega)_0]_1$ 与 $[dot.double(c)_0]_1$#linebreak()
#strong[for] $i = 1$ 到 $n$ #strong[do]#linebreak()
#h(1.1em)#strong[if] 第 $i$ 个关节为转动关节 #strong[then]#linebreak()
#h(2.2em)$[omega_i]_(i+1) arrow.l Q_i^T [omega_(i-1)]_i + dot(theta)_i [e_i]_(i+1)$#linebreak()
#h(2.2em)$[dot(c)_i]_(i+1) arrow.l Q_i^T [dot(c)_(i-1)]_i + [omega_i]_(i+1) times [(a_i + s_i)]_(i+1) - Q_i^T [omega_(i-1) times s_(i-1)]_i$#linebreak()
#h(2.2em)$[dot(omega)_i]_(i+1) arrow.l Q_i^T [dot(omega)_(i-1)]_i + dot.double(theta)_i [e_i]_(i+1) + dot(theta)_i (Q_i^T [omega_(i-1)]_i) times [e_i]_(i+1)$#linebreak()
#h(2.2em)$[dot.double(c)_i]_(i+1) arrow.l Q_i^T [dot.double(c)_(i-1)]_i + [dot(omega)_i]_(i+1) times [(a_i + s_i)]_(i+1) + [omega_i]_(i+1) times [omega_i]_(i+1) times [(a_i + s_i)]_(i+1) -$#linebreak()
#h(3.3em)$Q_i^T [dot(omega)_(i-1) times (omega_(i-1) times s_(i-1))]_i$#linebreak()
#h(1.1em)#strong[else if] 第 $i$ 个关节为移动关节 #strong[then]#linebreak()
#h(2.2em)$[omega_i]_(i+1) arrow.l Q_i^T [omega_(i-1)]_i$#linebreak()
#h(2.2em)$[dot(c)_i]_(i+1) arrow.l Q_i^T [dot(c)_(i-1)]_i + [omega_i]_(i+1) times [(a_i + s_i)]_(i+1) + dot(d)_i [e_i]_(i+1) - Q_i^T [omega_(i-1) times s_(i-1)]_i$#linebreak()
#h(2.2em)$[dot(omega)_i]_(i+1) arrow.l Q_i^T [dot(omega)_(i-1)]_i$#linebreak()
#h(2.2em)$[dot.double(c)_i]_(i+1) arrow.l Q_i^T [dot.double(c)_(i-1)]_i + [dot(omega)_i]_(i+1) times [(a_i + s_i)]_(i+1) + [omega_i]_(i+1) times [omega_i]_(i+1) times [(a_i + s_i)]_(i+1) -$#linebreak()
#h(3.3em)$Q_i^T [dot(omega)_(i-1) times (omega_(i-1) times s_(i-1))]_i + 2 [omega_i]_(i+1) times dot(b)_i [e_i]_(i+1) + dot.double(b)_i [e_i]_(i+1)$#linebreak()
#h(1.1em)#strong[end if]#linebreak()
#strong[end for]])

#strong[力与力矩]

下一步是计算各连杆上的力和力矩，从末端执行器开始。第 $\( i - 1 \)$ 个连杆作用在第 i 个连杆上的力旋量定义为

#eqn("10.71", $upright(bold(w))_i = mat(delim: "[", upright(bold(n))_i^T, upright(bold(f))_i^T)^T$)
其中三维向量 $upright(bold(n))_i^T$ 和 $upright(bold(f))_i^T$ 分别为与该力旋量相关的力和力矩。每个力旋量的一个分量是对应关节的驱动量，即转动关节的第三个分量、移动关节的第六个分量。其余分量为两连杆之间的反作用力和反作用力矩。算法 2 详细给出了计算各连杆力旋量的过程。你可能会问，算法中重力效应体现在哪里。为简化过程同时仍得到等价解，我们采用一个简单的技巧。这里假设机器人基座（即第一个连杆）具有虚拟加速度 $- upright(bold(g))$。因此，尽管基座固定且不运动，仍有

#eqn("10.72", $\[ dot.double(upright(bold(c)))_0 \]_1 = \[ - upright(bold(g)) \]_1$)
其中 $- upright(bold(g))$ 为重力加速度。

#algobox([算法 2　各连杆上的力旋量], [$[f_n]_n arrow.l Q_n [m_n dot.double(c)_n - f]_(n+1)$#linebreak()
$[n_n]_n arrow.l Q_n [I_n dot(omega)_n + omega_n times I_n omega_n - n + (a_n + s_n) times f_n]_(n+1)$#linebreak()
#strong[for] $i = n - 1$ 到 $1$ #strong[do]#linebreak()
#h(1.1em)$[f_i]_i arrow.l Q_i [m_i dot.double(c)_i + f_(i+1)]_(i+1)$#linebreak()
#h(1.1em)$[f_i]_(i+1) arrow.l Q_i [f_i]_i$#linebreak()
#h(1.1em)$[n_i]_i arrow.l Q_i [I_i dot(omega)_i + omega_i times I_i omega_i + n_(i+1) + (a_i + s_i) times f_i - s_i times f_(i+1)]_(i+1)$#linebreak()
#strong[end for]])

现在我们已得到所有力 $upright(bold(f))_i$ 和力矩 $upright(bold(n))_i$；因此最后一步是计算一开始所要求的量，即转动关节的驱动力矩和移动关节的驱动力。这由以下两个方程完成：

#eqn("10.73a", $tau_i = & upright(bold(e))_i^T upright(bold(n))_i \, quad upright("for revolute joints")$)
#eqn("10.73b", $tau_i = & upright(bold(e))_i^T upright(bold(f))_i \, quad upright("for prismatic joints")$)
#sec[10.7　本章小结]
本章从力学的角度介绍了机器人操作臂的基本原理。首先介绍了典型的串联和并联构型、各自的优缺点，以及自由度和可产生的运动类型等显著特性。随后讨论了两类机器人的运动学，包括从关节到末端执行器的正运动学以及相反方向的逆运动学。虽然串联机械臂的正、逆运动学都有标准方法（尤其是当机械臂为腕部分离型时），但并联机械臂的情况并非如此。不过，并联机器人的逆运动学问题通常更容易求解。我们还研究了关节速度与末端执行器旋量之间的关系，该旋量包含末端执行器的角速度和线速度。将这些方程组合起来，即可得到雅可比矩阵，它是分析串联和并联机器人的有用工具。事实上，由该矩阵可以找出机器人的奇异位形：应避免这些构型，因为它们可能引发安全和控制问题。最后，我们简要概述了机器人操作臂的动力学，即欧拉-拉格朗日（Euler-Lagrange）和牛顿-欧拉（Newton-Euler）两种常用方法。

#sec[10.8　复习题]
#strong[问题 1]

下列哪些等式成立（可能不止一个，也可能一个都不成立）？

#nlist([$upright(bold(H))_(t o o l)^(w o r k s h o p) = upright(bold(H))_(w o r k s h o p)^0 upright(bold(H))_1^0 upright(bold(H))_2^1 upright(bold(H))_3^2 upright(bold(H))_(t o o l)^3$], [$upright(bold(H))_(t o o l)^(w o r k s h o p) = upright(bold(H))_(w o r k s h o p)^0 upright(bold(H))_1^0 upright(bold(H))_2^1 upright(bold(H))_3^2 upright(bold(H))_0^(w o r k s h o p)$], [$upright(bold(H))_3^0 = upright(bold(H))_1^0 upright(bold(H))_2^1 upright(bold(H))_3^2$], [$upright(bold(H))_0^3 = upright(bold(H))_1^0 upright(bold(H))_2^1 upright(bold(H))_3^2$], [$upright(bold(H))_(E E)^(w o r k s h o p) = upright(bold(H))_(w o r k s h o p)^0 upright(bold(H))_0^1 upright(bold(H))_1^2 upright(bold(H))_2^3 upright(bold(H))_3^(E E)$])

问题 2

逆运动学可以求得$dots.h$

请选择一个答案：

#nlist([根据机器人的参数和关节坐标，求出其末端执行器的位姿；], [根据末端执行器的位姿和机器人的参数，求出机器人关节坐标的值；], [根据机器人的参数和关节坐标，求出其末端执行器的位置。])

问题 3

并联机器人的运动链由以下部分组成：

#nlist([被动关节和主动关节；], [仅被动关节；], [仅主动关节。])

问题 4

关于串联机械臂雅可比矩阵的计算，向量$upright(bold(e))_(i - 1)^(w o r k s h o p)$表示：

#nlist([相对于车间坐标系，平行于第$\( i - 1 \)$个坐标系的#emph[X]轴的单位向量；], [相对于车间坐标系，平行于第$\( i - 1 \)$个坐标系的#emph[Y]轴的单位向量；], [相对于车间坐标系，平行于第$\( i - 1 \)$个坐标系的#emph[Z]轴的单位向量。])

问题 5

表 10.2 给出了腕部分离型机械臂的 DH 参数。首先，计算六个齐次变换矩阵。然后，计算腕部笛卡尔位置为 (250, 0, 150) mm、姿态按 XYZ 动轴约定取欧拉角 $\( 0^compose \, 90^compose \, 0^compose \)$ 时的逆运动学解（一个或多个）。

#block(breakable: false, width: 100%)[
#tabcap("10.2", [腕部分离型 6R 机械臂的 DH 参数])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[i]], [#strong[1]], [#strong[2]], [#strong[3]], [#strong[4]], [#strong[5]], [#strong[6]]),
    [#strong[$a_i$]],
    [0],
    [135 mm],
    [38 mm],
    [0],
    [0],
    [0],
    [#strong[$d_i$]],
    [135 mm],
    [0],
    [0],
    [120 mm],
    [0],
    [70 mm],
    [#strong[$alpha_i$]],
    [$- pi \/ 2$],
    [0],
    [$- pi \/ 2$],
    [$pi \/ 2$],
    [$pi \/ 2$],
    [0],
    [#strong[$theta_i$]],
    [$q_1$],
    [$q_2 - pi \/ 2$],
    [$q_3$],
    [$q_4$],
    [$q_5 + pi$],
    [$q_6$])
]

]

#sec[10.9　延伸阅读]
本章仅简要概述了机器人机械臂的力学。若想进一步学习，可以先从原始的 DH 表示法及其变体入手。为此，可以参阅 Harvey Lipkin 的论文 Lipkin（2008）。此外，由于本书并未深入介绍机器人动力学的细节，这一主题有大量文献可供查阅。特别地，可以研究 Kane 方程，其思路与拉格朗日方法类似。Angeles（2014）还提出了一种求解机器人系统逆动力学的替代方法，即#emph[自然正交补]（natural orthogonal complement，NOC）。关于可用于分析机器人系统和机构的活动度（mobility）、运动学与动力学的数学工具，可以参阅 Angeles（2014）关于群论的工作、Davidson（2004）与 Müller（2017）关于螺旋理论的工作——旋量（twist）与力旋量（wrench）的概念即源于该理论——以及对偶数代数，后者可用于将平移与旋转合并为单个变量。最后，还可以了解并联机构的#emph[约束奇异]（constraint singularities）概念，参见 Zlatanov 等（2002）。

#oanote[#strong[开放获取] 本章按知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License，#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）的条款授权，该协议允许以任何媒介或格式进行任何非商业性使用、共享、分发和复制，只要您给予原作者和来源适当的署名，提供知识共享许可协议的链接，并注明是否修改了许可材料。根据本许可协议，您无权共享由本章或其部分内容改编而成的材料。本章中的图片或其他第三方材料均包含在本章的知识共享许可协议范围内，除非材料出处说明中另有注明。如果某材料未包含在本章的知识共享许可协议范围内，且您的预期使用未获法规允许或超出许可使用范围，则需直接向版权持有人取得许可。]
#sec[参考文献]
#reflist([Angeles, J. (2014). #emph[Fundamentals of Robotic Mechanical Systems, Mechanical Engineering Series] (Vol. 124). Springer International Publishing. #link("https://doi.org/10.1007/978-3-319-01851-5")[https:\/\/doi.org/10.1007/978-3-319-01851-5]], [Clavel, R. (1990). #emph[Device for the movement and positioning of an element in space]], [Davidson, J. K. (2004). #emph[Robots and screw theory?: Applications of kinematics and statics to robotics]. Oxford University Press.], [Forsythe, G. E. (1970). Pitfalls in Computation, or Why a Math Book isn’t Enough. #emph[The American Mathematical Monthly,] #emph[77]#h(0em)\(9), 931–956. #link("https://doi.org/10.1080/00029890.1970.11992636")[https:\/\/doi.org/10.1080/00029890.1970.11992636]MathSciNetzbMATH], [Gosselin, C., & Liu, H. (2014). Polynomial Inverse Kinematic Solution of the Jaco Robot. In #emph[ASME International Design Engineering Technical Conferences and Computers and Information in Engineering Conference, ASME], Buffalo, NY, p. V05BT08A055. #link("https://doi.org/10.1115/detc2014-34152")[https:\/\/doi.org/10.1115/detc2014-34152]], [Hartenberg, R., & Denavit, J. (1964). #emph[Kinematic synthesis of linkages]. McGraw-Hill Book Company.], [Joubair, A., Slamani, M., & Bonev, I. A. (2012). A novel XY-Theta precision table and a geometric procedure for its kinematic calibration. #emph[Robotics and Computer-Integrated Manufacturing,] #emph[28]#h(0em)\(1), 57–65. #link("https://doi.org/10.1016/J.RCIM.2011.06.006")[https:\/\/doi.org/10.1016/J.RCIM.2011.06.006]], [Lipkin, H. (2008). A note on Denavit-Hartenberg notation in robotics. In #emph[Proceedings of the ASME International Design Engineering Technical Conferences and Computers and Information in Engineering Conference], DETC2005, Vol.7B, pp. 921–926. #link("https://doi.org/10.1115/DETC2005-85460")[https:\/\/doi.org/10.1115/DETC2005-85460]], [Makino, H., Kato, A., & Yamazaki, Y. (2007). Research and commercialization of SCARA Robot: The case of industry-university joint research and development. #emph[International Journal of Automation Technology,] #emph[1], 61–67.https:\/\/doi.org/10.20965/ijat.2007.p0061], [Müller, A. (2017). Screw theory: A forgotten Tool in Multibody Dynamics. #emph[PAMM,] #emph[17]#h(0em)\(1), 809–810. #link("https://doi.org/10.1002/PAMM.201710372")[https:\/\/doi.org/10.1002/PAMM.201710372]], [Pierrot, S., Morita Pierrot, F., Shibukawa, T., & Morita, K. (2003). #emph[Four-degree-of-freedom parallel robot]], [Zlatanov, D., Bonev, I. A., & Gosselin, C. M. (2002). Constraint singularities of parallel mechanisms. #emph[Proceedings—IEEE International Conference on Robotics and Automation,] #emph[1], 496–502. #link("https://doi.org/10.1109/ROBOT.2002.1013408")[https:\/\/doi.org/10.1109/ROBOT.2002.1013408]])
#biohead()
#authorname[Bruno Belzile]
是加拿大 ÉTS Montréal 的 INIT Robots 实验室博士后研究员。他拥有 Polytechnique Montréal 机械工程学士与博士学位，博士论文聚焦于欠驱动机械夹爪与本体感觉触觉传感。此后他在麦吉尔大学智能机器中心工作，主要研究领域为并联机器人的运动学、动力学与控制。在 ÉTS Montréal，他致力于研制用于行星探测的球形移动机器人，涵盖从概念设计到样机实现的全过程。

#authorname[David St-Onge]
是 École de technologie supérieure 机械工程系副教授、INIT Robots 实验室（initrobots.ca）主任，拥有机械工程博士学位。David 的研究聚焦于人与集群协作，尤其关注操作员的认知负荷与基于运动的交互。他在交互媒体领域（结构、自动化与传感）拥有十余年经验，曾担任车间制作总监与研发工程师。他是聚焦人机交互（REPARTI）与艺术—科学协作（Hexagram）的国家级集群的活跃成员。他参与面向无人机服务（UTILI）以及工业协作机器人部署（CoRoM）的高素质人才国家培训项目。他曾带领团队在 IEEE 机器人与自动化国际会议（ICRA 2019）上呈现首个大规模机器人艺术共生集成展示。

