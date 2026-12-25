#import "../template.typ": *

#appendix("C", "TensorFlow 与 Keras 基础", "TensorFlow and Keras Basics")

#lead("内容提要")[我们在第三部分学习的一个机器学习应用是深度学习。深度学习是一种以深度神经网络（DNN）作为感兴趣预测模块基本模型的学习方法。有许多流行软件工具可简化深度学习实现，这类工具称为机器学习框架或应用编程接口（API）。例子包括 TensorFlow、Keras、PyTorch、DL4J、Caffe 和 mxnet。这些框架各有优缺点，取决于我们在设计深度学习模型时追求什么，如良好易用性、快速训练、功能性、分布式训练中的高可扩展性。本书着眼于易用性，因此研究最高级 API——Keras，聚焦于快速用户实验。Keras API 使我们能够以很少步骤从想法走向实现。本附录将介绍关于 Keras 的四个非常基础的内容。事实上，Keras 与 TensorFlow 完全集成，意味着 Keras 随 TensorFlow 安装完全打包。因此第一部分将学习如何安装 TensorFlow。深度学习实现需要三个关键过程：（i）准备和处理数据；（ii）构建神经网络模型；（iii）训练模型并测试训练好的模型。因此第二部分将介绍 Keras 提供的简便数据处理方式；然后研究如何基于包括 `keras.models` 和 `keras.layers` 在内的流行包构建神经网络模型；最后研究如何相应训练/测试模型。为便于说明，将通过一个简单例子演示整个过程。]

#lead2([安装])[使用 Keras 需要安装 TensorFlow 包。安装过程非常简单：]

#code("pip install tensorflow")

TensorFlow 2 提供完全支持 Keras 的包，因此需要高于 19.0 的 pip 版本（macOS 需高于 20.3）。可能需要通过 `pip install --upgrade pip` 安装最新 pip。要确认是否成功安装，可以尝试如下导入 keras：

#code("from tensorflow import keras")

没有任何错误即可使用。若遇到任何错误，可参阅安装指南：`https://www.tensorflow.org/install`。

#fig("C.1", [手写数字分类。], image("../figures/fig-C.1.svg", width: 45%))

#lead2([一个简单的关注任务])[为说明如何使用 Keras，我们聚焦一个简单任务：手写数字分类，其目标是从手写图像中识别数字。样例图像见图 C.1，图中展示了一张数字 2 的图像被正确识别。]

#lead2([准备与处理数据])[有一个与数字分类任务相关的流行数据集，即 MNIST（Modified National Institute of Standards and Technology）数据集。它包含 $m = 60,000$ 张训练图像和 $m_"test" = 10,000$ 张测试图像。每张图像，比如 $x^((i))$，由 $28 times 28$ 个像素组成，每个像素表示从 0（白）到 1（黑）的灰度级；还附带相应标签，比如 $y^((i))$，取 10 类之一 $y^((i)) in \{0, 1, ..., 9\}$。见图 C.2。]

#fig("C.2", [MNIST 数据集：输入图像为 28×28 像素，每个像素表示从 0（白色）到 1（黑色）的强度；每个大小为 1 的标签取 0 到 9 的 10 类之一。], image("../figures/fig-C.2.svg", width: 40%))

Keras 的一大好处是此类流行数据集（包括 MNIST）存储在子库 `keras.datasets` 中。而且训练和测试数据集已经以适当比例划分好，因此无需担心如何划分。导入 MNIST 只需编写：

#code("from tensorflow.keras.datasets import mnist\n(X_train, y_train), (X_test, y_test) = mnist.load_data()\nX_train = X_train/255.\nX_test = X_test/255.")

这里将输入（`X_train` 或 `X_test`）除以其最大值 255 以进行归一化，这通常作为数据预处理的一部分。如果 `keras.datasets` 不提供感兴趣的数据集，需要了解一些数据预处理技巧，通常要求使用另一个流行库 pandas，它特别有助于处理 `.csv` 文件。更多信息可参阅 `https://pandas.pydata.org/`。

对于数据可视化，使用 `matplotlib.pyplot`。下面是一个绘制样例图像的简单代码：

#code("import matplotlib.pyplot as plt\nplt.imshow(X_train[0], cmap = 'gray_r')\nplt.colorbar()\nplt.title('{}'.format(y_train[0], fontsize=30))")

#fig("C.3", [MNIST 数据集中的样例图像。], image("../figures/fig-C.3.svg", width: 42%))

输出见图 C.3。这里选项 `cmap = 'gray_r'` 用于启用白色背景和黑色字符；使用 `cmap = 'gray'` 得到翻转版本，即黑色背景白色字符。`colorbar()` 函数在右侧显示颜色条，如图 C.3 所示。

也可以在一张图中绘制多张图像。下面是显示 60 张图像的示例：

#code("num_of_images = 60\nfor index in range(1,num_of_images+1):\n  plt.subplot(6,10, index)\n  plt.axis('off')\n  plt.imshow(X_train[index], cmap = 'gray_r')")

输出见图 C.4。

#fig("C.4", [在单张图中绘制多个图像样本。], image("../figures/fig-C.4.svg", width: 55%))

#lead2([构建神经网络模型])[下面采用我们在 3.3 和 3.4 节学习的两层神经网络，具体引入一个含 500 个神经元的隐藏层。网络架构示意见图 C.5。正如 3.4 节所学，隐藏层采用 ReLU 激活，输出层采用 softmax 激活。]

#fig("C.5", [两层全连接神经网络，其中输入大小为 $28 times 28 = 784$，隐藏神经元数为 500，类别数为 10。隐藏层采用 ReLU 激活，输出层采用 softmax 激活。], image("../figures/fig-C.5.svg", width: 60%))

Keras 包含两个主要包：

#li([（i）], [`tensorflow.keras.models`；])
#li([（ii）], [`tensorflow.keras.layers`。])

`models` 包包含关于神经网络本身的若干功能。一个主要模块是 `Sequential`，它是一个神经网络实体，可描述为层的线性堆叠。`layers` 包包含构成神经网络的许多元素，例如全连接稠密层和激活函数。二者使我们能够容易地构建图 C.5 所示模型。

#code("from tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Dense, Flatten\nmodel = Sequential()\nmodel.add(Flatten(input_shape=(28,28)))\nmodel.add(Dense(500, activation='relu'))\nmodel.add(Dense(10, activation='softmax'))\nmodel.summary()")

`summary()` 输出如下：

#code("Model: \"sequential_1\"\nLayer (type)         Output Shape       Param #\nflatten (Flatten)    (None, 784)        0\ndense (Dense)        (None, 500)        392500\ndense_1 (Dense)      (None, 10)         5010\nTotal params: 397,510\nTrainable params: 397,510\nNon-trainable params: 0")

这里 `Flatten` 是一个实体，表示从高维对象（如二维矩阵）展开得到的向量。本例中大小为 28×28 的数字图像被展平为大小 $784 (= 28 times 28)$ 的向量。`add` 是用于把感兴趣的层附加到顺序模型最后部分的方法。`Dense` 指全连接层；输入大小由顺序模型中它将附加到的上一部分自动确定，因此唯一需要指定的是输出神经元数。本例中 500 指隐藏神经元数。也可以通过另一个参数设置激活函数，如 `activation='relu'`。输出层有 10 个神经元（与类别数一致）和 softmax 激活（表示输出属于某一类别的概率）。`summary()` 方法列出所有层，指定大小和相关参数数。

#lead2([训练模型])[为训练，首先需要设置要采用的算法（优化器）。我们经常使用的一种流行算法是梯度下降，但这里使用在 3.5 节也学过的其高级版本，即 Adam 优化器。Adam 优化器可以看作梯度下降的聪明调整，使训练更稳定。如前所述，Adam 有三个关键超参数：（i）学习率 $alpha$；（ii）$beta_1$（刻画过去梯度的权重）；（iii）$beta_2$（表示过去梯度平方的权重）。默认选择为 $(alpha, beta_1, beta_2) = (0.001, 0.9, 0.999)$，因此如果没有指定就设置这些值。]

还需要指定损失函数。正如 3.2 节（以及题 8.2 对多于两类的推广）所学，在最大化似然意义下的最优选择是交叉熵。训练和测试期间要查看的性能指标也可以指定，常用指标之一是准确率。可以通过另一个方法 `compile` 设置所有这些：

#code("model.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['acc'])")

这里选项 `optimizer='adam'` 设置学习率和 beta 的默认选择。若要手动选择，首先定义：

#code("opt=tensorflow.keras.optimizers.Adam(\nlearning_rate=0.01,\nbeta_1 = 0.92,\nbeta_2 = 0.992)")

然后把上面的选项替换为 `optimizer=opt`。选项 `loss='sparse_categorical_crossentropy'` 表示使用交叉熵损失。

现在可以训练 MNIST 数据上的模型。训练期间常使用全部样例的一部分来计算损失函数的梯度，这一部分称为*批次*；另外还有两个术语：*步*（step）指仅跨越单个批次中样例的损失计算过程；*轮*（epoch）指与所有样例相关的整个过程。实验中我们使用批次大小 64 和轮数 20：

#code("history = model.fit(X_train, y_train, batch_size=64, epochs=20)")

`fit()` 的一个好处是它返回训练期间收集的指标字典，可以通过如下方式检查：

#code("print(history.history.keys())\n# dict_keys(['loss', 'acc'])")

利用这些数据，也可以绘制准确率随轮数变化的曲线：

#code("plt.plot(history.history['acc'])\nplt.title('model accuracy')\nplt.xlabel('epoch')\nplt.ylabel('accuracy')")

#fig("C.6", [准确率随轮数变化。], image("../figures/fig-C.6.svg", width: 52%))

#lead2([测试训练好的模型])[为测试，首先需要从模型输出进行预测。为此使用 `predict()` 函数：]

#code("model.predict(X_test).argmax(1)\n# array([7, 2, 1, ..., 4, 5, 6], dtype=int64)")

这里 `argmax(1)` 返回 10 个类别中 softmax 输出最高的类别。为评估测试准确率，使用 `evaluate()` 函数：

#code("model.evaluate(X_test, y_test)\n# [0.10007859766483307, 0.9847000241279602]")

#lead2([保存与加载])[保存训练好的模型并在以后加载非常简单：]

#code("model.save('saved_classifier')\nimport tensorflow\nloaded_model = tensorflow.keras.models.load_model('saved_classifier')")
