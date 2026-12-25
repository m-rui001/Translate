#import "../template.typ": *

#sec("3.5", "深度学习：TensorFlow 实现")

#lead("回顾")[到目前为止，我们在监督学习背景下构造了基于 DNN 的优化问题：]

#eqn("3.69", $ min_w sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) $)

#pit([], [其中 $y^((i))$ 表示第 $i$ 个样例的标签；$hat(y)$ 表示 DNN 的预测器输出（通常是逻辑函数的输出）；$ell_"CE"(y, hat(y)) = -y log hat(y) - (1 - y) log(1 - hat(y))$。我们证明了交叉熵损失 $ell_"CE"(dot, dot)$ 在最大化似然的意义下是最优损失函数。我们还了解到，在许多感兴趣的设定中，DNN 的优化问题没有虚假局部极小值，尽管问题高度非凸。这促使我们对这类问题使用梯度下降。最后，我们研究了一种高效计算梯度的方法：反向传播，简称 backprop。])

#lead("内容提要")[本节将在简单分类器背景下研究如何通过软件工具实现该算法。首先研究我们关注的简单分类器设定是什么；然后研究关于该分类器的四个实现细节：（i）用于训练和测试的数据集；（ii）DNN 模型与 ReLU 激活；（iii）Softmax：逻辑激活对多类（多于两类）的自然推广；（iv）Adam：实践中广泛使用的梯度下降高级版本（Kingma and Ba, 2014）。最后学习如何通过一个突出的深度学习框架 TensorFlow 为分类器编程。更具体地说，我们将采用与 TensorFlow 完全集成的高级编程语言 Keras。]

#lead2([手写数字分类])[我们将聚焦用于实现练习的简单分类器是手写数字分类器，其任务是从手写图像中识别数字；见图 3.24。图中示例展示了一张数字 2 的图像被正确识别。]

#fig("3.24", [手写数字分类。], image("../figures/fig-3.24.svg", width: 55%))

#fig("3.25", [MNIST 数据集：输入图像为 28×28 像素，每个像素表示从 0（白色）到 1（黑色）的强度；每个大小为 1 的标签取 0 到 9 的 10 类之一。], image("../figures/fig-3.25.svg", width: 60%))

为训练模型，我们采用一个流行数据集，称为 MNIST（Modified National Institute of Standards and Technology）数据集。它通过重新混合 NIST 原始数据集中的样例创建，因此提出了这个命名。它由深度学习先驱之一 Yann LeCun 准备。它包含 $m = 60,000$ 张训练图像和 $m_"test" = 10,000$ 张测试图像。每张图像，比如 $x^((i))$，由 $28 times 28$ 个像素组成，每个像素表示从 0（白）到 1（黑）的灰度级。它还附带相应标签，比如 $y^((i))$，取 10 类之一 $y^((i)) in \{0, 1, ..., 9\}$。见图 3.25。

#fig("3.26", [两层全连接神经网络，其中输入大小为 $28 times 28 = 784$，隐藏神经元数为 500，类别数为 10。隐藏层采用 ReLU 激活，输出层采用 softmax 激活；细节见图 3.27。], image("../figures/fig-3.26.svg", width: 60%))

#lead2([深度神经网络模型])[作为模型，我们采用如图 3.26 所示的简单两层 DNN。如前所述，隐藏层激活函数选择的经验法则是使用 ReLU：$"ReLU"(x) = max(0, x)$。因此这里采用它。]

#lead2([输出层的 Softmax 激活])[到目前为止我们考虑的是二分类器，因此在输出层采用相应激活函数：逻辑函数。然而，在我们的数字分类器中共有 10 个类别，因此逻辑函数不能直接应用。逻辑函数对一般多类分类器的一种自然推广是采用其广义版本，称为 softmax。其运算见图 3.27。]

#fig("3.27", [输出层的 Softmax 激活。它是面向 2 类情形的逻辑激活的自然推广。], image("../figures/fig-3.27.svg", width: 42%))

令 $z$ 为神经网络中激活前最后一层的输出：

#eqn("3.70", $ z := [z_1, z_2, ..., z_c]^T in RR^c $)

#pit([], [其中 $c$ 表示类别数。softmax 函数定义为：])

#eqn("3.71", $ hat(y)_j := ["softmax"(z)]_j = e^(z_j)/(sum_(k=1)^c e^(z_k)), quad j in \{1, 2, ..., c\}. $)

#pit([], [注意这是逻辑函数的自然推广：当 $c = 2$ 时，])

#eqn("3.72", $ hat(y)_1 := ["softmax"(z)]_1 = e^(z_1)/(e^(z_1) + e^(z_2)) = 1/(1 + e^(-(z_1 - z_2))) = sigma(z_1 - z_2) $)

#pit([], [其中 $sigma(dot)$ 是逻辑函数。将 $z_1 - z_2$ 看作二分类器输出 $hat(y)$，这恰好与逻辑函数一致。])

这里 $hat(y)_i$ 可以解释为第 $i$ 个样例属于类别 $i$ 的概率。因此，与二分类器一样，可能希望假设：

#eqn("3.73", $ hat(y)_i = P(y = [0, ..., underbrace(1, "第" i "个位置"), ..., 0]^T | x), quad i in \{1, ..., c\}. $)

#pit([], [如你所料，在这个假设下可以验证最优损失函数（在最大化似然的意义下）仍然是交叉熵损失：])

#eq([$ ell^*(y, hat(y)) = ell_"CE"(y, hat(y)) = sum_(j=1)^c -y_j log hat(y)_j $])

#pit([], [其中 $y$ 表示独热向量类型的标签。例如，当 $"label" = 2$ 且 $c = 10$ 时，$y$ 取：])

#eq([$ y = mat(delim: "[", 0; 0; 1; 0; 0; 0; 0; 0; 0; 0) $])

其证明与二分类器中的证明几乎相同。因此省略证明，你将在题 8.2 中有机会证明。由于上述原因，softmax 激活已被该领域许多分类器广泛使用。因此我们也在数字分类器中采用这一传统函数。

#lead2([Adam 优化器])[下面讨论我们将在设定中采用的一种具体算法。如前所述，我们将使用梯度下降的高级版本——Adam 优化器。为看清优化器如何运行，先回顾朴素梯度下降：]

#eq([$ w^((t+1)) arrow.l w^((t)) - alpha nabla J(w^((t))) $])

#pit([], [其中 $w^((t))$ 表示第 $t$ 次迭代的估计权重，$alpha$ 表示学习率。注意权重更新仅依赖当前梯度，体现在 $nabla J(w^((t)))$ 中。因此，如果 $nabla J(w^((t)))$ 在迭代间波动过大，权重更新会显著振荡，从而导致训练不稳定。])

为解决这一问题，人们常使用一种利用过去梯度来稳定训练的变体算法，即 Adam 优化器。

Adam 的工作方式如下。权重更新改为如下公式：

#eqn("3.74", $ w^((t+1)) = w^((t)) + alpha m^((t))/(sqrt(s^((t)) + epsilon)) $)

#pit([], [其中 $m^((t))$ 表示当前和过去梯度的加权平均：])

#eqn("3.75", $ m^((t)) = 1/(1 - beta_1^t) [beta_1 m^((t-1)) - (1 - beta_1) nabla J(w^((t)))]. $)

#pit([], [这里 $beta_1 in [0, 1]$ 是刻画过去梯度权重的超参数，因此称为*动量*。所以记号 $m$ 代表 momentum。前面的因子 $1/(1 - beta_1^t)$ 用于在初始迭代（$t$ 较小）稳定训练。详细道理见题 8.9。])

$s^((t))$ 是归一化因子，使 $nabla J(w^((t)))$ 的影响在 $t$ 上几乎恒定。当 $nabla J(w^((t)))$ 太大或太小时，幅度上可能有显著不同的缩放。与 $m^((t))$ 类似，$s^((t))$ 定义为当前值和过去值的加权平均：

#eqn("3.76", $ s^((t)) = 1/(1 - beta_2^t) [beta_2 s^((t-1)) - (1 - beta_2)(nabla J(w^((t))))^2] $)

#pit([], [其中 $beta_2 in [0, 1]$ 表示刻画过去值权重的另一个超参数，$s$ 代表 square。])

注意 $w^((t))$、$m^((t))$ 和 $s^((t))$ 的维数相同。因此上述所有运算（包括 (3.74) 中的除法和 (3.76) 中的平方）都是逐分量的。在 (3.74) 中，$epsilon$ 是为避免实践中除以 0 而引入的极小值（通常为 $10^(-8)$）。

#lead2([TensorFlow：MNIST 数据加载])[下面研究如何为已讨论的简单数字分类器进行 TensorFlow 编程。首先是 MNIST 数据加载。MNIST 是非常著名的数据集，因此由子库 `tensorflow.keras.datasets` 提供。而且训练和测试数据集已经以适当比例在其中划分好，我们无需担心如何划分。导入 MNIST 只需编写：]

#code("from tensorflow.keras.datasets import mnist

(X_train, y_train), (X_test, y_test) = mnist.load_data()

X_train = X_train/255.

X_test = X_test/255.")

#pit([], [这里将输入（`X_train` 或 `X_test`）除以其最大值 255 以进行归一化。这个过程通常作为数据预处理的一部分。])

#lead2([TensorFlow：两层 DNN])[为实现图 3.26 所示的简单 DNN，我们依赖两个主要包：]

#li([（i）], [`tensorflow.keras.models`；])
#li([（ii）], [`tensorflow.keras.layers`。])

`models` 包包含关于神经网络本身的若干功能。一个主要模块是 `Sequential`，它是一个神经网络实体，可以描述为层的线性堆叠。`layers` 包包含构成神经网络的许多元素，例如全连接稠密层和激活函数。二者使我们能够容易地构建图 3.26 所示的模型。

#code("from tensorflow.keras.models import Sequential

from tensorflow.keras.layers import Dense, Flatten

model = Sequential()

model.add(Flatten(input_shape=(28,28)))

model.add(Dense(500, activation='relu'))

model.add(Dense(10, activation='softmax'))")

这里 `Flatten` 是一个实体，表示从高维对象（如二维矩阵）展开得到的向量。本例中，大小为 28×28 的数字图像被展平为大小 $784 (= 28 times 28)$ 的向量。`add()` 是用于把感兴趣的层附加到顺序模型中最后部分的方法。`Dense` 指全连接层。输入大小由顺序模型中它将附加到的上一部分自动确定，因此唯一需要指定的是输出神经元数。本例中，500 指隐藏神经元数。我们还可以通过另一个参数设置激活函数，如 `activation='relu'`。输出层有 10 个神经元（与类别数一致）和 softmax 激活。

#lead2([TensorFlow：训练模型])[为进行训练，首先需要设置要采用的算法（优化器）。这里使用 Adam 优化器。如前所述，Adam 有三个关键超参数：（i）学习率 $alpha$；（ii）$beta_1$（刻画过去梯度的权重）；（iii）$beta_2$（表示过去梯度平方的权重）。默认选择为 $(alpha, beta_1, beta_2) = (0.001, 0.9, 0.999)$。因此如果没有指定，就会设置这些值。]

还需要指定损失函数。这里采用最优损失函数：交叉熵损失。训练和测试期间要查看的性能指标也可以指定，常用指标之一是准确率。可以通过另一个方法 `compile` 设置所有这些：

#code("model.compile(optimizer='adam',

loss='sparse_categorical_crossentropy',

metrics=['acc'])")

这里选项 `optimizer='adam'` 设置学习率和 beta 的默认选择。若要手动选择，首先定义：

#code("opt=tensorflow.keras.optimizers.Adam(

learning_rate=0.01,

beta_1 = 0.92,

beta_2 = 0.992)")

然后把上面的选项替换为 `optimizer=opt`。选项 `loss='sparse_categorical_crossentropy'` 表示使用交叉熵损失。

现在可以训练 MNIST 数据上的模型。训练期间，我们常用全部样例的一部分来计算损失函数的梯度，这一部分称为*批次*（batch）。还有两个术语：*步*（step）指仅跨越单个批次中样例的损失计算过程；*轮*（epoch）指与所有样例相关的整个过程。实验中我们使用批次大小 64 和轮数 20：

#code("model.fit(X_train, y_train, batch_size=64, epochs=20)")

#lead2([TensorFlow：测试训练好的模型])[为进行测试，首先需要从模型输出进行预测。为此使用 `predict()` 函数：]

#code("model.predict(X_test).argmax(1)")

这里 `argmax(1)` 返回 10 个类别中 softmax 输出最高的类别。为评估测试准确率，使用 `evaluate()` 函数：

#code("model.evaluate(X_test, y_test)")

#lead("展望")[这是监督学习部分的结尾。可能还有更多你感兴趣的内容，但由于其他话题的兴趣，我们在此停下。显然我们无法覆盖所有内容。如果你对监督学习有更多兴趣，建议你参加网上提供的许多有用深度学习课程，例如 Coursera。]

下一节将转向优化的另一个应用：无监督学习。具体而言，我们将聚焦于一种流行的无监督学习机器学习框架，称为生成对抗网络（简称 GAN）（Goodfellow et al., 2014）。事实证明，我们在第二部分学习的对偶定理对理解 GAN 起着关键作用。从下一节开始将详细讨论。
