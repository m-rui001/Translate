// 第 7 章  Bayesian and Classical Prediction Models for Categorical and Count Data
// 自动生成，请勿手改；修改 translated/ch07_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 7 章　分类与计数数据的贝叶斯及经典预测模型

== 7.1　引言

分类和计数响应变量在许多植物育种计划中很常见。因此,本章提供用于实现这些类型响应变量的基因组预测模型的基本与实践问题,并使用当前的开源软件进行实现。这里提出的预测模型包括贝叶斯模型和经典模型。对于每类模型,我们给出基本原理和概念,并通过基因组选择背景下的例子说明其实际实现。预测项中考虑了最常见的项,例如环境和基因型的主效应,以及基因型 × 环境互作和标记 × 环境互作等互作项。首先介绍贝叶斯框架下的模型,然后介绍经典框架下的模型;接着给出贝叶斯有序回归模型的基本原理和应用。

== 7.2　贝叶斯有序回归模型

在许多应用中,响应 $(Y)$ 不是连续的,而是本质上的多分类变量:有序(响应类别可以排序,1, …, C)或名义(类别没有顺序)。例如,在植物育种中,常收集抗性和易感性的分类评分\[病害:1(无病)、2(轻度感染)、3(中度感染)、4(重度感染)和 5(完全感染)\]。另一个例子是动物育种中的产犊难易度,评分为 1、2 或 3,分别表示正常分娩、轻度难产或极难产。分类性状被赋予一组互斥且完备的响应值之一。

已有充分文献表明,在这种情况下线性回归模型难以被证明合理(Gianola 1980, 1982; Gianola and Foulley 1983),并且可能得到不充分的结果,除非类别数量很大且数据似乎呈现出近似正态的分布(Montesinos-López et al. 2015b)。

对于有序模型,我们诉诸于潜在连续随机变量的存在,并把类别设想为连续尺度上的相邻区间,如 McCullagh(1980)所述,其中分割点(阈值)记为 $gamma_0, gamma_1, dots, gamma_C$。这样,有序模型假设在给定 $bold(x)_i$($p$ 维协变量)的条件下,$Y_i$ 是取值 $1, dots, C$ 的随机变量,具有以下概率:

#eqn("7.1")[$ p_(i c) = P (Y_i = c) = P (gamma_(c - 1) lt.eq L_i lt.eq gamma_c) $]

#eqn(none)[$ = F (gamma_c + bold(x)_i^("T") bold(beta)) - F (gamma_(c - 1) + bold(x)_i^("T") bold(beta)) \, thin c = 1 \, dots.h \, C \, $]

其中 $L_i = - bold(x)_i^("T") bold(beta) + epsilon_i$ 是潜在变量,$epsilon_i$ 是累积分布函数为 $F$ 的随机误差项,$bold(beta) = (beta_1, dots, beta_p)^T$ 表示与协变量效应相关联的参数向量,而 $- infinity = gamma_0 < gamma_1 < dots < gamma_C = infinity$ 是阈值参数,也需要估计,即该模型中待估计的参数向量为 $bold(theta) = (bold(beta)^T, bold(gamma)^T, sigma_beta^2)^T$,其中 $bold(gamma) = (gamma_1, dots, gamma_(C - 1))^T$。

本章提出的所有有序模型都具有这样的性质:类别可以被视为某个连续尺度上的相邻区间;但它们在潜在变量分布的假设上有所不同。当 $F$ 为标准 logistic 分布函数时,所得模型称为 logistic 有序模型:

#eqn(none)[$ p_(i c) = F (gamma_c + bold(x)_i^("T") bold(beta)) - F (gamma_(c - 1) + bold(x)_i^("T") bold(beta)) \, thin c = 1 \, dots.h \, C \, $]

其中 $F(z) = frac(1, 1 + exp(-z))$。当 $F$ 为标准正态分布函数时,所得模型称为有序 probit 模型:

#eqn(none)[$ p_(i c) = F (gamma_c + bold(x)_i^("T") bold(beta)) - F (gamma_(c - 1) + bold(x)_i^("T") bold(beta)) \, thin c = 1 \, dots.h \, C \, $]

其中 $F(z) = integral_(- infinity)^z 1 / sqrt(2 pi) exp(-u^2 / 2) dif u$。当响应值只取两个值时,模型(7.1)简化为二元回归模型:在第一种情况下它更常被称为 logistic 回归,而在第二种情况下称为 probit 回归模型。因此,即使在贝叶斯框架下,logistic 回归或 probit 回归也是有序回归的特殊情形;正因如此,本章中将要描述的有序回归贝叶斯框架,在只需估计一个阈值参数 $(gamma_1)$ 时,或者等价地将其设为 0 并在待估系数向量中加入截距参数 $(beta_0)$,即 $bold(beta) = (beta_0, beta_1, dots, beta_p)^T$ 时,就简化为 logistic 或 probit 回归。在接下来的模型推导中,我们将集中在 probit 有序回归模型上。

有序回归的贝叶斯指定与第 6 章描述的线性模型非常相似,并假设参数向量 $bold(theta) = (bold(beta)^T, bold(gamma)^T, sigma_beta^2)^T$ 具有以下先验分布:

#eqn(none)[$ f (bold(theta)) prop 1 / (sigma_beta^2)^(p / 2) exp ([- frac(1, 2 sigma_beta^2) bold(beta)^("T") bold(beta)]) frac((S_beta / 2)^(v_beta / 2), Gamma (v_beta / 2) (sigma_beta^2)^(1 + v_beta / 2)) exp (- frac(S_beta, 2 sigma_beta^2)) $]

也就是说,对阈值参数 $bold(gamma)$ 假设平坦先验,对 $bold(beta)$ 系数向量假设多元正态分布 $bold(beta) | sigma_beta^2 tilde.op N_p (bold(0), sigma_beta^2 bold(I)_p)$,对 $sigma_beta^2$ 假设尺度逆卡方分布。从现在起,本章将此模型称为 BRR,以类比贝叶斯线性回归以及它在 BGLR R 包中的实现方式。与基因组线性回归模型类似,参数向量的后验分布没有已知形式,使用 Gibbs 抽样器探索;因此下面描述 Albert 和 Chib(1993)提出的 Gibbs 抽样方法。为了能够推导完全条件分布,用模型(7.1)表示中的潜变量对参数向量进行增广。

观测向量 $bold(Y) = (Y_1, dots, Y_n)^T$ 与潜变量 $bold(L) = (L_1, dots, L_n)^T$ 在取值 $bold(y) = (y_1, dots, y_n)^T$ 和 $bold(l) = (l_1, dots, l_n)^T$ 处的联合概率密度函数由下式给出

#eqn(none)[$ f (bold(y) \, bold(l) \| bold(beta) \, bold(gamma)) = product_(i = 1)^n f_(L_i) (l_i) I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i)\
 = product_(i = 1)^n exp [- 1 / 2 (l_i + bold(x)_i^("T") bold(beta))^2] I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i)\
 = exp [- 1 / 2 sum_(i = 1)^n (l_i + bold(x)_i^("T") bold(beta))^2] product_(i = 1)^n I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i) \, $]

其中 $I_A$ 是集合 $A$ 的示性函数,$f_(L_i)(l_i)$ 是潜变量的密度函数;在有序 probit 回归模型中,该潜变量对应于均值为 $- bold(x)_i^("T") bold(beta)$、方差为 1 的正态分布。于是,在给定其余参数和潜变量的条件下,$bold(beta)$ 的第 $j$ 个分量 $beta_j$ 的完全条件分布由下式给出

#eqn(none)[$ f (beta_j \| -) prop f (bold(y) \, bold(l) \| bold(beta) \, bold(gamma)) f (bold(beta) \| sigma_beta^2)\
 prop product_(i = 1)^n f_(L_i) (l_i) I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i) f (bold(beta) \| sigma_beta^2)\
 prop exp [- 1 / 2 sum_(i = 1)^n (e_(i j) + x_(i j) beta_j)^2 - frac(1, 2 sigma_beta^2) beta_j^2]\
 prop exp {- frac(1, 2 tilde(sigma)_(beta_j)^2) (beta_j - tilde(beta)_j)^2} \, $]

其中 $e_(i j) = l_i + sum_(k = 1, k eq.not j)^p x_(i k) beta_k$,$bold(l) = (l_1, dots, l_n)^T$,$bold(x)_j = [x_(1 j), dots, x_(n j)]^T$,$bold(e)_j = [e_(1 j), dots, e_(n j)]^T$,$tilde(sigma)_(beta_j)^2 = (sigma_beta^(- 2) + bold(x)_j^("T") bold(x)_j)^(- 1)$,且 $tilde(beta)_j = - tilde(sigma)_(beta_j)^2 (bold(x)_j^("T") bold(e)_j)$。因此,$beta_j$ 的完全条件分布为 $N(tilde(beta)_j, tilde(sigma)_(beta_j)^2)$。

现在,阈值参数 $gamma_c$ 的完全条件分布为

#eqn(none)[$ f (gamma_c \| -) prop f (bold(y) \, bold(l) \| bold(beta) \, bold(gamma))\
 prop product_(i = 1)^n I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i)\
 prop product_(i in {i : y_i = c}) I_((gamma_(c - 1) \, gamma_c)) (l_i) product_(i in {i : y_i = c + 1}) I_((gamma_c \, gamma_(c + 1))) (l_i)\
 prop I_((a_c \, b_c)) (gamma_c) \, $]

其中 $a_c = max {l_i : y_i = c}$,且 $b_c = min {l_i : y_i = c + 1}$。因此,$gamma_c | - tilde.op U(a_c, b_c)$,$c = 1, 2, dots, C - 1$。现在,潜变量的完全条件分布为

#eqn(none)[$ f (bold(l) \| -) prop f (bold(y) \, bold(l) \| bold(beta) \, bold(gamma)) prop product_(i = 1)^n f_(L_i) (l_i) I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i) $]

由此,在给定其余参数的条件下,潜变量是独立的截断正态随机变量,即 $L_i | - tilde.op N(- bold(x)_i^T bold(beta), 1)$,截断于区间 $(gamma_(y_i - 1), gamma_(y_i))$,$i = 1, dots, n$。

$sigma_beta^2$ 的完全条件分布与第 6 章描述的线性回归模型中相同,因此可以通过迭代以下步骤实现探索模型参数后验分布的 Gibbs 抽样器:

#listblock(
  [1.], [(1.) 初始化参数:$beta_j = beta_(j 0)$,$j = 1, dots, p$;$gamma_c = gamma_(c 0)$,$c = 1, dots, C - 1$;$l_i = l_(i 0)$,$i = 1, dots, n$;以及 $sigma_beta^2 = sigma_(beta 0)^2$。],
  [2.], [(2.) 对每个 $i = 1, dots, n$,从截断于 $(gamma_(y_i - 1), gamma_(y_i))$ 的正态分布 $N(- bold(x)_i^("T") bold(beta), 1)$ 中模拟 $l_i$。],
  [3.], [(3.) 对每个 $j = 1, dots, p$,从 $beta_j$ 的完全条件分布中模拟,即从 $N(tilde(beta)_j, tilde(sigma)_(beta_j)^2)$ 中模拟,其中 $tilde(sigma)_(beta_j)^2 = (sigma_beta^(- 2) + bold(x)_j^("T") bold(x)_j)^(- 1)$,且 $tilde(beta)_j = - tilde(sigma)_(beta_j)^2 (bold(x)_j^("T") bold(e)_j)$。],
  [4.], [(4.) 对每个 $c = 1, 2, dots, C - 1$,从 $gamma_c$ 的完全条件分布中模拟,$gamma_c | - tilde.op U(a_c, b_c)$,其中 $a_c = max {l_i : y_i = c}$,且 $b_c = min {l_i : y_i = c + 1}$。],
  [5.], [(5.) 从参数为 $tilde(v)_beta = v_beta + p$、$tilde(S)_beta = S_beta + bold(beta)^("T") bold(beta)$ 的尺度逆卡方分布中模拟 $sigma_beta^2$,即从 $chi^(- 2)(tilde(v)_beta, tilde(S)_beta)$ 中模拟。],
  [6.], [(6.) 重复 1–5,直到达到预热期和所需样本量。],
)

BGLR R 包中实现了类似的 Gibbs 抽样器,其超参数的设定方式与第 6 章描述的线性回归模型类似。当未指定超参数 $S_beta$ 和 $v_beta$ 时,默认情况下 BGLR 赋值 $v_beta = 5$,并给 $S_beta$ 赋值使得 $sigma_beta^2$ 的先验众数 $(chi^(- 2)(v_beta, S_beta))$ 等于潜变量"总方差"的一半(Pérez and de los Campos 2014)。该模型的实现可以通过取方差分量参数的固定值 $sigma_(0 beta)^2$ 来完成:选择非常大的自由度参数 $(v_beta = 10^(10))$ 并取尺度参数 $S_beta = sigma_(0 beta)^2 (v_beta + 2)$。

用 BGLR 实现该模型的基本 R 代码如下:

```
ETA = list( list( X=X, model=‘BRR’ ) )
A = BGLR(y=y, response_type='ordinal', ETA=ETA, nIter = 1e4, burnIn = 1e3)
Probs = A$Probs
```

其中预测项在 `ETA` 中指定:参数 `X` 指定设计矩阵,而参数 `model` 描述模型参数的先验。响应变量向量由 `y` 给出,有序模型在 `response_type` 参数中指定。最后一行提取每个类别概率的后验均值,可用于在比较模型时给出特定指标的估计,或用于评估该模型的性能(稍后解释)。该有序模型的一个应用见 Montesinos-López 等(2015a)。

与第 6 章的线性回归模型类似,当基因组预测中使用的标记数相对于观测数非常大时 $(p >> n)$,可以通过模拟遗传向量效应 $bold(b) = (b_1, dots, b_n)^T$(其中 $b_i = bold(x)_i^("T") bold(beta)$,$i = 1, dots, n$)而不是 $bold(beta)$,来降低待探索后验分布的维数($bold(theta)$ 中参数个数 $p + c - 1 + 1$)。由于 $bold(beta) | sigma_beta^2 tilde.op N_p (bold(0), sigma_beta^2 bold(I)_p)$,诱导出的 $bold(b) = (b_1, dots, b_n)^T$ 的分布为 $bold(b) | sigma_g^2 tilde.op N_n (bold(0), sigma_g^2 bold(G))$,其中 $sigma_g^2 = p sigma_beta^2$,且 $bold(G) = 1 / p bold(X)^("T") bold(X)$。在此基础上,假设 $sigma_g^2$ 具有尺度逆卡方先验 $sigma_g^2 tilde.op chi^(- 2)(v_g, S_g)$,阈值参数 $(gamma)$ 具有平坦先验,则模型(7.1)的有序 probit GBLUP 贝叶斯回归模型设定为

#eqn("7.2")[$ p_(i c) = P (Y_i = c) = Phi (gamma_c + b_i) - Phi (gamma_(c - 1) + b_i) \, thin c = 1 \, dots.h \, C \, $]

其中现在 $L_i = - b_i + epsilon_i$ 是潜在变量,$Phi$ 是标准正态累积分布函数。用矩阵形式,潜在变量的模型可以指定为 $bold(L) = bold(b) + bold(epsilon)$,其中 $bold(L) = (L_1, dots, L_n)^T$,且 $bold(epsilon) tilde.op N_n (bold(0), bold(I)_n)$。该模型参数后验的 Gibbs 抽样器可以像模型(7.1)那样获得。实际上,$bold(b)$ 的完全条件密度由下式给出

#eqn(none)[$ f (bold(b) \| -) prop f (bold(y) \, bold(l) \| bold(b) \, bold(gamma)) f (bold(b) \| sigma_g^2)\
 prop product_(i = 1)^n f_(L_i) (l_i) I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i) f (bold(b) \| sigma_g^2)\
 prop exp [- 1 / 2 (bold(l) + bold(b))^("T") (bold(l) + bold(b)) - frac(1, 2 sigma_g^2) bold(b)^("T") bold(G)^(- 1) bold(b)]\
 prop exp [- 1 / 2 (bold(b) - tilde(bold(b)))^("T") tilde(bold(Sigma))_b (bold(b) - tilde(bold(b)))] \, $]

其中 $tilde(bold(Sigma))_b = (sigma_g^(- 2) bold(G)^(- 1) + bold(I)_n)^(- 1)$,且 $tilde(bold(b)) = - tilde(bold(Sigma))_b bold(l)$。因此,$bold(b)$ 的完全条件分布为 $N_n (tilde(bold(b)), tilde(bold(Sigma))_b)$。于是,可以通过迭代以下步骤完成该模型的 Gibbs 抽样器探索:

#listblock(
  [1.], [(1.) 初始化参数:$b_i = b_(i 0)$,$i = 1, dots, n$;$gamma_c = gamma_(c 0)$,$c = 1, dots, C - 1$;$l_i = l_(i 0)$,$i = 1, dots, n$;以及 $sigma_beta^2 = sigma_(beta 0)^2$。],
  [2.], [(2.) 对每个 $i = 1, dots, n$,从截断于 $(gamma_(y_i - 1), gamma_(y_i))$ 的正态分布 $N(- bold(x)_i^("T") bold(beta), 1)$ 中模拟 $l_i$。],
  [3.], [(3.) 从 $N_n (tilde(bold(b)), tilde(bold(Sigma))_b)$ 中模拟 $bold(b)$,其中 $tilde(bold(Sigma))_b = (sigma_g^(- 2) bold(G)^(- 1) + bold(I)_n)^(- 1)$,且 $tilde(bold(b)) = - tilde(bold(Sigma))_b bold(l)$。],
  [4.], [(4.) 对每个 $c = 1, 2, dots, C - 1$,从 $gamma_c$ 的完全条件分布中模拟,$gamma_c | - tilde.op U(a_c, b_c)$,其中 $a_c = max {l_i : y_i = c}$,且 $b_c = min {l_i : y_i = c + 1}$。],
  [5.], [(5.) 从参数为 $tilde(v)_g = v_g + n$、$tilde(S)_g = S_g + bold(b)^("T") bold(b)$ 的尺度逆卡方分布中模拟 $sigma_g^2$,即从 $chi^(- 2)(tilde(v)_g, tilde(S)_g)$ 中模拟。],
  [6.], [(6.) 重复 1–5,直到达到预热期和所需样本量。],
)

该模型也可以用 BGLR 包实现:

```
ETA = list( list( K=G, model=‘RKHS’ ) )
A = BGLR(y=y, response_type='ordinal', ETA=ETA, nIter = 1e4, burnIn = 1e3)
Probs = A$Probs
```

这里不再指定设计矩阵及相应回归系数的先验模型,而是给出基因组关系矩阵 $bold(G)$,相应的模型为 RKHS;当品系之间可获得其他类型信息(例如系谱关系矩阵)时也可以使用它。

与贝叶斯线性回归模型一样,通过为 $bold(beta)$ 系数采用不同的先验模型(例如 `FIXED`、BayesA、BayesB、BayesC 或 BL),可以获得 BRR 模型的其他变体。各回归系数先验模型的细节见第 6 章。实际上,用于实现这些有序模型中每个模型的 Gibbs 抽样器的完全条件分布与相应的贝叶斯线性回归模型相同,只是不需要随机误差方差分量的完全条件分布,而是增加了两个完全条件分布(针对阈值参数和潜变量);现在潜变量将扮演贝叶斯线性回归中响应值的角色。这些模型也可以在 BGLR 包中实现。

例如,对于带有 BayesA 先验的有序模型(7.1)(见第 6 章),可以按照以下步骤进行 Gibbs 抽样器实现:

#listblock(
  [1.], [(1.) 初始化参数:$beta_j = beta_(j 0)$,$j = 1, dots, p$;$gamma_c = gamma_(c 0)$,$c = 1, dots, C - 1$;$l_i = l_(i 0)$,$i = 1, dots, n$;以及 $sigma_beta^2 = sigma_(beta 0)^2$。],
  [2.], [(2.) 对每个 $i = 1, dots, n$,从截断于 $(gamma_(y_i - 1), gamma_(y_i))$ 的正态分布 $N(- bold(x)_i^("T") bold(beta), 1)$ 中模拟 $l_i$。],
  [3.], [(3.) 对每个 $j = 1, dots, p$,从 $beta_j$ 的完全条件分布中模拟,即从 $N(tilde(beta)_j, tilde(sigma)_(beta_j)^2)$ 中模拟,其中 $tilde(sigma)_(beta_j)^2 = (sigma_(beta_j)^(- 2) + bold(x)_j^("T") bold(x)_j)^(- 1)$,且 $tilde(beta)_j = tilde(sigma)_(beta_j)^2 (bold(x)_j^("T") bold(e)_j)$。],
  [4.], [(4.) 对每个 $c = 1, 2, dots, C - 1$,从 $gamma_c$ 的完全条件分布中模拟,$gamma_c | - tilde.op U(a_c, b_c)$,其中 $a_c = max {l_i : y_i = c}$,且 $b_c = min {l_i : y_i = c + 1}$。],
  [5.], [(5.) 从每个 $sigma_(beta_j)^2$ 的完全条件分布中模拟,其中 $tilde(v)_(beta_j) = v_beta + 1$,尺度参数 $tilde(S)_(beta_j) = S_beta + beta_j^2$,$bold(sigma)_(-j)^2$ 是向量 $bold(sigma)_beta^2 = (sigma_(beta_1)^2, dots, sigma_(beta_p)^2)$ 去掉第 $j$ 个元素后的向量:
#eqn(none)[$ sigma_(beta_j)^2 divides bold(gamma) \, bold(l) \, bold(beta)_0 \, bold(sigma)_(- j)^2 \, S_beta \, tilde.op chi_(tilde(v)_j \, S^tilde.op_beta_j)^(- 2) \, $]],
  [6.], [(6.) 从 $S_beta$ 的完全条件分布中模拟,它对应于速率参数 $tilde(r) = r + 1 / 2 sum_(j = 1)^p 1 / sigma_(beta_j)^2$、形状参数 $tilde(s) = s + frac(p v_beta, 2)$ 的 gamma 分布的核,因此 $S_beta | - tilde.op "Gamma"(tilde(r), tilde(s))$:
#eqn(none)[$ f (S_beta \| -) prop [product_(j = 1)^p f (sigma_(beta_j)^2 \| S_beta med)] f (S_beta)\
 prop product_(j = 1)^p [frac((S_beta / 2)^(v_beta / 2), Gamma (v_beta / 2) (sigma_(beta_j)^2)^(1 + v_beta / 2)) exp (- frac(S_beta, 2 sigma_(beta_j)^2))] S_beta^(s - 1) exp (- r S_beta)\
 prop S_beta^(s + frac(p v_beta, 2) - 1) exp [- (r + 1 / 2 sum_(j = 1)^p 1 / sigma_(beta j)^2) S_beta] $]],
  [7.], [(7.) 根据希望模拟的参数向量 $(bold(beta)^("T"), bold(sigma)_beta^2, bold(gamma)^("T"))$ 的取值数量,重复步骤 2–6。],
)

在 BGLR 中对有序响应变量实现 BayesA 的方法如下:

```
ETA = list( list( X=X, model=‘BayesA’ ) )
A = BGLR(y=y, response_type='ordinal', ETA=ETA, nIter = 1e4, burnIn = 1e3)
Probs = A$Probs
```

其他贝叶斯有序回归模型(BayesB、BayesC 和 BL)在 BGLR 中的实现只需在 `ETA` 中替换相应模型,如前所述;各先验模型之间的细节和差异见第 6 章。

=== 7.2.1　说明性示例

=== 示例 1:BRR 与 GBLUP

为了说明这些模型如何工作以及如何实现它们,这里使用一个玩具数据集:响应为具有五个水平的有序变量,由种植在三个环境中的 50 个品系组成(共 150 个观测),并具有每个品系 1000 个标记的基因型信息。为了评估所描述模型(BRR、BayesA、GBLUP、BayesB、BayesC 和 BL)的性能,在交叉验证策略中使用 10 次随机划分,其中完整数据集的 80% 用于训练模型,其余用于以 Brier 得分(BS)和正确分类病例比例(PCCC)衡量模型。

使用 BGLR R 包实现了六个模型,预热期为 1000,迭代 10,000 次,并使用先验分布的默认超参数。结果见表 7.1,我们可以看到所有模型在 Brier 得分指标上的性能相似,而在使用正确分类病例比例(PCCC)时,所有模型性能相似但较差。对于 BRR 模型,在 10 次划分中只有 4 次的 PCCC 值略大于或等于随机分配可得到的值 $(1 / 5)$;对于 GBLUP 模型,这在 10 次划分中发生了 3 次。其余模型也得到类似行为。平均而言,BRR、GBLUP、BayesA、BayesB、BayesC 和 Bayes Lasso(BL)模型的 PCCC 值分别为 0.1566、0.1466、0.15、0.1466、0.1533 和 0.1433。

#tabx("7.1", [在 10 次随机划分(总数据集的 80% 用于训练,其余用于测试)下的 Brier 得分(BS)和正确分类病例比例(PCCC):模型(7.1)采用不同的标记系数先验模型——有序贝叶斯岭回归模型(BRR)、BayesA、BayesB、BayesC 和 BL(模型(7.1));以及有序 GBLUP 回归模型(7.2)], {
table(columns: (1.47fr, 1.58fr, 1.58fr, 1.58fr, 1.58fr, 1.58fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[BRR]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[GBLUP]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[BayesA]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.3957],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[0.3937],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[0.3923],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.3891],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3884],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3896],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3977],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3944],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3935],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.4168],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[0.4154],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[0.4131],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.4079],
  table.cell(align: left + horizon)[0.0667],
  table.cell(align: left + horizon)[0.3991],
  table.cell(align: left + horizon)[0.0667],
  table.cell(align: left + horizon)[0.4013],
  table.cell(align: left + horizon)[0.0667],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.4068],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[0.4038],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[0.4074],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.4342],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[0.4258],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[0.4298],
  table.cell(align: left + horizon)[0.0667],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.3867],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3845],
  table.cell(align: left + horizon)[0.1667],
  table.cell(align: left + horizon)[0.3858],
  table.cell(align: left + horizon)[0.1667],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.4145],
  table.cell(align: left + horizon)[0.1667],
  table.cell(align: left + horizon)[0.4171],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[0.4183],
  table.cell(align: left + horizon)[0.1000],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.3875],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3862],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3866],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.4036 (0.01)],
  table.cell(align: left + horizon)[0.1566 (0.05)],
  table.cell(align: left + horizon)[0.4008 (0.01)],
  table.cell(align: left + horizon)[0.1466 (0.05)],
  table.cell(align: left + horizon)[0.4017 (0.01)],
  table.cell(align: left + horizon)[0.15 (0.06)],
)
}, size: 7.8pt, long: false)

重现表 7.1 结果的 R 代码见附录 1。

在一些应用中,还可以获得额外信息,例如进行试验的地点(位置)、环境协变量等,可以利用这些信息来提高预测性能。

考虑环境效应和环境—标记互作的模型(7.1)的一个扩展由下式给出

#eqn("7.3")[$ p_(i c) = P (Y_i = c) = F (gamma_c - eta_i) - F (gamma_(c - 1) - eta_i) \, c = 1 \, dots.h \, C \, $]

其中预测项 $eta_i = bold(x)_(E i)^("T") bold(beta)_E + bold(x)_i^("T") bold(beta) + bold(x)_(E M i)^T bold(beta)_(E M)$,除第二项中的标记效应 $(bold(x)_i^("T") bold(beta))$ 外,还分别包含环境效应和环境—标记互作效应。在潜变量表示中,该模型等价地表达为

#eqn(none)[$ P (Y_i = c) = P (gamma_(c - 1) lt.eq L_i lt.eq gamma_c) \, c = 1 \, dots.h \, C \, $]

其中 $bold(L) = (L_1, dots, L_n)^T = bold(X)_E bold(beta)_E + bold(X) bold(beta) + bold(X)_(E M) bold(beta)_(E M) + bold(epsilon)$ 是所有观测的潜在随机变量向量,$bold(epsilon) tilde.op N_n (bold(0), bold(I)_n)$ 是随机误差向量,$bold(X)_E$、$bold(X)$ 和 $bold(X)_(E M)$ 分别是环境、标记和环境—标记互作的设计矩阵,而 $bold(beta)_E$ 和 $bold(beta)_(E M)$ 分别是环境效应和互作效应的向量,其先验分布可以像对 $bold(beta)$ 所做的那样指定。事实上,用 BGLR 函数也可以实现所有这些扩展,因为它允许使用这里包含的若干先验中的任意一个:`FIXED`、BRR、BayesA、BayesB、BayesC 和 BL。例如,用环境效应的平坦先验(`FIXED`)、标记效应和环境—标记互作效应的 BRR 先验来实现模型(7.3)的基本 BGLR 代码如下:

```
X = scale(X)
#Environment matrix design
XE = model.matrix(~Env,data=dat_F)[,-1]
#Environment-marker interaction matrix design
XEM = model.matrix(~0+X:Env,data=dat_F)
ETA = list(list(X=XE, model='FIXED'), list(X=X, model='BRR'),
  list(X=XEM, model='BRR'))#Predictor
A = BGLR(y=y,response_type='ordinal',ETA=ETA, nIter = 1e4,burnIn = 1e3,verbose = FALSE)
Probs = A$probs
```

其中 `dat_F` 是包含数据收集全部信息的数据文件(`GID`:品系或个体;`Env`:环境;`y`:性状的响应变量)。通过替换预测项三个分量中每个的 `model` 参数,即可获得其他所需的标记系数先验模型。例如,对于标记效应的 BayesA 先验模型,在第二个子列表中必须使用 `model='BayesA'`。

模型(7.1)在 GBLUP 设定下加上基因型效应和环境 × 基因型互作效应后的潜在随机向量形式为

#eqn("7.4")[$ bold(L) = bold(X)_E bold(beta)_E + bold(Z)_L bold(g) + bold(Z)_(L E) bold(g E) + bold(epsilon.alt) $]

这类似于第 6 章的模型(6.7),其中 $bold(Z)_L$ 和 $bold(Z)_(L E)$ 分别是基因型和环境 × 基因型互作效应的关联矩阵,$bold(g)$ 和 $bold(g E)$ 是相应的随机效应,其分布分别为 $N_J (bold(0), sigma_g^2 bold(G))$ 和 $N_J (bold(0), sigma_(g E)^2 (bold(I)_I times.o bold(G)))$,其中 $J$ 是数据集中不同品系的数量。该模型可以用 BGLR 包按如下方式训练:

```
I = length(unique(dat_F$Env))
XE = model.matrix(~0+Env,data=dat_F)[,-1]
Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
K_L = Z_L %*%G%*%t(Z_L)
Z_LE = model.matrix(~0+GID:Env,data=dat_F,
  xlev = list(GID=unique(dat_F$GID),Env = unique(dat_F$Env)))
K_LE = Z_LE%*%kronecker(diag(I),G)%*%t(Z_LE)
ETA = list( list(model='FIXED',X=XE),
  list( model = ‘RHKS’, K = K_L )),
  list(model='RKHS',K=K_LE )
A = BGLR(y, response_type = “ordinal”, ETA = ETA, nIter = 1e4, burnIn = 1e3)
Probs = A$Probs
```

其中 `dat_F` 同前,即包含数据收集全部信息的数据文件。当有其他类型的协变量(例如环境协变量)可用时,也可以进行类似的指定。

=== 示例 2:环境 + 标记 + 标记 × 环境互作

本示例说明如何拟合模型(7.3)和(7.4)并将其用于预测。这里使用与示例 1 相同的数据集,但现在预测项中包含了环境和环境 × 标记效应。对于模型(7.3),为环境效应分配平坦先验(`FIXED`,均值为 0、方差非常大 $(10^(10))$ 的正态分布),并为标记效应及标记 × 环境互作效应分配 BRR、BayesA、BayesB、BayesC 或 BL 先验模型之一。对于模型(7.4),为环境效应分配平坦先验。性能评估使用与示例 1 相同的 10 次随机划分,其中完整数据集的 80% 用于训练模型,其余用于测试,并计算 Brier 得分(BS)和正确分类比例(PCCC)指标。

结果见表 7.2。它们表明这些模型的预测性能优于示例 1 中仅考虑标记效应所拟合的模型(见表 7.1)。然而,在 Brier 得分下这种改善只是略好一些,因为跨所有 10 次划分的平均 BS 的降低分别为 BRR、GBLUP、BayesA、BayesB、BayesC 和 BL 的 1.55%、3.74%、0.96%、0.83%、1.41% 和 1.32%。使用 PCCC 标准获得了更显著的改善:现在所有模型在大约 10 次划分中的 8 次里,该指标的值大于仅由随机机会得到的值。实际上,跨 10 次划分的平均值对于 BRR、GBLUP、BayesA、BayesB、BayesC 和 BL 分别为 0.27、0.28、0.28、0.27、0.28 和 0.27。这表明这些模型相对于仅考虑标记效应或基因组效应的对应模型分别提高了 74.47%、90.90%、86.67%、86.36%、80.43% 和 86.05%。因此,GBLUP 模型在两个指标下都观察到更大的改善,但最终所有模型的性能几乎无法区分,只是 GBLUP 模型在运行时间上具有优势。这些问题在第 5 章和第 6 章中已经指出。当标记数大于观测数时,这种差异甚至更大。

#tabx("7.2", [在 10 次随机划分(总数据集的 80% 用于训练,其余用于测试)下的 Brier 得分(BS)和正确分类病例比例(PCCC):模型(7.3)对标记效应和环境 × 标记互作采用不同先验模型——BRR、BayesA、BayesB、BayesC 和 BL;以及有序 GBLUP 回归模型(7.4)], {
table(columns: (1.47fr, 1.58fr, 1.58fr, 1.58fr, 1.37fr, 1.58fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[BRR]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[GBLUP]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[BayesA]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.3942],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3721],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[0.3925],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.3872],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3881],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.3871],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.4081],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.4019],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.4054],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.4428],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[0.4375],
  table.cell(align: left + horizon)[0.0667],
  table.cell(align: left + horizon)[0.4448],
  table.cell(align: left + horizon)[0.1667],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.3853],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.3602],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3837],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.3905],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[0.3681],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3899],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.3995],
  table.cell(align: left + horizon)[0.1333],
  table.cell(align: left + horizon)[0.3849],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.4007],
  table.cell(align: left + horizon)[0.1667],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.3737],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3690],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3816],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.3999],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3893],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3989],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.3937],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3925],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[0.3953],
  table.cell(align: left + horizon)[0.4000],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.3975 (0.01)],
  table.cell(align: left + horizon)[0.2733 (0.07)],
  table.cell(align: left + horizon)[0.3863 (0.02)],
  table.cell(align: left + horizon)[0.28 (0.09)],
  table.cell(align: left + horizon)[0.3979 (0.01)],
  table.cell(align: left + horizon)[0.28 (0.08)],
)
}, size: 7.8pt, long: false)

=== 示例 3:二元性状

本示例使用 EYT Toy 数据集,由 40 个品系、四个环境(Bed5IR、EHT、Flat5IR 和 LHT)以及基于株高的二元响应变量(0 = 低,1 = 高)组成。本示例中没有标记信息,只有这 40 个品系的基因组关系矩阵。因此,只拟合(7.3)和(7.4)中的模型(M3 和 M4),并使用交叉验证评估这些模型的预测性能。此外,在该比较中加入模型(M5)(7.5),但不含品系 × 环境互作效应,即在线性预测项中只考虑环境效应和遗传效应:

#eqn("7.5")[$ bold(L) = bold(X)_E bold(beta)_E + bold(Z)_L bold(g) + bold(epsilon.alt) $]

结果在表 7.3 中给出,列出了随机 CV 策略每个划分中获得的 BS 和 PCCC 指标。由此可以看出,两个指标下的最佳性能都由只考虑遗传效应的模型(M3;(7.3))获得。平均而言,模型 M4 和 M5 的 BS 性能分别比模型 M3 的相应性能差 24.02% 和 19.79%,而模型 M3 跨 10 次划分的平均在 PCCC 方面相对于模型 M4 和 M5 分别提高了 21.57% 和 19.19%。最后两个模型之间的差异很小:第一个模型的平均 BS 值比第二个高 2.01%,而第二个模型的 PCCC 比第一个高 0.50%。重现这些结果的 R 代码见附录 3。

#tabx("7.3", [在 10 次随机划分(总数据集的 80% 用于训练,其余用于测试)下的 Brier 得分(BS)和正确分类病例比例(PCCC):模型(7.3)、(7.4)和(7.5)对环境效应采用平坦先验], {
table(columns: (1.47fr, 1.47fr, 1.58fr, 1.58fr, 1.47fr, 1.58fr, 1.47fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M3]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M4]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M5]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.1841],
  table.cell(align: left + horizon)[0.8438],
  table.cell(align: left + horizon)[0.2250],
  table.cell(align: left + horizon)[0.7500],
  table.cell(align: left + horizon)[0.2166],
  table.cell(align: left + horizon)[0.7813],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.1580],
  table.cell(align: left + horizon)[0.8438],
  table.cell(align: left + horizon)[0.2307],
  table.cell(align: left + horizon)[0.5938],
  table.cell(align: left + horizon)[0.2221],
  table.cell(align: left + horizon)[0.7188],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.1960],
  table.cell(align: left + horizon)[0.7813],
  table.cell(align: left + horizon)[0.2357],
  table.cell(align: left + horizon)[0.6563],
  table.cell(align: left + horizon)[0.2308],
  table.cell(align: left + horizon)[0.6563],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.2261],
  table.cell(align: left + horizon)[0.7188],
  table.cell(align: left + horizon)[0.2119],
  table.cell(align: left + horizon)[0.6875],
  table.cell(align: left + horizon)[0.2102],
  table.cell(align: left + horizon)[0.6563],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.2108],
  table.cell(align: left + horizon)[0.6250],
  table.cell(align: left + horizon)[0.3275],
  table.cell(align: left + horizon)[0.4063],
  table.cell(align: left + horizon)[0.3174],
  table.cell(align: left + horizon)[0.4063],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.2070],
  table.cell(align: left + horizon)[0.7188],
  table.cell(align: left + horizon)[0.2280],
  table.cell(align: left + horizon)[0.6563],
  table.cell(align: left + horizon)[0.2242],
  table.cell(align: left + horizon)[0.6250],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.2094],
  table.cell(align: left + horizon)[0.6563],
  table.cell(align: left + horizon)[0.2261],
  table.cell(align: left + horizon)[0.6250],
  table.cell(align: left + horizon)[0.2248],
  table.cell(align: left + horizon)[0.5938],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.1864],
  table.cell(align: left + horizon)[0.7500],
  table.cell(align: left + horizon)[0.2322],
  table.cell(align: left + horizon)[0.7188],
  table.cell(align: left + horizon)[0.2293],
  table.cell(align: left + horizon)[0.6875],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.1813],
  table.cell(align: left + horizon)[0.7813],
  table.cell(align: left + horizon)[0.2643],
  table.cell(align: left + horizon)[0.5000],
  table.cell(align: left + horizon)[0.2561],
  table.cell(align: left + horizon)[0.5313],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.2310],
  table.cell(align: left + horizon)[0.6563],
  table.cell(align: left + horizon)[0.2865],
  table.cell(align: left + horizon)[0.5625],
  table.cell(align: left + horizon)[0.2878],
  table.cell(align: left + horizon)[0.5313],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.199 (0.02)],
  table.cell(align: left + horizon)[0.7375 (0.07)],
  table.cell(align: left + horizon)[0.2468 (0.03)],
  table.cell(align: left + horizon)[0.6156 (0.1)],
  table.cell(align: left + horizon)[0.2419 (0.03)],
  table.cell(align: left + horizon)[0.6187 (0.1)],
)
}, size: 7.8pt, long: false)

== 7.3　有序 Logistic 回归

如本章开头所述,有序 logistic 模型由模型(7.1)给出,但 $F$ 为累积 logistic 分布。同样,与有序 probit 回归模型一样,参数的后验分布不易模拟,需要数值方法。这里我们描述 Montesinos-López 等(2015b)提出的 Gibbs 抽样器;除了模型(7.1)表示中的潜变量 $L_i$ 外,参数向量还用 Pólya-Gamma 潜在随机变量进行增广。

利用 Polson 等(2013)提出的以下恒等式:

#eqn(none)[$ [exp (eta)]^a / [1 + exp (eta)]^b = 2^(- b) exp (k eta) integral_0^oo exp (- eta^2 / 2 omega) f_omega (omega \; b \, 0) d omega \, $]

其中 $k = a - b / 2$,$f_omega (omega; b, 0)$ 是参数为 $b$ 和 $d = 0$ 的 Pólya-Gamma 随机变量 $omega$ 的密度 $(omega tilde.op "PG"(b, d)$,详见 Polson et al. 2013),观测向量 $bold(Y) = (Y_1, dots, Y_n)^T$ 与潜变量 $bold(L) = (L_1, dots, L_n)^T$ 的联合分布可以表达为

#eqn(none)[$ f (bold(y) \, bold(l) \| bold(beta) \, bold(gamma)) = product_(i = 1)^n f_(L_i) (l_i) I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i)\
 = product_(i = 1)^n frac(exp (- l_i - eta_i), [1 + exp (- l_i - eta_i)]^2) I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i)\
 prop product_(i = 1)^n [integral_0^oo exp (- (l_i + eta_i)^2 / 2 omega_i) f_(omega_i) (omega_i \; 2 \, 0) d omega_i] I_((gamma_(y_i - 1) \, gamma_(y_i))) (l_i) \, $]

其中 $eta_i = bold(x)_i^("T") bold(beta)$,且 $omega_1, dots, omega_n$ 是具有相同 Pólya-Gamma 分布(参数 $b = 2$ 和 $d = 0$)的独立随机变量。

现在,Montesinos-López 等(2015b)发展的贝叶斯设定假设与有序 probit 模型(BRR 先验模型)相同的先验,只是现在对阈值参数向量 $bold(gamma)$ 采用 Sorensen 等(1995)提出的先验分布,即 $(gamma_L, gamma_U)$ 上均匀分布的容量为 $C - 1$ 的随机样本的次序统计量分布:

#eqn(none)[$ f (bold(gamma)) = (C - 1) ! (frac(1, gamma_U - gamma_L))^(C - 1) I_({bold(gamma) in bold(S)_gamma}) \, $]

其中 $bold(S)_gamma = {(gamma_1, dots, gamma_(C - 1)) : gamma_L < gamma_1 < gamma_2 < dots < gamma_(C - 1) < gamma_U}$。

然后,在给定其余参数(包括潜在的 Pólya-Gamma 随机变量 $bold(omega) = (omega_1, dots, omega_n)^T$)的条件下,$gamma_c$ 的完全条件分布由下式给出

$f (gamma_c | -) prop f (bold(y), bold(l), bold(omega) | bold(beta), bold(gamma)) f (bold(gamma)) prop product_(i = 1)^n I_((gamma_(y_i - 1), gamma_(y_i))) (l_i) (C - 1)! (frac(1, gamma_U - gamma_L))^(C - 1) I_(bold(S)_gamma) (bold(gamma)) prop I_((a_c, b_c)) (gamma_c)$

其中 $f(bold(y), bold(l), bold(omega) | bold(beta), bold(gamma))$ 是观测与潜在随机变量向量 $bold(L)$、$bold(omega)$ 的联合密度,$a_c = max {gamma_(c - 1), max {l_i : y_i = c}}$,且 $b_c = min {gamma_(c + 1), min {l_i : y_i = c + 1}}$。因此,阈值参数的完全条件分布也是均匀分布,$gamma_c | - tilde.op U(a_c, b_c)$,$c = 1, 2, dots, C - 1$。

现在,$beta_j$($bold(beta)$ 的第 $j$ 个元素)的条件分布由下式给出

#eqn(none)[$ f (beta_j \| sigma_beta^2 \, bold(gamma) \, bold(L) \, bold(omega)) prop f (bold(y) \, bold(l) \, bold(omega) \| bold(beta) \, bold(gamma)) f (bold(beta) \| sigma_beta^2)\
 prop exp [- 1 / 2 sum_i^n omega_i (l_i + eta_i)^2 / 2 - frac(1, 2 sigma_beta^2) beta_j^2]\
 prop exp [- 1 / 2 sum_i^n omega_i (e_(i j) + x_(i j) beta_j)^2 / 2 - frac(1, 2 sigma_beta^2) beta_j^2]\
 prop exp {- frac(1, 2 tilde(sigma)_(beta_j)^2) (beta_j - tilde(beta)_j)^2} \, $]

其中 $e_(i j) = l_i + sum_(k = 1, k eq.not j)^p x_(i k) beta_k$,$bold(e)_j = [e_(1 j), dots, e_(n j)]^T$,$bold(x)_j = [x_(1 j), dots, x_(n j)]^T$,$tilde(sigma)_(beta_j)^2 = (sigma_beta^(- 2) + sum_(i = 1)^n omega_i x_(i j)^2)^(- 1)$,且 $tilde(beta)_j = - tilde(sigma)_(beta_j)^2 (sum_(i = 1)^n omega_i x_(i j) e_(i j))$。由此,$beta_j$ 的完全条件分布是均值为 $tilde(beta)_j$、方差为 $tilde(sigma)_(beta_j)^2$ 的正态分布。

$sigma_beta^2$ 的完全条件分布与有序 probit 模型得到的相同,$sigma_beta^2 | - tilde.op chi^(- 2)(tilde(v)_beta, tilde(S)_beta)$,其中 $tilde(v)_beta = v_beta + p$,且 $tilde(S)_beta = S_beta + bold(beta)^T bold(beta)$。类似地,对于潜变量 $L_i (i = 1, dots, n)$,可以看出其完全条件分布也是在 $(gamma_(y_i - 1), gamma_(y_i))$ 上的截断正态分布,但均值参数为 $- bold(x)_i^("T") bold(beta)$、方差为 $1 / omega_i$,即 $L_i | - tilde.op N(- bold(x)_i^("T") bold(beta), omega_i^(- 1))$,截断于 $(gamma_(y_i - 1), gamma_(y_i))$,$i = 1, dots, n$。最后,按照 Polson 等(2013)的式(5),注意 Pólya 随机变量 $bold(omega)$ 的完全联合条件分布可以写为

$f (bold(omega) | -) prop f (bold(y), bold(l), bold(omega) | bold(beta), bold(gamma)) prop product_(i = 1)^n exp (- (l_i + eta_i)^2 \/ 2 omega_i) f_(omega_i) (omega_i; 2, 0) prop product_(i = 1)^n f_(omega_i) (omega_i; 2, l_i + eta_i) .$

由此,在给定 $bold(beta)$、$sigma_beta^2$、$bold(gamma)$ 和 $bold(L)$ 的条件下,$omega_1, dots, omega_n$ 是独立的 Pólya-Gamma 随机变量,参数分别为 $b = 2$ 和 $d = l_i + eta_i$,$i = 1, dots, n$,即 $omega_i | - tilde.op "PG"(2, l_i + eta_i)$,$i = 1, dots, n$。

利用上面推导的完全条件分布,可以用以下步骤完成该有序 logistic 回归模型的 Gibbs 抽样器探索:

#listblock(
  [1], [(1) 初始化参数:$beta_j = beta_(j 0)$,$j = 1, dots, p$;$gamma_c = gamma_(c 0)$,$c = 1, dots, C - 1$;$l_i = l_(i 0)$,$i = 1, dots, n$;以及 $sigma_beta^2 = sigma_(beta 0)^2$。],
  [2.], [(2.) 独立模拟 $omega_1, dots, omega_n$,它们是参数 $b = 2$、$d = l_i + eta_i$ 的 Pólya-Gamma 随机变量,$i = 1, dots, n$。],
  [3.], [(3.) 对每个 $i = 1, dots, n$,从截断于 $(gamma_(y_i - 1), gamma_(y_i))$ 的正态分布 $N(- bold(x)_i^("T") bold(beta), omega_i^(- 1))$ 中模拟 $l_i$。],
  [4.], [(4.) 对每个 $j = 1, dots, p$,从 $beta_j$ 的完全条件分布中模拟,即从 $N(tilde(beta)_j, tilde(sigma)_(beta_j)^2)$ 中模拟,其中 $tilde(sigma)_(beta_j)^2 = (sigma_beta^(- 2) + sum_(i = 1)^n omega_i x_(i j)^2)^(- 1)$,且 $tilde(beta)_j = - tilde(sigma)_(beta_j)^2 (sum_(i = 1)^n omega_i x_(i j) e_(i j))$。],
  [5.], [(5.) 对每个 $c = 1, 2, dots, C - 1$,从 $gamma_c$ 的完全条件分布中模拟,$gamma_c | - tilde.op U(a_c, b_c)$,其中 $a_c = max {gamma_(c - 1), max {l_i : y_i = c}}, b_c = min {gamma_(c + 1), min {l_i : y_i = c + 1}}$。],
  [6.], [(6.) 从参数为 $tilde(v)_beta = v_beta + p$、$tilde(S)_beta = S_beta + bold(beta)^T bold(beta)$ 的尺度逆卡方分布中模拟 $sigma_beta^2$,即从 $chi^(- 2)(tilde(v)_beta, tilde(S)_beta)$ 中模拟。],
  [7.], [(7.) 重复 1–6,直到达到预热期和所需样本量。],
)

通过类似的修改可以获得对应于 $bold(beta)$ 系数其他先验模型(`FIXED`、BayesA、BayesB、BayesC 或 BL;各先验细节见第 6 章)的 Gibbs 抽样器。另外,对于有序 logistic GBLUP 贝叶斯回归模型设定(如同在(7.2)中对有序 probit 模型所做的那样),可以按照以下步骤进行 Gibbs 抽样器实现,这些步骤可直接由上面描述的步骤得到:

#listblock(
  [1.], [(1.) 初始化参数:$b_i = b_(i 0)$,$i = 1, dots, n$;$gamma_c = gamma_(c 0)$,$c = 1, dots, C - 1$;$l_i = l_(i 0)$,$i = 1, dots, n$;以及 $sigma_g^2 = sigma_(g 0)^2$。],
  [2.], [(2.) 独立模拟 $omega_1, dots, omega_n$,它们是参数 $b = 2$、$d = l_i + b_i$ 的 Pólya-Gamma 随机变量,$i = 1, dots, n$。],
  [3.], [(3.) 对每个 $i = 1, dots, n$,从截断于 $(gamma_(y_i - 1), gamma_(y_i))$ 的正态分布 $N(- b_i, omega_i^(- 1))$ 中模拟 $l_i$。],
  [4.], [(4.) 从 $N_n (tilde(bold(b)), tilde(bold(Sigma))_b)$ 中模拟 $bold(b)$,其中 $tilde(bold(Sigma))_b = (sigma_g^(- 2) bold(G)^(- 1) + bold(D)_omega)^(- 1)$,且 $tilde(bold(b)) = - tilde(bold(Sigma))_b bold(D)_omega bold(l)$,其中 $bold(D)_omega = "Diag"(omega_1, dots, omega_n)$。],
  [5.], [(5.) 对每个 $c = 1, 2, dots, C - 1$,从 $gamma_c$ 的完全条件分布中模拟,$gamma_c | - tilde.op U(a_c, b_c)$,其中 $a_c = max {gamma_(c - 1), max {l_i : y_i = c}}, b_c = min {gamma_(c + 1), min {l_i : y_i = c + 1}}$。],
  [6.], [(6.) 从参数为 $tilde(v)_g = v_g + n$、$tilde(S)_g = S_g + bold(b)^T bold(b)$ 的尺度逆卡方分布中模拟 $sigma_g^2$,即从 $chi^(- 2)(tilde(v)_g, tilde(S)_g)$ 中模拟。],
  [7.], [(7.) 重复 1–6,直到达到预热期和所需样本量。],
)

大量经验证据表明,probit 回归模型与 logistic 回归模型的预测性能之间没有很大差异。因此,这里我们只解释了 logistic 框架下有序数据的 Gibbs 抽样器,没有提供示例。此外不提供示例还因为无法在 BGLR 中实现这种 logistic 有序模型。

== 7.4　惩罚多项 Logistic 回归

第 3 章描述的 logistic 回归模型的一个扩展是多项回归模型,它也用于解释或预测具有多于两个类别的名义分类响应变量(没有天然顺序)。例如,一项研究可以调查标记与糖胖病(糖尿病和肥胖、有糖尿病无肥胖、有肥胖无糖尿病、无糖尿病无肥胖)的关联;另一个例子可以是研究年龄组对女性癌症组织学亚型(腺癌、腺鳞癌、其他)的影响,利用社会经济和人口学变量预测选举中四个候选人(C1、C2、C3 和 C4)的偏好等。

多项 logistic 回归模型假设,在给定协变量 $bold(x)_i$ 的条件下,多项响应随机变量 $Y_i$ 取类别 $1, 2, dots, C$ 之一,概率如下:

#eqn("7.6")[$ P (Y_i = c \| bold(x)_i) = frac(exp (beta_(0 c) + bold(x)_i^("T") bold(beta)_c), sum_(l = 1)^C exp (beta_(0 l) + bold(x)_i^("T") bold(beta)_l)) \, c = 1 \, dots.h \, C \, $]

其中 $bold(beta)_c (c = 1, dots, C)$ 是与 $bold(x)$ 具有相同维数的系数向量。

模型(7.6)不是可识别的,因为用参数值 $(beta_(0 c)^(*), bold(beta)_c^(* T)) = (beta_(0 c) + beta_(0 c)^(**), bold(beta)_(0 c)^T + bold(beta)_c^(* * T))$ 计算这些概率 $(c = 1, dots, C)$,其中 $beta_(0 c)^(**)$ 和 $bold(beta)_c^(* *)$ 是任意常数和向量,会得到与用原始参数值 $(beta_(0 c), bold(beta)_c^T)$ 计算时相同的概率。避免这种不可识别性的常见约束是令 $(beta_(0 C), bold(beta)_C^T) = (0, bold(0)^T)$,尽管也可以选择其他 $C - 1$ 个向量中的任意一个。

使用该约束 $(beta_(0 C), bold(beta)_C^T) = (0, bold(0)^T)$,我们可以通过假设协变量向量 $bold(x)_i$ 对每个类别 $c = 1, dots, C - 1$ 相对于类别 $C$(基准类别)的对数"优势"的影响如下(Agresti 2012)来识别模型:

#eqn(none)[$ log (frac(P (Y_i = c \| x), P (Y_i = C \| x))) = beta_(0 c) + bold(x)_i^("T") bold(beta)_c \, thin c = 1 \, dots.h \, C - 1 \, $]

其中 $bold(x)_i$ 的影响取决于所选响应基准类别。使用(7.6)中的无约束模型时也可得到类似表达式。由这些关系,可以推导任意两个类别 $c$ 和 $l$ 概率对应的对数优势:

#eqn(none)[$ log (frac(P (Y_i = c \| x), P (Y_i = l \| x))) = beta_(0 c) - beta_(0 l) + bold(x)_i^("T") (bold(beta)_c - bold(beta)_l) \, thin c = 1 \, dots.h \, C - 1 . $]

有时协变量数大于观测数(例如在表达谱阵列和基因组预测中,标记数往往大于表型个体数),因此上述强制模型可识别性的常规约束不够,仍会存在一些可识别性问题。避免该问题的一种方法是使用类似的二次正则化最大似然估计方法(Zhu and Hastie 2004),如第 3 章某些模型所做的那样,但这里只对协变量的斜率 $(bold(beta)_c)$ 进行正则化;在此方法下,前面提到的约束不再必要。

对于给定的正则化参数值 $lambda > 0$,beta 系数的正则化最大似然估计 $bold(beta) = (beta_(0 1), bold(beta)_1^T, beta_(0 2), bold(beta)_2^T, dots, beta_(0 C), bold(beta)_C^T)^T$ 是使以下惩罚对数似然最大化的值:

#eqn("7.7")[$ upright(ell)_p (bold(beta) \; bold(y)) = upright(ell) (bold(beta) \; bold(y)) - lambda sum_(c = 1)^C bold(beta)_c^("T") bold(beta)_c \, $]

其中 $ell(bold(beta); bold(y)) = log[L(bold(beta); bold(y))]$ 是似然的对数,其形式为:

#eqn("7.8")[$ upright(ell) (bold(beta) \; bold(y)) = sum_(i = 1)^n log [P (Y_i = y_i \| bold(x)_i)] = sum_(i = 1)^n sum_(c = 1)^C I_({y_i = c}) log [frac(exp (beta_(0 c) + bold(x)_i^("T") bold(beta)_c), sum_(l = 1)^C exp (beta_(0 l) + bold(x)_i^("T") bold(beta)_l))]\
 = sum_(i = 1)^n sum_(c = 1)^C I_({y_i = c}) (beta_(0 c) + bold(x)_i^("T") bold(beta)_c) - sum_(i = 1)^n log [sum_(l = 1)^C exp (beta_(0 l) + bold(x)_i^("T") bold(beta)_l)] $]

当 $p$ 很大 $(p >> n)$ 时,直接优化 $ell_p (bold(beta); bold(y))$ 几乎不可能。一种替代方法是使用 Zhu 和 Hastie(2004)提出的序列最小化优化算法;该算法通过一种变换技巧使涉及的计算可行,因为优化中的参数数目减少到仅为 $(n + 1)C$,而不是 $(p + 1)C$。

glmnet 包中提供的另一种替代方法由 Friedman 等(2010)提出,类似于第 3 章中的 logistic Ridge 回归。它包括使用块坐标下降策略最大化(7.7),其中每个块由对应于每个类别的 beta 系数构成,$bold(beta)_c^(* T) = (beta_(0 c), bold(beta)_c^T)$;但用 ℓ(β; y) 在当前 β 值 $(tilde(bold(beta)))$ 处关于所选块的 beta 系数 $(beta_(0 c), bold(beta)_c^T)$ 的二次近似来代替。也就是说,块 $c$ 的更新通过相对于 $beta_(0 c)$ 和 $bold(beta)_c$ 最大化以下函数来实现:

#eqn("7.9")[$ f_c (beta_(0 c) \, bold(beta)_c) = ell_c^(*) (bold(beta) \; bold(y)) - lambda bold(beta)_c^("T") bold(beta)_c \, $]

其中 $ell_c^(*)(bold(beta); bold(y)) = - 1 / 2 sum_(i = 1)^n w_(i c) (y_(i c)^(*) - beta_(0 c) - bold(x)_i^T bold(beta)_c)^2 + tilde(c)$ 是 ℓ(β; y) 关于构成块 $c$ 的 beta 系数 $(beta_(0 c), bold(beta)_c^T)$ 在当前估计 $tilde(bold(beta)) = (tilde(beta)_(0 1), tilde(bold(beta))_1^T, tilde(beta)_(0 2), tilde(bold(beta))_2^T, dots, tilde(beta)_(0 C), tilde(bold(beta))_C^T)^T$ 附近的二阶 Taylor 近似;$y_(i c)^(*) = tilde(beta)_(0 c) + bold(x)_i^T tilde(bold(beta))_c + w_(i c)^(- 1) (I_({y_i = c}) - tilde(p)_c (bold(x)_i))$ 是"工作响应",$w_(i c) = tilde(p)_c (bold(x)_i) (1 - tilde(p)_c (bold(x)_i))$,而 $tilde(p)_c (bold(x)_i)$ 是(7.6)中给出的 $P(Y_i = c | bold(x)_i)$ 在当前参数值处的取值。

当 $bold(X)$ 是自变量标准化后的设计矩阵时,块 $c$ 的更新参数 $hat(bold(beta))_c^(* T)$ 可以由以下公式获得:

#eqn(none)[$ hat(bold(beta))_c^(* "T") = (bold(X)^(* "T") bold(W)_c bold(X)^(*) + lambda bold(D))^(- 1) bold(X)^(* "T") bold(W)_c bold(y)^(*) \, $]

其中 $bold(X)^(*) = [upright(1)_n, bold(X)]$,$bold(W)_c = "Diag"(w_(1 c), dots, w_(n c))$,$bold(y)^(*) = (y_1^(*), dots, y_n^(*))^T$,而 $bold(D)$ 是 $(p + 1) times (p + 1)$ 维单位矩阵,只是第一个元素为 0 而不是 1。然而,在 $p >> n$ 的情形下,可以使用 glmnet 包中采用的坐标下降法(如第 3.6.2 节所述)实现对(7.9)的实际优化。

对于其他惩罚项,可以使用与前面描述的非常相似的算法。例如,对于 Lasso 惩罚,惩罚似然(7.7)修改为

#eqn("7.10")[$ upright(ell)_p (bold(beta) \; bold(y)) = upright(ell) (bold(beta) \; bold(y)) - lambda sum_(c = 1)^C sum_(j = 1)^p lr(|beta_(c j)|) $]

并且块更新可以如(7.9)那样进行,只是现在用 $sum_(j = 1)^p |beta_(c j)|$ 替换 $bold(beta)_c^T bold(beta)_c$。与第 3 章研究的惩罚 logistic 回归一样,在(7.7)中的惩罚多项回归模型中选择"最优"正则化参数 $lambda$ 的更常见方法是使用以误分类误差为度量的 $k$ 折交叉验证策略。这里将采用这种方法。更多细节见 Friedman 等(2010)。需要指出的是,glmnet 中使用的调优参数 $lambda$ 等于(7.7)和(7.10)中惩罚对数似然所用的参数除以观测数。

=== 7.4.1　多项惩罚 Logistic 回归的说明性示例

=== 示例 4

为了说明惩罚多项回归模型,这里考虑示例 1 的有序数据,但把数据视为名义变量;在预测范式下,这可能不那么重要。为了评估带 Ridge 惩罚(7.9)和 Lasso 惩罚(7.10)的该模型性能,在交叉验证策略中使用与示例 1 相同的 10 次随机划分。通过组合这两种惩罚并纳入不同的协变量信息,评估了六个所得模型的性能:以标记为预测项的惩罚 Ridge 多项 logistic 回归模型(PRMLRM-1);以环境和标记为预测项的 PRMLRM(PRMLRM-2);以环境、标记和环境 × 标记互作为预测项的 PRMLRM(PRMLRM-3);以及惩罚 Lasso 多项 logistic 回归模型 PLMLRM-1、PLMLRM-2 和 PLMLRM-3,它们分别具有与 PRMLRM-1、PRMLRM-2 和 PRMLRM-3 相同的预测项。

结果见表 7.4,其中再次为每个划分计算了指标 BS 和 PCCC。我们可以观察到所有模型在两个指标下的性能相似。跨 10 次划分的平均 BS 值最大差异出现在 PRMLRM-3(较差)模型与 PLMLRM-1–PLMLRM-2(最佳)模型之间,前者平均 BS 值比其他两个大 1.34%。就另一指标而言,最佳平均 PCCC 值(0.29)由模型 PRMLRM-2 获得,比模型 PRMLRM-1–2 所得较差 PCCC 性能的平均值(0.28)好 2.36%。

#tabx("7.4", [在 10 次随机划分(总数据集的 80% 用于训练,其余用于测试)下的 Brier 得分(BS)和正确分类病例比例(PCCC):模型(7.6)采用 Ridge 和 Lasso 惩罚以及不同协变量信息——以标记为协变量的惩罚 Ridge 多项 logistic 回归(PRMLR)模型(PRMLRM-1);以环境和标记为协变量的 PRMLR 模型(PRMLRM-2);以环境、标记和环境 × 标记互作为协变量的 PRMLR 模型(PRMLRM-3);PLMLRM-1、PLMLRM-2 和 PLMLRM-3 表示分别与 PRMLRM-1、PRMLRM-2 和 PRMLRM-3 具有相同协变量的惩罚 Lasso 多项 logistic 回归模型], {
table(columns: (1.47fr, 1.58fr, 1.58fr, 1.58fr, 1.37fr, 1.58fr, 1.58fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[PRMLRM-1]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[PRMLRM-2]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[PRMLRM-3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.3755],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3755],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.4632],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.3831],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3831],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3957],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3953],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.3954],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.4052],
  table.cell(align: left + horizon)[0.4000],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.4093],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.4099],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.4271],
  table.cell(align: left + horizon)[0.0667],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.3578],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3578],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3578],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.3639],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3639],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3639],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.3885],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3885],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3885],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.3696],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3700],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[0.3746],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.3926],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3926],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3926],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.3955],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3956],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3913],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.3831 (0.01)],
  table.cell(align: left + horizon)[0.2866 (0.05)],
  table.cell(align: left + horizon)[0.3832 (0.01)],
  table.cell(align: left + horizon)[0.29 (0.05)],
  table.cell(align: left + horizon)[0.3959 (0.03)],
  table.cell(align: left + horizon)[0.2733 (0.09)],
)
}, size: 7.8pt, long: false)

所有这些模型的性能都优于示例 1 中拟合的所有模型,但仅略优于示例 2 中考虑的模型,后者除了标记信息之外还包含额外信息\[示例 1 及 PRMLRM-1、PLMLRM-1 的模型中包含的唯一输入\],还包含了环境和环境 × 标记互作作为预测项。具体而言,即使表 7.4 中仅在预测项中使用标记信息的较简单模型(PRMLRM-1 和 PLMLRM-1)也给出了与示例 2 中拟合的更复杂、更有竞争力的模型相当的结果。在这两组比较模型中(示例 2 的模型对表 7.4 的模型),各自较优模型之间平均 BS 值的相对差异为 1.25%,而平均 PCCC 的相对差异为 3.57%。重现 Ridge 惩罚下模型结果的 R 代码见附录 4。对应于 Lasso 惩罚模型的代码与 Ridge 惩罚相同,只是将 alpha 值设为 1 而不是 0,这在 glmnet 的基本代码中拟合惩罚 Ridge 多项 logistic 回归模型时需要这样做:

```
 A = cv.glmnet(X, y, family='multinomial', type.measure = "class", nfolds = 10, alpha = 0)
```

其中 `X` 和 `y` 是用于训练多项模型的设计矩阵和响应变量向量,多项模型指定为 `family='multinomial'`;用 `"class"` 指定内部交叉验证(CV)策略中使用的度量,以在 λ 的网格(默认 100 个 λ 值)上内部选择正则化参数 λ 的"最优"值。误分类误差等于 1 − PCCC;`nfolds` 是内部 CV 策略中使用的折数,未指定时默认为 10;`alpha` 是更一般惩罚函数(弹性网惩罚)的混合参数,设为 0 时得到 Ridge 惩罚,设为 1 时使用 Lasso 惩罚;而当 alpha 取值在 0 和 1 之间时,实施弹性网惩罚。

对示例 4 中考虑的较简单模型(PRMLRM-1 和 PLMLRM-1),一种"类 GBLUP"实现可以通过考虑由标记信息导出的基因组关系矩阵,并使用 Cholesky 分解的下三角因子或其平方根矩阵作为预测项来实现。包含环境 × 品系互作项时也可以做类似处理。PRMLRM-1 和 PLMLRM-1 的这种"GBLUP"实现分别称为 GMLRM-R1 和 GMLRM-L1。在两种情况下,输入矩阵为 $bold(X) = bold(Z)_L bold(L)_g$,其中 $bold(Z)_L$ 是品系关联矩阵,$bold(L)_g$ 是 $bold(G)$ 的 Cholesky 分解的下三角部分,$bold(G) = bold(L)_g bold(L)_g^T$。对于其余模型,这种"GBLUP"实现对于 Ridge 惩罚称为 GMLRM-R2 和 GMLRM-R3,对于 Lasso 惩罚称为 GMLRM-L2 和 GMLRM-L3;在两种情况下,当预测项中存在环境和遗传效应时,输入矩阵为 $bold(X) = [bold(X)_E, bold(Z)_L bold(L)_g]$(GMLRM-R2、GMLRM-L3),而当还考虑基因型 × 环境互作效应时,输入矩阵为 $bold(X) = [bold(X)_E, bold(Z)_L bold(L)_g, bold(Z)_(E L)(bold(I)_I times.o bold(L)_g)]$(GMLRM-R2、GMLRM-L3),其中 $I$ 是环境数。

GMLRM-L3 模型的 glmnet 实现基本代码如下;通过仅移除相应预测项并将 Ridge 惩罚中的 alpha 值改为 0,可以完成上述其他五种"GBLUP"实现:

```
Lg = t(chol(G))
#Environment matrix design
XE = model.matrix(~Env,data=dat_F)
#Matrix design of the genetic effect
ZL = model.matrix(~0+GID,data=dat_F)
ZLa = ZL%*%Lg
#Environment-genetic interaction
ZEL = model.matrix(~0+GID:Env,data=dat_F)
ZELa = ZEL%*%kronecker(diag(dim(XE)[2]),Lg)
X = cbind(XE[,-1],ZLa, ZELa)#Input X matrix
 A = cv.glmnet(X, y, family='multinomial', type.measure = "class",
  alpha = 1)#alpha=0 for Ridge penalty
```

=== 示例 5

这里考虑示例 4 中的数据,以说明以下六种"GBLUP"模型的实现:GMLRM-R1、GMLRM-R2、GMLRM-R3、GMLRM-L1、GMLRM-L2 和 GMLRM-L3。为了评估这些模型的性能,使用相同的 CV 策略,即对 10 次随机划分中的每一次,取完整数据集的 80% 训练模型,其余用于评估其性能。

表 7.5 中给出的结果与示例 4 表 7.4 中的结果相当。表 7.4 中平均 BS 值较优的模型(PLMLRM-1)与表 7.5 中平均 BS 值较优的模型(GMLRM-R1)之间的相对差异为 0.6990%,有利于后一模型。就平均 PCCC 而言,"类 GBLUP"模型中表现更好的 GMLRM-L2 比表 7.4 中较优模型 PMLR-R2 和 PMLR-L3 的平均 PCCC 值高 2.2989%。此外,对于表 7.5 中的所有模型,平均 BS 值之间的最大差异出现在模型 GMLRM-R1(较好)和 GMLRM-R3(较差)之间,相对差异为 2.748%。最佳平均 PCCC 性能由模型 GMLRM-L2 获得,而最差的是模型 GMLRM-L3,最佳与最差之间的相对差异为 7.23%。

#tabx("7.5", [在 10 次随机划分(80% 数据用于训练,其余用于测试)下的 Brier 得分(BS)和正确分类病例比例(PCCC):示例 4 中 Ridge 和 Lasso 惩罚的六种"GBLUP"实现下的多项模型(7.6),通过改变输入信息得到:其中 GMLRM-R1 $(X = Z_L L_g)$、GMLRM-R2 $(X = [X_E, Z_L L_g])$、GMLRM-R3 $(X = [X_E, Z_L L_g, Z_(E L)(I_I times.o L_g)])$、GMLRM-L1 $(X = Z_L L_g)$、GMLRM-L2 $(X = [X_E, Z_L L_g])$ 和 GMLRM-L3 $(X = [X_E, Z_L L_g, Z_(E L)(I_I times.o L_g)])$编制的公式中,前三个使用 Ridge 惩罚,后三个使用 Lasso 惩罚], {
table(columns: (1.47fr, 1.58fr, 1.58fr, 1.58fr, 1.37fr, 1.58fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[GMLRM-R1]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[GMLRM-R2]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[GMLRM-R3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BS]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PCCC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.3639],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3625],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3641],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.3831],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.3831],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.4187],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3705],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3773],
  table.cell(align: left + horizon)[0.3000],
  table.cell(align: left + horizon)[0.4078],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.4083],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.4083],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.4172],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.3578],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3578],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3578],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.3639],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3639],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[0.3634],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.3885],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3885],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[0.3889],
  table.cell(align: left + horizon)[0.2000],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.3697],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[0.3697],
  table.cell(align: left + horizon)[0.3667],
  table.cell(align: left + horizon)[0.3875],
  table.cell(align: left + horizon)[0.3333],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.3926],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3926],
  table.cell(align: left + horizon)[0.2333],
  table.cell(align: left + horizon)[0.3970],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.3913],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.3913],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[0.3913],
  table.cell(align: left + horizon)[0.2667],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.3789 (0.01)],
  table.cell(align: left + horizon)[0.2933 (0.05)],
  table.cell(align: left + horizon)[0.3795 (0.01)],
  table.cell(align: left + horizon)[0.29 (0.05)],
  table.cell(align: left + horizon)[0.3893 (0.02)],
  table.cell(align: left + horizon)[0.29 (0.05)],
)
}, size: 7.8pt, long: false)

重现表 7.5 中前三个模型结果的 R 代码见附录 5。仅将 alpha 的值改为 1,相应的 R 代码就可以实现后三个 Lasso 惩罚模型。

== 7.5　惩罚 Poisson 回归

与有序数据不同,有时响应值没有已知的上界,而常常是计数或频率数据,例如某特定超市每分钟的顾客数、每株受感染的穗数、每单位的缺陷数、每株的种子数等。最常用于将一组解释变量与计数响应变量联系起来的计数模型是 Poisson 回归。

给定协变量向量 $bold(x)_i = (x_(i 1), dots, x_(i p))^T$,Poisson 对数线性回归将事件数 $Y_i$ 建模为 Poisson 随机变量,其概率质量密度为

#eqn("7.11")[$ P (Y_i = y \| bold(x)_i) = frac(lambda_i^y exp (- lambda_i), y !) \, y = 0 \, 1 \, 2 \, dots.h \, $]

其中 $Y_i$ 的期望值由 $lambda_i = exp(beta_0 + bold(x)_i^T bold(beta)_0)$ 给出,$bold(beta)_0 = (beta_1, dots, beta_p)^T$ 是协变量效应的 beta 系数向量。例如,$Y_i$ 可以是在特定生产条件(温度、原材料、进度、操作员等)下产品的缺陷数,或者是由环境和标记信息预测的每株穗数等。

对于该模型的参数估计,更常用的方法是最大似然估计;但它在协变量数量很大的情形下不合适,因此这里与 logistic 和多项模型一样,我们描述惩罚似然方法。对于 Ridge 惩罚,惩罚对数似然函数由下式给出

#eqn(none)[$ upright(ell)_p (beta_0 \, bold(beta)_0 \; bold(y)) = sum_(i = 1)^n log [f_(Y i) (y_i \; beta_0 \, bold(beta)_0)] - lambda sum_(j = 1)^p beta_j^2\
 = sum_(i = 1)^n y_i (beta_0 + bold(x)_i^("T") bold(beta)_0) - sum_(i = 1)^n exp (beta_0 + bold(x)_i^("T") bold(beta)_0) - sum_(i = 1)^n log (y_i !) - lambda / 2 sum_(j = 1)^p beta_j^2 . $]

这可以用传统数值方法直接优化,但在 $p >> n$ 的一般基因组预测背景下,其他替代方法可能更有用。一种是前面为多项和 logistic 回归描述的相同过程:用当前 beta 系数处的二阶近似替代对数似然,然后通过坐标下降法求解所得的加权最小二乘问题。这种 Poisson 回归方法也在 glmnet 包中实现,实现它的基本代码如下:

```
 A = cv.glmnet(X, y, family='poisson', type.measure = "mse", nfolds = 10,
  alpha = 0)
```

其中 `X` 和 `y` 再次是用于训练 Poisson 模型的设计矩阵和响应变量向量,Poisson 模型由 `family='poisson'` 指定;在内部交叉验证(CV)策略中用于选择"最优"正则化参数 λ(默认在 100 个 λ 值的网格上)的度量在 `"type.measure"` 中指定。除了均方误差(`mse`),还可以采用偏差(`deviance`)和平均绝对误差(`mae`)。其他参数与 logistic 和多项回归模型的描述相同。要实现 Lasso Poisson 回归(带 Lasso 惩罚的 Poisson 回归),只需将该代码中参数设为 `alpha = 1` 而不是 0 即可。此外,在基因组背景下,如之前对其他类型响应(连续、二元、名义)所做的那样,该函数也可以实现包含标记(遗传)、环境或/和标记 × 环境互作效应的更复杂模型。

与多项模型描述的预测项类似,所有这些预测项见表 7.6,其中前三项(PRPRM-1–3)分别对应于具有标记、环境 + 标记以及环境 + 标记 + 环境 × 标记互作效应的 Poisson Ridge 回归。后一组三个模型(PLPRM-1–3)分别与前一组相同,但采用 Lasso 惩罚。第三组三个模型(GRPRM-R1–R3)是前三个预测项相应的 GBLUP 实现,而最后一组三个模型(GLPRM-L1–L3)对应于第二组三个 Lasso 惩罚模型的 GBLUP 实现。

#tabx("7.6", [具有 Ridge 或 Lasso 惩罚以及不同协变量信息的惩罚 Poisson 回归模型:以标记为协变量的惩罚 Ridge Poisson 回归(PRPRM)模型(PRPRM-1);以环境和标记为协变量的 PRPRM 模型(PRPRM-2);以环境、标记和环境 × 标记互作为协变量的 PRPRM 模型(PRPRM-3);PLPRM-1、PLPRM-2 和 PLPRM-3 表示相应的惩罚 Lasso Poisson 回归模型。GMLRM-R1–R3 是 PRPRM 模型相应的 GBLUP 实现,而 GMLRM-L1–L3 是 PLPRM 模型各自的 GBLUP 实现。$X_E$、$X_M$ 和 $X_(E M)$ 是环境、标记和环境 × 标记互作的设计矩阵,$Z_L$ 和 $Z_(E L)$ 是品系和环境 × 品系互作效应的关联矩阵,$L_g$ 是 $G$ 的 Cholesky 分解的下三角部分,$bold(G) = bold(L)_g bold(L)_g^T$], {
table(columns: (1.47fr, 0.95fr, 2.20fr, 2.20fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[惩罚]],
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(align: left + horizon)[#text(weight: "bold")[预测效应]],
    table.cell(align: left + horizon)[#text(weight: "bold")[矩阵设计]]
  ),
  table.cell(rowspan: 3, align: left + horizon)[Ridge],
  table.cell(align: left + horizon)[PRPRM-1],
  table.cell(align: left + horizon)[标记],
  table.cell(align: left + horizon)[$X = X_M$],
  table.cell(align: left + horizon)[PRPRM-2],
  table.cell(align: left + horizon)[环境 + 标记],
  table.cell(align: left + horizon)[X = \[X#sub[E], X#sub[M]\]],
  table.cell(align: left + horizon)[PRPRM-3],
  table.cell(align: left + horizon)[环境 + 标记 + 环境 × 标记],
  table.cell(align: left + horizon)[X = \[X#sub[E], X#sub[M], X#sub[EM]\]],
  table.cell(rowspan: 3, align: left + horizon)[Lasso],
  table.cell(align: left + horizon)[PLPRM-1],
  table.cell(align: left + horizon)[标记],
  table.cell(align: left + horizon)[$X = X_M$],
  table.cell(align: left + horizon)[PLPRM-2],
  table.cell(align: left + horizon)[环境 + 标记],
  table.cell(align: left + horizon)[X = \[X#sub[E], X#sub[M]\]],
  table.cell(align: left + horizon)[PLPRM-3],
  table.cell(align: left + horizon)[环境 + 标记 + 环境 × 标记],
  table.cell(align: left + horizon)[X = \[X#sub[E], X#sub[M], X#sub[EM]\]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[GPRM-R1],
  table.cell(align: left + horizon)[遗传],
  table.cell(align: left + horizon)[$X = Z_L L_g$],
  table.cell(align: left + horizon)[Ridge],
  table.cell(align: left + horizon)[GPRM-R2],
  table.cell(align: left + horizon)[环境 + 遗传],
  table.cell(align: left + horizon)[$X = [X_E, Z_L L_g]$],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[GPRM-R3],
  table.cell(align: left + horizon)[环境 + 遗传 + 环境 × 遗传],
  table.cell(align: left + horizon)[$X = [X_E, Z_L L_g, Z_(E L)(I_I times.o L_g)]$],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[GPRM-L1],
  table.cell(align: left + horizon)[遗传],
  table.cell(align: left + horizon)[$X = Z_L L_g$],
  table.cell(align: left + horizon)[Lasso],
  table.cell(align: left + horizon)[GPRM-L2],
  table.cell(align: left + horizon)[环境 + 遗传],
  table.cell(align: left + horizon)[$X = [X_E, Z_L L_g]$],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[GPRM-L3],
  table.cell(align: left + horizon)[环境 + 遗传 + 环境 × 遗传],
  table.cell(align: left + horizon)[$X = [X_E, Z_L L_g, Z_(E L)(I_I times.o L_g)]$],
)
}, size: 8.3pt, long: false)

=== 示例 6

为了说明如何用表 7.6 中给出的预测项拟合 Poisson 模型并在预测均方误差方面进行比较,我们考虑一个来自 Montesinos-López 等(2016)所用数据集的小型数据集。它由三个环境中的 50 个品系和共 1635 个标记组成。性能评估使用 10 次随机划分,其中 80% 的数据用于训练模型,其余用于测试模型。使用 glmnet R 包训练所有这些回归模型。

结果见表 7.7,其中前六个模型是表 7.6 中给出的前六个惩罚 Poisson 回归模型。对于 Ridge 惩罚模型(PRPRM-1–3),我们可以观察到考虑环境、标记和环境 × 标记互作效应的更复杂模型(PRPRM-3)略好。对于惩罚 Lasso Poisson 回归模型(PLPRM-1–3),更复杂的模型也产生了更好的性能,且差异更明显,并且这也优于惩罚 Ridge 模型(PRPRM-3)。

#tabx("7.7", [具有 Ridge 或 Lasso 惩罚和不同协变量信息的六个惩罚 Poisson 回归模型(前六个模型)的预测均方误差(MSE),以及相应模型 GBLUP 实现的 MSE(后六个模型),跨 10 次随机划分(总数据集的 80% 用于训练,其余用于测试)。各模型细节见表 7.6], {
table(columns: (1.47fr, 1.47fr, 1.58fr, 1.58fr, 1.58fr, 1.58fr, 1.47fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PRPRM-1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PRPRM-2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PRPRM-3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PLPRM-1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PLPRM-2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PLPRM-3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[3.7346],
  table.cell(align: left + horizon)[3.7380],
  table.cell(align: left + horizon)[3.5678],
  table.cell(align: left + horizon)[3.7573],
  table.cell(align: left + horizon)[3.0309],
  table.cell(align: left + horizon)[3.0019],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2.0492],
  table.cell(align: left + horizon)[2.1012],
  table.cell(align: left + horizon)[2.1012],
  table.cell(align: left + horizon)[2.1194],
  table.cell(align: left + horizon)[2.0408],
  table.cell(align: left + horizon)[2.0511],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[2.6610],
  table.cell(align: left + horizon)[2.6757],
  table.cell(align: left + horizon)[2.7178],
  table.cell(align: left + horizon)[2.6642],
  table.cell(align: left + horizon)[2.1885],
  table.cell(align: left + horizon)[2.1930],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[4.6873],
  table.cell(align: left + horizon)[4.7079],
  table.cell(align: left + horizon)[4.4640],
  table.cell(align: left + horizon)[4.5714],
  table.cell(align: left + horizon)[4.3558],
  table.cell(align: left + horizon)[3.8514],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[3.4277],
  table.cell(align: left + horizon)[3.4252],
  table.cell(align: left + horizon)[3.3573],
  table.cell(align: left + horizon)[3.3317],
  table.cell(align: left + horizon)[2.5760],
  table.cell(align: left + horizon)[2.6570],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[2.6719],
  table.cell(align: left + horizon)[2.6589],
  table.cell(align: left + horizon)[2.6592],
  table.cell(align: left + horizon)[2.9291],
  table.cell(align: left + horizon)[2.1381],
  table.cell(align: left + horizon)[2.1104],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[2.7093],
  table.cell(align: left + horizon)[2.6601],
  table.cell(align: left + horizon)[2.6601],
  table.cell(align: left + horizon)[2.6601],
  table.cell(align: left + horizon)[3.2845],
  table.cell(align: left + horizon)[2.4267],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[3.8690],
  table.cell(align: left + horizon)[3.8791],
  table.cell(align: left + horizon)[3.7156],
  table.cell(align: left + horizon)[3.7156],
  table.cell(align: left + horizon)[3.1182],
  table.cell(align: left + horizon)[3.1605],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[1.9520],
  table.cell(align: left + horizon)[1.9699],
  table.cell(align: left + horizon)[1.8081],
  table.cell(align: left + horizon)[1.8081],
  table.cell(align: left + horizon)[1.5642],
  table.cell(align: left + horizon)[1.7106],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[4.6182],
  table.cell(align: left + horizon)[4.6086],
  table.cell(align: left + horizon)[4.5979],
  table.cell(align: left + horizon)[4.6416],
  table.cell(align: left + horizon)[3.6876],
  table.cell(align: left + horizon)[3.8178],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[3.238 (0.98)],
  table.cell(align: left + horizon)[3.2424 (0.97)],
  table.cell(align: left + horizon)[3.1648 (0.93)],
  table.cell(align: left + horizon)[3.2198 (0.96)],
  table.cell(align: left + horizon)[2.7984 (0.85)],
  table.cell(align: left + horizon)[2.698 (0.74)],
)
}, size: 7.8pt, long: false)

此外,在 Ridge 惩罚 Poisson 回归模型的 GBLUP 实现中,包含环境和遗传效应的模型(GPRM-R2)获得了更好的 MSE 性能,并且在所有 Ridge 惩罚模型(PRPRM-1–3 和 GPRM-R1–R3)中最佳;最佳 PRPRM(PRPRM-3)的平均 MSE 比带 Ridge 惩罚的最佳 GPRM(GPRM-R2)的平均 MSE 大 7.5668。在 Lasso 惩罚 Poisson 回归模型的 GBLUP 实现(GPRM-L1–L3)下,使用环境和遗传效应(GPRM-L2)时也获得了最佳预测性能,但其平均 MSE 与最佳 Lasso 惩罚 Poisson 回归模型(PLPRM-3)的平均 MSE 略有不同(仅差 2.71%)。此外,这种 GBLUP 实现(GPRM-L2)在全部 12 个实现模型中表现出最佳平均 MSE 性能,与第二佳(GPRM-R2)差异显著,后者的相对 MSE 比 GPRM-L2 模型大 12.01%。

模型 GPRM-L3 的平均 MSE 性能较差是由于第 2 次划分中获得的 MSE 值很高。然而,这种跨划分观察到的 MSEP 高变异性对于其他更大的数据集来说可能出乎意料。

重现这些结果的 R 代码见附录 6。

== 7.6　结语

本章给出了用于分类和计数数据的一些流行贝叶斯和经典回归模型的基本原理,并提供了许多在基因组预测中实现这些模型的实例。所用例子在预测项中不仅考虑了标记或基因型效应,还说明了如何考虑环境效应、基因型 × 环境互作和标记 × 环境互作。此外,对于每种响应变量类型,我们使用适当的指标计算预测性能;这一点非常重要,因为用于评估预测性能的指标取决于响应变量类型。需要指出的是,预测项中要包含的分量不限于这里说明的那些,用户可以用与所提供示例类似的方式将其他分量作为主效应或互作效应纳入。

=== 附录 1

```
rm(list=ls(all=TRUE))
library(BGLR)
load('dat_ls.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
#Marker information
dat_M = dat_ls$dat_M
#Trait response values
y = dat_F$y
summary(dat_F)
#Sorting data phenotypic data set first by Environment, and then by GID
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#10 random partitions
K = 10; n = length(y)
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Brier score function
BS_f<-function(y,p)
{
 n = length(y)
 CM = matrix(0,nr=n,nc=dim(p)[2])
 CM[cbind(1:n,y)]<-1
 mean(rowSums((p-CM)^2))/2
}
#Matrix design of markers for all observations
Pos = match(dat_F$GID,row.names(dat_M))
X = dat_M[Pos,]
X = scale(X)
#Ordinal BRR model
ETA_BRR = list(list(X=X,model='BRR'))
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_BRR,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
#Ordinal Bayesian GBLUP model
#Genomic relationship matrix
X_M = scale(dat_M)
G = (X_M%*%t(X_M))/dim(X_M)[2]
dat_F$GID = factor(dat_F$GID,levels=colnames(G))
Z_L = model.matrix(~0+GID,data=dat_F)
Ga = Z_L%*%G%*%t(Z_L)
ETA_GBLUP = list(list(K=Ga,model='RKHS'))
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_GBLUP,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
#Ordinal BayesA model
ETA_BA = list(list(X=X,model='BayesA'))
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_BA,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
#Ordinal BayesB model
ETA_BB = list(list(X=X,model='BayesB'))
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_BB,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
#Ordinal BayesC model
ETA_BC = list(list(X=X,model='BayesC'))
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_BC,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
#Ordinal BL model
ETA_BL = list(list(X=X,model='BL'))
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_BL,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
```

=== 附录 2

```
rm(list=ls(all=TRUE))
library(BGLR)
load('dat_ls.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
#Marker information
dat_M = dat_ls$dat_M
y = dat_F$y
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#PT
#10 random partitions
K = 10
n = length(y)
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Brier score
BS_f<-function(y,p)
{
 n = length(y)
 CM = matrix(0,nr=n,nc=dim(p)[2])
 CM[cbind(1:n,y)]<-1
 mean(rowSums((p-CM)^2))/2
}
#Matrix design of markers
Pos = match(dat_F$GID,row.names(dat_M))
X = dat_M[Pos,]
X = scale(X)
#Environment matrix design
XE = model.matrix(~Env,data=dat_F)[,-1]
#Environment-marker interaction
Envs = unique(dat_F$Env)
Markers = colnames(X)
XEM = model.matrix(~0+X:Env,data=dat_F)
Pos = !(colnames(XEM)%in%paste0('X',Markers,':Env',Envs[length(Envs)]))
XEM = XEM[,Pos]
#Models to evaluate
Models = c('BRR','BayesA','BayesB','BayesC','BL')
for(m in 1:5)
{
 ETA = list(list(X=XE,model='FIXED'),list(X=X,model=Models[m]),
  list(X=XEM,model=Models[m]))
 Tab = data.frame(PT = 1:K,BS=NA)
 set.seed(1)
 for(k in 1:K)
 {
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA,
  nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
 if(dim(A$probs)[2]<5) stop
 }
#Saving the output (Tab) for each model
 write.csv(Tab,file=paste0('Tab_M3',Models[m],'.csv'),row.names = FALSE)
}
#GBLUP regression model (4)
#Genomic relationship matrix
G = (dat_M%*%t(dat_M))/dim(dat_M)[2]
dat_F$GID = factor(dat_F$GID,levels=colnames(G))
Z_L = model.matrix(~0+GID,data=dat_F)
Ga = Z_L%*%G%*%t(Z_L)
#"Genomic" relationship matrix for interaction
Ga2 = kronecker(diag(3),G)
ETA_GBLUP = list(list(K=Ga,model='RKHS'),
 list(X=XE,model='FIXED'),
 list(K=Ga2,model='RKHS'))
Tab = data.frame(PT = 1:K,BS=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_GBLUP,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst],A$probs[Pos_tst,])
 Tab$PCC[k] = mean(y[Pos_tst]==apply(A$probs,1,which.max)[Pos_tst])
}
Tab
```

=== 附录 3

```
rm(list=ls(all=TRUE))
library(BGLR)
load('Data_Toy_EYT.RData',verbose=TRUE)
#Phenotypic data
dat_F = Pheno_Toy_EYT
head(dat_F)
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
y = dat_F$Height
#Genomic relationship matrix
G = G_Toy_EYT
#PT
#10 random partitions
K = 10
n = length(y)
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Brier score
#The min value of y must be 1
BS_f<-function(y,p)
{
 n = length(y)
 CM = matrix(0,nr=n,nc=dim(p)[2])
 CM[cbind(1:n,y)]<-1
 mean(rowSums((p-CM)^2))/2
}
#M3
dat_F$GID = factor(dat_F$GID,levels=colnames(G))
Z_L = model.matrix(~0+GID,data=dat_F)
Ga = Z_L%*%G%*%t(Z_L)
ETA_GBLUP = list(list(K=Ga,model='RKHS'))
#GBLUP
Tab = data.frame(PT = 1:K,BS=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_GBLUP,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst]+1,A$probs[Pos_tst,])
 lbs = as.numeric(colnames(A$probs))
 yp = apply(A$probs,1,function(x)lbs[which.max(x)])
 Tab$PCC[k] = mean(y[Pos_tst]==yp[Pos_tst])
}
Tab
#M4
#Environment matrix design
XE = model.matrix(~Env,data=dat_F)[,-1]
#"Genomic" relationship matrix for interaction
Ga2 = kronecker(diag(4),G)
ETA_GBLUP = list(list(X=XE,model='FIXED'),
 list(K=Ga,model='RKHS'),
 list(K=Ga2,model='RKHS'))
#GBLUP
Tab = data.frame(PT = 1:K,BS=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_GBLUP,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst]+1,A$probs[Pos_tst,])
 lbs = as.numeric(colnames(A$probs))
 yp = apply(A$probs,1,function(x)lbs[which.max(x)])
 Tab$PCC[k] = mean(y[Pos_tst]==yp[Pos_tst])
}
Tab
#M5
#Environment matrix design
XE = model.matrix(~Env,data=dat_F)[,-1]
#mean(G!=Ga2)
ETA_GBLUP = list(list(K=Ga,model='RKHS'),
 list(X=XE,model='FIXED'))
Tab = data.frame(PT = 1:K,BS=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,response_type='ordinal',ETA=ETA_GBLUP,
 nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Tab$BS[k] = BS_f(y[Pos_tst]+1,A$probs[Pos_tst,])
 lbs = as.numeric(colnames(A$probs))
 yp = apply(A$probs,1,function(x)lbs[which.max(x)])
 Tab$PCC[k] = mean(y[Pos_tst]==yp[Pos_tst])
}
Tab
```

=== 附录 4(例 4)

```
rm(list=ls(all=TRUE))
library(glmnet)
load('dat_ls.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
#Marker information
dat_M = dat_ls$dat_M
#Response variable
y = dat_F$y
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
head(dat_F)
#PT
#10 random partitions
K = 10
n = length(y)
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Brier score function
BS_f<-function(y,p)
{
 n = length(y)
 CM = matrix(0,nr=n,nc=dim(p)[2])
 CM[cbind(1:n,y)]<-1
 mean(rowSums((p-CM)^2))/2
}
#PRMLRM-1
#Matrix design of markers
Pos = match(dat_F$GID,row.names(dat_M))
X = dat_M[Pos,]
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = as.character(y[-Pos_tst])
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='multinomial',
 type.measure = "class",# Misclassification error
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0) # alpha=1 for lasso penalization
 p_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)[,,1]
 y_tst = y[Pos_tst]
 Tab$BS[k] = BS_f(y_tst,p_tst)
 yp_tst = predict(A,newx = X[Pos_tst,],type='class',s=A$lambda.min)
 yp_tst = as.numeric(yp_tst)
 Tab$PCC[k] = mean(y_tst==yp_tst)
}
Tab
#PRMLRM-2
# Marker + Env effect
#Environment_marker interaction
XE = model.matrix(~Env,data=dat_F)[,-1]
#Environment matrix design
XEM = model.matrix(~0+X:Env,data=dat_F)
dim(XEM)
head(XEM)[,1:5]
#XEMa = kronecker(diag(3),unique(X))
#sum((XEM-XEMa)^2)
#Matrix desing for PMR
X = cbind(XE,X)
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = as.character(y[-Pos_tst])
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='multinomial',
 type.measure = "class",
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0) # alpha=1 for lasso penalization
 p_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)[,,1]
 y_tst = y[Pos_tst]
 Tab$BS[k] = BS_f(y_tst,p_tst)
 yp_tst = predict(A,newx = X[Pos_tst,],type='class',s=A$lambda.min)
 yp_tst = as.numeric(yp_tst)
 Tab$PCC[k] = mean(y_tst==yp_tst)
}
Tab
#PRMLRM-3
#Marker + Env + Env:Marker effect
#Matrix design of markers
Pos = match(dat_F$GID,row.names(dat_M))
X = dat_M[Pos,]
#Environment_marker interaction
XEM = model.matrix(~0+X:Env,data=dat_F)
X = cbind(XE,X,XEM)
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = as.character(y[-Pos_tst])
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='multinomial',
 type.measure = "class",
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0) # alpha=1 for lasso penalization
 #plot(A)
 p_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)[,,1]
 y_tst = y[Pos_tst]
 Tab$BS[k] = BS_f(y_tst,p_tst)
 yp_tst = predict(A,newx = X[Pos_tst,],type='class',s=A$lambda.min)
 yp_tst = as.numeric(yp_tst)
 Tab$PCC[k] = mean(y_tst==yp_tst)
}
Tab
```

=== 附录 5

```
rm(list=ls(all=TRUE))
library(glmnet)
load('dat_ls.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
#Marker information
dat_M = dat_ls$dat_M
y = dat_F$y
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#PT
#10 random partitions
K = 10
n = length(y)
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Brier score function
BS_f<-function(y,p)
{
 n = length(y)
 CM = matrix(0,nr=n,nc=dim(p)[2])
 CM[cbind(1:n,y)]<-1
 mean(rowSums((p-CM)^2))/2
}
#GMLRM-R1: Genomic effects
#Matrix design of markers
X = dat_M
#GIDs = sort(row.names(X))
#X = X[match(GIDs,row.names(X)),]
G = tcrossprod(X)/dim(X)[2]
dat_F$GID = factor(dat_F$GID,levels=row.names(G))
ZL = model.matrix(~0+GID,data=dat_F)
Lg = t(chol(G))#Lower triangular part of the Cholesky descomposition of G
#Design matrix to use with glmnet
ZLa = ZL%*%Lg
X = ZLa
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = as.character(y[-Pos_tst])
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='multinomial',
 type.measure = "class",# Misclassification error
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0)#take alpha=1 for lasso penalty, GMLRM-L1
 #Prediction of testing set
 p_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)[,,1]
 y_tst = y[Pos_tst]
 Tab$BS[k] = BS_f(y_tst,p_tst)
 yp_tst = predict(A,newx = X[Pos_tst,],type='class',s=A$lambda.min)
 yp_tst = as.numeric(yp_tst)
 Tab$PCC[k] = mean(y_tst==yp_tst)
}
Tab
#GMLRM-R2: Genomic + Env effect
#Matrix design of markers
ZLa = ZL%*%Lg
#Environment_marker interaction
XE = model.matrix(~Env,data=dat_F)
#Matrix design to use in glmnet
X = cbind(XE[,-1],ZLa)
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = as.character(y[-Pos_tst])
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='multinomial',
 type.measure = "class",
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0)# take alpha=1 for lasso penalty, GMLRM-L2
 p_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)[,,1]
 y_tst = y[Pos_tst]
 Tab$BS[k] = BS_f(y_tst,p_tst)
 #Prediction of testing set
 yp_tst = predict(A,newx = X[Pos_tst,],type='class',s=A$lambda.min)
 yp_tst = as.numeric(yp_tst)
 Tab$PCC[k] = mean(y_tst==yp_tst)
}
Tab
#GMLRM-R3: Genomic + Env effect + Env:Marker effect
#Matrix design of markers
ZLa = ZL%*%Lg
#Environment-genetic interaction
ZEL = model.matrix(~0+GID:Env,data=dat_F)
ZELa = ZEL%*%kronecker(diag(dim(XE)[2]),Lg)
#Input matrix to use in glmnet
X = cbind(XE,ZLa,ZELa)
Tab = data.frame(PT = 1:K,BS=NA,PCC=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = as.character(y[-Pos_tst])
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='multinomial',
 type.measure = "class",
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0)# alpha=1 for lasso penalty, GMLRM-L3
 p_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)[,,1]
 y_tst = y[Pos_tst]
 Tab$BS[k] = BS_f(y_tst,p_tst)
 #Prediction of testing set
 yp_tst = predict(A,newx = X[Pos_tst,],type='class',s=A$lambda.min)
 yp_tst = as.numeric(yp_tst)
 Tab$PCC[k] = mean(y_tst==yp_tst)
}
Tab
```

=== 附录 6

```
rm(list=ls(all=TRUE))
library(glmnet)
load('dat_ls.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
#Marker information
dat_M = dat_ls$dat_M
y = dat_F$y
dat_F$Env= as.character(dat_F$Loc)
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
head(dat_F)
#PT
#10 random partitions
K = 10
n = length(y)
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Penalized Ridge (lasso) Poisson regression models
#PRPRM-1-3 (PLPRM-1-3)
#Matrix design of markers
Pos = match(dat_F$GID,row.names(dat_M))
X = dat_M[Pos,]
#Environment matrix design
XE = model.matrix(~Env,data=dat_F)[,-1]
#Environment-marker interaction
Envs = unique(dat_F$Env)
Markers = colnames(X)
XEM = model.matrix(~0+X:Env,data=dat_F)
Pos = !(colnames(XEM)%in%paste0('X',Markers,':Env',Envs[length(Envs)]))
XEM = XEM[,Pos]
X = X# Design matrix for PRPRM-1 and PLPRM-1
#X = cbind(XE,X) # Uncomment this line to implement PRPRM-2 or PLPRM-2
#X = cbind(XE,X,XEM) # Uncomment this line to implement PRPRM-3 or PLPRM-3
Tab = data.frame(PT = 1:K,MSEP=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = y[-Pos_tst]
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='poisson',
 type.measure = "mse",
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0)# Take alpha=1 for lasso penalty
 yp_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)
 y_tst = y[Pos_tst]
 Tab$MSEP[k] = mean((y_tst-yp_tst)^2)
}
Tab
#GBLUP implementation of penalized Ridge (lasso) Poisson regression models
#GPRM-R1-R3 (GPRM-L1-L3)
#Matrix design of Environments
XE = model.matrix(~Env,data=dat_F)
#Matrix design of markers
X = dat_M
G = tcrossprod(X)/dim(X)[2] # Genomic relationship matrix
dat_F$GID = factor(dat_F$GID,levels=row.names(G))
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
ZL = model.matrix(~0+GID,data=dat_F)
mean(substring(colnames(ZL),4)!=row.names(G))
Lg = t(chol(G))
#Matrix design of genetic effects
ZLa = ZL%*%Lg
#Environment-genetic interaction matrix design
ZEL = model.matrix(~0+GID:Env,data=dat_F)
ZELa = ZEL%*%kronecker(diag(dim(XE)[2]),Lg)
X = ZLa # Matrix design for GPRM-R1 and GPRM-L1
#X = cbind(XE[,-1],ZLa)# Uncomment this line to implement GPRM-R2 or GPRM-L2
#X = cbind(XE[,-1],ZLa,ZELa) )# Uncomment this line to implement GPRM-R3 or GPRM-L3
Tab = data.frame(PT = 1:K,MSEP=NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_tr = y[-Pos_tst]
 X_tr = X[-Pos_tst,]
 A = cv.glmnet(X_tr, y_tr, family='poisson',
 type.measure = "mse",
 nfolds = 10, parallel = FALSE,thresh=1e-10,
 alpha = 0)# Take alpha=1 for lasso penalty
 yp_tst = predict(A,newx = X[Pos_tst,],type='response',s=A$lambda.min)
 y_tst = y[Pos_tst]
 Tab$MSEP[k] = mean((y_tst-yp_tst)^2)
}
Tab
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Agresti A (2012) Categorical data analysis, 3rd edn. Wiley, Hoboken, NJ],
  [\[2\]], [Albert JH, Chib S (1993) Bayesian analysis of binary and polychotomous response data. J Am Stat Assoc 88(422):669–679],
  [\[3\]], [Friedman J, Hastie T, Tibshirani R (2010) Regularization paths for generalized linear models via coordinate descent. J Stat Softw 33(1):1–22. http://www.jstatsoft.org/v33/i01/],
  [\[4\]], [Gianola D (1980) A method of sire evaluation for dichotomies. J Anim Sci 51(6):1266–1271],
  [\[5\]], [Gianola D (1982) Theory and analysis of threshold characters. J Anim Sci 54(5):1079–1096],
  [\[6\]], [Gianola D, Foulley JL (1983) Sire evaluation for ordered categorical data with a threshold model. Genet Select Evol 15(2):201–224],
  [\[7\]], [McCullagh P (1980) Regression models for ordinal data. J R Stat Soc B Methodol 42(2):109–142],
  [\[8\]], [Montesinos-López OA, Montesinos-López A, Pérez-Rodríguez P, de los Campos G, Eskridge K, Crossa J (2015a) Threshold models for genome-enabled prediction of ordinal categorical traits in plant breeding. G3 5(2):291–300],
  [\[9\]], [Montesinos-López OA, Montesinos-López A, Crossa J, Burgueño J, Eskridge K (2015b) Genomic-enabled prediction of ordinal data with Bayesian logistic ordinal regression. G3 5(10):2113–2126],
  [\[10\]], [Montesinos-López A, Montesinos-López OA, Crossa J, Burgueño J, Eskridge KM, Falconi-Castillo E et al (2016) Genomic Bayesian prediction model for count data with genotype × environment interaction. G3 6(5):1165–1177],
  [\[11\]], [Pérez P, de los Campos, G. (2014) BGLR: a statistical package for whole genome regression and prediction. Genetics 198(2):483–495],
  [\[12\]], [Polson NG, Scott JG, Windle J (2013) Bayesian inference for logistic models using Pólya–Gamma latent variables. J Am Stat Assoc 108(504):1339–1349],
  [\[13\]], [Sorensen DA, Andersen S, Gianola D, Korsgaard I (1995) Bayesian inference in threshold models using Gibbs sampling. Genet Sel Evol 27(3):1–21],
  [\[14\]], [Zhu J, Hastie T (2004) Classification of gene microarrays by penalized logistic regression. Biostatistics 5(3):427–443],
)

