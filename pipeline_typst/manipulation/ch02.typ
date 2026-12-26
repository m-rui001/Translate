#import "template.typ": *

= 第 2 章 给你配一台机器人

在本章中，我们要为你的#link("https://en.wikipedia.org/wiki/Mecha")[机甲]配齐装备。我想确保你理解本书所使用的机器人硬件，以及它与当今市面上其他硬件的比较。读完之后，你还应该理解我们如何仿真机器人，以及你可以向机器人接口发送哪些命令。

== 2.1 机器人描述文件

在大多数章节中，我们只会反复使用一两种机器人构型。现代机器人学的一大好处是，我们将在本书中开发的许多工具都相当通用，可以很容易地从一台机器人迁移到另一台机器人。我完全可以想象未来某个版本的讲义里，你真的会在这一章里搭建自己的机器人，并在余下各章中使用你定制的机器人！

能够轻松地仿真/控制各种各样的机器人，部分归功于描述机器人的通用文件格式的普及。遗憾的是，这个领域（目前）还没有收敛到唯一的首选格式，而且每种格式都有自己的怪癖。Drake
目前支持加载#link("http://wiki.ros.org/urdf")[通用机器人描述格式]（URDF）、#link("http://sdformat.org/")[仿真描述格式]（SDF），并对
#link("https://mujoco.readthedocs.io/en/latest/XMLreference.html")[MuJoCo 格式]（MJCF）有有限的支持。Drake
的开发者一直试图向上游改进
SDF，而不是再发明一种新格式；不过我们确实有一种非常简单的 YAML
规范，叫做
#link("https://drake.mit.edu/doxygen_cxx/structdrake_1_1multibody_1_1parsing_1_1_model_directives.html")[Drake 模型指令]，它让我们可以非常快速而轻松地把来自这些不同文件格式的多台机器人/多个物体加载到同一个仿真中；你在#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/intro/intro.ipynb")[第 1 章的 Colab 笔记本]中已经见过一个例子。

== 2.2 机械臂

市面上似乎有非常多的机械臂。那么该怎样挑选呢？成本、可靠性、易用性、负载、运动范围……有许多重要的考量。而且，我们为研究实验室所做的选择，可能与我们作为创业公司所做的选择大不相同。

#example-box(title: "机械臂")[

我准备了一个简单的示例，让你探索当今流行的一些机械臂。如果你喜欢的机械臂还不在列表中，请告诉我！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/inspector.ipynb")[Colab 笔记本]

]

有一个特别的要求，如果我们希望机器人满足它，候选平台就会迅速缩减到少数几个：这个要求就是关节力矩传感与控制。在市面上的力矩控制机器人中，我在本书里最常使用的是
Kuka LBR iiwa 机器人（我会尽量使用小写
“iiwa”，以#link("https://www.kuka.com/en-us/products/robotics-systems/industrial-robots/lbr-iiwa")[与制造商保持一致]，虽然每次看到都觉得有点别扭！）。

#figure(image("figures/3be5a70e96f4e78937304338ac67aa090af3d5e8-2048x1536.jpg", width: 60.0%),
  caption: [
    Kuka LBR iiwa 机器人
  ]
)

即便对于非常先进的应用，关节力矩传感与控制这一特性是否绝对必需，其实也不那么清楚；但作为一个非常关心机器人与世界之间接触交互的研究者，我更愿意拥有这种能力并去探索自己是否需要它，而不是事后去猜想另一种生活可能是什么样。为了更好地理解其中的原因，我们先来理解大多数机器人（位置控制型）与少数接受了额外成本和复杂性、提供力矩传感与控制的机器人之间的区别。

=== 2.2.1 位置控制机器人

#figure(image("figures/position_controlled_manipulators.svg"),
  caption: [
    两种常见的位置控制机械臂。（左）Universal Robots 的 UR10。（右）ABB
    Yumi。
  ]
)

今天大多数机械臂都是“位置控制”的------给定一个期望的关节位置（或关节轨迹），机器人就会以相当高的精度执行它。基本上所有机械臂都可以进行位置控制------如果机器人提供力矩控制接口（具有足够高的带宽），那么我们当然也可以调节位置。在实践中，把一台机器人称为“位置控制”的，是一种委婉的说法，意思是它不提供力矩控制。你知道为什么位置控制而不是力矩控制会成为常态吗？

像上面这些例子中的轻量级机械臂，是用电机驱动的。对于一台质量相当不错的电机（绕组设计用于最小化力矩脉动等），我们期望电机输出的力矩与施加的电流成正比：

$ tau_(m o t o r) = k_t i \, $

其中 $tau_(m o t o r)$ 是电机力矩，$i$ 是施加的电流，$k_t$
是#link("https://en.wikipedia.org/wiki/Motor_constants")[电机力矩常数]。（同样，施加的电压与电机的稳态转速之间也有一个简单的（仿射）关系。）既然我们能控制电流，那为什么不能控制力矩呢？

简短的回答是：为了达到合理的成本与重量，我们通常会选择带大减速比的小型电机，而减速器会带来许多难以建模的动力学效应------包括齿隙、振动和摩擦。于是电流与力矩之间的简单关系就失效了。传统观点认为，对于大减速比（比如
$gt.double 10$），这些未建模项已经显著到不能忽略，力矩不再简单地与电流相关。

=== 2.2.2 位置控制

我们怎样才能克服没有良好传动动力学模型这一困难呢？调节#emph[电机]的电流或转速只需要在传动装置电机侧的传感器。要精确地调节关节，我们通常需要在传动装置输出侧增加更多传感器。重要的是，尽管由传动产生的力矩无法精确知道，但它们也不是任意的------例如，它们绝不会向系统注入能量。最重要的是，我们可以确信：输入电机的电流与关节处的力矩、并最终与关节加速度之间，存在一种#emph[单调递增]的关系。注意，我特意选了“单调”这个词，意思是“非减”，而#emph[不]蕴含“严格递增”，因为例如当关节从静止起步时，静摩擦会抵抗小的力矩，而输出端并没有任何加速度。

最常加在关节上的传感器是位置传感器------通常是编码器或电位计------它们便宜、准确且鲁棒。在实践中，我们认为它们（经过一些信号滤波/调理后）能提供关节位置和关节速度的准确测量------关节加速度也可以通过两次微分得到，但通常被认为噪声更大，不太适合用于紧反馈回路。位置传感器足以精确地跟踪机械臂的期望位置轨迹。对每个关节，如果我们把关节位置记作
$q$，给定期望轨迹
$q^d \( t \)$，那么我可以用#link("https://en.wikipedia.org/wiki/PID_controller")[比例-积分-微分（PID）控制]来跟踪它：

$ tau = k_p \( q^d - q \) + k_d \( dot(q)^d - dot(q) \) + k_i integral \( q^d - q \) d t \, $

其中 $k_p$、$k_d$ 和 $k_i$ 分别是位置、速度和积分增益。PID
控制有丰富的理论，也有大量关于如何选取增益的知识，我在这里不再复述。不过我要指出，当我们仿真位置控制机器人时，往往需要为实体机器人和我们的仿真使用不同的增益。这是由于传动动力学，也是因为硬件中的
PID
控制器通常输出的是电压指令（通过#link("https://en.wikipedia.org/wiki/Pulse-width_modulation")[脉冲宽度调制]），而不是电流指令。传统上，弥合这一建模差距并不是机器人仿真的优先事项------还有足够多其他细节要处理，而且它们主导了“仿真到现实”的差距------但我猜想，随着领域成熟，主流机器人仿真器最终也会捕捉到这一点。

你们中有些人会想：“我可以训练一个神经网络来建模#emph[任何东西]，我不怕难以建模的传动！”我确实认为有理由对这一方法保持乐观；这个方向已经有不少初步演示（例如
[3]）。如果我们能有一个第一性原理模型，只需描述文件中的几个参数就能泛化到新的执行器，那会比这更有用；不过这种方法也可能非常有成效。

#todo-note[想清楚用 PWM 电压指令代替直接电机电流的含义。]

#todo-note[添加一个带 PID 控制增益滑块的、受重力作用的单关节仿真，跟踪正弦轨迹。]

=== 2.2.3 题外话：带传动的连杆动力学

有一件事可能令人惊讶：尽管机械臂的关节动力学高度耦合且依赖状态，PID
增益却常常是为每个关节独立选取的，而且是常值（不做#link("https://en.wikipedia.org/wiki/Gain_scheduling")[增益调度]）。难道你不会以为，一条完全伸展、举着牛奶壶的机械臂所需的电机指令，会和它空载、竖直下垂时所需的电机指令非常不同吗？令人惊讶的是，所需的增益/指令也许并没有想象中差别那么大。

电机在高速时效率最高（通常 \> 100 或 1,000
转/分钟）。即使我们的机器人能做到，我们大概也不希望它们真的动那么快！因此几乎所有电驱机器人都配有相当大的减速器，通常约为
100:1；传动输出转一圈，电机要转 100 圈，输出力矩则是电机力矩的 100
倍。对于一个传给关节 $q$ 的减速比 $n$，有

$ q_(m o t o r) = n q \, quad dot(q)_(m o t o r) = n dot(q) \, quad dot.double(q)_(m o t o r) = n dot.double(q) \, #h(2em) tau_(m o t o r) = 1 / n tau . $

有意思的是，即便对单个关节，这也会对最终的动力学（由 $f = m a$
给出）产生相当深刻的影响。写出关节力矩与关节加速度之间的关系（暂时不考虑电机），我们可以在转动坐标下把
$m a = sum f$ 写成

$ I_(a r m) dot.double(q) = tau_(g r a v i t y) + tau \, $

其中 $I_(a r m)$
是转动惯量。例如，对于一个#link("http://underactuated.mit.edu/pend.html")[简单摆]，我们可能有

$ m l^2 dot.double(q) = - m g l sin q + tau . $

但施加的关节力矩 $tau$
实际上来自电机------如果我们用电机坐标来写这个方程，就得到：

$ I_(a r m) / n dot.double(q)_(m o t o r) = tau_(g r a v i t y) + n tau_(m o t o r) . $

如果两边同除以
$n$，并考虑到电机本身也具有不受减速比影响的惯量（例如来自高速旋转的磁体），那么我们就得到：

$ (I_(m o t o r) + I_(a r m) / n^2) dot.double(q)_(m o t o r) = tau_(g r a v i t y) / n + tau_(m o t o r) . $

有趣的是，尽管电机的质量可能只占机器人总质量的一小部分，对于高减速比机器人，它们却能在关节动力学中扮演重要角色。我们用#emph[折算惯量]（reflected
inertia）这个术语来表示由于传动的缩放效应而在传动另一侧感受到的惯性负载。机械臂在电机端的“折算惯量”被减速比的平方缩小；或者说，电机在机械臂端的“折算惯量”被减速比的平方放大。这有一些有趣的后果------当我们转到多连杆情况时，会看到
$I_(a r m)$
是一个#link("http://underactuated.mit.edu/multibody.html")[依赖状态的函数，它既刻画了被驱动连杆的惯量，也刻画了机械臂中其他关节的惯性耦合]。另一方面，$I_(m o t o r)$
是常数，只影响局部关节。对于大减速比，$I_(m o t o r)$
项会主导其他项，这有两个重要效果：1）它有效地把机械臂方程对角化（惯性耦合项相对较小）；2）动力学在整个工作空间中相对恒定（依赖状态的项相对较小）。这些效果使得为每个关节分别整定在所有构型下都表现良好的常值反馈增益变得相对容易。

#todo-note[WSG 是折算惯量的绝佳例子！]

=== 2.2.4 力矩控制机器人

虽然不那么常见，但确实有一些机器人支持直接控制关节力矩。实现这种能力有几种方式。

我们#emph[确实]可以用只需要很小减速比（例如 $lt.eq$
10:1）、摩擦力矩可以忽略的电机来驱动机器人。过去，这些“直接驱动机器人”[4]
拥有巨大的电机，负载能力有限。更近一些时候，像
#link("https://robots.ieee.org/robots/wam/")[Barrett WAM]
机械臂这样的机器人使用绳传动，把大电机放在基座里以保持机械臂轻巧。就在过去几年里，高力矩外转子和无框电机取得了进展，带来了新一代低成本“准直接驱动”机器人：例如
MIT Cheetah
[5]、#link("http://rll.berkeley.edu/blue/")[Berkeley Blue]
和 #link("https://www.halodi.com/")[Halodi Eve]。

液压执行器提供了另一种无需大传动就能产生大力矩的方案。Sarcos
有一系列#link("https://www.youtube.com/watch?v=VDxWHNtZvyI")[力矩控制机械臂]（以及人形机器人），而
#link("https://www.bostondynamics.com/robots")[Boston Dynamics]
许多最著名的机器人也是基于液压的（尽管现在越来越倾向于电机）。这些机器人通常有一个中央泵，每个执行器有一个（轻量级）阀，可以把流体导向执行器或旁路；执行器两端的压差至少近似与产生的力/力矩有关。

另一种力矩控制方法是保留大减速比电机，但在执行器的关节侧增加直接测量力矩的传感器。这正是我们在本书示例中使用的
Kuka iiwa 机器人所采用的方法；iiwa
的执行器把#link("https://en.wikipedia.org/wiki/Strain_gauge")[应变片]集成在传动装置中。然而，传动的刚度与力/力矩测量精度之间存在权衡
[6]------iiwa 的传动包含一个明确的“柔性齿轮”（Flex
Spline），刚度约为 5000 Nm/rad
[7]。把这一想法推向极致，Gill Pratt
提出了“串联弹性执行器”，在传动中加入刚度更低的弹簧，并提出在传动装置的电机侧和关节侧同时测量关节位置来估计施加的力矩
[8]。例如，Rethink 的
#link("https://en.wikipedia.org/wiki/Baxter_(robot)")[Baxter] 和 Sawyer
机器人就使用了串联弹性执行器；我不认为他们公开过弹簧刚度值，但动机类似的
#link("http://docs.hebi.us/hardware.html")[HEBI 机器人串联弹性执行器更接近 100 Nm/rad]。即便是
iiwa
的执行器，其关节弹性也足够显著，低层控制器为了获得高性能的关节控制，会花很大力气显式地考虑它
[9]。我们会在讲到#link("force.html")[力控制]那一章时讨论这些细节。

=== 2.2.5 硬件的繁荣

我上面提到的低成本力矩控制机械臂，只是一个大规模机械臂繁荣的开端。疫情期间，我看到不少人家里在使用像
#link("https://www.ufactory.cc/xarm-collaborative-robot")[xArm]
这样价格亲民的机器人。随着需求增长，成本还会继续下降。

我想说的是，与足式机器人相比------几十年来，我们都在实验室里用研究生（偶尔还有教授！）在走廊尽头的机加工车间里做出的原型机做研究------如今能买到专业工程化、高质量、高稼动率的硬件，真是一种十足的享受。这也意味着，我们可以在一个实验室里测试算法，而另一个（也许是另一所大学的）实验室在几乎相同的硬件上测试算法；这促成了以前不可能达到的可重复性与知识共享水平。价格正在下降，这意味着会有更多实验室/环境拥有更多相似的机器人；这也是我对该领域未来几年如此乐观的重要原因之一。

现在是研究操作的好时代！

=== 2.2.6 仿真 Kuka iiwa

该仿真我们选定的机械臂了。第一步是获取机器人描述文件（通常是 URDF 或
SDF）。为了方便，我们把包括 iiwa
在内的几台机器人#link("https://github.com/RobotLocomotion/models")[模型]随
Drake
一起#link("https://github.com/RobotLocomotion/models")[提供]。如果你想仿真别的机器人，可以在网上找到描述大多数商用机器人的
URDF 或
SDF。但需要提醒一句：这些模型的质量可能天差地别。我们甚至见到过运动学（连杆长度、几何等）上的离谱错误，而动力学特性（惯量、摩擦等）尤其常常完全不准。有时它们甚至在数学上都不自洽（例如，在
URDF/SDF 中指定的惯性矩阵可能不是任何刚体在物理上能实现的）。如果你让
Drake
加载有这类问题的文件，它会报错；我们宁愿早点提醒你，而不是开始生成乱七八糟的仿真。另一方面，从
#link("http://wiki.ros.org/sw_urdf_exporter")[Solidworks] 之类的 CAD
软件直接导出机器人格式的支持也越来越好。

现在我们必须把这个机器人描述文件导入物理引擎。在 Drake 中，物理引擎叫做
`MultibodyPlant`。“Plant”这个词看起来可能有点奇怪，但它很常见；控制文献用它表示待控制的物理系统，这个词源于化工厂控制。这种与控制理论的联系对我来说非常重要。世界上没有多少物理引擎会像
Drake 那样花大力气让物理引擎与基于控制理论的设计和分析相兼容。

#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1multibody_1_1_multibody_plant.html")[`MultibodyPlant`]
有一个类接口，带有丰富的方法库来处理机器人的运动学与动力学。如果你需要计算机器人的质心位置、运动学雅可比或任何类似的查询，你就会用到这个类接口。`MultibodyPlant`
还实现了在 Drake
的#link("https://medium.com/toyotaresearch/drake-model-based-design-in-the-age-of-robotics-and-machine-learning-59938c985515")[系统框架]中作为
`System` 使用的接口，带有输入和输出端口。为了仿真或分析 `MultibodyPlant`
与感知、规划和控制系统等其它系统的组合，我们会组装#link("https://en.wikibooks.org/wiki/Control_Systems/Block_Diagrams")[框图]。

#sysbox("MultibodyPlant", inputs: ("applied_generalized_force", "applied_spatial_force", "model_instance_name[i]_actuation", "geometry_query"), outputs: ("continuous_state", "body_poses", "body_spatial_velocities", "body_spatial_accelerations", "generalized_acceleration", "reaction_forces", "contact_results", "model_instance_name[i]_continuous_state"))

正如你对一个如此复杂而通用的物理引擎所预期的那样，它有很多输入和输出端口；其中大多数是可选的。我会在下面的示例中说明使用它们的机制。

#example-box(title: "仿真被动的 iiwa")[

值得花几分钟看看这个示例，它不仅有助于你理解物理引擎，也有助于理解在
Drake 中做仿真的一些基本机制。

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/simulation.ipynb")[Colab 笔记本]

]

把物理引擎的结果可视化，最好的办法是使用二维或三维可视化器。为此，我们需要加入管理场景几何的系统；在
Drake 中我们把它称为 `SceneGraph`。一旦有了
`SceneGraph`，就可以往系统里加入许多不同的可视化器和传感器，来真正渲染场景。

#sysbox("SceneGraph", inputs: ("source_pose{0}", "...", "source_pose{N-1}"), outputs: ("lcm_visualization", "query"))

#example-box(title: "可视化场景")[

这个示例看起来有趣多了。现在我们有三维可视化了！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/simulation.ipynb")[Colab 笔记本]

]

你也许会奇怪，为什么 `MultibodyPlant`
不顺便处理场景的几何。嗯，在许多应用中，我们想渲染复杂场景并使用复杂传感器，却想提供自定义的动力学模型，而不是使用默认的物理引擎。自动驾驶就是一个绝佳例子；那种情况下，我们想把车辆和环境的全部几何都放进
`SceneGraph`，但常常又想用非常简单的车辆模型来仿真车辆，完全不必把轮胎力学加进物理引擎里。在我的#link("http://underactuated.mit.edu")[欠驱动机器人学]课程中也有很多这种工作流的例子，那里我们大量使用“简单模型”。

现在我们已经有了 iiwa
的基本仿真，但已经出现了一些微妙之处。必须告诉物理引擎在关节上施加什么力矩。在我们的示例中施加零力矩，于是机器人倒下了。现实里这从不会发生；事实上，物理
iiwa
机器人几乎从不会在关节上感受到零力矩，即便控制器关掉也一样。和许多成熟的工业机械臂一样，iiwa
的每个关节都有机械制动器，只要控制器关闭就会啮合。要仿真控制器关闭时的机器人，就得告诉物理引擎这些制动器产生的力矩。

事实上，即便控制器打开，尽管它是力矩控制机器人，我们也从不能真正向电机发送零力矩。iiwa
的软件接口接受“前馈力矩”指令，但它总是把这些力矩作为附加力矩加到低层控制器上，而低层控制器在补偿重力和电机/传动机构的力学。这常常让人沮丧，不过我们大概并不想真的深入仿真驱动机构的细节。

因此，我们能提供的 iiwa 最简单合理的仿真，必须包含对 Kuka
低层控制器的仿真。我们会使用 iiwa
的“关节阻抗控制”模式，等这些细节对让机器人表现更好变得重要时，再来描述它们。眼下我们可以把它当作既定的，先做出最简单的合理
iiwa 仿真。

#example-box(title: "加入 iiwa 低层控制器")[

这个示例加入了 iiwa
控制器，并把期望的#emph[位置]（不再是期望力矩）设为机器人当前状态。这是对真实机器人更忠实的仿真。很抱歉它又一次很无聊！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/simulation.ipynb")[Colab 笔记本]

]

最后一点：你可能会想，如果我们唯一的目标是仿真那些机器人运动相对缓慢的操作任务，其中质量、惯量和力的影响也许不如机器人（以及物体）在空间中占据的位置重要，那么仿真机器人的#emph[动力学]是不是有点大材小用。我其实会同意的。但要得到一个尊重基本交互规则的#emph[运动学]仿真，却出奇地棘手；例如要判断物体什么时候被拿起来了、什么时候没有（参见
[10]）。目前，在 Drake
中我们主要使用完整的物理引擎来做仿真，但在操作规划与控制中常常使用更简单的模型。

== 2.3 手

你可能已经注意到，iiwa
模型实际上并没有装手；机器人出厂时带有一块安装板，让你可以安装自己选择的“末端执行器”（还有一些扩展接口选项，让你可以连接末端执行器，而不必让线缆沿着机器人外侧垂下来）。所以现在我们又得做另一个决定：该用什么样的手？

#example-box(title: "机器人手")[

我们可以用与机械臂相同的那种接口在 Drake
中探索不同的手模型，不过这里的手模型还没有那么多。如果你喜欢的手不在列表里，请告诉我！

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/inspector.ipynb")[Colab 笔记本]

]

有意思的是，在机器人末端执行器的问题上，操作领域的研究者往往会分成几个不同的阵营。

=== 2.3.1 灵巧手

#figure(image("figures/shadow_dexterous_hand.jpg", width: 42%),
  caption: [
    灵巧手。左：#link("https://www.shadowrobot.com/dexterous-hand-series/")[Shadow 灵巧手]。右：#link("https://wonikrobotics.com/en/")[Allegro 手]。
  ]
)

#figure(image("figures/allegro_hand.png", width: 45.0%),
  caption: [
    Allegro 灵巧手。
  ]
)

当然，我们对人手的迷恋是有道理的，我们梦想造出同样灵巧、同样布满传感器的机器手。但现实是，我们还没做到。有些人选择追逐这个梦想，使用市面上最好的灵巧手，并疲于应对随之而来的复杂性与鲁棒性不足。OpenAI
著名的
#link("https://openai.com/blog/learning-dexterity/")[“学习灵巧性”]项目使用
Shadow
手来玩魔方，而为了支撑耐久性学习实验，他们不得不在手上做的大量工作，绝对是这个故事的一部分。新的制造技术有机会真正颠覆这个领域------像#link("https://www.youtube.com/watch?v=cZuzXdMyJsA")[这个 FLLEX v2 的视频]看起来就很惊艳
[11]------我非常乐观地认为，在不远的将来，我们会拥有更强、更鲁棒的灵巧手。

=== 2.3.2 简单的夹爪

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/oyHWkQcin7I")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [这段使用 Ken Salisbury 课题组的 PR1
进行遥操作的视频，如今已成为用非常简单的手完成惊人有用任务的经典例子。更多视频（包括扫地、拿啤酒、卸洗碗机）请见他们的#link("https://sr.stanford.edu/?page_id=509")[网站]。],)

另一个阵营指出：灵巧手并非必要------我可以给你一只玩具店里的简单夹爪，你照样能在家里完成惊人有用的任务。上面那段
PR1 的视频就是一个很好的例证。

支持简单手的另一个重要论据，是减少复杂性所带来的优雅与清晰。如果清晰地思考简单夹爪能帮助我们更深刻地理解#emph[为什么]需要更灵巧的手（我认为会），那就太好了。在本书的大部分内容里，简单的两指夹爪最符合我们的教学目标。具体来说，我选择了
Schunk WSG
050，过去几年我们在研究中大量使用它。在后面的章节中，当某些末端执行器有助于解释概念时，我们也会探索其他几种。

需要澄清的是：一只手机械结构简单（自由度少）并不意味着它质量低。恰恰相反，Schunk
WSG
是一只质量非常高的夹爪，它在唯一自由度上的力控制与力测量精度甚至超过了
Kuka。在具有许多关节的灵巧手上要实现同样的精度会很难。

=== 2.3.3 软体/欠驱动手

最后，第三个也是最新的阵营在推广巧妙的机械手设计，它们常被称为“欠驱动手”。基本思想是：对于许多任务，手上执行器的数量可能不需要和关节数量一样多。许多欠驱动手使用绳驱动机构来合拢手指，其中一根腱就能让手指的多个关节弯曲。如果设计得当，这些机构可以让手指在不改变执行器指令的情况下#link("https://www.youtube.com/watch?v=C340gbK3sZc")[被动地贴合被抓物体的形状]（参见
[12]）。实现这一概念并不一定需要绳索；用巧妙的刚性机械连杆也能达到性质相似的行为。

#figure(image("figures/RHR_Reflex_s.png"),
  caption: [
    欠驱动手。左：RightHand Robotics 的 Reflex2 是 i-HY 手的后裔
    [12]。右：Robotiq 三指夹爪。
  ]
)

#figure(image("figures/robotiq-3-finger-gripper.jpeg", width: 45.0%),
  caption: [
    Robotiq 三指夹爪。
  ]
)

#figure(image("figures/robotiq_3_finger_mechanism.jpeg", width: 5.83333in),
  caption: [
    一个#link("https://blog.robotiq.com/3-finger-adaptive-gripper-simulation-data")[巧妙的机械连杆]让欠驱动的
    Robotiq 三指夹爪能够顺应被抓物体的形状。
  ]
)

把欠驱动与被动柔顺的思想推向极致，近年来也出现了一些完全柔软的手（至少是手指）。随着出现可以完全柔软的附肢、执行器、传感器甚至动力源，“软体机器人社区”正在迅速改变机器人制造的现有技术水平。这些技术有望提高耐用性、降低成本，并有可能在人周围操作时更加安全。

#figure(image("figures/truby_soft_hand.jpeg"),
  caption: [
    欠驱动手。左：哈佛的#link("https://doi.org/10.1038/d41586-018-02778-5")[3D 打印软体手]（图片来源：Ryan
    Truby）。右：#link("http://www.robotics.tu-berlin.de/menue/research/soft_hands/")[RBO Hand 2]（图片来源：Disney
    Research Zurich）。
  ]
)

#figure(image("figures/rbohand_disney.png", width: 40.0%),
  caption: [
    RBO Hand 2 软体手。
  ]
)

欠驱动手是“机械设计减轻执行器/控制系统负担”的绝佳例子。这些手往往在某类任务（最常见的是“包络抓取”）上表现出色，但通用性没那么强。例如，要用它们来扣我的衬衫会非常困难。不过，它们正变得越来越灵巧；看看下面的视频！

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/Z6ECG3KHibI")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [欠驱动手的演示视频。],)

=== 2.3.4 其他末端执行器

并非所有末端执行器都必须像灵巧手或简化的人手那样工作。如今许多工业应用都使用真空夹爪（也称吸盘夹爪）进行某种形式的拾放操作。吸盘对许多（但并非全部）物体都非常有效。有些物体太软或多孔，吸不起来。有些物体太脆弱或太重，无法从顶部的真空吸盘提起，必须从下方支撑。有些手在掌心带有吸盘以完成初始抓取，但仍用更传统的手指来稳定抓握。

还有无数其他巧妙的夹爪技术。我最喜欢的一个是#link("https://www.creativemachineslab.com/jamming-gripper.html")[阻塞夹爪（jamming gripper）]。这类夹爪由一个装满咖啡渣或其它颗粒介质的气球构成；把气球压到物体周围时，颗粒介质会流动包裹物体，然后对气球抽真空会让颗粒介质“阻塞”，迅速在物体周围硬化，形成稳定的抓握
[13]。

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/bFW7VQpY-Ik")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [阻塞夹爪（jamming gripper）的演示视频。],)

#link("https://www.youtube.com/watch?v=r_HaJfANyT8")[这里]还有一个巧妙设计，在指尖装有可驱动的滚轮，帮助在手中重新定向物体。

最后，反对灵巧手的一个合理理由是：即便是人类，也常常不是直接用手，而是通过工具来完成最有意思的操作。我特别喜欢
Matt
Mason------多年来简单夹爪的主要倡导者之一------在#link("https://youtu.be/LfWiBdOc2FI?t=4025")[一次机器人研讨会的问答环节]中的回答：他认为，在厨房等场合中有用的机器人，很可能会配备可以快速更换的专用工具。在灵巧手的主要工作是更换工具的应用中，我们也许可以直接把#link("https://blog.robotiq.com/bid/72926/Top-Manufacturers-of-Robotic-Tool-Changers")[工具更换器]装在机器人上，再使用与工具更换器兼容的工具，从而绕开复杂性。

=== 2.3.5 如果你还没看过……

有一次我参加一个活动，注册表上问我们：“你最喜欢的机器人（无论是真实的还是虚构的）是什么？”对于热爱机器人的人来说，这是个难题！但我给出的答案是
#link("http://ishikawa-vision.org/fusion/index-e.html")[Ishikawa 课题组]做出的超酷“高速多指手”；这个项目早在
2004
年就开始产出惊人的成果！他们把手“超频”了------在短时间内送入比任何稍长应用都合理的更大电流------并且使用高速相机来达到这些结果。他们还在
2017
年做了个#link("http://ishikawa-vision.org/fusion/RubikManipulation/index-e.html")[玩魔方的演示]。

#figure(align(center)[#block(stroke: 0.5pt + rgb("#b0b0b0"), radius: 2pt, inset: 14pt)[#link("https://www.youtube.com/embed/-KxjVlaLBmk")[▶ 在线交互演示（在浏览器中打开）]]],
  caption: [双手灵巧操作魔方的演示视频。],)

太棒了！

#todo-note[关于移动操作机器人的一节：PR-2、HSR、Fetch、Everyday Robot、TTT。]

== 2.4 传感器

关于传感器，我还没说太多。事实上，等我们讲到使用（深度）相机进行感知、以及思考#link("https://en.wikipedia.org/wiki/Tactile_sensor")[触觉传感]时，传感器将成为我们的主要话题。但我会把这些话题推迟到需要它们的时候。

眼下，我们先关注机器人上的关节传感器。iiwa 和 Schunk WSG
都提供关节反馈------iiwa
驱动给出七个关节各自的“测量位置”“估计速度”和“测量力矩”；记住关节加速度通常被认为噪声太大而不可靠。类似地，Schunk
WSG 输出“测量状态”（位置 +
速度）和“测量力”。我们可以把所有这些作为框图中的端口提供出来。

== 2.5 整合起来

如果你做完了示例，就会发现对我们机器人的恰当仿真不仅是一个物理引擎------它需要把物理、执行器和传感器模型、以及机器人低层控制器组装到一个共同框架中。在实践中，在
Drake 中这意味着我们在组装越来越复杂的框图。

=== 2.5.1 HardwareStation

框图建模范式最棒的一点，是抽象与封装的力量。我们可以组装一个
`Diagram`，其中包含仿真硬件平台及其环境所需的全部组件，我们亲切地把它称为“Hardware
Station”（硬件站）。方法 `MakeHardwareStation` 接受对场景和机器人硬件的
YAML 描述。对于一个描述 iiwa + WSG 以及若干相机的 yaml 文件，得到的
`HardwareStation` 系统长这样：

#sysbox("HardwareStation", inputs: ("iiwa.position", "iiwa.torque", "wsg.position", "wsg.force_limit", "camera 配置"), outputs: ("iiwa.position_commanded", "iiwa.position_measured", "iiwa.velocity_estimated", "iiwa.state_estimated", "iiwa.torque_commanded", "iiwa.torque_measured", "iiwa.torque_external", "wsg.state_measured", "wsg.force_measured", "camera_[NAME].rgb_image", "camera_[NAME].depth_image", "camera_[NAME].label_image", "...", "query_object", "contact_results", "plant_continuous_state", "body_poses"))

上图中用#strong[橙色]标出的输出端口是“作弊端口”------它们在仿真中可用，但在真实机器人上不可能获得（因为它们假定已知真值）。

#example-box(title: "遥操作演示中的硬件站")[

第 1 章中的遥操作笔记本使用了 `MakeHardwareStation`
接口来搭建仿真。现在你对那个子系统内部发生的事情有了更好的感觉！如果你想再看一眼那个示例，这里是链接：

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/intro/intro.ipynb")[Colab 笔记本]

]

#example-box(title: "双臂操作站")[

只需在 YAML 文件中再加几行，就可以用同一个 `MakeHardwareStation`
方法搭建一个双臂工作站：

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/bimanual.ipynb")[Colab 笔记本]

]

如果你还想仿真其他机器人/驱动，你可以直接在本书相关的 manipulation
仓库中局部修改 `station.py`
文件，或者直接问我，我大概很快就能把它们加进去。

=== 2.5.2 HardwareStationInterface

如你在示例中看到的，`HardwareStation` 图本身要作为 `System`
用在更多图中，其中可以包括我们的感知、规划以及更高层控制系统。这个模型还定义了仿真与真实硬件之间的抽象边界。只要在
`MakeHardwareStation` 方法中传入
`hardware=True`，我们就会构造出一个几乎完全相同的系统：`HardwareStationInterface`。

#sysbox("HardwareStationInterface", inputs: ("iiwa.position", "iiwa.feedforward_torque", "wsg.position", "wsg.force_limit"), outputs: ("iiwa.position_commanded", "iiwa.position_measured", "iiwa.velocity_estimated", "iiwa.torque_commanded", "iiwa.torque_measured", "iiwa.torque_external", "wsg.state_measured", "wsg.force_measured", "camera_[NAME].rgb_image", "camera_[NAME].depth_image", "..."))

`HardwareStationInterface` 也是一个图，但它不是由 `MultibodyPlant` 和
`SceneGraph`
这样的仿真组件构成的，而是由执行网络消息传递的系统构成的，用来与和各个硬件驱动对话的小型可执行程序对接。如果你掀开盖子看，会发现我们为此使用
#link("https://lcm-proj.github.io/")[LCM] 而不是 ROS 消息，主要因为 LCM
对我们公开仓库来说是更轻量的依赖（也因为组播 UDP 比 TCP/IP
更适合驱动层接口）。不过许多 Drake 开发者/用户都在
#link("https://github.com/RobotLocomotion/drake-ros")[ROS/ROS2 生态中使用 Drake]。

如果你确实有自己类似的机器人硬件，并想在你的机器上运行硬件接口，我已经开始在#link("station.html")[附录]中整理驱动和物料清单列表。

=== 2.5.3 HardwareStation 独立仿真

使用 `HardwareStation`
工作流，可以很容易地从仿真开发过渡到在真实机器人上运行。支持这一工作流的另一个工具是独立的
`hardware_sim` 可执行程序。这个 Python 脚本通过命令行接收同一个 YAML
文件作为输入，并在单独的进程中启动一个仿真，它的行为就像真实机器人硬件一样……在硬件侧收发消息。这对于测试你的全部逻辑在消息传递层增加了一定延迟和非确定性之后是否仍然有效很有价值；而在开发初期使用
`MakeHardwareStation(..., hardware=False)`
时，我们巧妙地避开了这些延迟和非确定性。

```bash
python3 drake/examples/hardware_sim/hardware_sim.py \
    --scenario_file=station.yaml --scenario_name=Name
```

== 2.6 更多 HardwareStation 示例

我喜欢学生们为这门课做的项目。为了帮助这些项目（也希望帮助你未来的项目），我会在这里再收集几个针对不同硬件配置搭建
`HardwareStation` 的示例。这个列表还会不断增长！

#example-box(title: "配 Allegro 手的 iiwa")[

这是一个简单的示例，仿真安装了 Allegro 手而不是 Schunk WSG 夹爪的
iiwa。（注意 Allegro 手有左手版和右手版两种。）

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/iiwa_with_allegro.ipynb")[Colab 笔记本]

]

== 2.7 习题

#exercise-box(title: "折算惯量的作用")[

在本习题中，你将研究折算惯量对机器人关节空间动力学的影响，以及它如何影响简单的位置控制律。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/exercises/01_reflected_inertia.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 推导带电机和减速器的简单摆的一阶状态空间动力学
  $dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \)$。
+ 在相同的位置控制律下，比较直接驱动的简单摆与带大减速比减速器的简单摆的行为。

]

#exercise-box(title: "操作站的输入与输出端口")[

在本习题中，你将研究操作站在 Drake 系统级框架中是如何抽象的。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/exercises/02_hardware_station_io.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 学习如何探查操作站的输入和输出端口，并求值其中的内容。
+ 通过探查端口的值，弄清不同端口分别对应什么。

]

#exercise-box(title: "Drake 中的直接关节遥操作")[

在本习题中，你将实现一种在 Drake 中控制机器人关节的方法。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/exercises/03_direct_joint_control.ipynb")[Colab：本笔记本]
中完成，并应参考
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/intro/intro.ipynb")[Colab：第 1 章示例笔记本]。你需要完成以下步骤：

+ 把第 1 章示例中的遥操作接口替换为不同的 Drake
  函数，从而可以直接控制机器人的关节。

]

#exercise-box(title: "Drake 中的 PID 控制")[

在本习题中，你将为一个 Drake 中机器人的各关节实现 PID 控制器。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/robot/exercises/04_pid_controller.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 为机器人各关节实现 PD 控制器。
+ 把 PD 控制器扩展为完整的 PID 控制器。

]
