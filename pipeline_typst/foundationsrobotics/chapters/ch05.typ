#import "../template.typ": *
#ch-title[第 5 章　机器人操作系统（ROS1 与 ROS2）：编程范式与部署]
#chapinfo([David St-Onge#super[1] 和 Damith Herath#super[2]], [（1）加拿大蒙特利尔 ÉTS Montréal 机械工程系 \\ （2）澳大利亚堪培拉大学协作机器人实验室 \\ David St-Onge（通讯作者）电子邮箱：david.st-onge\@etsmtl.ca \\ Damith Herath 电子邮箱：Damith.Herath\@Canberra.edu.au])
#sec[5.1　学习目标]
本章学习目标为能够：

#blist([掌握如何（运行和启动）ROS 节点与功能包；], [理解消息传递结构，包括话题和服务；], [了解 ROS 的一些核心模块，包括 Gazebo 仿真器、ROSbags、MoveIt! 和导航栈。])

#sec[5.2　引言]
我们预计本书的大多数读者都致力于开发新机器人，或改造现有机器人以完成特定任务。正如引言中所述，本书内容涵盖了了解“需要做什么”所需的全部基础，并概述了应对“如何实现”的若干途径。如果你尚不了解，通过本书你很快会明白，机器人设计涉及许多不同学科。部署机器人系统所需的知识量有时会让人感到不堪重负。然而，许多具体问题早已得到解决，包括用于仿真并无缝部署机器人的软件生态系统。主要机器人系统制造商（如 ABB RobotStudio 和 DJI 无人机仿真器）的专有解决方案栈中无疑集成了先进的工具集和库，但每个人都能受益于过去数十年的公开研究来开发自己的机器人吗？这在许多领域都是一个反复出现的问题，因此针对特定领域创建了若干库，例如汇集视觉算法的 OpenCV 和机器学习算法的 TensorFlow。机器人操作系统（Robot Operating System，ROS）是一种开源解决方案，旨在解决机器人感知、控制、规划、仿真和部署方面这一关键的共享需求。不要把它与库混淆，它是一套软件生态系统（“操作系统”这一概念可能有些言过其实），有助于促进新功能和硬件从仿真到实体部署的集成、维护与部署。虽然 ROS 可以用几种常用语言以相同方式运行代码，但要使用它，你需要充分了解其基础设施的底层概念（老实说，还需要大量实践）。ROS 以学习曲线陡峭而闻名，对不熟悉软件工程的开发者更是如此。本章旨在为你提供 ROS 的概览，并打下使用 ROS 的基础，且不针对任何特定版本（仅提供少量代码示例）。由于 ROS 主要运行在 Linux 操作系统上，我们将在本章末尾简要介绍对机器人专家和 ROS 开发者有用的 Linux 基础工具。#strong[产业视角] #strong[Alexandre Vannobel，团队负责人，] #strong[Kortex 应用团队] Kinova inc.

#fig("figures/472420_1_En_5_Figa_HTML.jpg", "", [], w: 48%)

我拥有蒙特利尔理工学院（Polytechnique Montréal）的生物医学工程学士学位。在学习过程中，我对软件开发尤其感兴趣，特别是人工智能、机器人和云计算等较新的技术。我曾有机会在 Kinova 实习一个夏天。不用说，在那四个月里我学到了很多关于机器人的知识，而我在课堂上其实从未真正学过机器人学的基础。这更像是一种“做中学”的体验（现在仍然如此）。学习 ROS、Gazebo 和 MoveIt 的细节与复杂之处确实是个挑战！我还负责将我们的机器人与这个框架对接，其中出现了一些开发和集成问题，因为创造机器人的人与使用机器人的人，其目标和目的有时确实不同。在这些情况下，重要的是要考虑用户想要什么、他们希望如何使用机器人，同时也要考虑功能的实现成本和时间。过去几个月/几年里，我见证了 ROS2 开发的加速，我认为这正是该领域的发展方向。ROS1 是一个集中式框架，旨在将所有机器人学范式和工具“统一”到一个大系统中，但它受制于许多遗留设计选择，使工业界非常不愿使用它，首先是通信层和缺乏实时支持。我认为，ROS2 采用了与 ROS1 相同的范式，但着重解决这些问题，它将拉近工业界与研究界的距离。

#sec[5.3　为什么选择 ROS？]
在深入使用 ROS 之前，你必须了解它的根源，因为这些根源促成了沿途的若干设计决策，乃至在 ROS2 中为工业和去中心化应用重新定义整个生态系统的需要。ROS 是机器人学近期进展的重要组成部分，它的历史与第 1 章中介绍的任何工作同样重要。

这一切始于斯坦福大学的两名博士生：Eric Berger 和 Keenan Wyrobek。早在 2005 年左右的研究初期，他们都需要一个机器人平台来部署和测试他们的科学贡献：一种本质安全的个人机器人设计（Wyrobek et al., 2008）。在寻找最佳机器人平台的过程中，他们最终与多位研究者进行了交流，而每位研究者都在开发自己的硬件和软件。重复劳动的数量令他们震惊。他们后来提出，机器人学家 90% 的工作都涉及重写代码和构建原型，如图 5.1 所示。他们的使命是通过开发一套新的通用软件栈和一种多用途的实体机器人 PR1 来改变这种状况。他们这一想法的筹款和营销不在本文讨论范围内，但只需提到，他们必须努力工作才能获得一些可信度（Wyrobek, 2017）。还在斯坦福大学时，他们制作了第一台 PR1 原型机，以及其模块化软件栈（灵感来自 Nate Koenig 的 Switchyard），并通过一次学生编程竞赛和一次内部演示（一个客厅清洁机器人）验证了它的多用途性。

#fig("figures/472420_1_En_5_Fig1_HTML.svg", "5.1", [由 Jorge Cham 为 Willow Garage 创作的漫画，用以说明机器人研发（R &D）中被浪费的时间。], w: 58%)

Berger 和 Wyrobek 对通用机器人操作系统的设想，与 Scott Hassan（硅谷亿万富翁）雄心勃勃的工作不谋而合。当时，Scott Hassan 正在领导一家专注于自动驾驶汽车的研究实验室 Willow Garage。随着时间推移，ROS（Willow Garage 给 Berger–Wyrobek–Koenig 所启发的软件栈起的新名字）和 PR 成为 Willow Garage 的主要活动，投入达数百万美元。这些可观的资源显然促进了 ROS 的快速发展，尤其是通过资助一支优秀的工程师团队。然而，当时机器人领域已经有若干开源项目，包括 Player/Stage（Gerkey et al., 2003）、卡内基梅隆导航工具包（CARMEN）（Montemerlo et al., 2003）、Microsoft Robotics Studio（Jackson, 2007）、OROCOS（Bruyninckx, 2001）、YARP（Metta et al., 2006），以及较新的轻量级通信与编组系统（LCM）（Huang et al., 2010），还有其他系统（Kramer and Scheutz, 2007）。这些系统提供了允许代码共享与复用的通用接口，但都没有像 ROS 那样强大地延续下来。仅靠资金本身无法确保 ROS 成功，他们还需要一个社区。在硅谷，人们身处一个秘密场所，研究着某样可能永远不见天日、也可能终有一天问世的东西。他们可能永远无法谈论它，也可能可以。能够像我们这里这样，整天、每天只是编写代码并把它发布到世界上，是一种截然不同的体验——Open Robotics 首席执行官 Brian Gerkey（Huet, 2017）

如今，ROS 社区显然是 ROS 独一无二、#footnote[ROS 用户世界地图：#link("http://metrorobots.com/rosmap.html")[http:\/\/metrorobots.com/rosmap.html]。]强大且在机器人领域工作中无法回避的原因。根据 Berker 的证词（Wyrobek，2017），他们通过三种策略建立了这个社区：

#nlist([他们通过让开源机器人领域的其他主要参与者从一开始就参与界定 ROS 应当是什么，获得了这些参与者的支持。这些人成为 ROS 的早期大使。], [他们启动了一项广泛的实习计划，接待来自世界各地的博士生、博士后、教授和产业工程师；这些人都为 ROS 做出贡献，随后又在自己的工作中使用它。Berker 提到，Willow Garage 在某个时期接待的实习生人数一度超过员工，达到数百人。], [他们通过竞争性征集，将首批 11 台仅运行 ROS 的 PR2 原型机赠予世界各地的主要研究实验室。接收方必须承诺为 ROS 代码库做出重要贡献，并证明其所在机构允许他们公开共享研究成果。])

不幸的是，在 Willow Garage 使 ROS 的全球普及度和使用量急剧上升之后，该公司于 2013 年解散。这并不意味着 ROS 和 PR2 的终结：硬件客户服务由 Clearpath Robotics 接管，开源软件开发则由一个新实体——非营利性的开源机器人基金会（Open Source Robotics Foundation）接手。在 OSRF 旗下，他们开发了第一批 ROS 发行版（#emph[Distro]），从 Medusa Hydro（2013）到 Melodic Morenia（2018），但随着商业合同请求增多，基金会不断发展。2017 年，基金会拆分并创建了开源机器人公司（Open Source Robotics Corporation，简称 Open Robotics，#footnote[#link("https://www.osrfoundation.org/welcome-to-open-robotics/")[https:\/\/www.osrfoundation.org/welcome-to-open-robotics/]。]），而基金会仍维护 ROS 代码库。Open Robotics 发布了 ROS1 的最后一个版本 Noetic——首个基于 Python 3 的版本（此前所有版本均使用 Python 2）——以及一个全新的版本 ROS2。

#sec[5.4　什么是 ROS？]
现在你可能会想，ROS 是不是只是一个被美化的库$dots.h$ 它究竟有什么特别之处？最简要的回答有两方面：1. 它提供了代码维护与可扩展性（添加新功能）的机制；2. 它连接起一个庞大的社区。ROS wiki 给出了更完整的回答：#footnote[#link("http://wiki.ros.org/ROS/Introduction")[http:\/\/wiki.ros.org/ROS/Introduction]。] ROS 是一个面向机器人的开源元操作系统（meta-operating system）。它提供了你期望操作系统具备的服务，包括硬件抽象、底层设备控制、常用功能的实现、进程间的消息传递以及软件包管理。它还提供了用于在多台计算机上获取、构建、编写和运行代码的工具与库。我们将坚持采用这两条清单，并只浅尝一些软件工程的核心概念，以便更好地理解它们在 ROS 中如何展开。践行软件工程最佳实践是 ROS 的核心，从模块化架构到完整的代码构建工作流皆是如此。操作系统的概念在这里可能有些牵强，因为 ROS 更接近于中间件：即面向硬件的抽象接口（机器人的 POSIX）。

#fig("figures/472420_1_En_5_Fig2_HTML.svg", "5.2", [如第 18 章作业中详述的 ROS 工作区文件夹结构], w: 48%)

作为 ROS 的用户（而非开发者），我们通常不需要了解构建结构的细节，但为了知道如何正确使用它，掌握基础知识是必需的。ROS 提供一个元构建器，即一套统一的工具，用于为多种计算机环境和架构构建多种语言的代码。在 ROS1 中，这一工作由 catkin 完成（此前由 rosbuild 完成）；而在 ROS2 中则由 ament 接替。归根结底，它们其实非常相似，都只是对 CMake（跨平台 Makefile 系统）的封装。#footnote[#link("https://cmake.org/")[https:\/\/cmake.org/]。] 如果你是 Python 开发者，可能会认为这种结构没有必要，但尽管如此，它仍然有助于提升 ROS 的可移植性和模块化。这里的可移植性是指：只要代码遵循 ROS 构建结构，就能轻松部署到不同环境中。不同环境可以是其他用户的环境、新机器人的环境，也可以是为了与测试环境无缝兼容。我们将在第 5.6.3 节中更详细地讨论 ROS 提供的仿真基础设施。使用 ROS 构建工具有助于将你的代码与 ROS 生态系统的其余部分集成。元构建器会生成节点所需的自定义消息（主题）、服务和动作（在第 5.5.1 节中描述），并使它们可供其他可执行文件使用（与库类似）。它还会向环境中添加若干路径和文件，以便执行代码并快速找到文件（例如配置文件）。元构建器会将你的工作空间组织为 build、devel 和 src 文件夹，如图 5.2 所示。让我们快速看一下这一 ROS 文件夹结构。简单来说，build 文件夹存放元构建器生成的所有最终文件，而 devel 文件夹则记录构建过程中为测试和调试目的生成的文件。devel 文件夹还会包含必不可少的 setup.bash 文件；在加载该文件（\#source devel/setup.bash）时，它会将已构建功能包的位置添加到你的 ROS 环境中。必须加载系统 ROS（\#source /opt/\<ROS Distro\>/setup.bash）和本地工作空间，才能运行任何使用 ROS 命令的可执行文件。这通常是所有 ROS 安装流程的一部分，无论是对官方维护的功能包还是第三方功能包都是如此。src 文件夹是你最终使用最多的文件夹。它包含工作空间中每个功能包的独立文件夹。ROS 中的软件以#emph[功能包]为单位组织。一个功能包可以包含 ROS 节点、独立于 ROS 的库、数据集、配置文件、第三方软件，或其他在逻辑上构成有用模块的内容。这些功能包的目标是以易于使用的方式提供其预期功能，使软件能够方便地复用。每个功能包的文件夹都必须遵循一定结构，如图 5.2 所示，其中包含子文件夹：include、launch、src，以及与 Python 代码（script）和仿真（models、urdf、worlds）的使用相关的可选子文件夹。include 和 src 文件夹属于常见的 C/C++ 代码结构的一部分，前者存放头文件（声明），后者存放内容（定义）。launch 文件夹包含第 5.5.2 节中讨论的 launch 启动文件。src 文件夹包含一个或多个节点。节点是具有专门功能以及特定输入和输出（如适用）的可执行文件。图 5.2 所示的工作空间取自第 18 章（项目章）中的作业。它组合了来自 Intel 的相机第三方功能包（realsense-occupancy）、来自 Kinova 的 Gen3 lite 机械臂功能包（ros\_kortex）、来自 Clearpath 的轮式底盘功能包（dingo、dingo\_robot、jackal、puma\_motor\_driver），以及作业专用的功能包（mobile\_manip、realsense\_simulator、common\_gazebo\_models）。要部署 ROS 工作空间，必须遵循 ROS 安装说明#footnote[#link("https://wiki.ros.org/ROS/Installation")[https:\/\/wiki.ros.org/ROS/Installation]。]，然后要么复制一个第三方节点（克隆 Git 仓库）以便在其基础上开展工作，要么创建自己的全新工作空间#footnote[#link("https://wiki.ros.org/ROS/Tutorials/InstallingandConfiguringROSEnvironment#Create_a_ROS_Workspace")[https:\/\/wiki.ros.org/ROS/Tutorials/InstallingandConfiguringROSEnvironment\#Create\_a\_ROS\_Workspace]。]。无论哪种情况，最终都会在功能包文件夹内编写代码，例如图 5.2 所示的 mobile\_manip\_ws/src/mobile\_manip 中。在功能包内，如果某个节点（以 script 脚本或 src 中的 C/C++ 代码形式实现的可执行文件）是新增的，就需要将它添加到工作空间根目录的 CMakelist.txt 构建配置文件中，以便元构建器能够识别该节点的存在。搭建新的 ROS 环境时，请注意存在一个兼容性矩阵，用于将每个 ROS 发行版与相应的 Linux 发行版匹配#footnote[#link("https://www.ros.org/reps/rep-0003.html#platforms-by-distribution")[https:\/\/www.ros.org/reps/rep-0003.html\#platforms-by-distribution]。]。既然我们已经更好地理解了元构建器如何实现可移植性（应对不同环境）和模块化（功能包与节点），接下来就可以考察模块化如何帮助#strong[连接] ROS 社区。ROS 开发者可以在任意在线平台（如 GitHub）上分享自己的节点，也可以通过将其纳入 ROS 发行版（即被索引）而使其成为官方功能包。已索引的 ROS 功能包必须严格遵循 ROS 结构标准以及编程最佳实践（单元测试、良好注释等）。经过少量训练后，下载、构建并运行世界各地任何贡献者制作的节点都会变得很容易。这有助于壮大一个社区；这个社区如此热情，甚至创办了自己的年度活动，名为#emph[ROSCon]（2021 年虚拟版为#emph[ROSWorld]），吸引数百名开发者和用户参加。ROS 社区发展相当迅速，新的团体不断涌现，例如专注于在 ROS 中开发工业相关能力的 ROS Industrial#footnote[#link("https://rosindustrial.org/")[https:\/\/rosindustrial.org/]。]。社区成员之间可以轻松交流，他们的软件也必须能够相互通信。ROS 模块化的很大一部分来自其通信基础设施。一个可扩展的消息类型库保证数据格式在所有用户节点之间兼容。这些消息即简单的数据结构，随后可以以主题的形式调用，或作为服务的一部分调用，具体将在第 5.5.1 节中说明。

#subsec[5.4.1　ROS1 与 ROS2：ROSCore 与 DDS 对比]
ROS 发行版经常伴随重大更新（功能增强）发布。自 2017 年起，ROS 的核心经过了重新审视，最终于 2020 年推出了首个稳定的 ROS2 发行版 Foxy Fitzroy。ROS1 的最后一个发行版 Noetic 将获得官方支持至 2025 年 5 月，而且很可能活跃更久，但所有 ROS 用户迟早都得迁移到 ROS2。我们已简要提到 ROS2 的新构建机制 ament，后续章节还将讨论一些格式变化（例如 launch 文件），但最主要的区别在于核心——roscore。在 ROS1 中，roscore 是一组节点和程序的集合，是基于 ROS 的系统的先决条件。必须运行 roscore，ROS 节点才能相互通信。启动 roscore（无论是通过 launch 文件自动启动，还是使用 roscore 命令手动启动）都会启动 ROS Core，也就是 ROS1 的“图书管理员”。如图 5.3 所示，ROS Master（即 ROS Core）负责为所有正在运行的节点（从节点）及其通信方式建立索引。换言之，在 ROS1 中，没有 ROS Core，节点就无法感知彼此，更不用说开始相互通信了。然而，当所有节点都已启动并相互感知后，理论上即使终止 ROS Core，也不会有任何节点察觉。

#fig("figures/472420_1_En_5_Fig3_HTML.svg", "5.3", [ROS Core 的角色：连接各节点话题和服务的“图书管理员”], w: 82%)

概言之：在 ROS2 中 roscore 已不复存在，不再有#emph[主节点]和#emph[从节点]。ROS2 的通信基础设施从根本上说是去中心化的，基于点对点策略——数据分发服务（Data Distribution Service，DDS）。ROS1 存在关键的单点故障，而在 ROS2 中，任何节点都不会阻塞其他节点运行。DDS 包括数据包传输协议和分布式的#emph[发现]服务，用于从其他正在运行的节点获取信息。#footnote[更多信息：#link("https://design.ros2.org/articles/ros_on_dds.html")[https:\/\/design.ros2.org/articles/ros\_on\_dds.html]。]这为多机器人系统乃至所谓机器人集群的开发与部署铺平了道路。在进入 ROS 世界之前，你需要先选定版本。如果你希望使用更多现有功能包和更稳定的 API，请选择 ROS1。如果你看重长期稳定性、更好的性能和更新的算法，请选择 ROS2。但不要试图从零开始同时学习两者！如果你仍拿不准该选哪一个，就忽略 ROS1，直接用 ROS2，因为 ROS 1 将在几年后退出历史舞台。

#subsec[5.4.2　ROS Industrial（ROS 工业版）]
本书的讨论将限于 ROS 1 和 ROS 2，但值得一提的是，还存在另一种 ROS 分支，称为 ROS Industrial，简称 ROS-I。#footnote[#link("https://rosindustrial.org/")[https:\/\/rosindustrial.org/]。]顾名思义，ROS-I 是一项协同努力，旨在将 ROS 的优势引入工业级机器人领域。一般而言，PR2 等研究型机器人系统遵循开源理念，而大多数商用机器人系统使用的是封闭的专有软件。这使得利用这些系统开发跨平台项目，或将其现有商用硬件系统改造用于预期生态系统之外，变得极其困难。出于对这一现状的不满，Shaun Edwards 于 2012 年在 Southwest Research Institute 任职期间，与 Yaskawa Motoman Robotics 公司和 Willow Garage 合作创建了最初的 ROS-I 仓库，以促进 ROS 在制造业和自动化领域的应用。此后，许多商用机器人平台已被集成到 ROS-I 中。ROS-I 的核心开发由若干工业联盟独立管理，加入这些联盟需要付费会员资格。如果你最终涉足商用机器人领域，对 ROS 的良好理解应能让你相对轻松地过渡到 ROS-I。

#sec[5.5　核心的关键特性]
以下几节将概述 ROS 包含的主要特性。虽然重点放在 ROS1（项目第 18 章中给出的作业在 Noetic 上运行），但这些概念与 ROS2 是共通的，仅在适用时会讨论一些格式差异。

#subsec[5.5.1　通信协议]
无论采用去中心化（ROS2）还是中心化（ROS1）架构，节点间的通信都以消息为基本结构。#footnote[#link("http://wiki.ros.org/Messages")[http:\/\/wiki.ros.org/Messages]。]图 5.4 展示了 Odometry 消息及其包含的部分消息类型。ROS 安装自带若干消息库，但开发者也可以为自己的节点生成自定义消息。在运行时，可通过话题对外声明这些数据结构的可用性。话题仅仅是名称，即加在来自某一给定节点的特定数据结构（消息）上的标签。一个节点可以向任意数量的话题发布数据，同时也可以订阅任意数量的话题。话题是节点之间、进而也是系统不同部分之间（机器人之间以及与地面监控站之间）交换数据的主要方式之一。为了共享信息，节点需要先声明一个话题，然后向其中发布内容（消息）。前者在节点代码的初始化部分完成，后者则在每次需要共享新数据时执行，通常位于代码主循环中并按固定频率进行。另一方面，需要某话题内容的节点会订阅该话题。订阅者会关联一个回调函数，每收到一条新消息就触发该函数。

#fig("figures/472420_1_En_5_Fig4_HTML.svg", "5.4", [ROS 话题 Odometry 的内容], w: 82%)

ROS 自带一个非常方便的话题调试工具，即终端命令 rostopic（ROS2 中为 ros2 topic）。它可用于显示正在运行的节点提供的所有可用话题：rostopic list（ros2 topic list）；打印给定话题的内容（消息）：rostopic echo odom（ros2 topic echo odom）；以及显示某话题的发布频率：rostopic hz odom（ros2 topic hz odom）。话题是无连接通信（经典的发布者/订阅者系统），即消息发布者并不知道是否有其他节点正在监听。ROS 还提供了一种面向连接协议（同步 RPC 调用），即 #emph[服务]。服务包含客户端和服务器，二者在每次事务中都会确认收到对方的信息。话题和服务使用相同的信息容器（消息类型），但更适合不同的应用场景。例如，话题适合流式传输传感器读数，而服务更适合共享节点配置或改变节点状态。最后，ROS 提供了 #emph[动作] 协议（异步 RPC 调用），它将话题和服务结合起来。一个基本动作包括目标服务、结果服务和反馈话题。其格式非常适合与任务规划器（如 QGroundControl）对接。#footnote[#link("http://qgroundcontrol.com/")[http:\/\/qgroundcontrol.com/]。]

#subsec[5.5.2　启动与运行]
部署 ROS 系统意味着启动若干可执行文件，即节点。最基本的命令是 rosrun\<package name\>\<node name\>（ros2 run\<package name\>\<node name\>），通常为每个节点分别在一个终端中运行。不过，在 ROS1 中，运行任何节点之前都需要先启动 roscore，因此必须事先使用 roscore 命令。采用这种逐个启动节点的方式，会导致需要同时监控大量终端标签页。ROS 提供了另一种同时启动多个节点的方式：启动文件。在 ROS1 中，使用启动文件还会自动启动 roscore。

#fig("figures/472420_1_En_5_Fig5_HTML.svg", "5.5", [启动文件示例：左侧为 ROS1 的 XML 格式，右侧为 ROS2 新增的 Python 格式], w: 82%)

启动文件的格式在 ROS1 与 ROS2 之间有所不同，如图 5.5 所示。ROS1 使用 XML 文件，而 ROS2 鼓励使用 Python 脚本（ROS2 仍支持 XML 格式）。不过，两者都可用于带参数调用节点，并可嵌套其他启动文件。同时调用多个节点很方便，但如果你需要同一个节点的两个实例，例如处理来自两个相机的图像，该怎么办？你始终可以在之后使用 rosrun 命令启动未包含在启动文件中的节点；它们会自动接入同一生态系统。然而，启动文件的一个强大特性是使用 group 标签强制节点进入指定命名空间：这样，同一个节点即可在不同并行命名空间中多次启动，而彼此互不干扰。这对于仿真多机器人系统至关重要。

#subsec[5.5.3　ROS 数据包（ROS Bags）]
现在假设你基于多个传感器的数据开发了一种新的避障算法。你将其部署到机器人上，并带着它进行一次运行测试。无论运行得多么顺利，你都会希望提取性能指标，并在事后评估遇到的问题。这就需要一套日志记录系统，幸运的是，ROS 开箱即用地提供了稳健且通用的日志系统！ROS 数据包格式是一种用于将 ROS 消息存储到文件中的日志格式。采用该格式的文件称为数据包（bag），扩展名为 .bag。数据包由 rosbag（ros2 bag）和 rqt\_bag（ROS2 中尚无对应工具）软件包中的工具进行记录、回放和常规操作。你可以回放现场实验：以真实频率重新发布所有传感器数据（或模拟不同的发布频率），包括丢包或实验中的任何干扰。rosbags 还提供 API，可快速解析、分析或导出数据。例如在 Python 中，代码可能如下所示：

#codeblock("python", "import rosbag\nbag = rosbag.Bag('test.bag')\nfor topic, msg, t in bag.read_messages(topics='odom'):\n    print(\"Odometry is x={}, y={} and z={} at time {} sec\".format(\n        msg.pose.pose.position.x, msg.pose.pose.position.y, msg.pose.pose.position.z,\n        t.toSec()))\nbag.close()")

数据包是调优算法并与同行共享耗时实验数据的关键。

#subsec[5.5.4　变换与可视化]
你能想象一个有用的实体机器人既不运动，也不观察其他物体运动吗？ROS 中任何有用的应用都不可避免地包含某些组件，用于监测某个部件、机器人连杆或工具的位置。ROS 处理相对运动的方式集中体现在 TF（变换）中。TF 可以查询任意相连坐标系之间的几何变换，甚至可以回溯到过去的时间。它允许你提出这样的问题：“10 秒前 A 与 B 之间的变换是什么？”

#fig("figures/472420_1_En_5_Fig6_HTML.png", "5.6", [RViz 中显示的鱼眼相机视频流，以及由基准标记检测得到的参考坐标系], w: 82%)

一个可能的例子是安装在机器人上的相机跟踪场景中的标记，如图 5.6 所示。该示例展示了机器人里程计坐标系（移动基座运动——camera\_odom\_frame）、相机位姿（固定在基座上——camera\_fisheye2\_frame），以及检测到的标签坐标系（ETS\_target）。标签在 camera\_fisheye2\_frame 中被检测到，其位姿被提取并直接变换到 camera\_odom\_frame 中，以便将所有坐标系一起可视化。

只要你拥有某个物体的位置和姿态（六个自由度），就可以在 ROS 中广播其 TF。例如在 Python 中，代码可能如下所示：

#codeblock("python", "import tf2_ros  # 导入 TF 库\nbr = tf2_ros.TransformBroadcaster()  # 创建广播器\nt = geometry_msgs.msg.TransformStamped()  # 创建消息容器\n# 填充消息：\nt.header.stamp = rospy.Time.now()\nt.header.frame_id = \"world\"\nt.child_frame_id = \"myrobotframe\"\nt.transform.translation.x = x\nt.transform.translation.y = y\nt.transform.translation.z = z\nq = tf_conversions.transformations.quaternion_from_euler(psi, phi, theta)\nt.transform.rotation.x = q[0]\nt.transform.rotation.y = q[1]\nt.transform.rotation.z = q[2]\nt.transform.rotation.w = q[3]\nbr.sendTransform(t)  # 广播该变换")

注意上面代码片段中姿态（旋转）的格式：ROS 默认要求使用四元数。tf\_conversions 库提供了将旋转矩阵和欧拉角转换为四元数以及反向转换的工具，关于四元数数学表示的更多信息，请阅读第 6 章。TF 常用于定义机器人各部件之间固定的几何关系。这样，你就可以相当方便地利用安装在机器人某处的相机检测到的物体位姿，向车轮电机发送合适的指令，例如“我的相机看到前方 2 m 处有一扇门，但相机位于距车轮轴线 50 cm 处，因此我们只前进 1.5 m”。

图 5.6、图 5.7 和图 5.8 所示的查看器是 RViz，即 ROS Visualization 的简称。它是一个 3D 查看器，几乎支持所有类型的话题，即 2D 和 3D LiDAR 点云、相机图像流以及动态参考系运动。只需使用 rosrun rviz rviz（或直接使用 rviz）即可启动该查看器。然后，使用图形界面中的 #emph[添加] 按钮，可以选择要监视的话题。虽然 RViz 原本用于监视机器人的话题，但它也可以承载 #emph[交互式标记]，这些标记可以在可视化窗口中移动，并将其更新后的位置广播到 ROS 中。用于控制机械臂的示例如图 5.8 所示。

#sec[5.6　其他实用功能]
ROS 的核心工具集中融入了多项社区贡献，这些贡献也极大地提升了其受欢迎程度。本节介绍我们认为对移动机器人和机械臂最重要的一些工具。所有这些软件包都至少在项目第 18 章的一个作业中用到。

#subsec[5.6.1　ROS 感知与硬件驱动]
在进行硬件集成时适用的逻辑与前面讨论的软件部分相同：你不希望浪费时间重复实现已经完成的、用于与各组件对接的工作。制造商也有同样的考虑：要开发适用于多种不同操作系统和软件解决方案的驱动，以满足潜在客户的需求，成本可能非常高昂。ROS 在这里再次充当标准，将制造商与庞大的社区连接起来。数百家硬件制造商随产品提供 ROS 节点，例如 SICK、Clearpath、Kinova、Velodyne、Bosch 和 Intel。制造商提供的驱动节点通常只负责将底层通信接入 ROS 兼容的话题和服务。在此基础上，ROS perception 元包可帮助完成数据的滤波、同步和可视化。例如，ROS perception 包含用于管理点云的 pcl\_ros。它包含体素网格滤波器（voxel grid filter）和直通滤波器（pass-through filter）等滤波器，还包括对数据进行几何分割，以从点云中提取平面或多边形。作为 ROS 话题发布的点云示例如图 5.7 所示。对于图像（相机）处理，cv\_bridge 和其他几个软件包将开源库 OpenCV 的强大功能引入 ROS 代码，以处理图像。这提供了轮廓检测、图像滤波（模糊等）和直方图生成等经典算法。在此基础上，许多机器学习算法都有 ROS 封装，例如用于目标识别的强大算法 You Only Look Once（YOLO）#footnote[#link("https://github.com/leggedrobotics/darknet_ros")[https:\/\/github.com/leggedrobotics/darknet\_ros]。]。

#fig("figures/472420_1_En_5_Fig7_HTML.png", "5.7", [由 CTU-CRAS-NORLAB 团队制作的 DARPA Subterranean 2021 Spot-1 决赛地图], w: 82%)

最后，ROS 感知还包含一个名为 gmapping 的包，它集成了多种最新的同时定位与建图（SLAM）算法。该包可基于 2D LiDAR、3D LiDAR、立体相机或单目相机，在无需机器人在地图中任何先验位置知识的情况下，输出机器人已探索环境的粗略地图。如今，这些强大的算法对于在无 GPS 环境中部署任何移动机器人都是必不可少的。世界各地研究实验室还提供了若干其他更新的 SLAM 解决方案，可在 GitHub 上获取，但 gmapping 由 OSRF 维护。当环境已知（有可用的 2D 地图）时，可以优先使用自适应蒙特卡洛定位（AMCL）的 ROS 包。该包使用粒子滤波，在根据所提供地图模拟激光扫描时，找出位置的最佳候选。这也是项目第 18 章评估 4 和 5 中采用的策略。

#subsec[5.6.2　ROS 导航与 MoveIt!]
假设感知栈为我们提供了机器人的位置及其环境地图。为完成任何任务，机器人需要在此环境中移动：移动机器人要找到最优轨迹，而机械臂则要计算出最优姿态，使其工具（即夹爪）达到给定位姿。对于移动机器人，室内路径规划的常规方法通常将最优路径视为最短路径，这类路径可通过多种算法求得，如 A\*、Dijkstra 算法（Palacz 等，2019）或快速扩展随机树（RRT）。这些算法以及更多算法可在公开的 ROS 包中开箱即用。

对于机械臂，过去几十年提出了许多多体动力学数值求解器，以及随之出现的路径规划器，这些规划器要么采用基于采样的算法，要么采用基于优化的算法。这些算法及其他若干算法已集成到 Open Motion Planning Library#footnote[#link("https://ompl.kavrakilab.org/")[https:\/\/ompl.kavrakilab.org/]。] 中，而该库本身又集成在 MoveIt! ROS 规划包中。#footnote[#link("https://moveit.ros.org/")[https:\/\/moveit.ros.org/]。]

#fig("figures/472420_1_En_5_Fig8_HTML.png", "5.8", [由 RViz 中的交互式标记和 MoveIt! 规划器控制的 Kinova Gen3 lite 机械臂], w: 82%)

图 5.8 展示了在 RViz 中使用交互式标记运行 MoveIt! 的情形。只需将这些标记拖到期望的目标位置，左侧菜单即可让用户选择不同的规划器及其可配置参数。MoveIt! 还可以考虑场景中的静态对象，在规划解时兼顾避碰。这些对象可手动添加，也可从 Gazebo 模拟器导入。

#subsec[5.6.3　Gazebo 模拟器]
机器人仿真是每位机器人工程师工具箱中的必备工具。设计良好的模拟器能够快速测试算法、设计机器人、执行回归测试，并在逼真的场景中训练人工智能系统。Gazebo 能够准确高效地在复杂室内外环境中仿真机器人。它包含稳健的物理引擎，并提供便捷的编程接口和图形界面。最棒的是，与 ROS 一样，Gazebo 免费、开源，并拥有一个充满活力的社区。

#fig("figures/472420_1_En_5_Fig9_HTML.png", "5.9", [Gazebo 模拟器视图，展示了项目第 18 章作业中的移动机械臂], w: 82%)

Gazebo 仿真器可以加载任意 obj 或 dae 格式的网格模型，并以逼真的动力学模拟机器人的运动和碰撞。与 ROS 类似，Gazebo 采用模块化设计，因此动力学仿真插件以及任意传感器数据插件均可定制。多家厂商提供插件（如 Intel 相机）和模型（如 Kinova 机器人），以便在 Gazebo 中仿真其硬件。图 5.9 展示了 Project 第 18 章中的一个仿真环境，其中包括 Intel 相机、全驱动的 Kinova Gen3 lite 机械臂、差速驱动的 Clearpath Dingo 移动底盘，以及一个由墙壁、家具和可操作的门构成的世界。Gazebo 是 ROS 用户中最受欢迎的仿真器，但它缺乏逼真的渲染效果，而且在仿真大量机器人（集群）时运行负担可能相当重。为解决第一个局限，Gazebo 正逐步被 Ignition 取代。#footnote[#link("https://ignitionrobotics.org/")[https:\/\/ignitionrobotics.org/]。] 不过，从事基于视觉的机器学习研究的开发者会更青睐 Unreal#footnote[#link("https://www.unrealengine.com/")[https:\/\/www.unrealengine.com/]。] 和 Unity#footnote[#link("https://unity.com/")[https:\/\/unity.com/]。] 等更逼真的环境（Unity 有 ROS 插件#footnote[#link("https://resources.unity.com/unitenow/onlinesessions/simulating-robots-with-ros-and-unity/")[https:\/\/resources.unity.com/unitenow/onlinesessions/simulating-robots-with-ros-and-unity/]。]）。针对后一问题，集群机器人研究者会使用专用仿真器，例如 ARGoS#footnote[#link("https://www.argos-sim.info/")[https:\/\/www.argos-sim.info/]]（它也有 ROS 插件#footnote[#link("https://github.com/BOTSlab/argos_bridge/")[https:\/\/github.com/BOTSlab/argos\_bridge/]。]）。

#sec[5.7　机器人学中的 Linux]
前面提到过，ROS 严格来说并不是操作系统，而是一种中间件。不过，许多人仍将其称为 #emph[机器人领域的 Linux]（Wyrobek，2017）。这个名称有一定道理，因为 ROS 确实将 Linux 操作系统扩展到了机器人应用中。在 ROS2 之前，它只能在 Linux 上正常运行。这意味着大多数 ROS 用户必须熟悉 Linux 环境。我们假定你从一台已装好 Linux 的计算机开始（Dell 销售预装 Linux 的认证计算机#footnote[#link("https://www.dell.com/en-us/work/shop/overview/cp/linuxsystems/")[https:\/\/www.dell.com/en-us/work/shop/overview/cp/linuxsystems/]。]），或者你知道如何在 Windows 或 OSX 中启动 Linux 虚拟机（不过，对于硬件实验和计算密集型仿真，不建议使用虚拟机）。

如前所述，在 Linux 系统上安装 ROS 时，请先查阅 ROS-Linux 兼容性矩阵。#footnote[#link("https://www.ros.org/reps/rep-0003.html#platforms-by-distribution")[https:\/\/www.ros.org/reps/rep-0003.html\#platforms-by-distribution]。] 在所有 Linux 发行版中，你都需要输入一些终端命令来完成操作。掌握 Linux 终端的基本命令对嵌入式开发也相当重要，因为最流行的机载计算机（如 Raspberry Pi、NVidia）都运行某个版本的 Linux，并可通过远程终端会话（如 ssh）访问。最基本的终端命令如下：

#blist([cd：切换目录。cd .. 用于返回上一级目录。], [ls：列出文件。ls -la：列出所有文件（包括隐藏文件）及其属性（权限和大小）。], [mv：移动文件。], [cp：复制文件。], [rm：删除文件。], [df：磁盘文件系统（disk usage）。df -h 可以以人类可读格式查看所有磁盘的存储使用情况。], [reset：清除终端屏幕上的所有输出，并撤销对本地环境变量所做的任何更改。])

要编辑和编译 ROS 代码，你需要一个集成开发环境（IDE），它能帮助你找到正确的函数名称和定义，还能编译甚至调试代码。IDE 就像眼镜：你需要试戴，才能找到最适合自己的那一副。适用于 Python（Atom、Eclipse、PyCharm 等）和 C/C++（Visual Code、CLion）的 IDE 有很多。Linux 专家有时更偏爱高度可配置的文本编辑器，如 Sublime、Emacs 和 Vim；这些编辑器都有可用于 ROS 的插件和教程。不过，大多数 ROS 开发者似乎更偏爱 Eclipse，因为它界面友好、支持多种编程语言，并且其 ROS 插件集成无缝。其他较新的选择也正受到关注：Microsoft Visual Code，或其开源 ROS 版本 Roboware，以及基于 Web 的 ROS Development Studio（RDS）。尽管它们各有优缺点，但本质上做的事情相同。如果你在寻找 IDE，我们建议使用 VS Code；如果你只需要代码编辑器，我们推荐 Sublime Text。

#sec[5.8　本章小结]
本章介绍了机器人操作系统 ROS。我们首先通过追溯其起源，讨论了它被提出的动机，然后概述了其核心优势，以及这些优势如何造就其当前的流行。本章同时涵盖了 ROS1 和 ROS2，并简要讨论了二者在集中式与去中心化方面的差异。随后，我们介绍了 ROS 核心与第三方扩展中的关键特性。最后，我们为 Linux 新用户提供了必要提示，因为该操作系统目前仍是 ROS 开发的最佳选择。

#sec[5.9　复习题]
#strong[问题 \#1]

在 ROS1 中，命令 rosrun robot\_manip dingo\_control 的结果是什么？

#nlist([它会启动 dingo\_control 包中的 robot\_manip 节点，但必须事先启动 roscore。], [它会启动 robot\_manip 包中的 dingo\_control 节点，但必须事先启动 roscore。], [它会启动 dingo\_control 包中的 robot\_manip 节点，并在尚未运行 roscore 时启动一个 roscore。], [它会启动 robot\_manip 包中的 dingo\_control 节点，并在尚未运行 roscore 时启动一个 roscore。])

问题 \#2

请将以下 ROS 概念：

#nlist([话题], [服务], [消息])

与其定义配对：

#nlist([A 节点创建的链接，用于向#emph[订阅]该链接的对象发布信息。], [B 用于节点间信息交换的标准化容器。], [C 一种等待被调用节点响应的阻塞式通信。])

问题 \#3

ROS1 是完全去中心化的软件生态系统吗？请解释原因。#strong[问题 \#4] 给出 ROS 工作区中名为 realsense\_occupancy 的包内 C++ 节点源文件（doit.cpp）的相对路径。

#sec[5.10　延伸阅读]
学习 ROS 的最佳方式就是动手实践。ROS wiki#footnote[#link("https://docs.ros.org/")[https:\/\/docs.ros.org/]。] 是深入了解核心软件包的绝佳起点。ROS wiki 还包含若干基础教程，可用 C++ 或 Python 练习话题（topics）、服务（services）、动作（actions）和 launch 文件。如果你想扩展本章内容、获得更多关于 ROS 功能的讲解，Jason M. O’Kane 的开放获取在线图书 #emph[ROS 轻松入门]#footnote[#link("https://www.cse.sc.edu/%257ejokane/agitr")[https:\/\/www.cse.sc.edu/\~jokane/agitr]] 是极佳的资源。对于偏好纸质书的读者，若想深入了解 ROS 的所有组件及详细示例，可参阅 Quigley、Gerkey 和 Smart 合著的 #emph[用 ROS 编程机器人]。遗憾的是，专门针对 ROS2 的优秀书籍仍然匮乏，但在线官方文档始终是很好的资源。#footnote[例如 #link("https://docs.ros.org/en/rolling/")[https:\/\/docs.ros.org/en/rolling/]。]

#oanote[#strong[开放获取] 本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）授权，允许以任何媒介或格式进行任何非商业性使用、共享、分发和复制，只要您适当署名原作者和来源、提供知识共享许可协议的链接，并说明是否修改了许可材料。根据本许可协议，您无权共享由本章或其部分内容改编而成的材料。本章中的图像或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料的署名说明中另有注明。如果某材料不包含在本章的知识共享许可协议范围内，且您的预期使用未获法定条例许可或超出许可使用范围，则需直接向版权持有人取得许可。]
#sec[参考文献]
#reflist([Bruyninckx, H. (2001). Open robot control software: The orocos project. In #emph[Proceedings 2001 ICRA. IEEE International Conference on Robotics and Automation (Cat. No.01CH37164)], vol. 3, pp. 2523–2528, vol. 3. #link("https://doi.org/10.1109/ROBOT.2001.933002")[https:\/\/doi.org/10.1109/ROBOT.2001.933002]], [Gerkey, B. P., Vaughan, R. T., & Howard, A. (2003). The player/stage project: Tools for multi-robot and distributed sensor systems. In #emph[Proceedings of the 11th International Conference on Advanced Robotics], pp. 317–323.], [Huang, A. S., Olson, E., & Moore, D. C. (2010). LCM: lightweight communications and marshalling. In #emph[2010 IEEE/RSJ International Conference on Intelligent Robots and Systems], pp. 4057–4062. #link("https://doi.org/10.1109/IROS.2010.5649358")[https:\/\/doi.org/10.1109/IROS.2010.5649358]], [Huet, E. (2017). #emph[The not-so-secret code that powers robots around the globe]. Bloomberg The Quint.], [Jackson, J. (2007). Microsoft robotics studio: A technical introduction. #emph[IEEE Robotics Automation Magazine,] #emph[14]#h(0em)\(4), 82–87. #link("https://doi.org/10.1109/M-RA.2007.905745")[https:\/\/doi.org/10.1109/M-RA.2007.905745]], [Kramer, J., & Scheutz, M. (2007). Development environments for autonomous mobile robots: A survey. #emph[Autonomous Robots,] #emph[22]#h(0em)\(2), 101–132. #link("https://doi.org/10.1007/s10514-006-9013-8")[https:\/\/doi.org/10.1007/s10514-006-9013-8]], [Metta, G., Fitzpatrick, P., & Natale, L. (2006). Yarp: Yet another robot platform. #emph[International Journal of Advanced Robotic Systems,] #emph[3]#h(0em)\(1), 8.https:\/\/doi.org/10.5772/5761], [Montemerlo, M., Roy, N., & Thrun, S. (2003). Perspectives on standardization in mobile robot programming: The carnegie mellon navigation (carmen) toolkit. In #emph[Proceedings 2003 IEEE/RSJ International Conference on Intelligent Robots and Systems (IROS 2003) (Cat. No.03CH37453)], vol. 3, pp. 2436–2441. #link("https://doi.org/10.1109/IROS.2003.1249235")[https:\/\/doi.org/10.1109/IROS.2003.1249235]], [Palacz, W., Ślusarczyk, G., Strug, B., & Grabska, E. (2019). Indoor robot navigation using graph models based on bim/ifc. In #emph[International Conference on Artificial Intelligence and Soft Computing], Springer, pp 654–665.], [Wyrobek, K. (2017). The origin story of ros, the linux of robotics. In #emph[IEEE Spectrum].], [Wyrobek, K. A., Berger, E. H., Van der Loos, H. M., & Salisbury, J. K. (2008). Towards a personal robotics development platform: Rationale and design of an intrinsically safe personal robot. In #emph[2008 IEEE International Conference on Robotics and Automation], pp. 2165–2170. #link("https://doi.org/10.1109/ROBOT.2008.4543527")[https:\/\/doi.org/10.1109/ROBOT.2008.4543527]])
#biohead()
#authorname[David St-Onge]
David St-Onge（博士，机械工程）是 École de technologie supérieure 机械工程系副教授，并担任 INIT Robots Lab（initrobots.ca）主任。David 的研究聚焦于人—集群机器人协作，尤其关注操作员的认知负荷与基于运动的交互。他在交互媒体领域（结构、自动化与传感）拥有 10 余年经验，曾担任制作工坊总监和研发工程师。他是以人机交互（REPARTI）和艺术—科学合作（Hexagram）为中心的国家级集群的活跃成员。他参与面向无人机服务（UTILI）以及工业协作机器人部署（CoRoM）的高素质人才国家培训项目。他带领团队在 IEEE 国际机器人与自动化会议（ICRA 2019）上展示了首个大规模机器人艺术共生集成项目。

#authorname[Damith Herath]
是堪培拉大学机器人与艺术方向副教授。他是一位多次获奖的企业家和机器人专家，拥有二十多年领导多学科研究团队开展复杂机器人集成、工业及研究项目的丰富经验。他于2011年创立了澳大利亚首家协作机器人初创公司，该公司于2014年被评为澳大利亚最具创新力的年轻科技公司之一。他在2015年和2016年带领的团队连续入围决赛，并在2016年跻身备受瞩目的亚马逊机器人挑战赛某一类别前十名——该竞赛是机器人研究精英之间聚焦产业的竞赛。此外，他还主持过多个机器人与艺术国际研讨会，并担任《机器人与艺术：探索一种意想不到的共生》一书的主编，这是机器人艺术领域首部让顶尖机器人专家与艺术家同台亮相的重要著作。

