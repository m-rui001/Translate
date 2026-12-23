// 第 6 章  Bayesian Genomic Linear Regression
// 自动生成，请勿手改；修改 translated/ch06_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 6 章　贝叶斯基因组线性回归

== 6.1　贝叶斯定理与贝叶斯线性回归

与经典统计推断假设定义模型的参数 $bold(theta)$ 是固定未知量不同,在贝叶斯推断中它被视为随机变量,其变异试图在收集数据点之前表示关于它的知识或无知(Box and Tiao 1992)。描述这种变异的概率密度函数称为先验分布,它是贝叶斯框架中完整模型设定的一个附加组成部分。

给定数据集 $bold(y)_n = (y_1, dots, y_n)$,假设其分布为 $f(bold(y) | bold(theta))$,以及参数 $bold(theta)$ 的先验分布 $f(bold(theta))$,贝叶斯分析利用贝叶斯定理结合这两部分信息,以获得参数的后验分布,推断完全基于该后验分布(Christensen et al. 2011):

#eqn(none)[$ f (bold(theta) \| bold(y)) = frac(f (bold(y) \, bold(theta)), f (bold(y))) = frac(f (bold(theta)) f (bold(y) \| bold(theta)), f (bold(y))) prop f (bold(theta)) L (bold(theta) \; bold(y)) \, $]

其中 $f(bold(y)) = integral f(bold(y) | bold(theta)) f(bold(theta)) dif bold(theta) = E_bold(theta)[f(bold(y) | bold(theta))]$ 是 $bold(y)$ 的边缘分布。该条件分布描述了在收集数据之后关于 $bold(theta)$ 所知道的内容,可以看作是用数据中包含的信息对关于 $bold(theta)$ 的先验知识进行更新,这是通过似然函数 $L(bold(theta); bold(y))$ 完成的(Box and Tiao 1992)。

一般而言,由于后验分布并不总是具有可识别的形式,而且从中模拟往往并不容易,因此采用数值近似方法。一旦获得后验分布的样本,参数的估计通常通过平均样本值,或在感兴趣的是其他量时平均样本值的函数来求取。例如,在具有密集分子标记的基因组预测中,主要兴趣是预测只具有基因型信息、环境变量或其他信息(协变量)的未表型个体的感兴趣性状。在这种情况下,一种方便的做法是将待预测个体 $(bold(y)_p)$ 包含在待抽样的后验分布中。

具体而言,正态线性回归模型(见第 3 章)的标准贝叶斯框架

#eqn("6.1")[$ Y = beta_0 + sum_(j = 1)^p X_j beta_j + epsilon.alt $]

其中 $epsilon$ 是均值为 0、方差为 $sigma^2$ 的正态分布随机误差,通过假设以下非信息先验分布来完全指定:$bold(beta)$ 和 $log(sigma)$ 近似独立且局部均匀。

#eqn("6.2")[$ f (bold(beta) \, sigma^2) prop sigma^(- 2) $]

它不是恰当分布,因为它积分不为 1(Box and Tiao 1992; Gelman et al. 2013)。然而,当 $bold(X)$ 具有满列秩时,后验分布是恰当分布,其由下式给出

#eqn(none)[$ f (bold(beta) \, sigma^2 \| bold(y) \, bold(X)) prop (sigma^2)^(- n / 2) exp [- frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta))^("T") (bold(y) - bold(X) bold(beta))] (sigma^2)^(- 1)\
 prop (sigma^2)^(- n / 2) exp [- frac(1, 2 sigma^2) (bold(beta)^("T") bold(X)^("T") bold(X) bold(beta) - 2 bold(y)^("T") bold(X) bold(beta) + bold(y)^("T") bold(y))] (sigma^2)^(- 1)\
 prop (sigma^2)^(- frac(p + 1, 2)) exp [- frac(1, 2 sigma^2) (bold(beta) - tilde(bold(beta)))^("T") bold(X)^("T") bold(X) (bold(beta) - tilde(bold(beta))) - frac(1, 2 sigma^2) (bold(y)^("T") bold(y) - tilde(bold(beta))^("T") bold(X)^("T") bold(X) tilde(bold(beta)))] (sigma^2)^(- 1 - (n - p - 1) \/ 2)\
 prop (sigma^2)^(- frac(p + 1, 2)) exp [- frac(1, 2 sigma^2) (bold(beta) - tilde(bold(beta)))^("T") bold(X)^("T") bold(X) (bold(beta) - tilde(bold(beta)))] (sigma^2)^(- 1 - (n - p - 1) \/ 2) exp med [- frac(1, 2 sigma^2) bold(y)^("T") (bold(I) - bold(H)) bold(y)]\
 prop (sigma^2)^(- frac(p + 1, 2)) exp [- frac(1, 2 sigma^2) (bold(beta) - tilde(bold(beta)))^("T") bold(X)^("T") bold(X) (bold(beta) - tilde(bold(beta)))] (sigma^2)^(- 1 - frac(n - p - 1, 2)) exp (- frac((n - p - 1) tilde(sigma)^2, 2 sigma^2)) \, $]

其中 $tilde(bold(beta)) = (bold(X)^("T") bold(X))^(- 1) bold(X)^("T") bold(y)$,$tilde(sigma)^2 = frac(1, n - p - 1) bold(y)^("T") (bold(I) - bold(H)) bold(y)$,且 $bold(H) = bold(X) (bold(X)^("T") bold(X))^(- 1) bold(X)^T$。由此,$sigma^2$ 的边缘后验分布为 $sigma^2 | bold(y), bold(X) tilde.op I G((n - p - 1) \/ 2, frac((n - p - 1) tilde(sigma)^2, 2))$,其均值为 $frac((n - p - 1) tilde(sigma)^2, 2) \/ [(n - p - 1) \/ 2] = tilde(sigma)^2$;并且在给定 $sigma^2$ 时,$bold(beta)$ 的后验条件分布为 $bold(beta) | sigma^2, bold(y), bold(X) tilde.op N(tilde(bold(beta)), sigma^2 (bold(X)^("T") bold(X))^(- 1))$。

== 6.2　贝叶斯基因组岭回归

当 $p > n$ 时,$bold(X)$ 不具有满列秩,模型(6.1)的后验可能不是恰当的(Gelman et al. 2013),因此一种解决方案是考虑独立恰当先验分布:$bold(beta) tilde.op N(bold(0), bold(I) sigma^2)$ 和 $sigma^2 tilde.op I G(alpha_0, alpha_0)$,对于大的 $sigma^2$ 值 $(10^6)$ 和小的 $alpha_0$ 值 $(10^(-3))$,它是对(6.1)中给出的标准非信息先验的近似(Christensen et al. 2011)。在基因组预测中采用类似的先验设定,其中通过采用不同的参数先验分布获得不同模型。例如,具有标准化协变量 $(bold(X)_j')$ 的贝叶斯线性岭回归(Pérez and de los Campos 2014)由下式给出

#eqn("6.3")[$ Y = mu + sum_(j = 1)^p X_j beta_j + epsilon.alt $]

均值参数 $(mu)$ 采用平坦先验 $f(mu) prop 1$,它可以通过 $mu tilde.op N(0, sigma_0^2)$ 近似指定,其中 $sigma_0^2$ 取大值 $(10^(10))$;$bold(beta)$ 系数上采用均值为零向量、协方差矩阵为 $sigma_beta^2 bold(I)_p$ 的多元正态分布,$bold(beta)_0 = (beta_1, dots, beta_p)^("T") | sigma_beta^2 tilde.op N_p (bold(0), bold(I)_p sigma_beta^2)$;方差分量采用尺度逆卡方分布作为先验:$sigma_beta^2 tilde.op chi_(v_beta, S_beta)^(- 2)$(回归系数 $beta_j$ 方差的先验)和 $sigma^2 tilde.op chi_(v, S)^(- 2)$(随机误差 $epsilon$ 方差的先验),其中 $chi_(v, S)^(- 2)$ 表示形状参数为 $v$、尺度参数为 $S$ 的尺度逆卡方分布。该模型参数的联合后验分布,即 $bold(theta) = (mu, bold(beta)_0^T, sigma^2, sigma_beta^2)^T$,由下式给出

#eqn(none)[$ f (mu \, bold(beta)_0^("T") \, sigma_beta^2 \, sigma^2 \| bold(y) \, bold(X)) prop L (mu \, bold(beta)_0^("T") \, sigma^2 \; bold(y)) f (bold(theta))\
 prop L (mu \, bold(beta)_0^("T") \, sigma^2 \; bold(y)) f (mu) f (bold(beta)_0 \| sigma_beta^2) f (sigma_beta^2) f (sigma^2)\
 prop 1 / (2 pi sigma^2)^(n / 2) exp [- frac(1, 2 sigma^2) lr(bar.v.double bold(y) - 1_n mu - bold(X)_1 bold(beta)_0 bar.v.double)^2] times exp (- frac(1, 2 sigma_0^2) mu^2)\
 times 1 / (sigma_beta^2)^(p / 2) exp ([- frac(1, 2 sigma_beta^2) bold(beta)_0^("T") bold(beta)_0]) times frac((S_beta / 2)^(v_beta / 2), Gamma (v_beta / 2) (sigma_beta^2)^(1 + v_beta / 2)) exp (- frac(S_beta, 2 sigma_beta^2)) thin\
 times frac((S / 2)^(v / 2), Gamma (v / 2) (sigma^2)^(1 + v / 2)) exp (- frac(S, 2 sigma^2)) . $]

它没有已知形式,也不容易从中模拟取值,因此需要数值方法来探索它。模拟该分布取值的一种方式是 Gibbs 抽样方法,它包括在给定其余参数的条件下,交替生成每个变量(或变量块)的完全条件分布的样本(Casella and George 1992)。

实现 Gibbs 抽样器的完全条件后验在以下各行中给出。

$bold(beta)_0$ 的条件后验分布由下式给出

#eqn(none)[$ f (bold(beta)_0 \| -) prop L (mu \, bold(beta)_0^("T") \, sigma^2 \; bold(y)) f (bold(beta)_0 \| sigma_beta^2)\
 prop exp [- frac(1, 2 sigma^2) lr(bar.v.double bold(y) - 1_n mu - bold(X)_1 bold(beta)_0 bar.v.double)^2 - frac(1, 2 sigma_beta^2) bold(beta)_0^("T") bold(beta)_0]\
 prop exp {- 1 / 2 [bold(beta)_0^("T") (sigma_beta^(- 2) bold(I)_n + sigma^(- 2) bold(X)_1^("T") bold(X)_1) bold(beta)_0 - 2 sigma^(- 2) (bold(y) - 1_n mu)^("T") bold(X)_1 bold(beta)_0]} med\
 prop exp {- 1 / 2 [(bold(beta)_0 - tilde(bold(beta))_0)^("T") tilde(bold(Sigma))_0^(- 1) (bold(beta)_0 - tilde(bold(beta))_0)]} med $]

其中 $tilde(bold(Sigma))_0 = (sigma_beta^(- 2) bold(I)_p + sigma^(- 2) bold(X)_1^("T") bold(X)_1)^(- 1)$,$tilde(bold(beta))_0 = sigma^(- 2) tilde(bold(Sigma))_0 bold(X)_1^("T") (bold(y) - upright(1)_n mu)$。也就是说,$bold(beta)_0 | - tilde.op N_p (tilde(bold(beta))_0, tilde(bold(Sigma))_0)$。类似地,$mu$ 的条件分布为 $mu | - tilde.op N(tilde(mu), tilde(sigma)_0^2)$,其中 $tilde(sigma)_0^2 = sigma^2 / n$,且 $tilde(mu) = 1 / n upright(1)_n^("T") (bold(y) - bold(X)_1 bold(beta)_0)$。

$sigma^2$ 的条件分布为

#eqn(none)[$ f (sigma^2 \| -) prop L (mu \, bold(beta)_0^("T") \, sigma^2 \; bold(y)) f (sigma^2)\
 prop 1 / (sigma^2)^(n / 2) exp [- frac(1, 2 sigma^2) lr(bar.v.double bold(y) - 1_n mu - bold(X)_1 bold(beta)_0 bar.v.double)^2] frac((S / 2)^(v / 2), Gamma (v / 2) (sigma^2)^(1 + v / 2)) exp (- frac(S, 2 sigma^2))\
 prop (tilde(S) / 2)^(tilde(v) / 2) / (sigma^2)^(1 + tilde(v) / 2) exp (- frac(tilde(S), 2 sigma^2)) \, $]

其中 $tilde(v) = v + n$ 且 $tilde(S) = S + ||bold(y) - upright(1)_n mu - bold(X)_1 bold(beta)_0||^2$。因此,$sigma^2 | - tilde.op chi_(tilde(v), tilde(S))^(- 2)$,其中 $chi_(v, s)^(- 2)$ 表示参数为 $v$ 和 $S$ 的尺度逆卡方分布。类似地,$sigma_beta^2 | - tilde.op chi_(tilde(v)_beta, tilde(S)_beta)^(- 2)$,其中 $tilde(v)_beta = v_beta + p$ 且 $tilde(S)_beta = S_beta + bold(beta)_0^("T") bold(beta)_0$。

总之,对于岭回归模型,Gibbs 抽样器由以下步骤组成:

#listblock(
  [1.], [(1.) 为 $mu$、$bold(beta)_0$ 和 $sigma^2$ 选择初始值。],
  [2.], [(2.) 模拟 $sigma_beta^2$ 的完全条件分布,其中 $chi_(tilde(v), tilde(S)_beta)^(- 2)$ 表示形状参数为 $tilde(v)_beta = v_beta + p$、尺度参数为 $tilde(S)_beta = S_beta + bold(beta)_0^("T") bold(beta)_0$ 的尺度逆卡方分布:
#eqn(none)[$ sigma_beta^2 divides mu \, bold(beta)_0 \, sigma^2 tilde.op chi_(v^tilde.op \, S^tilde.op_beta)^(- 2) \, $]],
  [3.], [(3.) 模拟 $bold(beta)_0$ 的完全条件后验分布,其中 $tilde(bold(Sigma))_0 = (sigma_beta^(- 2) bold(I)_p + sigma^(- 2) bold(X)_1^("T") bold(X)_1)^(- 1)$ 且 $tilde(bold(beta))_0 = sigma^(- 2) tilde(bold(Sigma))_0 bold(X)_1^("T") (bold(y) - upright(1)_n mu)$:
#eqn(none)[$ bold(beta)_0 divides mu \, sigma_beta^2 \, sigma^2 tilde.op bold(N)_p (bold(beta)^tilde.op_0 \, bold(Sigma)^tilde.op_0) \, $]],
  [4.], [(4.) 模拟 $mu$ 的完全条件分布,其中 $tilde(sigma)_mu^2 = sigma^2 / n$ 且 $tilde(mu) = 1 / n upright(1)_n^("T") (bold(y) - bold(X)_1 bold(beta)_0)$:
#eqn(none)[$ mu divides bold(beta)_0 \, sigma_beta^2 \, sigma^2 tilde.op bold(N) (mu^tilde.op \, sigma^tilde.op_mu^2) \, $]],
  [5.], [(5.) 模拟 $sigma^2$ 的完全条件分布,其中 $tilde(v) = v + n$ 且 $tilde(S) = S + ||bold(y) - upright(1)_n mu - bold(X)_1 bold(beta)_0||^2$:
#eqn(none)[$ sigma^2 divides mu \, bold(beta)_0 \, sigma_beta^2 tilde.op chi_(v^tilde.op \, S^tilde.op)^(- 2) \, $]],
  [6.], [(6.) 根据希望模拟的参数向量 $(bold(beta)^("T"), sigma_beta^2, sigma^2)$ 的取值数量,重复步骤 2–5。通常需要大量迭代,并丢弃其中较早的一部分,最后对其余每次迭代的参数取平均以获得其估计。],
)

上述 Gibbs 抽样器可以用 BGLR R 包轻松实现:如果未指定超参数 $S$–$v$ 和 $S_beta$–$v_beta$,BGLR 函数默认赋 $v = v_beta = 5$,并给 $S$ 和 $S_beta$ 赋值使得 $sigma^2$ 和 $sigma_beta^2$ 先验(逆尺度卡方)的众数匹配总方差的一定比例 $(1 - R^2)$ 和 $R^2$:$S = "Var"(Y) times (1 - R^2) times (v + 2)$ 和 $S_beta = "Var"(Y) times R^2 times (v_beta + 2)$(详见附录 2)。具体而言,在 BGLR 中,该模型可以通过运行以下 R 代码实现:

```
 ETA = list( list( model = ‘BRR’, X = X1, df0 = vβ, S0 = Sβ, R2 = 1-R2) )
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

其中 `nIter = 1e4` 和 `burnIn = 1e3` 是所需的迭代次数以及计算参数估计时要丢弃的迭代次数。记住,当未给定超参数值时,它们被设为默认值,如前所述。

BRR 的一个不诱导 $bold(beta)$ 系数收缩的子模型通过假设 $(beta_1, dots, beta_p)^("T") | sigma_beta^2 tilde.op N_p (bold(0), bold(I)_p sigma_beta^2)$ 并忽略 $sigma_beta^2$ 的先验分布、将其设为一个非常大的值 $(10^(10))$ 得到。注意,该模型与采用先验(6.2)得到的贝叶斯模型非常相似,在先验(6.2)下 $bold(beta)$ 系数仅用似然函数中包含的信息来估计(Pérez and de los Campos 2014)。该先验模型也可以在 BGLR 包中实现,称为 `FIXED`。当然,实现它的 Gibbs 抽样器步骤与前面描述的 BRR 步骤相同,只是去掉了步骤 2(不从 $sigma_beta^2$ 模拟)并且将 $sigma_beta^(- 2)$ 在 $bold(beta)_0$ 的完全条件(步骤 3)中设为零。

== 6.3　贝叶斯 GBLUP 基因组模型

在基因组预测中,用于预测感兴趣性状表现的标记数往往远大于样本中已表型的个体数 $(p >> n)$;因此,在探索 $bold(beta)$ 系数的后验分布时可能出现一些计算困难。当主要目标是将该模型用于预测目的时,一种解决方案是直接模拟 $bold(g) = bold(X)_1 bold(beta)_0$(育种值或基因组效应,Lehermeier et al. 2013)的取值而不是只模拟 $bold(beta)_0$,从而降低问题维数。为此,首先注意由于 $bold(beta)_0 | sigma_beta^2 tilde.op N_p (bold(0), bold(I)_p sigma_beta^2)$,为诱导 $bold(g)$ 的先验,它被定义为 $bold(g) = bold(X)_1 bold(beta)_0 | sigma_beta^2 tilde.op N_n (bold(0), sigma_beta^2 bold(X)_1 bold(X)_1^("T")) = N_n (bold(0), sigma_g^2 bold(G))$,其中 $sigma_g^2 = p sigma_beta^2$,且 $bold(G) = 1 / p bold(X)_1 bold(X)_1^T$,这被称为基因组关系矩阵(VanRaden 2007)。然后,在该参数化 $(bold(g) = bold(X)_1 bold(beta)_0 且 sigma_g^2 = p sigma_beta^2)$ 下,(6.3)中指定的模型用矩阵记号表示具有以下形式:

#eqn("6.4")[$ bold(Y) = 1_n mu + bold(g) + epsilon $]

均值参数 $(mu)$ 采用平坦先验,$sigma^2 tilde.op chi_(v, S)^(- 2)$,以及诱导先验:$bold(g) = bold(X)_1 bold(beta)_0 | sigma_g^2 tilde.op N_n (bold(0), sigma_g^2 bold(G))$ 和 $sigma_g^2 tilde.op chi_(v_g, S_g)^(- 2)$ $(v_g = v_beta, S_g = p S_beta)$。

与模型(6.3)的处理类似,模型(6.4)中 $bold(g)$ 的完全条件后验分布由下式给出

#eqn(none)[$ f (bold(g) \| -) prop L (mu \, bold(g) \, sigma^2 \; bold(y)) f (bold(g) \| sigma_g^2)\
 prop 1 / (2 pi sigma^2)^(n / 2) exp [- frac(1, 2 sigma^2) lr(bar.v.double bold(y) - 1_n mu - bold(g) bar.v.double)^2] med 1 / (sigma_g^2)^(n / 2) exp ([- frac(1, 2 sigma_g^2) bold(g)^("T") bold(G)^(- 1) bold(g)])\
 prop exp {- 1 / 2 [(bold(g) - tilde(bold(g)))^("T") tilde(bold(G))^(- 1) (bold(g) - tilde(bold(g)))]} \, $]

其中 $tilde(bold(G)) = (sigma_g^(- 2) bold(G)^(- 1) + sigma^(- 2) bold(I)_n)^(- 1)$,且 $tilde(bold(g)) = sigma^(- 2) tilde(bold(G)) (bold(y) - upright(1)_n mu)$,由此 $bold(g) | - tilde.op N_n (tilde(bold(g)), tilde(bold(G)))$。那么,$bold(g) | -$ 的均值/众数为 $tilde(bold(g)) = sigma^(- 2) tilde(bold(G)) (bold(y) - upright(1)_n mu)$,这也正是利用上一章所述经典线性混合模型的机制、对模型(6.4)使用 Henderson(1975)混合模型方程时 $bold(g)$ 的最佳线性无偏预测(BLUP);这里把 $bold(g)$ 的先验分布识别为模型中随机效应的分布,忽略其余参数的先验指定并假设它们已知(Henderson 1975)。出于这个原因,模型(6.4)常被称为 GBLUP。如果 $bold(G)$ 被系谱矩阵 $bold(A)$ 替代,所得模型称为 PBLUP 或 ABLUP。

其余参数的完全条件后验与 BRR 模型类似:$mu | - tilde.op N(tilde(mu), tilde(sigma)_0^2)$,其中 $tilde(sigma)_0^2 = sigma^2 / n$,且 $tilde(mu) = 1 / n upright(1)_n^("T") (bold(y) - bold(g))$;$sigma^2 | - tilde.op chi_(tilde(v), tilde(S))^(- 2)$,其中 $tilde(v) = v + n$ 且 $tilde(S) = S + ||bold(y) - upright(1)_n mu - bold(g)||^2$;以及 $sigma_g^2 | - tilde.op chi_(tilde(v)_g, tilde(S)_g)^(- 2)$,其中 $tilde(v)_g = v_g + n$ 且 $tilde(S)_g = S_g + bold(g)^("T") bold(G)^(- 1) bold(g)$。

注意,当 $p >> n$ 时,GBLUP 模型后验的参数空间维数低于 BRR。

GBLUP 模型(6.4)也可以用 BGLR R 包轻松实现;当未指定超参数 $S$–$v$ 和 $S_g$–$v_g$ 时,默认使用 $v = v_g = 5$,尺度参数的设定与 BRR 类似。

拟合该模型的 BGLR 代码为:

```
 ETA = list( list( model = ‘RHKS’, K = G, df0 = vg, S0 = Sg, R2 = 1-R2)) )
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

GBLUP 可以等价地表达,从而通过令设计矩阵等于基因组关系矩阵 Cholesky 分解的下三角因子(即 $bold(X) = bold(L)$,其中 $bold(G) = bold(L) bold(L)'$)用 BRR 模型拟合。因此,用 BGLR 包,GBlup 模型的 BRR 实现为:

```
 L = t(chol(G))
 ETA = list( list( model = ‘BRR’, X = L, df0 = vβ, S0 = Sβ, R2 = 1-R2) )
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

当手头数据中一个个体有多次重复,或在数据收集中使用了更复杂的设计时,模型(6.4)可以以一种更一般的方式指定以考虑这种结构,如下所示:

#eqn("6.5")[$ bold(Y) = upright(bold(1))_n mu + bold(Z g) + bold(epsilon.alt) $]

其中 $bold(Z)$ 是基因型的关联矩阵。该模型不能在 BGLR 中直接拟合,需要先进行一些预计算以计算模型(6.5)中预测项 $bold(Z) bold(g)$ 的"协方差"矩阵:$bold(K)_L = "Var"(bold(Z) bold(g)) = bold(Z) bold(G) bold(Z)^T$。实现该模型的 BGLR 代码如下:

```
 Z = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
 K_L = Z%*%G%*%t(Z)
 ETA = list( list( model = ‘RHKS’, K = K_L, df0 = vg, S0 = Sg, R2 = 1-R2)) )
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

其中 `dat_F` 是包含所需表型信息的数据集(`GID`:品系或个体;`y`:感兴趣性状的响应变量)。

== 6.4　基因组预测的 BayesA 模型

标准贝叶斯模型(6.1)的另一个变体是 Meuwissen 等(2001)提出的 BayesA 模型,它是对 BRR 模型的轻微修改,采用相同的先验分布,不同之处在于现在对每个协变量(标记)效应假定一个特定的方差 $sigma_(beta_j)^2$,即 $beta_j | sigma_(beta_j)^2 tilde.op N(0, sigma_(beta_j)^2)$,并且这些方差参数被假定为独立随机变量,服从参数为 $v_beta$ 和 $S_beta$ 的尺度逆卡方分布,$sigma_(beta_j)^2 tilde.op chi^(- 2)(v_beta, S_beta)$。这些针对每个标记效应的特定方差提供了协变量异质收缩估计。此外,给 $S_beta$ 指定一个 gamma 分布,$S_beta tilde.op G(r, s)$,其中 $G(r, s)$ 表示 gamma 分布,$r$ 和 $s$ 分别是速率和形状参数。通过为每个 $beta_j$ 提供不同的先验方差,该模型有潜力诱导估计效应的协变量特定收缩(Pérez and de los Campos 2013)。

注意,选择 $r = r^(*) / v_beta$ 并取非常大的 $v_beta$ 值时,$sigma_(beta_j)^2$ 的先验退化为在 $S_beta$ 处的退化分布,从而得到 BRR 模型,但此时以参数为 $r^(*)$ 和 $s$ 的 gamma 分布作为效应共同方差 $sigma_beta^2 = "Var"(beta_j) = S_beta$ 的先验,而不是 $chi^(- 2)(v_beta, S_beta)$。此外,每个 $beta$ 系数 $beta_j$ 的边缘分布,即 $beta_j | S_beta$ 的无条件分布,是尺度 t 学生分布(由 $sqrt(S_beta \/ v_beta)$ 缩放)。与正态分布相比,这些分布具有更重的尾部并在 0 附近放置更多质量,与 BRR 相比,它们分别对具有可观效应的协变量诱导较少的收缩估计,并对较小效应的协变量诱导向零的强收缩估计(de los Campos et al. 2013)。

用于估计该模型参数的 Gibbs 抽样器实现可以按照 BRR 模型的步骤 1–6 进行,其中第二步由接下来的 2.1 和 2.2 步替代,第三步和最后一步由接下来的步骤 3 和 6 替代和修改:

#listblock(
  [2.1], [(2.1) 从每个 $sigma_(beta_j)^2$ 的完全条件分布中模拟,其中 $tilde(v)_(beta_j) = v_beta + 1$,尺度参数 $tilde(S)_(beta_j) = S_beta + beta_j^2$,$bold(sigma)_(-j)^2$ 是向量 $bold(sigma)_beta^2 = (sigma_(beta_1)^2, dots, sigma_(beta_p)^2)$ 去掉第 $j$ 个元素后的向量:
#eqn(none)[$ sigma_(beta_j)^2 divides mu \, bold(beta)_0 \, bold(sigma)_(- j)^2 \, S_beta \, sigma^2 tilde.op chi_(tilde(v)_j \, S^tilde.op_beta_j)^(- 2) \, $]],
  [2.2], [(2.2) 从 $S_beta$ 的完全条件分布中模拟,它对应于速率参数 $tilde(r) = r + 1 / 2 sum_(j = 1)^p 1 / sigma_(beta_j)^2$、形状参数 $tilde(s) = s + frac(p v_beta, 2)$ 的 gamma 分布的核,因此 $S_beta | - tilde.op "Gamma"(tilde(r), tilde(s))$:
#eqn(none)[$ f (S_beta \| -) prop [product_(j = 1)^p f (sigma_(beta_j)^2 \| S_beta med)] f (S_beta)\
 prop product_(j = 1)^p [frac((S_beta / 2)^(v_beta / 2), Gamma (v_beta / 2) (sigma_(beta_j)^2)^(1 + v_beta / 2)) exp (- frac(S_beta, 2 sigma_(beta_j)^2))] S_beta^(s - 1) exp (- r S_beta)\
 prop S_beta^(s + frac(p v_beta, 2) - 1) exp [- (r + 1 / 2 sum_(j = 1)^p 1 / sigma_(beta j)^2) S_beta] $]],
)

#listblock(
  [•], [3. 模拟 $bold(beta)_0$ 的完全条件后验分布,其中 $tilde(bold(Sigma))_0 = (bold(D)_p^(- 1) + sigma^(- 2) bold(X)_1^("T") bold(X)_1)^(- 1)$,$tilde(bold(beta))_0 = sigma^(- 2) tilde(bold(Sigma))_0 bold(X)_1^("T") (bold(y) - upright(1)_n mu)$,$bold(D)_p = "Diag"(sigma_(beta_1)^2, dots, sigma_(beta_p)^2)$:
#eqn(none)[$ bold(beta)_0 divides mu \, bold(sigma)_beta^2 \, sigma^2 tilde.op N_p (bold(beta)^tilde.op_0 \, bold(Sigma)^tilde.op_0) \, $]],
  [•], [6. 根据希望模拟的参数向量 $(bold(beta)^("T"), bold(sigma)_beta^2, sigma^2, S_beta)$ 的取值数量,重复步骤 2–5(BRR 方法中给出)。],
)

在 BGLR 包中实现该模型时,默认使用 $v = v_beta = 5$ 和 $S = "Var"(Y) times (1 - R^2) times (v + 2)$,这使得 $sigma^2$ 先验 $(chi^(−2)(v, S))$ 的众数匹配总方差的一定比例 $(1 - R^2)$。如果 $S_beta$ 先验的超参数 $s$ 和 $r$ 未指定,默认情况下 BGLR 取 $s = 1.1$,以获得相对非信息的先验 $(S_beta tilde.op G(s, r))$,其变异系数 $(1 \/ sqrt(s))$ 约为 95%。然后,速率参数赋值为 $r = (s - 1) / S_beta$,其中 $S_beta = "Var"(y) times R^2 times (v_beta + 2) \/ S_x^2$,$S_x^2$ 是 $bold(X)$ 各列方差之和,$R^2$ 是先验要求归因于 $bold(X)$ 中协变量的总变异百分比。实现该模型的 BGLR 代码为

```
 ETA = list( list( model = ‘BayesA’, X=X1, df0 = vβ, rate0 = r, shape0 = s, R2 = 1-R2))
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

== 6.5　基因组预测的 BayesB 与 BayesC 模型

模型(6.1)的其他变体是 BayesC 和 BayesB 模型,它们又分别可以通过增加一个表示具有非零效应的协变量先验比例的参数 $pi$ 而被视为 BRR 和 BayesA 模型的直接扩展(Pérez and de los Campos 2014)。

BayesC 与 BRR 相同,但它不是先验假设 $bold(beta)$ 系数是均值为 0、方差为 $sigma_beta^2$ 的独立正态随机变量,而是假设以概率 $pi$ 每个 $beta_j$ 来自 $N(0, sigma_beta^2)$,以概率 $1 - pi$ 来自零处的退化分布(DG),即 $beta_1, dots, beta_p | sigma_beta^2, pi tilde.op^(i i d) pi_p N(0, sigma_beta^2) + (1 - pi_p) "DG"(0)$(均值为 0、方差为 $sigma_beta^2$ 的正态分布与零处退化分布的混合)。此外,对于参数 $pi_p$,指定 beta 分布作为先验,即 $pi_p tilde.op "Beta"(pi_(p 0), phi_0)$,其中 $pi_(p 0) = E(pi_p)$ 表示均值,$phi_0^(- 1)$ 是"离散"参数($"var"(pi_p) = frac(pi_(p 0)(1 - pi_(p 0)), phi_0 + 1)$)。若 $phi_0 = 2$ 且 $pi_(p 0) = 0.5$,则 $pi_p$ 的先验是 $(0, 1)$ 上的均匀分布。对于大的 $phi_0$ 值,$pi_p$ 的分布高度集中在 $pi_(p 0)$ 附近,因此当 $pi_(p 0) = 1$ 且 $phi_0$ 取大值时,BayesC 退化为 BRR。

对于该模型,$mu$ 和 $sigma_beta^2$ 的完全条件分布与前面描述的模型相同,即 $mu | - tilde.op N(tilde(mu), tilde(sigma)_mu^2)$ 和 $sigma^2 | - tilde.op chi_(tilde(v), tilde(S))^(- 2)$。然而,其余参数的完全条件分布没有已知的形式,也不容易从中模拟。一种解决方案是引入一个潜变量来表示每个 $beta_j$ 的先验分布,并在这种增广方案中计算所有条件分布,包括潜变量对应的分布。为此,注意该先验可以通过假设在给定二元潜变量 $Z_j$ 的条件下指定:

#eqn(none)[$ beta_j divides sigma_beta^2 \, Z_j = z tilde.op {N (0 \, sigma_beta^2) \, thin "if" med z = 1\
 "DG" \( 0 \) \, thin "if" med z = 0 \, $]

其中 $Z_j$ 是参数为 $pi_p$ 的 Bernoulli 随机变量 $(Z_j tilde.op "Ber"(pi_p))$。有了这个引入的潜变量,所有完全条件分布都可以推导出来,如下所述。

如果 $z_j$ 的当前值为 1,则 $beta_j$ 的完全条件后验为

#eqn(none)[$ f (beta_j \| -) prop L (mu \, bold(beta)_0 \, sigma^2 \; bold(y)) f (beta_j \| sigma_beta^2 \, z_j)\
 prop exp (- frac(1, 2 sigma^2) lr(bar.v.double bold(y) - 1_n mu - bold(X)_1 bold(beta)_0 bar.v.double)) 1 / sqrt(2 pi sigma_beta^2) exp (- frac(beta_j^2, 2 sigma_beta^2))\
 prop exp (- frac(1, 2 sigma^2) sum_(i = 1)^n (y_(i j) - x_(i j) beta_j)^2 - frac(1, 2 sigma_beta^2) beta_j^2)\
 prop exp {- 1 / 2 [(sigma_beta^(- 2) + sigma^(- 2) sum_(i = 1)^n x_(i j)^2) beta_j^2 - 2 sigma^(- 2) sum_(i = 1)^n x_(i j) y_(i j) beta_j + 1 / sigma^2 sum_(i = 1)^n y_(i j)^2]}\
 prop exp [- frac((beta_j - tilde(beta)_j)^2, 2 tilde(sigma)_j^2)] \, $]

其中 $y_(i j) = y_i - sum_(k = 1, k eq.not j)^p x_(i k) beta_k$,$tilde(sigma)_j^2 = (sigma_beta^(- 2) + sigma^(- 2) sum_(i = 1)^n x_(i j)^2)^(- 1)$,且 $tilde(beta)_j = sigma^(- 2) tilde(sigma)_j^2 sum_(i = 1)^n x_(i j) y_(i j)$。也就是说,当 $z_j$ 的当前值为 1 时,$beta_j | - tilde.op N(tilde(beta)_j, tilde(sigma)_j^2)$。然而,如果 $z_j = 0$,则 $beta_j$ 的完全条件后验是在 0 处的退化随机变量,即 $beta_j | - tilde.op "DG"(0)$。

$Z_j$ 的完全条件分布为

#eqn(none)[$ f (z_j \| -) prop f (beta_j \| sigma_beta^2 \, z_j) f (z_j)\
 prop f (beta_j \| sigma_beta^2 \, z_j) pi_p^(z_j) (1 - pi_j)^(1 - z_j) $]

由此,在给定其余参数的条件下,$Z_j$ 是参数为 $tilde(pi)_(p j) = frac(pi_p \/ sqrt(2 pi sigma_beta^2) exp(- frac(beta_j^2, 2 sigma_beta^2)), pi_p \/ sqrt(2 pi sigma_beta^2) exp(- frac(beta_j^2, 2 sigma_beta^2)) + (1 - pi_p) delta_0 (beta_j))$ 的 Bernoulli 随机变量。但要注意,如果 $beta_j != 0$,则 $tilde(pi)_(p j) = 1$,于是 $Z_j = 1$ 的概率为 1;当从 $beta_j$ 的完全条件后验中模拟时,我们将总是得到非零值,而且这种循环行为将永久保持。另一方面,注意如果 $beta_j = 0$,则 $tilde(pi)_(p j) = frac(pi_p \/ sqrt(2 pi sigma_beta^2), pi_p \/ sqrt(2 pi sigma_beta^2) + (1 - pi_p))$ 不为 0,那么 $beta_j$ 的下一个模拟值将非零;在这种情形下,在"Gibbs"的后续步骤中,$Z_j$ 将始终为 1,因此链具有吸收态,无法探索整个抽样空间。该问题的一种解决方案是尝试从 $beta_j$ 和 $Z_j$ 的联合条件分布,即 $beta_j, Z_j | -$ 中模拟。这个完全联合条件分布可以计算为

#eqn(none)[$ f (beta_j \, z_j \| -) prop f_(*) (z_j) f (beta_j \| z_j \, -) prop f_(*) (z_j) L (mu \, bold(beta)_0 \, sigma^2 \; bold(y)) f (beta_j \| sigma_beta^2 \, z_j) \, $]

其中 $f_(*)(z_j)$ 是 $Z_j$ 在给定除 $beta_j$ 以外所有参数条件下的边缘条件分布 $(Z_j | -j tilde.op f_(*)(dot))$。具体地,它通过对 $beta_j$ 积分 $f(beta_j, z_j | -)$ 给出

#eqn(none)[$ f_(*) (z_j) prop integral^oo_(- oo) f (beta_j \, z_j \| -) d beta_j prop integral^oo_(- oo) L (mu \, bold(beta)_0 \, sigma^2 \; bold(y)) f (beta_j \| sigma_beta^2 \, z_j) f (z_j \| pi_p) d beta_j\
 prop {integral^oo_(- oo) exp [- frac(1, 2 sigma^2) sum_(i = 1)^n (y_(i j) - x_(i j) beta_j)^2] 1 / sqrt(2 pi sigma_beta^2) exp (- frac(beta_j^2, 2 sigma_beta^2)) pi_p d beta_j\
 integral^oo_(- oo) exp [- frac(1, 2 sigma^2) sum_(i = 1)^n (y_(i j) - x_(i j) beta_j)^2] delta_0 (beta_j) (1 - pi_p) d beta_j\
 prop {pi_p sqrt(tilde(sigma)_j^2 / sigma_beta^2)\
 1 - pi_p . $]

由此,$Z_j | -$ 是参数为 $tilde(pi)_p = (pi_p sqrt(tilde(sigma)_j^2 \/ sigma_beta^2)) \/ (pi_p sqrt(tilde(sigma)_j^2 \/ sigma_beta^2) + 1 - pi_p)$ 的 Bernoulli 随机分布。有了这一点以及上面推导的 $beta_j$ 完全条件分布,从 $beta_j, Z_j | -$ 中模拟取值的一个简单方法是:首先从 $Z_j | -j tilde.op "Ber"(tilde(pi)_p)$ 模拟一个 $z_j$ 值,然后,如果 $z_j = 1$,从 $beta_j | - tilde.op N(tilde(beta)_j, tilde(sigma)_j^2)$ 模拟 $beta_j$ 的值,否则取 $beta_j = 0$。

现在,注意 $sigma_beta^2$ 的完全条件分布为

#eqn(none)[$ f (sigma_beta^2 \| -) prop {product_j^p [f (beta_j \| sigma_beta^2 \, z_j)]^(z_j)} f (sigma_beta^2)\
 prop 1 / (sigma_beta^2)^(p overline(z)_p) exp (- frac(1, 2 sigma_beta^2) sum_(j = 1)^p z_j beta_j^2 thin) frac((S_beta / 2)^(v_beta / 2), Gamma (v_beta / 2) (sigma_beta^2)^(1 + v_beta / 2)) exp (- frac(S_beta, 2 sigma_beta^2))\
 prop 1 / (sigma_beta^2)^(p overline(z)_p) exp (- frac(1, 2 sigma_beta^2) sum_(j = 1)^p z_j beta_j^2 thin) frac((S_beta / 2)^(v_beta / 2), Gamma (v_beta / 2) (sigma_beta^2)^(1 + v_beta / 2)) exp (- frac(S_beta, 2 sigma_beta^2))\
 prop 1 / (sigma_beta^2)^(1 + tilde(v)_beta / 2) exp (- frac(tilde(S)_beta, 2 sigma_beta^2)) \, $]

其中 $overline(z)_p = 1 \/ p sum_(j = 1)^p z_j$,$tilde(S)_beta = S_beta + sum_(j = 1)^p z_j beta_j^2$,且 $tilde(v)_beta = v_beta + p overline(z)_p$。也就是说,$sigma_beta^2 | mu, bold(beta)_0, sigma^2, upright(bold(z)) tilde.op chi_(tilde(v), tilde(S)_beta)^(- 2)$。$mu$ 和 $sigma^2$ 的完全条件分布与 BRR 相同,即 $mu | - tilde.op N(tilde(mu), tilde(sigma)_mu^2)$ 和 $sigma^2 | - tilde.op chi_(tilde(v), tilde(S))^(- 2)$,其中 $tilde(sigma)_mu^2 = sigma^2 / n$,$tilde(mu) = upright(1)_n^("T") (bold(y) - bold(X)_1 bold(beta)_0)$,$tilde(v) = v + n$,且 $tilde(S) = S + ||bold(y) - upright(1)_n mu - bold(X)_1 bold(beta)_0||^2$。

$pi_p$ 的完全条件分布为

#eqn(none)[$ f (pi_p \| -) prop [product_(j = 1)^p f (z_j \| pi_p)] med f (pi_p)\
 prop pi_p^(p overline(z)_p) (1 - pi_p)^(p (1 - overline(z)_p)) pi_p^(phi.alt_0 pi_(p 0) + 1 - 1) (1 - pi_p)^(phi.alt_0 (1 - pi_(p 0)) - 1)\
 prop pi_p^(phi.alt_0 pi_(p 0) + p overline(z)_p - 1) (1 - pi_p)^(phi.alt_0 (1 - pi_(p 0)) + p (1 - overline(z)_p) - 1) $]

这意味着 $pi_p | - tilde.op "Beta"(tilde(pi)_(p 0), tilde(phi)_0)$,其中 $tilde(phi)_0 = phi_0 + p$ 且 $tilde(pi)_(p 0) = frac(phi_0 pi_(p 0) + p overline(z)_p, phi_0 + p)$。

BayesB 模型是 BayesA 的一个变体,它假设参数的先验模型几乎相同,不同之处在于它不是假设 $bold(beta)$ 系数为具有共同均值 0 和共同方差 $sigma_beta^2$ 的独立正态随机变量,而是采用混合分布,即 $beta_j | sigma_(beta_j)^2, pi tilde.op^(i i d) pi N(0, sigma_(beta_j)^2) + (1 - pi) "DG"(0)$,其中 $pi tilde.op "Beta"(pi_0, p_0)$。该模型有潜力执行变量选择并产生协变量特定的收缩估计(Pérez et al. 2010)。

该模型也可以视为 BayesC 模型的扩展,其以 gamma 分布作为 $bold(beta)$ 系数方差先验分布的尺度参数的先验,即 $S_beta tilde.op G(s, r)$。有趣的是,如果 $pi = 1$,该模型退化为 BayesA,这可以通过取 $pi_0 = 1$ 并令 $phi_0 -> infinity$ 得到。此外,通过设置 $s \/ r = S_beta^0$ 并为 $r$ 选择非常大的值,它退化为 BayesC。

为了探索该模型的后验分布,可以使用为 BayesC 给出的相同 Gibbs 抽样器,但在过程中加入 $S_beta$ 的完全条件后验分布:$S_beta | - tilde.op "Gamma"(tilde(r), tilde(s))$,其中 $tilde(r) = r + frac(1, 2 sigma_beta^2)$ 且形状参数 $tilde(s) = s + v_beta / 2$。

在 BGLR R 包中实现这两个模型时,默认给 $pi_p$ 先验模型 $"Beta"(pi_(p 0), phi_0)$ 的超参数赋 $pi_(p 0) = 0.5$ 和 $phi_0 = 10$,这产生一个弱信息先验。对于 BayesC 模型的其余超参数,默认情况下 BGLR 赋予与 BRR 模型类似的值,但需考虑一些修改,因为先验现在只有比例为 $pi_0$ 的协变量($bold(X)$ 的列)具有非零效应:

#eqn(none)[$ v = v_beta = 5 \,\
 S = "Var" \( Y \) times (1 - R^2) times (v + 2) \,\
 S_beta = "Var" \( y \) times R^2 times frac((v_beta + 2), S_x^2 pi_0) . $]

而对于 BayesB 的其余超参数,默认情况下 BGLR 也赋予与 BayesA 类似的值:$v = v_beta = 5$,$S = "Var"(Y) times (1 - R^2) times (v + 2)$,$r = (s - 1) / S_beta$,其中 $S_beta = "Var"(y) times R^2 times frac((v_beta + 2), S_x^2 pi_0)$,$S_x^2$ 是 $bold(X)$ 各列方差之和。

分别实现这些模型的 BGLR 代码为:

```
ETA = list( list( model = ‘BayesC’, X=X1 ) )
A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, df0 = v, S0 = S, probIn = πp0, counts = ϕ0, R2 = R2)
```

以及

```
ETA = list( list( model = ‘BayesB’, X=X1 ) )
A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, df0 = v, rate0 = r, shape0 = s, probIn = πp0, counts = ϕ0, R2 = R2)
```

== 6.6　基因组预测的贝叶斯 Lasso 模型

模型(6.1)的另一个变体是贝叶斯 Lasso 线性回归模型(BL)。该模型假设 $bold(beta)$ 系数服从独立的 Laplace 或双指数分布,位置和尺度参数分别为 0 和 $sqrt(sigma^2) / lambda$,即 $beta_1, dots, beta_p | sigma^2, lambda tilde.op^(i i d) L(0, sqrt(sigma^2) / lambda)$。此外,$mu$ 和 $sigma^2$ 的先验与前面描述的模型相同,而对于 $lambda^2$,常采用参数为 $s_lambda$ 和 $r_lambda$ 的 gamma 分布。

由于与正态分布相比,Laplace 分布尾部更肥且在 0 附近密度更高,该先验对效应相对较小的协变量诱导更强的收缩估计,对效应较大的协变量产生较小的收缩估计(Pérez et al. 2010)。

该模型中 $bold(beta)$ 系数先验的一种更方便的指定通过 Park 和 Casella(2008)提出的表示获得,它是正态分布的连续尺度混合:$beta_j | tau_j tilde.op N(0, tau_j sigma^2)$,且 $tau_j tilde.op "Exp"(2 / lambda^2)$,$j = 1, dots, p$,其中 $"Exp"(theta)$ 表示尺度参数为 $theta$ 的指数分布。因此,与 BRR 模型使用的先验不同,该先验分布在零处放置更高的质量并具有更重的尾部,从而对效应相对较小的协变量诱导更强的收缩估计,对效应可观的标记产生较少的收缩估计(Pérez et al. 2010)。

注意,BayesB 和 BayesC 中 $bold(beta)$ 系数的先验分布及其先验方差可以等价地表示为参数为 $v_beta$ 和 $S_beta$ 的尺度逆卡方分布与零处退化分布的混合,即 $beta_j tilde.op N(0, sigma_beta^2)$ 且 $sigma_beta^2 tilde.op pi_p chi^(- 2)(v_beta, S_beta) + (1 - pi_p) "DG"(0)$。因此,基于这一结果以及前面描述模型之间的联系,所有这些模型之间的主要区别在于预测变量先验方差的建模方式。

=== 示例 1

为了说明如何使用前面描述的模型,这里我们考虑基于标记信息预测籽粒产量(吨/公顷)。所用数据集由四个环境中的 30 个品系组成,有一到两次重复,基因型信息包含每个品系的 500 个标记。在环境 1、2、3 和 4 中,具有一次(两次)重复的品系数分别为 6 (24)、2 (28)、0 (30) 和 3 (27),共计 229 个观测。所有这些模型的性能预测采用交叉验证策略中的 10 次随机划分进行评估,其中完整数据集的 80% 用于拟合模型,其余用于以预测均方误差(MSE)衡量模型。

所有模型的结果(见表 6.1)通过将相应 Gibbs 抽样器迭代 10,000 次并丢弃其中前 1000 次获得,使用 BGLR 中实现的默认超参数值。这表明所有模型的行为相似,除了 BayesC 的 MSE 略大于其余模型。

#tabx("6.1", [五种贝叶斯线性模型在 10 次随机划分(80% 用于训练,其余用于测试)下的预测均方误差(MSE)], {
table(columns: (1.16fr, 1.79fr, 1.79fr, 1.68fr, 1.79fr, 1.79fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BRR]],
    table.cell(align: center + horizon)[#text(weight: "bold")[GBLUP]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BayesA]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BayesB]],
    table.cell(align: center + horizon)[#text(weight: "bold")[BayesC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.5395],
  table.cell(align: center + horizon)[0.5391],
  table.cell(align: center + horizon)[0.5399],
  table.cell(align: center + horizon)[0.5415],
  table.cell(align: center + horizon)[0.5470],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.3351],
  table.cell(align: center + horizon)[0.3345],
  table.cell(align: center + horizon)[0.3345],
  table.cell(align: center + horizon)[0.3411],
  table.cell(align: center + horizon)[0.3511],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.4044],
  table.cell(align: center + horizon)[0.4065],
  table.cell(align: center + horizon)[0.4056],
  table.cell(align: center + horizon)[0.4050],
  table.cell(align: center + horizon)[0.4106],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.3540],
  table.cell(align: center + horizon)[0.3583],
  table.cell(align: center + horizon)[0.3571],
  table.cell(align: center + horizon)[0.3561],
  table.cell(align: center + horizon)[0.3559],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.3564],
  table.cell(align: center + horizon)[0.3555],
  table.cell(align: center + horizon)[0.3556],
  table.cell(align: center + horizon)[0.3549],
  table.cell(align: center + horizon)[0.3604],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.7781],
  table.cell(align: center + horizon)[0.7772],
  table.cell(align: center + horizon)[0.7702],
  table.cell(align: center + horizon)[0.7777],
  table.cell(align: center + horizon)[0.7776],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.7430],
  table.cell(align: center + horizon)[0.7357],
  table.cell(align: center + horizon)[0.7380],
  table.cell(align: center + horizon)[0.7384],
  table.cell(align: center + horizon)[0.7431],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.3662],
  table.cell(align: center + horizon)[0.3717],
  table.cell(align: center + horizon)[0.3695],
  table.cell(align: center + horizon)[0.3669],
  table.cell(align: center + horizon)[0.3661],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.3065],
  table.cell(align: center + horizon)[0.3026],
  table.cell(align: center + horizon)[0.3056],
  table.cell(align: center + horizon)[0.3021],
  table.cell(align: center + horizon)[0.3030],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.5842],
  table.cell(align: center + horizon)[0.5822],
  table.cell(align: center + horizon)[0.5846],
  table.cell(align: center + horizon)[0.5860],
  table.cell(align: center + horizon)[0.6079],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: center + horizon)[0.4767 (0.1742)],
  table.cell(align: center + horizon)[0.4763 (0.1724)],
  table.cell(align: center + horizon)[0.476 (0.1716)],
  table.cell(align: center + horizon)[0.4769 (0.1734)],
  table.cell(align: center + horizon)[0.4822 (0.1744)],
)
}, size: 7.8pt, long: false)

获得表 6.1 结果的 R 代码见附录 3。

使用其他超参数值会发生什么?尽管这里使用的值(由 Pérez et al. 2010 提出)并不总是产生最佳预测性能(Lehermeier et al. 2013),而且在这些模型中提出超参数值还有其他方式(Habier et al. 2010, 2011),但需要指出的是,BGLR 中使用的默认值效果相当好,而且不容易找到在所有应用中效果更好的其他组合;当你想使用其他超参数组合时需要非常小心,因为你可能显著影响使用默认超参数的模型的预测性能。

实际上,通过模拟和实验数据,Lehermeier 等(2013)观察到 BayesA、BayesB 和固定 $lambda$ 的 Bayes Lasso 中先验分布超参数对预测性能的强烈影响。具体而言,在前两个模型中,他们观察到 $beta_j$ 方差先验分布的尺度参数 $S_beta$ 对预测能力有强烈影响,因为当该值选择过大时数据发生过度拟合,而当该参数值过小时出现欠拟合。注意,近似地从这两个模型(BayesA 和 BayesB)中 $"Var"(beta_j) = E(sigma_(beta_j)^2) = S_beta \/ (v_beta - 1)$ 可以看出这是预期的,它几乎是任何类型 Ridge 回归模型中正则化参数的倒数。

== 6.7　贝叶斯基因组回归模型中的扩展预测项

前面描述的模型(6.1)的所有贝叶斯表述都可以在预测项方面进行扩展,以便容易地考虑其他因素的效应。例如,环境效应和环境—标记互作可以添加为

#eqn("6.6")[$ bold(y) = upright(bold(1))_n mu + bold(X)_E bold(beta)_E + bold(X) bold(beta) + bold(X)_(E M) bold(beta)_(E M) + bold(epsilon.alt) \, $]

其中 $bold(X)_E$ 和 $bold(X)_(E M)$ 分别是环境和环境—标记互作的设计矩阵,而 $bold(beta)_E$ 和 $bold(beta)_(E M)$ 分别是环境效应和互作效应的向量,其先验分布可以像对 $bold(beta)$ 所做的那样指定。实际上,使用 BGLR 函数所有这些事情都是可能的,而且前面描述的所有选项也可以用于添加到模型中的其余效应:`FIXED`、`BRR`、`BayesA`、`BayesB`、`BayesC` 和 `BL`。

在考虑基因型和环境—基因型互作效应的 RKHS 模型下,修改后的模型(6.6)在预测项中表示为

#eqn("6.7")[$ bold(Y) = upright(bold(1))_n mu + bold(X)_E bold(beta)_E + bold(Z)_L bold(g) + bold(Z)_(E L) bold(g E) + bold(epsilon.alt) \, $]

其中 $bold(Z)_L$ 和 $bold(Z)_(L E)$ 分别是基因组效应和环境—基因型互作效应的关联矩阵。与模型(6.5)类似,该模型不能在 BGLR 中直接拟合,需要先进行一些预计算以计算预测项 $bold(Z)_L bold(g)$ 和 $bold(Z)_(L E) bold(g E)$ 的"协方差"矩阵,它们分别为 $bold(K)_L = sigma_g^(- 2) "Var"(bold(Z)_L bold(g)) = bold(Z)_L bold(G) bold(Z)_L^T$ 和 $bold(K)_(L E) = sigma_(g E)^(- 2) "Var"(bold(Z)_(L E) bold(g E)) = bold(Z)_(L E) (bold(I)_I times.o bold(G)) bold(Z)_(L E)^T$,其中 $I$ 是环境数。实现该模型的 BGLR 代码如下:

```
 I = length(unique(dat_F$Env))
 XE = model.matrix(~0+Env,data=dat_F)[,-1]
 Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
 K_L = Z_L %*%G%*%t(Z_L)
 Z_LE = model.matrix(~0+GID:Env,data=dat_F,
 xlev = list(GID=unique(dat_F$GID),Env = unique(dat_F$Env)))
 K_LE = Z_LE%*%kronecker(diag(I),G)%*%t(Z_LE)
  ETA = list( list(model='FIXED',X=XE),
  list( model = ‘RHKS’, K = K_L, df0 = vg, S0 = Sg, R2 = 1-R2)),
  list(model='RKHS',K=K_LE )
 A = BGLR(y,ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

其中 `dat_F` 是包含所需表型信息的数据集(`GID`:品系或个体;`Env`:环境;`y`:所研究性状的响应变量)。

=== 示例 2(包括仅含环境效应的模型以及含环境 + 品系×环境效应)

为了说明如何拟合前面描述的扩展基因组回归模型,这里我们考虑基于标记信息及其导出的基因组关系预测籽粒产量(吨/公顷)。所用数据集由四个环境中的 30 个品系组成,基因型信息为每个品系的 500 个标记。18 个模型的性能预测采用五折交叉验证进行评估,其中完整数据集的 80% 用于拟合模型,其余用于以预测均方误差(MSE)衡量模型。这些模型通过考虑不同预测项(标记、环境或/和环境—标记互作)以及为所包含的每个预测项参数采用不同先验模型而获得。

模型 M1 在预测项中只考虑标记效应,通过为 $bold(beta)$(或 $bold(g)$)的先验模型采用六种选项(BRR、RKHS、BayesA、BayesB、BayesC 或 BL)之一,得到六个子模型。模型 M2 是模型 M1 加上环境效应(采用 FIXED 先验模型),适用于标记预测项的所有先验子模型。模型 M3 是模型 M2 加上环境—标记互作,其先验模型与标记预测项所选模型属于同一族(表 6.2 给出了我们所比较的所有模型)。

#tabx("6.2", [拟合的模型:$M_(m d)$,$m = 1, 2, 3$,$d = 1, dots, 6$], {
table(columns: (0.74fr, 1.16fr, 1.79fr, 2.20fr, 2.20fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(rowspan: 2, align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(rowspan: 2, align: left + horizon)[#text(weight: "bold")[子模型]],
    table.cell(colspan: 3, align: center + horizon)[#text(weight: "bold")[预测项]],
    table.cell(align: left + horizon)[#text(weight: "bold")[标记或 G:$bold(X) bold(beta)$]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境:$bold(X)_E bold(beta)_E$]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境—标记互作:$bold(X)_(E M) bold(beta)_(E M)$]]
  ),
  table.cell(rowspan: 6, align: left + horizon)[M1],
  table.cell(align: left + horizon)[M11],
  table.cell(align: left + horizon)[BRR],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M12],
  table.cell(align: left + horizon)[RKHS],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M12],
  table.cell(align: left + horizon)[BayesA],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M14],
  table.cell(align: left + horizon)[BayesB],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M15],
  table.cell(align: left + horizon)[BayesC],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M16],
  table.cell(align: left + horizon)[BL],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(rowspan: 6, align: left + horizon)[M2],
  table.cell(align: left + horizon)[M21],
  table.cell(align: left + horizon)[BRR],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M22],
  table.cell(align: left + horizon)[RKHS],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M23],
  table.cell(align: left + horizon)[BayesA],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M24],
  table.cell(align: left + horizon)[BayesB],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M25],
  table.cell(align: left + horizon)[BayesC],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[M26],
  table.cell(align: left + horizon)[BL],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[],
  table.cell(rowspan: 6, align: left + horizon)[M3],
  table.cell(align: left + horizon)[M31],
  table.cell(align: left + horizon)[BRR],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[BRR],
  table.cell(align: left + horizon)[M32],
  table.cell(align: left + horizon)[RKHS],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[RKHS],
  table.cell(align: left + horizon)[M33],
  table.cell(align: left + horizon)[BayesA],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[BayesA],
  table.cell(align: left + horizon)[M34],
  table.cell(align: left + horizon)[BayesB],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[BayesB],
  table.cell(align: left + horizon)[M35],
  table.cell(align: left + horizon)[BayesC],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[BayesC],
  table.cell(align: left + horizon)[M36],
  table.cell(align: left + horizon)[BL],
  table.cell(align: left + horizon)[FIXED],
  table.cell(align: left + horizon)[BL],
)
}, size: 8.3pt, long: false)

表 6.2 中模型的性能预测见表 6.3。第一列表示同时用于标记效应和环境:标记互作项(当后者包含在模型中时)的先验模型类型。在前五个先验模型中,模型 M2 的 MSE 性能更好;而当使用 BL 先验模型时,模型 M3(含互作项的模型)更好。差异较大的是 M1 与 M2 之间,其中第一个模型跨所有先验的平均 MSE 比 M2 模型的相应平均大约 21%。Pearson 相关也观察到类似行为,该标准跨所有先验的平均值在模型 M2 中比 M1 大约 32%。因此,包含环境效应很重要,但环境:标记互作不重要。

#tabx("6.3", [表 6.2 中模型的性能预测:预测均方误差(MSE)和平均 Pearson 相关(PC),均给出五次划分上的标准差], {
table(columns: (0.84fr, 1.58fr, 1.58fr, 1.58fr, 1.58fr, 1.63fr, 1.63fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 3 { luma(238) } else { none },
  table.header(
    table.cell(rowspan: 3, align: left + horizon)[#text(weight: "bold")[先验]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[标记]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[Env + Markers]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[环境 + 标记]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M1]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M2]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC(标准差)]]
  ),
  table.cell(align: left + horizon)[BRR],
  table.cell(align: center + horizon)[0.5384 (0.08)],
  table.cell(align: center + horizon)[0.4678 (0.11)],
  table.cell(align: center + horizon)[0.4446 (0.11)],
  table.cell(align: center + horizon)[0.6112 (0.1)],
  table.cell(align: center + horizon)[0.4782 (0.12)],
  table.cell(align: center + horizon)[0.579 (0.11)],
  table.cell(align: left + horizon)[RKHS],
  table.cell(align: center + horizon)[0.5509 (0.09)],
  table.cell(align: center + horizon)[0.4505 (0.13)],
  table.cell(align: center + horizon)[0.4542 (0.12)],
  table.cell(align: center + horizon)[0.6012 (0.1)],
  table.cell(align: center + horizon)[0.51 (0.13)],
  table.cell(align: center + horizon)[0.5271 (0.12)],
  table.cell(align: left + horizon)[BayesA],
  table.cell(align: center + horizon)[0.5441 (0.08)],
  table.cell(align: center + horizon)[0.4622 (0.12)],
  table.cell(align: center + horizon)[0.4452 (0.11)],
  table.cell(align: center + horizon)[0.616 (0.1)],
  table.cell(align: center + horizon)[0.4806 (0.15)],
  table.cell(align: center + horizon)[0.5964 (0.11)],
  table.cell(align: left + horizon)[BayesB],
  table.cell(align: center + horizon)[0.5462 (0.08)],
  table.cell(align: center + horizon)[0.4595 (0.12)],
  table.cell(align: center + horizon)[0.4455 (0.11)],
  table.cell(align: center + horizon)[0.6141 (0.1)],
  table.cell(align: center + horizon)[0.4669 (0.13)],
  table.cell(align: center + horizon)[0.5981 (0.11)],
  table.cell(align: left + horizon)[BayesC],
  table.cell(align: center + horizon)[0.5449 (0.08)],
  table.cell(align: center + horizon)[0.4615 (0.12)],
  table.cell(align: center + horizon)[0.4416 (0.11)],
  table.cell(align: center + horizon)[0.614 (0.1)],
  table.cell(align: center + horizon)[0.474 (0.12)],
  table.cell(align: center + horizon)[0.5864 (0.11)],
  table.cell(align: left + horizon)[BL],
  table.cell(align: center + horizon)[0.5621 (0.1)],
  table.cell(align: center + horizon)[0.4529 (0.12)],
  table.cell(align: center + horizon)[0.4719 (0.14)],
  table.cell(align: center + horizon)[0.5871 (0.09)],
  table.cell(align: center + horizon)[0.4537 (0.12)],
  table.cell(align: center + horizon)[0.606 (0.1)],
)
}, size: 7.8pt, long: false)

在 MSE 方面的最佳预测性能由子模型 M25(带 BayesC 先验的 M2)获得,其次是 M21(带 BRR 先验的 M2)。然而,它们之间以及同样源自 M2 的子模型 M22、M23 和 M24 之间的差异很小,比与 M26 的差异略大;如前所述,在假设 BL 先验的模型中,M26 的表现比 M36(M3 加上标记效应和环境—标记互作的 BL 先验)差。

== 6.8　贝叶斯基因组多性状线性回归模型

当基于多个性状选择更好的个体,并分别对每个性状拟合这些单变量模型时,针对连续结局描述的单变量模型没有利用性状之间可能的相关性。相对而言,联合对多性状建模的一些优点是,通过这种方式可以恰当地考虑性状之间的相关性,并有助于提高统计功效和参数估计的精度,这在基因组选择中非常重要,因为它们有助于提高预测精度并减少性状选择偏差(Schaeffer 1984; Pollak et al. 1984; Montesinos-López et al. 2018)。

一个例子是作物育种者收集多个性状的表型数据,例如籽粒产量及其组成(籽粒类型、粒重、生物量等)、对生物和非生物胁迫的耐受性以及品质(口感、形状、颜色、养分和/或含量)(Montesinos-López et al. 2016)。在这种以及许多其他情况下,有时兴趣是用容易测量的性状预测难以或昂贵测量的性状,或者目标是同时改进所有这些相关性状(Henderson and Quaas 1976; Calus and Veerkamp 2011; Jiang et al. 2015)。在这些方面,有证据表明多性状建模是有用的。例如,Jia 和 Jannink(2012)表明,与单性状建模相比,当性状之间的相关程度至少为中等时,使用多性状模型可以提高低遗传力性状的预测精度。他们还发现,当并非所有个体和性状都有表型可用时,多性状模型具有更好的预测精度。当感兴趣的性状在测试集个体中未测量,但这些性状和其他性状在训练集个体中被观测到时,联合建模也被发现有助于提高预测精度(Pszczola et al. 2013)。

=== 6.8.1　基因组多性状线性模型

基因组多性状线性模型为每个性状采用单变量基因组线性模型结构,但同一行个体中不同性状的残差和基因型效应相关。假设对于个体 $j$,测量了 $n_T$ 个性状 $(Y_(j t), t = 1, dots, n_T)$,该模型假设

#eqn(none)[$ mat(delim: "[", Y_(j 1);  Y_(j 2);  dots.v;  Y_(j n_T)) = mat(delim: "[", mu_1;  mu_2;  dots.v;  mu_(n_T)) + mat(delim: "[", bold(x)_j^("T") bold(beta)_1;  bold(x)_j^("T") bold(beta)_2;  dots.v;  bold(x)_j^("T") bold(beta)_(n_T)) + mat(delim: "[", g_(j 1);  g_(j 2);  dots.v;  g_(j n_T)) + mat(delim: "[", epsilon.alt_(j 1);  epsilon.alt_(j 2);  dots.v;  epsilon.alt_(j n_T)) \, $]

其中 $mu_t (t = 1, dots, n_T)$ 是特定性状截距,$bold(x)_j$ 是对所有性状都相同的协变量向量,$g_(j t) (t = 1, dots, n_T)$ 是特定性状的基因型效应,$epsilon_(j t) (t = 1, dots, n_T)$ 是对应于每个性状的随机误差项。用矩阵记号表示,它可以表达为

#eqn("6.8")[$ bold(Y)_j = bold(mu) + bold(B)^("T") med bold(x)_j + bold(g)_j + bold(epsilon.alt)_j \, $]

其中 $bold(Y)_j = [Y_(j 1), dots, Y_(j n_T)]^T$,$bold(mu) = [mu_1, dots, mu_(n_T)]^T$,$bold(B) = [bold(beta)_1, dots, bold(beta)_(n_T)]$,$bold(g)_j = [g_(j 1), dots, g_(j n_T)]^T$,且 $bold(epsilon)_j = [epsilon_(j 1), dots, epsilon_(j n_T)]^T$。残差向量被假定为独立的多元正态分布,即 $bold(epsilon)_j tilde.op N_(n_T) (bold(0), bold(R))$;所有随机基因型效应被假定为 $bold(g) = [bold(g)_1^("T"), dots, bold(g)_J^("T")]^("T") tilde.op N(bold(0), bold(G) times.o bold(Sigma)_T)$,$times.o$ 为 Kronecker 积。为了对该模型进行完整的贝叶斯指定,我们假设 $bold(beta) = "vec"(bold(B)) tilde.op N(bold(beta)_0, bold(Sigma)_beta)$,即对于每个性状的固定效应,边缘上采用多元正态先验分布,$bold(beta)_t tilde.op N_p (bold(beta)_(t 0), bold(Sigma)_(bold(beta)_t)) (t = 1, dots, n_T)$;截距采用平坦先验 $f(bold(mu)) prop 1$;并且对残差协方差矩阵 $bold(R)$ 和 $bold(Sigma)_T$ 采用独立的逆 Wishart 分布,即 $bold(Sigma)_T tilde.op I W(v_T, bold(S)_T)$ 和 $bold(R) tilde.op I W(v_R, bold(S)_R)$。

综合所有信息,将每个个体的测量性状 $(bold(Y)_j)$ 安排在矩阵响应 $(bold(Y))$ 的行中,模型(6.8)可以表达为

#eqn("6.9")[$ bold(Y) = upright(bold(1))_J bold(mu)^("T") + bold(X B) + bold(Z)_1 bold(b)_1 + bold(E) \, $]

其中 $bold(Y) = [bold(Y)_1, dots, bold(Y)_J]^T$,$bold(X) = [bold(x)_1, dots, bold(x)_J]^T$,$bold(b)_1 = [bold(g)_1, dots, bold(g)_J]^T$,且 $bold(E) = [bold(epsilon)_1, dots, bold(epsilon)_J]^T$。注意,在这种记号下,$bold(E)^("T") tilde.op M N_(n_T times J) (bold(0), bold(R), bold(I)_J)$ 或等价地 $bold(E) tilde.op M N_(J times n_T) (bold(0), bold(I)_J, bold(R))$,并且 $bold(b)_1^("T") tilde.op M N_(n_T times J) (bold(0), bold(Sigma)_T, bold(G))$ 或 $bold(b)_1 tilde.op M N_(J times n_T) (bold(0), bold(G), bold(Sigma)_T)$。这里 $bold(Z) tilde.op M N_(J times n_T) (bold(M), bold(U), bold(V))$ 意味着随机矩阵 $bold(Z)$ 服从参数为 $bold(M)$、$bold(U)$ 和 $bold(V)$ 的矩阵变量正态分布;等价地,$J n_T$ 维随机向量 $"vec"(bold(Z))$ 的分布为 $N_(J n_T) ("vec"(bold(M)), bold(V) times.o bold(U))$,其中 $"vec"(dot)$ 表示将矩阵的列堆叠成单个列的向量化。注意,当 $bold(Sigma)_T$ 和 $bold(R)$ 为对角矩阵时,模型(6.9)等价于分别对每个性状拟合一个单变量 GBLUP 模型。

所有性状的条件分布由下式给出

#eqn(none)[$ f (bold(Y) \| bold(mu) \, bold(beta) \, bold(b)_1 \, bold(Sigma)_T \, upright(bold(R))) = lr(|bold(R)|)^(- J / 2) / (2 pi)^(J n_T) exp {- 1 / 2 "tr" [bold(R)^(- 1) (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)^("T") bold(I)_J (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(beta) - bold(Z)_1 bold(b)_1)]}\
 = lr(|bold(R)|)^(- J / 2) / (2 pi)^(J n_("T")) exp {- 1 / 2 ["vec" (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)]^("T") (bold(R)^(- 1) times.o bold(I)_J) ["vec" (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)]} $]

参数 $bold(mu)$、$bold(B)$、$bold(b)_1$、$bold(Sigma)_T$ 和 $bold(R)$ 的联合后验由下式给出

#eqn(none)[$ f (bold(mu) \, bold(B) \, bold(b)_(upright(bold(1))) \, bold(Sigma)_T \, bold(R) \| bold(Y)) prop f (bold(Y) \| bold(mu) \, bold(B) \, bold(b)_1 \, bold(Sigma)_T \, upright(bold(R))) f (bold(b)_1 \| bold(Sigma)_T) f (bold(Sigma)_T) f (bold(beta)) f (bold(R)) \, $]

其中 $f(bold(b)_1 | bold(Sigma)_T)$ 表示基因型效应的条件分布,$f(bold(Sigma)_T)$、$f(bold(beta))$ 和 $f(bold(R))$ 分别表示 $bold(Sigma)_T$、$bold(B)$ 和 $bold(R)$ 的先验密度分布。该参数联合后验分布没有闭式形式;因此,下面推导用于 Gibbs 抽样器实现的完全条件分布。

令 $bold(beta)_0$ 和 $bold(Sigma)_beta$ 为 $bold(beta) = "vec"(bold(B))$ 的先验均值和方差。由于 $"tr"(bold(A) bold(B)) = "vec"(bold(A)^("T"))^("T") "vec"(bold(B)) = "vec"(bold(B))^("T") "vec"(bold(A)^("T"))$ 以及 $"vec"(bold(A) bold(X) bold(B)) = (bold(B)^("T") times.o bold(A)) "vec"(bold(X))$,我们有

#eqn(none)[$ P (bold(beta) \| -) prop f (bold(Y) \| bold(mu) \, bold(B) \, bold(b)_1 \, bold(Sigma)_T \, upright(bold(R))) f (bold(beta))\
 prop exp mat(delim: "{", - 1 / 2 ["vec" (bold(Y) - 1_J bold(mu)^("T") - bold(Z)_1 bold(b)_1) - (bold(I)_(n_T) times.o bold(X)) "vec" (bold(B))]^("T") (bold(R)^(- 1) times.o bold(I)_J);  times ["vec" (bold(Y) - 1_J bold(mu)^("T") - bold(Z)_1 bold(b)_1) - (bold(I)_(n_T) times.o bold(X)) "vec" (bold(B))] - 1 / 2 (bold(beta) - bold(beta)_0)^("T") bold(Sigma)_beta^(- 1) (bold(beta) - bold(beta)_0))\
 prop exp mat(delim: "{", - 1 / 2 ["vec" (bold(Y) - 1_J bold(mu)^("T") - bold(Z)_1 bold(b)_1) - (bold(I)_(n_T) times.o bold(X)) bold(beta)]^("T") (bold(R)^(- 1) times.o bold(I)_J);  times ["vec" (bold(Y) - 1_J bold(mu)^("T") - bold(Z)_1 bold(b)_1) - (bold(I)_(n_T) times.o bold(X)) bold(beta)] - 1 / 2 (bold(beta) - bold(beta)_0)^("T") bold(Sigma)_beta^(- 1) (bold(beta) - bold(beta)_0))\
 prop exp {- 1 / 2 [bold(beta) - tilde(bold(beta))_0]^("T") tilde(bold(Sigma))_(bold(beta))^(- 1) [bold(beta) - tilde(bold(beta))_0]} \, $]

其中 $tilde(bold(Sigma))_beta = [bold(Sigma)_beta^(- 1) + (bold(R)^(- 1) times.o bold(X)^("T") bold(X))]^(- 1)$,且 $tilde(bold(beta))_0 = tilde(bold(Sigma))_beta [bold(Sigma)_beta^(- 1) bold(beta)_0 + (bold(R)^(- 1) times.o bold(X)^("T")) "vec"(bold(Y) - upright(1)_J bold(mu)^("T") - bold(Z)_1 bold(b)_1)]$。因此,$bold(beta)$ 的完全条件分布为 $N_p (tilde(bold(beta))_0, tilde(bold(Sigma))_beta)$。类似地,$bold(g) = "vec"(bold(b)_1)$ 的完全条件分布为 $N_J (tilde(bold(g)), tilde(bold(G)))$,其中 $tilde(bold(G)) = [(bold(Sigma)_T^(- 1) times.o bold(G)^(- 1)) + (bold(R)^(- 1) times.o bold(Z)_1^("T") bold(Z)_1)]^(- 1)$,且 $tilde(bold(g)) = tilde(bold(G)) (bold(R)^(- 1) times.o bold(Z)_1^("T")) "vec"(bold(Y) - upright(1)_J bold(mu)^("T") - bold(X) bold(B))$。现在,由于 $"vec"(upright(1)_J bold(mu)^("T")) = (bold(I)_(n_T) times.o upright(1)_J) bold(mu)$,与前面类似,$bold(mu)$ 的完全条件为 $N_(n_T) (tilde(bold(mu)), tilde(bold(Sigma))_mu)$,其中 $tilde(bold(Sigma))_mu = J^(- 1) bold(R)$ 且 $tilde(bold(mu)) = tilde(bold(Sigma))_mu (bold(R)^(- 1) times.o upright(1)_J) "vec"(bold(Y) - bold(X) bold(B) - bold(Z)_1 bold(b)_1)$。

$bold(Sigma)_T$ 的完全条件分布为

#eqn(none)[$ P (bold(Sigma)_T \| -) prop P (bold(b)_1 \| bold(Sigma)_T) P (bold(Sigma)_T)\
 prop lr(|bold(Sigma)_T|)^(- J / 2) lr(|bold(G)|)^(- n_T / 2) exp {- 1 / 2 "tr" [bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 bold(Sigma)_T^(- 1)]} P (bold(Sigma)_T)\
 prop bold(Sigma)_T^(- frac(v_T + J + n_T + 1, 2)) exp {- 1 / 2 "tr" (bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 + bold(S)_T) bold(Sigma)_T^(- 1)} . $]

由此我们有 $bold(Sigma)_T | - tilde.op "IW"(v_T + J, bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 + bold(S)_T)$。现在,因为

#eqn(none)[$ P (bold(R) \| -) prop f (bold(Y) \| bold(mu) \, bold(B) \, bold(b)_1 \, bold(Sigma)_T \, upright(bold(R))) f (bold(R))\
 prop lr(|bold(R)|)^(- J / 2) exp {- 1 / 2 "tr" [bold(R)^(- 1) (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)^("T") bold(I)_J (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(beta) - bold(Z)_1 bold(b)_1)]}\
 lr(|bold(R)|)^(- frac(v_R + n_T + 1, 2)) exp {- 1 / 2 "tr" (bold(S)_T bold(R)^(- 1))}\
 prop lr(|bold(R)|)^(- frac(v_R + J + n_T + 1, 2)) exp {- 1 / 2 "tr" [bold(S)_T + (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)^("T") (bold(Y) - 1_J bold(mu)^("T") - bold(X) bold(beta) - bold(Z)_1 bold(b)_1)] bold(R)^(- 1)} $]

$bold(R)$ 的完全条件分布为 $"IW"(tilde(v)_R, tilde(bold(S))_R)$,其中 $tilde(v)_R = v_R + J$ 且 $tilde(bold(S))_R = bold(S)_T + (bold(Y) - upright(1)_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)^("T") (bold(Y) - upright(1)_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)$。

总之,对 $bold(mu)$、$bold(beta)$、$bold(g)$、$bold(Sigma)_T$ 和 $bold(R)$ 的联合后验分布的 Gibbs 抽样器探索可以通过以下步骤完成:

#listblock(
  [1.], [(1.) 从多元正态分布 $N_p (tilde(bold(beta))_0, tilde(bold(Sigma))_beta)$ 中模拟 $bold(beta)$,其中 $tilde(bold(Sigma))_beta = [bold(Sigma)_beta^(- 1) + (bold(R)^(- 1) times.o bold(X)^("T") bold(X))]^(- 1)$,且 $tilde(bold(beta))_0 = tilde(bold(Sigma))_beta [bold(Sigma)_beta^(- 1) bold(beta)_0 + (bold(R)^(- 1) times.o bold(X)^("T")) "vec"(bold(Y) - upright(1)_J bold(mu)^("T") - bold(Z)_1 bold(b)_1)]$。],
  [2.], [(2.) 从 $N_(n_T) (tilde(bold(mu)), tilde(bold(Sigma))_mu)$ 中模拟 $bold(mu)$,其中 $tilde(bold(Sigma))_mu = J^(- 1) bold(R)$,且 $tilde(bold(mu)) = tilde(bold(Sigma))_mu (bold(R)^(- 1) times.o upright(1)_J) "vec"(bold(Y) - bold(X) bold(B) - bold(Z)_1 bold(b)_1)$。],
  [3.], [(3.) 从 $N_J (tilde(bold(g)), tilde(bold(G)))$ 中模拟 $bold(g) = "vec"(bold(b)_1)$,其中 $tilde(bold(G)) = [(bold(Sigma)_T^(- 1) times.o bold(G)^(- 1)) + (bold(R)^(- 1) times.o bold(Z)_1^("T") bold(Z)_1)]^(- 1)$,且 $tilde(bold(g)) = tilde(bold(G)) (bold(R)^(- 1) times.o bold(Z)_1^("T")) "vec"(bold(Y) - upright(1)_J bold(mu)^("T") - bold(X) bold(B))$。],
  [4.], [(4.) 从 $"IW"(v_T + J, bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 + bold(S)_T)$ 中模拟 $bold(Sigma)_T$。],
  [5.], [(5.) 从 $"IW"(tilde(v)_R, tilde(bold(S))_R)$ 中模拟 $bold(R)$,其中 $tilde(v)_R = v_R + J$,且 $tilde(bold(S))_R = bold(S)_T + (bold(Y) - upright(1)_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)^("T") (bold(Y) - upright(1)_J bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)$。],
  [6.], [(6.) 返回步骤 1,或者在链长足以满足收敛诊断且达到所需样本量时终止。],
)

该模型的实现可以使用 BGLR R 库的 github 版本,可从 https://github.com/gdlc/BGLR-R 访问,并可在 R 控制台中运行以下命令直接安装:`install.packages('devtools'); library(devtools); install_git('https://github.com/gdlc/BGLR-R')`。该实现还对固定效应回归系数 $bold(beta)$ 采用平坦先验,在这种情况下,该参数的相应完全条件与前面给出的 Gibbs 抽样器步骤 1 相同,只是分别从 $tilde(bold(Sigma))_beta$ 和 $tilde(bold(beta))_0$ 中移除 $bold(Sigma)_beta^(- 1)$ 和 $bold(Sigma)_beta^(- 1) bold(beta)_0$。具体而言,模型(6.8)可以用该版本的 BGLR 包按如下方式实现:

```
ETA = list( list( X=X, model='FIXED' ), list( K=Z1GZ
T1
, model=’ RKHS’ ) )
A = Multitrait(y = Y, ETA=ETA, resCov = list( type = 'UN', S0 = SR, df0 = vR ), nIter = nI, burnIn = nb)
```

`Multitrait` 函数的第一个参数是响应变量,它常常是一个表型矩阵,其中每一行对应于每个个体 $n_T$ 个性状的测量。第二个参数是预测项列表,其中第一个子列表指定模型(6.9)中预测项固定效应部分的设计矩阵和先验模型;第二个子列表指定随机遗传效应 $bold(b)_1$ 分布的参数,其中指定了 $bold(K) = bold(G)$ 基因组关系矩阵(它考虑了基于标记信息的个体间相似性),`df0 = v_T` 和 `S0 = S_T` 分别是 $bold(Sigma)_T$ 的逆 Wishart 先验分布的自由度参数 $(v_T)$ 和尺度矩阵参数 $(bold(S)_T)$。在第三个参数(`resCOV`)中,`S0` 和 `df0` 是 $bold(R)$ 的逆 Wishart 先验分布的尺度矩阵参数 $(bold(S)_R)$ 和自由度参数 $(v_R)$。最后两个参数是运行 Gibbs 抽样器所需的迭代次数(`nI`)和预热期(`nb`)。

与单变量情形类似,模型(6.9)可以等价地描述和实现为多元岭回归模型,如下所示:

#eqn("6.10")[$ bold(Y) = upright(bold(1))_J bold(mu)^("T") + bold(X B) + bold(X)_1 bold(B)_1 + bold(E) \, $]

其中 $bold(X)_1 = bold(Z)_1 bold(L)_G$,$bold(G) = bold(L)_G bold(L)_G^T$ 是 $bold(G)$ 的 Cholesky 分解,$bold(B)_1 = bold(L)_G^(- 1) bold(b)_1 tilde.op M N_(J times n_T) (bold(0), bold(I)_J, bold(Sigma)_T)$,其余参数和先验分布的指定与模型(6.8)中给出的相同。该模型的 Gibbs 抽样器实现与前面描述的非常相似,只需稍作修改。实际上,用同一 `Multitrait` 函数的 Gibbs 实现如下:

```
LG= t(chol(G))
X1= Z1LG
ETA = list( list( X=X, model='FIXED' ), list( X=X1, model='BRR' ) )
A = Multitrait(y = Y, ETA=ETA, resCov = list( type = 'UN', S0 = SR, df0 = vR ), nIter = nI, burnIn = nb)
```

唯一的改动在预测项的第二个子列表中,现在指定了设计矩阵 $bold(X)_1$ 和岭回归模型(BRR)。

=== 示例 3

为了说明这些模型在预测能力方面的性能以及如何在 R 软件中实现,我们考虑了一个缩减数据集,它由在两个环境中种植的 50 个小麦品系组成。在每个个体中测量了两个性状:FLRSDS 和 MIXTIM。评估采用五折交叉验证,其中品系在某些环境中所有性状都被评估,而在其他环境中所有性状都缺失。拟合模型(6.9),并假定环境效应为固定效应。

结果见表 6.4,其中给出了每个环境中每个性状的两个性能标准的平均值(标准差):平均 Pearson 相关(PC)和预测均方误差(MSE)。表 6.4 显示两个性状在两个环境中都具有良好的相关性能,两个标准下都在环境 2 中获得更好的预测。第一个性状中 MSE 的量级主要是因为其测量尺度大于第二个性状。

#tabx("6.4", [在五次随机划分中预测值与观测值之间的平均 Pearson 相关(PC)和预测均方误差(MSE),其中品系在某些环境中所有性状都被评估而在其他环境中所有性状缺失;SD 表示跨划分的标准差], {
table(columns: (0.55fr, 0.84fr, 1.68fr, 1.68fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE(标准差)]]
  ),
  table.cell(rowspan: 2, align: left + horizon)[1],
  table.cell(align: left + horizon)[FLRSDS],
  table.cell(align: center + horizon)[0.6252 (0.276)],
  table.cell(align: center + horizon)[4.3009 (2.343)],
  table.cell(align: left + horizon)[MIXTIM],
  table.cell(align: center + horizon)[0.6709 (0.367)],
  table.cell(align: center + horizon)[0.457 (0.343)],
  table.cell(rowspan: 2, align: left + horizon)[2],
  table.cell(align: left + horizon)[FLRSDS],
  table.cell(align: center + horizon)[0.6895 (0.219)],
  table.cell(align: center + horizon)[3.9553 (2.171)],
  table.cell(align: left + horizon)[MIXTIM],
  table.cell(align: center + horizon)[0.7523 (0.157)],
  table.cell(align: center + horizon)[0.3764 (0.249)],
)
}, size: 8.3pt, long: false)

重现这些结果(表 6.4)的 R 代码见附录 5。

== 6.9　贝叶斯基因组多性状多环境模型(BMTME)

当环境信息可用时,模型(6.9)没有考虑可能的性状—基因型—环境互作(T × G × E)。该模型的一个扩展由 Montesinos-López 等(2016)提出,他们加入这个互作项以使特定性状的遗传效应 $(bold(g)_j)$ 跨环境变化。如果在 $I$ 个环境中收集了 $J$ 个品系的 $n_T$ 个性状信息,则该模型由下式给出:

#eqn("6.11")[$ bold(Y) = upright(bold(1))_(I J) bold(mu)^("T") + bold(X B) + bold(Z)_1 bold(b)_1 + bold(Z)_2 bold(b)_2 + bold(E) \, $]

其中 $bold(Y) = [bold(Y)_1, dots, bold(Y)_(I J)]^T$,$bold(X) = [bold(x)_1, dots, bold(x)_(I J)]^T$,$bold(Z)_1$ 和 $bold(Z)_2$ 分别是品系关联矩阵和环境—品系互作关联矩阵,$bold(b)_1 = [bold(g)_1, dots, bold(g)_J]^T$,$bold(b)_2 = [bold(g)_(2 1), dots, bold(g)_(2 I J)]^T$,且 $bold(E) = [bold(epsilon)_1, dots, bold(epsilon)_(I J)]^T$。这里,$bold(b)_2 | bold(Sigma)_T, bold(Sigma)_E tilde.op M N_(I J times n_T) (bold(0), bold(Sigma)_E times.o bold(G), bold(Sigma)_T)$;与模型(6.2)类似,$bold(b)_1 | bold(Sigma)_T tilde.op M N_(J times n_T) (bold(0), bold(G), bold(Sigma)_T)$ 且 $bold(E) tilde.op M N_(I J times n_T) (bold(0), bold(I)_(I J), bold(R))$。该模型的完整贝叶斯指定假设 $bold(B)$ 的各列服从独立多元正态分布,即对于每个性状的固定效应采用多元正态先验分布,$bold(beta)_t tilde.op N_p (bold(beta)_(t 0), bold(Sigma)_(bold(beta)_t)) (t = 1, dots, n_T)$;截距采用平坦先验 $f(bold(mu)) prop 1$;对残差协方差矩阵 $bold(R)$ 和 $bold(Sigma)_T$ 采用独立逆 Wishart 分布,$bold(Sigma)_T tilde.op I W(v_T, bold(S)_T)$ 且 $bold(R) tilde.op I W(v_R, bold(S)_R)$;并且对 $bold(Sigma)_E$ 也采用逆 Wishart 分布,$bold(Sigma)_E tilde.op I W(v_E, bold(S)_E)$。

$bold(mu)$、$bold(B)$、$bold(b)_1$、$bold(b)_2$ 和 $bold(R)$ 的完全条件分布可以像模型(6.9)中那样推导。$bold(Sigma)_T$ 的完全条件分布为

#eqn(none)[$ f (bold(Sigma)_T \| -) prop f (bold(b)_1 \| bold(Sigma)_T) P (bold(b)_2 \| bold(Sigma)_T \, bold(Sigma)_E) P (bold(Sigma)_T)\
 prop lr(|bold(Sigma)_T|)^(- J / 2) lr(|bold(G)|)^(- L / 2) exp {- 1 / 2 "tr" [bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 bold(Sigma)_T^(- 1)]}\
 times lr(|bold(Sigma)_T|)^(- frac(I J, 2)) lr(|bold(Sigma)_E times.o bold(G)|)^(- n_T / 2) exp {- 1 / 2 "tr" [bold(b)_2^("T") (bold(Sigma)_E^(- 1) times.o bold(G)^(- 1)) bold(b)_2 bold(Sigma)_T^(- 1)]} P (bold(Sigma)_T)\
 prop bold(Sigma)_T^(- frac(v_T + J + I J + n_T + 1, 2)) exp {- 1 / 2 "tr" (bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 + bold(b)_2^("T") (bold(Sigma)_E^(- 1) times.o bold(G)^(- 1)) bold(b)_2 + bold(S)_t) bold(Sigma)_T^(- 1)} \, $]

即 $bold(Sigma)_T | - tilde.op "IW"(v_T + J + I J, bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 + bold(b)_2^("T") (bold(Sigma)_E^(- 1) times.o bold(G)^(- 1)) bold(b)_2 + bold(S)_T)$。

现在,令 $bold(b)_2^(*)$ 为一个 $J n_T times I$ 矩阵,使得 $"vec"(bold(b)_2^("T")) = "vec"(bold(b)_2^(*))$。那么由于 $bold(b)_2^("T") | bold(Sigma)_T, bold(Sigma)_E tilde.op M N_(n_T times I J) (bold(0), bold(Sigma)_T, bold(Sigma)_E times.o bold(G))$,$"vec"(bold(b)_2^("T")) | bold(Sigma)_T, bold(Sigma)_E tilde.op N(bold(0), bold(Sigma)_E times.o (bold(G) times.o bold(Sigma)_T))$,且 $bold(b)_2^(*) | bold(Sigma)_T, bold(Sigma)_E tilde.op M N_(n_T times I J) (bold(0), bold(G) times.o bold(Sigma)_T, bold(Sigma)_E)$,$bold(Sigma)_E$ 的完全条件后验分布为

#eqn(none)[$ P (bold(Sigma)_E \| "ELSE") prop P (bold(b)_2 \| bold(Sigma)_E) med P (bold(Sigma)_E)\
 prop lr(|bold(Sigma)_E|)^(- frac(J L, 2)) lr(|bold(G) times.o bold(Sigma)_T|)^(- I / 2) exp {- 1 / 2 "tr" [bold(Sigma)_E^(- 1) bold(b)_2^(* "T") (bold(G)^(- 1) times.o bold(Sigma)_T^(- 1)) bold(b)_2^(*)]}\
 lr(|bold(S)_E|)^(frac(upsilon_E + I - 1, 2)) times lr(|bold(Sigma)_E|)^(- upsilon_E / 2) exp {- 1 / 2 "tr" (bold(S)_E bold(Sigma)_E^(- 1))}\
 prop lr(|bold(Sigma)_E|)^(- frac(upsilon_E + J L + I + 1, 2)) exp {- 1 / 2 "tr" [(bold(b)_2^(* "T") (bold(G)^(- 1) times.o bold(Sigma)_T^(- 1)) bold(b)_2^(*) + bold(S)_E)] bold(Sigma)_E^(- 1)} $]

这意味着 $bold(Sigma)_E | - tilde.op "IW"(upsilon_E + J L, bold(b)_2^(* "T") (bold(G)^(- 1) times.o bold(Sigma)_T^(- 1)) bold(b)_2^(*) + bold(S)_E)$。

探索模型(6.11)参数 $bold(mu)$、$bold(beta)$、$bold(b)_1$、$bold(b)_2$、$bold(Sigma)_T$、$bold(Sigma)_E$ 和 $bold(R)$ 的联合后验分布的 Gibbs 抽样器可以通过以下步骤实现:

#listblock(
  [1.], [(1.) 从多元正态分布 $N_p (tilde(bold(beta))_0, tilde(bold(Sigma))_beta)$ 中模拟 $bold(beta)$,其中 $tilde(bold(Sigma))_beta = [bold(Sigma)_beta^(- 1) + (bold(R)^(- 1) times.o bold(X)^("T") bold(X))]^(- 1)$,且 $tilde(bold(beta))_0 = tilde(bold(Sigma))_beta [bold(Sigma)_beta^(- 1) bold(beta)_0 + (bold(R)^(- 1) times.o bold(X)^("T")) "vec"(bold(Y) - upright(1)_(I J) bold(mu)^("T") - bold(Z)_1 bold(b)_1 - bold(Z)_2 bold(b)_2)]$。],
  [2.], [(2.) 从 $N_(n_T) (tilde(bold(mu)), tilde(bold(Sigma))_mu)$ 中模拟 $bold(mu)$,其中 $tilde(bold(Sigma))_mu = (I J)^(- 1) bold(R)$,且 $tilde(bold(mu)) = tilde(bold(Sigma))_mu (bold(R)^(- 1) times.o upright(1)_(I J)) "vec"(bold(Y) - bold(X) bold(B) - bold(Z)_1 bold(b)_1 - bold(Z)_2 bold(b)_2)$。],
  [3.], [(3.) 从 $N_J (tilde(bold(g))_1, tilde(bold(G)))$ 中模拟 $bold(g)_1 = "vec"(bold(b)_1)$,其中 $tilde(bold(G)) = [(bold(Sigma)_T^(- 1) times.o bold(G)^(- 1)) + (bold(R)^(- 1) times.o bold(Z)_1^("T") bold(Z)_1)]^(- 1)$,且 $tilde(bold(g))_1 = tilde(bold(G)) (bold(R)^(- 1) times.o bold(Z)_1^("T")) "vec"(bold(Y) - upright(1)_(I J) bold(mu)^("T") - bold(X) bold(B) - bold(Z)_2 bold(b)_2)$。],
  [4.], [(4.) 从 $N_J (tilde(bold(g))_2, tilde(bold(G))_2)$ 中模拟 $bold(g)_2 = "vec"(bold(b)_2)$,其中 $tilde(bold(G))_2 = [(bold(Sigma)_T^(- 1) times.o bold(Sigma)_E^(- 1) times.o bold(G)^(- 1)) + (bold(R)^(- 1) times.o bold(Z)_2^("T") bold(Z)_2)]^(- 1)$,且 $tilde(bold(g))_2 = tilde(bold(G))_2 (bold(R)^(- 1) times.o bold(Z)_2^("T")) "vec"(bold(Y) - upright(1)_(I J) bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1)$。],
  [5.], [(5.) 从 $"IW"(v_T + J + I J, bold(b)_1^("T") bold(G)^(- 1) bold(b)_1 + bold(b)_2^("T") (bold(Sigma)_E^(- 1) times.o bold(G)^(- 1)) bold(b)_2 + bold(S)_T)$ 中模拟 $bold(Sigma)_T$。],
  [6.], [(6.) 从 $"IW"(upsilon_E + J L, bold(b)_2^(* "T") (bold(G)^(- 1) times.o bold(Sigma)_T^(- 1)) bold(b)_2^(*) + bold(S)_E)$ 中模拟 $bold(Sigma)_E$。],
  [7.], [(7.) 从 $"IW"(tilde(v)_R, tilde(bold(S))_R)$ 中模拟 $bold(R)$,其中 $tilde(v)_R = v_R + I J$,且 $tilde(bold(S))_R = bold(S)_T + (bold(Y) - upright(1)_(I J) bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1 - bold(Z)_2 bold(b)_2)^("T") (bold(Y) - upright(1)_(I J) bold(mu)^("T") - bold(X) bold(B) - bold(Z)_1 bold(b)_1 - bold(Z)_2 bold(b)_2)$。],
  [8.], [(8.) 返回步骤 1,或者在链长足以满足收敛诊断且达到所需样本量时终止。],
)

BMTME R 包中实现了类似的 Gibbs 抽样器,主要区别在于该包不允许指定一般固定效应设计矩阵 $bold(X)$,只允许指定环境效应设计矩阵;此外截距向量 $bold(mu)$ 被忽略,因为它已包含在固定环境效应中。具体而言,为了拟合模型(6.11),其中唯一要考虑的固定效应是环境效应,用 BMTME 包实现的 R 代码如下:

```
XE = model.matrix(~Env,data=dat_F)
Z1 = model.matrix(~0+GID,data=dat_F)
Lg = t(chol(G))
Z1_a = Z1%*%Lg
Z2 = model.matrix(~0+GID:Env,data=dat_F)
G2 = kronecker(diag(dim(XE)[2])),Lg)
Z2 _a = Z2%*%G2
A = BMTME(Y = Y, X = XE, Z1 = Z1_a, Z2 = Z2_a, nIter = nI, burnIn = nb, thin = 2, bs = 50)
```

其中 `Y` 是响应变量矩阵,每一行对应于每个个体 $n_T$ 个性状的测量;`XE` 是环境效应的设计矩阵;`Z1` 是遗传效应的关联矩阵;`Z2` 是遗传—环境互作效应的设计矩阵;`nI` 和 `nb` 是所需的迭代次数和预热期;`bs` 是内部用于从 $"vec"(bold(b)_2)$ 抽样的块数。

=== 示例 4

为了说明如何用 BMTME R 包实现该模型,我们考虑示例 2 中的数据,但現在所探索的模型包含性状—基因型—环境互作。

使用示例 3 中相同五折交叉验证,在 PC 和 MSE 方面的预测性能平均结果见表 6.5。这些结果表明,在所有性状—环境组合中,该模型在两个标准(PC 和 MSE)下的预测性能都有所改善,除了性状 MIXTIM 与环境 2 的组合,其中 MSE 略大于不考虑三重互作(性状—基因型—环境)的模型(6.9)所得到的值。

#tabx("6.5", [在五次随机划分中预测值与观测值之间的平均 Pearson 相关(PC)和预测均方误差(MSE),其中品系在某些环境中所有性状都被评估而在其他环境中所有性状缺失], {
table(columns: (0.55fr, 0.84fr, 1.68fr, 1.68fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC(标准差)]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE(标准差)]]
  ),
  table.cell(rowspan: 2, align: left + horizon)[1],
  table.cell(align: left + horizon)[FLRSDS],
  table.cell(align: center + horizon)[0.668 (0.243)],
  table.cell(align: center + horizon)[3.4483 (1.9)],
  table.cell(align: left + horizon)[MIXTIM],
  table.cell(align: center + horizon)[0.6913 (0.35)],
  table.cell(align: center + horizon)[0.4255 (0.325)],
  table.cell(rowspan: 2, align: left + horizon)[2],
  table.cell(align: left + horizon)[FLRSDS],
  table.cell(align: center + horizon)[0.7218 (0.219)],
  table.cell(align: center + horizon)[3.2304 (2.034)],
  table.cell(align: left + horizon)[MIXTIM],
  table.cell(align: center + horizon)[0.7667 (0.188)],
  table.cell(align: center + horizon)[0.3806 (0.287)],
)
}, size: 8.3pt, long: false)

获得这些结果所用的 R 代码见附录 5。

=== 附录 1

#listblock(
  [•], [自由度为 v、尺度参数为 S 的缩放逆卡方分布 χ⁻²(v, S) 的概率密度函数(pdf)由下式给出,该分布的均值、众数和方差分别为 $frac(S, v - 2)$、$frac(S, v + 2)$ 和 $frac(2 S^2, (v - 2)^2 (v - 4))$。
#eqn(none)[$ f (sigma^2 \; v \, S) = frac((S / 2)^(v / 2), Gamma (v / 2) (sigma^2)^(1 + v / 2)) exp (- frac(S, 2 sigma^2)) . $]],
  [•], [形状参数 s、速率参数 r 的 gamma 分布的 pdf:该分布的均值、众数和方差分别为 s/r、(s − 1)/r 和 s/r²。
#eqn(none)[$ f_(S_beta) (x \; s \, r) = frac(r^s x^(s - 1), Gamma \( s \)) exp (- r x) . $]],
  [•], [均值 μ、精度参数 ϕ(“离散”参数 ϕ⁻¹)的 beta 分布的 pdf 由下式给出,其中与 beta 分布标准参数化 Beta(α, β) 的关系为
#eqn(none)[$ f (x \; mu \, phi.alt) = frac(1, B [mu phi.alt \, (1 - mu) phi.alt]) x^(mu phi.alt - 1) (1 - x)^((1 - mu) phi.alt - 1) \, $]
#eqn(none)[$ mu = frac(alpha, alpha + beta) \, phi.alt = alpha + beta . $]],
  [•], [Laplace 分布的 pdf 为下式。该分布的均值和方差分别为 0 和 2b²。
#eqn(none)[$ f (x \; b) = frac(1, 2 b) exp med (- lr(|x|) / b) \, b > 0 \, - oo lt.eq x lt.eq oo . $]],
  [•], [维度 p × p 的随机矩阵 Σ 服从参数为 v 和 S 的逆 Wishart 分布,记为 Σ ∼ IW(v, S),若其密度函数如下,其中 $Gamma_p (v / 2)$ 是多元 gamma 函数, $v > 0$, $Sigma$ 和 $S$ 是正定矩阵。该分布的均值矩阵为 $frac(bold(S), v - p - 1)$。
#eqn(none)[$ f (bold(Sigma)) = frac(1, 2^(frac(v p, 2)) Gamma_p (v \/ 2)) lr(|bold(S)|)^(v / 2) lr(|bold(Sigma)|)^(- frac(v + p + 1, 2)) exp [- 1 / 2 "tr" (bold(S) bold(Sigma)^(- 1))] \, $]],
  [•], [(p × q) 随机矩阵 Z 服从矩阵参数为 M(p × q)、U(p × p) 和 V(q × q) 的矩阵正态分布,$Z tilde.op "MN"_(p, q)(M, U, V)$, 若其密度为
#eqn(none)[$ f (bold(Z) \| bold(M) \, bold(U) \, bold(V)) = frac(exp {- 1 / 2 "tr" [bold(V)^(- 1) (bold(Z) - bold(M))^("T") bold(U)^(- 1) (bold(Z) - bold(M))]}, (2 pi)^(p q \/ 2) lr(|bold(V)|)^(p \/ 2) lr(|bold(U)|)^(q \/ 2)) . $]],
)

=== 附录 2:BRR 模型先验分布的超参数设置

以下规则是 Pérez and de los Campos(2014)使用的规则,提供合理但弱信息先验分布。一般而言,这包括将表型总方差的某一部分分配给模型的不同分量。

具体而言,对于模型(6.3),首先将 y 的总方差划分为两个分量:(1) 误差;(2) 线性预测变量:

#eqn(none)[$ "Var" (y_j) = "Var" (bold(x)_j^("T") bold(beta)_0) + sigma^2 $]

因此,个体方差的平均值(称为总方差)等于

#eqn(none)[$ 1 / n sum_(j = 1)^n "Var" (y_j) = 1 / n sum_(j = 1)^n "Var" (bold(x)_j^("T") bold(beta)_0) + sigma^2 = 1 / n "tr" (bold(X) bold(X)^("T")) sigma_beta^2 + sigma^2 = V_M + V_epsilon.alt . $]

然后,通过令 $R_1^2$ 为标记先验解释的总方差（$V_y$）比例, $V_M = R_1^2 V_y$, 并将 $V_M$ 中的 $sigma_beta^2$ 替换为其先验众数 $frac(S_beta, v_beta + 2)$,可得

#eqn(none)[$ 1 / n "tr" (bold(X) bold(X)^("T")) (frac(S_beta, v_beta + 2) med) = R_1^2 upright(bold(V))_y . $]

由此,一旦设定 $v_beta$ 的值,尺度参数由下式给出:

#eqn(none)[$ S_beta = frac(R_1^2 upright(bold(V))_y, 1 / n "tr" (bold(X) bold(X)^("T"))) (v_beta + 2) . $]

形状参数的常用值为 $v_beta = 5$, 解释方差比例值为 $R_1^2 = 0.5$。

由于模型只有两个预测变量,且 $R_1^2$ 设为标记先验解释的总方差比例,对应的误差先验解释比例为 $R_2^2 = 1 - R_1^2$。然后,与之前所做类似,一旦 σ² 先验分布的形状参数 v 有值,尺度参数的值由下式给出:

#eqn(none)[$ S = (1 - R_1^2) upright(bold(V))_y (v + 2) . $]

默认情况下,通常使用 v = 5。

=== 附录 3:示例 1 的 R 代码

```
rm(list=ls())
library(BGLR)
load('dat_ls_E1.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
#Marker data
dat_M = dat_ls$dat_M
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F,5)
#Matrix design of markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[Pos,]
XM = scale(XM)
dim(XM)
n = dim(dat_F)[1]
y = dat_F$y
#10 random partitions
K = 10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#BRR
ETA_BRR = list(list(model='BRR',X=XM))
Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_BRR,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP[k] = mean((y[Pos_tst]-yp_ts)^2)
}
#GBLUP
dat_M = scale(dat_M)
G = tcrossprod(XM)/dim(XM)[2]
dim(G)
#Matrix design of GIDs
Z = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
K_L = Z%*%G%*%t(Z)
ETA_GB = list(list(model='RKHS',K = K_L))
#Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_GB,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_GB[k] = mean((y[Pos_tst]-yp_ts)^2)
}
#BA
ETA_BA = list(list(model='BayesA',X=XM))
#Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_BA,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_BA[k] = mean((y[Pos_tst]-yp_ts)^2)
}
#BB
ETA_BB = list(list(model='BayesB',X=XM))
#Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_BB,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_BB[k] = mean((y[Pos_tst]-yp_ts)^2)
}
#BC
ETA_BC = list(list(model='BayesC',X=XM))
#Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_BC,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_BC[k] = mean((y[Pos_tst]-yp_ts)^2)
}
#BL
ETA_BL = list(list(model='BL',X=XM))
#Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_BL,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_BL[k] = mean((y[Pos_tst]-yp_ts)^2)
}
Tab
#Mean and SD across the five partitions
apply(Tab[,-1],2,function(x)c(mean(x),sd(x)))
```

=== 附录 4:示例 2 的 R 代码

```
rm(list=ls())
library(BGLR)
library(BMTME)
load('dat_ls_E2.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
dim(dat_F)
#Marker data
dat_M = dat_ls$dat_M
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F,5)
#Matrix design for markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[Pos,]
dim(XM)
XM = scale(XM)
#Environment design matrix
XE = model.matrix(~0+Env,data=dat_F)[,-1]
head(XE)
#Environment–marker design matrix
XEM = model.matrix(~0+XM:XE)
#GID design matrix and Environment-GID design matrix
#for RKHS models
Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
Z_LE = model.matrix(~0+GID:Env,data=dat_F,
  xlev = list(GID=unique(dat_F$GID),Env = unique(dat_F$Env)))
#Genomic relationship matrix derived from markers
dat_M = scale(dat_M)
G = tcrossprod(dat_M)/dim(dat_M)[2]
dim(G)
#Covariance matrix for Zg
K_L = Z_L%*%G%*%t(Z_L)
#Covariance matrix for random effects ZEg
K_LE = Z_LE%*%kronecker(diag(4),G)%*%t(Z_LE)
n = dim(dat_F)[1]
y = dat_F$y
#Number of random partitions
K = 5
PT = CV.KFold(dat_F,DataSetID = 'GID', K=5, set_seed = 1)
Models = c('BRR','RKHS','BayesA','BayesB','BayesC','BL')
Tab = data.frame()
for(m in 1:6)
{
 ETA1 = list(list(model=Models[m],X=XM))
 ETA2 = list(list(model='FIXED',X=XE),list(model=Models[m],X=XM))
 ETA3 = list(list(model='FIXED',X=XE),list(model=Models[m],X=XM),
 list(model=Models[m],X=XEM))
 if(Models[m]=='RKHS')
 {
 ETA1 = list(list(model='RKHS',K=K_L))
 ETA2 = list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L))
 ETA3 = list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L),
  list(model='RKHS',K=K_LE))
 }
 Tab1_m = data.frame(PT = 1:K,MSEP = NA)
 set.seed(1)
 Tab2_m = Tab1_m
 Tab3_m = Tab2_m
 for(k in 1:K)
 {
 Pos_tst = PT$CrossValidation_list[[k]]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA1,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_m$MSEP[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_m$Cor[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA2,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab2_m$MSEP[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab2_m$Cor[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA3,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab3_m$MSEP[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab3_m$Cor[k] = cor(y[Pos_tst],yp_ts)
 }
 Tab = rbind(Tab,data.frame(Model=Models[m],Tab1_m,Tab2_m,Tab3_m))
}
Tab
```

=== 附录 5

=== 6.1.1　示例 3 的 R 代码

```
rm(list=ls(all=TRUE))
library(BGLR)
library(BMTME)
library(dplyr)
load('dat_ls.RData',verbose=TRUE)
dat_F = dat_ls$dat_F
head(dat_F)
Y = as.matrix(dat_F[,-(1:2)])
dat_F$Env = as.character(dat_F$DS)
G = dat_ls$G
J = dim(G)[1]
XE = matrix(model.matrix(~0+Env,data=dat_F)[,-1],nc=1)
Z = model.matrix(~0+GID,data=dat_F)
K = Z%*%G%*%t(Z)
#Partitions for a 5-FCV
PT_ls = CV.KFold(dat_FF, DataSetID='GID',K=5,set_seed = 123)
PT_ls = PT_ls$CrossValidation_list
#Predictor BGLR
ETA = list(list(X=XE,model='FIXED'),list(K=K,model='RKHS'))
#Function to summarize the performance prediction: PC_MM_f
source('PC_MM.R')#See below
Tab = data.frame()
set.seed(1)
for(p in 1:5)
{
 Y_NA = Y
 Pos_NA = PT_ls[[p]]
 Y_NA[Pos_NA,] = NA
 A = Multitrait(y = Y_NA, ETA=ETA,
 resCov = list( type = 'UN', S0 = diag(2), df0 = 5 ),
 nIter = 5e3, burnIn = 1e3)
 PC = PC_MM_f(Y[Pos_NA,],A$yHat[Pos_NA,],Env=dat_F$Env[Pos_NA])
 Tab = rbind(Tab,data.frame(PT=p,PC))
 cat('PT=',p,'\n')
}
Tab_R = Tab%>%group_by(Env,Trait)%>%select(Cor,MSEP)%>%summarise(Cor_mean = mean(Cor),
    Cor_sd = sd(Cor),
    MSEP_mean = mean(MSEP),
    MSEP_sd = sd(MSEP))
Tab_R = as.data.frame(Tab_R)
Tab_R
#Save in the same folder the following in a file with name “PC_MM.R”
#Performance criteria
PC_MM_f<-function(y,yp,Env=NULL)
{
 if(is.null(Env))
 {
 Cor = diag(cor(as.matrix(y),as.matrix(yp)))
 MSEP = colMeans((y-yp)^2)
 PC = data.frame(Trait = colnames(y),Cor=Cor, MSEP=MSEP)
 }
 else
 {
 PC = data.frame()
 Envs = unique(Env)
 nE = length(Envs)
 for(e in 1:nE)
 {
 y_e = y[Env==Envs[e],]
 yp_e = yp[Env==Envs[e],]
 Cor = diag(cor(as.matrix(y_e),as.matrix(yp_e)))
 MSEP = colMeans((y_e-yp_e)^2)
 PC = rbind(PC,data.frame(Trait = colnames(y),Env=Envs[e],Cor=Cor, MSEP=MSEP))
 }
 }
 PC
}
```

=== 6.1.2　示例 4 的 R 代码

```
rm(list=ls(all=TRUE))
library(BMTME)
library(dplyr)
load('dat_ls.RData',verbose=TRUE)
dat_F = dat_ls$dat_F
head(dat_F)
Y = as.matrix(dat_F[,-(1:2)])
dat_F$Env = as.character(dat_F$DS)
G = dat_ls$G
Lg = t(chol(G))
XE = model.matrix(~Env,data=dat_F)
Z1 = model.matrix(~0+GID,data=dat_F)
Z1_a = Z1%*%Lg
Z2 = model.matrix(~0+GID:Env,data=dat_F)
L2 = kronecker(diag(dim(XE)[2]),Lg)
Z2_a = Z2%*%L2
#Partitions for a 5-FCV
PT_ls = CV.KFold(dat_FF, DataSetID='GID',K=5,set_seed = 123)
PT_ls = PT_ls$CrossValidation_list
source('PC_MM.R')#See file R “PC_MM.R” defined in example 6.1
Tab = data.frame()
set.seed(1)
for(p in 1:5)
{
 Y_NA = Y
 Pos_NA = PT_ls[[p]]
 Y_NA[Pos_NA,] = NA
 A = BMTME(Y = Y_NA, X = XE, Z1 = Z1_a, Z2 = Z2_a,
  nIter = 3e3, burnIn = 5e2, thin = 2, bs = 50)
 PC = PC_MM_f(Y[Pos_NA,],A$yHat[Pos_NA,],Env=dat_F$Env[Pos_NA])
 Tab = rbind(Tab,data.frame(PT=p,PC))
 cat('PT=',p,'\n')
}
Tab_R = Tab%>%group_by(Env,Trait)%>%select(Cor,MSEP)%>%summarise(Cor_mean = mean(Cor),
    Cor_sd = sd(Cor),
    MSEP_mean = mean(MSEP),
    MSEP_sd = sd(MSEP))
Tab_R = as.data.frame(Tab_R)
Tab_R
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Box GEP, Tiao GC (1992) Bayesian inference in statistical analysis. Wiley, New York],
  [\[2\]], [Calus MP, Veerkamp RF (2011) Accuracy of multi-trait genomic selection using different methods. Genet Sel Evol 43(1):26],
  [\[3\]], [Casella G, George EI (1992) Explaining the Gibbs sampler. Am Stat 46(3):167–174],
  [\[4\]], [Christensen R, Johnson W, Branscum A, Hanson TE (2011) Bayesian ideas and data analysis: an introduction for scientists and statisticians. Chapman & Hall/CRC, Stanford, CA],
  [\[5\]], [de los Campos G, Hickey JM, Pong-Wong R, Daetwyler HD, Calus MP (2013) Whole-genome regression and prediction methods applied to plant and animal breeding. Genetics 193(2):327–345],
  [\[6\]], [Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB (2013) Bayesian data analysis. Chapman and Hall/CRC, Stanford, CA],
  [\[7\]], [Habier D, Tetens J, Seefried FR, Lichtner P, Thaller G (2010) The impact of genetic relationship information on genomic breeding values in German Holstein cattle. Genet Sel Evol 42(1):5],
  [\[8\]], [Habier D, Fernando RL, Kizilkaya K, Garrick DJ (2011) Extension of the Bayesian alphabet for genomic selection. BMC Bioinformatics 12(1):186],
  [\[9\]], [Henderson C (1975) Best linear unbiased estimation and prediction under a selection model. Biometrics 31(2):423–447. https://doi.org/10.2307/2529430],
  [\[10\]], [Henderson CR, Quaas RL (1976) Multiple trait evaluation using relative’s records. J Anim Sci 43:11–88],
  [\[11\]], [Jia Y, Jannink JL (2012) Multiple-trait genomic selection methods increase genetic value prediction accuracy. Genetics 192(4):1513–1522],
  [\[12\]], [Jiang J, Zhang Q, Ma L, Li J, Wang Z, Liu JF (2015) Joint prediction of multiple quantitative traits using a Bayesian multivariate antedependence model. Heredity 115(1):29–36],
  [\[13\]], [Lehermeier C, Wimmer V, Albrecht T, Auinger HJ, Gianola D, Schmid VJ, Schön CC (2013) Sensitivity to prior specification in Bayesian genome-based prediction models. Stat Appl Genet Mol Biol 12(3):375–391],
  [\[14\]], [Meuwissen TH, Hayes BJ, Goddard ME (2001) Prediction of total genetic value using genome-wide dense marker maps. Genetics 157(4):1819–1829],
  [\[15\]], [Montesinos-López OA, Montesinos-López A, Crossa J, Toledo FH, Pérez-Hernández O, Eskridge KM, Rutkoski J (2016) A genomic Bayesian multi-trait and multi-environment model. G3 6(9):2725–2744],
  [\[16\]], [Montesinos-López OA, Montesinos-López A, Montesinos-López JC, Crossa J, Luna-Vázquez FJ, Salinas-Ruiz J (2018) A Bayesian multiple-trait and multiple-environment model using the matrix normal distribution. In: Physical methods for stimulation of plant and mushroom development. IntechOpen, Croatia, p 19],
  [\[17\]], [Park T, Casella G (2008) The Bayesian lasso. J Am Stat Assoc 103(482):681–686],
  [\[18\]], [Pérez P, de los Campos G (2013) BGLR: a statistical package for whole genome regression and prediction. R package version 1(0.2)],
  [\[19\]], [Pérez P, de los Campos G (2014) Genome-wide regression and prediction with the BGLR statistical package. Genetics 198(2):483–495],
  [\[20\]], [Pérez P, de los Campos G, Crossa J, Gianola D (2010) Genomic-enabled prediction based on molecular markers and pedigree using the Bayesian linear regression package in R. Plant Genome 3(2):106–116],
  [\[21\]], [Pollak EJ, Van der Werf J, Quaas RL (1984) Selection bias and multiple trait evaluation. J Dairy Sci 67(7):1590–1595],
  [\[22\]], [Pszczola M, Veerkamp RF, De Haas Y, Wall E, Strabel T, Calus MPL (2013) Effect of predictor traits on accuracy of genomic breeding values for feed intake based on a limited cow reference population. Animal 7(11):1759–1768],
  [\[23\]], [Schaeffer LR (1984) Sire and cow evaluation under multiple trait models. J Dairy Sci 67(7):1567–1580],
  [\[24\]], [VanRaden PM (2007) Genomic measures of relationship and inbreeding. Interbull Bull 7:33–36],
)

