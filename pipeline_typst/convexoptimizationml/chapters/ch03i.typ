#import "../template.typ": *

#sec("3.8", "GAN：TensorFlow 实现")

#lead("回顾")[上一节中，我们研究了 Goodfellow 处理生成建模优化问题的方法，它进而导出了 GAN。他从量化区分真实样本与伪造样本的能力开始：]

#eqn("3.144", $ 1/m sum_(i=1)^m [log D(y^((i))) + log(1 - D(hat(y)^((i))))] $)

#pit([], [其中 $y^((i))$ 和 $hat(y)^((i)) := G(x^((i)))$ 分别表示真实样本与伪造样本；$D(dot)$ 表示判别器的输出；$m$ 是样例数。然后他引入两个玩家：（i）玩家 1，判别器，希望最大化该能力；（ii）玩家 2，生成器，希望最小化它。这自然导出了 GAN 的优化问题：])

#eqn("3.145", $ min_(G(dot) in cal(N)) max_(D(dot) in cal(N)) 1/m sum_(i=1)^m [log D(y^((i))) + log(1 - D(G(x^((i)))))] $)

#pit([], [其中 $cal(N)$ 表示神经网络函数类。最后我们证明问题 (3.145) 可以用 Jensen-Shannon 散度表述，从而建立了与统计学的联系。])

于是出现两个自然问题：第一，如何求解问题 (3.145)？第二，如何通过流行深度学习框架 TensorFlow 编程实现？

#lead("内容提要")[本节将回答这两个问题。具体而言，将涵盖四方面内容：首先研究求解问题 (3.145) 的实用方法；然后做一个案例研究以练习该方法，特别是研究如何实现 MNIST 风格手写数字图像生成器；接着探索一个重要实现细节：批归一化（Batch Normalization）（Ioffe and Szegedy, 2015），它对非常深的神经网络特别有用；最后学习如何编写 TensorFlow 脚本实现软件。]

#lead2([参数化])[求解问题 (3.145) 从用神经网络参数化两个函数 $G(dot)$ 和 $D(dot)$ 开始：]

#eqn("3.146", $ min_w max_theta underbrace(1/m sum_(i=1)^m [log D_theta(y^((i))) + log(1 - D_theta(G_w(x^((i)))))], =: J(w, theta)) $)

#pit([], [其中 $w$ 和 $theta$ 分别表示 $G(dot)$ 和 $D(dot)$ 的参数。现在感兴趣的问题是：参数化后的问题 (3.146) 是我们熟悉的问题吗？换句话说，$J(w, theta)$ 关于 $w$ 是凸的吗？$J(w, theta)$ 关于 $theta$ 是凹的吗？不幸的是，并非如此。一般来说，目标关于 $w$ 高度非凸，关于 $theta$ 也高度非凹。])

那么我们能做什么？实际上除了已知的方法外，别无他法。我们只知道如何通过梯度下降之类的方法找到驻点。因此可以采取的一种实用方式是简单地寻找驻点，比如 $(w^*, theta^*)$，使得

#eq([$ nabla_w J(w^*, theta^*) = 0, quad quad nabla_theta J(w^*, theta^*) = 0, $])

同时祈祷这样的点给出接近最优的性能。幸运的是，现实中往往如此，特别是在使用神经网络参数化时。许多理论家已付出巨大努力弄清为何如此，例如（Arora et al., 2017）。然而，尽管他们认真努力，清晰的理论理解仍然缺失。

#lead2([交替梯度下降])[在极小极大优化问题 (3.146) 背景下尝试寻找（但不一定保证找到）此类驻点的一种实用方法是：交替梯度下降。实际上我们在 2.2 节见过它。为忘记的读者，下面在 GAN 背景下再解释其工作方式。]

在第 $t$ 次迭代，首先更新生成器的权重：

#eq([$ w^((t+1)) arrow.l w^((t)) - alpha_1 nabla_w J(w^((t)), theta^((t))) $])

#pit([], [其中 $w^((t))$ 和 $theta^((t))$ 分别表示第 $t$ 次迭代时生成器和判别器的权重；$alpha_1$ 是生成器的学习率。给定 $(w^((t+1)), theta^((t)))$，接着按如下方式更新判别器的权重：])

#eq([$ theta^((t+1)) arrow.l theta^((t)) + alpha_2 nabla_theta J(w^((t+1)), theta^((t))) $])

#pit([], [其中 $alpha_2$ 是判别器的学习率。这里需要注意的一件重要事情是：我们应执行梯度上升，即判别器权重更新的方向应与梯度对齐，体现在蓝色加号上。最后重复上述两步直到收敛。])

在实践中，我们可能希望控制判别器权重更新相对于生成器权重更新的频率。为此，常采用 $k : 1$ 交替梯度下降：

#li([1.], [更新生成器权重：])
#eq([$ w^((t+1)) arrow.l w^((t)) - alpha_1 nabla_w J(w^((t)), theta^((t dot k))). $])
#li([2.], [固定 $w^((t+1))$，将判别器权重更新 $k$ 次：对 $i = 1: k$，])
#eq([$ theta^((t dot k + i)) arrow.l theta^((t dot k + i - 1)) + alpha_2 nabla_theta J(w^((t+1)), theta^((t dot k + i - 1))). $])
#li([3.], [重复上述过程。])

你可能想知道为什么判别器比生成器更新得更频繁。通常内层优化中更多更新在实践中产生更好性能。此外，我们常采用该算法的 Adam 版本并结合批次。细节从略，但我们将在编程习题 9.4 中应用这种实用版本。

#lead2([关于生成器的实用技巧])[在进入实现案例研究之前，略谈生成器优化。给定判别器参数 $theta$：生成器希望最小化：]

#eq([$ min_w 1/m_B sum_(i in B) [log D_theta(y^((i))) + log(1 - D_theta(G_w(x^((i)))))] $])

#pit([], [其中 $B$ 表示感兴趣的批次，$m_B$ 是批次大小（感兴趣批次中的样例数）。注意上式中 $log D_theta(y^((i)))$ 与生成器权重 $w$ 无关。因此只需最小化：])

#eq([$ min_w 1/m_B sum_(i in B) underbrace(log(1 - D_theta(G_w(x^((i))))), "生成器损失") $])

#pit([], [其中下括号项称为“生成器损失”。然而在实践中，人们常不直接最小化生成器损失，而是依赖如下替代目标：])

#eqn("3.147", $ min_w 1/m_B sum_(i in B) -log D_theta(G_w(x^((i)))). $)

#pit([], [你可能想知道为什么。使用该替代目标背后有技术上细致的道理，见题 9.2。])

#lead2([任务])[下面讨论实现的一个案例研究。我们聚焦的任务与 3.5 节练习的简单数字分类器相关：生成 MNIST 风格手写数字图像，如图 3.35 所示。这里打算用 MNIST 数据集训练生成器，使其在输入随机信号时输出 MNIST 风格的伪造图像。]

#fig("3.35", [MNIST 风格手写数字图像的生成器。], image("../figures/fig-3.35.png", width: 55%))

#fig("3.36", [生成器：一个 5 层全连接神经网络，其中输入大小（潜在信号维数）为 100；隐藏神经元数为 128、256、512、1024；输出大小为 784（$= 28 times 28$）。每个隐藏层采用 ReLU 激活，输出层采用逻辑激活以确保 0 到 1 的输出信号。每个隐藏层在 ReLU 之前也使用批归一化。细节见图 3.37。], image("../figures/fig-3.36.png", width: 62%))

#lead2([生成器模型])[作为生成器模型，采用如图 3.36 所示的 5 层全连接神经网络，含四个隐藏层。每个隐藏层的激活采用 ReLU。记住 MNIST 图像由 28×28 像素组成，每个像素表示从 0 到 1 的灰度值。因此输出层使用 784（$= 28 times 28$）个神经元和逻辑激活，以确保范围在 $[0, 1]$。]

所用网络有五层，因此比之前使用的两层情形更深。在实践中，对较深的神经网络，每层的信号可能呈现很不同的缩放。事实证明，这种动态摆动的缩放会对训练产生不利影响：训练不稳定。因此实践中人们常在 ReLU 之前应用额外过程，以按自己的方式控制缩放。该过程称为：批归一化。

#fig("3.37", [批归一化（BN）：首先用在相关批次 $B$ 中样例上计算的均值 $mu_B$ 和方差 $sigma_B^2$ 进行零中心化和归一化。接着引入两个在训练中也要学习的新参数进行自定义缩放：$gamma in RR^n$ 和 $beta in RR^n$。], image("../figures/fig-3.37.png", width: 58%))

#lead2([批归一化（Ioffe and Szegedy, 2015）])[其工作方式如下；见图 3.37。为便于说明，聚焦某个隐藏层。令 $z := [z_1, ..., z_n]^T$ 为所考虑隐藏层激活前的输出，其中 $n$ 表示该隐藏层中的神经元数。]

批归一化（简称 BN）包括两步。首先利用相关批次 $B$ 中样例的均值和方差进行零中心化和归一化：

#eqn("3.148", $ mu_B = 1/m_B sum_(i in B) z^((i)), quad quad sigma_B^2 = 1/m_B sum_(i in B) (z^((i)) - mu_B)^2 $)

#pit([], [其中 $(dot)^2$ 表示逐分量平方，因此 $sigma_B^2 in RR^n$。换句话说，生成归一化输出，比如 $z_"norm"$，如下：])

#eqn("3.149", $ z_"norm" = (z^((i)) - mu_B)/sqrt(sigma_B^2 + epsilon) $)

#pit([], [其中除法和乘法都是逐分量的。这里 $epsilon$ 是为避免除以 0 引入的极小值（通常为 $10^(-5)$）。])

第二步，按如下方式进行自定义缩放：

#eqn("3.150", $ tilde(z)^((i)) = gamma z_"norm"^((i)) + beta $)

#pit([], [其中 $gamma, beta in RR^n$ 表示两个可通过训练学习的新缩放参数。同样，(3.150) 中运算都是逐分量的。])

#fig("3.38", [判别器：一个 3 层全连接神经网络，其中输入大小（真实或伪造图像展平后的向量）为 784（$= 28 times 28$）；隐藏神经元数为 512、256；输出大小为 1。每个隐藏层采用 ReLU 激活，输出层采用逻辑激活。], image("../figures/fig-3.38.png", width: 58%))

BN 让模型为每个隐藏层学习输入的最优尺度和均值。该技巧对稳定和加速训练非常有用，特别是对非常深的神经网络。许多实践者已通过实验验证这一点，尽管迄今没有给出清晰的理论依据。

#lead2([判别器模型])[作为判别器模型，我们使用带两个隐藏层的简单 3 层全连接网络；见图 3.38。这里输入大小必须与展平的真实（或伪造）图像大小相同。同样，隐藏层采用 ReLU，输出层采用逻辑激活。]

#lead2([TensorFlow：如何使用 BN？])[下面讨论如何用 TensorFlow 编程实现。加载 MNIST 数据与之前完全相同，因此省略。转而讨论如何使用 BN。]

如你所料，TensorFlow 提供内置的 BN 类：

#code("BatchNormalization()")

它位于 `tensorflow.keras.layers`。以下是在我们的设定中使用该类的方式：

#code("from tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Dense\nfrom tensorflow.keras.layers import BatchNormalization\nfrom tensorflow.keras.layers import ReLU\n\ngenerator = Sequential()\ngenerator.add(Dense(128,input_dim=latent_dim))\ngenerator.add(BatchNormalization())\ngenerator.add(ReLU())\ngenerator.add(Dense(256))\ngenerator.add(BatchNormalization())\n# ...")

其中 `latent_dim` 是潜在信号的维数（我们设为 100）。

#lead2([TensorFlow：生成器与判别器模型])[利用图 3.36 和 3.38 所示的生成器与判别器 DNN 架构，可以编写如下代码：]

#code("from tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Dense\nfrom tensorflow.keras.layers import BatchNormalization\nfrom tensorflow.keras.layers import ReLU\n\nlatent_dim =100\ngenerator=Sequential()\ngenerator.add(Dense(128,input_dim=latent_dim))\ngenerator.add(BatchNormalization())\ngenerator.add(ReLU())\ngenerator.add(Dense(256))\ngenerator.add(BatchNormalization())\ngenerator.add(ReLU())\ngenerator.add(Dense(512))\ngenerator.add(BatchNormalization())\ngenerator.add(ReLU())\ngenerator.add(Dense(1024))\ngenerator.add(BatchNormalization())\ngenerator.add(ReLU())\ngenerator.add(Dense(28*28,activation='sigmoid'))\n\nfrom tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Dense\nfrom tensorflow.keras.layers import ReLU\ndiscriminator=Sequential()\ndiscriminator.add(Dense(512,input_shape=(784,)))\ndiscriminator.add(ReLU())\ndiscriminator.add(Dense(256))\ndiscriminator.add(ReLU())\ndiscriminator.add(Dense(1,activation='sigmoid'))")

#lead2([TensorFlow：生成器与判别器的优化器])[我们使用 Adam 优化器，学习率 `lr=0.0002`，$(beta_1, beta_2) = (0.5, 0.999)$。由于有两个模型（生成器和判别器），相应使用两个优化器：]

#code("from tensorflow.keras.optimizers import Adam\nlr = 0.0002\nb1 = 0.5\nb2 = 0.999 # default choice\noptimizer_G = Adam(learning_rate=lr, beta_1=b1)\noptimizer_D = Adam(learning_rate=lr, beta_1=b1)")

#lead2([TensorFlow：生成器输入])[作为生成器输入，使用具有高斯分布的随机信号。具体使用：]

#eq([$ x in RR^("latent dim") tilde cal(N)(0, I_"latent dim"). $])

#pit([], [以下是在 TensorFlow 中生成高斯随机信号的方式：])

#code("from tensorflow.random import normal\nx = normal([batch_size,latent_dim])")

#lead2([TensorFlow：二值交叉熵损失])[考虑 GAN 优化 (3.146) 的批次版本：]

#eqn("3.151", $ min_w max_theta 1/m_B sum_(i in B) [log D_theta(y^((i))) + log(1 - D_theta(G_w(x^((i)))))]. $)

#pit([], [现在引入真实 vs. 伪造的真实值指示向量 $[1, 0]^T$（真实=1，伪造=0）。那么项 $log D_theta(y^((i)))$ 可以看作真实/伪造指示向量与其预测对应物 $[D_theta(y^((i))), 1 - D_theta(y^((i)))]^T$ 之间的负二值交叉熵：])

#eqn("3.152", $ mat(delim: "(", log D_theta(y^((i))) &= 1 dot log D_theta(y^((i))) + 0 dot log(1 - D_theta(y^((i)))); &= -ell_"BCE"(1, D_theta(y^((i)))). ) $)

#pit([], [另一方面，另一项 $log(1 - D_theta(hat(y)^((i))))$ 可以解释为伪造 vs. 真实指示向量（伪造=0，真实=1）与其预测对应物之间的负二值交叉熵：])

#eqn("3.153", $ mat(delim: "(", log(1 - D_theta(hat(y)^((i)))) &= 0 dot log D_theta(hat(y)^((i))) + 1 dot log(1 - D_theta(hat(y)^((i)))); &= -ell_"BCE"(0, D_theta(hat(y)^((i)))). ) $)

#pit([], [由此看出交叉熵在目标函数计算中发挥作用。TensorFlow 提供内置的交叉熵类：])

`BinaryCrossentropy()`。它位于 `tensorflow.keras.losses`。以下是在我们的设定中使用它的方式：

#code("from tensorflow.keras.losses import BinaryCrossentropy\nCE_loss = BinaryCrossentropy(from_logits=False)\nloss = CE_loss(real_fake_indicator, output)")

其中 `output` 表示判别器的输出，`real_fake_indicator` 是真实/伪造指示向量（真实=1，伪造=0）。这里需要注意的一件重要事情是：`output` 是逻辑激活后的结果，而 `real_fake_indicator` 也是与 `output` 同维的向量。函数 `BinaryCrossentropy()` 自动检测相关批次中的样例数，从而给出归一化版本（除以 $m_B$）。

#lead2([TensorFlow：生成器损失])[回顾我们将使用的生成器损失替代目标 (3.147)：]

#eqn("3.154", $ min_w 1/m_B sum_(i in B) -log D_theta(G_w(x^((i)))) = min_w 1/m_B sum_(i in B) ell_"BCE"(1, D_theta(G_w(x^((i))))) $)

#pit([], [其中等号 (a) 来自 (3.152)。因此可以用上面实现的 `CE_loss` 函数轻松编写如下代码：])

#code("g_loss = CE_loss(valid, discriminator(gen_imgs))")

其中 `gen_imgs` 表示伪造图像（对应 $G_w(x^((i)))$），`valid` 表示与 `gen_imgs` 同维的全 1 向量。

#lead2([TensorFlow：判别器损失])[回顾优化问题的批次版本：]

#eq([$ max_theta 1/m_B sum_(i in B) [log D_theta(y^((i))) + log(1 - D_theta(G_w(x^((i)))))]. $])

在目标中取负号，得到等价的最小化优化：

#eq([$ min_theta 1/m_B sum_(i in B) underbrace(-log D_theta(y^((i))) - log(1 - D_theta(G_w(x^((i))))), "判别器损失") $])

其中判别器损失定义为取负版本。利用 (3.152) 和 (3.153)，可以将判别器损失实现为：

#code("real_loss = CE_loss(valid, discriminator(real_imgs))\nfake_loss = CE_loss(fake, discriminator(gen_imgs))\nd_loss = real_loss + fake_loss")

其中 `real_imgs` 表示真实图像（对应 $y^((i))$），`fake` 表示与 `gen_imgs` 同维的全 0 向量。

#fig("3.39", [Léon Bottou 是 Wasserstein GAN 的发明者，也是 AI 领域的另一位大人物。], image("../figures/fig-3.39.png", width: 36%))

#lead2([TensorFlow：训练])[利用上述所有内容，可以编写训练代码。细节从略，但你将在题 9.4 中得到详细指导。]

#lead("展望")[我们已经研究了 GAN 优化问题及其 TensorFlow 实现。虽然 GAN 在实践中效果很好，但有一个我们没有深入探讨的关键问题。事实上，该问题可以从上一节推导的 GAN 优化等价形式中理解：]

#eqn("3.155", $ G_"GAN"^* = arg min_(G(dot)) "JSD"(Q_Y, Q_(hat(Y))). $)

该问题可以由 Léon Bottou 教授——一位计算机科学家兼数学家——的团队弄清；其肖像见图 3.39。由于他擅长数学和统计，他能理解关键问题来自 JSD 的某些不理想性质。更重要的是，他知道如何解决该问题。在解决该问题的过程中，他开发了一种 GAN 变体，称为（Arjovsky et al., 2017）：

#align(center)[*Wasserstein GAN*（Wasserstein 生成对抗网络）。]

下一节将弄清关键问题是什么，然后研究 Bottou 如何提出 Wasserstein GAN。
