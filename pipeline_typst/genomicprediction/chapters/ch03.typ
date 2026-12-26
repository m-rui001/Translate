// 第 3 章  Elements for Building Supervised Statistical Machine Learning Models
// 自动生成，请勿手改；修改 translated/ch03_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 3 章　构建监督统计机器学习模型的要素

== 3.1　线性多元回归模型的定义

线性多元回归模型（LMRM）是研究两个或多个解释变量（输入，机器学习文献中称为特征）（$bold(X)$）与响应条件期望 $E(Y | X)$ 之间线性关系的有用工具。由于它简单、拟合充分且结果易于解释，一直是研究变量之间关联最流行的技术之一。具体而言，就后一项任务来说，它是研究更高级的关联与预测方法（James et al. 2013）的一种有用途径，也是理想的（自然的）起点。

在本章中，我们回顾拟合线性回归模型的主要概念和方法。

== 3.2　用普通最小二乘（OLS）方法拟合线性多元回归模型

在一般背景下，我们有协变量向量 $bold(X) = (X_1, dots, X_p)^("T")$，并希望利用这些信息来预测或解释该变量如何影响实值响应 $Y$。线性多元回归模型假定关系为

#eqn("3.1")[$ Y = beta_0 + sum_(j = 1)^p X_j beta_j + epsilon.alt \, $]

其中 $epsilon.alt$ 是均值为 0 的随机误差，$E(epsilon.alt) = 0$，且与 $bold(X)$ 独立。模型中引入该误差，是为了捕捉测量误差以及其他未登记的、可能有助于解释平均响应的解释变量的效应。于是，该模型的条件均值为 $E(Y | X) = beta_0 + sum_(j = 1)^p X_j beta_j$，而给定 $X$ 时 $Y$ 的条件分布只受 $X$ 信息的影响。

为了估计参数 $beta = (beta_0, beta_1, dots, beta_p)^("T")$，我们通常有一组数据 $(bold(x)_i^("T"), y_i)$，$i = 1, dots, n$，常称为训练数据，其中 $bold(x)_i = (x_(i 1), dots, x_(i p))^("T")$ 是特征测量向量，$y_i$ 是第 $i$ 个抽样个体对应的响应测量。估计 $beta$ 最常用的方法是最小二乘法（OLS），即取使残差平方和最小的 $beta$ 值，残差平方和定义为

#eqn(none)[$ "RSS" (bold(beta)) = sum_(i = 1)^n (y_i - beta_0 - bold(x)_i^("T") bold(beta)_0)^2 = (bold(y) - bold(X) bold(beta))^("T") (bold(y) - bold(X) bold(beta)) \, $]

其中 $beta_0 = (beta_1, dots, beta_p)^("T")$，$bold(y) = (y_1, dots, y_n)^("T")$ 是包含所有个体响应值的向量，$bold(X)$ 是 $n times (p + 1)$ 矩阵，包含所有个体被测特征的信息，并在第一项中包含截距：

#eqn(none)[$ bold(X) = mat(delim: "[", 1, x_11, dots.h.c, x_(1 p);  dots.v, dots.v, dots.v, dots.v;  1, x_(n 1), dots.h.c, x_(n p)) . $]

如果 $bold(X)$ 矩阵具有满列秩，则通过对残差平方和关于 $beta$ 系数求导，可以找到使 $"RSS"(beta)$ 最小的 $beta$ 参数集合：

#eqn(none)[$ frac("RSS" (bold(beta)), partial bold(beta)) = frac((bold(y) - bold(X) bold(beta))^("T") (bold(y) - bold(X) bold(beta)), partial bold(beta)) = frac(bold(y)^("T") bold(y) - upright(bold(2)) bold(y)^("T") bold(X) bold(beta) + bold(beta)^("T") (bold(X)^("T") bold(X)) bold(beta), partial bold(beta)) = upright(bold(2)) [(bold(X)^("T") bold(X)) bold(beta) - bold(X)^("T") bold(Y)] $]

该导数也称为残差平方和的梯度。令残差平方和的梯度为零，就得到正规方程

#eqn(none)[$ (bold(X)^("T") bold(X)) bold(beta) = bold(X)^("T") bold(Y) $]

正规方程的解是唯一的，并给出 $beta$ 的 OLS 估计量：

#eqn(none)[$ hat(bold(beta)) = (bold(X)^("T") bold(X))^(- 1) bold(X)^("T") bold(y) \, $]

其中上标 $-1$ 表示矩阵求逆。

由上述假定，我们可以证明该估计量是无偏的：

#eqn(none)[$ E (hat(bold(beta))) = E [(bold(X)^("T") bold(X))^(- 1) bold(X)^("T") bold(y)] = E [(bold(X)^("T") bold(X))^(- 1) bold(X)^("T") (bold(X) bold(beta) + epsilon)]\
 = E [(bold(X)^("T") bold(X))^(- 1) bold(X)^("T") bold(X) bold(beta)] + (bold(X)^("T") bold(X))^(- 1) bold(X)^("T") E (epsilon) = bold(beta) . $]

并附加观测响应 $y_i$ 互不相关且具有相同方差 $"Var"(y_i) = sigma^2$ 的假设，还可以证明其方差—协方差矩阵为

#eqn(none)[$ "Var" (hat(bold(beta))) = sigma^2 (bold(X)^("T") bold(X))^(- 1) . $]

当输入特征只包含一个变量的信息（$p = 1$）时，所得模型称为简单线性回归，可以很容易地在笛卡尔平面上可视化。当 $p = 2$ 时，上述多元线性回归描述三维空间 $(x_1, x_2, y)$ 中的一个平面。一般而言，该模型的条件期望值在 $p$ 维输入变量空间中定义一个超平面（Montgomery et al. 2012）。

与所有训练个体对应的拟合值为

#eqn(none)[$ hat(bold(y)) = bold(X) hat(bold(beta)) = bold(X) (bold(X)^("T") bold(X))^(- 1) bold(X)^("T") bold(y) = bold(H y) \, $]

其中矩阵 $bold(H) = bold(X) (bold(X)^("T") bold(X))^(-1) bold(X)^("T")$ 通常称为帽子矩阵。这是因为观测响应值向量通过该表达式被映射为拟合值向量（Montgomery et al. 2012），从而给 $bold(y)$ 戴上了“帽子”（Hastie et al. 2009）。类似地，具有特征 $bold(x)$ 的任意个体的预测值可以通过下式获得：

#eqn(none)[$ hat(bold(y))^(*) = bold(x)^(* "T") hat(bold(beta)) \, $]

其中 $bold(x)^(*) = (1, bold(x)^("T"))^("T")$。

共同残差方差 $sigma^2$ 的无偏估计量为

#eqn(none)[$ hat(sigma)^2 = frac(1, n - p - 1) sum_(i = 1)^n (y_i - hat(y)_i)^2\
 = frac(1, n - p - 1) sum_(i = 1)^n e_i^2\
 = frac(1, n - p - 1) bold(e)^("T") bold(e)\
 = frac(1, n - p - 1) (bold(y) - hat(bold(y)))^("T") (bold(y) - hat(bold(y)))\
 = frac(1, n - p - 1) bold(y)^("T") (bold(I)_n - bold(H)) bold(y) \, $]

其中 $e_i = y_i - hat(y)_i$ 称为个体 $i$ 对应的模型残差，$bold(e) = bold(y) - hat(bold(y))$ 是所有残差值的向量，$bold(I)_n$ 是 $n times n$ 单位矩阵。

该模型传统的推断与预测分析假定随机误差 $epsilon.alt$ 服从均值为零、方差为 $sigma^2$ 的正态分布。据此可以证明，$beta$ 系数的 OLS 估计 $hat(bold(beta))$ 是随机向量，服从多元正态分布，其均值向量为 $beta$，方差—协方差矩阵如前所定义（Montgomery et al. 2012；Hastie et al. 2009；Rencher and Schaalje 2008）。下一节将更详细描述的另一个重要事实是：在误差服从高斯分布的假设下，$beta$ 的 OLS 与最大似然估计相同。

我们还可以证明 $(n - p - 1) hat(sigma)^2 / sigma^2$ 与 $hat(bold(beta))$ 独立，并服从自由度为 $n - p - 1$ 的卡方分布。据此以及正态分布和学生 $t$ 分布的性质，可以证明对每个 $j = 0, dots, p$，$T_j = frac(hat(beta)_j - beta_j, sqrt(c_(j j) hat(sigma)^2))$（其中 $c_(j j)$ 是矩阵 $(bold(X)^("T") bold(X))^(-1)$ 的第 $(j + 1, j + 1)$ 个元素）是服从自由度为 $n - p - 1$ 的学生 $t$ 分布的随机变量，即 $T_j tilde t_(n - p - 1)$，其中 $tilde$ 表示“服从……分布”。由此，特定 $beta$ 系数 $beta_j$ 的 $100(1 - alpha)%$ 置信区间为

#eqn(none)[$ hat(beta)_j plus.minus t_(1 - alpha \/ 2 \, thin n - p - 1) sqrt(c_(j j) hat(sigma)^2) \, $]

其中 $t_(alpha, n - p - 1)$ 是自由度为 $n - p - 1$ 的学生 $t$ 分布的 $alpha$ 分位数。类似地，若这些值满足下式，则给出所有 $beta$ 系数 $beta$ 的 $100(1 - alpha)%$ 联合置信域：

#eqn(none)[$ frac((hat(bold(beta)) - bold(beta))^("T") bold(X)^("T") bold(X) (hat(bold(beta)) - bold(beta)), (p + 1) hat(sigma)^2) lt.eq F_(1 - alpha \, thin n - p - 1)^(p + 1) \, $]

其中 $F_(alpha, n - p - 1)^(p + 1)$ 表示 $F$ 分布的 $alpha$ 分位数，其分子和分母自由度分别为 $p + 1$ 和 $n - p - 1$（Rencher and Schaalje 2008）。

类似地，为了检验关于特定 $beta$ 系数的假设 $H_(0 j): beta_j = beta_(j 0)$，可以使用以下规则：若 $T_(j 0) = frac(hat(beta)_j - beta_(j 0), sqrt(c_(j j) hat(sigma)^2))$ 的绝对值“较大”，即若 $|T_(j 0)| > t_(1 - alpha \/ 2, n - p - 1)$，则拒绝 $H_(j 0)$，其中 $alpha$ 是期望的检验水平。更一般地，检验 $H_0: bold(W) beta = bold(w)$（其中 $bold(W)$ 是 $q times (p + 1)$ 矩阵且秩为 $q <= p + 1$）可以使用以下规则：

#eqn(none)[$ "reject" med H_0 med "if" med F = frac(n - p - 1, q) frac((bold(W) bold(beta) - bold(w))^("T") [bold(W) (bold(X)^("T") bold(X))^(- 1) bold(W)^("T")]^(- 1) (bold(W) bold(beta) - bold(w)), hat(sigma)^2) gt.eq F_(1 - alpha \, n - p - 1)^(p + 1) . $]

== 3.3　用最大似然（ML）方法拟合线性多元回归模型

最大似然（ML）估计是估计模型参数的一种更一般且流行的方法（Casella and Berger 2002）。它寻找使所采用模型下样本中观测值“概率”最大的参数值。具体而言，如果 $(bold(x)_i^("T"), y_i)$，$i = 1, dots, n$，是来自式（3.1）具有同方差且不相关误差的多元线性回归模型的一组观测，则该模型中 $beta$ 和 $sigma^2$ 的 MLE，即 $hat(bold(beta))$ 和 $hat(sigma)^2$，定义为

#eqn(none)[$ (hat(bold(beta))^("T") \, hat(sigma)^2) = arg med max_(bold(beta) \, sigma^2) L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) \, $]

其中 $L(beta, sigma^2; bold(y), bold(X))$ 是参数的似然函数，它是观测响应值的概率，但被看作参数的函数：

#eqn(none)[$ L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) = (1 / sqrt(2 pi sigma^2))^n exp [- frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta))^("T") (bold(y) - bold(X) bold(beta))] . $]

于是，$log L(beta, sigma^2; bold(y), bold(X))$ 等于

#eqn(none)[$ log (L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) med) = - n / 2 log (2 pi) - n log (sigma) - frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta))^("T") (bold(y) - bold(X) bold(beta)) $]

为了求 $sigma^2$ 和 $beta$ 的最大值，我们对 $log L(beta, sigma^2; bold(y), bold(X))$ 关于这些参数求导：

#eqn(none)[$ frac(log (L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) med), partial bold(beta)) = [(bold(X)^("T") bold(X)) bold(beta) - bold(X)^("T") bold(Y)] / sigma^2 $]

#eqn(none)[$ frac(log (L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) med), partial sigma^2) = - frac(n, 2 sigma^2) + frac(1, 2 sigma^4) (bold(y) - bold(X) bold(beta))^("T") (bold(y) - bold(X) bold(beta)) $]

现在，令这些导数等于零，并求解关于 $beta$ 和 $sigma^2$ 的方程，得到这些参数的估计为

#eqn(none)[$ hat(bold(beta)) = (bold(X)^("T") bold(X))^(- 1) bold(X)^("T") bold(y) $]

#eqn(none)[$ hat(sigma)^2 = 1 / n (bold(y) - bold(X) hat(bold(beta)))^("T") (bold(y) - bold(X) hat(bold(beta))) . $]

由此可见，对于每个 $sigma^2$ 值，使似然最大的 $beta$ 值与使 $- frac(1, 2 sigma^2) (bold(y) - bold(X) beta)^("T") (bold(y) - bold(X) beta)$ 最大的值相同，而后者又使 $(bold(y) - bold(X) beta)^("T") (bold(y) - bold(X) beta)$ 最小，这恰好是 $beta$ 的 OLS 估计 $hat(bold(beta))$。而当令 $log L(hat(bold(beta)), sigma^2; bold(y), bold(X))$ 关于 $sigma^2$ 的导数等于零并求解时，使 $L(hat(bold(beta)), sigma^2; bold(y), bold(X))$ 最大的 $sigma^2$ 值为 $hat(sigma)^2 = 1 / n (bold(y) - bold(X) hat(bold(beta)))^("T") (bold(y) - bold(X) hat(bold(beta)))$。

最后，有

#eqn(none)[$ L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) lt.eq L (hat(bold(beta)) \, sigma^2 \; bold(y) \, bold(X)) lt.eq L (hat(bold(beta)) \, hat(sigma)^2 \; bold(y) \, bold(X)) $]

由此可知，$beta$ 和 $sigma^2$ 的 MLE 就是 $hat(bold(beta))$ 和 $hat(sigma)^2$，因为可以证明当设计矩阵 $bold(X)$ 具有满列秩时，使似然最大的参数值是唯一的。

== 3.4　用梯度下降（GD）方法拟合线性多元回归模型

最速下降法，也称为梯度下降（GD）法，是一种用于最小化函数 $f$ 的一阶迭代算法。它是统计学习中训练模型（估计参数）的核心机制，例如在神经网络和惩罚回归模型（Ridge 和 Lasso）中。它沿最速下降方向（沿函数梯度的负方向）依次更新目标函数的自变量，即沿 $f$ 下降最快的方向更新（Haykin 2009；Nocedal and Wright 2006）。具体而言，该算法的每一步由下式描述：

#eqn(none)[$ eta_(t + 1) = eta_t - alpha nabla f (eta_t) \, $]

其中 $nabla f(eta_t)$ 是在当前值 $eta_t$ 处计算的 $f$ 的梯度向量，$alpha$ 是步长或学习率参数，它极大地决定向最优解收敛的行为（Haykin 2009；Beysolow II 2017）；在神经网络中，流行将其设为较小的固定值（Warner and Misra 1996；Goodfellow et al. 2016）。学习率参数也可以是自适应的，即允许在每一步改变。例如，在可用于实现和训练神经网络模型的 Keras 库中（见第 11 章），有若干基于自适应梯度下降算法的优化器，如 Adam、Adagrad、Adadelta、RMSprop 等（Allaire and Chollet 2019）。步长的理想值是在每一步带来最大下降的值，也就是使 $f(eta_t - alpha nabla f(eta_t))$ 最小的 $alpha$ 值，但这一般难以且昂贵地获得（Nocedal and Wright 2006）。

尽管在多元线性回归中可以避免使用该算法，特别是在小数据集上，而且线性系统中的收敛速度较慢（Burden and Faires 2011），这里我们仍描述在寻找该模型最优 $beta$ 系数时它是如何工作的。首先，残差平方和的梯度由下式给出：

#eqn(none)[$ nabla "RSS" (bold(beta)) = 2 (bold(X)^("T") bold(X) bold(beta) - bold(X)^("T") bold(y)) . $]

于是，该模型中梯度下降算法对 $beta$ 系数的下一次更新为

#eqn(none)[$ bold(beta)_(t + 1) = bold(beta)_t - 2 alpha (bold(X)^("T") bold(X) bold(beta)_t - bold(X)^("T") bold(y))\
 = bold(beta)_t - 2 alpha bold(X)^("T") (bold(X) bold(beta)_t - bold(y))\
 = bold(beta)_t + 2 alpha bold(X)^("T") bold(e)_t \, $]

其中 $bold(e)_t = bold(y) - bold(X) bold(beta)_t$ 是在当前迭代中得到的残差向量。加快算法收敛的一种方法是在每一步选择理想的学习率；如前所述，它由使 $f(eta_t - alpha nabla f(eta_t))$ 最小的 $alpha$ 值给出，在本例的 MLR 模型中由下式给出（Nocedal and Wright 2006）：

#eqn(none)[$ alpha_t = frac(bold(e)_t^("T") bold(X) bold(X)^("T") bold(e)_t, bold(e)_t^("T") (bold(X) bold(X)^("T"))^2 bold(e)_t) . $]

=== 例 1

为了进行数值说明，我们考虑了一个由 100 个观测和两个协变量组成的合成数据集。图 3.1 的散点图展示了响应变量（$y$）与两个协变量（$x_1, x_2$）的关系。将学习率参数设为 $10^(-2)$，并以当前向量与下一向量之差的无穷范数容差 $10^(-8)$ 作为停止准则，用 GD 方法得到的 $beta$ 系数为 $hat(bold(beta)) = (5.0460764, 0.8551383, 2.1903356)$。对于这些合成例子，需要 12 次迭代；而把学习率参数改为 $10^(-3)$ 时，迭代次数增加到 185 次，但得到的结果实际上相同。现在，使用前面为 MLR 描述的“最优”学习率参数，并保持相同容差（$10^(-8)$），收敛所需迭代次数减少到仅 10 次。一般而言，梯度下降的表现很大程度上取决于目标函数，并且可能受到模型特征、数据离散程度（预测变量解释的方差）以及预测变量之间依赖关系等因素的影响。

#figx("figures/ch03_3_Fig1.png", "3.1", [由一个含两个协变量的 MLR 生成的合成数据散点图], width: 12.28cm)

在本例使用的数据集中，协变量相互独立，预测变量解释的方差约占响应总方差的 79%。把协变量改为相关系数为 0.75 的一对中等相关协变量，同时保持相同的 $beta$ 系数值、残差方差（1.44）和相同样本量，所生成的数据中协变量解释的方差比例更高（85.6%）；但当以相同的容差（$10^(-8)$）和 $10^(-2)$、$10^(-3)$ 的学习率值应用梯度下降时，所需迭代次数分别约为协变量独立情形以及前述例子所需迭代次数的 5.75 倍（69 次）和 3.5 倍（649 次）。

继续考虑最后一个相关变量的情形：使用前面为 MLR 描述的最优学习率时，迭代次数减少到 60 次，比使用固定学习率 $10^(-2)$ 时少 9 次。

把前面使用的 $beta$ 系数乘以 $sqrt(0.1)$ 后，在相同的独立协变量（E3）和相同的相关协变量（E4）情景下，协变量解释的方差比例分别降至 27.30% 和 37.2%。在容差为 $10^(-8)$、学习率为 $10^(-2)$ 时，E3 和 E4 情景所需迭代次数分别为 183 次和 66 次；而学习率为 $10^(-3)$ 时，所需迭代次数分别为 617 次和 1638 次。使用“最优”学习率参数时，E3 和 E4 情景所需迭代次数分别减少到 17 次和 56 次。

下面给出用于实现 GD 方法的 R 代码。

```
#################R code for Example 1 ###############################
rm(list=ls())
library(mvtnorm)
set.seed(1)
X = cbind(1,rmvnorm(100,c(0,0),diag(2)))
#Uncomment the next three lines code to simulate dependent covariables
#Sigma_X =0.75+0.25*diag(2)
#L = t(chol(Sigma_X))
#X = X%*%t(L)
betav = c(5,1,2.1)
#Uncomment the next line code to reduce the value of the beta cofficients and reduce the proportion of variance of the response explained by the features
betav = sqrt(0.1)*beta
y = X%*%betav + rnorm(100,0,1.2)
dat = data.frame(y=y,x1 = X[,2],x2=X[,3])
plot(dat)
alpha = 1e-2
#alpha = 1e-3
tol = 1e-8
p = 2
betav_0 = c(mean(y),rep(0,p))
tol.e = 1
Iter = 0
tX = t(X)
XtX = X%*%t(X)
while(tol<tol.e)
{
 Iter = Iter + 1
 e = y-X%*%betav_0
 #Uncomment the next line code to use the optimal learning rate
 #alpha = (t(e)%*%XtX%*%e/(t(e)%*%(XtX)%*%XtX%*%e))[1,1]
 betav_t = betav_0 + alpha*tX%*%e
 tol.e = max(abs(betav_t-betav_0))
 betav_0 = betav_t
}
betav_t
tol.e
Iter
```

这段代码仅用于说明目的，即非常透明地展示 GD 方法可以如何实现。当然，现有的统计机器学习软件程序已经实现了该方法，因此在实际应用中无需使用这段程序，因为实现该方法的现有软件程序工作更高效、对用户也更友好。

== 3.5　标准线性回归模型（OLS 和 MLR）的优点与缺点

多元线性回归是一类简单且计算上有吸引力的模型，但当预测变量很多（相对于样本量而言）或特征之间近似线性相关时，它可能导致较大的预测误差和/或较宽的预测区间（Wakefield 2013）。为了理解后一种情形（特征近似相关），考虑谱分解 $bold(X)^("T") bold(X) = bold(Gamma) bold(Lambda) bold(Gamma)^("T")$，其中 $bold(Lambda) = "Diag"(lambda_0, dots, lambda_p)$ 是按降序排列 $bold(X)^("T") bold(X)$ 特征值的对角矩阵，$bold(Gamma)$ 是列对应 $bold(X)^("T") bold(X)$ 特征向量的正交矩阵。于是，所得 $hat(bold(beta))$ 的 OLS 估计量的方差—协方差矩阵可表示为

#eqn(none)[$ "Var" (hat(bold(beta))) = sigma^2 (bold(Gamma) bold(Lambda) bold(Gamma)^("T"))^(- 1) = sigma^2 bold(Gamma) bold(Lambda)^(- 1) bold(Gamma)^("T") . $]

当特征近似线性相关时，某些 $lambda_j$ 会“接近”零，因此某些 $hat(beta)_j$ 的方差会很高；当特征之间的线性相关性很强时，情况更加严重（Wakefield 2013；Christensen 2011）。特征之间的这种强相关性是 MLR 中 OLS 的一个问题，也反映在预测性能的质量上；例如，当用条件期望预测误差（EPE）或均方误差预测来衡量时，对于具有特征 $bold(x)_o$ 的个体，其 EPE 由下式给出：

#eqn(none)[$ "EPE" (bold(x)_o) = E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(Y_o - bold(x)_o^(* "T") hat(bold(beta)))^2]\
 = E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) {[(Y_o - E (Y_0 \| bold(x)_0) + E (Y_0 \| bold(x)_0) - bold(x)_o^(* "T") hat(bold(beta)))]^2}\
 = E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(Y_o - E (Y_0 \| bold(x)_0^(* "T")))^2] + 2 E_(Y_o divides bold(x)_o) [(Y_o - E (Y_0 \| bold(x)_0^(* "T")))] [E (Y_0 \| bold(x)_0^(* "T")) - E_(bold(Y) divides bold(X)) (bold(x)_o^(* "T") hat(bold(beta)))]\
 + E_(bold(Y) \, Y_o divides bold(X)) [(E (Y_0 \| bold(x)_0^(* "T")) - bold(x)_o^(* "T") hat(bold(beta)))^2]\
 = sigma^2 + E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(bold(x)_o^(* "T") bold(beta) - bold(x)_o^(* "T") hat(bold(beta)))^2] = sigma^2 + V a r (bold(x)_o^(* "T") hat(bold(beta)) \| bold(x)_(bold(o)))\
 = sigma^2 + sigma^2 bold(x)_o^(* "T") bold(Gamma) bold(Lambda)^(- 1) bold(Gamma)^("T") bold(x)_o^(*)\
 = sigma^2 (1 + sum_(j = 0)^p (x_(o j)^(* *))^2 / lambda_j) \, $]

其中 $bold(x)_o^(* *) = bold(Gamma)^("T") bold(x)_o^(*) = (x_(o 0)^(* *), dots, x_(o p)^(* *))^("T")$。这意味着，用 MLR 下估计的均值 $bold(x)_o^(* "T") hat(bold(beta))$ 预测 $Y_0$ 所产生的平均损失（待预测值与预测值之差的平方），由内在的或不可约的数据噪声（第一项）以及 $bold(x)_o^(* "T") hat(bold(beta))$ 的方差（第二项）组成。无论对 $Y_0 | bold(x)_0$ 的均值 $E(Y_0 | bold(x)_0)$ 估计得多好，前一项都无法避免；而随着特征相关性的增强，后一项会增大。由此可见，EPE 也受到特征之间强相关性的影响，这正是预测背景下 MLR 中 OLS 的一个问题。

== 3.6　正则化线性多元回归模型

=== 3.6.1　岭回归

岭回归最初是作为克服多重共线性的一种方法提出的，也是在 MLR 模型中控制过拟合的常用方法（Christensen 2011）。它把 OLS 问题转化为最小化惩罚残差平方和，后者定义为

#eqn(none)[$ "PRS" "S"_lambda (bold(beta)) = sum_(i = 1)^n (y_i - beta_0 - sum_(j = 1)^p x_(i j) beta_j)^2 + lambda sum_(j = 1)^p beta_j^2 \, $]

其中 $lambda >= 0$ 称为正则化参数或调节参数，它决定 $beta$ 系数向零收缩的程度。当 $lambda = 0$ 时，OLS 是 $beta$ 系数的解；但当 $lambda$ 很大时，$upright("PRSS")_lambda (beta)$ 被惩罚项主导，OLS 解必须向 0 收缩（Christensen 2011）。一般而言，当待估参数数量大于观测数量时，估计量可能变化很大。在这种情况下，岭回归的直观思想是通过约束 $beta$ 系数的平方和来缓解这一问题。

注意 $"PRSS"_lambda (bold(beta))$ 可以表示为

#eqn(none)[$ "PRS" "S"_lambda (bold(beta)) = "RSS" (bold(beta)) + lambda bold(beta)^("T") bold(D) bold(beta) \, $]

其中 $bold(D) = "diag"(0, 1, dots, 1)$ 是维数为 $(p + 1) times (p + 1)$ 的单位矩阵，但第一项为零。于是，$"PRSS"_lambda (bold(beta))$ 的梯度，即其关于 $beta$ 的一阶导数，为

#eqn(none)[$ nabla "PRS" "S"_lambda (bold(beta)) = 2 (bold(X)^("T") bold(X) bold(beta) - bold(X)^("T") bold(y)) + 2 lambda bold(D) bold(beta) . $]

求解 $nabla "PRSS"_lambda (bold(beta)) = 0$，岭回归解由下式给出：

#eqn(none)[$ hat(bold(beta))^R (lambda) = "argmin"_(bold(beta)) "PRS" "S"_lambda (bold(beta)) = (bold(X)^("T") bold(X) + lambda bold(D))^(- 1) upright(bold(X))^("T") bold(y) . $]

这是 $beta$ 的有偏估计量，因为其条件期望值为

#eqn(none)[$ E [hat(bold(beta))^R (lambda)] = (bold(X)^("T") bold(X) + lambda bold(D))^(- 1) upright(bold(X))^("T") bold(X) bold(beta) $]

但如下文所述，相对于 OLS 估计量，通过引入“小的”偏差，这种方法的方差和/或 EPE 有可能减小（Wakefield 2013）。

利用拉格朗日乘子法，$beta$ 系数的岭回归估计可以类似 OLS 问题的方式重新表述，但受限于 $beta_0 = (beta_1, dots, beta_p)^("T")$ 的大小不超过 $t(lambda)^(1 / 2)$，即

#eqn(none)[$ hat(bold(beta))^R (lambda) = "argmin"_(bold(beta)) "RSS" (bold(beta))\
 "subject" med "to" med sum_(j = 1)^p beta_j^2 lt.eq t (lambda) \, $]

其中 $t(lambda)$ 是一一对应函数，由此得到与前面所述岭回归的惩罚 OLS 表述等价的定义（Wakefield 2013；Hastie et al. 2009, 2015）。这种约束重新表述使限制的作用比调节参数所起的作用更加透明，并且除其他好处外，还建议了一种方便而常见的做法：当变量尺度差异很大时，先对变量标准化，再重新定义岭回归估计量。

$beta_0 = 0$ 且 $p = 2$ 时该约束问题的图形表示见图 3.2，其中嵌套的椭球对应 $"RSS"(bold(beta))$ 的等高线，绿色区域是 $t(lambda) = 3^2$ 时的约束区域，它包含岭回归解。

#figx("figures/ch03_3_Fig2.png", "3.2", [带约束 $sum_(j = 1)^p beta_j^2 < 3^2$ 的 OLS 岭回归解图示。绿色区域包含 $t(lambda) = 3^2$ 时的岭回归解], width: 10.14cm)

式（3.1）中定义、但现在用标准化变量定义的 MLR 可表示为

#eqn(none)[$ y = 1_n mu + bold(X)_(1 s) bold(beta)_(0 s) + epsilon\
 = bold(X)_s bold(beta)_s + epsilon \, $]

其中 $bold(1)_n$ 是所有元素均为 1 的列向量，$bold(X)_(1 s)$ 的第 $(i, j)$ 个元素为 $x_(i j s) = frac(x_(i j) - overline(x)_j, s_j)$，$s_j = sqrt(frac(sum_(i = 1)^n (x_(i j) - overline(x)_j)^2, n))$，$j = 1, dots, p$；$bold(X)_s = [bold(1)_n, bold(X)_(1 s)]$；$bold(beta)_s = (mu, bold(beta)_(0 s)^("T"))^("T")$；且 $bold(beta)_(0 s) = (beta_(1 s), dots, beta_(p s))^("T")$。

于是，该模型下重新定义的惩罚残差平方和为

#eqn(none)[$ "PRSS"_lambda (bold(beta)_s) = sum_(i = 1)^n (y_i - mu - sum_(j = 1)^p x_(i j s) beta_(j s))^2 + lambda sum_(j = 1)^p beta_(j s)^2\
 = (bold(y) - bold(X)_s^("T") bold(beta)_s)^("T") (bold(y) - bold(X)_s^("T") bold(beta)_s) + lambda bold(beta)_(0 s)^("T") bold(D) bold(beta)_(0 s) . $]

在这一重新定义下，岭回归解与前面给出的类似，但现在为

#eqn(none)[$ hat(bold(beta))_s^R (lambda) = (bold(X)_s^("T") bold(X)_s + bold(lambda) bold(D))^(- 1) bold(X)_s^("T") bold(y)\
 = (mat(delim: "[", 1_n^("T");  bold(X)_(1 s)^("T")) [1_n med bold(X)_(1 s)] + lambda bold(D))^(- 1) mat(delim: "[", 1_n^("T");  bold(X)_(1 s)^("T")) bold(y)\
 = mat(delim: "[", n, 0_n^("T");  0_n, bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_(bold(p)))^(- 1) mat(delim: "[", 1_n^("T") y;  bold(X)_(1 s)^("T") y)\
 = mat(delim: "[", overline(y)_n;  hat(bold(beta))_(0 s) (lambda) med) \, $]

其中 $overline(y)_n = 1 / n sum_(i = 1)^n y_i$ 是响应的样本均值，$hat(bold(beta))_(0 s)(lambda) = (bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_p)^(-1) bold(X)_(1 s)^("T") bold(y)$ 是 $bold(beta)_(0 s)$ 的岭估计量。该岭回归解的均值为

#eqn(none)[$ "E" [hat(bold(beta))_s^R (lambda)] = mat(delim: "[", mu;  E [hat(bold(beta))_(0 s) (lambda)] med) \, $]

其中 $E[hat(bold(beta))_(0 s)(lambda)] = (bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_p)^(-1) bold(X)_(1 s)^("T") bold(X)_(1 s) bold(beta)_(0 s)$ 是 $bold(beta)_(0 s)$ 岭估计量的期望值。方差—协方差矩阵为

#eqn(none)[$ "Var" (hat(bold(beta))_s^R (lambda)) = (bold(X)_s^("T") bold(X)_s + bold(lambda) bold(D))^(- 1) bold(X)_s^("T") "Var" (bold(y)) bold(X)_s (bold(X)_s^("T") bold(X)_s + bold(lambda) bold(D))^(- 1)\
 = sigma^2 mat(delim: "[", n, 0_n^("T");  0_n, bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_(bold(p)))^(- 1) mat(delim: "[", 1_n^("T");  bold(X)_(1 s)^("T")) [1_n thin bold(X)_(1 s)] mat(delim: "[", n, 0_n^("T");  0_n, bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_(bold(p)))^(- 1)\
 = sigma^2 mat(delim: "[", 1 \/ n, 0_n^("T");  0_n, "Var" (hat(bold(beta))_(0 s) (lambda))) \, $]

其中 $"Var"(hat(bold(beta))_(0 s)(lambda)) = (bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_p)^(-1) bold(X)_(1 s)^("T") bold(X)_(1 s) (bold(X)_(1 s)^("T") bold(X)_(1 s) + lambda bold(I)_p)^(-1)$。因此，由于采用这种标准化方式，截距（$mu$）的岭回归解是观测响应的样本均值，并且它与其余参数估计（$hat(bold(beta))_(0 s)(lambda)$）的相关性为零，所以文献中通常把这个参数与所有其他系数（$bold(beta)_(0 s)$）分开处理（Christensen 2011）。

注意

#eqn(none)[$ E [hat(bold(beta))_(0 s) (lambda)] = bold(Gamma)_s (bold(Lambda)_s + lambda bold(I)_(bold(p)))^(- 1) bold(Lambda)_s bold(beta)_(0 s)^(*) $]

以及

#eqn(none)[$ "Var" (hat(bold(beta))_(0 s) (lambda)) = bold(Gamma)_s (bold(Lambda)_p + lambda bold(I)_(bold(p)))^(- 1) bold(Lambda)_s (bold(Lambda)_p + lambda bold(I)_(bold(p)))^(- 1) bold(Gamma)_s^("T") \, $]

其中 $bold(X)_(1 s)^("T") bold(X)_(1 s) = bold(Gamma)_s bold(Lambda)_s bold(Gamma)_s^("T")$ 是 $bold(X)_(1 s)^("T") bold(X)_(1 s)$ 的谱分解，$bold(beta)_(0 s)^(*) = bold(Gamma)_s^("T") bold(beta)_(0 s)$。因此，使用岭回归解时在 $bold(x)_o$ 处的条件期望预测误差为

#eqn(none)[$ "EPE"_lambda (bold(x)_o) = E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(Y_o - bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda))^2]\
 = E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(Y_o - E (Y_0 \| bold(x)_0) + E (Y_0 \| bold(x)_0) - bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda))^2]\
 = sigma^2 + E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(bold(x)_o^(* "T") bold(beta)_s - bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda))^2]\
 = sigma^2 + [(bold(x)_o^(* "T") bold(beta)_s - bold(x)_o^(* "T") E_(bold(Y) divides bold(X)) (hat(bold(beta))_s^R (lambda)))^2] + "Var" (bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda) \| bold(x)_(bold(o)))\
 = sigma^2 + [(mu + bold(x)_o^("T") bold(beta)_(0 s) - mu - bold(x)_o^("T") bold(Gamma)_s (bold(Lambda)_s + lambda bold(I)_(bold(p)))^(- 1) bold(Lambda)_s bold(beta)_(0 s)^(*))^2] + sigma^2 [1 / n + bold(x)_o^("T") bold(Gamma)_s (bold(Lambda)_p + lambda bold(I)_(bold(p)))^(- 1) bold(Lambda)_s (bold(Lambda)_p + lambda bold(I)_(bold(p)))^(- 1) bold(Gamma)_s^T bold(x)_o]\
 = sigma^2 + [(bold(x)_o^(* * "T") bold(beta)_(0 s)^(*) - bold(x)_o^(* * "T") (bold(Lambda)_s + lambda bold(I)_(bold(p)))^(- 1) bold(Lambda)_s bold(beta)_(0 s)^(*))^2] + sigma^2 [1 / n + bold(x)_o^(* * "T") (bold(Lambda)_p + lambda bold(I)_(bold(p)))^(- 1) bold(Lambda)_s (bold(Lambda)_p + lambda bold(I)_(bold(p)))^(- 1) bold(x)_o^(* *) med]\
 = sigma^2 + [sum_(j = 1)^p (1 - frac(lambda_j, lambda_j + lambda)) x_(o j)^(* *) beta_(j s)^(*)]^2 + sigma^2 (1 / n + sum_(j = 1)^p lambda_j / (lambda_j + lambda)^2 (x_(o j)^(* *))^2) \, $]

其中 $bold(x)_o^(* *) = bold(Gamma)_s^("T") bold(x)_o^(*) = (x_(o 0)^(* *), dots, x_(o p)^(* *))^("T")$，$bold(beta)_(0 s)^(*) = bold(Gamma)_s^("T") bold(beta)_(0 s) = (beta_(1 s)^(*), dots, beta_(p s)^(*))^("T")$。最后一个等式的第二项和第三项分别对应 $bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda)$ 作为 $bold(x)_o^(* "T") bold(beta)_s$ 的估计量的偏差平方与方差。令 $lambda = 0$ 时，这个 EPE 对应于使用标准化变量的 OLS 预测的 EPE；而当 $lambda$ 很大时，方差会减小，偏差平方会增大。

更重要的是，由于 $"EPE"_lambda (bold(x)_o)$ 关于 $lambda$ 的导数 $frac(d, d lambda) "EPE"_lambda (bold(x)_o)$ 在 $lambda = 0$ 处是右连续的，并且对于满列秩的 $bold(X)_(1 s)$，有 $lim_(lambda arrow.r 0^+) frac(d, d lambda) "EPE"_lambda (bold(x)_o) = - 2 sigma^2 sum_(j = 1)^p (x_(o j)^(* *))^2 / lambda_j^2 = c$；于是对 $epsilon.alt = - c / 2 > 0$，存在 $lambda^(*) > 0$，使得当 $lambda < lambda^(*)$ 时 $lr(|frac(d, d lambda) "EPE"_lambda (bold(x)_o) - c|) < epsilon.alt$。由此可知，对所有 $lambda < lambda^(*)$，有 $frac(d, d lambda) "EPE"_lambda (bold(x)_o) < - c / 2 + c = c / 2 < 0$（对某个 $lambda^(*) > 0$）。因此，至少在区间 $[0, lambda^(*)]$ 上，$bold(x)_o$ 处的期望预测误差呈下降趋势，这表明存在某个 $lambda$ 值，使得采用岭回归估计 $beta$ 系数时，可以得到比 OLS 预测更小的预测误差。图 3.3 给出了岭回归预测这种行为的图形表示，其中较低的 EPE 大约在 $lambda = exp(2.22)$ 处达到。图 3.3 还展示了涉及到的偏差平方和方差的增减行为。

#figx("figures/ch03_3_Fig3.png", "3.3", [岭回归解在 $bold(x)_o$ 处期望预测误差的行为], width: 16.30cm)

当 $bold(X)_(1 s)$ 不具有满列秩时，前面关于岭回归解 EPE 行为的论证就不再直接成立，但可以用于验证更一般情形的一部分。为此，首先注意 $bold(X)_(1 s)^("T") bold(X)_(1 s)$ 的谱分解可以化简为

#eqn(none)[$ bold(X)_(1 s)^("T") bold(X)_(1 s) = [bold(Gamma)_(1 s) med bold(Gamma)_(2 s)] mat(delim: "[", bold(Lambda)_(1 s), upright(bold(0));  upright(bold(0))^("T"), bold(Lambda)_(2 s)) mat(delim: "[", bold(Gamma)_(1 s)^("T");  bold(Gamma)_(2 s)^("T")) = bold(Gamma)_(1 s)^("T") bold(Lambda)_(1 s) bold(Gamma)_(1 s) \, $]

其中 $bold(Lambda)_(1 s) = "Diag"(lambda_1, dots, lambda_(p^(*)))$，$p^(*) = "rank"(bold(X)_(1 s))$ 是设计矩阵的秩，$bold(Lambda)_(2 s)$ 是阶为 $(p - p^(*)) times (p - p^(*))$ 的零矩阵。此外，由于 $bold(Gamma)_s^("T") bold(Gamma)_s = bold(I)_p$ 意味着 $bold(Gamma)_(2 s)^("T") bold(X)_(1 s)^("T") bold(X)_(1 s) bold(Gamma)_(2 s) = bold(0)$，进而意味着 $bold(X)_(1 s) bold(Gamma)_(2 s) = bold(0)$，因此 MLR 可以方便地表示为

#eqn(none)[$ bold(y) = 1_n mu + bold(X)_(1 s) bold(beta)_(0 s) + epsilon\
 = 1_n mu + bold(X)_(1 s) bold(Gamma)_s bold(Gamma)_s^("T") bold(beta)_(0 s) + epsilon\
 = 1_n mu + bold(X)_(1 s) [bold(Gamma)_(1 s) med bold(Gamma)_(2 s)] bold(Gamma)_s^("T") bold(beta)_(0 s) + epsilon\
 = 1_n mu + [bold(X)_(1 s) bold(Gamma)_(1 s) med bold(X)_(1 s) bold(Gamma)_(2 s)] bold(beta)_(0 s)^(*) + epsilon\
 = 1_n mu + bold(X)_(1 s)^(*) bold(beta)_(01 s)^(*) + epsilon \, $]

其中 $bold(beta)_(0 s)^(*) = bold(Gamma)_s^("T") bold(beta)_(0 s)$，$bold(X)_(1 s)^(*) = bold(X)_(1 s) bold(Gamma)_(1 s)$，且 $bold(beta)_(0 s)^(*) = bold(Gamma)_s^("T") bold(beta)_(0 s) = [bold(beta)_(0 s)^("T") bold(Gamma)_(1 s), bold(beta)_(0 s)^("T") bold(Gamma)_(2 s)]^("T") = [(bold(beta)_(01 s)^(*))^("T"), (bold(beta)_(02 s)^(*))^("T")]^("T")$。

此外，由类似论证可知，岭回归解的惩罚残差平方和可以表示为

#eqn(none)[$ (bold(y) - 1_n mu - bold(X)_(1 s) bold(beta)_(0 s))^("T") (bold(y) - 1_n mu - bold(X)_(1 s) bold(beta)_(0 s)) + lambda bold(beta)_(0 s)^("T") bold(beta)_(0 s)\
 = (bold(y) - 1_n mu - bold(X)_(1 s)^(*) bold(beta)_(01 s)^(*))^("T") (bold(y) - 1_n mu - bold(X)_(1 s)^(*) bold(beta)_(01 s)^(*)) + lambda bold(beta)_(0 s)^("T") (bold(Gamma)_(1 s)^("T") bold(Gamma)_(1 s) + bold(Gamma)_(2 s)^("T") bold(Gamma)_(2 s)) bold(beta)_(0 s)\
 = (bold(y) - 1_n mu - bold(X)_(1 s)^(*) bold(beta)_(01 s)^(*))^("T") (bold(y) - 1_n mu - bold(X)_(1 s)^(*) bold(beta)_(01 s)^(*)) + lambda bold(beta)_(01 s)^(* "T") bold(beta)_(01 s)^(*) + lambda bold(beta)_(02 s)^(* "T") bold(beta)_(02 s)^(*) $]

该关于 $bold(beta)_(0 s)^(*)$ 的函数在 $tilde(bold(beta))_(0 s)^(*)(lambda) = (tilde(bold(beta))_(01 s)^(* "T")(lambda), bold(0)_(p - p^(*))^("T"))^("T")$ 处取得最小值，其中 $tilde(bold(beta))_(01 s)^(*)(lambda) = (bold(Lambda)_(1 s) + lambda bold(I)_(p^(*)))^(-1) bold(Gamma)_(1 s)^("T") bold(X)_(1 s)^("T") bold(y)$ 是用 $bold(X)_(1 s)^(*) bold(beta)_(0 s)^(*)$ 表示的 MLR 的岭回归解。此外，由于 $bold(beta)_(0 s)^(*) = bold(Gamma)_s^("T") bold(beta)_(0 s)$ 是非奇异变换，$bold(beta)_s$ 的原始岭回归解可以用 $tilde(bold(beta))_(0 s)^(*)(lambda)$ 表示为 $hat(bold(beta))_s (lambda) = (overline(y)_n, (hat(bold(beta))_(0 s)^(*)(lambda))^("T"))^("T")$，其中 $hat(bold(beta))_(0 s)(lambda) = bold(Gamma)_s tilde(bold(beta))_(0 s)^(*)(lambda) = bold(Gamma)_(1 s) tilde(bold(beta))_(01 s)^(*)(lambda)$。然后，与前面类似，在这种情况下使用岭回归解时，$bold(x)_o$ 处的条件期望预测误差可以计算为

#eqn(none)[$ "EPE"_lambda (bold(x)_o) = E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(Y_o - bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda))^2]\
 = sigma^2 + E_(bold(Y) \, Y_o divides bold(X) \, bold(x)_o) [(bold(x)_o^(* "T") bold(beta)_s - bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda))^2]\
 = sigma^2 + [(bold(x)_o^(* "T") bold(beta)_s - bold(x)_o^(* "T") E_(bold(Y) divides bold(X)) (hat(bold(beta))_s^R (lambda)))^2] + "Var" (bold(x)_o^(* "T") hat(bold(beta))_s^R (lambda) \| bold(x)_(bold(o)))\
 = sigma^2 + [(mu + bold(x)_o^("T") bold(Gamma)_s bold(Gamma)_s^("T") bold(beta)_(0 s) - mu - bold(x)_o^("T") bold(Gamma)_(1 s) E_(bold(Y) divides bold(X)) (hat(bold(beta))_(0 s)^(* "T") (lambda)))^2] + [sigma^2 / n + "Var" (bold(x)_o^("T") bold(Gamma)_s hat(bold(beta))_(0 s)^(* "T") (lambda) \| bold(x)_(bold(o)))]\
 = sigma^2 + [(mu + bold(x)_o^("T") bold(Gamma)_s bold(Gamma)_s^("T") bold(beta)_(0 s) - mu - bold(x)_o^("T") bold(Gamma)_(1 s) (bold(Lambda)_(1 s) + lambda bold(I)_(p^(*)))^(- 1) bold(Gamma)_(1 s)^("T") bold(X)_(1 c)^("T") bold(X)_(1 c) bold(beta)_(0 S))^2]\
 + sigma^2 [1 / n + bold(x)_o^("T") bold(Gamma)_(1 s) (bold(Lambda)_(1 s) + lambda bold(I)_(bold(p)^(*)))^(- 1) bold(Lambda)_(1 s) (bold(Lambda)_(1 s) + lambda bold(I)_(bold(p)^(*)))^(- 1) bold(Gamma)_(1 s)^T bold(x)_o]\
 = {sigma^2 + [(sum_(j = 1)^(p^(*)) (1 - frac(lambda_j, lambda_j + lambda)) x_(o j)^(*) beta_(o j)^(*))^2] + sigma^2 [1 / n + sum_(j = 1)^(p^(*)) lambda_j / (lambda_j + lambda)^2 (x_(o j)^(*))^2] & "if" med x_o = bold(Gamma)_(1 s) bold(a)_1\
 sigma^2 + [bold(x)_o^T bold(beta)_(0 s)]^2 + sigma^2 / n & "if" med x_o = bold(Gamma)_(2 s) bold(a)_2 \, $]

其中 $bold(x)_o^(*) = bold(Gamma)_s^("T") bold(x)_o = [x_(o 1)^(*), dots, x_(o p)^(*)]^("T")$，$bold(beta)_o^(*) = bold(Gamma)_s^("T") bold(beta)_(0 s) = [beta_(o 1)^(*), dots, beta_(o p)^(*)]^("T")$，且 $bold(a)_1 in RR^(p^(*))$，$bold(a)_2 in RR^(p - p^(*))$。因此，利用与前面类似的论证，在第一种情形（$bold(x)_o = bold(Gamma)_(1 s) bold(a)_1$）下，存在 $lambda > 0$，使得 $bold(x)_o$ 处的期望预测误差优于 OLS 方法所得，即 $hat(bold(beta))_s (0) = lim_(lambda arrow.r 0) hat(bold(beta))_s (lambda) = [overline(y)_n, (bold(Gamma)_(1 s) bold(Lambda)_(1 s)^(-1) bold(Gamma)_(1 s)^("T") bold(X)_(1 s)^("T") bold(y))^("T")]^("T")$。在第二种情形 $bold(x)_o = bold(Gamma)_(2 s) bold(a)_2$ 下，两种方法的 $"EPE"(bold(x)_o)$ 相同且不依赖于 $lambda$，因此在这些情形下岭回归解没有带来改进。还考虑了第三种情形，即目标特征具有 $bold(x)_o = bold(Gamma)_(1 s) bold(a)_1 + bold(Gamma)_(2 s) bold(a)_2$ 的形式；在这种情况下，按照上述论证，岭回归相对于 OLS 方法在预测背景下的优势并不明确。

然而在实践中，我们并不知道参数的真实值，而且需要评估所有可能训练样本值上的测试误差，而这些样本我们同样没有。因此，选择 $lambda$ 值的一种常见方式是交叉验证。关于验证策略的更多细节，见第 4 章。例如，对于 $k$ 折交叉验证，完整数据集被划分为 $K$ 个平衡且互不相交的子集 $S_k$，$k = 1, dots, K$。每次取一个子集作为验证集，其余子集用于在选定的一组 $lambda$ 网格值中的每个值上拟合模型。该过程重复 $K$ 次，每次取划分中的一个子集作为验证集。下面描述更详细的 $k$ 折交叉验证过程：

#listblock(
  [1.], [首先，选择 $lambda$ 值的网格，$lambda = (lambda_1, dots, lambda_L)$。],
  [2.], [去掉子集 $S_k$，对网格中的每个值 $lambda_l$，用划分中剩余的 $K - 1$ 个元素拟合模型，记其对应的 $beta$ 岭回归估计为 $hat(bold(beta))_(-k)^R (lambda_l)$，并计算验证集 $S_k$ 中所有观测上的平均预测误差如下，其中 $|S_k|$ 表示划分 $k$ 中的观测总数。
#eqn(none)[$ hat("APE")_(- k) (lambda_l) = 1 / lr(|S_k|) sum_(y_i in S_k) (y_i - bold(x)_i^(* "T") hat(bold(beta))_(- k)^R (lambda_l))^2 \, $]],
  [3.], [把网格中在所有划分上平均预测误差最小的值选为 $lambda$ 的最佳值（$tilde(lambda)^(*)$），即，其中 $hat("APE")(lambda_l) = 1 / K sum_(k = 1)^K hat("APE")_(-k) (lambda_l)$。
#eqn(none)[$ lambda^tilde.op^(*) = arg min_(lambda_l) hat("APE") (lambda_l) \, $]],
  [4.], [一旦选定 $tilde(lambda)^(*)$，就用完整数据集拟合模型，具有特征 $bold(x)_o$ 的新个体的预测可以通过 $hat(y)_o = bold(x)_o^("T") hat(bold(beta))^R (tilde(lambda)^(*))$ 作出，其中 $hat(bold(beta))^R (tilde(lambda)^(*))$ 是 $lambda = tilde(lambda)^(*)$ 时 $beta$ 的岭回归估计。],
)

需要指出的是，为了与其他竞争模型进行比较，经常需要评估模型的性能。一种常见做法是把数据集多次划分为两个子集，一个用于训练模型（$D_("tr")$）（拟合模型），另一个用于测试模型（$D_("tst")$），在测试集中检验模型的预测能力。在每次划分中，只用训练数据集（$D_("tr")$）来训练模型（在拟合整个训练数据集之前经过前述步骤 1–3），并用测试数据集对拟合模型进行预测评估，如前文第 4 点所述。测试数据集的预测评估通过 EPE 的经验“估计”来完成：$"MSE" = 1 / |D_("tst")| sum_(i in D_("tst")) (y_i - bold(x)_i^("T") hat(bold(beta))^R (tilde(lambda)^(*)))^2$；最后，对所有选定划分的模型性能求平均评估。更明确的细节见第 4 章。

岭回归解也可以从贝叶斯表述获得。为此，考虑前面描述的带标准化特征的 MLR 模型，并假定残差向量服从 $N_n(bold(0), sigma^2 bold(I)_n)$。在这一假设下，响应向量 $bold(y)$ 服从多元正态分布，其均值向量为 $bold(1)_n mu + bold(X)_(1 s) bold(beta)_(0 s)$，方差—协方差矩阵为 $sigma^2 bold(I)_n$。然后，为了完成贝叶斯表述，假定 $bold(beta)_(0 s) tilde N_p(bold(0), sigma_beta^2 bold(I)_p)$ 作为 $bold(beta)_(0 s)$ 中 $beta$ 系数的先验分布，并为截距 $mu$ 采用“平坦”先验，其中 $sigma^2$ 和 $sigma_beta^2$ 已知。在这一贝叶斯设定下，$bold(beta)_s$ 的后验分布为

#eqn(none)[$ f (bold(beta)_s \| bold(y) \, bold(X)_(1 s)) prop L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) f (mu) f (bold(beta)_(0 s))\
 prop exp [- frac(1, 2 sigma^2) (bold(y) - bold(X)_s bold(beta)_s)^("T") (bold(y) - bold(X)_s bold(beta)_s)] exp (- frac(1, 2 sigma_beta^2) bold(beta)_(0 s)^("T") bold(beta)_(0 s))\
 prop exp {- 1 / 2 [bold(beta)_s^("T") (sigma_beta^(- 2) bold(D) + sigma^(- 2) bold(X)_s^("T") bold(X)_s) bold(beta)_s - 2 sigma^(- 2) bold(y)^("T") bold(X)_s bold(beta)_s]}\
 prop exp {- 1 / 2 (bold(beta)_s - tilde(bold(beta))_s)^("T") tilde(bold(Sigma))_beta^(- 1) (bold(beta)_s - tilde(bold(beta))_s)} \, $]

其中 $tilde(bold(Sigma))_beta = (sigma_beta^(-2) bold(D) + sigma^(-2) bold(X)_s^("T") bold(X)_s)^(-1) = sigma^2 (frac(sigma^2, sigma_beta^2) bold(D) + bold(X)_s^("T") bold(X)_s)^(-1)$，$tilde(bold(beta))_s = sigma^(-2) tilde(bold(Sigma))_beta bold(X)_s^("T") bold(y)$，$bold(D)$ 是对角惩罚矩阵。也就是说，$bold(beta)_s$ 的后验分布是多元正态分布，其均值向量为 $tilde(bold(beta))_s = sigma^(-2) tilde(bold(Sigma))_beta bold(X)_s^("T") bold(y) = (frac(sigma^2, sigma_beta^2) bold(D) + bold(X)_s^("T") bold(X)_s)^(-1) bold(X)_s^("T") bold(y)$，方差—协方差矩阵为 $tilde(bold(Sigma))_beta = sigma^2 (frac(sigma^2, sigma_beta^2) bold(D) + bold(X)_s^("T") bold(X)_s)^(-1)$。于是，取 $lambda = frac(sigma^2, sigma_beta^2)$，可得 $bold(beta)_s$ 后验分布的均值/众数与前面描述的岭回归估计 $tilde(bold(beta))^R (lambda)$ 一致。

=== 例 2

我们考虑一个基因组例子来说明岭回归方法以及通过交叉验证过程选择学习参数 $lambda$（WheatMadaToy，响应为 PH）。该数据集包含 50 个观测，对应 50 个品系，以及由标记信息计算得到的关系基因组矩阵。表 3.1 给出了 Ridge 与 OLS 方法在五个不同划分上的预测表现（以 MSEP 衡量），这些划分是把完整数据集分成五个子集得到的：一个子集的数据用作测试集，其余用于训练模型。训练模型时，沿着前面描述的步骤 1–3 使用五折交叉验证（5FCV），预测性能则按照步骤 4 评估。

#tabx("3.1", [完整数据集不同划分下 Ridge 与 OLS 回归模型的预测表现：划分出的一个子集（20%）用于评估模型性能，其余（80%）用于训练模型。RR 表示岭回归方法], {
table(columns: (1.16fr, 0.84fr, 0.95fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE RR]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE OLS]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[325.40],
  table.cell(align: center + horizon)[379.33],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[433.19],
  table.cell(align: center + horizon)[454.37],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[803.76],
  table.cell(align: center + horizon)[1341.35],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[319.53],
  table.cell(align: center + horizon)[312.81],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[403.62],
  table.cell(align: center + horizon)[555.10],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[457.10],
  table.cell(align: center + horizon)[608.59],
)
}, size: 8.8pt, long: false)

表 3.1 表明，在五个划分中的四个上，岭回归的 MSE 小于相应的 OLS 方法。在所有这些情形中，OLS 的 MSE 平均比岭回归方法大 31.46%；总体而言，平均大 31.14%（Ridge 的 MSE = 421.8834，OLS 的 MSE = 655.8596）。由此可知，岭回归方法的预测性能优于 OLS。本示例中观察到的各折之间 MSE 的大幅变化可能表明，为了更精确地比较模型，需要使用更多划分。不过，在应用中使用更大数据集时，往往会避免使用过多划分。

用于得到该结果的 R 代码如下：

```
######################R code for Example 2 ##########################
rm(list=ls())
library(BMTME)
data("WheatMadaToy")
dat_F = phenoMada
dim(dat_F)
dat_F$GID = as.character(dat_F$GID)
G = genoMada
eig_G = eigen(G)
G_0.5 = eig_G$vectors%*%diag(sqrt(eig_G$values))%*%t(eig_G$vectors)
X = G_0.5
y = dat_F$PH
n = length(y)
source('TR_RR.R')
#5FCV
set.seed(3)
K = 5
Tab = data.frame()
Grpv = findInterval(cut(sample(1:n,n),breaks=K),1:n)
for(i in 1:K)
{
 Pos_tr = which(Grpv!=i)
 y_tr = y[Pos_tr]
 X_tr = X[Pos_tr,]
 TR_RR = Tr_RR_f(y_tr,X_tr,K=5,KG=100,KR=1)
 lambv = TR_RR$lambv
 #Tst
 y_tst = y[-Pos_tr]; X_tst = X[-Pos_tr,]
 #RR
 Pred_RR = Pred_RR_f(y_tst,X_tst,TR_RR)
 #OLS
 Pred_ols = Pred_ols_f(y_tst,X_tst,y_tr,X_tr)
 Tab = rbind(Tab,data.frame(Sim=i,MSEP_RR = Pred_RR$MSEP,
  MSEP_ols = Pred_ols$MSEP))
 cat('i = ', i,'\n')
}
Tab
```

`Tr_RR_f`、`Pred_RR_f` 和 `Pred_ols_f` 是通过命令 `source('TR_RR.R')` 访问的 R 函数，其中 `TR_RR.R` 是附录 1 中定义的 R 脚本文件。

从上面的代码中，有三点需要指出：

#listblock(
  [1.], [`Grpv` 包含所实施外层交叉验证的 $K = 5$ 折信息，每次用 $K - 1$ 折训练模型，并用剩余一折测试。],
  [2.], [在岭回归下训练模型的函数称为 `Tr_RR_f`，而获得训练模型在测试集上预测的函数是 `Pred_RR_f`；这两个函数在附录 1 中都有完整描述。],
  [3.], [OLS 方法下的预测由函数 `Pred_ols_f` 获得，该函数同样在附录 1 中详细说明。需要指出，函数 `Tr_RR_f` 在内部实现了一个内层 $k$ 折交叉验证，用来调节岭回归所需的超参数 $lambda$。],
)

=== 例 3（模拟）

为了更好地理解岭回归解的行为，这里报告一项小型模拟研究的结果，其情景是观测数量（$n = 100$）少于特征数量（$p = 500$）且特征之间中等相关。具体而言，我们从以下模型生成了 100 个数据集，每个数据集大小为 100：

#eqn(none)[$ y_i = 5 + bold(x)_i^("T") bold(beta)_0 + epsilon.alt_i \, $]

其中 $beta$ 系数向量（$bold(beta)_0$）被设为图 3.4 所示的值，每个数据集中所有个体的特征均从均值为零向量、方差—协方差矩阵为 $bold(Sigma) = 0.25 bold(I)_p + 0.75 bold(J)_p$ 的多元正态分布生成，其中 $bold(I)_p$ 和 $bold(J)_p$ 分别是 $p times p$ 单位矩阵和全 1 矩阵。随机误差（$epsilon_i$）从均值为 0、方差为 0.025 的正态分布模拟生成。

#figx("figures/ch03_3_Fig4.png", "3.4", [模拟中使用的 $beta$ 系数：$beta_j$，$j = 1, dots, p$], width: 15.08cm)

图 3.5 展示了 100 个模拟数据集上岭回归解与 OLS 解的行为。岭回归的 MSE 位于横轴，相应的 OLS 的 MSE 位于纵轴。平均而言，OLS 的 MSE 等于 808.81，比岭回归方法的平均 MSE（619.32）大 30.59%。从有利于各方法的模拟百分比来看，在 100 个模拟中有 78 个岭回归更优，而 OLS 仅在 100 个模拟中的 22 个更优。总体而言，这项小型模拟研究为岭回归方法提供了更多证据。

#figx("figures/ch03_3_Fig5.png", "3.5", [Ridge 回归的 MSE（MSE RR）与 OLS 回归的 MSE（MSE OLS）对比], width: 16.30cm)

用于得到该结果的 R 代码如下：

```
##########################R code for Example 3######################
rm(list=ls(all=TRUE))
library(mvtnorm)
library(MASS)
source('TR_RR.R')
set.seed(10)
n = 100
p = 500
Var = 0.25*diag(p)+0.75
Tab = data.frame()
betav = rnorm(p,rpois(p,1),2)
plot(betav,xlab=expression(j),ylab=expression(beta[j]))
for(i in 1:100)
{
 X = rmvnorm(n,rep(0,p),Var)
 dim(X)
 y = 5+X%*%betav + rnorm(n,0,0.5)
 Pos_tr = sample(1:n,n*0.80)
 y_tr = y[Pos_tr]; X_tr = X[Pos_tr,]
 y_tst = y[-Pos_tr]; X_tst = X[-Pos_tr,]
 #Training RR
 TR_RR = Tr_RR_f(y_tr,X_tr,K=5,KG=100,KR=1)
 TR_RR$lamb_o
 lambv = TR_RR$lambv
 plot(log(TR_RR$lambv),TR_RR$iPEv_mean)
 #Prediction RR in testing data
 Pred_RR = Pred_RR_f(y_tst,X_tst,TR_RR)
 Pred_RR$MSEP
 #OLS
 Pred_ols = Pred_ols_f(y_tst,X_tst,y_tr,X_tr)
 Pred_ols
 Tab = rbind(Tab,data.frame(Sim=i,MSEP_RR = Pred_RR$MSEP,
  MSEP_ols = Pred_ols$MSEP))
 cat('i = ', i,'\n')}
Mean_v = colMeans(Tab)
(Mean_v[3]-Mean_v[2])/Mean_v[2]*100
mean(Tab$MSEP_RR<Tab$MSEP_ols)
Pos = which(Tab$MSEP_RR<Tab$MSEP_ols)
mean((Tab$MSEP_ols[Pos]-Tab$MSEP_RR[Pos])/Tab$MSEP_RR[Pos])*100
mean((Tab$MSEP_RR[-Pos]-Tab$MSEP_ols[-Pos])/Tab$MSEP_ols[-Pos])*100
plot(Tab$MSEP_RR, Tab$MSEP_ols,
 col=ifelse(Tab$MSEP_RR<Tab$MSEP_ols,3,2),
 xlab='MSEP RR', ylab='MSEP OLS')
abline(a=0,b=1)
```

`TR_RR.R` 脚本文件与附录 1 中例 2 定义的文件相同。

=== 3.6.2　Lasso 回归

与岭回归一样，Lasso 回归也求解 OLS 问题，但以略有不同的方式对残差平方和施加惩罚。在标准化变量下，$bold(beta)_s$ 的 Lasso 估计定义为

#eqn(none)[$ bold(beta)^tilde.op_s^L (lambda) = arg min_(mu \, bold(beta)_(0 s)) "PRS" "S"_lambda (bold(beta)_s) \, thin $]

其中现在 $"PRSS"_lambda (bold(beta)_s) = sum_(i = 1)^n (y_i - mu - sum_(j = 1)^p x_(i j s) beta_(j s))^2 + lambda sum_(j = 1)^p |beta_(j s)|$ 是 $"RSS"(bold(beta))$ 但以回归系数绝对值之和作为惩罚。当 $lambda = 0$ 时，解为 OLS；而当 $lambda$ 很大时，OLS 解向 0 收缩（Tibshirani 1996）。

注意，对于任意给定的 $bold(beta)_(0 s)$ 值，使 $"PRSS"_lambda (bold(beta)_s)$ 最小的 $mu$ 值是响应的样本均值 $tilde(mu) = 1 / n sum_(i = 1)^n y_i$，与岭回归估计量相同。然而，$bold(beta)_s$ 的其余部分 $bold(beta)_(0 s)$ 的 Lasso 估计无法解析获得，因此通常使用数值方法。

尽管已有计算 Lasso 回归系数整个正则化路径的高效算法（Efron et al. 2004；Friedman et al. 2008），这里我们将描述 Friedman 等人（2007）给出的坐标下降法。该方法的想法是每次优化一个参数（$beta$ 系数），依次优化 $"PRSS"_lambda (bold(beta)_s)$。把 $beta_(k s)$ 保持在其当前值（$j != k$ 时固定于 $tilde(beta)_(j s)(lambda)$），使 $"PRSS"_lambda (bold(beta)_s)$ 最小的 $beta_(k s)$ 值由下式给出：

#eqn(none)[$ tilde(beta)_(k s)^(*) med (lambda) = S (sum_(i = 1)^n x_(i j s) (y_i - tilde(y)_i^(\( k \))) \, lambda)\
 = S (n tilde(beta)_(k s) (lambda) + sum_(i = 1)^n x_(i j s) (y_i - tilde(y)_i) \, lambda) \, $]

其中 $tilde(y)_i^((-k)) = overline(y) + sum_(j = 1, j != k)^p x_(i j s) tilde(beta)_(j s)(lambda)$，且 $S(beta, lambda) = cases(beta - lambda & "若" beta > 0 "且" lambda < |beta|, beta + lambda & "若" beta < 0 "且" lambda < |beta|, 0 & "若" lambda >= |beta|)$。为了获得 $bold(beta)_(0 s)$ 的 Lasso 估计，需要对所有系数重复这一过程，直到达到收敛阈值准则。

该算法可以用 glmnet R 包（Friedman et al. 2010）实现，作为更一般的弹性网（elastic net）惩罚回归的一部分；弹性网定义为 Ridge 惩罚与 Lasso 惩罚的组合。由于算法的结构，它可以用于非常大的数据集，并能受益于解释变量的稀疏性（Friedman et al. 2008）。

等价地，$beta$ 系数 $bold(beta)_(0 s)$ 的 Lasso 估计可以定义为

#eqn(none)[$ tilde(bold(beta))_(0 s)^L (lambda) = "argmin"_(bold(beta)_(0 s)) sum_(i = 1)^n (y_i - overline(y) - sum_(j = 1)^p x_(i j s) beta_(j s))^2\
 "subject" med "to" med sum_(j = 1)^p lr(|beta_(j s)|) lt.eq t $]

于是，Lasso 估计量的图形表示与岭回归类似（见图 3.6）。嵌套的椭球对应 $"RSS"(bold(beta))$ 的等高线，绿色区域是 $t = 3^2$ 时的约束区域，它包含 Lasso 解。实际上，Lasso 解是等高线第一次接触正方形的点，而这个点有时位于一个角上，从而使某些系数为零。由于岭回归中没有角点，这种情况很少发生（Tibshirani 1996）。

#figx("figures/ch03_3_Fig6.png", "3.6", [带约束 $sum_(j = 1)^p |beta_j| < 3^2$ 的 OLS Lasso 解图示。绿色区域包含 Lasso 解], width: 10.14cm)

Lasso 估计也可以从贝叶斯视角推导。假定残差向量像岭回归情形一样服从 $N_n(bold(0), sigma^2 bold(I)_n)$，并假定 $bold(beta)_(0 s)$ 的先验独立同分布于均值为 0、方差为 $sigma_beta^2$ 的 Laplace 分布，同时为 $mu$ 采用“平坦”先验，且 $sigma^2$ 和 $sigma_beta^2$ 已知，则 $beta$ 的后验分布为

#eqn(none)[$ f (bold(beta)_s \| bold(y) \, bold(X)_(1 s)) prop L (bold(beta) \, sigma^2 \; bold(y) \, bold(X)) f (mu) f (bold(beta)_(0 s))\
 prop exp [- frac(1, 2 sigma^2) (bold(y) - bold(X)_s bold(beta)_s)^("T") (bold(y) - bold(X)_s bold(beta)_s)] product_(i = 1)^n exp (- sqrt(2) / sigma_beta^2 lr(|beta_(j s)|))\
 prop exp {- frac(1, 2 sigma^2) [sum_(i = 1)^n (y_i - mu - sum_(j = 1)^p x_(i j s) beta_(j s)) + lambda sum_(j = 1)^p lr(|beta_(j s)|)]} \, $]

其中 $lambda = frac(sqrt(8) sigma^2, sigma_beta^2)$。于是，$bold(beta)_s$ 后验分布的模型对应于前面描述的 Lasso 估计 $tilde(bold(beta))^L (lambda)$。

Lasso 回归在预测误差方面的表现有时与岭回归相当（Hastie et al. 2009）。然而，如前面所指出的，根据约束项的性质，对任意给定的 $t$ 值，只有一部分系数 $beta_(j s)$ 非零，因此得到稀疏解（Efron et al. 2004）。

=== 例 4

为了说明 Lasso 回归，这里考虑例 2 中使用的数据，但不使用五折交叉验证（5FCV）来考察其行为，而是对完整数据集构建 100 个随机划分：80% 用于训练，20% 用于测试。图 3.7 给出了 Lasso 回归的 MSE（纵轴）与 Ridge 回归对应 MSE（横轴）的表示。在 100 个随机划分中的 81 个里，岭回归方法表现更好；在这种情况下，Lasso 回归平均比岭回归解的 MSE 大 92.13%。在其余情形中，岭回归平均差 30.91%。

#figx("figures/ch03_3_Fig7.png", "3.7", [100 个随机数据划分（20% 测试、80% 训练）下 Ridge 回归的 MSE 与 Lasso 回归的 MSE 对比], width: 16.30cm)

对所有划分取平均，岭回归的性能（MSE 平均值 = 118.9726，标准差 = 50.7193）优于 Lasso（MSE 平均值 = 200.6021，标准差 = 222.5494）68.61%，而 Lasso 又比 OLS 解（MSE 平均值 = 1609.4635，标准差 = 1105.4434）好 802.32%，Ridge 则比 OLS 估计好 1352.80%。

```
########################R code for Example 4########################
rm(list=ls())
library(BMTME)
data("WheatMadaToy")
dat_F = phenoMada
dim(dat_F)
dat_F$GID = as.character(dat_F$GID)
G = genoMada
eig_G = eigen(G)
G_0.5 = eig_G$vectors%*%diag(sqrt(eig_G$values))%*%t(eig_G$vectors)
X = G_0.5
y = dat_F$PH
n = length(y)
library(glmnet)
#5FCV
set.seed(3)
K = 5
Tab = data.frame()
set.seed(1)
for(k in 1:100)
{
 Pos_tr = sample(1:n,n*0.8)
 y_tr = y[Pos_tr]; X_tr = X[Pos_tr,]; n_tr = dim(X_tr)[1]
 y_tst = y[-Pos_tr]; X_tst = X[-Pos_tr,]
 #Partition for internal training the model
 Grpv_k = findInterval(cut(sample(1:n_tr,n_tr),breaks=5),1:n_tr)
 #RR
 A_RR = cv.glmnet(X_tr,y_tr,alpha=0,foldid=Grpv_k,type.measure='mse')
 yp_RR = predict(A_RR,newx=X_tst,s='lambda.min')
 #LR
 A_LR = cv.glmnet(X_tr,y_tr,alpha=1,foldid=Grpv_k,type.measure='mse')
 yp_LR = predict(A_LR,newx=X_tst,s='lambda.min')
 #OLS
 A_OLS = glmnet(X_tr,y_tr,alpha=1,lambda=0)
 yp_OLS = predict(A_OLS,newx=X_tst)
 Tab = rbind(Tab,data.frame(PT=k,MSEP_RR = mean((y_tst-yp_RR)^2),
  MSEP_LR = mean((y_tst-yp_LR)^2),
  MSEP_OLS = mean((y_tst-yp_OLS)^2)))
 cat('k = ', k,'\n')
}
Tab
```

刚给出的 R 代码的关键组成部分如下：

#listblock(
  [1.], [实施了 100 个随机划分，每个划分通过 `Pos_tr = sample(1:n, n*0.8)` 获得，这意味着 80% 的数据用于训练，20% 用于测试；并且对每个训练集，执行内层 $K = 5$ 折交叉验证以调节 $lambda$ 超参数。],
  [2.], [`Grpv_k` 包含为调节超参数 $lambda$ 而实施的内层 $K = 5$ 折交叉验证信息。],
  [3.], [现在使用 `cv.glmnet` 函数，它可用于实现带交叉验证的监督学习方法。该函数属于 R 包 glmnet，我们传给该函数的输入是训练集（`X_tr, y_tr`）；`alpha=0` 告诉 glmnet 实现岭回归方法，而 `alpha=1` 命令 glmnet 实现 Lasso 回归。在 `foldid=Grpv_k` 中给出用于调节超参数 $lambda$ 的训练集和测试集；在 `type.measure='mse'` 中指定用于评估内层测试集预测性能的度量，以便选择最佳超参数。],
  [4.], [使用 `lambda=0` 的 `glmnet` 函数实现 OLS 估计量。],
)

需要指出的是，当真实系数中存在一部分较小甚至为零时，Lasso 回归表现特别好。当所有真实系数都中等偏大时，它表现没那么好；不过在这种情况下，它仍然可以在相当窄的小 $lambda$ 值范围内优于线性回归。

== 3.7　Logistic 回归

Logistic 回归是一种有用且传统的工具，用于根据解释变量信息来解释或预测二元响应。它把响应变量的条件分布建模为 Bernoulli 分布，其成功概率为

#eqn(none)[$ P (Y_i = 1 \| bold(x)_i) = p (bold(x)_i \; bold(beta)) = frac(exp (beta_0 + bold(x)_i^("T") bold(beta)_0), 1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0)) . $]

为了在 Logistic 回归下估计参数，假设我们有一组数据 $(bold(x)_i^("T"), y_i)$，$i = 1, dots, n$（训练数据），其中 $bold(x)_i = (x_(i 1), dots, x_(i p))^("T")$ 是特征测量向量，$y_i$ 是第 $i$ 个抽样个体对应的响应测量。为了获得 $beta$ 的 MLE，首先需要构造 $beta$ 参数的似然函数。它由下式给出：

#eqn(none)[$ L (bold(beta) \; bold(y)) = product_i^n p (bold(x)_i \; bold(beta) med)^(y_i) [1 - p (bold(x)_i \; bold(beta))]^(1 - y_i) = product_i^n (frac(p (bold(x)_i \; bold(beta) med), 1 - p (bold(x)_i \; bold(beta) med)))^(y_i) [1 - p (bold(x)_i \; bold(beta))]^1 med\
 = exp (sum_(i = 1)^n y_i (beta_0 + bold(x)_i^("T") bold(beta)_0)) product_(i = 1)^n frac(1, 1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0)) . thin $]

由此，对数似然为

#eqn(none)[$ upright(ell) (bold(beta) \; bold(y)) = log [L (bold(beta) \; bold(y))] = sum_(i = 1)^n y_i (beta_0 + bold(x)_i^("T") bold(beta)_0) - sum_(i = 1)^n log [1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0)] . $]

然后，由于似然的梯度为

#eqn(none)[$ frac(upright(partial ell) (bold(beta) \; bold(y)), partial bold(beta)) = mat(delim: "[", sum_(i = 1)^n y_i;  sum_(i = 1)^n y_i x_(i 1);  dots.v;  sum_(i = 1)^n y_i x_(i p)) - mat(delim: "[", sum_(i = 1)^n frac(exp (beta_0 + bold(x)_i^("T") bold(beta)_0), 1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0));  sum_(i = 1)^n frac(exp (beta_0 + bold(x)_i^("T") bold(beta)_0), 1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0)) x_(i 1);  dots.v;  sum_(i = 1)^n frac(exp (beta_0 + bold(x)_i^("T") bold(beta)_0), 1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0)) x_(i p))\
 = bold(X)^("T") bold(y) - bold(X)^("T") bold(p) (bold(X) \; bold(beta)) thin\
 = bold(X)^("T") [bold(y) - bold(p) (bold(X) \; bold(beta))] \, $]

其中 $bold(p)(bold(X); beta) = [p(bold(x)_1; beta), dots, p(bold(x)_n; beta)]^("T")$，$beta$ 的 MLE $hat(bold(beta))$ 可以通过梯度下降法迭代逼近：

#eqn(none)[$ bold(beta)_(t + 1) = bold(beta)_t + alpha bold(X)^("T") [bold(y) - bold(p) (bold(X) \; bold(beta)_t)] . $]

为了进行推断，$hat(bold(beta))$ 的渐近分布是以 $beta$ 为均值向量的多元正态分布，其方差—协方差矩阵为对数似然 Hessian 矩阵负的期望值之逆，即 $E{[ - frac(partial ell (beta; bold(y)), partial beta partial beta^("T"))]^(-1)} = (bold(X)^("T") bold(W) bold(X))^(-1)$（McCullagh and Nelder 1989）。这是因为

#eqn(none)[$ frac(partial^2 upright(ell) (bold(beta) \; bold(y)), partial beta_j partial beta_k) = frac(upright(partial ell) (bold(beta) \; bold(y)), partial beta_j) = - sum_(i = 1)^n frac(exp (beta_0 + bold(x)_i^("T") bold(beta)_0), [1 + exp (beta_0 + bold(x)_i^("T") bold(beta)_0)]^2) x_(i j) x_(i k)\
 = - sum_(i = 1)^n p (bold(x)_i \; bold(beta)) [1 - p (bold(x)_i \; bold(beta))] x_(i j) x_(i k) $]

对数似然的 Hessian 矩阵由下式给出：

#eqn(none)[$ frac(partial ell (bold(beta) \; bold(y)), partial bold(beta) partial bold(beta)^("T")) = bold(H) = - bold(X)^("T") bold(W X) \, $]

其中 $bold(W) = "Diag"{p(bold(x)_1; beta)[1 - p(bold(x)_1; beta)], dots, p(bold(x)_n; beta)[1 - p(bold(x)_n; beta)]}$。

参数估计完成后，预测响应由估计概率获得：若 $p(bold(x)_o; hat(bold(beta))) > 0.5$，则 $hat(y)_o = 1$；若 $p(bold(x)_o; hat(bold(beta))) <= 0.5$，则 $hat(y)_o = 0$。当然，也可以使用与 0.5 不同的阈值，这可以看作是一个需要调节的超参数，其调节方式类似于岭回归过程中的惩罚参数。

需要指出的是，对数似然的最小化过程可以用一种更高效的迭代技术来完成，称为 Newton–Raphson 技术；它是一种迭代优化技术，利用对数似然函数的局部二次近似。下面是用于搜索 $beta$ 系数的 Newton–Raphson 迭代方程：

#eqn(none)[$ bold(beta)_(t + 1) = bold(beta)_t + bold(H)^(- upright(bold(1))) bold(X)^("T") [bold(y) - bold(p) (bold(X) \; bold(beta)_t)] \, $]

其中 $bold(H) = - bold(X)^("T") bold(W) bold(X)$ 是 Hessian 矩阵，其元素包含对数似然关于 $beta$ 系数的二阶导数。因此，Hessian 的逆为 $bold(H)^(-1) = (bold(X)^("T") bold(W) bold(X))^(-1)$。于是，前面的方程可以表示为

#eqn(none)[$ bold(beta)_(t + 1) = bold(beta)_t + (bold(X)^("T") bold(W X))^(- upright(bold(1))) bold(X)^("T") [bold(y) - bold(p) (bold(X) \; bold(beta)_t)] . $]

需要记住，Hessian 不再是常数，因为它通过权重矩阵 $bold(W)$ 依赖于 $beta$。此外，显然由于 Logistic S 型函数的非线性，Logistic 回归没有闭式解。需要指出的是，如果我们不是最大化似然，而是最小化负对数似然，那么用于更新 $beta$ 系数的 Newton–Raphson 方程为

#eqn(none)[$ bold(beta)_(t + 1) = bold(beta)_t - (bold(X)^("T") bold(W X))^(- upright(bold(1))) bold(X)^("T") [bold(y) - bold(p) (bold(X) \; bold(beta)_t)] . $]

这种用于 Logistic 回归的 Newton–Raphson 算法称为迭代重加权最小二乘，因为对角权重矩阵 $bold(W)$ 被解释为方差。估计 Logistic 回归中 $beta$ 系数的另一种替代方法是 Fisher 得分法，它与刚才描述的 Newton–Raphson 方法非常相似，区别在于它不是使用 Hessian（$bold(H)$），而是使用 Hessian 矩阵的期望值 $E(bold(H))$。

=== 3.7.1　Logistic 岭回归

与 MLR 一样，当存在强共线性时，MLE 的方差会受到严重影响，解释变量的真实效应可能被错误识别（Lee and Silvapulle 1988）。与 MLR 类似，这一点可以直接从 $hat(bold(beta))$ 的渐近协方差矩阵来判断。此外，在常见的预测背景下，当特征数量大于观测数量（$p >> n$）时，设计矩阵不具有满列秩，可能导致过拟合，从而影响使用“MLE”时的期望分类误差（泛化误差）。避免过拟合的一种方法是用正则化 MLE 替代 MLE，就像 MLR 的岭回归 MLE 估计量那样。它定义为

#eqn(none)[$ tilde(bold(beta))_s^R (lambda) = "argmax"_(bold(beta)_s) [upright(ell) (bold(beta)_s \; bold(y) med) - lambda sum_(j = 1)^p beta_(j s)^2] \, $]

其中 $lambda$ 是超参数，其解释与 MLR 中类似。

文献中有一些近似岭回归估计的算法。例如，Genkin 等人（2007）使用循环坐标下降优化算法来近似。所涉及的一维优化问题由修改的 Newton–Raphson 方法求解。Friedman 等人（2008）在更一般的背景下提出了另一种方法。给定 $tilde(bold(beta))_s (lambda)$ 的当前值，坐标 $beta_(k s)$ 的下一次更新为

#eqn(none)[$ beta_(k s) = frac(sum_(i = 1)^n w_i y_(i j)^(*) x_(i j), sum_(i = 1)^n w_i x_(i j)^2 + lambda) $]

其中对 $k = 1, dots, p$，$y_(i j)^(*) = y_i^(*) - tilde(mu)(lambda) - sum_(j != k, j = 1)^p x_(i j s) tilde(beta)_(j s)(lambda)$，而 $mu$ 由下式给出：

#eqn(none)[$ mu = frac(sum_(i = 1)^n w_i e_i^(*), sum_(i = 1)^n w_i) $]

其中 $e_i^(*) = y_i^(*) - sum_(j = 1)^p x_(i j s) tilde(beta)_(j s)(lambda)$，$y_i^(*) = tilde(beta)_0 (lambda) + bold(x)_i^("T") tilde(bold(beta))_(0 s)(lambda) + frac(y_i - p(bold(x)_i; tilde(bold(beta))_s (lambda)), w_i)$，且 $w_i = p(bold(x)_i; tilde(bold(beta))_s (lambda))[1 - p(bold(x)_i; tilde(bold(beta))_s (lambda))]$，$i = 1, dots, n$，它们是随更新而变化的伪响应和权重。这可以通过在当前值 $tilde(bold(beta))_s (lambda)$ 处关于 $beta_(k s)$ 最大化惩罚似然的下一次二次近似来获得：

#eqn(none)[$ upright(ell) (bold(beta)_s \; bold(y)) - lambda sum_(j = 1)^p lr(|beta_(j s)|) approx upright(ell)^(*) (bold(beta)_s \; bold(y)) - lambda / 2 sum_(j = 1)^p beta_(j s)^2 + c \, $]

其中 $ell^(*)(bold(beta)_s; bold(y)) = - 1 / 2 sum_(i = 1)^n w_i (y_i^(*) - mu - sum_(j = 1)^p x_(i j s) beta_(j s))^2$ 是 $ell(bold(beta)_s; bold(y))$ 在当前值 $tilde(bold(beta))_s (lambda)$ 处的二次近似，$c$ 是不依赖于 $bold(beta)_s$ 的常数。更多实现细节（glmnet R 包）可参见 Friedman 等人（2008）。注意，在这种近似下，$beta$ 系数可以按如下方式更新：

#eqn(none)[$ hat(bold(beta))_s^R (lambda) = (bold(X)_s^("T") bold(W) bold(X)_s + bold(lambda) bold(D))^(- 1) bold(X)_s^("T") bold(W) bold(y) \, $]

其中 $bold(W) = "Diag"(w_1, dots, w_n)$，$bold(D)$ 是前面定义的对角矩阵。

=== 3.7.2　Lasso Logistic 回归

Lasso 惩罚可以应用于其他模型（Tibshirani 1996）。特别地，对于 Logistic 回归，$bold(beta)_s$ 的 Lasso 估计定义为

#eqn(none)[$ bold(beta)^tilde.op_s^L (lambda) = "argmax"_(bold(beta)_s) ell_L (bold(beta)_s \; bold(y)) \, $]

其中 $ell_L (bold(beta)_s; bold(y)) = ell(bold(beta)_s; bold(y)) - lambda sum_(j = 1)^p |beta_(j s)|$，通常称为正则化 Lasso 似然。获得该 Lasso 估计同样需要数值方法。有几种可能（Genkin et al. 2007），例如非二次规划和迭代重加权最小二乘（Tibshirani 1996）；但这里我们简要描述 Friedman 等人（2008）提出并在 glmnet R 包中实现的一种方法。该方法对惩罚重加权最小二乘应用坐标下降过程，而惩罚重加权最小二乘是通过在当前系数值附近对似然作 Taylor 近似形成的。也就是说，该过程通过下式依次更新参数：

#eqn(none)[$ tilde(bold(beta))_s = "argmin"_(bold(beta)_(bold(s))) (- upright(ell)^(*) (bold(beta)_s \; bold(y)) + lambda / 2 sum_(j = 1)^p lr(|beta_(j s)|)) \, $]

其中 $ell^(*)(bold(beta)_s; bold(y)) = - 1 / 2 sum_(i = 1)^n w_i (y_i^(*) - mu - sum_(j = 1)^p x_(i j s) beta_(j s))^2 + c$，$y_i^(*) = tilde(beta)_0 (lambda) + bold(x)_i^("T") tilde(bold(beta))_(0 s)(lambda) + frac(y_i - p(bold(x)_i; tilde(bold(beta))_s (lambda)), w_i)$，且 $w_i = p(bold(x)_i; tilde(bold(beta))_s (lambda))[1 - p(bold(x)_i; tilde(bold(beta))_s (lambda))]$，$i = 1, dots, n$，如岭回归情形中所定义。更多实现细节可参见 Friedman 等人（2008）。

=== 例 5

在本例中，我们使用的数据对应 40 个品系，每个品系种植四个重复。出于说明目的，我们以一个基于株高的二元变量作为响应。这里使用的特征矩阵由基因组关系矩阵（$bold(G)$）获得，即 $bold(X) = bold(Z)_L bold(G)^(1 / 2)$，其中 $bold(G)^(1 / 2)$ 是 $bold(G)$ 的平方根矩阵。

对于该数据集，我们在完整数据集的 100 个随机划分（20% 用于测试——评估性能，80% 用于训练）上评估了 Logistic 回归、Logistic 岭回归和 Lasso Logistic 回归的性能。性能以测试数据中正确分类案例的比例（PCCC）衡量。这些结果汇总在表 3.2 中，表中报告了每种方法在 100 个划分上的 PCCC 均值（PCCC）和标准差（SD）。该表表明，平均而言，标准 Logistic 方法（SLR）比另外两种方法略好，甚至优于 Lasso 解。在 100 个随机划分中，SLR、Logistic 岭回归（LRR）和 Logistic Lasso 回归（LLR）分别有 72、24 和 4 次得到更高的 PCCC 值。然而，由于不同划分之间得到的偏差较大，三种方法的性能差异并不显著。

#tabx("3.2", [标准、Ridge 与 Lasso Logistic 回归模型的性能], {
table(columns: (0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[方法]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SD]]
  ),
  table.cell(align: left + horizon)[标准 Logistic 回归（SLR）],
  table.cell(align: center + horizon)[0.7284],
  table.cell(align: center + horizon)[0.0765],
  table.cell(align: left + horizon)[Logistic 岭回归（Ridge）],
  table.cell(align: center + horizon)[0.7240],
  table.cell(align: center + horizon)[0.0763],
  table.cell(align: left + horizon)[Lasso Logistic 回归（Lasso）],
  table.cell(align: center + horizon)[0.7206],
  table.cell(align: center + horizon)[0.0705],
)
}, size: 8.8pt, long: false)

计算是借助 glmnet R 包完成的，使用以下 R 代码：

```
#########################R code for Example 5#######################
load(file ='dat-E3.5.RData')
dat_F = dat$dat_F
dat_F = dat_F[order(dat_F$Rep,dat_F$GID),]
head(dat_F)
G = dat$G
dat_F$y = dat_F$Height
ZL = model.matrix(~0+GID,data=dat_F)
colnames(ZL)
Pos = match(colnames(ZL),paste('GID',colnames(G),sep=''))
max(abs(diff(Pos)))
y = dat_F$y
ei = eigen(G)
X = ZL%*%ei$vectors%*%diag(sqrt(ei$values))%*%t(ei$vectors)
n = length(y)
library(glmnet)
#5FCV
set.seed(1)
Tab = data.frame()
set.seed(1)
for(k in 1:100)
{
 Pos_tr = sample(1:n,n*0.8)
 y_tr = y[Pos_tr] ; X_tr = X[Pos_tr,]; n_tr = dim(X_tr)[1]
 y_tst = y[-Pos_tr]; X_tst = X[-Pos_tr,]
 #Partition for internal training the model
 Grpv_k = findInterval(cut(sample(1:n_tr,n_tr),breaks=5),1:n_tr)
 #RR
 A_RR = cv.glmnet(X_tr,y_tr,family='binomial',
  alpha=0,foldid=Grpv_k,type.measure='class')
 yp_RR = as.numeric(predict(A_RR,newx=X_tst,s='lambda.min',type='class'))
 #LR
 A_LR = cv.glmnet(X_tr,y_tr,family='binomial',
  alpha=1,foldid=Grpv_k,type.measure='class')
 yp_LR = as.numeric(predict(A_LR,newx=X_tst,s='lambda.min',type='class'))
 #SLR
 A_SLR = glmnet(X_tr,y_tr,family='binomial',alpha=0,lambda=0)
 yp_SLR = as.numeric(predict(A_SLR,newx=X_tst,type='class'))
 Tab = rbind(Tab,data.frame(PT=k,PCCC_RR = 1-mean(y_tst!=yp_RR),
  PCCC_LR = 1-mean(y_tst!=yp_LR),
  PCCC_SLR = 1-mean(y_tst!=yp_SLR)))
 cat('k = ', k,'\n')
}
Tab
```

此外，在这段 R 代码中有四个相关要点：

#listblock(
  [1.], [实施了 100 个随机划分，`Pos_tr = sample(1:n, n*0.8)`，其中 80% 用于训练，20% 用于测试；并且对每个训练集执行内层 $K = 5$ 折交叉验证以调节 $lambda$ 超参数。],
  [2.], [这里 `Grpv_k` 同样包含用于调节超参数 $lambda$ 的内层 $K = 5$ 折信息。],
  [3.], [使用 `cv.glmnet` 函数，输入包括：（a）训练集（`X_tr, y_tr`）；（b）`alpha=0` 实现岭回归，`alpha=1` 实现 Lasso 回归；（c）`foldid=Grpv_k` 包含用于调节超参数 $lambda$ 的训练集和测试集；（d）`family='binomial'` 实现 Logistic 回归；（e）`type.measure='class'` 作为分类数据的度量，用于衡量内层测试集的预测性能，从而选择超参数 $lambda$ 的最佳值。],
  [4.], [使用 `family='binomial'` 和 `lambda=0` 的 `glmnet` 函数实现不带惩罚的 Logistic 回归。],
)

=== 附录 1:示例 2 所用 Ridge 回归的 R 代码

#raw("TR_RR.R") 脚本文件必须包含以下内容:

```
library(epiR)
source("RR.R")
Tr_RR_f<-function(y_tr,X_tr,K=5,KG=100,KR=1)
{
 n_tr = dim(X_tr)[1]
 X_tr_s = scale2_f(X_tr)
 mu = mean(y_tr)
 y_tr = y_tr-mu
 #Inner CV
 lambv = lamb_f(X_tr,K=KG,li=1e-7,ls=1-1e-7)
 iPEv_mean = 0
 for(ir in 1:KR)
 {
 iPE_mat = matrix(0,nr=length(lambv),nc=K)
 MSEP_mat=iPE_mat
 Grpv = findInterval(cut(sample(1:n_tr,n_tr),breaks=K),1:n_tr)
 for(i in 1:K)
 {
 Pos_itr = which(Grpv!=i)
 X_itr = X_tr_s[Pos_itr,]
 y_itr = y_tr[Pos_itr];
 y_itst = y_tr[-Pos_itr];
 dat_itr = data.frame(y=y_itr,X=X_itr)
 n_itr = dim(X_itr)[1]
 betav_itr = A_RR_f_a_V(y_itr,X_itr,lambv)
 yp_mat = 0 + (X_tr_s[-Pos_itr,])%*%betav_itr
 iPEv = colMeans((matrix(y_itst,nr=length(y_itst),
   nc=length(lambv))-yp_mat)**2)
 iPE_mat[,i] =iPEv
 }
 iPEv_mean = (ir-1)/ir*iPEv_mean + rowMeans(iPE_mat)/ir
 }
 #
 plot(log(lambv),iPEv_mean)
 Pos_o = which.min(iPEv_mean)
 lamb_o = lambv[Pos_o]
 A_RR = RR_f(y=y_tr+mu,X=X_tr,lamb=lamb_o,Intercept = TRUE,Std=TRUE)
 betav_s = A_RR$betav_s
 betav_o = A_RR$betav_o
 list(lamb_o = lamb_o, betav_s = betav_s,
 betav_o = betav_o,
 lambv=lambv,iPEv_mean=iPEv_mean,X_tr=X_tr,y_tr =y_tr,Grpv=Grpv)
}
Pred_RR_f<-function(y_tst,X_tst,TR_RR)
{
 #betava_RR = TR_RR$betava_RR
 y_tr = TR_RR$y_tr; X_tr = TR_RR$X_tr
 X = rbind(X_tr,X_tst)
 betav_s = TR_RR$betav_s
 betav_o = TR_RR$betav_o
 yp_tst = c(cbind(1,X_tst)%*%betav_o)
 plot(y_tst,yp_tst); abline(a=0,b=1)
 MSEP_RR = mean((y_tst-yp_tst)**2)
 list(MSEP=MSEP_RR, betav_s = betav_s,betav_o = betav_o)
}
Pred_ols_f<-function(y_tst,X_tst,y_tr,X_tr)
{
 #OLS
 p = dim(X_tr)[2]
 A = lm_f(y_tr,X_tr)
 sdv = apply(X_tr,2,sd2_f)
 A_inv = diag(c(1,1/sdv))
 A_inv[1,1] = 1
 A_inv[1,2:(p+1)] = -apply(X_tr,2,mean)/sdv
 betav_s = A$betav_s
 betav_o = A_inv%*%betav_s
 yp_tst_ols = c(cbind(1,X_tst)%*%betav_o)
 MSEP_ols = mean((y_tst-yp_tst_ols)**2)
 list(MSEP=MSEP_ols,betav_s = betav_s)
}
```

由 source("RR.R") 访问的脚本文件必须包含以下 R 代码:

```
sd2_f<-function(x)
{
 (mean((x-mean(x))**2))^0.5
}
scale2_f<-function(X)
{
 scale(X,center=TRUE,scale = apply(X,2,sd2_f))
}
#RR internal standarized: zij = (xij-x̄_j)/ss_j
#ss_j = mean (xij-x̄_j)^2
RR_f<-function(y,X,lamb = 0, Intercept=TRUE,Std=TRUE)
{
 p = dim(X)[2]; n = dim(X)[1]
 if(Std == TRUE)
 {
 sdv = apply(X,2,sd2_f)
 A_inv = diag(c(1,1/sdv))
 A_inv[1,1] = 1
 A_inv[1,2:(p+1)] = -apply(X,2,mean)/sdv
 mu = mean(y)
 X_s = scale2_f(X)
 Xa = X_s
 svd_X = svd(Xa); d1 = svd_X$d
 Gama1 = svd_X$v
 U = svd_X$u
 pa = dim(Gama1)[2]
 betav_s = c(mu,Gama1%*%(((d1/(d1^2+lamb)))*(t(U)%*%(y-mu))))
 betav_o = A_inv%*%betav_s# betav in orginal scale
 list(betav_s = betav_s,betav_o=betav_o)
 }
 else
 {
 Xa = X
 sdv = apply(X,2,sd2_f)
 p = dim(X)[2]
 svd_X = svd(Xa)
 d1 = svd_X$d
 Gama1 = svd_X$v; U = svd_X$u
 betav = Gama1%*%((d1/(d1^2+lamb))*(t(U)%*%(y)))#-mean(y)
 betav
 #tX = t(X)
 #betav = ginv(tX%*%X+lamb*diag(p))%*%tX%*%y
 #betav
 }
}
RR_f_V = Vectorize(RR_f,'lamb')
A_RR_f_a <-function(y_itr,X_itr,lamb)
{
 A = RR_f(y=y_itr,X=X_itr,lamb=lamb,Std=FALSE,Intercept = FALSE)
 A
}
A_RR_f_a_V<-Vectorize(A_RR_f_a,'lamb')
lamb_f<-function(X,K=100,li=0.001,ls=0.999)
{
 Xac = scale2_f(X)
 n = dim(Xac)[1]
 R2v = seq(li,ls,length=K)
 lambv = (1-R2v)/R2v*sum(diag(Xac%*%t(Xac)))/n
 lambv = exp(seq(min(log(lambv)),max(log(lambv)),length=K))
 sort(lambv,decreasing = TRUE)
}
library(MASS)
lm_f<-function(y,X)
{
 p = dim(X)[2]
 sdv = apply(X,2,sd2_f)
 A_inv = diag(c(1,1/sdv))
 A_inv[1,1] = 1
 A_inv[1,2:(p+1)] = -apply(X,2,mean)/sdv
 X = scale2_f(X); mu = mean(y);
 svd_X = svd(X); d = svd_X$d
 d1 = svd_X$d; Gama1 = svd_X$v; U = svd_X$u
 betav_s = c(mu,Gama1%*%((1/d1)*(t(U)%*%(y-mu))))
 betav_o = A_inv%*%betav_s# betav in orginal scale
 list(betav_s = betav_s,betav_o=betav_o)
}
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Allaire JJ, Chollet F (2019) keras: R Interface to ‘Keras’. R package version, 2(4)],
  [\[2\]], [Beysolow T II (2017) Introduction to deep learning using R: a step-by-step guide to learning and implementing deep learning models using R. Apress, San Francisco, CA],
  [\[3\]], [Burden RL, Faires JD (2011) Numerical analysis. Cengage Learning, Boston, MA],
  [\[4\]], [Casella G, Berger RL (2002) Statistical inference. Duxbury, Thomson Learning, Pacific Grove, CA],
  [\[5\]], [Christensen P (2011) Plane answers to complex questions: the theory of linear models. Springer Science+Business Media, New York],
  [\[6\]], [Efron B, Hastie T, Johnstone I, Tibshirani R (2004) Least angle regression. Ann Stat 32(2):407–499],
  [\[7\]], [Friedman J, Hastie T, Hoeing H, Tibshirani R (2007) Pathwise coordinate optimization. Ann Appl Stat 2(1):302–332],
  [\[8\]], [Friedman J, Hastie T, Tibshirani R (2008) Sparse inverse covariance estimation with the graphical lasso. Biostatistics 9(3):432–441],
  [\[9\]], [Friedman J, Hastie T, Tibshirani R (2010) Regularization paths for generalized linear models via coordinate descent. J Stat Softw 33(1):1–22],
  [\[10\]], [Genkin A, Lewis D, Madigan D (2007) Large-scale Bayesian logistic regression for text categorization. Technometrics 49(3):291–304],
  [\[11\]], [Goodfellow I, Bengio Y, Courville A (2016) Deep learning. The MIT Press, Cambridge, MA],
  [\[12\]], [Hastie T, Tibshirani R, Friedman J (2009) The elements of statistical learning: data mining, inference, and prediction. Springer, New York],
  [\[13\]], [Hastie T, Tibshirani R, Wainwright M (2015) Statistical learning with sparsity: the lasso and generalizations. Chapman and Hall/CRC, New York],
  [\[14\]], [Haykin S (2009) Neural networks and learning machines. Pearson Prentice Hall, New Jersey, p 909],
  [\[15\]], [James G, Witten D, Hastie T, Tibshirani R (2013) An introduction to statistical learning: with applications in R. Springer Science+Business Media, New York],
  [\[16\]], [Lee AH, Silvapulle MJ (1988) Ridge estimation in logistic regression. Commun Stat Simul Comput 178(4):1231–1257. https://doi.org/10.1080/03610918808812723],
  [\[17\]], [McCullagh P, Nelder JA (1989) Generalized linear models. Chapman and Hall, London, England],
  [\[18\]], [Montgomery DC, Peck EA, Vining GG (2012) Introduction to linear regression. Wiley, Hoboken, NJ],
  [\[19\]], [Nocedal J, Wright SJ (2006) Numerical optimization. Springer, New York],
  [\[20\]], [Rencher AC, Schaalje GB (2008) Linear models in statistics. Wiley, Hoboken, NJ],
  [\[21\]], [Tibshirani R (1996) Regression shrinkage and selection via the lasso. J R Stat Soc B 58(1):267–288],
  [\[22\]], [Wakefield J (2013) Bayesian and frequentist regression methods. Springer Science+Business Media, New York],
  [\[23\]], [Warner B, Misra M (1996) Understanding neural networks as statistical tools. Am Stat 50(4):284–293],
)

