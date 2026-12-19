// 附录 E 其他内容
#import "template.typ": *

#pagebreak(weak: true)

= 附录 E 其他内容

== E.1 如何引用本讲义

感谢您在您的作品中引用本讲义。请使用以下引用格式：

Russ Tedrake. #emph[Underactuated Robotics: Algorithms for Walking, Running, Swimming, Flying, and Manipulation (Course Notes for MIT 6.832).] 下载于 \[日期\]，网址：https:\/\/underactuated.csail.mit.edu/

```language-bibtex
@book{underactuated,
  title        = "Underactuated Robotics",
  subtitle     = "Algorithms for Walking, Running, Swimming, Flying, and Manipulation",
  howpublished = "Course Notes for MIT 6.832",
  author       = "Tedrake, Russ",
  year         = 2023,
  url          = "https://underactuated.csail.mit.edu",
}
```

== E.2 批注工具使用礼仪

我为批注工具设定的首要目标，是围绕本讲义的学术内容开展完全开放的讨论。不过，它还起到了一个额外的作用：这是指出我各类笔误和语法瑕疵的便捷途径。唯一的问题是，如果你高亮了一个笔误，而我在 10 分钟后修正了它，你的高亮标注将永远保留下来。这最终会污染批注内容。

有两种可行的解决方案：

#list(
  [你可以公开发表编辑性评论，但必须承诺在问题得到处理后删除该评论。],
  [你可以#link("https://hypothes.is/groups/Gn2rm56b/editorial")[加入我的“editorial”群组]，并\[使用该群组的作用域\](https:\/\/web.hypothes.is/help/annotating-with-groups/\#how-to-add-annotations-to-a-group）发表你的编辑性评论。]
)

理想情况下，当我把某条评论标记为“已完成”后，如果你能删除该评论，我将不胜感激。

我非常重视这些讨论和勘误。请继续提出，谢谢！

== E.3 一些优秀的期末项目

每学期学生都会利用本课程的工具完成一个期末项目。其中许多都非常出色！以下是一些例子。

#strong[2024 年春季杰出项目奖：]

#list(
  [#link("https://www.youtube.com/watch?v=auw5PpzIPmM")[Acceleration Constrained Quadrotor Trajectory Optimization in Dense Obstacle Fields Using Graphs Of Convex Sets]，作者 Michael Tibbs],
  [#link("https://youtu.be/uyms3oFTO04")[Collision Free Trajectory Optimization for Control of Fixed-Wing UAVs using Graph of Convex Set]，作者 Steve Nomeny],
  [#link("https://www.youtube.com/watch?v=zHFeuTx3Qkw")[Co-training for Visuomotor Policy Learning]，作者 Abhinav Agarwal 和 Adam Wei],
  [#link("https://youtu.be/cigEIIFpSio")[Graph of Convex Sets for Trajectory Optimization on Spot]，作者 Johannes Ihle、Aileen Liao 和 Lukas Molnar],
  [#link("https://youtu.be/X6cA4AsV-bM")[Satellite Attitude Planning using Semidefinite Programming]，作者 Brandon Eickert 和 Shreeyam Kacker],
  [#link("https://www.youtube.com/playlist?list=PLkx8KyIQkMfVhuyUa8b8OLuYyetzWwSc6")[这里有一个播放列表]，收录了本学期所有公开的项目。]
)

#strong[2023 年春季：]

#list(
  [#link("https://www.youtube.com/watch?v=bhBG78Pbh6Y")[Trajectory optimization for swing-up of multi-link cart-pole]，作者 Siro Corsi],
  [#link("https://youtu.be/2Y4UoVqsPXU")[SalmonBot]，作者 Erick Fuentes],
  [#link("https://www.youtube.com/watch?v=c17hjDMm7Gw")[Cooperative Shared-Load Carrying by Quadrotors]，作者 Seiji Shaw 和 Tommy Cohn],
  [#link("https://youtu.be/pCNAZ7wm9W8")[Flying bird robot]，作者 Quang Kieu],
  [#link("https://youtu.be/QE3vfSMTMyw")[QP inverse dynamics for Spot with an arm]，作者 Namir Jawdat],
  [#link("https://youtu.be/kM-OB0Jd_Ws")[基于轨迹优化的转棍技巧]，作者：Shruti Garg],
  [#link("https://youtu.be/K9c7I4-99So")[将 GCS 用作策略]，作者：Savva Morozov]
)

#strong[2022 年春季：]

#list(
  [#link("https://www.youtube.com/watch?v=87dyp3sNOeI")[用轨迹优化打出保龄球全中]，作者：Benjamin Qi],
  [#link("https://www.youtube.com/watch?v=_Hdch7UruTo")[基于约束轨迹优化的量子控制]，作者：Shantanu Jha 和 Shoumik Chowdhury],
  [#link("https://www.youtube.com/watch?v=TLPu6HTDCCs")[通过接触实现简单滑板特技的轨迹优化]，作者：Michael Burgess],
  [#link("https://www.youtube.com/watch?v=ndykssrTcMI")[基于交替优化的接触感知控制器设计]，作者：Richard Li 和 Timur Garipov],
  [#link("https://www.youtube.com/watch?v=MXKcT3EPk8o")[磁驱动卫星的稳定性认证]，作者：Alex Meredith],
  [#link("https://www.youtube.com/watch?v=qzkzxz2VB14")[考虑随机风扰动的四旋翼轨迹优化]，作者：Mason Darveaux],
  [#link("https://www.youtube.com/watch?v=bCuHk3WmGrQ")[基于收缩度量的稳定性分析与 SOS 规划]，作者：Sunbochen Tang],
  [#link("https://www.youtube.com/watch?v=3BG0AfvlN64")[臂跃运动的轨迹优化]，作者：Kaleb Blake 和 John Flynn]
)

#strong[2021 年春季：]

#list(
  [#link("https://www.youtube.com/watch?v=XQK2Y2fSeR8")[基于运动学自行车模型的线性化 MPC]，作者：Mike Schoder。\[#link("https://github.com/mschoder/vehicle_mpc")[代码]\]],
  [#link("https://www.youtube.com/watch?v=Fl9BW9rlv1Q")[利用引力弹弓机动的行星际旅行轨迹优化]],
  [#link("https://www.youtube.com/watch?v=N4t4C9tO7AU")[四旋翼的微分平坦轨迹镇定]，作者：Charles Vorbach],
  [#link("https://www.youtube.com/watch?v=WCtl2_lXttM")[随机环境中四旋翼的轨迹规划]，作者：Susan Ni、Christian Schillinger 和 Max Thomsen]
)

#strong[2020 年春季：]

#list(
  [#link("https://www.youtube.com/watch?v=U9jL_oSgqT4")[利用凸安全区域实现四旋翼的无碰撞混合整数规划]，作者：Bernhard Paus Græsdal],
  [#link("https://www.youtube.com/watch?v=q2j53m65DKU")[通过轨迹优化实现煎饼翻面]，作者：Charles Dawson],
  [#link("https://www.youtube.com/watch?v=vHDRsluVhkE")[动态滑翔]，作者：Lukas Lao Beyer],
  [#link("https://www.youtube.com/watch?v=jarnKJztZEw")[特技人形机器人]，作者：Matt Chignoli 和 AJ Miller],
  [#link("https://www.youtube.com/watch?v=GKs2w78fUEY")[Furuta 摆的轨迹优化]，作者：Samuel Cherna 和 Philip Murzynowski]
)

早在我们开始在 YouTube 上发布课程项目展示之前，课堂上的一些优秀项目就已经发展成了完整的论文发表。以下是几个例子：

#list(
  [#link("https://arxiv.org/abs/1611.08268")[推杆-滑块系统的反馈控制：一个混合与欠驱动接触动力学的故事]],
  [#link("https://openreview.net/forum?id=rklHqRVKvH")[利用结构加速基于价值的规划与强化学习]],
  [著名的 Mini Cheetah 后空翻出自论文 #link("https://ieeexplore.ieee.org/abstract/document/8793865")[Mini Cheetah: A Platform for Pushing the Limits of Dynamic Quadruped Control]，它最初是一个#link("https://news.mit.edu/2021/cheetah-noids-humanoids-benjamin-katz-1214")[欠驱动课程项目]。]
)

== E.4 请给我反馈！

我非常期待你的反馈。批注工具是一种途径，但你也可以直接在 YouTube 讲座视频下评论，甚至可以在托管这些课程笔记的 #link("https://github.com/RussTedrake/underactuated")[github 仓库]中提交 issue。

我还创建了一个#link("https://docs.google.com/forms/d/e/1FAIpQLSesAhROfLRfexrRFebHWLtRpjhqtb8k_iEagWMkvc7xau08iQ/viewform?usp=sf_link")[简单的调查问卷]，用于收集大家的一般性意见和反馈。

