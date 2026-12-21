#import "../template.typ": *

#sec("3.11", "Wasserstein GAN：TensorFlow 实现")

#lead("回顾")[上一节中，我们采用 Kantorovich 对偶将基于 Wasserstein 距离的优化转化为：]

#eqn("3.232", $ min_(G(dot)) max_(psi(dot) : "1-Lip") [1/m sum_(i=1)^m psi(y^((i))) - 1/m sum_(i=1)^m psi(hat(y)^((i)))]. $)

#pit([], [随后通过参数化 $G(dot)$ 和 $psi(dot)$，推导出 WGAN 优化：])

#eqn("3.233", $ min_(G(dot) in cal(N)) max_(psi(dot) in cal(N) : "1-Lip") [1/m sum_(i=1)^m psi(y^((i))) - 1/m sum_(i=1)^m psi(hat(y)^((i)))] $)

#pit([], [其中 $cal(N)$ 表示基于 DNN 的函数集合。我们还讨论了简单高斯线性生成器设定下 WGAN 的最优性。])

#lead("内容提要")[本节将研究如何求解优化 (3.233) 以及如何通过 TensorFlow 实现。具体而言，将涵盖三方面内容：首先研究一种满足 (3.233) 中 $psi(dot)$ 设计里出现的 1-Lipschitz 约束的实用方法；接着探索 WGAN 论文（Arjovsky et al., 2017）引入的关于优化器、神经网络架构和激活函数的实现细节；最后在与 GAN 实现相同的任务——MNIST 风格手写数字图像生成（见图 3.40）——背景下研究 TensorFlow 实现。]

#fig("3.40", [MNIST 风格手写数字图像生成。], image("../figures/fig-3.40.png", width: 55%))

#lead2([确保 1-Lipschitz 约束的一种实用方法])[在神经网络架构下，很难完全满足 1-Lipschitz 约束。因此 WGAN 论文提出了一种满足该约束的启发式方法。该启发式基于如下观察：模型参数的较小范围导致神经网络函数的较小变化，从而鼓励 1-Lipschitz 连续性。因此该方法把参数值限制在较小范围，比如 $[-c, c]$，其中 $c$ 是某个正值。例如 WGAN 论文中 $c$ 设为 0.01。该方法称为*权重裁剪*，其运算为：]

#eqn("3.234", $ w = cases(-c, & "若" w < -c, w, & "若" w in [-c, c], c, & "若" w > c.) $)

#pit([], [我们将在实现中采用它。])

#lead2([RMSprop 优化器（Hinton et al., 2012）])[回顾 3.5 节学习的 Adam 优化器。其中的权重 $w^((t))$ 按如下方式更新：]

#eqn("3.235", $ w^((t+1)) = w^((t)) + alpha (m^((t)))/(sqrt(s^((t))) + epsilon) $)

#pit([], [其中 $m^((t))$ 表示当前和过去梯度的加权平均，$s^((t))$ 是使梯度 $nabla J(w^((t)))$ 的影响在 $t$ 上几乎恒定的归一化因子。WGAN 论文采用 Adam 的一个更简单版本，只关心归一化因子 $s^((t))$，而忽略动量 $m^((t))$。这个更简单的优化器也很著名，称为 RMSprop；在 Adam 出现之前它曾被广泛使用。WGAN 论文发现 RMSprop 足以取得良好性能。因此实现中将使用这个更简单版本。RMSprop 中权重更新的细节如下：])

#eqn("3.236", $ w^((t+1)) = w^((t)) - alpha (nabla J(w^((t))))/(sqrt(s^((t))) + epsilon). $)

#pit([], [这里归一化因子 $s^((t))$ 按如下方式更新：])

#eqn("3.237", $ s^((t)) = beta s^((t-1)) - (1 - beta)(nabla J(w^((t))))^2 $)

#pit([], [其中 $beta in [0, 1]$ 表示刻画过去值权重的超参数，通常设为 0.9。在实现中，我们采用与 WGAN 论文相同的超参数：学习率 $alpha = 0.00005$；$beta = 0.9$。])

#lead2([泄漏 ReLU])[我们多次提到隐藏层激活函数的默认选择是 ReLU。实际上实践中使用许多 ReLU 变体。其中一个变体是“泄漏 ReLU”（leaky ReLU），WGAN 论文采用的就是它。其运算与 ReLU 非常相似，唯一区别是负值时输出是输入的缩放版本：]

#eqn("3.238", $ a = cases(z, & "若" z >= 0, alpha_"slope" z, & "若" z < 0) $)

#pit([], [其中 $alpha_"slope"$ 是超参数，表示应用于负输入的小斜率。注意 $alpha_"slope" = 0$ 给出 ReLU，而 $alpha_"slope" = 1$ 给出线性激活。因此可以把它看作 ReLU 的广义版本。在实现中，我们采用 $alpha_"slope" = 0.2$。])

#lead2([卷积神经网络（CNN）])[WGAN 论文使用一种特殊类型的 DNN，专门用于图像数据，即卷积神经网络（简称 CNN）。因此我们也在实现中采用它。由于 CNN 内容很多，这里简要解释 CNN 的一些关键特征，然后给出实现中要采用的 CNN 模型架构。]

CNN 由两个构建模块组成。第一个是卷积层。卷积层的关键特征是与输入值稀疏连接。稀疏连接特征来自关于智能生命视觉神经元的一项有趣科学发现：视觉神经元只对图像的有限区域（而非整个区域）作出反应。第二个构建模块是池化层。池化的作用并非受视觉神经元工作方式启发，而主要是为了实现：其作用是下采样信号，以减少计算负载和内存大小。

#fig("3.41", [生成器：一个 5 层 CNN，其中输入大小（潜在信号维数）为 50；第一个隐藏层使用大小为 6272 的稠密层；其余层使用卷积层。第二和第三个隐藏层的作用是对输入上采样以产生扩展的三维张量（例如在第二个隐藏层中从 $7 times 7 times 128$ 到 $14 times 14 times 128$）。每个隐藏层采用泄漏 ReLU 激活，输出层采用 tanh 激活以确保 $-1$ 到 $+1$ 的输出信号。], image("../figures/fig-3.41.png", width: 65%))

#lead2([生成器模型])[作为生成器模型，采用如图 3.41 所示的 5 层 CNN，含四个隐藏层。每个隐藏层的激活使用泄漏 ReLU（浅蓝色标出）。与 GAN 实现（3.8 节）一样，我们也在第二和第三个隐藏层激活前使用批归一化（BN，绿色标出）。由于 MNIST 图像由 28×28 像素组成，输出层有分布在二维空间中的 28×28 个神经元，并使用 tanh 激活（逻辑激活的平移版本）确保范围在 $[-1, 1]$。]

作为第一个隐藏层，采用具有 6272（$= 7 times 7 times 128$）个神经元的全连接稠密层，随后重塑为大小为 $7 times 7 times 128$ 的三维张量。接着将其上采样为大小 $14 times 14 times 128$ 的扩展张量#footnote[其详细运算解释从略。我们只呈现其作用，后续留有 TensorFlow 实现。]。再次上采样得到大小 $28 times 28 times 128$ 的另一个扩展张量。最后有一个卷积层输出 28×28 大小的二维神经元。

#fig("3.42", [评论器：一个 4 层 CNN，其中输入大小（真实或伪造图像的维数）为 28×28；第一和第二个隐藏层使用卷积层；最后一层使用稠密层。与生成器不同，这里卷积层的作用是下采样输入。每个隐藏层采用泄漏 ReLU 激活，输出层采用线性激活。], image("../figures/fig-3.42.png", width: 65%))

#lead2([评论器模型])[WGAN 不使用判别器把生成图像分类为真实或伪造，而是用评论器（critic）替换判别器，为给定图像的真实性或伪造性评分。因此这里称之为评论器。作为评论器模型，使用如图 3.42 所示的 4 层 CNN，含三个隐藏层。这里输入大小必须与真实（或伪造）图像相同，因此应为 28×28。在第一个隐藏层中，与生成器操作不同，我们将输入下采样得到大小 14×14 的收缩特征图，独立生成 64 个不同特征图，然后堆叠成大小 $14 times 14 times 64$ 的三维张量。下一层执行类似操作生成另一个大小 $7 times 7 times 64$ 的三维张量。随后将其展平为大小 3136（$= 7 times 7 times 64$）的向量。最后有一个全连接层输出单个神经元，使用线性激活（无激活）。]

#lead2([TensorFlow：生成器模型])[图 3.41 所述生成器模型的 TensorFlow 实现如下：]

#code("from tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Dense\nfrom tensorflow.keras.layers import Reshape\nfrom tensorflow.keras.layers import BatchNormalization\nfrom tensorflow.keras.layers import Conv2D\nfrom tensorflow.keras.layers import Conv2DTranspose\nfrom tensorflow.keras.layers import ReLU\nfrom tensorflow.keras.layers import LeakyReLU\nfrom tensorflow.keras.initializers import RandomNormal\n\nlatent_dim = 50\ninit = RandomNormal(stddev=0.02)\ngenerator=Sequential()\ngenerator.add(Dense(128*7*7,input_dim=latent_dim))\ngenerator.add(LeakyReLU(0.2))\ngenerator.add(Reshape((7,7,128)))\n# upsample to 14*14\ngenerator.add(Conv2DTranspose(128, (4,4), strides=(2,2), padding='same', kernel_initializer = init))\ngenerator.add(BatchNormalization())\ngenerator.add(LeakyReLU(0.2))\n# upsample to 28*28\ngenerator.add(Conv2DTranspose(128, (4,4), strides=(2,2), padding='same', kernel_initializer = init))\ngenerator.add(BatchNormalization())\ngenerator.add(LeakyReLU(0.2))\n# output 28*28*1\ngenerator.add(Conv2D(1, (7,7), activation='tanh', padding='same', kernel_initializer = init))")

这里使用内置类 `Conv2DTranspose` 进行上采样。它有几个关于 `strides`、`padding` 和 `kernel_initializer` 的输入参数，这些都是由我们设计选择的超参数。为避免分散注意，省略所有细节。记住这些只是特定选择。

#lead2([TensorFlow：评论器模型])[与生成器不同，评论器模型意图满足 1-Lipschitz 约束。如前所述，为此采用权重裁剪。具体而言，代码实现依赖如下类：]

#code("from tensorflow.keras import backend\nfrom tensorflow.keras.constraints import Constraint\n\n# clip model weights to a given hypercube\nclass ClipConstraint(Constraint):\n  # set clip value when initialized\n  def __init__(self, clip_value):\n    self.clip_value = clip_value\n  # clip model weights to hypercube\n  def __call__(self, weights):\n    return backend.clip(weights, -self.clip_value, self.clip_value)\n  def get_config(self):\n    return {'clip_value': self.clip_value}")

我们使用内置函数 `backend.clip` 实现权重裁剪 (3.234)。然后可将其用于评论器模型设计。TensorFlow 实现见下：

#code("from tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Flatten\nfrom tensorflow.keras.layers import Dense\nfrom tensorflow.keras.layers import Reshape\nfrom tensorflow.keras.layers import BatchNormalization\nfrom tensorflow.keras.layers import Conv2D\nfrom tensorflow.keras.layers import Conv2DTranspose\nfrom tensorflow.keras.layers import ReLU\nfrom tensorflow.keras.layers import LeakyReLU\nfrom tensorflow.keras.initializers import RandomNormal\n\nin_shape = (28,28,1)\nc = 0.01\ninit = RandomNormal(stddev=0.02)\nconst = ClipConstraint(c)\ncritic=Sequential()\n# downsample to 14*14\ncritic.add(Conv2D(64,(4,4),strides=(2,2),padding='same', kernel_initializer=init, kernel_constraint=const, input_shape = in_shape))\ncritic.add(BatchNormalization())\ncritic.add(LeakyReLU(0.2))\n# downsample to 7*7\ncritic.add(Conv2D(64,(4,4),strides=(2,2),padding='same', kernel_initializer=init, kernel_constraint=const, input_shape = in_shape))\ncritic.add(BatchNormalization())\ncritic.add(LeakyReLU(0.2))\n# scoring, linear activation\ncritic.add(Flatten())\ncritic.add(Dense(1))")

这里与 WGAN 论文一样使用 $c = 0.01$ 作为裁剪值，并在 `Conv2D` 中使用 `ClipConstraint(c)` 作为参数应用权重裁剪。

#lead2([TensorFlow：生成器输入])[作为生成器输入，使用具有高斯分布的随机信号。具体使用：]

#eq([$ x in RR^("latent dim") tilde cal(N)(0, I_"latent dim"). $])

#pit([], [以下是在 TensorFlow 中生成高斯随机信号的方式：])

#code("from tensorflow.random import normal\nx = normal([batch_size,latent_dim])")

#lead2([TensorFlow：生成器与评论器的优化器])[我们使用 RMSprop 优化器，学习率 `lr=0.00005`，默认选择 $beta = 0.9$。可以通过内置类 `RMSprop` 轻松实现：]

#code("from tensorflow.keras.optimizers import RMSprop\nopt = RMSprop(lr=0.00005)")

现在生成器和评论器的损失函数如何？为回答，考虑 WGAN 优化 (3.233) 的批次版本：

#eqn("3.239", $ min_w max_theta [1/m_B sum_(i in B) psi_theta(y^((i))) - 1/m_B sum_(i in B) psi_theta(G_w(x^((i))))]. $)

考虑到评论器，在目标中取负号，得到等价的最小化问题：

#eq([$ min_theta underbrace(-1/m_B sum_(i in B) psi_theta(y^((i))) + 1/m_B sum_(i in B) psi_theta(G_w(x^((i)))), "评论器损失") $])

其中评论器损失定义为取负版本。以下是评论器损失的实现方式：

#code("from tensorflow.keras import backend\ndef wasserstein_loss(y_true,y_pred):\n  return backend.mean(y_true*y_pred)")

对真实图像，可设 `y_true = -1`，并取相应评论器输出作为 `y_pred`。另一方面，对伪造图像，`y_true = +1`，`y_pred` 应为输入伪造图像得到的评论器输出。

由于 (3.239) 中 $psi_theta(y^((i)))$ 与生成器权重 $w$ 无关，生成器损失为：

#eq([$ min_w underbrace(-1/m_B sum_(i in B) psi_theta(G_w(x^((i)))), "生成器损失"). $])

因此也可以通过上面定义的类 `wasserstein_loss` 实现。这里 `y_true` 应始终设为 $-1$，`y_pred` 应为输入伪造图像得到的评论器输出。

综合考虑以上所有内容，可以如下编译生成器和评论器：

#code("from tensorflow.keras.layers import Input\nfrom tensorflow.keras.models import Model\nfrom tensorflow.keras.optimizers import Adam\nfrom tensorflow.keras.optimizers import RMSprop\nfrom tensorflow.keras import backend\n\nopt = RMSprop(lr=0.00005)\ndef wasserstein_loss(y_true,y_pred):\n  return backend.mean(y_true*y_pred)\ncritic.compile(loss=wasserstein_loss, optimizer=opt)\ncritic.trainable = False\ngan_input = Input(shape=(latent_dim,))\nx = generator(inputs=gan_input)\noutput = critic(x)\ngan = Model(gan_input, output)\ngan.compile(loss=wasserstein_loss, optimizer=opt)")

#lead2([TensorFlow：获取批次])[由于使用大小为 `batch_size` 的批次，提供如下将数据分段为批次的代码：]

#code("import numpy as np\ndef get_batches(data, batch_size):\n  batches = []\n  for i in range(int(data.shape[0] // batch_size)):\n    batch = data[i*batch_size:(i+1)*batch_size]\n    batches.append(batch)\n  return np.asarray(batches)")

#lead2([TensorFlow：训练])[综合上述所有内容，现在可以通过交替梯度下降训练生成器和评论器：]

#code("import numpy as np\nfrom tensorflow.random import normal\nEPOCHS = 50\nk=2 # k:1 alternating gradient descent\nc_losses = []\ng_losses = []\nfor epoch in range(1,EPOCHS + 1):\n  np.random.shuffle(X_train)\n  for i, real_imgs in enumerate(get_batches(X_train, batch_size)):\n    # train critic\n    gen_input = normal([batch_size,latent_dim])\n    gen_imgs = generator.predict(gen_input)\n    real_imgs = real_imgs.reshape(-1,28,28,1)\n    c_input = np.concatenate([real_imgs,gen_imgs])\n    c_label = np.ones(2*batch_size)\n    c_label[:batch_size] = -1\n    c_loss = critic.train_on_batch(c_input,c_label)\n    # train generator\n    if i % k:\n      g_input = normal([batch_size,latent_dim])\n      g_label = - np.ones(batch_size)\n      g_loss = gan.train_on_batch(g_input, g_label)\n    c_losses.append(c_loss)\n    g_losses.append(g_loss)")

#lead("展望")[到目前为止，我们研究了机器学习中出现的若干应用，从逻辑回归、深度学习、无监督学习、GAN 一直到 WGAN。从下一节开始，我们将转向最后一个应用，涉及与优化技巧相关的社会问题：公平机器学习。]
