#import "template.typ": *

= 附录 D 搭建你自己的“操作站”

仿真是一个极其强大的工具，而它能被免费提供这一事实使它成为强大的均衡器。就在几年前，还没人相信你能在仿真中开发操作系统的并期待它在现实中工作。而如今，我们持续看到证据表明我们的仿真保真度足够高：如果能在仿真中达到#emph[鲁棒]性能，我们就有理由乐观地认为它可以迁移到现实。

当然，看着你的想法/代码给一台真实物理机器人带来生命是无可替代的。本章的目标是通过提供物料清单、低层驱动和基本设置说明，帮助尽可能地把机器人硬件基础设施商品化，让你能用上自己的操作站。

== D.1 消息传递

Drake 支持多种消息传递子系统（包括
ROS1），大多数情况下我对你该用什么没有强烈意见。本课程我们使用
#link("https://lcm-proj.github.io/")[LCM]，因为 (1) 它作为依赖很轻量（让
ROS 成为 Drake 的强制依赖会非常痛苦/受限）；(2)
对于与机器人之间最低层的通信，我们更喜欢组播 UDP 而不是 TCP/IP。

因此，我们在下面列出/提供的主要驱动基于 LCM。我会尽量在可能时指出 ROS
等价物。如果你已经有既定的 ROS
工作流，但仍想用我们的驱动，也可以使用简单的 lcm2ros/ros2lcm
“桥接”可执行程序（【原书待补】 指向一些代码），例如把 LCM 消息发布到 ROS
话题（用于日志等）。

== D.2 Kuka LBR iiwa + Schunk WSG 夹爪

我们大量使用了 iiwa7 R800 和 iiwa14 R820；Drake 为两种型号都提供
URDF，驱动应对两者都适用。本课程实验使用
iiwa7，因为它稍小一些，而且我们不需要末端执行器负载。

- #link("https://github.com/RobotLocomotion/drake-iiwa-driver")[IIWA LCM 驱动]

我们对 Schunk WSG 50 夹爪作为可靠且精确的两指夹爪方案相当满意。

- #link("https://github.com/RobotLocomotion/drake-schunk-driver")[Schunk LCM 驱动]

注意：我们正在评估 Franka Panda
作为替代平台（并且很可能很快在这里提供其驱动）。

== D.3 Franka Panda

Franka Panda 系列机器人是非常流行的 iiwa 替代品。我们使用一个直接通过
LCM 与它通信的驱动。

- #link("http://github.com/RobotLocomotion/drake-franka-driver")[Franka Panda 驱动]

#link("https://github.com/RobotLocomotion/drake-ros")[直接使用 ROS 驱动]当然也是可以的。

== D.4 Intel Realsense D415 深度相机

由于 D415
相对较好的最小测距，以及多台相机观察同一场景时互不干扰，它一直是首选相机。

- #link("https://github.com/RobotLocomotion/realsense2-lcm-driver")[LCM 驱动]
- #link("https://github.com/ToyotaResearchInstitute/handical")[相机标定工具箱]
