#import "template.typ": *

= 第 8 章 机械臂控制

过去几章中，我们已经开发了一套很好的初步工具箱，用于感知场景中的物体（或物体堆）、规划抓取以及移动机械臂去抓取。后面几章中，我们开始设计能够为机器人生成漂亮光滑关节轨迹的运动规划策略，使机器人快速从一个抓取移动到下一个抓取。随着期望轨迹越来越接近机器人的动力学极限，我们用来在机械臂上执行这些轨迹的控制策略也需要变得更精细一些。

同时请记住，操作远不只是抓取！即便在料箱拾取应用中，我们也已经有一些例子表明仅靠抓取的策略可能不够。设想你透过机器人相机向箱子里看，看到下面这个场景：

#figure(image("figures/09954.png", width: 60.0%),
  caption: [
    料箱中的 Cheez-it 饼干盒。
  ]
)

我们到底怎样才能用两指夹爪拿起那盒“Cheez-it”饼干？（我知道你们中有些人在想：这个场景对吸盘夹爪多容易啊；但单靠吸盘也解决不了我们所有问题。）

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/XqRczI4Fepk?mute=1&rel=0")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [只是好玩，我让女儿用我从厨房翻出来的两指夹爪尝试了类似任务。我们该怎么为这种任务编程呢！],)

#emph[非预抓取操作]（nonprehensile
manipulation）是指“不抓取的操作”，人类经常这样做。想到推一个太大而抓不住的物体（例如办公椅）时，这很容易理解。但如果你仔细观察，会发现人类即便在抓取时也经常使用滑动和环境接触等策略。这些策略只是在非抓取操作中走到了前台。

在我们为预抓取（grasping）和非预抓取操作建立工具箱时，迄今为止讨论中缺失的一件事------因为此前主要是运动学的------就是思考力。除了跟踪运动规划轨迹，本章还将介绍能够推理接触力的控制技术。我希望到最后你会同意，对于我们翻起那个盒子，已经有相当令人满意的方法了！

== 8.1 机械臂控制工具箱

我谈“机械臂控制”时，是在讨论接收（稍微）更高层指令（例如期望关节位置与速度或空间力）并将其转换为电机指令的机器人控制器。在本章中，我们假设可以命令#emph[广义力]；对于转动关节机器人，这就是关节力矩。这些控制器本身不足以完成任何有意义的任务------它们推理的是机器人自身，而不是环境中的物体。但它们通过提供更高层抽象，方便了其余控制系统的编写。

通常我们这里讨论的低层控制器实现在直接运行在机械臂（或其控制柜）上的固件中。就使用该硬件而言，理解它们如何工作以及如何设置参数很重要。在仿真中，我们需要自己实现这些控制器来对机器人建模。

Drake
提供了许多#link("https://drake.mit.edu/doxygen_cxx/group__control__systems.html")[机械臂控制实现]。本章我们将梳理控制机械臂最相关的几个：

#sysbox("PidController", inputs: ("estimated_state", "desired_state"), outputs: ("actuation",))

#sysbox("InverseDynamicsController", inputs: ("estimated_state", "desired_state", "desired_acceleration"), outputs: ("actuation", "generalized_force"))

#sysbox("SpatialForceController", inputs: ("estimated_state", "desired_spatial_force"), outputs: ("actuation",))

#sysbox("JointStiffnessController", inputs: ("estimated_state", "desired_state"), outputs: ("actuation",))

#sysbox("SpatialStiffnessController", inputs: ("estimated_state", "desired_pose", "desired_spatial_velocity", "secondary_task"), outputs: ("actuation",))

到本章结束时，我希望你理解它们之间的区别以及它们各自工作原理的要点。

== 8.2 假设机器人是一个质点

像我们与复杂性斗争时一贯做的那样，我想找一个尽可能简单（但不能更简单）的设置！这是我针对翻盒子例子的提议。首先，我把所有运动限制在一个二维平面内；这让我可以切掉料箱的两侧（方便你看到里面），同时也减少需要考虑的自由度数。具体来说，我们可以通过给盒子加一个
`PlanarJoint`
来避免四元数浮动基座坐标。与其用完整的夹爪，我们先更简单一点，只用一个“点手指”。我把它可视化为一个小球，并把两个控制输入建模为直接作用在质点
$x$、$z$ 坐标上的力。

#figure(image("figures/point_finger_cracker_box.png", width: 60.0%),
  caption: [
    简单模型：点手指、饼干盒和料箱都在二维中。绿色箭头是接触力。
  ]
)

即便在这个简单模型中，以及在本章后续讨论中，我们都要关心两个动力学模型。第一个是用于仿真的完整动力学模型：它包含手指、盒子和料箱，总共有
5 个自由度（盒子的 $x \, z \, theta$ 和手指的
$x \, z$）。第二个是用于设计控制器的机器人模型：它只有手指的两个自由度，并承受未建模的接触力。按设计，第二个模型的方程特别简单：

$ mat(delim: "[", m, 0; 0, m) dot(v) = m mat(delim: "[", dot.double(x); dot.double(z)) = tau_g + mat(delim: "[", u_x; u_z) + f^(F_c) \, $

其中 $m$ 是质量，$tau_g$ 是重力“力矩”（这里就是
$tau_g = \[ 0 \, - m g \]^T$），$u$ 是控制输入向量，$f^(F_c)$
是施加在手指 $F$ 上点 $c$ 处的笛卡尔接触力。

本章会大量使用我们的#link("clutter.html#spatial_force")[空间力记号]。为了明确起见，上面我用
$f^(F_c)$ 表示施加在手指 $F$ 上点 $c$ 的力。如果要表示同一个力施加在盒子
$B$ 上点 $c$，就写成 $f^(B_c)$。自然有
$f^(F_c) = - f^(B_c)$，因为力必须大小相等、方向相反。如果不注意这个记号，下面的符号肯定会变得混乱。

=== 8.2.1 轨迹跟踪

在我们真正接触盒子之前，先确保知道怎样让机器人手指在空中移动。假设你已经做了一些运动规划（也许用优化），得到了一条漂亮的期望轨迹
$q_d \( t \)$，希望手指跟随它。假设 $q_d \( t \)$
二次可微。你应该向机器人发送什么广义力指令来执行这条轨迹？

执行轨迹最早期、最常见的方法之一是比例-积分-微分（PID）控制，我们在讨论#link("robot.html#position-controlled")[位置控制机器人]时已经讲过。#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1systems_1_1controllers_1_1_pid_controller.html")[PidController]
使用指令

$ u \( t \) = K_p \( q_d \( t \) - q \( t \) \) + K_d \( dot(q)_d \( t \) - dot(q) \( t \) \) + K_i integral_0^t \( q_d \( t \) - q \( t \) \) d t \, $

其中 $K_p$、$K_d$、$K_i$
分别是位置、速度和积分增益。通常这些增益是对角矩阵，使每个关节的指令相互独立。注意在操作中，我们往往避免积分项，令
$K_i = 0$。你可以想象，如果机器人顶着墙无法达到
$q \( t \) = = q_d \( t \)$，积分项会“饱和累积”（wind-up），向机器人发送越来越大的指令，直到出现故障。

PD
控制可以非常有效；它几乎不假设机器人动力学的任何知识。但这个假设也是局限：如果我们确实知道一些机器人动力学信息，就能获得更好的跟踪性能。为了说明这一点，写出我们的机器人手指在
PD 控制下 $z$ 位置的闭环动力学：

$ m dot.double(z) = - m g + k_p \( z_d - z \) + k_d \( dot(z)_d - dot(z) \) . $

下面是我们命令正弦轨迹 $z_d \( t \)$、并让手指在 $z$ 和 $dot(z)$
上稍微偏离轨迹时的示例 rollout：

#figure(image("figures/pd.svg", width: 70.0%),
  caption: [
    PD 控制下的轨迹跟踪。
  ]
)

实际轨迹确实跟踪期望轨迹，但会有一些持续误差。即便期望轨迹是常数
$dot(z)_d = 0$，我们也会预期有稳态误差 $tilde(z) = z_d - z$，非正式地令
$dot(z) = dot.double(z) = 0$ 可得：

$ tilde(z) = z_d - z = 1 / k_p m g . $

在这种构型中，PD
控制器的回复力恰好平衡重力引起的扰动力，而没有做任何事把误差进一步驱向零。

从方程看，如果我们把重力项告诉控制器，显然可以做得更好。这通常被称为“重力补偿”。由于很快会清楚的原因，重力补偿
\+ PD 控制器在 Drake 中可以作为
#link("https://github.com/RobotLocomotion/drake/pull/18272")[JointStiffnessController]：

$ u = - tau_g + K_p \( q_d - q \) + K_d \( dot(q)_d - dot(q) \) . $

对于点点手指的 $z$ 轴，这给出闭环动力学
$m dot.double(z) = k_p \( z_d - z \) + k_d \( dot(z)_d - dot(z) \)$。该控制器没有稳态误差，实践中跟踪也更好：

#figure(image("figures/stiffness.svg", width: 70.0%),
  caption: [
    带重力补偿的 PD 控制。
  ]
)

虽然稳态误差消失了，但在跟踪更复杂的期望轨迹时仍能看到误差。然而还有一项我们可获得但尚未交给控制器的相关信息：$dot.double(q)_d \( t \)$。让我们把控制器稍作不同形式改写：

$ u = - tau_g + m [dot.double(q)_d + K_p \( q_d - q \) + K_d \( dot(q)_d - dot(q) \)] . $

这种控制器的一般形式在 Drake 中作为
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1systems_1_1controllers_1_1_inverse_dynamics_controller.html")[InverseDynamicsController]
提供。这里有两处变化：除了把前馈加速度项加入控制器，我们还把 PD
项乘上了质量。合起来，闭环误差动力学化简为

$ dot.double(tilde(z)) + k_d dot(tilde(z)) + k_p tilde(z) = 0 \, $

这也许是你熟悉的简单质量-弹簧-阻尼模型。给定合理的 $k_p$ 和 $k_d$
选择，误差动力学很好地收敛到零，给我们目前最好的跟踪性能：

#figure(image("figures/inverse_dynamics.svg", width: 70.0%),
  caption: [
    逆动力学控制下的轨迹跟踪。
  ]
)

#example-box(title: "质点轨迹跟踪")[

我把生成这些简单图的代码放在笔记本里，方便你自己摆弄：

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/tracking.ipynb")[Colab 笔记本]

]

=== 8.2.2（直接）力控制

当我们开始接触时，事情变得更有意思（在我们的例子里，就是手指开始接触盒子）。这时，控制手指的位置/速度/加速度可能不是唯一目标。我们可能还想控制施加到盒子上的交互力。

在最简单的情况下，我们根本不尝试调节手指位置，而是实现一个低层控制器：接受期望接触力，产生机器人广义力输入，试图让实际接触力匹配期望。

调节接触力需要什么信息？当然需要期望接触力
$f_(d e s i r e d)^(F_c)$。一般来说，我们还需要机器人状态（不过在眼前这个例子里，质点动力学不依赖状态）。但我们还需要：(1)
测量机器人加速度（我们尽量避开的，因为通常噪声大），(2)
假设机器人加速度为零，或者 (3) 提供接触力测量，以便用反馈调节它。

考虑机器人已经接触盒子的情况。也暂时假设加速度（几乎）为零。对于大多数运动相对缓慢的操作任务，这其实不是糟糕的假设。此时运动方程化简为

$ f^(F_c) = - m g - u . $

我们的力控制器实现可以简单到
$u = - m g - f_(d e s i r e d)^(F_c)$。注意实现这个控制器只需要知道#emph[机器人自身]的质量（而不是盒子的）。

当机器人没有接触时会发生什么？这时我们不能合理忽略加速度，施加同样控制会得到
$m dot(v) = - f_(d e s i r e d)^(F_c)$。这并不坏。事实上，这是力控制的一个决定性特征，也是它非常吸引人的原因之一。当你指定期望力却没得到时，结果就是让接触点沿期望力的（相反）方向加速。实践中，这（局部地）倾向于在你未接触时把你带入接触。

#example-box(title: "命令恒定力")[

让我们看看运行完整仿真会发生什么，其中既包括未接触和接触情况，也包括两者之间的过渡（涉及碰撞动力学）。我会让点手指从盒子旁边开始，施加恒定力指令，请求从盒子获得水平接触力。我画出了不同（恒定）接触力指令下手指的
$x$ 轨迹。

#figure(image("figures/constant_force_box.svg", width: 70.0%),
  caption: [
    给定不同恒定期望力指令时手指水平位置随时间的变化。
  ]
)

对于所有严格正的期望力指令，手指都会以恒定速率加速直到撞上盒子（在
$x = 0.089$）。对于较小的
$f_(d e s i r e d)^(F_c)$，盒子几乎不动。对于中等范围，与盒子的碰撞足以让盒子开始运动，但摩擦最终使盒子和手指都停下。对于较大值，手指会一直推着盒子直到它撞到远侧壁。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/point_finger.ipynb")[Colab 笔记本]

]

考虑这种行为的后果。通过命令力，我们可以写一个控制器，在几乎不知道盒子几何信息的情况下与盒子形成良好接触（我们只需要足够的感知，让手指从某个位置直线接近就能到达盒子）。

这也是研究足式机器人的研究者也喜欢力控制的原因之一。在具备力能力的行走机器人上，我们可以在“摆动相”模仿位置控制，让脚大致到达我们希望落下的位置；然后切换到力控制模式，真正把脚放到地面上。这能显著降低对地形准确传感的需求。

#example-box(title: "基于力的翻起策略")[

【原书待补】 更新代码以匹配这个更新后的推导。特别是 $theta_d \( t \)$
应该变得更负。

这是我为一个简单翻起盒子的策略提出的方案。一旦接触，我们就用来自手指的接触力对盒子左下角施加力矩来产生旋转。但我们会给施加的力加约束，使底部角不滑动。

#figure(image("figures/force_flip_up.png", width: 60.0%),
  caption: [
    翻转盒子。#link("data/force_flip_up.html")[点击这里]查看下面示例中我们将编写的控制器动画。不过值得运行代码，那里你也能看到接触力可视化！
  ]
)

这些条件用力来表达非常自然。而且再一次，我们可以在几乎不知道盒子信息的情况下实现这个策略。手指位置会在我们施加接触力时自然演化。我很难想象如何用（高增益）位置控制手指写出同样鲁棒的策略；那可能需要对盒子的几何（以及可能的质量）做多得多的假设。

让我们把上面的文字描述编码成施加在盒子上的力。用 $C$
表示手指与盒子之间的接触坐标系，其法向#emph[指向]盒子表面法向方向；用
$A$ 表示盒子左下角与料箱接触的接触坐标系，其法向竖直向上（世界 $z$
正方向）：

$ zws^B R^C = R_y \( - pi / 2 \) \, #h(2em) zws^W R^A = I \, $

其中 $R_y \( theta \)$ 是绕 $y$ 轴旋转
$theta$。当然我们还有重力，施加在刚体质心（com）：

$ f_(g r a v i t y \, W)^(B_(c o m)) = m g . $

如你所见，我们会大量使用#link("clutter.html#spatial_force")[这里描述的]空间力记号/空间代数。

摩擦锥为我们想施加的力提供（线性不等式）约束：

$ f_(upright("finger") \, C_z)^(B_C) gt.eq 0 \, #h(2em) \| f_(upright("finger") \, C_x)^(B_C) \| lt.eq hat(mu)_C f_(upright("finger") \, C_z)^(B_C) \,\
f_(upright("ground") \, A_z)^(B_A) gt.eq 0 \, #h(2em) \| f_(upright("ground") \, A_x)^(B_A) \| lt.eq hat(mu)_A f_(upright("ground") \, A_z)^(B_A) . $

请确保理解记号。在这些约束内，我们想绕 $A$ 旋转盒子。

为了绕 $A$ 旋转盒子，让我们推理绕 $A$ 施加的总力矩：

$ tau_(t o t a l \, W)^(B_A) = tau_(g r a v i t y \, W)^(B_A) + tau_(g r o u n d \, W)^(B_A) + tau_(f i n g e r \, W)^(B_A) \, $

但我们知道
$tau_(g r o u n d \, W)^(B_A) = 0$，因为力臂为零。我的目标是在控制器里不对盒子的质量和几何做太多假设，所以与其尝试完美调节这个力矩，不如写

$ tau_(t o t a l \, W_y)^(B_A) = tau_(f i n g e r \, W_y)^(B_A) + upright("未知项") . $

面对这些未建模项，一个合理的控制策略是对盒子角度（记为 $theta$，即
$zws^W R^B$ 的 $y$ 分量）使用反馈控制：

$ tau_(f i n g e r_d \, W_y)^(B_A) = upright("PID") \( theta_d \, theta \) \, #h(2em) zws^W R^B \( theta \) = R_y \( theta \) \, $

其中我用 $theta_d$ 简写期望盒子角度，用 $upright("PID")$
简写简单的比例-积分-微分项。注意
$tau_(f i n g e r \, W_y)^(B_A) prop f_(f i n g e r \, C_x)^(B_C)$，其（常数）系数只取决于
$zws^B hat(p)^C$，实际上不依赖 $hat(theta)$。

为了在摩擦锥约束下执行期望 PID 控制，我们可以使用约束最小二乘：

$ min_(f_(f i n g e r \, C)^(B_C) \, thin f_(g r o u n d \, A)^(B_A)) quad & lr(|tau_(f i n g e r \, W_y)^(B_A) - upright("PID") \( theta_d \, hat(theta) \)|)^2 \,\
upright("s.t.") quad & f_(upright("finger") \, C_z)^(B_C) gt.eq 0 \, #h(2em) \| f_(upright("finger") \, C_x)^(B_C) \| lt.eq hat(mu)_C f_(upright("finger") \, C_z)^(B_C) \,\
 & f_(upright("ground") \, A_z)^(B_A) gt.eq 0 \, #h(2em) \| f_(upright("ground") \, A_x)^(B_A) \| lt.eq hat(mu)_A f_(upright("ground") \, A_z)^(B_A) \,\
 & f_(upright("ground") \, A)^(B_A) + hat(f)_(g r a v i t y \, A)^(B_A) + f_(f i n g e r \, A)^(B_A) = 0 . $

注意最后一行在给定 $hat(theta)$
后仍然是线性约束，尽管需要一些空间代数运算。实现这个策略假设：

- 我们有盒子朝向的某种近似
  $hat(theta)$。可以从点云法向估计得到，甚至从跟踪手指路径得到。
- 我们有墙与盒子之间静摩擦系数 $hat(mu)_A$、手指与盒子之间静摩擦系数
  $hat(mu)_C$ 的保守估计，以及手指相对于盒子角点的近似位置和盒子质量
  $hat(m)$。

你应该自己实验并判断这些估计能有多宽松。我想你会发现，它对质量与几何估计的实际误差相当鲁棒。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/point_finger.ipynb")[Colab 笔记本]

【原书待补】 生成随机盒子。

这个例子中我们有多个控制器。第一个是低层力控制器，接收期望接触力并向机器人发送指令试图调节这个力。第二个是更高层控制器，观察盒子朝向并决定向低层控制器请求什么力。

也请理解，这并不是某种唯一或最优的翻盒子策略。我只是想说明，有时候用其他方式难以表达的控制器，用力来表达却很容易！

]

=== 8.2.3 间接力控制

有一种很好的哲学替代方案：不直接指定力求控制接触交互，而是编程让机器人表现得像一个（简单的）机械系统，以期望的方式对接触力作出反应。这种哲学由
Ken Salisbury 在一系列重要论文中引入#emph[刚度控制]
[114]，随后由 Neville Hogan 引入#emph[阻抗控制]
[115, 116, 117]。

这种概念上非常好。设想我们走过去推 iiwa
的末端执行器。只利用机器人本身的参数知识（不需要环境），我们可以写一个控制器，使我们在推末端执行器时，末端执行器（用整个机器人）顶回来，就像你在推一个简单的弹簧-质量-阻尼系统。与其通过一系列位置指令刚性地移动末端执行器来实现操作，我们可以移动一个柔软虚拟弹簧的设定点（也许还有刚度），让这个虚拟弹簧产生我们想要的接触力。

这种方法还有一个好处：即使面对未建模的接触交互，也容易保证机器人不会失稳。如果机器人表现得像一个耗散系统，环境也是一个耗散系统，那么整个系统就会稳定。这类论证可以保证即使非常复杂的系统也稳定，建立在丰富的#emph[无源性理论]或更一般的#emph[端口哈密顿]系统文献之上
[118]。

我们带点手指的简单模型非常适合理解间接力控制的精髓。系统原来的运动方程是

$ m mat(delim: "[", dot.double(x); dot.double(z)) = m g + u + f^(F_c) . $

我们可以写一个简单控制器，让这个系统反而像（被动的）质量-弹簧-阻尼系统：

$ m mat(delim: "[", dot.double(x); dot.double(z)) + b mat(delim: "[", dot(x); dot(z)) + k mat(delim: "[", x - x_d; z - z_d) = f^(F_c) \, $

弹簧静止位置在
$\( x_d \, z_d \)$。实现它的控制器很容易推出；在点手指情况下，它就是我们熟悉的比例-微分（PD）控制器形式，外加一个抵消重力的“前馈”项。

技术上，如果我们只编程刚度和阻尼（如我在这里写的），这种控制器通常被称为“刚度控制”，它是阻抗控制的一个子集。我们也可以改变系统的有效质量；那才是完整意义上的阻抗控制。不过我的印象是，机器人控制专家们的共识是：改变有效质量通常不值得额外传感与带宽要求带来的复杂性。

间接力控制文献中有大量术语和实现细节，在实践中很重要。你的具体实现会取决于例如是否有接触传感器、是否能直接命令力/力矩。性能会随控制器带宽和传感器质量显著变化。参见
[119] 的更全面综述（以及一些有趣的旧视频），或
[120] 的早期视角。

#example-box(title: "带刚度控制的遥操作")[

我之前没有给你直接力控制的遥操作界面；那会很难用！然而通过定位虚拟弹簧的设定点来移动机器人却非常自然。花一分钟试试移动盒子，甚至把它翻起来。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/point_finger.ipynb")[Colab 笔记本]

为了帮助直觉，我把料箱和盒子做得稍微透明，并加了一个（橙色）可视化，表示你用滑块移动的虚拟手指或夹爪。

]

让我们拥抱间接力控制，提出另一种翻起盒子的方法。在料箱中间翻起盒子需要非常明确地推理力，以保持在盒子左下角摩擦锥内。但还有另一种策略，不需要那么精确地控制力。让我们先把盒子推到角落，#emph[然后]再翻起它。

#figure(image("figures/impedance-based-flip-up.jpeg", width: 70.0%),
  caption: [
    通过推到角落并翻起盒子。
  ]
)

为了做到这一点，我想象创建一个虚拟弹簧------你可以把它想成一条拉紧的橡皮筋------把手指连接到墙上靠近盒子左上角上方一点的位置。盒子会像一个绕顶角转动的摆，橡皮筋产生力矩。到某个时刻顶角会滑动，但同一根橡皮筋会让手指从顶角处向下推盒子，完成动作。

想想另一种做法：写一个估计器和控制器来检测滑动的时刻并制定新计划。那不是通往幸福的路。只利用我们对机器人的模型，让机器人表现得像另一个动力系统，我们就能完成所有这些！

#example-box(title: "基于刚度控制的翻起策略")[

这个控制器几乎不能更简单了。我只需命令一条让虚拟手指移动到墙前一点的轨迹。这会把盒子推入接触并建立支撑接触力。然后我把虚拟手指（我们橡皮筋的另一端）沿墙上移一点，剩下的就交给力学了！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/point_finger.ipynb")[Colab 笔记本]

]

到目前为止，我们让手指在 $x$ 和 $z$
方向上表现得像两个独立的质量-弹簧-阻尼系统，甚至用了相同的刚度 $k$
和阻尼 $b$ 参数。更一般地，我们可以写刚度与阻尼矩阵，通常称为 $K_p$ 和
$K_d$：

$ m mat(delim: "[", dot.double(x); dot.double(z)) + K_d mat(delim: "[", dot(x); dot(z)) + K_p mat(delim: "[", x - x_d; z - z_d) = f^(F_c) . $

为了强调这些刚度矩阵的坐标系，让我们写出完全相同的方程，注意对于点手指有
$zws^W p^F = mat(delim: "[", x \, z)^T$，所以：

$ m thin zws^W dot(v)^F + K_d thin zws^W v^F + K_p (zws^W p^F - zws^W p^(F_d)) = f^F . $

有时把刚度（和/或阻尼）矩阵表达在另一个坐标系 $A$ 中更方便：

$ m thin zws^W dot(v)^F + zws^W R^A K_d thin zws^W v_A^F + zws^W R^W K_p (zws^W p_A^F - zws^W p_A^(F_d)) = & \
m thin zws^W dot(v)^F + zws^W R^A K_d zws^A R^W thin zws^W v^F + zws^W R^A K_p zws^A R^W (thin zws^W p^F - zws^W p^(F_d)) = & thin f^F . $

=== 8.2.4 混合位置/力控制

有很多应用，我们希望沿一个方向显式命令力，但沿另一个方向命令位置。一个经典例子是擦拭或抛光表面------你可能关心施加在表面法向的力的大小，但用位置反馈跟踪沿表面切向的轨迹。最简单情况下，设想对我们的点手指在
$z$ 方向控制力、$x$ 方向控制位置：

$ u = - m g + mat(delim: "[", k_p \( x_d - x \) + k_d \( dot(x)_d - dot(x) \); - f_(d e s i r e d \, W_z)^F) . $

如果想把力/位置放在另一个坐标系（例如接触坐标系 $C$）中，可以用

$ u = - m g + zws^W R^C mat(delim: "[", k_p \( p_(C_x)^(F_d) - p_(C_x)^F \) + k_d \( v_(C_x)^(F_d) - v_(C_x)^F \); - f_(d e s i r e d \, C_z)^F) . $

通过命令法向力，你不仅能够控制机器人推压表面的力度，还能对表面法向估计误差获得一定鲁棒性。如果位置控制机器人把墙的法向估计错了，它可能在一个方向上完全离开墙，而在另一个方向上拼命推。有法向方向的指令力，就能让机器人在该方向上的位置变成施加该力所需的任意值，从而跟随墙面。

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/PngdQGEUi7w?mute=1&rel=0")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [混合位置/力控制的一个简单例子：机器人需要压得足够用力，使手指与书之间的接触不滑动，但又足够轻，使书与桌子之间的接触#emph[发生]滑动。这自然地用世界
$z$ 方向的力控制实现。但在 $x \, y$
平面中移动夹爪/书则用位置控制描述更自然。你可以在一个习题中更详细地探索这个例子。],)

#todo-note[自己检查：手指能动盒子吗？（只有摩擦系数更大才行。）]

位置控制还是力控制的选择不必是二元决策。我们可以同时施加位置指令（如刚度/阻抗控制中）和一个“前馈”力指令：

$ u = - m g + K_p \( p^(F_d) - p^F \) + K_d \( v^(F_d) - v^F \) - f_(upright("feedforward"))^F . $

当然这比显式位置或力模式更一般；我们可以通过适当选择 $K_p$、$K_d$ 和
$f_(f e e d f o r w a r d)^F$
在这个接口中实现显式位置或力模式。正如我们将看到的，这与
iiwa（以及许多其他力矩控制机器人）提供的接口非常相似。

== 8.3 一般情形（使用机械臂方程）

使用浮动手指/夹爪是在不涉细节的情况下理解力控制主要概念的好方法。但现在是时候用我们可以发送给机械臂的关节指令真正实现这些策略了。

我们的出发点是理解全驱动机械臂的运动方程具有非常结构化的形式：

$ M \( q \) dot.double(q) + C \( q \, dot(q) \) dot(q) = tau_g \( q \) + u + sum_i J_i^T \( q \) f^(c_i) . $

方程左侧只是“质量乘加速度”的推广，包含质量矩阵 $M$ 和科里奥利项
$C$。右侧是（广义）力之和，$tau_g \( q \)$ 刻画重力，$u$
是电机提供的关节力矩，$f^(c_i)$ 是第 $i$ 个接触的笛卡尔力，其中
$J_i \( q \)$ 是第 $i$
个“接触雅可比”。我们在讲把随机物体落进料箱的多体动力学时简要介绍过它的一个版本，#link("http://underactuated.mit.edu/multibody.html")[这里有更多笔记]。就本章余下部分而言，我们可以假设机器人螺栓固定在桌上，因此没有浮动关节；所以我用
$dot(q)$ 和 $dot.double(q)$ 而不是 $v$ 和 $dot(v)$。

=== 8.3.1 轨迹跟踪

暂时忽略接触项：

$ M \( q \) dot.double(q) + C \( q \, dot(q) \) dot(q) = tau_g \( q \) + u . $

我们在仿真中使用的#emph[正动力学]问题是给定关节力矩 $u$（以及
$q \, dot(q)$）计算加速度
$dot.double(q)$。我们可以在控制中使用的#emph[逆动力学]问题是给定
$dot.double(q)$（以及 $q \, dot(q)$）计算 $u$。作为一个系统，它像这样：

#sysbox("InverseDynamics", inputs: ("estimated_state", "desired_acceleration"), outputs: ("generalized_force",))

该系统实现控制器：

$ u = M \( q \) dot.double(q)_d + C \( q \, dot(q) \) dot(q) - tau_g \( q \) \, $

从而最终动力学为
$M \( q \) dot.double(q) = M \( q \) dot.double(q)_d$。由于我们知道
$M \( q \)$ 可逆，这意味着 $dot.double(q) = dot.double(q)_d$。

把接触力放回去时，实践中我们只有动力学（质量矩阵等）甚至状态 $q$ 和
$dot(q)$
的估计。在确定要发送的加速度指令时需要处理这些误差。例如，如果我们想跟随期望关节轨迹
$q_0 \( t \)$，我们不会只对轨迹求两次导并命令
$dot.double(q)_0 \( t \)$，而是可以命令例如

$ dot.double(q)_d = dot.double(q)_0 \( t \) + K_p \( q_0 \( t \) - q \) + K_d \( dot(q)_0 \( t \) - dot(q) \) . $

也可以加入积分增益项。得到的 `System` 多了一个期望状态输入端口：

#sysbox("InverseDynamicsController", inputs: ("estimated_state", "desired_state", "desired_acceleration"), outputs: ("actuation", "generalized_force"))

这种“逆动力学控制”在文献中还有几个其他名字，例如“计算力矩控制”，甚至“前馈加反馈线性化控制”
[16]。

#details-box(summary: "**自己检查：** 关节刚度控制与逆动力学控制有什么区别？")[

关节刚度控制（取 $tau_(f f) = 0$）的闭环动力学为

$ M \( q \) dot.double(q) + C \( q \, dot(q) \) dot(q) + K_p \( q - q_d \) + K_d \( dot(q) - dot(q)_d \) = tau_(e x t) \, $

其中 $tau_(e x t)$
汇总了（未建模的）接触等力的结果。逆动力学控制器的闭环动力学为

$ dot.double(q) + K_p \( q - q_d \) + K_d \( dot(q) - dot(q)_d \) = M^(- 1) \( q \) tau_(e x t) . $

所以逆动力学控制器以加速度而非力的单位写反馈律；这类似于把内部矩阵塑形成对角矩阵。

不过在硬件中实现这种抵消的能力，会受到我们估计模型参数 $hat(M) \( q \)$
和 $hat(C) \( q \, dot(q) \)$
精度的限制。另一方面，刚度控制器能实现大部分期望性能，但只尝试抵消重力（也许还有摩擦）项；它不塑造惯量。

]

=== 8.3.2 关节刚度控制

在实践中，我们与 iiwa
交互最常见方式是通过它的“关节阻抗控制”模式，[9, 121]
中对它写得很好。就我们的目的而言，可以把它看成关节空间中的刚度控制：

$ u = - tau_g \( q \) + K_p \( q_d - q \) + K_d \( dot(q)_d - dot(q) \) + tau_(f f) \, $

其中 $K_p \, K_d$ 是正对角矩阵，$tau_(f f)$
是“前馈”力矩。实践中该控制器还包含一些关节摩擦补偿
[Albu-Schaffer01]，但为简洁我这里省略了那些摩擦项。控制器也确实会对惯量做一些塑形（使它获得“阻抗控制”而非仅仅“刚度控制”的标签），但只针对转子惯量，而且用户不设置这些有效惯量。从用户角度看，应当把它看作刚度控制。

#details-box(summary: "**自己检查：** 传统 PD 位置控制与关节刚度控制有什么区别？")[

代数上的区别很小。PD 控制通常形如
$u = K_p \( q_d - q \) + K_d \( dot(q)_d - dot(q) \)$，而刚度控制是
$u = - tau_g \( q \) + K_p \( q_d - q \) + K_d \( dot(q)_d - dot(q) \)$。换句话说，刚度控制试图抵消模型中的重力以及任何其他估计项（如摩擦）。按写法，这显然需要估计模型（iiwa
有，但我认为大多数大减速比机械臂没有）和力矩控制。但代数上的这一点小差别在实践中可以产生深远影响。控制器不再依赖误差来在稳态达到关节位置。因此我们可以把增益调得很低，实践中在仍然没有外部力矩时获得良好跟踪的同时，响应柔顺得多。

]

#todo-note[重力补偿是展示你建模/控制机器人有多好的经典演示。放 Kuka 视频。]

#todo-note[C++ 实现。在这里加代码示例。]

=== 8.3.3 笛卡尔刚度与操作空间控制

对我们在点手指例子中所做控制的一个更好类比，是写一个控制器让机器人在世界坐标系中表现得像一个简单动力系统。为此，我们必须在机器人上确定一个坐标系
$E$（代表“end-effector”，末端执行器），希望在这个坐标系上施加简单动力学------理想情况下该坐标系原点就是与环境接触的预期点。按照我们对#link("pick.html#kinematics")[运动学]和#link("pick.html#jacobian")[微分运动学]的处理，定义该坐标系的正运动学为：

$ p^E = f_(k i n) \( q \) \, #h(2em) v^E = dot(p)^E = J \( q \) dot(q) \, #h(2em) a^E = dot.double(p)^E = J \( q \) dot.double(q) + dot(J) \( q \) dot(q) . $

我们之前其实没有写过二阶导数，但它自然由链式法则得到。另外，为简单起见我把它限制在笛卡尔位置；也可以考虑末端执行器的朝向，但需要在定义三维朝向刚度时小心（例如
[123]）。

机械臂控制中的一个大思想是：通过把关节力矩参数化为施加在刚体 $B$ 上点
$E$ 的平移力 $f_u^(B_E)$，我们可以把机器人动力学写在坐标系 $E$
中：$u = J^T \( q \) f_u^(B_E)$。这来自#link("https://ocw.mit.edu/courses/mechanical-engineering/2-12-introduction-to-robotics-fall-2005/lecture-notes/chapter6.pdf")[虚功原理]。把这个关系和机械臂方程代入运动学关系，并假设唯一的外部接触发生在
$E$，我们可以写出动力学：

$ M_E \( q \) dot.double(p)^E + C_E \( q \, dot(q) \) dot(q) = f_g^(B_E) \( q \) + f_u^(B_E) + f_(e x t)^(B_E) \, $

其中

$ M_E \( q \) = \( J M^(- 1) J^T \)^(- 1) \, #h(2em) C_E \( q \, dot(q) \) = M_E (J M^(- 1) C - dot(J)) \, #h(2em) f_g^(B_E) \( q \) = M_E J M^(- 1) tau_g . $

现在如果我们简单地应用类似关节空间所用的控制器，例如

$ f_u^(B_E) = - f_g^(B_E) \( q \) + K_p \( p^(E_d) - p^E \) + K_d \( dot(p)^(E_d) - dot(p)^E \) \, $

就能在#emph[末端执行器处]实现期望的闭环动力学：

$ M_E \( q \) dot.double(p)^E + C_E \( q \, dot(q) \) dot(q) + K_p \( p^E - p^(E_d) \) + K_d \( dot(p)^E - dot(p)^(E_d) \) = f_(e x t)^(B_E) . $

所以如果我在末端执行器处推机器人，整个机器人会以让我感觉像在推一个弹簧-阻尼系统的方式运动。漂亮！

当 $J \( q \)$
可能秩亏时（例如你的自由度多于你试图控制的末端执行器自由度），你还会想加一些项，类似于#link("pick.html#joint_centering")[稳定雅可比的零空间]。由于这里我们用
torque
而不是速度指令，自然的类比是写一个在末端执行器控制零空间中工作的关节居中
PD 控制器：

$ u = J^T f_u^(B_E) + P \[ K_(p \, j o i n t) \( q_0 - q \) - K_(d \, j o i n t) dot(q) \] . $

这里 $P$ 是所谓的“动力学一致零空间投影” [124]。在微分 IK
中，我们在速度控制器的零空间工作；但这里我们必须在加速度的零空间工作。

#todo-note[加上动力学一致零空间投影的推导，或至少方程。]

这种在任务空间编程动力学、并让次级关节空间目标在零空间工作的方法由
[124]
提出，称为#emph[操作空间控制]。它可以推广到丰富的#emph[带优先级]的任务空间与关节空间控制目标组合；优先级是通过把低优先级任务放到主任务的零空间来实现的。像关节居中微分逆运动学一样，它们也可以从最小二乘优化的角度来理解。

=== 8.3.4 iiwa 的一些实现细节

低层阻抗控制器的实现有很多细节，[9, 121]
解释得很好。特别是，作者们花了大量篇幅在执行器坐标而不是关节坐标中实现阻抗律（记住他们两者之间有弹性传动）。我怀疑偏好这种做法有许多微妙原因，但他们详尽地说明可以用这个控制器做出真正的无源性论证。

iiwa
接口提供笛卡尔阻抗控制模式。如果我们想在末端执行器坐标中获得高性能刚度控制，那绝对应该用它！iiwa
控制器运行的带宽（更新速率）比我们通过网络 API
提供的接口高得多，而且有许多他们花大力气做对的实现细节。但实践中我们不用它，因为如果不关闭机器人，就无法在关节阻抗控制和笛卡尔阻抗控制之间切换。叹气。事实上，如果不停止机器人，我们甚至不能改变刚度增益或坐标系
$C$（即“末端执行器位置”）。所以我们留在关节阻抗模式，如果需要就通过
$tau_(f f)$ 命令一些笛卡尔力。（如果你对驱动细节感兴趣，我推荐
#link("https://frankarobotics.github.io/docs/libfranka/docs/overview.html")[Franka 控制接口]文档，它更容易找到和阅读，提供的功能与
iiwa 驱动非常相似。）

你可能也注意到，我们在 `HardwareStation` 中提供给 `IiwaDriver`
的接口接受机器人期望关节位置，而不是期望关节速度。这是因为我们实际上不能向
iiwa
控制器发送期望关节速度。实践中，我相信他们对我们位置指令做数值微分来获得期望速度，这会增加几个控制时间步的延迟（有时出现#link("https://github.com/RobotLocomotion/drake/issues/11955#issuecomment-524467883")[非单调行为]）。我相信不允许我们发送自己的关节速度指令的原因，是为了让他们论文中的无源性论证成立，也许还为了提供更简单/更安全的
API------他们不想让用户发送一串不一致的位置和速度指令（速度实际上不是位置的时间导数）。

#todo-note[总结与 Kuka 人员描述这些细节的邮件交流。]

由于控制器试图抵消重力项，你还可以把夹爪的集中惯量告诉 iiwa
固件。这只需在示教器上设置一次，机器人运动时不能更改；如果你拿起东西（甚至移动手指），这些重力项的变化不会在控制器中补偿。

虽然 Drake 中的 JointStiffnessController 是 iiwa
控制栈的最佳模型，但我们在仿真中常用 InverseDynamicsController
代替。这有一个相当微妙的原因------数值更好。达到同等物理刚度时微分方程的有效刚度更小，可以取更大的积分时间步。在
iiwa 硬件上，我们通常用 \[800., 600, 600, 600, 400, 200, 200\] Nm/rad
作为 JointStiffnessController 的刚度值；但用这些值仿真需要小积分步长。

#todo-note[导纳控制]

#todo-note[自适应控制。Slotine WAM 抛掷。]

#todo-note[估计接触位置。接触粒子滤波。Haddadin 视频、De Luca pHRI。]

== 8.4 整合起来

#todo-note[用笛卡尔刚度控制翻起盒子。]

== 8.5 轴孔装配

机械臂力控制的一个经典问题（受机器人装配启发）是在严格运动学公差下把两个零件配合在一起。也许最干净、最著名的版本是把（圆形）轴插入（圆形）孔。如果你的#link("https://en.wikipedia.org/wiki/Square_peg_in_a_round_hole")[轴是方的而孔是圆的]，我也没办法。有趣的是，这个主题在
1970 年代末和 1980 年代初的许多文献都出自 MIT 和 Draper 实验室。

#figure(image("figures/peg-in-hole.png", width: 35.0%),
  caption: [
    （左）运动学公差为 $c$
    的轴孔插入问题。（中）对接触力的期望响应。（右）对接触力矩的期望响应。图转载自
    [125]（移除了一些符号）。
  ]
)

#figure(image("figures/peg-in-hole-force.png", width: 18.0%),
  caption: [
    对接触力的期望响应。
  ]
)

#figure(image("figures/peg-in-hole-moment.png", width: 16.0%),
  caption: [
    对接触力矩的期望响应。
  ]
)

对于许多轴插入任务，给零件和/或孔顶部加一个小#link("https://en.wikipedia.org/wiki/Chamfer_(geometry)")[倒角]是可以接受的。这允许用水平方向的简单柔顺来吸收水平对齐的小误差。朝向错位更有意思。小错位会使物体“卡住”（jammed），此时摩擦力变大且含糊不清（在库仑模型下）；我们真的很想避免这个。同样，我们可以通过允许接触处有转动柔顺来避免卡住。我想你能看出为什么这是力控制的绝佳例子！

关键洞见是：我们想要的转动刚度应该导致绕零件/接触点旋转，而不是绕夹爪旋转。我们可以用刚度控制来编程；但对于非常紧的公差，传感和带宽要求会成为真正的限制。力控制中最酷的结果之一是意识到可以用巧妙的物理机构完全机械地产生“远端柔顺中心”（RCC），具有无限带宽且不需要传感
[125]！

#figure(image("figures/passive_remote_center_compliance.png", width: 40.0%),
  caption: [
    被动远端柔顺中心装置。（左）来自 [125]
    的概念示意。（右）机械实现示意；图片致谢
    #link("https://en.wikipedia.org/wiki/Remote_Center_Compliance")[Arne Nordmann, 2008]。示例产品见#link("https://www.ati-ia.com/products/compliance/Compensator_main.aspx")[这里]，较旧的精彩视频见#link("https://www.youtube.com/watch?v=qFTUFHGGZIg")[这里]。
  ]
)

#figure(image("figures/Remote_Center_of_Compliance.svg", width: 50.0%),
  caption: [
    远端柔顺中心的机械实现示意。
  ]
)

#todo-note[在仿真中实现一个 RCC 轴孔（使用刚度控制）。]

有趣的是，轴孔问题不仅启发了力学与控制中极其重要且有影响力的思想，还启发了运动规划
[126]。这些一般思想非常相关，适用于大量柔顺接触是合理策略的任务，例如开门、使用工具等。

== 8.6 习题

#exercise-box(title: "力与位置控制")[

假设给定一个质点系统，动力学如下：

$ m dot.double(x) = u + f^(F_c) $

其中 $x$ 是位置，$u$ 是施加在质点上的输入力，$f^(F_c)$ 是环境施加在点
$F$ 上点 $c$ 处的接触力。为了同时控制机器人的位置与力，提出如下控制器：

$ u = underbrace(k_p \( x_d - x \) - k_d dot(x), upright("位置控制的反馈力")) - underbrace(f_(d e s i r e d)^(F_c), upright("前馈力")) $

定义该系统的误差为：

$ e = \( x - x_d \)^2 + \( f^(F_c) - f_(d e s i r e d)^(F_c) \)^2 $

+ 考虑系统处于自由空间（即
  $f^(F_c) = 0$），我们想施加非零期望力（$f_(d e s i r e d)^(F_c) eq.not 0$）并把位置驱动到零（$x_d = 0$）。证明这是不可能的，即无法同时实现期望力和期望位置的零误差。你可以通过把稳态误差（即令
  $dot(x) = 0 \, dot.double(x) = 0$）写成系统动力学、控制器、期望位置和期望力的函数来证明。
+ 现在考虑系统与位于 $x_d = 0$
  的墙发生刚体接触，并命令非零期望力（$f_(d e s i r e d)^(F_c) > 0$）。考虑这种情况下的稳态误差，证明系统可以实现零误差。

]

#exercise-box(title: "翻起盒子")[

考虑上面例子中盒子翻起任务的初始阶段，此时
$theta approx 0$。令 $B$ 为盒子，$A$ 为盒子的支点，$C$ 为手指与盒子 $B$
的接触点。假设力仍可近似为轴对齐，但地面接触只施加在支点 $A$。

#figure(image("figures/pivot.png", width: 70.0%),
  caption: [
    翻起盒子受力示意。
  ]
)

+ 如果我们推得不够用力（即 $f_(f i n g e r \, z)^C$
  太小），就无法产生足够摩擦（$f_(f i n g e r \, x)^C$）来抵消重力。通过求绕支点
  $A$ 的力矩 $tau_(upright("total") \, y)^A$，推导所需法向力
  $f_(f i n g e r \, z)^C$ 的下界，表示为 $m \, g$ 和 $mu^C$
  的函数。可以假设盒子是正方形，且重力的力臂是 $C$ 处力臂的一半。
+ 如果我们推得太用力（即 $f_(f i n g e r \, z)^C$
  太大），支点会向左滑动。首先，水平方向平衡力推导
  $f_(f i n g e r \, z)^C$ 的上界。然后，沿 $y$ 轴平衡力得到含有
  $f_(f i n g e r \, z)^C$
  的方程。最后，把水平与竖直方向力平衡得到的关系，与 (a)
  部分的力矩下界结合起来，完成所需法向力 $f_(f i n g e r \, z)^C$
  上界的推导，表示为 $m \, g$ 和 $mu^A$ 的函数。（假设
  $mu^A < 1$，并且我们已经实现正的 $tau_(upright("total") \, y)^A$。）
+ 结合前面问题的上下界，推导该运动可能成立必须满足的 $mu^A \, mu^C$
  关系。如果 $mu^A approx 0.25$（木头-金属），$mu^C$
  至少要多高才可行？如果 $mu^A = 1$（混凝土-橡胶）呢？

]

#exercise-box(title: "混合力-位置控制")[

在本习题中，你将分析并实现一个混合力-位置控制器来拖动一本书，就像课堂#link("https://www.youtube.com/watch?v=PngdQGEUi7w&ab_channel=JiajiZhou")[这段视频]中看到的。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/exercises/hybrid_force_position.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 分析该运动可行的条件；
+ 实现一个控制律来实现该运动。

]

#exercise-box(title: "轴孔控制")[

在本习题中，你将体验机器人操作中的轴孔任务。具体来说，你将通过实现两个不同的刚度控制器来获得间接力控制的经验。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/force/exercises/04_peg_in_hole.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 为浮动轴实现刚度控制（构型空间与任务空间相同）；
+ 为完整的平面 iiwa 实现操作空间刚度控制器。

]
