#import "../template.typ": *

#pset(11)

#prob("11.1", "均等赔率")[在 3.12 节中，我们研究了两个公平概念：（i）差别对待；（ii）差别影响。本题探索该领域出现的另一个突出公平概念：均等赔率（简称 EO）（Hardt et al., 2016）。令 $Z in cal(Z)$ 为敏感属性。令 $Y$ 和 $hat(Y)$ 为真实标签及其预测。]
#li([(a)], [为便于说明，研究 $Z$ 和 $Y$ 为二值的简单设定。令 $tilde(Y) = bold(1)\{hat(Y) >= 0.5\}$。对该设定，EO 定义为：])
#eqs("3.290", $ "EO" := min_(y in \{0, 1\}) min_(z in \{0, 1\}) (P(tilde(Y) = 1 | Y = y, Z = 1 - z))/(P(tilde(Y) = 1 | Y = y, Z = z)). $)
#pit([], [证明 $I(Z; hat(Y) | Y) = 0$ 蕴涵 $"EO" = 1$。])
#li([(b)], [现在假设 $Z$ 和 $Y$ 不一定是二值。条件互信息定义为：])
#eq([$ I(Z; hat(Y) | Y) := "KLD"(P_(hat(Y), Z | Y), P_(hat(Y) | Y) P_(Z | Y)) $])
#pit([], [其中 $P_(hat(Y), Z | Y)$、$P_(hat(Y) | Y)$ 和 $P_(Z | Y)$ 分别表示给定 $Y$ 时 $(hat(Y), Z)$、$hat(Y)$ 和 $Z$ 的条件概率。利用该定义，证明])
#eqs("3.291", $ I(Z; hat(Y) | Y) = sum_(y in cal(Y), hat(y) in hat(cal(Y)), z in cal(Z)) P_(hat(Y), Z, Y)(hat(y), z, y) log(P_(hat(Y), Z | y)(hat(y), z))/(P_(hat(Y) | y)(hat(y))) + H(Z | Y) $)
#pit([], [其中 $P_(hat(Y), Z, Y)$ 表示 $(hat(Y), Z, Y)$ 的联合分布；$P_(hat(Y), Z | y)$ 和 $P_(hat(Y) | y)$ 分别表示给定 $Y = y$ 时 $(hat(Y), Z)$ 和 $hat(Y)$ 的条件分布。])
#li([(c)], [证明])
#eqs("3.292", $ I(Z; hat(Y) | Y) = H(Z | Y) + max_(D(hat(y), z, y) : sum_(z in cal(Z)) D(hat(y), z, y) = 1) sum_(hat(y) in hat(cal(Y)), y in cal(Y), z in cal(Z)) P_(hat(Y), Z, Y)(hat(y), z, y) log D(hat(y), z, y). $)
#li([(d)], [解释如下近似背后的道理：])
#eqs("3.293", $ I(Z; hat(Y) | Y) approx H(Z | Y) + max_(D(hat(y), z, y) : sum_(z in cal(Z)) D(hat(y), z, y) = 1) sum_(i=1)^m 1/m log D(hat(y)^((i)), z^((i)), y^((i))). $)
#li([(e)], [构造一个公平分类器的优化，试图同时最小化预测准确率和 (3.293) 中的近似 $I(Z; hat(Y) | Y)$。用记号 $lambda$ 表示平衡预测准确率与量化公平约束的正则化因子。并画出尊重所构造优化的分类器-判别器架构。])

#prob("11.2", "基于 MI 的公平分类器的一个变体")[令 $Z in \{0, 1\}$ 为二值敏感属性。令 $Y$ 和 $hat(Y)$ 为分类器的真实标签及其预测。令 $tilde(Y) = bold(1)\{hat(Y) >= 0.5\}$。]
#li([(a)], [证明 $I(Z; tilde(Y)) = 0$ 是 $"DI" = 1$ 的充分必要条件。])
#li([(b)], [如题 11.1(d) 所声称，近似 $I(Z; tilde(Y))$。并解释近似背后的道理。])
#li([(c)], [构造一个公平分类器的优化，试图同时最小化预测准确率和上一步得到的近似 $I(Z; tilde(Y))$。用记号 $lambda$ 表示平衡预测准确率与公平约束的正则化因子。并画出尊重所构造优化的分类器-判别器架构。])

#prob("11.3", "基于 MI 的公平分类器的 TensorFlow 实现")[考虑我们在 3.13 和 3.14 节学习的基于 MI 的公平分类器。本题要求你构建一个预测有先前犯罪记录个体再犯分数的简单公平分类器。见图 3.55。分类器（生成器）和判别器采用非常简单的单层神经网络，输出层使用逻辑激活。]
#fig("3.55", [从 $x = (x_1, x_2)$ 预测再犯分数 $hat(y)$。这里 $x_1$ 表示先前犯罪记录数；$x_2$ 表示犯罪类型：轻罪或重罪；$z$ 是白人（$z = 0$）与黑人（$z = 1$）之间的种族类型。], image("../figures/fig-3.55.svg", width: 55%))
#li([(a)], [（不公平数据集合成）解释如下代码中不公平数据集如何生成：])
#code("import numpy as np\nn_samples = 2000\np = 0.8\n# numbers of positive and negative examples\nn_Y1 = int(n_samples*0.5)\nn_Y0 = n_samples - n_Y1\n# generate positive samples\nY1 = np.ones(n_Y1)\nX1 = np.random.normal(loc=[1,1],scale=0.5, size=(n_Y1,2))\nZ1 = np.random.binomial(1,p,size=(n_Y1,))\n# generate negative samples\nY0 = np.zeros(n_Y0)\nX0 = np.random.normal(loc=[-1,-1],scale=0.5, size=(n_Y0,2))\nZ0 = np.random.binomial(1,1-p,size=(n_Y0,))\n# merge\nY = np.concatenate((Y1,Y0))\nX = np.concatenate((X1,X0))\nZ = np.concatenate((Z1,Z0))\nY = Y.astype(np.float32)\nX = X.astype(np.float32)\nZ = Z.astype(np.float32)\n# shuffle and split into train & test data\nshuffle = np.random.permutation(n_samples)\nX_train = X[shuffle][:int(n_samples*0.8)]\nY_train = Y[shuffle][:int(n_samples*0.8)]\nZ_train = Z[shuffle][:int(n_samples*0.8)]\nX_test = X[shuffle][int(n_samples*0.8):]\nY_test = X[shuffle][int(n_samples*0.8):]\nZ_test = X[shuffle][int(n_samples*0.8):]")
#li([(b)], [（数据可视化）使用如下代码或其他方式，在 (a) 中生成的整个数据点中绘制随机抽取的数据点（比如 200 个随机点）。])
#code("import matplotlib.pyplot as plt\nn_s = 200\nXs = X_train[:n_s]\nYs = Y_train[:n_s]\nZs = Z_train[:n_s]\nX_Z0 = Xs[Zs==0.0]\nX_Z1 = Xs[Zs==1.0]\nY_Z0 = Ys[Zs==0.0]\nY_Z1 = Ys[Zs==1.0]\nplt.figure(figsize=(14,10))\nplt.scatter(X_Z0[Y_Z0==1.0][:,0], X_Z0[Y_Z0==1.0][:,1], color='red',marker='o',facecolors='none', s=120, linewidth=1.5, label='White reoffend')\nplt.scatter(X_Z0[Y_Z0==0.0][:,0], X_Z0[Y_Z0==0.0][:,1], color='blue',marker='o',facecolors='none', s=120, linewidth=1.5, label='White non-reoffend')\nplt.scatter(X_Z1[Y_Z1==1.0][:,0], X_Z1[Y_Z1==1.0][:,1], color='red',marker='o',facecolors='black', s=120, linewidth=1.5, label='Black reoffend')\nplt.scatter(X_Z1[Y_Z1==0.0][:,0], X_Z1[Y_Z1==0.0][:,1], color='blue',marker='o',facecolors='black', s=120, linewidth=1.5, label='Black non-reoffend')\nplt.legend(fontsize=16)")
#li([(c)], [（分类器与判别器）为如下代码实现的分类器和判别器画出框图：])
#code("from tensorflow.keras.models import Sequential\nfrom tensorflow.keras.layers import Dense\nclassifier=Sequential()\nclassifier.add(Dense(1,input_dim=2, activation='sigmoid'))\ndiscriminator=Sequential()\ndiscriminator.add(Dense(1,input_dim=1, activation='sigmoid'))")
#li([(d)], [（优化器与损失函数）解释如下代码中判别器和分类器的优化器与损失函数如何实现。并为名为 `gan` 的 GAN 模型画出框图。])
#code("from tensorflow.keras.layers import Input\nfrom tensorflow.keras.models import Model\nfrom tensorflow.keras.optimizers import Adam\nfrom tensorflow.keras.optimizers import SGD\nfrom tensorflow.keras.losses import BinaryCrossentropy\nfrom tensorflow.keras.layers import Concatenate\nc_opt=Adam(learning_rate=0.005,beta_1=0.9,beta_2=0.999)\nd_opt=SGD(learning_rate=0.005)\ndef d_loss(y_true,y_pred):\n  CE_loss = BinaryCrossentropy(from_logits=False)\n  lamb = 0.1\n  return lamb*CE_loss(y_pred,y_true)\ndiscriminator.compile(loss=d_loss, optimizer=d_opt)\ndef c_loss(y_true,y_pred):\n  CE_loss = BinaryCrossentropy(from_logits=False)\n  lamb = 0.1\n  p_loss = CE_loss(y_pred[:,0],y_true[:,0])\n  f_loss = CE_loss(y_pred[:,1],y_true[:,1])\n  return (1-lamb)*p_loss - lamb*f_loss\ndiscriminator.trainable = False\ngan_input = Input(shape=(2,))\nGx = classifier(inputs=gan_input)\nDGx = discriminator(Gx)\noutput = Concatenate()([Gx,DGx])\ngan = Model(gan_input, output)\ngan.compile(loss=c_loss, optimizer=c_opt)")
#li([(e)], [（训练）解释如下代码中分类器和判别器如何训练：])
#code("import numpy as np\nEPOCHS = 400\nk=2 # k:1 alternating gradient descent\nc_losses = []\nd_losses = []\nfor epoch in range(1,EPOCHS+1):\n  # train discriminator\n  d_input = classifier.predict(X_train)\n  d_label = Z_train\n  d_loss = discriminator.train_on_batch(d_input,d_label)\n  # train classifier\n  if epoch % k == 0:\n    c_label = np.zeros((len(Y_train),2))\n    c_label[:,0] = Y_train\n    c_label[:,1] = Z_train\n    c_loss = gan.train_on_batch(X_train,c_label)\n  c_losses.append(c_loss)\n  d_losses.append(d_loss)")
#li([(f)], [（评估）假设用 (e) 中代码以 `EPOCHS=400` 训练分类器和判别器。通过让 $lambda$ 从 0 到 1 扫描，画出测试准确率与 DI 之间的权衡性能。同时附上 Python 脚本。])
