#import "../template.typ": *
#ch-title[第 15 章　管理世界复杂性：从线性回归到深度学习]
#chapinfo([Yann Bouteiller#super[1]], [(1)加拿大蒙特利尔，Polytechnique Montréal 计算机与软件工程系 \\ Yann Bouteiller 电子邮箱：yann.bouteiller\@polymtl.ca])
#sec[15.1　本章目标]
学完本章后，您将：

#blist([理解现代机器学习（尤其是深度学习）的基本原理；], [熟悉线性回归、多层感知机（MLP）、卷积神经网络（CNN）和循环神经网络（RNN）；], [了解与机器人学最相关的监督学习技术；], [理解深度强化学习的基本原理；], [熟悉 Gym 环境和 DQN；], [了解与机器人学最相关的深度强化学习算法。])

#sec[15.2　引言]
用于感知与控制的经典机器人算法通常基于对世界的简单线性模型。对于系统在其运行域中合理满足相应假设的简单任务，这些方法非常有效。然而，在许多高层推理任务中，现实世界的复杂性至关重要且需要被刻画，这些方法便不再适用。一个典型例子是从摄像头像素出发实现自动驾驶，这需要对环境具有深层的概念性理解。自动驾驶汽车如何检测其他智能体（如车辆和行人），而这些目标常常被部分遮挡，甚至完全被遮挡？如何预测它们的个体行为并作出相应反应？如何在环境的所有可能变化（包括光照和天气）下可靠地检测交通信号？过去十年间，这些问题的最先进解决方案来自统计近似技术，如今称为#emph[机器学习]（ML）。机器学习方法不依赖人工设计的世界表征，而是从大量数据中自动构建自己的表征；这些数据既可直接从真实世界采集，也可来自仿真器。构建这些表征的过程称为#emph[学习]（或等价地，#emph[训练]）。在现代机器学习中，学习到的表征可以非常抽象，以至于常被解释为类似于人类的概念性世界理解。例如，机器学习算法能够通过分析大量包含道路场景的图像来学习#emph[行人]和#emph[汽车]等高层概念，随后可用于完成与这些概念相关的任务。#strong[产业视角] #strong[Jonathan Lussier] #strong[知识产权与创新总监] Kinova inc.

#fig("figures/472420_1_En_15_Figa_HTML.jpg", "", [], w: 48%)

我毕业于机械工程专业，职业生涯始于航空航天行业，十多年间主要从事系统工程，既做过仿真，也参与过实际产品。与此同时，我利用业余时间在自家地下室兼职搭建机器人，因为我认为这是即将到来的未来浪潮。于是我从网络资源、3D 打印和钣金加工入手，先制作一些小型的机械臂，随后再制作一些更大的机械臂。就在那时，我了解到 Kinova（一家离我住处很近的公司）以及他们在辅助技术领域所做的出色工作，于是决定应聘。我加入 Kinova 后的第一项任务，是为如今我们的 Gen3 lite 机器人构建概念验证。在八个月的时间里，我尽可能多地阅读资料，并受益于 Kinova 工程师们极高的专业水平，逐步上手并完成该机器人的设计与制造。之后，我转到一个负责确保 Gen3 机器人按时上市的岗位。这非常有挑战性，但也是一段很棒的经历，尤其是公司内部不同团队之间的协作——这正是机器人技术的迷人之处：机械与电气硬件的集成、质量保证，当然还有各种不同的软件学科。机器人领域的机器学习技术正以极快的速度发展变化。我很喜欢的一点是，与某些其他领域、甚至机器人技术的其他方面不同——那些领域的研究与开发在很大程度上要么由产业主导，要么由学术界主导——我们看到许多基于机器学习与机器人技术融合的实际应用已经商业化推出，而推出者往往仍是学术界人士。这些进展建立在成千上万名研究人员从事更细分的人工智能研究（自然语言处理、图像识别或分类等）的基础之上，并能够以集成的方式组合进机器人系统。如上所述，推出一款机器人或自动化产品需要融合如此多的不同学科，因此在各个不同层面上，硬件、传统软件（例如机器视觉）以及人工智能主导的方法都有大量机会——这非常令人兴奋！从小处、从简单处做起！从事机器人工作时，让一个完整系统正常运行起来本身就是一项挑战。限制硬件和软件组件的数量是关键，这一点同样适用于人工智能。要充分利用现有的库（例如 Gym、Stablebaselines 等），这些库通常将仿真器、数据集和算法的不同选项整合在一起，并封装在易于使用且（最重要的是）文档完善的接口中。

#sec[15.3　定义]
机器学习（ML）是一个庞大的领域，包含许多为不同目的而发展出的技术。我们可以大致将这些技术归入两类：#emph[监督]与#emph[无监督]。#footnote[这是一种非常粗略的分类。特别是，半监督学习和强化学习是另外两类重要的机器学习类型，它们借鉴了监督学习和无监督学习的一些方面。] #emph[监督学习]是指使用一组#emph[有标签]的数据点来训练#emph[模型]。换言之，给定由数据点 $x_i$（例如摄像头图像……）及其对应标签 $y_i$（例如图像中出现的最近智能体的类型、该智能体的位置估计……）组成的数据集 $cal(D) = { x_i \, y_i }$，目标是找到一个将数据点映射到标签的模型 #emph[f]，使得对所有数据点 #emph[x] 及其对应标签 #emph[y] 都有 $f \( x \) approx y$……包括那些未出现在数据集中的点！最后这一性质是 ML 的核心目标，称为#emph[泛化]：好的模型不是拟合数据集的模型，而是拟合真实现象的模型（数据集只是该现象一个相对很小的样本）。你经常会听到说，好的模型是“泛化良好”的模型。根据标签的性质，任务被称为#emph[分类]或#emph[回归]。#emph[分类器]输出类别结果（例如，它是汽车还是猫？）。这通常通过输出一个概率向量来实现，其中每一维代表一个感兴趣的类别。例如，一个三维向量可以表示三个感兴趣的类别，如“行人”、“汽车”和“无”。输出 $f \( x \) = \[ 0.1 \, 0.8 \, 0.1 \]^top$ 就可以表示输入图像 #emph[x] 中最近的智能体最可能是一辆汽车。#emph[回归器]则输出实值结果（例如，最近智能体的三维相对位置）。在这种情况下，模型直接输出感兴趣的值。例如，输出 $f \( x \) = \[ 3.5 \, - 1.0 \, 0.0 \]^top$ 可以表示最近的智能体在前方 3.5 m、右侧 1.0 m 处。在分类器和回归器中，模型通常都由一组可调参数 $theta$ 组成。因此，寻找一个好的模型，本质上就是为这些参数找到好的取值。在最相关的一类参数化模型中，可以举出决策树/随机森林——它们是一些简单的 ML 算法，在可解释性方面具有良好的性质——以及线性回归和神经网络。在本章中，我们将把参数化模型记作 $f_theta$，并将重点关注在现代 ML 中无处不在的神经网络。注意还存在使用非参数模型的 ML 算法，其中模型通常就是数据集本身。例如，K 近邻（KNN）算法将新数据点与整个数据集进行比较，从而根据可用的最近有标签数据推断其对应标签。#emph[无监督学习]这一说法指的是所有转而使用无标签数据集 $cal(D) = { x_i }$ 的 ML 技术。无监督方法的著名例子是生成对抗网络（GANs），它们被大量用于图像生成/变换，并使用无标签图片进行训练。虽然 GANs 对机器人学无疑很有用，但它们用于非常高级的情形，本章只会简要提及。上述类别之外的另一种选择称为#emph[强化学习]（RL），将在本章第二部分更详细地讨论。RL 算法以近乎无监督的方式从自身经验中学习控制器。然而，这是通过利用一种与标签有几分相似的外部奖励信号来实现的，因此 RL 介于监督方法和无监督方法之间。在机器人学中，监督方法通常对感知有用。特别是，我们用神经网络进行图像分析、空间感知、语音识别、信号处理……监督学习也可用于控制，特别是通过行为克隆，即模仿专家的#emph[策略]#footnote[策略是一组将观测映射到动作的关系。]。然而，行为克隆本质上受限于专家的水平。因此，对于学习控制器，往往更倾向于采用基于试错的策略优化方法，如 RL 和遗传算法。

#sec[15.4　从线性回归到深度学习]
#subsec[15.4.1　损失优化]
监督学习的目标是找到一个模型 #emph[f]，使得对于所有输入 #emph[x] 和期望输出 #emph[y]，都有 $f \( x \) approx y$。在机器学习中，模型 #emph[f] 的质量通常用 #emph[损失函数] 来评估。损失函数以模型和数据集为输入，输出一个实数值，表示模型在该数据集上的表现有多差。本章中，一般情形下我们将损失函数记作 $L \( f \, cal(D) \)$，参数模型则记作 $L \( theta \, cal(D) \)$。损失越小，模型被认为越好。换言之，机器学习的目标几乎总是一个优化问题，即最小化某个损失函数。存在许多不同的损失函数，它们在何为好模型以及优化难易程度方面各有各的特性。最常见的损失是 #emph[均方误差]（MSE）损失和 #emph[交叉熵]（CE）损失。#strong[均方误差损失]

MSE 损失通常用于回归，其定义如下：

#eqn(none, $L_(upright("MSE")) \( f \, cal(D) \) = 1 / n sum_(i = 1)^n \( \| f \( x_i \) - y_i \|^2 \)$)
其中 n 是数据集 $cal(D)$ 的大小（即 $cal(D)$ 中 $\( x_i \, y_i \)$ 数据对的数量）。

MSE 损失的一个重要性质是，它会严厉惩罚在某些数据点 $x_i$ 上预测误差 $\| f \( x_i \) - y_i \|$ 较大的模型。换言之，MSE 损失偏好不忽略任何数据点的模型。这通常是我们想要的，但其缺点是对离群点非常敏感。#footnote[在机器学习中，离群点是指标签与预期值相差很远的数据点。] #strong[交叉熵损失]

CE 损失通常用于分类，其定义如下：

#eqn(none, $L_(upright("CE")) \( f \, cal(D) \) = 1 / n sum_(i = 1)^n - upright("ln") \( f_(y_i) \( x_i \) \)$)
其中 n 是数据集的大小，$f_(y_i) \( x_i \)$ 是 $f \( x_i \)$ 为类别 $y_i$ 输出的概率。

CE 损失之所以被广泛使用，一个原因是它的梯度#footnote[梯度是单个多元函数的雅可比矩阵，也就是只有一行的矩阵。注意，在深度学习中，我们通常对梯度进行转置，以便只使用列向量。例如，$nabla_(\[ a \, b \]^top) \( a + b^2 \) = \[ 1 \, 2 b \]^top$。]易于计算（本章后文会说明这一点为何重要）。由于 $f_(y_i) \( x_i \)$ 是一个概率，#footnote[在实践中，这实际上并不是一个概率，而是 softmax 函数的输出，其总和为 1。]其值介于 0 和 1 之间（实际中不会取到 0）。该概率越接近 1，损失越小；概率接近 0 则会受到严厉惩罚。事实上，我们希望 $f_(y_i) \( x_i \)$ 为 1，因为在数据集中 $x_i$ 的标签就是 $y_i$。

#subsec[15.4.2　线性回归]
最古老也最基础的监督机器学习技术之一是 #emph[线性回归]。线性回归由 Legendre 与 Gauss 提出，他们在 19 世纪初用它来预测天体轨迹，Stigler（1981），远早于“机器学习”一词被提出和普及。执行线性回归，就是把一个参数化线性模型拟合到带标签的数据集 $cal(D) = { upright(bold(x_i)) \, y_i }$，其中标签 $y_i in bb(R)$ 是单个实数值。如第 6 章所示，线性模型的形式为 $f_theta \( upright(bold(x_i)) \) = upright(bold(w^top)) upright(bold(x_i)) + b$，其中 $upright(bold(w))$ 是#emph[权重]向量，#emph[b] 是单个#emph[偏置]。可调参数集合为 $theta = { upright(bold(w)) \, b }$。

有趣的是，借助矩阵微积分可以求出线性回归问题的最优解。为此，一个有用的技巧是把 $theta$ 写成 $upright(bold(w))$ 与 b 的拼接，并在 $upright(bold(x_i))$ 向量末尾追加一个 1：

#eqn(none, $bold(theta) = mat(delim: "[", w_1; dots.v; w_m; b) #h(2em) upright("and") #h(2em) upright(bold(overline(x)_i)) = mat(delim: "[", x_(i \, 1); dots.v; x_(i \, m); 1)$)
这样就能把线性模型写成简单的向量乘法：

#eqn(none, $f_theta \( upright(bold(x_i)) \) = bold(theta)^top upright(bold(overline(x)_i))$)
现在我们可以最小化参数化模型 $f_theta$ 的 MSE 损失。对于由 n 个 $\( upright(bold(x_i)) \, y_i \)$ 对组成的数据集 $cal(D)$，我们定义由这 n 个“增广”数据点构成的矩阵 $upright(bold(overline(X))) in bb(R)^(n times \( m + 1 \))$，以及由这 n 个标签构成的向量 $upright(bold(Y)) in bb(R)^n$：

#eqn(none, $upright(bold(overline(X))) = mat(delim: "[", upright(bold(overline(x)_1))^top; dots.v; upright(bold(overline(x)_n))^top) #h(2em) upright("and") #h(2em) upright(bold(Y)) = mat(delim: "[", y_1; dots.v; y_n)$)
这使我们能够将 MSE 损失写成矩阵形式：

#eqn(none, $L_(upright("MSE")) \( theta \, cal(D) \) = 1 / n \( upright(bold(overline(X))) bold(theta) - upright(bold(Y)) \)^top \( upright(bold(overline(X))) bold(theta) - upright(bold(Y)) \)$)
为了最小化该损失，我们对其关于可调参数向量 $bold(theta)$ 求梯度，可以证明该梯度为（证明超出本章范围）：

#eqn(none, $nabla_theta L_(upright("MSE")) \( theta \, cal(D) \) = 2 / n \( upright(bold(overline(X)))^top upright(bold(overline(X))) bold(theta) - upright(bold(overline(X)))^top upright(bold(Y)) \)$)
然后令该导数为 0 以求最小值（损失关于 $bold(theta)$ 的凸性很容易证明），由此得到最优参数向量#footnote[可使用 Python 库 scikit-learn 自动计算该集合：scikit-learn.org。]：

#eqn(none, $bold(theta)^(*) = \( upright(bold(overline(X)))^top upright(bold(overline(X))) \)^(- 1) upright(bold(overline(X)))^top upright(bold(Y))$)
前提是 $upright(bold(overline(X)))^top upright(bold(overline(X)))$ 可逆。注意，这就是 $upright(bold(overline(X)))$ 的左 MPGI 乘以 $upright(bold(Y))$，因为我们实质上最小化了 $upright(bold(overline(X))) bold(theta) - upright(bold(Y))$ 的欧几里得范数（参见第 6 章）。

#subsec[15.4.3　训练可泛化模型]
#strong[过拟合] 如上一节所示，线性回归问题存在一个可以解析写出的最优解。不过，这个解并不那么直接，因为计算 $upright(bold(overline(X)))^top upright(bold(overline(X)))$ 的逆可能颇具挑战性，尤其是当 $upright(bold(x_i))$ 为高维时。此外，线性回归是非常简单且特殊的特例。在更先进的机器学习方法中，这种解析解几乎从不存在。事实上，为了找到最优参数向量 $bold(theta)^(*)$，我们计算了损失函数关于 $bold(theta)$ 的梯度，并找出该梯度等于零的位置。之所以可行，是因为在线性回归中，MSE 损失关于 $bold(theta)$ 是凸的。神经网络等复杂模型通常不满足这一性质，因此无法采用同样的策略。但更重要的是，这样做甚至并不合适！请记住，我们寻找的并不是最拟合数据集的模型（这正是上一节所计算的结果），而是最拟合真实世界的模型。实际上，我们所计算出的“最优”参数集，是在线性回归中可能犯下的最严重的 #emph[过拟合] 例子：我们选择参数集 $theta^(*)$，并非因为它最能描述真实世界，而是因为它最能描述数据集。使用线性回归时，这通常问题不大：如果所关注的现象确实是线性的，那么用合理数量的数据点进行任何线性近似，都可能是很好的近似。然而，实际问题几乎从来不是线性的。事实上，高层次推理任务——例如根据像素进行驾驶——高度非线性，需要神经网络这类非线性模型（试想一下，如果对相机图像数据集 $x_i$ 进行线性回归，以计算表示例如与最近汽车距离的输出 $f_theta \( x_i \)$，会发生什么……）。

通常，非线性模型不具备像线性那样的强归纳偏置#footnote[归纳偏置是我们强加给模型的一种关于世界结构的假设。]，且容量大得多。#footnote[模型的容量表示其能够表示的复杂程度。]它们能够表示极其复杂的形状，可以精确拟合数据集，但泛化效果却极差。例如，在图 15.1 中，我们试图对某个非线性现象建模，并从该现象中采样得到一个数据集（每个黑色圆圈代表一个数据点及其标签：$x_i$ 是 x 轴上的值，$y_i$ 是 y 轴上的值）。线性回归（点线）在这个简单的非线性问题上表现很差。而改用复杂的非线性模型，并将 MSE 损失一直最小化到零，则会产生一个严重过拟合的模型（虚线）。以实线表示的模型在我们的数据集上评估时 MSE 损失略大，但它很可能对未见数据具有好得多的泛化能力。

#fig("figures/472420_1_En_15_Fig1_HTML.png", "15.1", [过拟合。给定从非线性现象中采样的数据点，一个能完美描述所有数据点的模型很可能泛化不佳], w: 82%)

机器学习中的损失最小化并不是一个典型的优化问题，即并非力图真正找到损失的最小值。相反，损失最小化过程仅仅是一种为模型找到一组良好参数的工具。但我们究竟如何找到这组参数，又如何知道它是一组好参数呢？#strong[随机梯度下降]

尽管非线性模型的损失函数通常不是严格凸的，但在实践中通常可以认为它近似伪凸#footnote[伪凸函数沿其任一局部梯度方向都会无限增大。]。神经网络等复杂非线性模型具有许多可调参数（即非常高维的 $bold(theta)$），我们不太可能找到一个在其任何维度上都无法改进的 $bold(theta)$ 向量。因此，尽管无法找到损失最小化问题的解析解，我们可以随机选择一个参数向量 $bold(theta_0)$，并从那里沿负梯度方向迭代优化损失。对于给定的 $bold(theta_t)$ 值，我们计算损失的局部负梯度：

#eqn(none, $bold(nabla_t) = - nabla_theta L \( bold(theta_t) \, cal(D) \) \,$)
并沿该局部负梯度的方向更新参数向量：

#eqn(none, $bold(theta_(t + 1)) = bold(theta_t) + alpha bold(nabla_t) \,$)
其中学习率 $alpha$ 是一个超参数。#footnote[超参数（hyperparameters）是优化算法不学习的参数（通常只是手动设置）。]该过程如图 15.2 所示。

#fig("figures/472420_1_En_15_Fig2_HTML.png", "15.2", [梯度下降。GD 算法通过沿损失关于 $bold(theta)$ 的局部梯度方向迭代下降斜率来优化损失（箭头）], w: 82%)

在每次梯度下降迭代中计算损失的真实局部梯度非常耗费计算资源。每次迭代都需要在整个数据集上对梯度求平均，这并不合适。执行梯度下降的一种更好方式是#emph[随机梯度下降]（SGD），它是现代机器学习取得成功的关键要素之一。在其“纯”（朴素）版本中，SGD 与梯度下降是同一算法，区别在于它不在整个数据集上平均局部梯度，而是针对从数据集中采样的单个 $\( x_i \, y_i \)$ 对来取梯度。该技术以小得多的计算成本产生非常粗略的梯度估计。但尽管这一估计很粗略，仍可沿其方向采取一个小的优化步。这一操作可以快速执行并重复多次。此外，梯度估计的随机性使 SGD 能够轻易逃离#emph[局部极值]和#emph[鞍点]#footnote[在所有维度上梯度都接近于零（$nabla_theta L \( theta_t \) approx upright(bold(0))$），但并非局部极值点的点。]，而原始梯度下降在这些地方会失败。这些特性使 SGD 在实践中比梯度下降高效得多。

然而，这个版本的 SGD 在计算上仍然效率不高。事实上，在多个样本上计算平均梯度是一项可并行化的任务，因此，为局部梯度估计只使用一个 $\( x_i \, y_i \)$ 样本对这样极端的做法并不理想。现代 GPU 能够在不增加计算成本的情况下使用多个样本。因此，在实践中我们从不只使用数据集中的单个样本，而是使用一定数量的样本。每次梯度估计所用的样本数是一个超参数，称为批量大小（batch size）。16 到 4096 之间的批量大小是常见选择。根据经验，小批量会得到较粗糙的梯度估计，最适合搭配较小的学习率；而大批量会得到更好#footnote[这里指更接近真实梯度，从而随机性更小；不过这一说法只部分成立！]的估计，能够承受较大的学习率 He et al. (2019)。由此得到的算法称为小批量梯度下降（minibatch gradient descent，或仍称 SGD），是大多数最先进损失优化器的基础，例如 Adam（Kingma & Ba, 2014）和 RMSProp。

#algobox([算法 1　小批量梯度下降（SGD）], [#strong[Require:] $cal(D), f_theta, L, alpha, n$　　▷ 数据集、模型、损失函数、学习率、批量大小#linebreak()
#strong[Ensure:] $theta approx theta^*$　　▷ 模型的近似最优参数#linebreak()
$theta arrow.l$ 随机值　　▷ 初始化参数#linebreak()
#strong[repeat]#linebreak()
#h(1.1em)batch $arrow.l$ 从 $cal(D)$ 中采样的 $n$ 个 $(x, y)$ 对　　▷ 从数据集中采样小批量#linebreak()
#h(1.1em)$nabla arrow.l -nabla_theta L(theta, "batch")$　　▷ 在小批量上估计梯度#linebreak()
#h(1.1em)$theta arrow.l theta + alpha nabla$　　▷ 沿梯度下降方向更新参数#linebreak()
#strong[until] $L(theta, cal(D))$ 收敛　　▷ 偶尔在数据集上评估实际损失])

#strong[训练、验证与测试] 只要对参数向量的任意取值 $bold(theta)$ 都能计算局部梯度，SGD 就能够最小化近似伪凸非线性模型的损失。然而，用 SGD 优化时，数据集上的损失最终仍会收敛到过于接近其真实最小值的位置。换言之，如果不及时停止，SGD 就会过拟合！

幸运的是，有一种方法可以在这种情况发生之前及时停止收敛。这种技术称为早停（early stopping），它还能评估模型在未见数据上的真实性能。其主要思想是，我们不在整个可用数据集上训练算法。而是将数据集 $cal(D)$ 打乱，并将结果划分为三个互不相交的子集：

#blist([一个#emph[训练集] $cal(D)_(upright("train"))$，], [一个#emph[验证集] $cal(D)_(upright("validation"))$，], [一个#emph[测试集] $cal(D)_(upright("test"))$。])

随后，我们仅在训练集上估计梯度来执行 SGD，但做了一点小改动：不是在我们认为训练集上的损失已经收敛时停止算法，而是在验证集上的损失不再改善时停止算法。

这是因为，当模型开始过拟合时，它在验证集（模型并未在该集上训练）上的性能会开始下降，即验证损失开始上升。图 15.3 展示了训练过程中这一现象的典型示例。

#fig("figures/472420_1_En_15_Fig3_HTML.png", "15.3", [早停。验证集可用于确定何时停止训练，从而在过拟合开始损害模型的泛化性能之前及时停止。], w: 82%)

请注意，损失函数不一定是人们用来判断何时应进行早停的指标。我们完全可以使用更直接关心的指标。例如，在分类任务中，我们常用准确率或 #emph[F]1-score。最后，你可能会想，为什么我们要把数据集分成三部分，而不是两部分。事实上，我们根本没有使用 $cal(D)_(upright("test"))$。这样做有充分的理由：在系统最终定型并准备好投入生产之前，绝不应使用测试集！在机器学习项目中，有许多不易察觉的方式会对数据集过拟合，早停就是其中之一。由于我们是根据模型在验证集上的表现来选出最佳模型，因此已经对这个子集产生了轻微过拟合。要真正评估性能，唯一无偏的方式是在模型最终确定后，在未见过的测试集上评估一次。在有监督学习中，这是最后一道合理性检查，十分重要。当然，在可能的情况下，也可以直接在真实世界中测试模型来替代这一步骤，此时真实世界就成了测试集。通常，测试集上的性能会略差于验证集，而验证集上的性能又明显差于训练集。#strong[正则化] 除了早停之外，许多现有技术（称为 #emph[正则化方法]）有助于提高模型的泛化性能。其中一些技术（如 #emph[L1] 和 #emph[L2]）会在损失函数中加入一项，以惩罚较大的参数值，并促使模型尽可能少地使用参数（这可以避免出现类似图 15.1 的怪异模型）。另一些技术（如 #emph[dropout]）则在训练过程中对模型引入带噪声的修改，以提升鲁棒性。

#subsec[15.4.4　深度神经网络]
过去几年，机器学习（ML）受到了广泛关注。这种兴趣激增的主要原因是，现代 GPU（以及更近期的 TPU/IPU）提供了足够的算力，使得训练一类 20 世纪 40—60 年代发明的复杂非线性模型成为可能（Fitch，1944；Ivakhnenko & Lapa，1965），而这些模型的潜力几十年来一直未被认识（Krizhevsky 等，2012）。这些模型称为 #emph[深度神经网络]（DNNs），是在算法层面对大脑的模拟尝试。它们将输入逐层投影为越来越抽象的表征，最终映射到期望的输出。如今，DNN 处于大多数机器学习成功案例的核心。事实上，它们已经如此突出，以至于现代机器学习常常直接被称为 #emph[深度学习]。

DNN 的基本组成单元是一个非常简单的、通常非线性的模型，称为神经元。神经元由一个线性模型#footnote[与线性回归所使用的模型相同。]紧接着一个通常非线性且易于求导的函数组成，后者称为激活函数。沿用线性回归中的记号，神经元执行的操作是

#eqn(none, $f_theta \( upright(bold(x_i)) \) = sigma \( bold(theta)^top upright(bold(overline(x)_i)) \)$)
其中 $sigma$ 是激活函数。我们通常将神经元表示为图，这有助于可视化运算的流动。特别地，我们将使用紧凑表示来理解更复杂的 DNN（图 15.4）。

#fig("figures/472420_1_En_15_Fig4_HTML.png", "15.4", [简单神经元], w: 82%)

与线性回归模型唯一的结构差异在于激活函数 $sigma$，它在深度学习中起着核心作用。文献中存在许多激活函数，最常见的是 #emph[S 型函数]（sigmoid）和 #emph[修正线性单元]（ReLU）。

S 型函数（sigmoid）的定义如下：

#eqn(none, $upright("sigmoid") \( a \) = frac(1, 1 + upright("e")^(- a))$)
Sigmoid 通常用于需要将输出压缩到 0 与 1 之间的情况。然而，除原点附近外，它的导数处处接近零，这不利于 SGD 的收敛。此外，与 ReLU 相比，Sigmoid 的计算成本相对较高（图 15.5）。

#fig("figures/472420_1_En_15_Fig5_HTML.png", "15.5", [Sigmoid 激活], w: 62%)

ReLU 是一种简单的截断操作：

#eqn(none, $upright("ReLU") \( a \) = upright("max") \( x \, 0 \)$)
计算 ReLU 极快，其导数的计算也同样快（负数时为 0，严格正数时为 1，原点处的导数可任意取值）（图 15.6）。

#fig("figures/472420_1_En_15_Fig6_HTML.png", "15.6", [ReLU 激活], w: 62%)

使用这种简单非线性的意义乍看可能并不清楚：一个采用 ReLU 激活的神经元不过是一个无法输出任何负值的残缺线性模型！但与线性模型不同，神经元从不单独使用：它的表示能力来自与其他神经元耦合形成 DNN。在其最简单的形式中，即多层感知机（MLP），DNN 是由若干层堆叠而成，每一层由多个并行神经元组成（图 15.7）。

#fig("figures/472420_1_En_15_Fig7_HTML.png", "15.7", [多层感知机], w: 82%)

请记住，每个单独的神经元都有一个可调权重向量和一个可调偏置作为参数。由于每一层包含多个并行神经元，因此每一层都有一个可调权重矩阵和一个可调偏置向量。于是，MLP 的可调参数集合为 $theta = { upright(bold(W_i)) \, upright(bold(b_i)) }_(i = 1 dots.h k + 1)$。MLP 执行的操作如下：

#eqn(none, $h_1 \( upright(bold(x_i)) \) & = sigma_1 \( upright(bold(W_1)) upright(bold(x_i)) + upright(bold(b_1)) \)\
h_2 \( upright(bold(h_1)) \) & = sigma_2 \( upright(bold(W_2)) upright(bold(h_1)) + upright(bold(b_2)) \)\
 & dots.h\
f_theta \( upright(bold(x_i)) \) = f \( upright(bold(h_k)) \) & = sigma_(k + 1) \( upright(bold(W_(k + 1))) upright(bold(h_k)) + upright(bold(b_(k + 1))) \)$)
尽管 DNN 的结构相当简单，但它能执行极其复杂的非线性投影，并且通常被视为黑箱。因此，我们将除最后一层之外的层称为隐藏层。另一方面，最后一层具有特殊作用，通常是不带激活的简单线性层（即 $sigma_(k + 1)$ 为恒等函数）。该层将最后一个隐藏层的输出投影到 DNN 的输出空间（例如，若我们正在预测位置，则投影为三维向量……）。

请注意，如果没有非线性激活函数，这种结构不过是以一种离奇的方式构建线性模型。这是因为线性组合的组合仍是线性组合。然而，诸如 ReLU 这样的简单非线性使 DNN 强大得多。事实上，一个著名的结果——#emph[万能逼近定理]（Hornik，1991）——表明，即使只有一个（足够大的）隐藏层，神经网络也能以任意精度逼近任何连续函数。#footnote[关于该结果的动态图示，参见：#link("http://neuralnetworksanddeeplearning.com/chap4.html")[http:\/\/neuralnetworksanddeeplearning.com/chap4.html]Nielsen（2015）。] 这包括从原始相机图像到其内容概念信息的映射，甚至直接到我们机器人的最优控制指令的映射！

#subsec[15.4.5　深度神经网络中的梯度反向传播]
我们知道，DNN 几乎可以逼近任何感兴趣的复杂非线性映射，例如从相机图像到其内容概念描述的映射。此外，我们知道一种搜索该映射的方法：带早停的 SGD。应用该策略唯一缺少的要素，是损失关于 DNN 所有可调权重和偏置的梯度估计。

DNN 成功的关键在于一种算法：它由 Linnainmaa 于 1970 年提出（Linnainmaa (1970)），并借助现代 GPU/TPU/IPU 得以实用化，称为梯度反向传播（gradient back-propagation，简称 backprop）。反向传播是一种动态规划算法，能够高效计算损失的梯度。执行反向传播时，首先需要在 DNN 中进行前向传播，即计算 $f_theta \( x_i \)$ 输出。随后，反向传播利用偏导数的链式法则，在计算图中反向传播梯度。为简单起见，我们在单个神经元上直观展示这一过程。

#fig("figures/472420_1_En_15_Fig8_HTML.png", "15.8", [梯度反向传播], w: 82%)

在图 15.8 中，我们希望计算损失 #emph[L] 关于权重 $w_i$ 和偏置 #emph[b] 的梯度。前向传播计算出输出 #emph[f] 后，损失对该输出的导数 $frac(partial L, partial f)$ 很容易求得。然后可用该结果计算 $frac(partial L, partial a)$#footnote[此处，#emph[a] 表示求和之后、激活之前的中间前向值。]；根据链式法则，它等于 $frac(partial L, partial f) frac(partial f, partial a)$。事实上，$frac(partial f, partial a)$ 正是激活函数 $sigma$ 的导数。接着可将结果继续向后传播，计算我们感兴趣的偏导数：$frac(partial L, partial w_j) = frac(partial L, partial a) frac(partial a, partial w_j)$ 和 $frac(partial L, partial b) = frac(partial L, partial a) frac(partial a, partial b)$。事实上，$frac(partial a, partial w_j)$ 为 $x_(i \, j)$，而 $frac(partial a, partial b)$ 为 1。将该过程推广到 DNN 时，我们还用 $frac(partial L, partial a)$ 计算 $frac(partial L, partial x_(i \, j)) = frac(partial L, partial a) frac(partial a, partial x_(i \, j))$，其中 $frac(partial a, partial x_i \, j)$ 为 $w_j$，并在前面的神经元中重复这一过程。注意，诸如 $frac(partial L, partial a)$ 的中间结果只计算一次，并可被多次复用。这使得该动态规划过程在 DNN 中非常高效。至此，我们已经掌握了深度学习的基础！在实践中，我们不会手动实现 SGD 和反向传播，因为高度优化的库已经替我们完成了所有工作。目前最流行的此类库是 PyTorch 和 TensorFlow。#footnote[pytorch.org 与 tensorflow.org。]

#subsec[15.4.6　卷积神经网络]
我们已经看到，DNN 能够学习极其复杂的非线性任务，例如从相机像素映射到相关的高层信息……理论上如此。但实际上，用 MLP 处理相机图像注定会失败。为了理解原因，我们考虑一幅 100$thin times thin$100 的小尺寸 RGB 图像输入。将三个颜色通道拼接后展平，它就变成一个 30,000 维向量。要让 MLP 能够从该向量中提取语义，其第一层至少应具有大致相同数量的神经元；否则，就会退化为对像素的近似线性回归。MLP 一层的权重数等于输入数乘以并行神经元数，因此仅第一层就需要约 $9 times 10^8$ 个可调权重。在每次 SGD 迭代中计算它们的各个偏导数会慢得令人难以忍受。

此外，深度学习永远无法保证收敛到任何有意义的结果。SGD 的收敛性和泛化性质依赖于伪凸性假设，并取决于许多超参数（神经网络结构、学习率、初始参数集等）。因此，在可能时通过施加归纳偏置来帮助模型学习有意义的映射，通常是个好主意；这类似于线性性使线性模型对线性问题高效。特别是，相机图像具有强烈的空间结构，我们可以加以利用。卷积神经网络（CNNs）是实现这一目标的有效方式。CNNs 没有将每个像素的每个颜色通道连接到第一隐藏层的每个神经元，而是借用传统计算机视觉中一种轻量得多的技术：图像卷积。#footnote[这一数学运算实际上是互相关，但机器学习从业者称之为“卷积”。] 该技术如图 15.9 所示，它使用滤波器（也称为核）来“扫描”图像中的特定模式并执行局部投影。

#fig("figures/472420_1_En_15_Fig9_HTML.png", "15.9", [神经卷积], w: 82%)

滤波器是一小阵列权重，外加一个可选偏置，#footnote[还存在另一种（较少见的）版本，其中每个输出像素各有一个偏置。] 全部可调。我们将图像分割成与滤波器大小相同的块。通常这些块彼此重叠（例如仅平移一个像素），但为清楚起见，在图 15.9 中它们不重叠（它们构成白色“网格”）。我们分别对每个块应用滤波器。具体做法是：将块中的每个像素与滤波器对应的权重相乘，然后将结果求和为一个值，并加上偏置（注意：该操作是线性组合）。随后将结果送入激活函数，产生一个新的像素值。这些新像素共同构成输出图像，称为#emph[特征图]。更准确地说，二维卷积滤波器实际上是一个三维张量#footnote[张量是多维数组，例如矩阵是二维张量。]，其深度是输入通道数（例如，当输入为 RGB 图像时为 3）。它将所有输入通道组合成单个输出特征图。CNNs 通常并行使用数百个滤波器，每个滤波器根据其权重和偏置产生不同的特征图。这些特征图随后成为下一卷积层的输入通道。与 MLPs 相比，使用 CNN 滤波器大大减少了可训练参数的数量：只有每个滤波器的权重和偏置可训练，而且实践中卷积滤波器的尺寸通常为 $3 times 3$。通常，我们发现滤波器在训练过程中会变成边缘检测器或模式检测器。例如，在图 15.9 中，训练后的滤波器自然呈现花朵形状，以便检测花朵图案。

此外，我们通常在卷积层中使用以下操作：

#blist([#emph[零填充]：我们在输入图像的边界处追加零。], [#emph[步幅]：我们在输入图像的卷积块之间平移像素。], [#emph[空洞]：我们在卷积滤波器的元素之间平移像素。])

这些选项如图 15.10 所示（整数值描述两个维度）。

#fig("figures/472420_1_En_15_Fig10_HTML.png", "15.10", [卷积选项], w: 62%)

最后，CNNs 中常使用除图像卷积之外的基于核的操作。最常见的是最大池化，它通过选择核区域内值最大的像素来缩小特征图的大小，如图 15.11 所示。

#fig("figures/472420_1_En_15_Fig11_HTML.png", "15.11", [最大池化], w: 62%)

CNN 通常由卷积层和最大池化层交替组成，而且往往非常深（即层数很多）。在广泛的计算机视觉任务中，它们目前是最先进的方法；本章稍后将重点介绍其中一些任务。CNN 是许多用于图像处理和生成的 GAN（生成式对抗网络）的构建模块，并且不局限于二维图像处理。例如，一维卷积可用于信号处理，三维卷积可用于视频处理。

#subsec[15.4.7　循环神经网络]
时间序列在机器人学中往往处于核心地位：我们需要用它来分析过去并规划未来。到目前为止，我们已经看到 DNN 可以分析当前情况，但它们能否跟踪过去？能否预测未来并规划？能否生成路径甚至句子等连贯序列？能否处理视频流，甚至声音和语音这类时间序列？在深度学习中，可以通过把相关观测的完整历史输入 DNN 来分析过去。例如，自动驾驶汽车仅凭一幅相机图像无法输出相关命令，因为这几乎不包含关于世界动态的信息（也就是说，仅有上下文信息……）。另一方面，按时间等间隔排列的最后几幅相机图像所组成的历史，足以推断简单的动态。这一问题通常称为#emph[马尔可夫性质]：作为模型输入的历史必须足够长，使得任何更早的观测对该任务都无关紧要。面向未来的规划可以通过递归地把 DNN 自身最近若干输出反馈给它来实现。例如，设想一个以目标位置和路径为输入的模型。该模型在路径上追加一个路径点，使自己更接近目标。更新后的路径随后可以再次输入模型。重复若干次，便得到一种路径规划算法。类似的过程可用于生成语音或音乐。……

虽然可以直接将观测历史输入普通 DNN，但这很快就会变得低效且不实用。在每个前向传播中朴素地处理相关观测的完整历史计算量很大，并且由于缺乏归纳偏置，性能可能不佳。幸运的是，存在更好的替代方案：循环神经网络（RNNs）能够自动检测并仅跟踪过去观测中的相关信息。它们不必在每个前向传播时接收完整历史，而是接收单个观测作为输入，并把相关信息直接存储在自己的隐藏层中，保存在持续存在的隐藏状态内。

#fig("figures/472420_1_En_15_Fig12_HTML.png", "15.12", [循环层], w: 82%)

图 15.12 描述了一个简单的 RNN 层。为清晰起见，箭头表示矩阵乘法，即层与层之间的连接，而不是神经元之间的单独连接（$upright(bold(I))$ 是单位矩阵）。时间被离散化为时间步。该层在时间步 t 的输出 $upright(bold(f_theta^(\( t \))))$ 由输入 $upright(bold(x^(\( t \))))$ 和上一时间步的输出 $upright(bold(f_theta^(\( t - 1 \))))$ 共同计算得到。另一组参数 $upright(bold(W_h))$ 和 $upright(bold(b_h))$ 负责处理记忆信息如何与新信息结合。数学上，时间步 t 的输出如下：

#eqn(none, $upright(bold(f_theta^(\( t \)))) = sigma \( upright(bold(W)) upright(bold(x^(\( t \)))) + upright(bold(b)) + upright(bold(W_h)) upright(bold(f_theta^(\( t - 1 \)))) + upright(bold(b_h)) \)$)
训练 RNN 时，需要将历史中相关部分的全部观测逐个输入模型，然后损失梯度可以沿时间反向传播。这一操作与 MLP 中的反向传播类似，区别在于梯度还会沿图 15.12 的时间展开视图中的水平箭头反向流动。

RNN 不仅使前向传播在计算上高效（因为每个时间步只向模型输入一个观测），还构成一种归纳偏置，促使模型记忆高层概念而非原始输入。事实上，持久保存的信息由隐藏层投影得到的值组成。在深度学习中，这些投影通常被视为提取出的概念。

#subsec[15.4.8　面向实际应用的深度学习]
深度学习领域竞争激烈且发展迅速，由此产生了许多高性能模型，从业者可直接将其用于机器人应用。由于 Python 在深度学习社区中尤为流行，大多数现成实现都以 Python 提供。不过，尽管略显繁琐，始终可以从 Python 中提取已训练好的权重和偏置，以便用更高效的语言实现模型并用于生产。事实上，PyTorch 和 TensorFlow 都提供了将 Python 模型迁移到 C++ 的便利方式。下面给出一份与机器人相关、并不穷尽的监督式与无监督式方法清单。#strong[卷积神经网络（CNN）与生成对抗网络（GAN）] CNN 与 GAN 在过去几年吸引了机器学习研究的很大一部分关注，它们在现代计算机视觉中尤为常用。

#blist([ImageNet：ImageNet Deng 等（2009）是一个基准，许多高性能 CNN 在该基准上针对纯图像分类任务进行比较。在本书写作时，性能最佳的此类模型是 EfficientNet 系列（Pham 等，2021；Tan & Le，2019）。], [YOLO：YOLO（You Only Look Once）Bochkovskiy 等（2020）；Long 等（2020）；Redmon 等（2016）是一个非常流行的 CNN 家族，将图像分类与边界框结合。YOLO 会找出图像中已知类别的所有实例，并在每个实例周围绘制边界框。], [Mask-R CNN：Mask-R CNN He 等（2017）与 YOLO 类似，但更加先进。除了检测图像中所有类别实例及其边界框之外，Mask-R CNN 还会绘制每个实例的实际分割结果。], [PoseNet：PoseNet Kendall 等（2015）；Moon 等（2018）是一种 CNN，能够从相机图像中提取人体姿态，例如用于与机器人进行非语言交流。], [超分辨率：超分辨率模型 Wang 等（2020）能够提高输入图像的分辨率，例如用于低质量相机。它们通常基于 GAN。], [图像修复：图像修复模型 Elharrouss 等（2020）能够填补图像中的空缺。例如，它们可用于填补 LIDAR 生成的深度图中的空缺，或重建被部分遮挡的目标。它们通常也基于 GAN。], [域适应：域适应模型（Wang & Deng，2018）能够将一个域的数据（例如来自模拟器的数据）转换为另一个域的数据（例如真实世界数据！）。CycleGAN Zhu 等（2017）是一个流行示例。])

序列建模

上一节描述的 RNN 结构通常被非正式地称为“vanilla RNN”。在实践中，还有效率高得多的 RNN 类型可供使用。

#blist([LSTM：长短期记忆（LSTM）（Hochreiter & Schmidhuber，1997）是一类特殊的 RNN，具有更复杂的#emph[门控]结构。特别地，它能够选择性地遗忘部分信息，并在多个时间步内保留其认为相关的内容。], [GRU：门控循环单元（GRU）Chung 等（2014）与 LSTM 类似，但计算更轻量。], [自回归模型：自回归模型并不是真正的 RNN，而是上一节所述用普通 DNN 生成序列的朴素递归过程的演化形式。这些模型直接将其自身先前的输出作为输入序列，并引入归纳偏置来高效处理该序列。例如，它们可用于生成人类语音，如 WaveNet Oord 等（2016）所做的那样。], [Transformer：Transformer（Vaswani 等，2017）也并不是真正的 RNN。它们同样以整个序列作为输入。尽管如此，它们在许多序列处理任务中代表了当前最先进水平。Transformer 使用#emph[注意力]机制，通过只关注输入中的相关部分来高效处理序列。例如，GPT-3 Brown 等（2020）是一种自回归 Transformer，能够生成类人文本。另一个例子是 BERT Devlin 等（2018），这是一种用于语言理解的 Transformer。BERT 和 GPT-3 都是庞大的预训练模型，针对具体应用只需进行微调。])

注意，LSTM 和 GRU 的训练无法完全并行化，因此较慢，但训练完成后使用很快。另一方面，Transformer 的训练可并行化，因此较快，但训练完成后使用较慢。对于机器人应用而言，模型部署后需要尽可能快地运行，这在实践中是一个重要问题。#strong[行为克隆] 行为克隆是一种监督技术，可与任意 DNN 一起用于训练机器人控制器。首先，由专家远程控制机器人多次执行某项任务。所有内容都记录到数据集 $cal(D) = { x_i \, y_i }$ 中，其中 $x_i$ 是传感器读数，$y_i$ 是专家命令。然后，我们像前面那样使用该数据集训练 DNN。得到的 DNN 将传感器观测映射为专家命令。按惯例，我们称该 DNN 为#emph[策略网络]，并将其输出记为 $pi_theta$ 而不是 $f_theta$。

#sec[15.5　机器人控制的策略搜索]
#subsec[15.5.1　监督学习用于控制的局限性]
虽然行为克隆能够学习策略，但它本质上受限于其监督学习性质。行为克隆只是试图从示范数据集中“模仿”专家策略，因此无法真正达到（更不用说超越）专家水平。此外，专家示范很可能集中在少数几条感兴趣的轨迹附近，并且不会偏离这些轨迹。机器人并非完美，它们确实会偏离这些已知轨迹，并在未探索的情境中迷失方向。这正是#emph[策略搜索]范式发挥作用之处。与监督方法不同，策略搜索算法从自身经验中学习。它们不受专家水平限制，其学习方式可以说更接近自然智能的产生方式。例如，进化算法受到自然遗传学的启发。它们通过不断对模型施加随机变异、在每次变异后评估任务上的新性能，并根据该评估决定保留还是丢弃新模型，从而学习自己的策略。这些算法能够轻松地为理论上非常复杂的场景（如多机器人任务）找到合理的解决方案。然而，由于变异是随机的，它们通常不如由 SGD 执行的有信息指导的变异高效。深度强化学习则是一类能够转而利用 SGD 找到高性能策略的策略搜索算法。

#subsec[15.5.2　深度强化学习]
深度强化学习是深度学习与强化学习（RL）在现代的融合（Sutton & Barto，2018）；强化学习是机器学习（ML）的一个子领域，其思想源自行为心理学，更具体地说，源自#emph[强化]的概念。强化在一定程度上解释了生物体的行为，将其视为正负刺激历史的结果。简言之，面对特定情境时，生物体会尝试不同动作并体验不同结果。之后再次面对类似情境时，它们更可能重试产生最佳结果的动作，而不太可能重试产生最差结果的动作。强化学习借助#emph[奖励]信号来模拟这些结果，该信号用于衡量机器人的表现好坏。#strong[与环境交互]

在强化学习中，世界被表示为一种特殊的状态机，称为马尔可夫决策过程（MDP）；或者更通俗地说，称为环境#footnote[更准确地说，真实世界环境通常是部分可观测马尔可夫决策过程。]（图 15.13）。

#fig("figures/472420_1_En_15_Fig13_HTML.png", "15.13", [强化学习转移], w: 82%)

机器人环境通常将时间离散化为时间步。在每个时间步，机器人（称为#emph[智能体]）获取环境当前状态的#emph[观测]，并利用其策略根据该观测计算#emph[动作]。动作计算完成后，会被施加到环境中，环境随之#emph[转移]到新状态。智能体观测到这个新状态，并收到一个瞬时奖励。随后，新的观测可用于根据智能体的策略计算新的动作，如此循环。顾名思义，由 MDP 输出的观测必须具有马尔可夫性质。换言之，实际输入策略的观测必须包含与任务合理相关的全部历史观测。或者，策略也可以是一个 RNN……

在实践中，大多数强化学习环境都是使用 Gym Python 接口实现的（Brockman 等，2016）（图 15.14）。

#fig("figures/472420_1_En_15_Fig14_HTML.png", "15.14", [Gym 接口], w: 82%)

Gym 接口非常简单，本质上由两个方法组成。#emph[reset] 方法将环境置为初始状态，并返回初始观测。智能体根据该观测计算动作，并将该动作输入 #emph[step] 方法。step 方法执行一次环境转移，返回四个值：一个新观测、一个瞬时奖励、一个表示任务是否完成的布尔值，以及一个通常可以忽略的 Python 字典（其中可能包含调试信息）。对于机器人应用而言，重要的是要注意，MDP 本身并不天然考虑实时性。世界只是从一个固定状态“步进”到下一个状态，并且时间在转移之间应当“暂停”。我们可以借助为 Gym 环境计时的定时器来实现实时行为，但这会带来延迟动态，需要妥善处理。#footnote[如需自动处理这些动力学的辅助工具，参见 rtgym（pypi.org/project/rtgym/）。] #strong[强化学习目标]

RL 的总体思想是最大化智能体从环境中获得的累积奖励信号。更准确地说，我们希望找到一个最优策略，使得从任意给定观测出发，该策略都能最大化智能体所能期望的未来奖励之和。换言之，我们希望为智能体的策略找到最优参数 $theta^(*)$，使得：

#eqn(none, $theta^(*) = upright("argmax") sum_(t = t_0)^oo bb(E) \[ r_t \] \,$)
其中，$bb(E) \[ r_t \]$ 是从任意初始观测出发、遵循策略 $pi_(theta^(*))$ 时，在时刻 t 从环境获得的瞬时奖励 $r_t$ 的期望。

注意，这个和可能是无穷大（例如，若对所有 t 都有 $r_t > 0$），因此 $theta^(*)$ 可能无定义。为缓解这个问题，我们在奖励中引入折扣因子 $0 lt.eq gamma < 1$。这一超参数在 RL 中非常常用，理解其作用十分重要。智能体不再试图获得期望奖励的最大总和，而是试图获得期望的 $gamma$ 折扣奖励的最大总和：

#eqn(none, $theta^(*) = upright("argmax") sum_(t = t_0)^oo bb(E) \[ gamma^t r_t \] .$)
由于 $gamma < 1$，这会使最优策略相对贪婪：我们不是为长期奖励进行优化，而是更加重视不太遥远的未来奖励。$gamma$ 越接近 0，最优策略就越贪婪。我们通常将 $gamma$ 设得非常接近 1（0.95 或 0.99 是常见取值），但影响仍然很明显。例如，设想我们设计奖励为除机器人完成任务的那一个时间步为 1 外，其余处处为 0。没有折扣因子时（即 $gamma = 1$），任何策略只要能在某天完成任务就是最优的，哪怕需要一万年。另一方面，当 $gamma < 1$ 时，唯一的最优策略是尽可能快地完成任务的策略。

存在多种最大化这个和的方法。我们将重点介绍 2015 年发表的一种算法，称为“深度 Q 网络”（DQN）Mnih 等（2015），因为它引入了当今更先进的深度 RL 技术所使用的许多基本概念。#strong[深度 Q 网络策略] 在 DQN 算法中，我们训练一个接近确定性的策略，将复杂观测映射为离散动作。#footnote[在实践中，确定性其实并不太适合机器人学：我们可能会卡在未曾见过的情形中。更先进的深度强化学习技术能够训练输出实值动作的随机策略。] 为此，我们使用 #emph[Q 值] 的概念。

在 RL 中，状态价值函数 $V_(pi_theta) \( x \)$ 将观测 x 映射为智能体在观测到 x 后遵循其当前策略 $pi_theta$ 所能期望获得的 $gamma$ 折扣奖励之和。它递归定义如下：

#eqn(none, $V_(pi_theta) \( x \) = bb(E)_(a tilde.op pi_theta \( dot.op \| x \)) bb(E)_(x' \, r' tilde.op p \( dot.op \| x \, a \)) \[ r' + gamma V_(pi_theta) \( x' \) \] \,$)
其中 p 是环境的转移分布，即当观察到 x 并采取动作 a 时，新观测 $x'$ 和新奖励 $r'$ 的统计分布。策略 $pi_theta$ 也写成分布的形式，因为它不是确定性的。Q 值（即动作值函数）几乎与此相同，只是它“强制”先执行第一个动作：

#eqn(none, $Q_(pi_theta) \( x \, a \) = bb(E)_(x' \, r' tilde.op p \( dot.op \| x \, a \)) \[ r' + gamma V_(pi_theta) \( x' \) \] .$)
通俗地说，Q 值 $Q_(pi_theta) \( x \, a \)$ 是机器人观察到 x、采取动作 a、此后一直遵循其当前策略 $pi_theta$ 时所能期望的折扣奖励之和。我们用 Q 值来区分给定观测下的好动作和坏动作。

设想我们能神奇地获得最优 Q 值函数 $Q^(*)$，即在最优策略 $pi_(theta^(*))$ 下的 Q 值函数。当动作是离散的时，最优策略 $pi_(theta^(*))$ 显然是在每个时间步选择具有最高 $Q^(*)$ 的动作，即

#eqn(none, $pi_(theta^(*)) \( x \) = upright("argmax")_a Q^(*) \( x \, a \) .$)
这正是 DQN 策略的工作方式。我们训练一个参数为 $theta$ 的 DNN，将观测映射到每个动作的最优 Q 值 $Q^(*)$（图 15.15）。

#fig("figures/472420_1_En_15_Fig15_HTML.png", "15.15", [深度 Q 网络模型], w: 82%)

一旦 DQN 模型训练完成，机器人在每个时间步都会结合从环境接收到的观测来使用它。最优策略 $pi_(theta^(*))$ 就是选择估计的 $Q^(*)$ 最高的动作。若出现并列，则随机选择，这就是 DQN 策略并非完全确定性的原因。#strong[深度 Q 网络训练]

当然，在实践中，我们并不能神奇地获得用于训练 DQN 模型的最优 Q 值函数。但有一种众所周知的方法可以近似该函数：Q 学习。前面的方程可以合并为以下形式：

#eqn(none, $Q^(*) \( x \, a \) = bb(E)_(x' \, r' tilde.op p \( dot.op \| x \, a \)) \[ r' + gamma thin upright("max")_(a') thin Q^(*) \( x' \, a' \) \] .$)
这个恒等式称为贝尔曼方程，对强化学习非常重要。它使我们能够通过执行贝尔曼备份来确定最优 Q 值函数。对于在环境中执行的任意转移 $\( x \, a \, x' \, r' \)$，我们可以通过一个简单的操作来改进最优 Q 值函数的近似器（例如 DQN 模型）：

#eqn(none, $Q^(*) \( x \, a \) arrow.l r' + gamma thin upright("max")_(a') thin Q^(*) \( x' \, a' \)$)
现在我们来看看这一操作的完整潜力。贝尔曼备份通过聚合实际奖励 $r'$ 和在下一观测 $x'$ 下估计出的最佳 $Q^(*)$，来改进对 $Q^(*) \( x \, a \)$ 的估计。我们可以选择任意转移 $\( x \, a \, x' \, r' \)$ 来执行这种备份，只要该转移曾在某个时刻从环境中采样过即可。这包括在并非机器人当前策略的策略下收集的转移。特别地，我们可以使用专家收集的转移，或者仅由当前策略的旧版本收集的转移。在强化学习中，这一重要性质称为离策略（off-policy）。像 DQN 这样的离策略算法能够利用在另一策略下收集的转移来改进当前策略。这与同策略（on-policy）算法形成对比，后者只能使用在当前策略下收集的转移。离策略性质之所以重要，主要原因是它能够在训练的不同阶段多次复用旧转移。这在机器人应用中尤为重要，因为收集环境转移的代价很高。

我们希望使用贝尔曼备份（Bellman backup）来训练 DQN 模型，而 DQN 模型是一个 DNN。因此，需要将这个备份转换为损失函数，以便使用 SGD。这相当直接：我们只需使用 MSE 损失即可。我们选取一个转移 $\( x \, a \, x' \, r' \)$，将 x 和 $x'$ 分别输入 DQN 模型，从而得到 $Q^(*) \( x \, a \)$ 和 $Q^(*) \( x' \, dot.op \)$，然后仅针对 $Q^(*) \( x \, a \)$ 输出执行一步 SGD，使用以下损失：

#eqn(none, $L_(upright("MSE")) \( Q^(*) \, { \( x \, a \, x' \, r' \) } \) = \| Q^(*) \( x \, a \) - \( r' + gamma upright("max")_(a') thin underline(Q)^(*) \( x' \, a' \) \) \|^2$)
我们在这个等式右侧给 $Q^(*)$ 加下划线的原因有些微妙。注意，在监督学习中，括号中的量将对应于真实标签 y，而 y 是一个常数。但在这里，这个量依赖于 DNN 的参数，因为 DNN 被用来计算 $Q^(*) \( x' \, dot.op \)$。因此，如果不小心，执行 SGD 会修改 DNN 参数，使我们的“真值”向估计值靠近，而不是反过来让估计值向真值靠近！为避免这个问题，我们不通过 $underline(Q)^(*)$ 的计算图反向传播梯度。#footnote[在 PyTorch 和 TensorFlow 中，“无梯度”选项可确保这种类似常量的行为。]然而，这又留下另一个问题：更新 DNN 参数仍然会更新我们正试图逼近的目标本身！实际上，我们更新这些参数，是为了让对 $Q^(*) \( x \, a \)$ 的估计接近括号中的量，但这会连带改变 $underline(Q)^(*)$，进而改变这个量本身，导致训练不稳定。作为替代，我们保留一份会定期更新的 DQN 模型旧副本。这份副本称为目标网络，用于计算 $underline(Q)^(*) \( x' \, dot.op \)$。由于它只是偶尔更新，因此更容易跟踪。

将损失推广到小批量梯度下降也很直接。使用由 n 个转移组成的小批量 $cal(M) = { \( x_i \, a_i \, x'_i \, r'_i \) }$，MSE 损失变为

#eqn(none, $L_(upright("MSE")) \( Q^(*) \, cal(M) \) = 1 / n sum_(i = 1)^n \| Q^(*) \( x_i \, a_i \) - \( r'_i + gamma thin_(a'_i) upright("max") thin underline(Q)^(*) \( x'_i \, a'_i \) \) \|^2 .$)
由于 DQN 是离策略（off-policy）的，我们可以像在监督学习中所做的那样，从数据集中随机采样这些转移。从固定数据集（例如专家演示数据集）中采样是可行的，这被称为离线强化学习（offline RL）。理论上，这种做法可以达到甚至超过专家水平，因为我们不再模仿专家：我们实际上是在从他们的经验中学习。然而，这种方法存在实际困难，特别是因为它倾向于高估未探索情境的价值。我们通常更愿意让智能体在学习过程中探索环境，自行收集经验。在这种情况下，智能体所能达到的水平几乎不存在理论上的上限。

在 DQN 中，智能体遵循 $epsilon.alt$#emph[-贪心] 策略来探索环境：智能体以一定概率 $epsilon.alt$ 选择随机动作，并以概率 $\( 1 - epsilon.alt \)$ 选择由 DQN 模型估计出的最佳动作。该方案通过只将探索引向有前景的轨迹来#emph[利用]当前关于环境的知识。较大的 $epsilon.alt$ 会增强探索倾向，因而收敛更慢；较小的 $epsilon.alt$ 则收敛更快，但代价是更可能收敛到局部最优，也就是较差的策略。这种权衡称为#emph[探索/利用困境]。实践中，我们将智能体收集的转移存储在一个称为#emph[回放缓冲区]的大型环形数据集中（100 万至 1 亿个转移是常见规模）。与此同时，我们从该缓冲区中随机采样小批量转移，并通过 SGD 最小化 $L_(upright("MSE")) \( Q^(*) \, cal(M) \)$ 损失来训练 DQN 模型。

#subsec[15.5.3　深度 Q 学习的改进]
DQN 于 2015 年发表，并普及了深度 Q 学习的理念；如今许多最先进的深度强化学习算法都采用了这一思想。多年来，研究者不断引入改进，提升了这些方法的性能。具体而言，我们通常会弱化目标网络的更新，并并行训练两个 DQN 模型。#strong[缓慢移动的目标]

使用仅定期更新的旧版 DQN 模型副本，会使目标更容易跟踪。更好的策略是借助指数移动平均，以衰减方式缓慢更新目标。我们不再仅定期更新目标参数，而是在每次 SGD 步骤中更新它们，但只将其轻微拉向当前 DNQ 模型的参数。更准确地说，目标参数按如下方式更新：

#eqn(none, $underline(theta) arrow.l \( 1 - tau \) underline(theta) + tau theta \,$)
其中 $theta$ 是当前 Q 网络的参数，$underline(theta)$ 是目标网络的参数，$tau$ 是一个较小的吸引系数（通常取 0.005）。采用该策略后，$underline(Q)^(*)$ 目标不会因 SGD 更新的随机性而剧烈波动。

#strong[双 Q 网络] 原始 DQN 算法的另一个众所周知的问题是，Q 网络对某些动作往往会收敛到高估的值。这一问题被称为#emph[高估偏差]，源于目标网络 $underline(Q)^(*)$ 本身是一个估计器，带有噪声误差。当在所有动作上选择最大的 $underline(Q)^(*)$ 时，我们实际上也在……把最大的噪声误差一并选中！为解决该问题，我们并行训练两个具有不同初始参数集的 DQN 模型。由此得到两个目标网络，各自具有不同的误差分布。在较新的算法中，我们将每个动作的价值计算为它在两个网络中的最小值，从而抵消高估偏差。

#subsec[15.5.4　面向实际应用的深度强化学习]
尽管 DQN 问世时间相对较近（2015 年），但过去几年深度强化学习领域的研究投入如此密集，以至于更先进的技术已经大幅超越它。

#blist([软演员-评论家（Soft Actor Critic，SAC）。自 2018 年发表以来，SAC（Haarnoja et al.，2018a，b）一直是机器人领域深度强化学习的主要方法之一。SAC 是一种#emph[演员-评论家]算法。这意味着两个神经网络以交替方式训练：一个#emph[演员]（类似于行为克隆的策略网络）和一个#emph[评论家]（类似于 DQN 的 Q 网络）。SAC 训练出的策略是随机性的，能够输出连续动作。此外，其熵#footnote[熵是随机函数随机性大小的度量。]与强化学习目标并行最大化。这使策略对未见情形非常鲁棒，这在真实世界中尤为重要。SAC 还是一种离策略算法。], [基于模型的强化学习。最近，另一类被称为#emph[基于模型的]深度强化学习算法受到了学界的极大关注。基于模型的算法利用世界模型，根据给定观测预测环境的响应。在最先进的方法中，该模型通过与环境的交互学习得到。一旦学习完成，策略无需再与环境交互即可训练，该模型还可用于规划。MuZero 算法（Schrittwieser et al.，2020）目前是这一领域的佼佼者。], [非平稳环境。让我们指出一个迄今为止被我们略去的现实问题。我们一直关注离策略（off-policy）算法，因为当采集状态转移的代价很高时——这在机器人应用中通常是常态——这类算法具有巨大优势。然而，“朴素”的离策略算法只有在环境平稳时才有效。确实，这些算法依赖过去状态转移的数据集来训练当前策略。但请想一想现实世界中会发生什么：其他智能体在不断学习并改变自己的行为。旧的状态转移可能过时，从中学习甚至可能适得其反。在这种情况下，不妨从近端策略优化（Proximal Policy Optimization，PPO）Schulman et al.（2017）等同策略（on-policy）方法中汲取灵感，它们只依赖当前的数据。], [仿真到现实。在仿真中训练强化学习算法往往很实用，对机器人学尤其如此。强化学习本质上基于试错，我们不希望机器人在训练中因疯狂随机的动作而损坏。仿真则提供了一个安全环境，可以尝试任意糟糕的动作。此外，还可以在仿真中加速时间，以快于真实时间的速度采集状态转移。但这是有代价的：仿真永远不同于现实，在仿真中训练出的策略通常会在现实世界中失败。这一被称为#emph[仿真到现实]鸿沟（sim-to-real gap）的问题，正是长期使深度强化学习难以真正用于实际机器人学的主要挑战之一。不过，近来快速运动适应（Rapid Motor Adaptation，RMA）Kumar et al.（2021）等技术已显著缓解了这一问题，该技术结合深度强化学习与监督学习来实现这一点。])

#sec[15.6　小结：如何深入理解世界]
深度强化学习优雅地说明了深度学习如何让机器人形成自己对世界的理解。当通过深度强化学习学习诸如根据摄像头图像自主驾驶之类的任务时，机器人从未被明确告知什么是汽车、什么是行人、什么是道路。相反，它会即时学习这些概念，仅通过维持自身在每种可能观测下对哪些决策好、哪些决策坏的信念。这种信念由深度神经网络（DNN）中的梯度反向传播原理形成。在 DQN 的情形下，这个 DNN 就是 DQN 模型，可视为一个黑箱，将观测映射到每个可用动作对应的 #emph[Q] 值。例如，一张包含行人的图像对于会导致碾过行人的动作，很可能被映射为较低的 #emph[Q] 值；对于不会碾过行人的动作，则被映射为较高的 #emph[Q] 值。这意味着 DQN 会建立自己的行人检测方式（例如用卷积核检测行人特征），并形成对行人是何物、如何移动、如何与世界交互等的某种理解。当然，这里并无魔法：这种理解完全是统计性的，它被定义为 DNN 在其逐层人工神经元中所执行的复杂投影。然而，这种理解与人类对世界的理解究竟有何根本不同，仍是一个真正的问题。

#sec[15.7　小结]
本章介绍了现代机器学习的基础知识，重点放在与机器人学最相关的方面。我们从简单的线性回归出发，逐步提升到表达能力极强且非线性的深度神经网络。这使我们能够逼近复杂映射，例如从传感器读数到最优控制的映射。此外，我们还介绍了深度强化学习的基础知识，这是一种流行的方法，使机器人能够自主寻找此类控制。在本章中，我们看到了如何使用数据集训练模型，以及如何确保模型具有良好的泛化能力。最后，我们介绍了读者可直接用于机器人感知的最先进监督模型，以及日益与机器人控制相关的最先进强化学习算法。但请记住，由于使用了统计近似器（例如神经网络），所有这些技术本质上都具有不确定性。因此，在现实世界中应用现代机器学习技术时，安全性始终是一个重要问题。

#sec[15.8　测验]
本章的测验请见在线提供的 Jupyter notebook。#footnote[#link("https://github.com/Foundations-of-Robotics/ML-Quiz")[https:\/\/github.com/Foundations-of-Robotics/ML-Quiz]。]

#sec[15.9　延伸阅读]
如需进一步了解深度学习，我们推荐 Ian Goodfellow、Yoshua Bengio 和 Aaron Courville 所著的《深度学习》（Deep Learning）（Goodfellow 等，2016）。如需进一步了解强化学习，我们推荐 Richard Sutton 和 Andrew Barto 所著的《强化学习：导论》（Reinforcement Learning: An Introduction）（Sutton & Barto，2018）。这两部参考文献均可在网上免费获取。

#oanote[#strong[开放获取] 本章依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License，#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）的条款授权，允许在任何媒介或格式中用于任何非商业性使用、共享、分发和复制，前提是您须对原作者和来源给予适当署名、提供知识共享许可协议的链接，并说明是否修改了许可材料。根据本许可协议，您不得共享改编自本章或其部分内容的材料。本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在该材料的署名说明中另有注明。如果材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定法规允许或超出许可使用范围，则您需要直接从版权持有人处获得许可。]
#sec[参考文献]
#reflist([Bochkovskiy, A., Wang, C. Y., & Liao, H. Y. M. (2020). Yolov4: Optimal speed and accuracy of object detection. arXiv preprint #link("http://arxiv.org/abs/200410934")[arXiv:200410934]], [Brockman, G., Cheung, V., Pettersson, L., Schneider, J., Schulman, J., Tang, J., & Zaremba, W. (2016). Openai gym. arXiv preprint #link("http://arxiv.org/abs/160601540")[arXiv:160601540]], [Brown, T. B., Mann, B., Ryder, N., Subbiah, M., Kaplan, J., Dhariwal, P., Neelakantan, A., Shyam, P., Sastry, G., Askell, A., Agarwal, S., Herbert-Voss, A., Krueger, G., Henighan, T., Child, R., Ramesh, A., Ziegler, D., Wu, J, Winter, C., ... Amodei, D. (2020). Language models are few-shot learners. arXiv preprint #link("http://arxiv.org/abs/200514165")[arXiv:200514165]], [Chung, J., Gulcehre, C., Cho, K., & Bengio, Y. (2014). Empirical evaluation of gated recurrent neural networks on sequence modeling. arXiv preprint #link("http://arxiv.org/abs/14123555")[arXiv:14123555]], [Deng, J., Dong, W., Socher, R., Li, L. J., Li, K., & Fei-Fei, L. (2009). Imagenet: A large-scale hierarchical image database. In #emph[2009 IEEE Conference on Computer Vision and Pattern Recognition] (pp. 248–255). IEEE.], [Devlin, J., Chang, M. W., Lee, K., & Toutanova, K. (2018). Bert: Pre-training of deep bidirectional transformers for language understanding. arXiv preprint #link("http://arxiv.org/abs/181004805")[arXiv:181004805]], [Elharrouss, O., Almaadeed, N., Al-Maadeed, S., & Akbari, Y. (2020). Image inpainting: A review. #emph[Neural Processing Letters,] #emph[51]#h(0em)\(2), 2007–2028.], [Fitch, F. B. (1944). McCulloch Warren S. and Pitts Walter. A logical calculus of the ideas immanent in nervous activity. Bulletin of Mathematical Biophysics, vol. 5, pp. 115–133. #emph[Journal of Symbolic Logic,] #emph[9]#h(0em)\(2).], [Goodfellow, I., Bengio, Y., & Courville, A. (2016). #emph[Deep learning]. MIT Press.], [Haarnoja, T., Zhou, A., Abbeel, P., & Levine, S. (2018a). Soft actor-critic: Off-policy maximum entropy deep reinforcement learning with a stochastic actor. In #emph[International Conference on Machine Learning, PMLR] (pp. 1861–1870).], [Haarnoja, T., Zhou, A., Hartikainen, K., Tucker, G., Ha, S., Tan, J., Kumar, V., Zhu, H., Gupta, A., Abbeel, P., & Levine, S. (2018b). Soft actor-critic algorithms and applications. arXiv preprint #link("http://arxiv.org/abs/181205905")[arXiv:181205905]], [He, F., Liu, T., & Tao, D. (2019). Control batch size and learning rate to generalize well: Theoretical and empirical evidence. #emph[Advances in Neural Information Processing Systems,] #emph[32], 1143–1152.], [He, K., Gkioxari, G., Dollár, P., & Girshick, R. (2017). Mask R-CNN. In #emph[Proceedings of the IEEE International Conference on Computer Vision] (pp. 2961–2969).], [Hochreiter, S., & Schmidhuber, J. (1997). Long short-term memory. #emph[Neural Computation,] #emph[9]#h(0em)\(8), 1735–1780.], [Hornik, K. (1991). Approximation capabilities of multilayer feedforward networks. #emph[Neural Networks,] #emph[4]#h(0em)\(2), 251–257.], [Ivakhnenko, A. G., & Lapa, V. G. (1965). #emph[Cybernetic predicting devices]. CCM Information Corporation.], [Kendall, A., Grimes, M., & Cipolla, R. (2015). PoseNet: A convolutional network for real-time 6-DOF camera relocalization. In #emph[Proceedings of the IEEE International Conference on Computer Vision] (pp. 2938–2946).], [Kingma, D. P., & Ba, J. (2014). Adam: A method for stochastic optimization. arXiv preprint #link("http://arxiv.org/abs/14126980")[arXiv:14126980]], [Krizhevsky, A., Sutskever, I., & Hinton, G. E. (2012). ImageNet classification with deep convolutional neural networks. In #emph[Advances in Neural Information Processing Systems] (Vol. 25, pp. 1097–1105).], [Kumar, A., Fu, Z., Pathak, D., & Malik, J. (2021). RMA: Rapid motor adaptation for legged robots. arXiv preprint #link("http://arxiv.org/abs/210704034")[arXiv:210704034]], [Linnainmaa, S. (1970). #emph[The representation of the cumulative rounding error of an algorithm as a Taylor expansion of the local rounding errors] (Master’s Thesis), University of Helsinki, pp. 6–7 (in Finnish).], [Long, X., Deng, K., Wang, G., Zhang, Y., Dang, Q., Gao, Y., Shen, H., Ren, J., Han, S., Ding, E., & Wen, S. (2020). PP-YOLO: An effective and efficient implementation of object detector. arXiv preprint #link("http://arxiv.org/abs/200712099")[arXiv:200712099]], [Mnih, V., Kavukcuoglu, K., Silver, D., Rusu, A. A., Veness, J., Bellemare, M. G., Graves, A., Riedmiller, M., Fidjeland, A. K., Ostrovski, G., Petersen, S., Beattie, C., Sadik, A., Antonoglou, I., King, H., Kumaran, D., Wierstra, D., Legg, S., & Hassabis, D. (2015). Human-level control through deep reinforcement learning. #emph[Nature,] #emph[518]#h(0em)\(7540), 529–533.], [Moon, G., Chang, J. Y., & Lee, K. M. (2018). V2V-PoseNet: Voxel-to-voxel prediction network for accurate 3D hand and human pose estimation from a single depth map. In #emph[Proceedings of the IEEE Conference on Computer Vision and Pattern Recognition] (pp. 5079–5088).], [Nielsen, M. A. (2015). #emph[Neural networks and deep learning] (Vol. 25). Determination Press.], [Oord, A., Dieleman, S., Zen, H., Simonyan, K., Vinyals, O., Graves, A., Kalchbrenner, N., Senior, A., & Kavukcuoglu, K. (2016). WaveNet: A generative model for raw audio. arXiv preprint #link("http://arxiv.org/abs/160903499")[arXiv:160903499]], [Pham, H., Dai, Z., Xie, Q., & Le, Q. V. (2021). Meta pseudo labels. In #emph[Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition] (pp. 11557–11568).], [Redmon, J., Divvala, S., Girshick, R., & Farhadi, A. (2016). You only look once: Unified, real-time object detection. In #emph[Proceedings of the IEEE Conference on Computer Vision and Pattern Recognition] (pp. 779–788).], [Schrittwieser, J., Antonoglou, I., Hubert, T., Simonyan, K., Sifre, L., Schmitt, S., Guez, A., Lockhart, E., Hassabis, D., Graepel, T., Lillicrap, T, & Silver, D. (2020). Mastering Atari, Go, chess and shogi by planning with a learned model. #emph[Nature,] #emph[588]#h(0em)\(7839), 604–609.], [Schulman, J., Wolski, F., Dhariwal, P., Radford, A., & Klimov, O. (2017). Proximal policy optimization algorithms. arXiv preprint #link("http://arxiv.org/abs/170706347")[arXiv:170706347]], [Stigler, S. M. (1981). Gauss and the invention of least squares. #emph[The Annals of Statistics,] 465–474.], [Sutton, R. S., & Barto, A. G. (2018). #emph[Reinforcement learning: An introduction]. MIT Press.], [Tan, M., & Le, Q. (2019). EfficientNet: Rethinking model scaling for convolutional neural networks. In: #emph[International Conference on Machine Learning, PMLR] (pp. 6105–6114).], [Vaswani, A., Shazeer, N., Parmar, N., Uszkoreit, J., Jones, L., Gomez, A. N., Kaiser, Ł., & Polosukhin, I. (2017). Attention is all you need. In #emph[Advances in neural information processing systems] (pp. 5998–6008).], [Wang, M., & Deng, W. (2018). Deep visual domain adaptation: A survey. #emph[Neurocomputing,] #emph[312], 135–153.], [Wang, Z., Chen, J., & Hoi, S. C. (2020). Deep learning for image super-resolution: A survey. #emph[IEEE Transactions on Pattern Analysis and Machine Intelligence].], [Zhu, J. Y., Park, T., Isola, P., & Efros, A. A. (2017). Unpaired image-to-image translation using cycle-consistent adversarial networks. In #emph[Proceedings of the IEEE International Conference on Computer Vision] (pp. 2223–2232).])
#biohead()
#authorname[Yann Bouteiller]
Yann Bouteiller 是法国圣艾蒂安矿业学院（École des Mines de Saint-Étienne）毕业的工程师，现任加拿大蒙特利尔理工学院（Polytechnique Montreal）计算机科学系研究助理。他的研究聚焦于机器学习（ML），更具体地说是面向实际应用设计深度强化学习算法。他处于机器学习理论与实践的交叉领域，致力于促进近年来基于仿真的深度学习成果向工业界转化。其工作既包括强化学习理论方面的进展，也包括深度学习在神经科学、自动驾驶、机器人学习、电子游戏、实时嵌入式系统等领域取得的实际应用进展。

