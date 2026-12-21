#import "../style.typ": *

#chapter("第 11 章　案例研究 IV：调优强化学习（Python 实现）", authors: ("Martin Zaefferer", "Sowmya Chandrasekaran"))

#abstract[与第 10 章考虑调优深度神经网络（DNN）的例子类似，本章也处理神经网络，但聚焦于另一类学习任务：强化学习。这增加了复杂性，因为对学习算法的任何评估都涉及相应环境的模拟。学习算法不是只用静态数据集调优，而是使用智能体所处环境的动态反馈来调优。智能体通过 DNN 控制。此外，除网络参数之外，还必须考虑强化学习算法的参数。基于 Keras 文档中的一个简单示例，我们调优一个用于倒立摆环境玩具示例强化学习的 DNN。作为额外收获，本章展示所演示的调优工具如何与用 Python 实现的学习算法接口并对其进行调优。]

== 11.1　引言

本章演示如何调优强化学习算法。在强化学习中，我们考虑的是动态学习过程，而不是典型分类任务中具有固定静态数据集的过程。

学习任务考虑一个在环境中运作的智能体。在每个时间步，智能体决定采取某个动作。该动作被送入环境，引起从先前状态到新状态的改变。环境还确定相应动作的奖励。此后，智能体根据收到的奖励与新状态决定下一步动作。学习目标是找到一个能积累尽可能多奖励的智能体。

为暂时简化问题，考虑一个例子：一个移动机器人（智能体）被放置在房间（环境）中。智能体的状态是机器人的位置。奖励可以基于朝目标位置行进的移动距离。机器人的不同运动就是相应动作。

在这种情况下，我们的神经网络可用于从当前状态映射到新动作，因此它充当机器人智能体的控制器。该神经网络的权重必须以某种方式学习，并考虑所收到的奖励。与第 10 章相比，这导致略有不同的场景：数据通常在动态过程中收集，而不是从一开始就可用。#footnote[不过必须注意，类似动态也可能发生，例如使用流式数据学习分类模型时。]事实上，最初我们可能没有任何数据。我们在学习过程中通过观察环境中的状态/动作/奖励来获取数据。

== 11.2　材料与方法

=== 11.2.1　软件

我们大体上依赖与前几章相同的软件，即使用相同的调优工具。与第 10 章一样，使用 Keras 与 TensorFlow 实现神经网络。不过，我们将在 Python 中执行完整学习任务，使用 R 包 `reticulate` 在基于 R 的调优器与基于 Python 的学习任务之间显式接口（而不是通过 R 的 `keras` 包隐式接口）。

一方面，这展示了如何与不同编程语言接口（即如果模型不是在 R 中训练）；另一方面，这是必要步骤，因为相应环境只在 Python 中可用（即玩具问题）。

为可读性起见，完整代码不会印在正文中，而作为补充材料提供。

#fig("11.1", [二维倒立摆问题的初始状态与目标状态。], [#figph("11.1")])

=== 11.2.2　任务环境：倒立摆

我们研究的示例基于 Singh（2020）的 Keras 教程。它依赖一个常用于测试或演示强化学习算法的玩具问题：无摩擦倒立摆。更具体地说，我们使用 OpenAI Gym#footnote[OpenAI Gym 是一组强化学习问题；详见 #link("https://github.com/openai/gym") 的安装说明。]提供的逆问题实现，记作 `Pendulum-v0`。

倒立摆是一个简单的二维物理仿真。最初，摆向下悬挂，必须通过在关节处施加力（向左或向右）把它摆动到上方。一旦摆朝上，就必须尽可能长时间地保持平衡。这种情况如图 11.1 所示。

该问题环境的状态由三个值组成：摆角的余弦与正弦，以及角速度。动作是施加的力矩（符号表示方向改变），奖励由 $-(angle^2 + 0.1 dot "velocity"^2 + 0.001 dot "torque"^2)$ 计算。这确保学习过程在摆直立（角度接近零）、运动缓慢（角速度小）、用力小（力矩小）时获得最大奖励。

=== 11.2.3　学习算法

我们大体保留原始 Keras 教程（Singh 2020）中所用的算法。事实上，该算法遵循 Lillicrap et al.（2015）的深度确定性策略梯度（Deep Deterministic Policy Gradient，DDPG）算法概念。我们不会深入算法所有细节，但会指出设置调优过程的一些重要方面。

该学习算法基本上使用四个不同网络：actor 网络、目标 actor 网络、critic 网络与目标 critic 网络。actor 网络表示智能体的策略：从状态到动作的映射。critic 网络试图猜测当前状态/动作对的价值（就未来奖励而言），从而提供与 actor 比较的基准。也就是说，critic 网络从状态与动作映射到某种估计奖励值。

相应目标网络是这两个网络的副本。它们使用相同架构与权重，并不直接为自身训练，而是在学习过程中定期从原始网络克隆更新。这些概念（actor-critic 概念与目标网络）旨在稳定网络训练。

学习算法还使用经验回放（experience replay），它表示由状态、动作、奖励与新状态组成的元组集合（或缓冲区）。这允许从先前经历的智能体–环境交互集合中学习，而不只是用最近交互更新模型。

== 11.3　设置调优实验

=== 11.3.1　文件：run.py

学习算法与任务环境由 Python 代码处理，位于文件 `run.py` 中，很大程度上与 Keras 教程（Singh 2020）相同。

这里解释相关改动，并展示代码的一些片段。

- 完整代码被包装成一个函数，稍后通过 `reticulate` 接口从 R 调用。

  ```python
  def run_ddpg(num_hidden, critic_lr, actor_lr,
               gamma, tau, activation, max_episodes, seed):
  ```

- 重要的是，参数包括将被调优的参数，以及 `max_episodes`（将运行的学习回合数）和随机数生成器种子。相应地，这些参数都已从 Keras 教程中原先硬编码的值更改。教程中的原始（默认）值为 `num_hidden = 256`、`critic_lr = 0.002`、`actor_lr = 0.001`、`gamma = 0.99`、`tau = 0.005`、`activation = "relu"`。
- 注意，我们只改变网络中最大层的规模（默认 256）。特别是 critic 有较小的层来收集相应输入（状态、动作），这些保持不变。
- 通过参数 `activation`，我们只替换内部层的激活函数，而不是最终输出层的激活函数。
- 为确保结果可复现，设置随机数生成器种子（用于强化学习环境、TensorFlow 与 NumPy）：

  ```python
  env.seed(seed)
  tf.random.set_seed(seed)
  np.random.seed(seed)
  ```

- 我们从教程代码中移除绘图，因为它们在自动调优期间并不特别有用。
- 最后，返回变量 `avg_reward_list`，即最近 40 个回合的平均奖励。这个返回值将作为调优器序列参数优化工具箱（SPOT）观测的目标函数值。
- 注意，我们考虑的所有奖励值都将取负，因为我们采用的大多数过程都假定值越小越好。

关于被调优参数的更多细节如下。

=== 11.3.2　被调优参数

在上一节中，已简要介绍被调优参数及其默认值：`num_hidden = 256`、`critic_lr = 0.002`、`actor_lr = 0.001`、`gamma = 0.99`、`tau = 0.005`、`activation = "relu"`。其中一些参数与本书其他部分考虑的神经网络参数相匹配：`num_hidden` 对应先前讨论的 `units`，但它是标量值（复用于定义所有网络中所有较大层的规模）。与单一 `learning_rate` 不同，我们对 actor 与 critic 网络有分别的学习率 `critic_lr` 与 `actor_lr`。

参数 `gamma` 是新出现的，因为它特定于 actor-critic 学习算法：它表示作为乘子应用于估计奖励的折扣因子。参数 `tau` 也是新出现的，表示更新目标网络权重时使用的乘子。最后，`activation` 是激活函数（这里在所有内部层之间共享）。参数及其边界汇总于表 11.1。

调优结果的参数配置如下。以下代码片段显示在 R 中为 SPOT 定义该参数搜索空间所用的代码。

#tab("11.1", [强化学习示例的超参数。注意，默认值与边界涉及每个参数的实际尺度（未变换）。默认值表示原始 Keras 教程中的值，而不是 Keras 函数接口的正式默认值。], {
  set text(size: 8pt)
  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0pt)
  let rows = (
    ([`num_hidden`], [Integer], [x], [256], [8], [256]),
    ([`critic_lr`], [Double], [$10^x$], [0.002], [$10^(-5)$], [$10^(-1)$]),
    ([`actor_lr`], [Double], [$10^x$], [0.001], [$10^(-5)$], [$10^(-1)$]),
    ([`gamma`], [Double], [$1 - 10^x$], [0.99], [0.5], [1]),
    ([`tau`], [Double], [$10^x$], [0.001], [$10^(-4)$], [$10^(-0)$]),
    ([`activation`], [Factor], [—], [relu], [relu, swish, sigmoid], [—]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*名称*], [*类型*], [*默认尺度*], [*默认值*], [*下界*], [*上界*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f)) => (a, b, c, d, e, f)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

```r
## configuration for the tuning problem
cfg <- list(
  ## Names of the parameters
  tunepars = c(
    "num_hidden", "actor_lr", "critic_lr",
    "gamma", "tau", "activation"
  ),
  ## their lower bounds
  lower = c(8, -5, -5, -4, -4, 1),
  ## their upper bounds
  upper = c(256, -1, -1, -0.3, 0, 3),
  ## their type
  type = c("integer", "numeric", "numeric", "numeric", "numeric", "factor"),
  ## transformations to apply
  transformations =
    c(
      trans_id, trans_10pow, trans_10pow,
      trans_1minus10pow, trans_10pow, trans_id
    ),
  ## another parameter that will not be tuned, but is fixed
  fixpars = list(max_episodes = 50L),
  ## specify levels of categorical parameters
  ## (i.e., to translate from integers to these factor levels):
  factorlevels = list(activation = c("relu", "swish", "sigmoid")),
  ## not used in this example
  ## (specify parameters that are relative to other parameters)
  relpars = list()
)
```

注意，我们设置一个固定参数 `max_episodes`，把对学习过程的评估限制为 50 个回合。

=== 11.3.3　SPOT 的进一步配置

SPOT 配置为使用 300 次评估，分配如下：每次评估重复（反复评估）五次，以考虑噪声。在这类强化学习情形中，噪声是一个实质性问题。

初始设计测试 30 个不同配置，导致 150 次评估（包括重复）。剩余 150 次评估由 SPOT 的迭代搜索过程使用。由于重复，这意味着再测试 30 个配置。此外，由于问题的随机性质，设置参数 `noise = TRUE`。

所用代理模型为 Kriging（也称高斯过程回归），配置为使用所谓块金效应（`useLambda = TRUE`），但不重插值（`reinterpolate = FALSE`）。

在初始设计之后的每次迭代中，使用差分进化算法在代理模型中搜索新的有希望候选。差分进化算法在 SPOT 的每次迭代中允许花费 2400 次代理模型评估。

为可复现性起见，指定随机数生成器种子（`seedSPOT`、`seedFun`）。每次重复将使用不同随机数生成器种子（迭代，从 `seedFun` 开始）。

调用 SPOT 的参数及相应配置和函数调用为：

```r
result <- spot(
  fun = objf,
  lower = cfg$lower, upper = cfg$upper,
  control = list(
    types = cfg$type,
    funEvals = 300,
    plots = TRUE,
    optimizer = optimDE,
    noise = TRUE,
    seedSPOT = 1,
    seedFun = 1,
    designControl = list(
      size = 5 * length(cfg$lower),
      replicates = 5
    ),
    replicates = 5,
    model = buildKriging,
    modelControl = list(
      target = "ei", useLambda = TRUE,
      reinterpolate = FALSE
    ),
    optimizerControl = list(
      funEvals = 400 * length(cfg$lower)
    )
  )
)
```

=== 11.3.4　后处理与验证结果

为确定调优效果如何，我们在末尾执行一个简短验证实验。其中花费 10 次重复评估找到的最佳解。我们还为这次测试花费更多回合（即 `max_episodes = 100`）。与教程默认设置的相应性能（见表 11.1）相比，这提供了噪声更小、更可靠的解性能估计。

注意，该步骤需要一些数据处理：首先通过计算平均目标值（即对 5 次重复）来聚合结果数据集，以确定哪个配置平均而言评估最好。

== 11.4　结果

表 11.2 比较调优期间找到的最佳解参数与教程默认值，还列出相应性能（平均奖励）及其标准差。可以加载调优后创建的结果文件，以生成该比较的视觉印象（图 11.2）。

```r
load("supplementary/ch11-caseStudyIV/resultFile.RData")
boxplot(best_real_y, default_y,
  names = c("tuned", "default"),
  xlab = "performance (-reward)", horizontal = TRUE
)
```

有趣的是，对于调优后的解，稠密层的规模小得多（`num_hidden = 64`）似乎就足够了；较大的教程网络使用 256 个单元。调优后的算法还比 actor 网络使用更大的 critic 网络学习率。参数 `gamma` 与 `tau` 强烈偏离相应默认值。

#tab("11.2", [调优期间找到的最佳解超参数值，与 Singh（2020）Keras 教程默认值比较。还列出相应性能（平均负奖励）及其标准差。均值和标准差在 10 次重复、每次 100 个回合评估上计算。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`num_hidden`], [256], [64]),
    ([`critic_lr`], [0.00200], [0.00349]),
    ([`actor_lr`], [0.00100], [0.00074]),
    ([`gamma`], [0.99000], [0.93668]),
    ([`tau`], [0.00100], [0.01481]),
    ([`activation`], [relu], [swish]),
    ([平均负奖励], [183.62], [169.86]),
    ([平均负奖励的标准差], [37.49], [27.60]),
  )
  table(
    columns: (auto, auto, auto),
    stroke: none,
    column-gutter: 0.55em,
    row-gutter: 1.5pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*变量名*], [*默认值*], [*调优值*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("11.2", [比较强化学习过程默认配置与调优配置的箱线图，以负奖励表示。], [#figph("11.2")])

== 11.5　严重性：验证结果

现在用严重性分析调优参数与默认参数之间达到的平均负奖励。预实验运行表明差异为 $overline(x) = 13.76$。由于该值为正，可假定调优后的解更优。标准差为 $s_d = 32.67$。基于式 (5.14)，取 $alpha = 0.05$、$beta = 0.2$、$delta = 40$，可以确定完整实验的运行次数。

对相关差异 40，每个算法大约需要 8 次完整运行。因此，由于已经执行了足够运行，可以直接评估严重性。

基于 $p$ 值 0.0915 的决策是不拒绝 $H_0$。考虑目标相关差异 $delta = 40$，不拒绝 $H_0$ 的严重性为 0.99，因此强烈支持不拒绝 $H_0$ 的决策。相应严重性图如图 11.3 所示。分析表 11.3 所示的假设检验与严重性结果，参数值方面的差异似乎并未表现在性能值上。从表 11.2 可以观察到平均性能差异相对较小，而标准差差异稍微更明显。然而，这不能被认定为具有统计显著的相关性。

总体而言，这与更详细观察调优结果所见相符（图 11.4）：

```r
SPOTMisc::plot_parallel(resultpp)
```

#fig("11.3", [强化学习。不拒绝 $H_0$ 的严重性（红色）、功效（蓝色）与误差（灰色）。左：观测均值 $overline(x) = 13.76$ 小于割点 $c_(1-alpha) = 16.99$。右：不拒绝 $H_0$ 的严重性作为 $delta$ 的函数。], [#figph("11.3")])

#tab("11.3", [案例研究 IV：结果分析。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([$p$-value], [Decision], [Power], [Cohen's $d$], [Hedge's $g$], [Severity]),
    ([0.09], [$H_0$ 未被拒绝], [0.987019], [0.4178644], [0.4002082], [$delta >= 25$ 得到良好支持]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.5pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    ..rows.map(((a, b, c, d, e, f)) => (a, b, c, d, e, f)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("11.4", [调优期间所获性能值的平行图。红线表示较差配置（较差性能），蓝线表示更好配置。], [#figph("11.4")])

== 11.6　总结与讨论

总之，研究表明搜索空间的大部分导致算法配置表现不佳。不过，似乎存在广泛的潜在表现良好配置，有趣的是其中包括相当小的网络（即单元很少）。这一观察可能与问题复杂度有关：这是一个相对简单的强化学习场景，状态与动作都很少。

调优后的解似乎比教程（Singh 2020）默认设置稍好，但那些默认值仍有竞争力。可以合理假定教程默认值是经过仔细选择的（可能通过某种调优程序，或教程作者的相关经验），并且很适合该问题。虽然较小的网络意味着更快计算，但较大的网络具有更容易迁移到更复杂强化学习情形的优势。

#block(width: 100%, above: 1.2em, below: 0.6em, stroke: (top: 0.5pt + luma(170), bottom: 0.5pt + luma(170)), inset: (y: 6pt), {
  set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.35em)
  set text(size: 8.6pt, fill: luma(60))
  [开放获取 本章依据知识共享署名 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0/]）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供知识共享许可协议链接，并说明是否作了修改。]
  parbreak()
  [本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定条例许可或超出许可使用范围，则需直接向版权持有人取得许可。]
})
