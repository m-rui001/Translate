#import "../template.typ": *

#sec("3.14", "公平分类器：TensorFlow 实现")

#lead("回顾")[此前我们构造了一个尊重两个公平约束的优化：差别对待（DT）和差别影响（DI）。给定 $m$ 个样例三元组 $\{(x^((i)), z^((i)), y^((i)))\}_(i=1)^m$：]

#eq([$ min_w 1/m sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda dot I(Z; hat(Y)) $])

#pit([], [其中 $hat(y)^((i))$ 表示分类器输出，由于 DT 约束只依赖 $x^((i))$（不依赖敏感属性 $z^((i))$）；$lambda$ 是平衡预测准确率与 DI 约束的正则化因子，DI 约束量化为 $I(Z; hat(Y))$。利用互信息与 KL 散度的联系以及 KKT 条件（凸优化的最优性条件），我们可以把 $I(Z; hat(Y))$ 近似为优化形式：])

#eqn("3.285", $ I(Z; hat(Y)) approx H(Z) + max_(sum_z D(hat(y), z) = 1) sum_(i=1)^m 1/m log D(hat(y)^((i)), z^((i))). $)

#pit([], [随后用 $theta$ 参数化 $D(dot)$，得到：])

#eqn("3.286", $ min_w max_(theta : sum_z D_theta(hat(y), z) = 1) 1/m (sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda sum_(i=1)^m log D_theta(hat(y)^((i)), z^((i)))). $)

于是出现两个问题：（i）如何求解优化 (3.286)？（ii）如何通过 TensorFlow 实现？

#lead("内容提要")[本节将解决这两个问题。我们将做四方面工作：首先研究一种可以攻克优化 (3.286) 的实用算法；然后做一个案例研究以练习该算法，案例是此前介绍的再犯预测；在此过程中特别强调一个实现细节：合成将在实验中使用的*不公平数据集*；最后学习如何通过 TensorFlow 编程实现。为便于说明，我们聚焦简单二值敏感属性设定。]

#lead2([观察])[从把优化 (3.286) 转化为更利于编程的形式开始：]

#eq([$
  min_w max_(theta : sum_z D_theta(hat(y), z) = 1) 1/m (sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda sum_(i=1)^m log D_theta(hat(y)^((i)), z^((i)))); \
  &= min_w max_theta 1/m (sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda sum_(i : z^((i)) = 1) log D_theta(hat(y)^((i))) \
  &quad + lambda sum_(i : z^((i)) = 0) log(1 - D_theta(hat(y)^((i))))); \
  &= min_w max_theta 1/m (sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda sum_(i=1)^m [z^((i)) log D_theta(hat(y)^((i))) \
  &quad + (1 - z^((i))) log(1 - D_theta(hat(y)^((i))))]); \
  &= min_w max_theta 1/m (sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) - lambda sum_(i=1)^m ell_"CE"(z^((i)), D_theta(hat(y)^((i))))); \
  &= min_w max_theta 1/m (sum_(i=1)^m ell_"CE"(y^((i)), G_w(x^((i)))) - lambda ell_"CE"(z^((i)), D_theta(G_w(x^((i)))))).
$])

#pit([], [其中等号 (a) 是因为考虑二值敏感属性设定并简单地把 $D_theta(hat(y)^((i)), 1)$ 记为 $D_theta(hat(y)^((i)))$；(b) 是因为 $z^((i)) in \{0, 1\}$；(c) 来自二值交叉熵损失 $ell_"CE"(dot, dot)$ 的定义；(d) 来自 $G_w(x^((i))) := hat(y)^((i))$。最后一个表达式下括号项记为 $J(w, theta)$。])

注意 $J(w, theta)$ 包含两个交叉熵损失项，每一项都是 $G_w(dot)$ 和/或 $D_theta(dot)$ 的非平凡函数。因此一般来说，$J(w, theta)$ 关于 $w$ 高度非凸，关于 $theta$ 高度非凹。

#lead2([交替梯度下降])[与 3.8 节先前的 GAN 设定类似，在此背景下能做的是应用我们唯一知道的技巧：交替梯度下降，然后期望最好的结果。因此采用 $k : 1$ 交替梯度下降：]

#li([1.], [更新分类器（生成器）的权重：])
#eq([$ w^((t+1)) arrow.l w^((t)) - alpha_1 nabla_w J(w^((t)), theta^((t dot k))). $])
#li([2.], [固定 $w^((t+1))$，将判别器权重更新 $k$ 次：对 $i = 1: k$，])
#eq([$ theta^((t dot k + i)) arrow.l theta^((t dot k + i - 1)) + alpha_2 nabla_theta J(w^((t+1)), theta^((t dot k + i - 1))). $])
#li([3.], [重复上述过程。])

与 GAN 设定类似，可以使用 Adam 优化器，可能结合算法的批次版本。

#lead2([实验中使用的优化])[以下是实验中将使用的优化：]

#eqn("3.287", $ mat(delim: "(", min_w max_theta 1/m & sum_(i=1)^m (1 - lambda) ell_"CE"(y^((i)), G_w(x^((i)))); & quad - sum_(i=1)^m lambda ell_"CE"(z^((i)), D_theta(G_w(x^((i))))) ) $)

为了把 $lambda$ 范围限制在 $0 <= lambda <= 1$，我们对关于预测准确率的损失项应用 $(1 - lambda)$ 因子。

与先前 GAN 设定一样，定义两个损失项。一个是“分类器（或生成器）损失”：

#eq([$ min_w max_theta 1/m (sum_(i=1)^m [(1 - lambda) ell_"CE"(y^((i)), G_w(x^((i)))) - lambda ell_"CE"(z^((i)), D_theta(G_w(x^((i))))]) underbrace(, "“分类器（生成器）损失”"). $])

给定 $w$，判别器希望最大化：

#eq([$ max_theta -lambda/m sum_(i=1)^m ell_"CE"(z^((i)), D_theta(G_w(x^((i)))). $])

这等价于最小化目标的相反数：

#eqn("3.288", $ min_theta lambda/m sum_(i=1)^m ell_"CE"(z^((i)), D_theta(G_w(x^((i)))) $)

这就是我们定义“判别器损失”的方式。

#lead2([性能指标])[与先前设定（监督学习和 GAN）不同，这里需要引入另一个捕获公平程度的性能指标。为此，首先定义关于测试样例的预测输出的硬判决值：]

#eq([$ tilde(Y)_"test" := bold(1)\{hat(Y)_"test" >= 0.5\}. $])

测试准确率定义为：

#eq([$ 1/m_"test" sum_(i=1)^(m_"test") bold(1)\{y_"test"^((i)) = tilde(y)_"test"^((i))\} $])

#pit([], [其中 $m_"test"$ 表示测试样例数。这是真实值 $P(Y_"test" = tilde(Y)_"test")$ 的经验版本。])

如何定义与公平相关的性能指标？回顾 DI 的数学定义：

#eqn("3.289", $ "DI" := min((P(tilde(Y) = 1 | Z = 0))/(P(tilde(Y) = 1 | Z = 1)), (P(tilde(Y) = 1 | Z = 1))/(P(tilde(Y) = 1 | Z = 0))). $)

这里你可能想知道如何计算两个感兴趣的概率：$P(tilde(Y) = 1 | Z = 0)$ 和 $P(tilde(Y) = 1 | Z = 1)$。利用它们的经验版本以及大数定律（即样本数趋于无穷时经验均值收敛到真实均值），可以估计它们。例如，

#eq([$ P(tilde(Y) = 1 | Z = 0) = (P(tilde(Y) = 1, Z = 0))/(P(Z = 0)) approx (sum_(i=1)^(m_"test") bold(1)\{tilde(y)_"test"^((i)) = 1, z_"test"^((i)) = 0\})/(sum_(i=1)^(m_"test") bold(1)\{z_"test"^((i)) = 0\}) $])

#pit([], [其中第一个等号来自条件概率的定义，第二个近似来自大数定律。上述近似随 $m_"test"$ 增大而越来越准确。类似地可以近似另一个感兴趣概率 $P(tilde(Y) = 1 | Z = 1)$。这样就能评估 DI (3.289)。])

#lead2([案例研究])[用一个简单例子练习迄今所学。作为案例研究，考虑我们此前介绍的相同简单设定：再犯预测，其任务是预测感兴趣个体是否在两年内再犯，如图 3.50 所示。]

#fig("3.50", [从 $x = (x_1, x_2)$ 预测再犯分数 $hat(y)$。这里 $x_1$ 表示先前犯罪记录数；$x_2$ 表示犯罪类型：轻罪或重罪；$z$ 是白人（$z = 0$）与黑人（$z = 1$）之间的种族类型。], image("../figures/fig-3.50.svg", width: 55%))

#lead2([合成不公平数据集])[在公平机器学习背景下需要注意的一点是关于不公平数据集。为简单起见，我们将采用合成数据集而非真实世界数据集。事实上存在一个关于再犯预测的真实世界数据集，称为 COMPAS（Angwin et al., 2020），但它包含许多属性，有些复杂。因此我们采用一种特定而简单的方法合成简单得多的不公平数据集。]

回顾我们在 3.12 节研究的不公平数据场景可视化，它将构成合成数据集的基础（后面解释）；见图 3.51。图 3.51 中，空心（或黑色实心）圆表示白人（或黑人）种族个体的数据点；红色（或蓝色）边（环）表示感兴趣个体在两年内再犯（或不再犯）。这确实是一个不公平场景：对 $y = 1$，黑色实心圆比空心圆多；类似地，对 $y = 0$，空心圆相对于实心圆更多。

#fig("3.51", [历史有偏数据集的可视化：空心（或黑色实心）圆表示白人（或黑人）种族个体的数据点；红色（或蓝色）边表示 $y = 1$ 再犯（或 $y = 1$ 不再犯）标签。], image("../figures/fig-3.51.svg", width: 55%))

为生成这样的不公平数据集，采用一种简单方法。方法示意见图 3.52。首先生成 $m$ 个标签 $y^((i))$，使它们独立同分布（i.i.d.），每个服从均匀分布，即 $P(Y = 1) = P(Y = 0) = 1/2$。用 $"Bern"(1/2)$ 表示该均匀分布，因为相关随机变量称为伯努利随机变量。括号中的数 $1/2$ 表示伯努利随机变量为 1 的概率。对正例索引（$y^((i)) = 1$），按 $cal(N)((1, 1), 0.5^2 I)$ 生成 i.i.d. 的 $x^((i))$；按 $"Bern"(0.8)$ 生成 i.i.d. 的 $z^((i))$，意味着正例中 80% 是黑人（$z = 1$），20% 是白人（$z = 0$）。注意 $x^((i))$ 的生成并不很真实：$x^((i))$ 的第一和第二个分量不能精确捕获先前记录数和犯罪类型。可以把这种生成看作真实数据的一种粗略抽象。另一方面，对负例（$y^((i)) = 0$），用不同分布生成 i.i.d. 的 $(x^((i)), z^((i)))$：$x^((i)) tilde cal(N)((-1, -1), 0.5^2 I)$，$z^((i)) tilde "Bern"(0.2)$，意味着 20% 是黑人（$z = 1$），80% 是白人（$z = 0$）。这样，$z^((i)) tilde "Bern"(1/2)$。这是因为

#eq([$ P(Z = 1) = P(Y = 1) P(Z = 1 | Y = 1) + P(Y = 0) P(Z = 1 | Y = 0) = 1/2 dot 0.8 + 1/2 dot 0.2 = 1/2 $])

#pit([], [其中等号 (a) 来自全概率公式和条件概率定义；(b) 来自所采用数据生成方法的规则。这里 $Z$ 和 $Y$ 分别表示 $z^((i))$ 与 $y^((i))$ 的泛型随机变量。])

#fig("3.52", [合成不公平数据集的一种简单方法。], image("../figures/fig-3.52.svg", width: 62%))

#fig("3.53", [基于 MI 的公平分类器架构。], image("../figures/fig-3.53.svg", width: 55%))

#lead2([模型架构])[图 3.53 展示基于 MI 的公平分类器架构。由于聚焦二值敏感属性，判别器中只有一个输出 $D_theta(hat(y))$。分类器和判别器模型采用非常简单的单层神经网络，输出层使用逻辑激活；见图 3.54。]

#fig("3.54", [模型：(a) 分类器；(b) 判别器。], image("../figures/fig-3.54.svg", width: 60%))

#lead2([TensorFlow：合成不公平数据集])[下面讨论如何通过 TensorFlow 实现这些细节。首先考虑不公平数据集的合成。为标签生成 i.i.d. 伯努利（二值）随机变量，使用：]

#code("import numpy as np\ny_train = np.random.binomial(1,0.5,size=(train_size,))")

其中前两个参数 $(1, 0.5)$ 指定 $"Bern"(0.5)$；紧接 `train_size` 的空格表示单维。记住为 $x^((i))$ 生成 i.i.d. 高斯随机变量，为此可以使用：

#code("x = np.random.normal(loc=(1,1),scale=0.5, size=(train_size,2))")

#lead2([TensorFlow：分类器与判别器的优化器])[分类器使用 Adam 优化器，学习率 0.005，$(beta_1, beta_2) = (0.9, 0.999)$。判别器使用另一个简单得多的优化器，称为随机梯度下降（SGD）。SGD 是朴素梯度下降，但批次大小为 1。我们使用学习率为 0.005 的 SGD。]

#code("from tensorflow.keras.optimizers import Adam\nfrom tensorflow.keras.optimizers import SGD\nadam=Adam(learning_rate=0.005,beta_1=0.9, beta_2=0.999)\nsgd=SGD(learning_rate=0.005)")

#lead2([TensorFlow：分类器（生成器）损失])[回顾感兴趣的优化问题：]

#eq([$ min_w max_theta 1/m (sum_(i=1)^m (1 - lambda) ell_"CE"(y^((i)), G_w(x^((i)))) - lambda sum_(i=1)^m ell_"CE"(z^((i)), D_theta(G_w(x^((i)))))). $])

为实现分类器损失（上述目标），使用：

#code("from tensorflow.keras.losses import BinaryCrossentropy\nCE_loss = BinaryCrossentropy(from_logits=False)\np_loss = CE_loss(y_pred,y_train)\nf_loss = CE_loss(discriminator(y_pred),z_train)\nc_loss = (1-lamb)*p_loss - lamb*f_loss")

其中 `y_pred` 表示分类器输出；`y_train` 表示标签；`z_train` 是二值敏感属性。

#lead2([TensorFlow：判别器损失])[回顾我们在 (3.288) 定义的判别器损失：]

#eq([$ min_theta lambda/m sum_(i=1)^m ell_"CE"(z^((i)), D_theta(G_w(x^((i))))). $])

为实现它，使用：

#code("f_loss = CE_loss(discriminator(y_pred),z_train)\nd_loss = lamb*f_loss")

#lead2([TensorFlow：评估])[回顾 DI 性能：]

#eq([$ "DI" := min((P(tilde(Y) = 1 | Z = 0))/(P(tilde(Y) = 1 | Z = 1)), (P(tilde(Y) = 1 | Z = 1))/(P(tilde(Y) = 1 | Z = 0))). $])

为评估 DI 性能，依赖如下近似：

#eq([$ P(tilde(Y) = 1 | Z = 0) approx (sum_(i=1)^(m_"test") bold(1)\{tilde(y)_"test"^((i)) = 1, z_"test"^((i)) = 0\})/(sum_(i=1)^(m_"test") bold(1)\{z_"test"^((i)) = 0\}). $])

以下是详细实现方式：

#code("import numpy as np\ny_tilde = (y_pred>0.5).int().squeeze()\nz0_ind = (z_train == 0.0)\nz1_ind = (z_train == 1.0)\nz0_sum = int(np.sum(z0_ind))\nz1_sum = int(np.sum(z1_ind))\nP_y1_z0 = float(np.sum((y_tilde==1)[z0_ind]))/z0_sum\nP_y1_z1 = float(np.sum((y_tilde==1)[z1_ind]))/z1_sum")

#lead2([结语])[下面结束本书。在第一部分中，我们研究了凸优化问题的若干实例，从 LP、最小二乘、QP、SOCP 一直到 SDP。我们研究了如何对这些问題分类，以及如何通过一些转换技巧（可能借助矩阵-向量记号）把某些真实世界问题表述为这些特殊问题。对于包括 LP、无约束优化和等式约束 QP 在内的某些设定，还研究了如何显式求解。]

在第二部分中，我们研究了两个重要定理：（1）强对偶定理；（2）弱对偶定理。借助强对偶定理，我们得到一种通用算法，它为解决任意凸优化问题提供详细指导：内点法。借助弱对偶定理，我们研究了一种特定而强大的方法——拉格朗日松弛，它可以为各种非凸问题提供相当好的近似解。

在第三部分中，我们探索了一个近期的杀手级应用，其中我们学习的优化工具起核心作用：机器学习。特别地，我们探索了机器学习中两种特定而流行的方法：（1）监督学习；（2）无监督学习。对于监督学习，我们强调深度学习，它基于近期受到显著关注的深度神经网络架构。我们发现所学的优化工具和概念在选择目标函数以及获得算法洞见方面尤其有用。至于无监督学习，我们研究了最基本的学习方法——生成建模，然后研究了一种特定而强大的生成建模框架——GAN。在此背景下，我们观察到对偶定理在实现最先进 GAN（即 WGAN）的实际实现中起着关键作用。作为最后一个应用，我们探索公平机器学习，以展示正则化技巧和 KKT 条件的力量。

毫无疑问，凸优化工具非常强大。其有用性已被许多在广泛领域工作的研究者证明。虽然本书强调某个特定应用（机器学习），但它显示出更广泛的适用性。因此希望你能发现所有这些内容在自己的研究领域中有用。
