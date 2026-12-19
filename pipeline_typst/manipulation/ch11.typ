#import "template.typ": *

= 第 11 章 强化学习

如今，围绕强化学习（RL）有很多兴奋，也有大量文献。人们对强化学习算法范围的界定也显著拓宽了。经典（且已更新）且仍然最好的
RL 入门书是 Sutton 和 Barto 的书
[156]。如果想看更理论的视角，可以试
[157, 158]。还有一些很棒的在线课程：#link("http://web.stanford.edu/class/cs234/")[Stanford CS234]、#link("https://rail.eecs.berkeley.edu/deeprlcourse/")[Berkeley CS285]、#link("https://deepmind.com/learning-resources/-introduction-reinforcement-learning-david-silver")[DeepMind x UCL]。

本章的目标是提供足够的基础让大家都站在同一页上，但主要聚焦于与操作特别相关的
RL 思想（和例子）。操作是 RL
的绝佳试验场，因为需要丰富的感知、要在多样环境中工作、还可能有丰富接触力学。许多核心应用研究成果都是由操作例子驱动并在其上展示的！

== 11.1 RL 软件

现在网上有大量 RL
工具箱，质量和复杂程度差异很大。但有一个标准显然已经胜出，成为人们封装仿真器以连接各种
RL
算法时的默认接口：#link("https://gymnasium.farama.org/")[Gymnasium]（常仍简称为“Gym”）。

值得花一分钟体会 Gymnasium
的#link("https://gymnasium.farama.org/api/env/")[环境]（`gymnasium.Env`）接口与
Drake System 接口之间的区别；我觉得这很能说明问题。我在 Drake
中的目标是给你一个丰富而漂亮的接口来表达和优化动力系统，暴露并利用控制方程中所有可能的结构。Gym
的目标是暴露绝对最少的细节，以便能轻松把每一种可能的系统包在同一个公共接口下（无论它是机器人、Atari
游戏，甚至是一个#link("https://github.com/facebookresearch/CompilerGym")[编译器]）。几乎按定义，你可以把任何
Drake 系统包装成 Gym 环境。

#example-box(title: "把 Drake 仿真用作 Gym 环境")[

Gym
环境是包在仿真器外面的极其简单的包装，提供#link("https://github.com/openai/gym/blob/6a04d49722724677610e36c1f92908e72f51da0c/gym/core.py#L35")[非常基础的接口]，最主要的是
`reset()`、`step()`、`render()`。`step()`
方法返回当前观测和单步奖励（以及一些附加终止条件）。

你可以使用以下代码把任何 Drake 仿真包装进 OpenAI gym 环境：

```python
from pydrake.gym import DrakeGymEnv
```

#link("https://drake.mit.edu/pydrake/pydrake.gym.html?highlight=drakegym#pydrake.gym.DrakeGymEnv")[`DrakeGymEnv` 构造函数]接受一个
`Simulator`，以及要与动作关联的输入端口、要与观测关联的输出端口等。对于奖励，你可以把它实现为
`Simulator` 的 `Context` 的简单函数，或者作为另一个输出端口。

`DrakeGymEnv` 围绕一个 `Simulator`（而不只是 `System`）或一个产生随机
`Simulator` 的函数构建，因为你可能想控制积分器参数，或者让每个 rollout
包含同一机器人在不同环境中、可能有不同数量物体的情况。这意味着底层
`System` 可能有不同数量的状态/端口。能够产生仿真器的函数概念（称为
`SimulatorFactory`）是 Drake
中#link("https://drake.mit.edu/doxygen_cxx/group__stochastic__systems.html")[随机系统建模框架]的核心。

]

你也可以在 Drake 生态中使用任何 Gym 环境；只是不能应用 Drake
提供的一些更高级算法。当然，我认为你在 RL 工作中也应该使用
Drake（许多人确实如此），因为它提供了丰富且经过严格编写和测试的动力系统库，包括处理接触的出色物理引擎，并保留把
RL
方法与更基于模型的替代方案正面比较的选项。我承认自己可能有点偏见。无论如何，这就是我们在本书中采取的方法。

有些人#link("http://www.incompleteideas.net/IncIdeas/BitterLesson.html")[可能争论]说，你对系统建模越深思熟虑，内置假设就越多，越容易受到“sim2real”差距影响；但我认为事实并非如此。深思熟虑的建模包括建立不确定性模型，以涵盖我们想探索的任意窄或宽的系统类别；当我们能把不确定性模型本身变得#emph[结构化]时，好事就会发生。我认为，等待在强化学习与控制交叉处的最根本挑战之一，是更深入理解一类模型：它足够丰富以描述我们在操作中探索的问题的多样性与丰富性（例如以
RGB
相机为输入），同时又提供更多可供更强算法利用的结构。重要的是，这些模型应随着数据不断扩展和改进。

#todo-note[等“直觉物理”章节存在后加一个指引。]

Gymnasium 提供 RL 环境的接口，但不提供实际 RL
算法的实现。算法也有很多流行代码库。截至本文写作时，我推荐
#link("https://stable-baselines3.readthedocs.io/en/master/index.html")[Stable Baselines 3]：它提供了非常漂亮、文档用心的
PyTorch 实现集。

另一类与 RL 非常相关但并非专为 RL 设计的算法是黑盒优化算法。我很喜欢
#link("https://facebookresearch.github.io/nevergrad/")[Nevergrad]，这里也会使用它。

== 11.2 策略梯度方法

=== 11.2.1 黑盒优化

#example-box(title: "黑盒优化")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/rl/black_box.ipynb")[Colab 笔记本]

]

=== 11.2.2 随机最优控制

=== 11.2.3 使用策略的梯度，但不使用环境的梯度

你可以在#link("http://underactuated.csail.mit.edu/rl_policy_search.html")[这里]找到这些算法的推导细节和一些基础分析。

=== 11.2.4 REINFORCE、PPO、TRPO

#todo-note[在六峰驼函数上给出每种算法的例子（环境/策略很简单）。]

#example-box(title: "翻起盒子")[

#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/rl/box_flipup.ipynb")[Colab 笔记本]

]

=== 11.2.5 用于操作的控制应该很容易

现在是理论 RL +
控制的绝佳时代：控制专家拥抱机器学习的新技术与洞见，反之亦然。举个例子，我们越来越理解，即便许多经典控制问题（如线性二次型调节器）的代价地形在典型策略参数下不是凸的，我们#link("http://underactuated.csail.mit.edu/policy_search.html")[现在也理解梯度下降仍然有效]（没有局部极小值），而且能做出这类结论的问题/参数化类别正在迅速扩大。

== 11.3 基于价值的方法

== 11.4 基于模型的 RL

#todo-note[带学习模型的 MPC，通常用神经网络表示。]

== 11.5 习题

#exercise-box(title: "随机优化")[

在本习题中，你将实现一种不需要精确解析梯度的随机优化方案。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/rl/exercises/stochastic_optimization.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 实现带精确解析梯度的梯度下降；
+ 实现具有正确方差缩放的高斯零阶梯度估计，并比较平滑与采样噪声；
+ 证明这些估计器目标为高斯平滑后的损失，且基线不改变其期望；
+ 实现带基线的随机梯度下降。

]

#exercise-box(title: "REINFORCE")[

在本习题中，你将在推盒子任务上实现基础 REINFORCE 算法。你只需在
#link("https://colab.research.google.com/github/RussTedrake/manipulation/blob/master/book/rl/exercises/policy_gradient.ipynb")[Colab：本笔记本]
中完成。你需要完成以下步骤：

+ 实现策略损失函数；
+ 实现价值损失函数；
+ 实现优势函数。

]

#exercise-box(title: "用 RL 分析翻盒子")[

在本习题中，你将分析一个训练用来翻盒子的
#link("https://arxiv.org/abs/1707.06347")[PPO] 策略的行为。与 REINFORCE
一样，PPO
是一种策略梯度方法，直接优化策略参数以最大化价值函数。为了有一个更容易分析的问题，我们使用第
8
章的#link("https://manipulation.csail.mit.edu/force.html#force_flip_up")[翻盒子示例]。机器人是一个简单的点手指，目标是翻过盒子。训练策略的代码可以在#link("https://github.com/RussTedrake/manipulation/blob/master/book/rl/train_boxflipup.py")[这里]找到。

+ 看看用于生成环境的#link("https://github.com/RussTedrake/manipulation/blob/master/manipulation/envs/box_flipup.py")[代码]。令
  $theta$ 表示盒子偏离竖直方向的角度，$omega$ 表示盒子角速度，$q_f$
  表示观测到的手指位置，$v_f$ 表示手指速度，$u_f$
  表示手指指令位置。这里训练策略使用的奖励函数是什么？用数学写下来（用取模算子处理角度回绕）。奖励函数中的每一项代表什么？为什么它们合理？
+ 虽然这里不深入 PPO 的确切细节，但它与 REINFORCE
  运作方式相似，只不过同时使用了 (i) 学习到的价值函数来降低方差，以及
  (ii)
  一个近似目标，并带有通过裁剪每样本损失实现的信赖域约束，确保策略每一步更新不太多。简要解释为什么你认为
  (a) PPO 可能比 REINFORCE 更稳定、样本效率更高；(b)
  如果裁剪限制设得太小或太大，你预期 PPO 在翻盒子任务上表现如何。
+ 我们训练了一个基于 PPO 的策略来翻盒子 3,000,000
  步（每个时间步策略表现的视频见#link("https://youtube.com/playlist?list=PLOZK7fx6sI6lvDalINByA_kbYfBxn76by&si=XUndO5UDHMJcywr2")[这里]）。随着步数增加，策略表现如何？定性描述策略随时间如何变化，以及奖励函数各部分在每个阶段影响最大。

注意，即便对于像二维盒子翻转这样有点手指和稠密奖励的简单操作问题，训练出一个能工作的策略也需要很多时间。操作中更难的问题（如拾放）可能很难用强化学习朴素地训练，尤其是有稀疏奖励时，比如典型拾放任务只在物体被拿起或放到正确位置时才给奖励。另一方面，强化学习在接触丰富的设置中（如翻盒子例子）可以很好地工作；参见#link("https://www.youtube.com/watch?v=x4O8pojMF0w")[RL 用一只手解魔方]作为
RL
用于接触丰富操作任务的例子（注意这也严重依赖领域随机化、课程学习、大规模算力等）。另一方面，运动控制领域的故事似乎很不同，也许因为在仿真中更容易设计稠密奖励并自动化重置。

]
