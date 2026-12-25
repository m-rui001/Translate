// 第 5 章  Linear Mixed Models
// 自动生成，请勿手改；修改 translated/ch05_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 5 章　线性混合模型

== 5.1　线性混合模型概述

线性混合模型(LMM)是线性模型的灵活扩展,其中固定效应和随机效应线性地进入模型。这在许多学科中用于对重复、纵向或聚类观测建模非常有用,其中引入随机效应以帮助捕获同一组个体内观测之间的相关性和/或随机变异。随机效应是与随机因子水平相关联的随机值,通常表示对总体均值以及由固定效应描述的线性关系的随机偏离(Pinheiro and Bates 2000; West et al. 2014)。

线性混合模型的第一个表述应用于天文学领域,用于分析在一系列夜晚以各种小时间隔进行的重复望远镜观测(West et al. 2014)。混合模型方法常常根据所应用的学科而有不同名称。例如,在社会科学中,这种方法被称为多水平模型或分层模型,常用于灵活地度量数据结构中存在的不同分组水平(例如新教学方法的效应评估、工作满意度调查、教育应用等)(Goldstein 2011; Speelman et al. 2018; Finch et al. 2019)。

其他应用领域可以在医学(卫生保健研究,Leyland and Goldstein 2001; Brown and Prescott 2014)、农业、生态学、工业和动物科学中找到,在这些领域中该模型常被称为随机效应或混合效应模型(Pinheiro and Bates 2000; Raudenbush and Bryk 2002; Meeker et al. 2011; Zuur et al. 2009)。具体而言,目前该模型在植物和动物育种的基因组选择中的应用越来越多,其中通过测序基因分型或其他技术获得的分子标记被用于预测未表型品系的育种值,以便在表型评估之前选择候选品系(Meuwissen et al. 2001; Poland et al. 2012; Cabrera-Bosquet et al. 2012; Araus and Cairns 2014; Crossa et al. 2017; Covarrubias-Pazaran et al. 2018; Wang et al. 2018; Cappa et al. 2019)。然而,该模型在动物科学中的使用可以追溯到 Henderson(1950)。

一般单变量线性混合模型(Harville 1977)由以下公式给出

#eqn("5.1")[$ bold(Y) = bold(X) bold(beta) + bold(Z b) + bold(epsilon.alt) \, $]

其中 $bold(Y)$ 是 $n times 1$ 随机响应向量,$bold(X)$ 是固定效应的 $n times (p + 1)$ 设计矩阵,$bold(beta) = (beta_0, beta_1, dots, beta_p)^("T")$ 是固定效应的 $(p + 1) times 1$ 系数向量,$bold(b)$ 是随机效应的 $q times 1$ 向量,$bold(Z)$ 是随机效应的关联设计矩阵,$bold(epsilon)$ 是 $n times 1$ 随机误差向量。假设 $bold(epsilon)$ 是均值向量为 0、方差—协方差矩阵为 $bold(R)$ 的随机向量,$bold(b)$ 是均值为 0、方差—协方差矩阵为 $bold(D)$ 的随机向量,且 $bold(epsilon)$ 与 $bold(b)$ 之间的方差—协方差矩阵为零,$"Cov"(bold(epsilon), bold(b)) = bold(0)_(n times q)$。在基因组应用中,$bold(b)$ 通常包括基因型效应和基因型 × 环境互作效应,而 $bold(X)$ 可能包含环境协变量和其他相关信息。

注意,在该模型下,$E(bold(Y)) = bold(X) bold(beta)$,响应向量的方差—协方差矩阵为 $"Var"(bold(Y)) = bold(Z) bold(D) bold(Z)^("T") + bold(R)$。

== 5.2　线性混合模型的估计

=== 5.2.1　最大似然估计

用于估计 LMM 参数的一种常用方法是最大似然方法。在 LMM 下进行估计,需要随机误差和随机效应分量。假设 $bold(epsilon) tilde.op N_n (bold(0), bold(R))$,$bold(b) tilde.op N_q (bold(0), bold(D))$,其中 $bold(R)$ 和 $bold(D)$ 为半正定矩阵,则响应向量 $bold(Y)$ 的边缘分布为 $N_n (bold(X) bold(beta), bold(Z) bold(D) bold(Z)^("T") + bold(R))$,因此参数的似然为

#eqn("5.2")[$ L (bold(beta) \, bold(D) \, bold(R) \; bold(y)) = lr(|bold(V)|)^(- 1 / 2) / (2 pi)^(n / 2) exp [- 1 / 2 (bold(y) - bold(X) bold(beta))^("T") bold(V)^(- 1) (bold(y) - bold(X) bold(beta))] \, $]

其中 $bold(V) = bold(Z)^("T") bold(D) bold(Z) + bold(R)$ 是 $bold(Y)$ 的边缘方差。

参数 $bold(beta)$、$bold(D)$ 和 $bold(R)$ 的最大似然估计量(MLE)是使似然函数(5.2)最大化的值(Searle et al. 2006; Stroup 2012),但由于不存在估计这些参数的显式公式,需使用 Newton–Raphson 和 Fisher Scoring 等数值方法。关于这些方法实施的细节,参见 Jennrich 和 Sampson(1976)针对以下情形的讨论:$bold(D)$ 是块对角矩阵,每个对角块具有 $sigma_j^2 bold(A)_j$ 的形式,其中 $bold(A)_j$ 是已知矩阵,$sigma_j^2$ 是待估计的方差分量参数;而对于 $bold(R) = sigma^2 bold(C)$,其中 $bold(C)$ 是已知矩阵,只需估计 $sigma^2$。更一般的解释见 Jennrich 和 Schluchter(1986),关于这些作者所提出算法的改进,请参阅 Lindstrom 和 Bates(1988)。

另一种可用于获得 MLE 的数值方法是期望最大化(EM)算法,从概念上讲,它是该模型中参数估计的一种简单算法(Laird and Ware 1982)。该算法是一种迭代数值方法,用于在存在缺失或隐藏数据的情况下获得最大似然(Borman 2004)。这里针对 $bold(R) = sigma^2 bold(I)_n$ 的情形描述 EM 算法,其中 $bold(I)_n$ 是 $n$ 维单位矩阵。该算法对于下面描述和使用的一些特定随机效应方差—协方差矩阵,可以用 sommer R 包实现(Covarrubias-Pazaran 2016, 2018),该包还提供两种额外的算法来获得同一模型中参数的 MLE。

==== 5.2.1.1　EM 算法

完全数据 $bold(y)$ 和 $bold(b)$ 的似然由下式给出

#eqn(none)[$ f_(bold(Y) \, bold(b)) (bold(y) \, bold(b)) = f_(bold(Y) divides bold(b)) (bold(y) \| bold(b)) f_(bold(b)) (bold(b)) = lr(|bold(D)|)^(- 1 / 2) / (2 pi sigma^2)^(n / 2) exp [- frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta) - bold(Z b))^("T") (bold(y) - bold(X) bold(beta) - bold(Z b)) - 1 / 2 bold(b)^("T") bold(D)^(- 1) bold(b)] $]

因此,完全数据 $bold(y)$ 和 $bold(b)$ 的对数似然为

#eqn(none)[$ ell_c (bold(beta) \, bold(theta) \; bold(y) \, bold(b)) = log [f_(bold(Y) \, bold(b)) (bold(y) \, bold(b))] = - n / 2 log (2 pi sigma^2) - frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta) - bold(Z b))^("T") (bold(y) - bold(X) bold(beta) - bold(Z b)) - 1 / 2 bold(b)^("T") bold(D)^(- 1) bold(b) - 1 / 2 log (lr(|bold(D)|)) \, $]

其中 $bold(theta)$ 是定义随机效应方差—协方差矩阵 $(bold(D))$ 和随机向量 $(bold(R))$ 的参数向量。下面给出一些具体例子。

===== 5.2.1.1.1　E 步

由于 $E(bold(u)^("T") bold(A) bold(u)) = "tr"[bold(A) "Var"(bold(u))] + E(bold(u))^("T") bold(A) E(bold(u))$,且 $bold(b) | bold(Y) = bold(y) tilde.op N_q (tilde(bold(b)), tilde(bold(D)))$(见附录 1),给定参数 $bold(beta)_((t))$ 和 $bold(theta)_((t))$ 的当前值,完全似然 $ell_c (bold(beta), bold(theta); bold(y), bold(b))$ 的条件期望值由下式给出\[E 步\]:

#eqn(none)[$ Q (bold(beta) \, bold(theta) \| bold(beta)_(\( t \)) \, bold(theta)_(\( t \)) \,) = E_(bold(b) divides bold(y)) [upright(ell)_c (bold(beta) \, bold(b) \, bold(theta) \; bold(y))]\
 = - n / 2 log (2 pi sigma^2) - frac(1, 2 sigma^2) "tr" (bold(Z) tilde(bold(D))_((bold(t))) bold(Z)^("T")) - frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta) - bold(Z) tilde(bold(b))_(\( t \)))^("T") (bold(y) - bold(X) bold(beta) - bold(Z) tilde(bold(b))_(\( t \)))\
 - 1 / 2 "tr" (bold(D)^(- 1) tilde(bold(D))_((bold(t)))) - 1 / 2 tilde(bold(b))_(\( t \))^("T") bold(D)^(- 1) tilde(bold(b))_(\( t \)) - 1 / 2 log (lr(|bold(D)|))\
 = - n / 2 log (2 pi sigma^2) - frac(1, 2 sigma^2) ["tr" (bold(Z) tilde(bold(D))_(\( t \)) bold(Z)^("T")) + (bold(y) - bold(X) bold(beta) - bold(Z) tilde(bold(b))_(\( t \)))^("T") (bold(y) - bold(X) bold(beta) - bold(Z) tilde(bold(b))_(\( t \)))]\
 - 1 / 2 {"tr" [(tilde(bold(D))_(\( t \)) + tilde(bold(b))_(\( t \)) tilde(bold(b))_(\( t \))^("T")) bold(D)^(- 1)] + log (lr(|bold(D)|))} $]

其中 $tilde(bold(D))_((t)) = (bold(D)_((t))^(- 1) + sigma_((t))^(- 2) bold(Z)^("T") bold(Z))^(- 1)$,$tilde(bold(b))_((t)) = sigma_((t))^(- 2) tilde(bold(D))_((t)) bold(Z)^("T") (bold(y) - bold(X) bold(beta)_((t)))$,而 $bold(beta)_((t))$、$sigma_((t))^2$ 和 $bold(D)_((t + 1))$ 分别是 $bold(beta)$、$sigma^2$ 和 $bold(D)$ 的当前值。

===== 5.2.1.1.2　M 步

EM 算法的第二步是 M 步,包括通过最大化完全似然的条件期望值来更新参数。首先,我们可以观察到,对于任意 $bold(theta)$ 值,使 $Q(bold(beta), bold(theta) | bold(beta)_((t)), bold(theta)_((t)))$ 最大化的 $bold(beta)$ 值为

#eqn(none)[$ bold(beta)_((t + 1)) = (bold(X)^("T") bold(X))^(- 1) bold(X)^("T") (bold(y) - bold(Z) bold(b)^tilde.op_(\( t \))) $]

它不依赖于所选的 $bold(theta)$ 值,而是具体依赖于所选的 $sigma^2$ 和 $bold(D)$ 值。然后,通过令 $Q(bold(beta)_((t + 1)), bold(theta) | bold(beta)_((t)), bold(theta)_((t)))$ 对 $sigma^2$ 的导数等于零并解出 $sigma^2$,我们可以得到在 $bold(D)$ 固定时使 $Q(bold(beta)_((t + 1)), bold(theta) | bold(beta)_((t)), bold(theta)_((t)))$ 最大化的 $sigma^2$ 值为

#eqn(none)[$ sigma_((t + 1))^2 = 1 / n ["tr" (bold(Z) bold(D)^tilde.op_(\( t \)) bold(Z)^("T")) + (bold(y) - bold(X) bold(beta)_((t + 1)) - bold(Z) bold(b)^tilde.op_(\( t \)))^("T") (bold(y) - bold(X) bold(beta)_((t + 1)) - bold(Z) bold(b)^tilde.op_(\( t \)))] $]

它与 $bold(D)$ 的值无关。现在,根据 Johnson 和 Wichern(2002)的结果 4.10,使 $Q(bold(beta), bold(theta) | bold(beta)_((t)), bold(theta)_((t)))$ 最大化的 $bold(D)$ 值为

#eqn(none)[$ bold(D)_((t + 1)) = bold(D)^tilde.op_(\( t \)) + bold(b)^tilde.op_(\( t \)) bold(b)^tilde.op_(\( t \))^("T") $]

并且不依赖于 $bold(beta)$ 和 $sigma^2$。因此,结合上述优化,我们得到 M 步:分别用 $bold(beta)_((t + 1))$、$sigma_((t + 1))^2$ 和 $bold(D)_((t + 1))$ 更新参数 $bold(beta)$、$sigma^2$ 和 $bold(D)$。此时,我们可以观察到参数的当前值 $bold(beta)_((t))$、$sigma_((t))^2$ 和 $bold(D)_((t))$ 用于计算 $tilde(bold(b))$ 和 $tilde(bold(D))$。

在 $bold(D) = sigma_g^2 bold(A)$ 的情形下,其中 $bold(A)$ 是已知矩阵(一些基因组预测模型中的情形,其中 $bold(A)$ 对应基因组关系矩阵、系谱矩阵或环境矩阵),唯一需要估计的方差参数是 $sigma_g^2$ 和 $sigma^2$,即 $(bold(theta) = (sigma_g^2, sigma^2))$。同样,在基因组应用中非常常见,但在更一般的设置中也是如此,$bold(D) = "Diag"(sigma_1^2 bold(A)_1, dots, sigma_K^2 bold(A)_K)$,其中 $bold(A)_k$ 表示所包含的不同随机效应之间的已知方差—协方差矩阵(或相关)结构(基因组关系矩阵、系谱关系矩阵等,Burgueño et al. 2012)。在此背景下,需要估计的方差分量参数为 $sigma_k^2 (k = 1, dots, K)$ 和 $sigma^2$ $(bold(theta) = (sigma_1^2, dots, sigma_K^2, sigma^2))$,其中 $bold(A)_k(k = 1, dots, K)$ 是 $q_k times q_k$ 维正定已知矩阵,满足 $sum_(k = 1)^K q_k = q$,E 步可以简化为(见附录 2)

#eqn(none)[$ Q (bold(beta) \, bold(theta) \| bold(beta)_(\( t \)) \, bold(theta)_(\( t \))) = - n / 2 log (2 pi sigma^2) - frac(1, 2 sigma^2) ["tr" (bold(Z) bold(D)^tilde.op_(\( t \)) bold(Z)^("T")) + (bold(y) - bold(X) bold(beta) - bold(Z) bold(b)^tilde.op_(\( t \)))^("T") (bold(y) - bold(X) bold(beta) - bold(Z) bold(b)^tilde.op_(\( t \)))]\
 - 1 / 2 sum_(k = 1)^K {sigma_(k \( t \))^2 / sigma_k^2 [q_k - sigma_(k \( t \))^2 "tr" (bold(A)_k bold(Z)_k^("T") bold(V)_(\( t \))^(- 1) bold(Z)_k) + sigma_(k \( t \))^(- 2) bold(b)^tilde.op_(k \( t \))^("T") bold(A)_k^(- 1) bold(b)^tilde.op_(k \( t \))] + q_k log (sigma_k^2) + log (lr(|bold(A)_k|))} \, $]

其中 $bold(V)_((t))$ 是响应向量在当前参数值下的边缘方差—协方差矩阵,$bold(Z) = [bold(Z)_1, bold(Z)_2, dots, bold(Z)_K]$ 是随机效应的分块设计矩阵,其中 $bold(Z)_k$ 是 $n times q_k$ 的第 $k$ 个随机效应的相应设计矩阵,$bold(b)_k$($bold(b)^("T") = (bold(b)_1^("T"), dots, bold(b)_K^("T"))$),$tilde(bold(b))_((t))^("T") = (tilde(bold(b))_(1 (t))^("T"), dots, tilde(bold(b))_(K (t))^("T"))$,而 $sigma_(k (t))^2 (k = 1, dots, K)$ 是方差参数的当前值。最后,对于这个特定模型,$bold(beta)$ 系数和方差分量的最大化更新与之前相同,其中方差分量为

#eqn(none)[$ sigma_(k (t + 1))^2 = 1 / q_k sigma_(k \( t \))^2 [q_k - sigma_(k \( t \))^2 "tr" (bold(A)_k bold(Z)_k^("T") bold(V)_(\( t \))^(- 1) bold(Z)_k) + sigma_(k \( t \))^(- 2) bold(b)^tilde.op_(k \( t \))^("T") bold(A)_k^(- 1) bold(b)^tilde.op_(k \( t \))] \, k = 1 \, dots.h \, K . $]

它们是通过最大化(上面定义的)$Q(bold(beta), bold(theta) | bold(beta)_((t)), bold(theta)_((t)))$ 相对于 $sigma_k^2 (k = 1, dots, K)$ 得到的。

==== 5.2.1.2　REML

对于模型(5.1)方差分量的 ML 估计,一种替代方法(也是为避免最大似然方法的低估)是由 Patterson 和 Thompson(1971)提出的限制最大似然估计方法(REML)。在定义该方法的几种方式中,Laird 和 Ware(1982)讨论了一种:在贝叶斯范式下,它通过假设 $bold(beta)$ 和 $bold(theta)$ 的分布具有"局部"均匀先验,即 $f(bold(beta), bold(theta)) prop 1$,来最大化方差分量的边缘后验分布以估计方差分量参数(Pinheiro and Bates 2000)。方差分量的边缘后验在附录 3 中给出

#eqn(none)[$ f (bold(theta) \| bold(y)) prop integral f (bold(beta) \, bold(theta) \| bold(y)) d bold(beta) prop integral f (bold(y) \| bold(beta) \, bold(theta)) d bold(beta)\
 prop lr(|bold(V)|)^(- 1 / 2) lr(|bold(X)^("T") bold(V)^(- 1) bold(X)|)^(1 / 2) exp {- 1 / 2 (bold(y) - bold(X) tilde(bold(beta)))^("T") bold(V)^(- 1) (bold(y) - bold(X) tilde(bold(beta)))} \, $]

其中 $tilde(bold(beta)) = (bold(X)^("T") bold(V)^(- 1) bold(X))^(- 1) bold(X)^("T") bold(V)^(- 1) bold(y)$,当方差分量假定已知时,它对应于固定效应的最大似然,即 $bold(beta)$ 的广义最小二乘估计(GLS)。然后,限制最大似然估计量(REML)$bold(theta)$ 是使 $f(bold(theta) | bold(y))$ 最大化的那些值,或者等价地,REML $bold(theta)$ 可以定义为最大化

#eqn(none)[$ upright(bold(ell))_R (bold(theta) \; bold(y)) = - 1 / 2 log (lr(|bold(X)^("T") bold(V)^(- 1) bold(X)|)) - 1 / 2 log (lr(|bold(V)|)) - 1 / 2 (bold(y) - bold(X) bold(beta)^tilde.op)^("T") bold(V)^(- 1) (bold(y) - bold(X) bold(beta)^tilde.op) $]

该函数称为限制似然,因为可以证明它也对应于最大数量 $(n - p - 1)$ 个线性无关误差对比 $bold(F) bold(Y)$ 的似然,其中 $bold(F)$ 是 $(n - p - 1) times n$ 满行秩已知矩阵,满足 $bold(F) bold(X) = bold(0)$。需要指出的是,基于变换数据 $bold(F) bold(Y)$ 的相关似然对任何选定的对比误差矩阵 $bold(F)$ 都给出相同结果,因此它关于固定效应参数是不变的(Harville 1974)。等价地,$bold(beta)$ 和 $bold(theta)$ 的 REML 可以定义为最大化

#eqn(none)[$ upright(bold(ell))_R (bold(beta) \, bold(theta) \; bold(y)) = - 1 / 2 log (lr(|bold(X)^("T") bold(V)^(- 1) bold(X)|)) - 1 / 2 log (lr(|bold(V)|)) - 1 / 2 (bold(y) - bold(X) bold(beta))^("T") bold(V)^(- 1) (bold(y) - bold(X) bold(beta)) $]

该目标函数类似于式(5.2)中给出的似然函数的自然对数(对数似然),只是第一项不同。要获得方差分量参数的 REML 解或最大后验解(当如前所述对参数采用局部均匀先验时),(与 MLE 一样)需要数值方法。关于 Newton–Raphson 和 Fisher Scoring 算法的细节,参见 Jennrich 和 Schluchter(1986)以及 Lindstrom 和 Bates(1988);可参考 lme4 R 包(Bates et al. 2015),它使用通用非线性优化器,实现了由 LMM 在不同随机效应和误差方差结构下产生的大量不同模型(MLE 和 REML)。关于获得 REML 的 EM 算法推导,参见 Laird 和 Ware(1982)中模型(5.1)下纵向数据的情形;同样的方法可用于前面描述的基因组模型,其中 $bold(D) = "Diag"(sigma_1^2 bold(A)_1, dots, sigma_K^2 bold(A)_K)$ 且 $bold(R) = sigma^2 bold(I)_n$。该算法用 sommer R 包中的 EM 函数实现的方法,请参阅 Searle(1993)和 Covarrubias-Pazaran(2016, 2018)。

==== 5.2.1.3　BLUP

在许多情况下,除了估计固定效应之外,随机效应的预测也令人感兴趣。"估计"随机效应的一种标准方法是最佳线性无偏预测(BLUP; Robinson 1991),它最初由 Henderson(1975)在动物育种中为估计奶牛育种价值而开发,现在广泛用于许多研究领域(Piepho et al. 2008)。若方差分量 $bold(D)$ 和 $bold(R)$ 已知,则随机效应 $bold(b)$ 的最佳线性无偏预测(BLUP)为

#eqn(none)[$ bold(b)^tilde.op^(*) = bold(D) bold(Z)^("T") bold(V)^(- upright(bold(1))) (bold(y) - bold(X) bold(beta)^tilde.op) \, $]

其中 $tilde(bold(beta)) = (bold(X)^("T") bold(V)^(- 1) bold(X))^(- 1) bold(X)^("T") bold(V)^(- 1) bold(y)$ 是 $bold(beta)$ 的广义最小二乘(GLS)估计量。这可以通过相对于 $bold(beta)$ 和 $bold(b)$ 最大化 $bold(y)$ 和 $bold(b)$ 的联合密度 $f_(bold(Y), bold(b))(bold(y), bold(b))$ 得到,也是 Harville(1985)称这些为实现值 $bold(b)$ 的估计的原因(McLean et al. 1991),或者同样地通过求解混合模型方程(MME)(Henderson 1975):

#eqn(none)[$ mat(delim: "[", bold(X)^("T") bold(R)^(- 1) bold(X), bold(X)^("T") bold(R)^(- 1) bold(Z);  bold(Z)^("T") bold(R)^(- 1) bold(X), bold(Z)^("T") bold(R)^(- 1) bold(Z) + bold(D)^(- 1)) mat(delim: "[", bold(beta)^tilde.op;  bold(b)^tilde.op^(*)) = mat(delim: "[", bold(X)^("T") bold(R)^(- 1) bold(y);  bold(Z)^("T") bold(R)^(- 1) bold(y)) $]

由此避免了求 $bold(Y)$ 方差—协方差矩阵的逆,这在某些情况下有助于节省大量计算资源。注意 $tilde(bold(b))^(*)$ 对应于随机效应的后验均值,其中固定效应被其 GLS 替代(Searle et al. 2006)。

当方差分量未知时(大多数情况下如此),通常使用限制最大似然估计量来估计它们,并用这些估计值替代相应方程中的方差分量。然后得到近似的 BLUP,称为估计的或经验的 BLUP(EBLUP)(Rencher 2008)。

求解混合模型方程有几个软件包可能有用,但在基因组背景下特别值得一提的是 sommer 包(Covarrubias-Pazaran 2016, 2018),它在内部于方差分量估计之后求解 MME。sommer R 包的 github 版本可在 https://github.com/cran/sommer 访问,并可用以下命令安装:

```
install.packages('devtools');
 library(devtools);
 install_github('covaruber/sommer')
```

== 5.3　基因组预测中的线性混合模型

在简单的基因组预测背景下,$bold(b)$ 包括基因型效应,且基因组关系矩阵(VanRaden 2008)即 $bold(G)$ 可用时,随机效应的方差—协方差矩阵通常假定为 $sigma_g^2 bold(G)$,误差假定为独立同分布,$bold(R) = sigma^2 bold(I)_n$,其中 $n$ 是观测总数。在这种情况下,所得模型称为 GBLUP 模型;当使用系谱时,称为 PBLUP。也可以使用品系之间的其他类型信息,例如由高光谱反射信息导出的关系矩阵(Krause et al. 2019)。还可以通过考虑其他因素(例如基因型 × 环境互作)来开发该模型的其他扩展,这将在后面的基因组预测背景中说明。

在这种情况下,只考虑基因型效应,在线性混合模型(5.1)中,固定效应设计矩阵为 $bold(X) = upright(1)_n$,其中长度为 $n$ 的向量对应于一般均值 $bold(beta) = beta_0$,$bold(b) = (b_1, b_2, dots, b_J)^("T")$ 包含 $J$ 个品系的基因型效应,$bold(Z)$ 是随机品系效应 $(bold(Z)_L)$ 的关联矩阵设计:

#eqn("5.3")[$ bold(Y) = upright(bold(1))_n mu + bold(Z)_(bold(L)) bold(b) + bold(epsilon.alt) \, $]

其中 $bold(b) tilde.op N_J (bold(0), sigma_g^2 bold(G))$ 且 $bold(R) = sigma^2 bold(I)_n$。

用 sommer 包实现 GBLUP 模型(5.3)的基本代码如下:

```
 A = mmer(y ~ 1,random= ~ vs(GID,Gu=G) , rcov= ~ vs(units),
  data=dat_F, verbose=FALSE)
```

其中 `y` 和 `GID` 是数据集 `dat_F` 中包含响应变量和基因型的列名。`G` 是品系的基因组关系矩阵,在 `Gu` 参数中指定,通常用于提供随机效应水平(`GID`)之间的已知方差—协方差矩阵。在 `"rcov"` 选项中,`"units"` 参数始终用于指定误差项。

== 5.4　单变量 LMM 的示例

=== 示例 1

为了说明 LMM 在基因组预测背景下使用 sommer 包进行拟合过程的性能,我们使用了一个小麦数据集,该数据集包含为每个品系测量的 500 个标记作为基因组信息,共有 229 个记录籽粒产量(吨/公顷)的观测:30 个品系在四个环境中有一到两次重复。

式(5.3)给出的模型(M1)采用 10 次随机划分评估预测性能,每个划分由两个子集组成,一个包含 80% 的数据用于训练模型,另一个包含剩余 20% 的数据用于以预测均方误差(MSE)衡量模型的预测性能。

此外,该模型假设误差独立同分布,即 $bold(epsilon) tilde.op N_n (bold(0), sigma^2 bold(I)_n)$;独立于基因型效应,$bold(b)$ 被假定为多元正态分布,均值向量为零,方差—协方差矩阵等于 $sigma_g^2 bold(G)$,其中基因组关系矩阵利用 500 个标记的信息计算。

方差分量参数(在这种情况下为 $sigma_g^2$ 和 $sigma^2$)通过限制最大似然估计用 sommer 包中的 `mmer` 函数进行估计,使用默认算法优化方法 Newton–Raphson。对于单变量响应变量,也可以使用该 R 包中 EM 函数的 EM 算法。

结果见表 5.1,其中我们还给出了同一模型但不考虑品系间基因组关系(G)信息时的 Pearson 相关(PC)和 MSE,即基因型效应的方差—协方差矩阵假定为 $"Var"(bold(b)) = sigma_g^2 bold(I)_J$。该模型记为 M10。从表中可以观察到,模型 M10 在 MSE 和 PC 两个标准上均略优于模型 M1:M1 的 MSE 比 M10 的 MSE 大 3.15%,而 M10 的 PC 比相应 M1 模型大 3.94%。不考虑基因组信息的模型 M10 表现出更好的平均性能,这表明在此特定情况下标记信息没有提供有用信息;然而,一般而言,在使用标记信息进行预测时这并不是预期的,尽管这可能会随着更大的数据集(更多品系和更多标记)或改进可用数据质量而改变。

#tabx("5.1", [GBLUP 模型(5.3,M1)与忽略基因组信息的模型(5.3,M10)的预测性能:报告各划分的预测均方误差(MSE)和 Pearson 相关(PC)及其各自标准的标准差], {
table(columns: (1.47fr, 1.58fr, 1.68fr, 1.68fr, 1.68fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M1]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M10]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.7025],
  table.cell(align: left + horizon)[0.6917],
  table.cell(align: left + horizon)[0.6924],
  table.cell(align: left + horizon)[0.6969],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.4583],
  table.cell(align: left + horizon)[0.6681],
  table.cell(align: left + horizon)[0.4407],
  table.cell(align: left + horizon)[0.7044],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.5075],
  table.cell(align: left + horizon)[0.5251],
  table.cell(align: left + horizon)[0.4923],
  table.cell(align: left + horizon)[0.5506],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.4719],
  table.cell(align: left + horizon)[0.6024],
  table.cell(align: left + horizon)[0.4468],
  table.cell(align: left + horizon)[0.6328],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.6433],
  table.cell(align: left + horizon)[0.5479],
  table.cell(align: left + horizon)[0.6433],
  table.cell(align: left + horizon)[0.5307],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.3657],
  table.cell(align: left + horizon)[0.5088],
  table.cell(align: left + horizon)[0.3569],
  table.cell(align: left + horizon)[0.5255],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.6923],
  table.cell(align: left + horizon)[0.5081],
  table.cell(align: left + horizon)[0.6777],
  table.cell(align: left + horizon)[0.5243],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.3285],
  table.cell(align: left + horizon)[0.5054],
  table.cell(align: left + horizon)[0.2952],
  table.cell(align: left + horizon)[0.57],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.4364],
  table.cell(align: left + horizon)[0.6855],
  table.cell(align: left + horizon)[0.429],
  table.cell(align: left + horizon)[0.6962],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.6807],
  table.cell(align: left + horizon)[0.6374],
  table.cell(align: left + horizon)[0.6513],
  table.cell(align: left + horizon)[0.6811],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.5287 (0.14)],
  table.cell(align: left + horizon)[0.5881 (0.078)],
  table.cell(align: left + horizon)[0.5126 (0.143)],
  table.cell(align: left + horizon)[0.6112 (0.078)],
)
}, size: 8.3pt, long: false)

重现该结果的 R 代码见附录 4。它可以很容易地适配到其他感兴趣的 CV 策略,例如目标可以是预测某些环境中未观测的品系,或预测未来年份的品系。

GBLUP 模型的一个扩展是 G×E BLUP 模型,它考虑主环境效应、基因型效应以及基因型 × 环境互作效应:

#eqn("5.4")[$ Y = upright(bold(1))_n mu + bold(X)_E bold(beta)_E + bold(Z)_L bold(b)_1 + bold(Z)_(E L) bold(b)_2 + bold(epsilon.alt) $]

其中固定效应现在是线性混合模型(5.1)的一部分,被明确拆分为一般均值部分 $(upright(1)_n mu)$ 和环境效应项 $(bold(X)_E bold(beta)_E)$,$bold(X) = [upright(1)_n, bold(X)_E]$ 且 $bold(beta) = (mu, bold(beta)_E^("T"))^("T")$。类似地,对于随机效应,$bold(Z) = [bold(Z)_L, bold(Z)_(E L)]$ 且 $bold(b) = [bold(b)_1^("T"), bold(b)_2^("T")]^("T")$,其中 $bold(b)_1$ 和 $bold(b)_2$ 分别是具有随机基因型效应和随机基因型 × 环境互作效应的向量,其关联矩阵分别为 $bold(Z)_L$ 和 $bold(Z)_(E L)$。对于 $bold(b)_1$,假定与 GBLUP 模型相同的分布 $bold(b)_1 tilde.op N_J (bold(0), sigma_g^2 bold(G))$;对于第二个随机效应,$bold(b)_2 tilde.op N_J (bold(0), bold(Sigma)_E times.o bold(G))$,其中 $bold(Sigma)_E times.o bold(G)$ 是基因型 × 环境互作项的关系矩阵,$bold(Sigma)_E$ 是 $I$ 个环境之间的遗传方差—协方差矩阵;$bold(Sigma)_E$ 对角线的第 $i$ 个元素 $sigma_(E i)^2$ 是环境 $i$ 中的遗传方差,$i = 1, dots, I$,$sigma_(E i k) bold(G)$ 是环境 $i$ 和 $k$ 中品系的遗传方差—协方差矩阵,其中 $sigma_(E i k)$ 是 $bold(Sigma)_E$ 的 $(i, k)$ 元素。

当 $bold(Sigma)_E$ 具有非对角结构时,来自基因组关系矩阵和相关环境的信息可以通过在环境内品系之间以及跨环境品系之间借用信息,有助于提高模型的预测性能(Burgueño et al. 2012)。

=== 示例 2

为了说明如何使用 sommer 包实现模型(5.4),考虑示例 1 中使用的相同数据,其中相同的 30 个基因型处于四个环境中。除了品系指示符(GID)之外,数据集中还有环境信息(Env),这是实现模型(5.4)所需要的。环境之间方差—协方差矩阵所采用的结构为 $bold(Sigma)_E = sigma_(E G)^2 bold(I)_I$,所得模型记为 M2。另一个所探索的模型(M20)在相同设定下获得,区别在于 $bold(G)$ 被设为单位矩阵。

使用与示例 1 相同的验证方案,10 次随机划分中每次的结果见表 5.2,为说明起见,其中还包括模型(5.3)加环境固定效应(M11),即

#eqn(none)[$ bold(Y) = upright(bold(1))_n mu + bold(X)_E bold(beta)_E + bold(Z)_L bold(b) + bold(epsilon.alt) \, $]

其中 $mu$、$bold(beta)_E$ 和 $bold(b)$ 与前面(5.3)相同,$bold(X)_E bold(beta)_E$ 是对应于环境固定效应的预测项。

#tabx("5.2", [模型(5.4)的两个子模型的预测性能:模型 M2,其中 $"Var"(bold(b)_1) = sigma_g^2 bold(G)$,$bold(b)_2 tilde.op N_J (bold(0), bold(Sigma)_E times.o bold(G))$,且 $bold(Sigma)_E = sigma_(E G)^2 bold(I)_I$(M2);以及模型 M20,与模型 M2 相同但不考虑基因组信息,即 $bold(G) = bold(I)_J$], {
table(columns: (1.47fr, 1.58fr, 1.68fr, 1.68fr, 1.68fr, 1.58fr, 1.68fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M2]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M20]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[M11]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.5641],
  table.cell(align: left + horizon)[0.8198],
  table.cell(align: left + horizon)[0.5364],
  table.cell(align: left + horizon)[0.8576],
  table.cell(align: left + horizon)[0.5658],
  table.cell(align: left + horizon)[0.8168],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.4292],
  table.cell(align: left + horizon)[0.7645],
  table.cell(align: left + horizon)[0.4014],
  table.cell(align: left + horizon)[0.8393],
  table.cell(align: left + horizon)[0.4447],
  table.cell(align: left + horizon)[0.6424],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.3865],
  table.cell(align: left + horizon)[0.7873],
  table.cell(align: left + horizon)[0.3621],
  table.cell(align: left + horizon)[0.8497],
  table.cell(align: left + horizon)[0.4246],
  table.cell(align: left + horizon)[0.6422],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.45],
  table.cell(align: left + horizon)[0.6997],
  table.cell(align: left + horizon)[0.401],
  table.cell(align: left + horizon)[0.7897],
  table.cell(align: left + horizon)[0.3853],
  table.cell(align: left + horizon)[0.6992],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.6879],
  table.cell(align: left + horizon)[0.5307],
  table.cell(align: left + horizon)[0.6636],
  table.cell(align: left + horizon)[0.5902],
  table.cell(align: left + horizon)[0.595],
  table.cell(align: left + horizon)[0.5933],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.3048],
  table.cell(align: left + horizon)[0.6802],
  table.cell(align: left + horizon)[0.2819],
  table.cell(align: left + horizon)[0.7326],
  table.cell(align: left + horizon)[0.3267],
  table.cell(align: left + horizon)[0.5777],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.6405],
  table.cell(align: left + horizon)[0.6823],
  table.cell(align: left + horizon)[0.6369],
  table.cell(align: left + horizon)[0.7066],
  table.cell(align: left + horizon)[0.558],
  table.cell(align: left + horizon)[0.6914],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.4132],
  table.cell(align: left + horizon)[0.5261],
  table.cell(align: left + horizon)[0.4053],
  table.cell(align: left + horizon)[0.5562],
  table.cell(align: left + horizon)[0.2999],
  table.cell(align: left + horizon)[0.5817],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.3217],
  table.cell(align: left + horizon)[0.8384],
  table.cell(align: left + horizon)[0.2978],
  table.cell(align: left + horizon)[0.8869],
  table.cell(align: left + horizon)[0.3457],
  table.cell(align: left + horizon)[0.7797],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.5397],
  table.cell(align: left + horizon)[0.8368],
  table.cell(align: left + horizon)[0.5206],
  table.cell(align: left + horizon)[0.8572],
  table.cell(align: left + horizon)[0.5647],
  table.cell(align: left + horizon)[0.7307],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.4738 (0.13)],
  table.cell(align: left + horizon)[0.7166 (0.116)],
  table.cell(align: left + horizon)[0.4507 (0.133)],
  table.cell(align: left + horizon)[0.7666 (0.117)],
  table.cell(align: left + horizon)[0.451 (0.112)],
  table.cell(align: left + horizon)[0.6755 (0.083)],
)
}, size: 7.8pt, long: false)

从表 5.2 中我们再次可以观察到不考虑基因组信息的模型 M20 略好一些。模型 M2 也证实了此情况下标记信息缺乏用处,但同样,一般而言,对于具有更多品系、标记或更高质量数据的其他数据集,这是有望改变的。模型 M2 的 MSE 比模型 M20 的 MSE 大 5.11%,而 M20 的 PC 值比模型 M2 相应 PC 值高 6.98%。比较 M20 模型和 M11 时,后者的 MSE 仅比 M20 相应 MSE 大 0.075%;但就 PC 值而言,M20 比模型(5.1)加环境效应(M11)高 13.98%。实际上,由于不同划分之间观察到的高度变异(PC 和 MSE 的标准差值),表 5.2 中各模型之间没有显著差异。

此外,就平均 MSE 而言,表 5.1 中表现最好的模型(M10)比表 5.2 中所比较的最佳表现模型(M11)的平均 MSE 大 13.73%;而就平均 Pearson 相关而言,表 5.2 中的最佳模型(M20)比表 5.1 中最佳模型的平均 Pearson 相关大 25.42%。表 5.1 中较差的平均 MSE 表现(M1)比表 5.2 中最佳平均 MSE 表现(M20)大 17.31%,且表 5.2 中最佳平均 PC 表现(M20)比表 5.1 中较差的平均 PC 表现(M1)大 30.37%。实际上,表 5.1 中最佳平均 MSE 模型(M10)比表 5.2 中较差的平均 MSE 模型(M2)大 8.19;而表 5.2 中较差的平均 PC 模型(M11)比表 5.1 中的平均 PC 模型(M10)大 10.51%。

重现这些结果的 R 代码见附录 5。

通过采用其他方差—协方差结构,可以获得模型(5.4)的其他版本。例如,当环境协变量可用 $(bold(W))$ 且被用于对 G×E 预测项建模时,具体而言当环境之间的遗传方差—协方差矩阵 $bold(Sigma)_E$ 用 $bold(Sigma)_E = sigma_(E G)^2 bold(O)$ 建模,其中 $bold(O) = 1 / p_w bold(W) bold(W)^("T")$,环境之间的相似性像基因组关系矩阵 $(bold(G))$ 一样用 $p_w$ 个环境协变量的信息计算(Jarquín et al. 2014; Martini et al. 2020),或者 $bold(O)$ 由相关历史数据的跨环境表型相关获得(Martini et al. 2020),可以获得模型(5.4)的另一个版本。在 sommer 包中,这可以用以下基本 R 代码实现:

```
O = diag(I)#Specified the O matrix for the I environments
dat_F$Env_GID = paste(dat_F$Env,dat_F$GID,sep='_')
GE = kronecker(O,G)
rnGWE = expand.grid(row.names(G),unique(dat_F$Env))
row.names(GE) = paste(rnGWE[,2],rnGWE[,1],sep='_')
colnames(GE) = row.names(GE)
A = mmer(y ~ Env, random= ~ vs(GID,Gu=G)+ vs(Env_GID,Gu = GE),
 rcov= ~ vs(units), data=dat_F)
```

当有更多数据信息可用时,可以用 sommer 包探索其他更复杂的模型,例如为 $bold(Sigma)_E$ 指定非结构方差—协方差矩阵。一个更简单的模型是(环境间)非相关异质方差分量模型,它通过假设对角结构 $bold(Sigma)_E = "Diag"(sigma_1^2, dots, sigma_I^2)$ 得到。这可以通过将 sommer 中预测项的互作项 `vs(Env, Gu = G)` 替换为 `vs(ds(Env), GID, Gu = G)` 来实现。同样,对于特定环境的残差方差,需要将 `vs(units)` 替换为 `vs(ds(Env), units)` 或 `vs(at(Env), units)`。实现所有这些模型的基本代码见附录 7,关于该模型中可以利用的更多方差结构,见 Covarrubias-Pazaran(2018)。

== 5.5　多性状基因组线性混合效应模型

在一些基因组应用中,有多个感兴趣的性状,所有性状都在一些品系中测量,但在其他品系中只测量其中一部分性状。尽管可以分别进行单变量基因组线性混合模型来分析所有测量性状,但有时单一单变量基因组模型效果不佳,特别是在遗传力低的性状上。当低遗传力性状与高遗传力性状至少具有中等相关性时,使用多性状模型可以大大提高这些低遗传力性状的预测性能(Jia and Jannink 2012; Montesinos-López et al. 2016; Budhlakoti et al. 2019)。

如果对于每个品系 $(j = 1, dots, J)$,测量了 $n_T$ 个性状 $Y_(j t) (t = 1, dots, n_T)$,则多性状基因组线性混合效应模型对性状间残差和性状间随机基因型效应采用非结构协方差矩阵,类似于单变量性状模型(5.3),可表示为

#eqn("5.5")[$ mat(delim: "[", Y_(j 1);  Y_(j 2);  dots.v;  Y_(j n_T)) = mat(delim: "[", mu_1;  mu_2;  dots.v;  mu_(n_T)) + mat(delim: "[", g_(j 1);  g_(j 2);  dots.v;  g_(j n_T)) + mat(delim: "[", epsilon.alt_(j 1);  epsilon.alt_(j 2);  dots.v;  epsilon.alt_(j n_T)) \, j = 1 \, dots.h \, J \, $]

其中 $mu_t (t = 1, dots, n_T)$ 是特定性状均值,$g_(j t) (t = 1, dots, n_T)$ 是特定性状的基因型效应,$epsilon_(j t) (t = 1, dots, n_T)$ 是对应于每个性状的随机误差项。此外,$bold(b) = [bold(g)_1^("T"), dots, bold(g)_J^("T")]^("T") tilde.op N(bold(0), bold(G) times.o bold(Sigma)_T)$,$bold(g)_j = [g_(j 1), dots, g_(j n_T)]^("T") (j = 1, dots, J)$,且 $bold(epsilon)_j = [epsilon_(j 1), dots, epsilon_(j n_T)]^("T") (j = 1, dots, J)$ 是均值为零、方差为 $bold(R)_(n_T)$ 的独立多元正态随机向量;$bold(Sigma)_T$ 是表示性状之间遗传协方差的 $n_T times n_T$ 矩阵,而 $times.o$ 是 Kronecker 积。

用矩阵记号表示,它就是线性混合模型(5.1),其中 $bold(Y) = [bold(Y)_1^("T"), dots, bold(Y)_J^("T")]^("T")$,$bold(Y)_j = [Y_(j 1), dots, Y_(j n_T)]^("T")$,$bold(X) = upright(1)_J times.o bold(I)_(n_T)$,$bold(beta) = bold(mu) = (mu_1, dots, mu_(n_T))^("T")$,$bold(Z) = bold(I)_(n_T J)$,$bold(b) = [bold(g)_1^("T"), dots, bold(g)_J^("T")]^("T")$,$bold(epsilon) = [bold(epsilon)_1^("T"), dots, bold(epsilon)_J^("T")]^("T") tilde.op N(bold(0), bold(I)_J times.o bold(R)_(n_T))$,且 $bold(b) = [bold(g)_1^("T"), dots, bold(g)_J^("T")]^("T") tilde.op N(bold(0), bold(G) times.o bold(Sigma)_T)$。类似地,通过加入更多固定效应 $bold(X)$ 而产生的扩展模型,可通过在预测项中添加 $bold(X) bold(beta)$ 项来指定:

#eqn("5.5a")[$ bold(Y) = (upright(bold(1))_(I J) times.o bold(I)_(n_T)) bold(mu) + bold(X) bold(beta) + bold(Z b) + bold(epsilon.alt) $]

当 $bold(Sigma)_T$ 和 $bold(R)$ 为对角矩阵时,模型(5.5)等价于分别对每个性状拟合一个单变量 GBLUP 模型。

用 sommer 包拟合该多变量模型的 R 代码为

```
 A = mmer(cbind(T1,…,TnT) ~x1+x2+…+xp ,
 random= ~ vs(GID,Gu=G), rcov= ~ vs(units), data=dat_F)
```

其中 `y` 和 `GID` 再次是数据集 `dat_F` 中对应于响应变量和基因型的列名,而 `T1`, …, `TnT` 是 `dat_F` 中对应于待使用性状的响应变量矩阵(`y`)的列名;类似地,`x1`, `x2`, …, `xp` 是拟合过程中要包含的 $p$ 个协变量的列名(见下面示例 3 的 R 代码)。其余参数与模型 5.3 的 R 代码中描述的相同。

=== 示例 3

为了说明多性状基因组模型(5.5)(M3)的拟合,我们考虑与示例 1 和示例 2 相同的数据集,但增加了性状 $(y_2)$ 以探索双性状基因组模型的实施。使用了与示例 1 相同的 CV 策略。除模型(5.5)外,我们还评估了一个通过为 $bold(Sigma)_T$ 考虑对角结构得到的子模型,即 $bold(Sigma)_T = "Diag"(sigma_(T_1)^2, sigma_(T_2)^2)$。该模型记为 M32。

结果见表 5.3。平均而言,两个评估模型(M3 和 M32)在两个性状的两个标准(MSE 和 PC)上表现出相似的性能,但在所有划分中都观察到略微有利于模型 M3 的更好表现。对于性状 T1,较简单的模型(M32)给出的 MSE 比模型 M3 大 0.785%,而较复杂的模型(M3)的 PC 仅比模型 M32 的 PC 大 1.066%。第二个性状(T2)的差异更小,M32 的平均 MSE 仅比模型 M3 相应值大 0.165%,而 M3 的 PC 仅比 M32 的 PC 大 0.046%。

#tabx("5.3", [双性状模型(5.5)的预测性能], {
table(columns: (1.47fr, 1.68fr, 1.68fr, 1.68fr, 1.68fr, 1.68fr, 1.68fr, 1.58fr, 1.58fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 3 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 4, align: center + horizon)[#text(weight: "bold")[M3]],
    table.cell(colspan: 4, align: center + horizon)[#text(weight: "bold")[M32]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T1]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T2]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T1]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.6959],
  table.cell(align: left + horizon)[0.6954],
  table.cell(align: left + horizon)[0.0978],
  table.cell(align: left + horizon)[0.984],
  table.cell(align: left + horizon)[0.6973],
  table.cell(align: left + horizon)[0.6939],
  table.cell(align: left + horizon)[0.0982],
  table.cell(align: left + horizon)[0.9835],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.4476],
  table.cell(align: left + horizon)[0.6851],
  table.cell(align: left + horizon)[0.1411],
  table.cell(align: left + horizon)[0.9256],
  table.cell(align: left + horizon)[0.4526],
  table.cell(align: left + horizon)[0.6759],
  table.cell(align: left + horizon)[0.1409],
  table.cell(align: left + horizon)[0.9253],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.494],
  table.cell(align: left + horizon)[0.5448],
  table.cell(align: left + horizon)[0.0446],
  table.cell(align: left + horizon)[0.9846],
  table.cell(align: left + horizon)[0.503],
  table.cell(align: left + horizon)[0.5315],
  table.cell(align: left + horizon)[0.0436],
  table.cell(align: left + horizon)[0.985],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.4636],
  table.cell(align: left + horizon)[0.6125],
  table.cell(align: left + horizon)[0.1258],
  table.cell(align: left + horizon)[0.9665],
  table.cell(align: left + horizon)[0.4674],
  table.cell(align: left + horizon)[0.6079],
  table.cell(align: left + horizon)[0.1266],
  table.cell(align: left + horizon)[0.9663],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.6398],
  table.cell(align: left + horizon)[0.5496],
  table.cell(align: left + horizon)[0.1588],
  table.cell(align: left + horizon)[0.9306],
  table.cell(align: left + horizon)[0.6413],
  table.cell(align: left + horizon)[0.5489],
  table.cell(align: left + horizon)[0.1596],
  table.cell(align: left + horizon)[0.93],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.3598],
  table.cell(align: left + horizon)[0.5192],
  table.cell(align: left + horizon)[0.0691],
  table.cell(align: left + horizon)[0.9775],
  table.cell(align: left + horizon)[0.3632],
  table.cell(align: left + horizon)[0.5134],
  table.cell(align: left + horizon)[0.0693],
  table.cell(align: left + horizon)[0.9772],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.6864],
  table.cell(align: left + horizon)[0.514],
  table.cell(align: left + horizon)[0.0273],
  table.cell(align: left + horizon)[0.9953],
  table.cell(align: left + horizon)[0.691],
  table.cell(align: left + horizon)[0.5094],
  table.cell(align: left + horizon)[0.0272],
  table.cell(align: left + horizon)[0.9951],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.3104],
  table.cell(align: left + horizon)[0.5421],
  table.cell(align: left + horizon)[0.2011],
  table.cell(align: left + horizon)[0.9492],
  table.cell(align: left + horizon)[0.3187],
  table.cell(align: left + horizon)[0.5267],
  table.cell(align: left + horizon)[0.2],
  table.cell(align: left + horizon)[0.9482],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.4394],
  table.cell(align: left + horizon)[0.678],
  table.cell(align: left + horizon)[0.1983],
  table.cell(align: left + horizon)[0.9468],
  table.cell(align: left + horizon)[0.4359],
  table.cell(align: left + horizon)[0.6833],
  table.cell(align: left + horizon)[0.2005],
  table.cell(align: left + horizon)[0.9452],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.6685],
  table.cell(align: left + horizon)[0.6575],
  table.cell(align: left + horizon)[0.0838],
  table.cell(align: left + horizon)[0.974],
  table.cell(align: left + horizon)[0.6759],
  table.cell(align: left + horizon)[0.644],
  table.cell(align: left + horizon)[0.0837],
  table.cell(align: left + horizon)[0.9738],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.5205 (0.142)],
  table.cell(align: left + horizon)[0.5998 (0.074)],
  table.cell(align: left + horizon)[0.1148 (0.061)],
  table.cell(align: left + horizon)[0.9634 (0.024)],
  table.cell(align: left + horizon)[0.5246 (0.141)],
  table.cell(align: left + horizon)[0.5935 (0.076)],
  table.cell(align: left + horizon)[0.115 (0.061)],
  table.cell(align: left + horizon)[0.963 (0.024)],
)
}, size: 7.1pt, long: false)

此外,注意表 5.1 和表 5.2 中的单变量模型与表 5.3 中的多变量模型之间的差异并不显著(仅在平均意义上表 5.2 中的模型比表 5.1 中的模型更好),因为在不同划分之间 MSE 和 PC 观察到较大的标准差,在这种情况下表明多变量模型无助于提高感兴趣性状(第一个性状)的预测精度。但正如前面所评论的,通过更多相关的辅助次性状和更大规模、质量良好的数据集,可以获得这种益处。

获得表 5.3 结果的 R 代码见附录 6。在该附录末尾的注释行中,还提供了用于一种 CV 策略的代码,当我们有兴趣评估双变量模型的性能时,其中只有性状 y2 在测试数据集中缺失,而另一个性状(y1)的所有信息可用。这在以下实际应用中可能有用:感兴趣的是用容易或便宜测量的相关性状的表型信息来预测难以或昂贵测量的性状(Calus and Veerkamp 2011; Jiang et al. 2015)。当然,该代码可以针对任何其他相关策略进行调整。

类似地,就像单变量基因组线性混合模型(5.4)一样,模型(5.5)可以直接扩展到考虑基因型 × 环境互作项的模型。下面我们针对平衡情形做这件事,为此假设对于每个环境 $i = 1, dots, I$,对 $J$ 个品系测量了 $n_T$ 个性状 $Y_(i j t) (t = 1, dots, n_T)$ 的表型。用矩阵记号表示,扩展的 G×E 模型(5.4)加固定效应 $(bold(X) bold(beta))$ 为

#eqn("5.6")[$ bold(Y) = (upright(bold(1))_(I J) times.o bold(I)_(n_T)) bold(mu) + bold(X) bold(beta) + bold(Z)_L bold(b)_1 + bold(Z)_(E L) bold(b)_2 + bold(epsilon.alt) \, $]

其中 $bold(Y) = [bold(Y)_1^("T"), dots, bold(Y)_I^("T")]^("T")$,$bold(Y)_i = [bold(Y)_(i 1)^("T"), dots, bold(Y)_(i J)^("T")]^("T")$,$bold(Y)_(i j) = [Y_(i j 1), dots, Y_(i j n_T)]^("T")$,$i = 1, dots, I, j = 1, dots, J$,$upright(1)_(I J)$ 是 $I J$ 阶全 1 向量,$bold(I)_(n_T)$ 是 $n_T$ 维单位矩阵,$bold(mu) = (mu_1, dots, mu_(n_T))^("T")$ 是含一般特定性状均值的向量,$bold(Z)_L = upright(1)_I times.o bold(I)_(n_T J)$ 和 $bold(Z)_(E L) = bold(I)_(I J n_T)$ 分别是基因型随机效应 $(bold(b)_1)$ 的关联矩阵和基因型 × 环境互作随机效应 $(bold(b)_2)$ 的关联矩阵,其中 $bold(b)_1 = [bold(g)_1^("T"), dots, bold(g)_J^("T")]^("T")$ 且 $bold(b)_2 = [bold(g)_(2 1)^("T"), dots, bold(g)_(2 I)^("T")]^("T")$,$bold(g)_j = [g_(j 1), dots, g_(j n_T)]^("T")$,$bold(g)_(2 i) = [bold(g)_(2 i 1)^("T"), dots, bold(g)_(2 i J)^("T")]^("T")$ 以及 $bold(g)_(2 i j) = [g_(2 i j 1), dots, g_(2 i j n_T)]^("T")$,$i = 1, dots, I, j = 1, dots, J$。此外,假设 $bold(epsilon) = [bold(epsilon)_1^("T"), dots, bold(epsilon)_I^("T")]^("T") tilde.op N(bold(0), bold(I)_(I J) times.o bold(R)_(n_T))$,$bold(b)_1 tilde.op N(bold(0), bold(G) times.o bold(Sigma)_T)$,$bold(b)_2 tilde.op N(bold(0), bold(Sigma)_E times.o bold(G) times.o bold(Sigma)_(2 T))$。

这表明,当 $bold(Sigma)_T$、$bold(Sigma)_(2 T)$、$bold(Sigma)_E$ 和 $bold(R)$ 为对角矩阵时,模型(5.6)等价于分别对每个性状拟合一个单变量 GBLUP 模型。

=== 示例 4

为了说明模型(5.6)的拟合和评估过程,我们考虑了一个包含两个性状信息的数据集,其中 150 个品系各在两个环境中进行了表型测量,共计 300 个双变量表型数据点。此外,还有利用标记信息计算得到的品系基因组关系矩阵。

第一个所探索的模型记为 M4,它对模型(5.6)中的所有分量采用非结构方差—协方差矩阵,除了假设 $bold(Sigma)_E = bold(I)_I$,即模型假定环境间具有相同的方差—协方差。除该模型(M4)外,还探索了三个子模型:M42,它对性状之间的遗传方差—协方差采用对角结构 $bold(Sigma)_(2 T) = "Diag"(sigma_(1 T_1)^2, sigma_(1 T_2)^2)$;模型 M43,其中 $bold(Sigma)_(1 T) = "Diag"(sigma_(1 T_1)^2, sigma_(1 T_2)^2)$ 且 $bold(Sigma)_(2 T) = "Diag"(sigma_(2 T_1)^2, sigma_(2 T_2)^2)$;以及模型 M44,它与 M43 相同,但对误差假定了对角方差—协方差矩阵结构 $bold(R) = "Diag"(sigma_(e_1)^2, sigma_(e_2)^2)$。

结果见表 5.4,从中可以观察到,对于性状 1(GY),在两个标准(MSE 和 PC)下最佳性能都由更复杂的模型 M4 获得。对于该性状(GY),模型 M42、M43 和 M44 的 MSE 分别比模型 M4 的 MSE 大 7.53%、8.21% 和 8.17%。对于同一性状(GY),模型 M4 的 PC 分别比模型 M42、M43 和 M44 的 PC 大 47.73%、52.24% 和 72.57%。

#tabx("5.4", [模型(5.6)的一些子模型的预测性能], {
table(columns: (1.47fr, 1.68fr, 1.68fr, 1.68fr, 1.68fr, 1.58fr, 1.68fr, 1.68fr, 1.68fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 3 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(colspan: 4, align: center + horizon)[#text(weight: "bold")[M4]],
    table.cell(colspan: 4, align: center + horizon)[#text(weight: "bold")[M42]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T1(籽粒产量,GY)]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T2(容重,Testwt)]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T1(籽粒产量,GY)]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[T2(容重,Testwt)]],
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0.1895],
  table.cell(align: left + horizon)[0.5962],
  table.cell(align: left + horizon)[1.0291],
  table.cell(align: left + horizon)[0.6416],
  table.cell(align: left + horizon)[0.1717],
  table.cell(align: left + horizon)[0.5691],
  table.cell(align: left + horizon)[0.9357],
  table.cell(align: left + horizon)[0.6942],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0.2414],
  table.cell(align: left + horizon)[0.5091],
  table.cell(align: left + horizon)[0.8139],
  table.cell(align: left + horizon)[0.6466],
  table.cell(align: left + horizon)[0.2444],
  table.cell(align: left + horizon)[0.5127],
  table.cell(align: left + horizon)[0.7199],
  table.cell(align: left + horizon)[0.6965],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0.2638],
  table.cell(align: left + horizon)[0.8089],
  table.cell(align: left + horizon)[1.2914],
  table.cell(align: left + horizon)[0.5875],
  table.cell(align: left + horizon)[0.2324],
  table.cell(align: left + horizon)[0.5661],
  table.cell(align: left + horizon)[1.0839],
  table.cell(align: left + horizon)[0.7705],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0.475],
  table.cell(align: left + horizon)[0.1266],
  table.cell(align: left + horizon)[0.9975],
  table.cell(align: left + horizon)[0.7118],
  table.cell(align: left + horizon)[0.4856],
  table.cell(align: left + horizon)[0.101],
  table.cell(align: left + horizon)[1.0271],
  table.cell(align: left + horizon)[0.6846],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0.2728],
  table.cell(align: left + horizon)[0.2237],
  table.cell(align: left + horizon)[0.8053],
  table.cell(align: left + horizon)[0.6897],
  table.cell(align: left + horizon)[0.272],
  table.cell(align: left + horizon)[0.2402],
  table.cell(align: left + horizon)[0.8],
  table.cell(align: left + horizon)[0.683],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0.2919],
  table.cell(align: left + horizon)[0.7391],
  table.cell(align: left + horizon)[1.031],
  table.cell(align: left + horizon)[0.5288],
  table.cell(align: left + horizon)[0.29],
  table.cell(align: left + horizon)[0.373],
  table.cell(align: left + horizon)[0.6211],
  table.cell(align: left + horizon)[0.7809],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[0.2413],
  table.cell(align: left + horizon)[0.4145],
  table.cell(align: left + horizon)[1.0778],
  table.cell(align: left + horizon)[0.7836],
  table.cell(align: left + horizon)[0.3155],
  table.cell(align: left + horizon)[0.2617],
  table.cell(align: left + horizon)[1.1276],
  table.cell(align: left + horizon)[0.7808],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[0.1696],
  table.cell(align: left + horizon)[0.7954],
  table.cell(align: left + horizon)[1.0456],
  table.cell(align: left + horizon)[0.538],
  table.cell(align: left + horizon)[0.1785],
  table.cell(align: left + horizon)[0.4238],
  table.cell(align: left + horizon)[1.1182],
  table.cell(align: left + horizon)[0.726],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[0.2412],
  table.cell(align: left + horizon)[0.8813],
  table.cell(align: left + horizon)[1.0937],
  table.cell(align: left + horizon)[0.4014],
  table.cell(align: left + horizon)[0.3293],
  table.cell(align: left + horizon)[0.3998],
  table.cell(align: left + horizon)[1.9201],
  table.cell(align: left + horizon)[0.6492],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[0.2078],
  table.cell(align: left + horizon)[0.9006],
  table.cell(align: left + horizon)[1.4155],
  table.cell(align: left + horizon)[0.3746],
  table.cell(align: left + horizon)[0.2704],
  table.cell(align: left + horizon)[0.6108],
  table.cell(align: left + horizon)[1.7571],
  table.cell(align: left + horizon)[0.6505],
  table.cell(align: left + horizon)[平均(标准差)],
  table.cell(align: left + horizon)[0.2594 (0.085)],
  table.cell(align: left + horizon)[0.5995 (0.275)],
  table.cell(align: left + horizon)[1.0601 (0.186)],
  table.cell(align: left + horizon)[0.5904 (0.132)],
  table.cell(align: left + horizon)[0.279 (0.089)],
  table.cell(align: left + horizon)[0.4058 (0.166)],
  table.cell(align: left + horizon)[1.1111 (0.422)],
  table.cell(align: left + horizon)[0.7116 (0.051)],
)
}, size: 7.1pt, long: false)

对于第二个性状(Testwt),模型 M4 也表现出最佳性能,但仅在 MSE 标准下:模型 M42、M43 和 M44 的 MSE 分别比模型 M4 相应的 MSE 大 4.81%、6.44% 和 10.08%,这也表明随着模型相对于 M4 变得更简单、待估计参数更少,MSE 性能呈现逐渐退化的模式。就 PC 而言,最佳性能由模型 M42 取得,其性能分别比模型 M4、M43 和 M44 高 20.54%、0.583% 和 2.247%。

附录 7 给出了用 sommer 包重现表 5.4 结果的 R 代码。在该代码的末尾,我们还包含了探索其他方差—协方差结构的基本代码。具体而言,这是用于探索具有跨环境异质遗传方差—协方差矩阵 $bold(Sigma)_(2 T)$ 的模型的代码,即 $bold(g)_(2 i) tilde.op N(bold(0), bold(G) times.o bold(Sigma)_(2 i T))$,$i = 1, dots, I$,并假定它们跨环境独立。

== 5.6　结语

Henderson 和 Quaas(1976)在动物育种中提出的多性状线性模型,与单性状建模相比,在纳入相关性状以提高预测精度方面,以及在获得最优且简化的总育种值选择指数方面,都可以带来益处(Okeke et al. 2017)。

当目标是预测与廉价次性状相关的难以测量或昂贵的性状时,使用多性状模型有助于开发更好的基因组选择策略。同样,利用高遗传力次性状可以提高低遗传力关键性状的预测精度(Jia and Jannink 2012; Muranty et al. 2015)。此外,这可以与利用快速育种方法获得的性状信息相结合,以缩短育种周期并加速育种计划(Ghosh et al. 2018; Watson et al. 2019)。

虽然多性状模型的优势已有明确记载,但它需要更大的数据集和更多的计算资源,因为需要估计额外参数(遗传协方差和误差协方差),这可能会影响基因组预测的准确性。此外,在实施复杂混合线性模型时,特别是在使用小数据集时,常常会出现收敛问题。

尽管多性状模型的应用在遗传相关、遗传力、训练群体组成和数据集大小方面可以很容易地调整,但在使用这些方法提高基因组预测准确性时,还需要仔细考虑其他一些因素(Lorenz and Smith 2015; Covarrubias-Pazaran et al. 2018)。例如,在单变量和多变量模型之间做有偏和次优的选择,可能源于使用了在待测试个体上测量的辅助性状,但适当的交叉验证策略有助于确定将多性状信息与多性状模型结合的有用性(Runcie and Cheng 2019)。

=== 附录 1

#eqn(none)[$ f_(bold(b) divides bold(Y)) (bold(b) \| bold(y)) prop f_(bold(Y) divides bold(b)) (bold(y) \| bold(b)) f_(bold(b)) (bold(b))\
 prop 1 / (2 pi sigma^2)^(- n / 2) exp [- frac(1, 2 sigma^2) (bold(y) - bold(X) bold(beta) - bold(Z b))^("T") (bold(y) - bold(X) bold(beta) - bold(Z b)) - 1 / 2 bold(b)^("T") bold(D)^(- 1) bold(b)]\
 prop exp [- 1 / 2 bold(b)^("T") (bold(D)^(- 1) + sigma^(- 2) bold(Z)^("T") bold(Z)) bold(b) - sigma^(- 2) (bold(y) - bold(X) bold(beta))^("T") bold(Z) bold(b)]\
 prop exp [- 1 / 2 (bold(b) - tilde(bold(b)))^("T") tilde(bold(D))^(- 1) (bold(b) - tilde(bold(b)))] $]

$bold(D)^tilde.op = (bold(D)^(-1) + sigma^(-2) bold(Z)^("T") bold(Z))^(-1)$ 且 $bold(b)^tilde.op = sigma^(-2) bold(D)^tilde.op bold(Z)^("T") (bold(y) - bold(X) bold(beta))$。因此 $bold(b) divides bold(Y) = bold(y) tilde.op N_q (bold(b)^tilde.op, bold(D)^tilde.op)$。

=== 附录 2

因为 (ABAᵀ + C)⁻¹ = C⁻¹ − C⁻¹A(AᵀC⁻¹A + B⁻¹)⁻¹AᵀC⁻¹(Johnson and Wichern 2002),于是

#eqn(none)[$ bold(D)^tilde.op = (bold(D) + sigma^(- 2) bold(Z)^("T") bold(Z))^(- 1) = bold(D) - bold(D) bold(Z)^("T") (bold(Z D) bold(Z)^("T") + sigma^2 bold(I)_n)^(- 1) bold(Z) bold(D) $]

因此

#eqn(none)[$ "tr" (bold(D)^tilde.op^(\( t \)) bold(D)^(- 1)) = "tr" [(bold(D)^(\( t \)) - bold(D)^(\( t \)) bold(Z)^("T") (bold(Z) bold(D)^(\( t \)) bold(Z)^("T") + sigma^(2 \( t \)) bold(I)_n)^(- 1) bold(Z) bold(D)^(\( t \))) bold(D)^(- 1)] \
  = sum_(k = 1)^K sigma_k^(2 \( t \)) / sigma_k^2 [q_k - sigma_k^(2 \( t \)) "tr" (bold(A)_k bold(Z)_k^T bold(V)^(- \( t \)) bold(Z)_k)] \, $]

其中 $bold(V)^(-(t)) = (bold(Z) bold(D)^((t)) bold(Z)^"T" + sigma^(2(t)) bold(I)_n)^(-1)$。

=== 附录 3

因为

#eqn(none)[$ exp [- 1 / 2 (bold(y) - bold(X) bold(beta))^("T") bold(V)^(- 1) (bold(y) - bold(X) bold(beta))] = exp {- 1 / 2 [bold(beta)^("T") bold(X)^("T") bold(V)^(- 1) bold(X) bold(beta) - 2 bold(y)^("T") bold(V)^(- 1) bold(X) bold(beta) + bold(y)^("T") bold(V)^(- 1) bold(y)]}\
 = exp {- 1 / 2 (bold(beta) - tilde(bold(beta)))^("T") bold(X)^("T") bold(V)^(- 1) bold(X) (bold(beta) - tilde(bold(beta))) + 1 / 2 tilde(bold(beta))^("T") bold(X)^("T") bold(V)^(- 1) bold(X) tilde(bold(beta)) - 1 / 2 bold(y)^("T") bold(V)^(- 1) bold(y)} \, $]

其中 $bold(beta)^tilde.op = (bold(X)^("T") bold(V)^(-1) bold(X))^(-1) bold(X)^("T") bold(V)^(-1) bold(y)$,

#eqn(none)[$ f (bold(theta) \| bold(y)) prop integral lr(|bold(V)|)^(- 1 / 2) / (2 pi)^(n / 2) exp [- 1 / 2 (bold(y) - bold(X) bold(beta))^("T") bold(V)^(- 1) (bold(y) - bold(X) bold(beta))] med d bold(beta) med\
 prop lr(|bold(V)|)^(- 1 / 2) lr(|bold(X)^("T") bold(V)^(- 1) bold(X)|)^(- 1 \/ 2) exp {- 1 / 2 [bold(y)^("T") bold(V)^(- 1) bold(y) - tilde(bold(beta))^("T") bold(X)^("T") bold(V)^(- 1) bold(X) tilde(bold(beta))]}\
 prop lr(|bold(V)|)^(- 1 / 2) lr(|bold(X)^("T") bold(V)^(- 1) bold(X)|)^(1 \/ 2) exp {- 1 / 2 [bold(y)^("T") bold(V)^(- 1) bold(y) - 2 tilde(bold(beta))^("T") bold(X)^("T") bold(V)^(- 1) bold(X) tilde(bold(beta)) + tilde(bold(beta))^("T") bold(X)^("T") bold(V)^(- 1) bold(X) tilde(bold(beta))]}\
 prop lr(|bold(V)|)^(- 1 / 2) lr(|bold(X)^("T") bold(V)^(- 1) bold(X)|)^(- 1 \/ 2) exp {- 1 / 2 (bold(y) - bold(X) tilde(bold(beta)))^("T") bold(V)^(- 1) (bold(y) - bold(X) tilde(bold(beta)))} $]

=== 附录 4

例 1 的 R 代码:

```
rm(list=ls())
library(sommer)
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
#Genomic relationship matrix derived from markers
dat_M = scale(dat_M)
G = tcrossprod(dat_M)/dim(dat_M)[2]
dat_F$GID = factor(dat_F$GID,levels=row.names(G))
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#10 random partitions
K = 10
n = dim(dat_F)[1]
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Example 1
#GBLUP model
Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 dat_F$y_NA = dat_F$y
 dat_F$y_NA[Pos_tst] = NA
 #M1
 A = mmer(y_NA ~ 1,na.method.Y='include', random= ~ vs(GID,Gu=G),
 rcov= ~ vs(units), data=dat_F,verbose=FALSE)
 #BLUPs
 #bv = A$U$`u:GID`$y_NA
 yp = fitted(A)$dataWithFitted$y_NA.fitted
 #Prediction of testing
 yp_ts = yp[Pos_tst]
 #MSEP and Cor
 Tab$MSEP[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 Tab$Cor[k] = cor(dat_F$y[Pos_tst],yp_ts)
 #M10
 A2 = mmer(y_NA ~ 1,na.method.Y='include', random= ~ vs(GID),
 rcov= ~ vs(units), data=dat_F,verbose=FALSE)
 yp2 = fitted(A2)$dataWithFitted$y_NA.fitted
 #Prediction of testing
 yp2_ts = yp2[Pos_tst]
 #MSEP
 Tab$MSEP10[k] = mean((dat_F$y[Pos_tst]-yp2_ts)^2)
 Tab$Cor10[k] = cor(dat_F$y[Pos_tst],yp2_ts)
}
```

=== 附录 5

```
#Example 2
rm(list=ls())
library(sommer)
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
#Genomic relationship matrix derived from markers
dat_M = scale(dat_M)
G = tcrossprod(dat_M)/dim(dat_M)[2]
dat_F$GID = factor(dat_F$GID,levels=row.names(G))
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#10 random partitions
K = 10
n = dim(dat_F)[1]
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Model (5.4)
#Y = mu + Env + GID + GID:Env
Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
dat_F$Env_GID = paste(dat_F$Env,dat_F$GID,sep='_')
GE = kronecker(diag(length(unique(dat_F$Env))),G)
rnGWE = expand.grid(row.names(G),unique(dat_F$Env))
row.names(GE) = paste(rnGWE[,2],rnGWE[,1],sep='_')
colnames(GE) = row.names(GE)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 dat_F$y_NA = dat_F$y
 dat_F$y_NA[Pos_tst] = NA
 #M2
 A = mmer(y_NA ~ Env,na.method.Y='include',
 random= ~ vs(GID,Gu=G)+ vs(Env_GID,Gu = GE),
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 yp = fitted(A)$dataWithFitted$y_NA.fitted
 #Prediction of testing
 yp_ts = yp[Pos_tst]
 #MSEP
 Tab$MSEP[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 Tab$Cor[k] = cor(dat_F$y[Pos_tst],yp_ts)
 #M20
 A20 = mmer(y_NA ~ Env,na.method.Y='include',
 random= ~ vs(GID)+vs(Env_GID),
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 yp20 = fitted(A20)$dataWithFitted$y_NA.fitted
 #Prediction of testing
 yp20_ts = yp20[Pos_tst]
 Tab$MSEP20[k] = mean((dat_F$y[Pos_tst]-yp20_ts)^2)
 Tab$Cor20[k] = cor(dat_F$y[Pos_tst],yp20_ts)
 #M11
 A = mmer(y_NA ~ Env,na.method.Y='include',
 random= ~ vs(GID,Gu=G),
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 yp = fitted(A)$dataWithFitted$y_NA.fitted
 #Prediction of testing
 yp_ts = yp[Pos_tst]
 Tab$MSEP11[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 Tab$Cor11[k] = cor(dat_F$y[Pos_tst],yp_ts)
 #M10a: Model1 (5.4) plus environment effects but with G = IJ
 A = mmer(y_NA ~ Env,na.method.Y='include',
 random= ~ vs(GID),
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 yp = fitted(A)$dataWithFitted$y_NA.fitted
 #Prediction of testing
 yp_ts = yp[Pos_tst]
 Tab$MSEP10a[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 Tab$Cor10a[k] = cor(dat_F$y[Pos_tst],yp_ts)
}
#Basic code to implement model (5.4) with an unstructured form for Sigma_E
A = mmer(y~ Env, na.method.Y='include',
 random= ~ vs(GID,Gu=G)+vs(us(Env),GID,Gu=G),
 rcov= ~ vs(units), data=dat_F)
#Basic code to implement model (5.4) with heterogeneous environment variances
A = mmer(y ~ Env, ,
 random= ~ vs(GID,Gu=G)+
 vs(ds(Env),GID,Gu=G),#or vs(at(Env),GID,Gu=G)
 rcov= ~ vs(units), data=dat_F)
#Y = mu + Env + GID + GID:ENV
#Basic code to implement model (5.4) with heterogeneous environment and residuals variances
A = mmer(y ~ Env,
 random= ~ vs(GID,Gu=G)+ vs(ds(Env),GID,Gu=G),
 rcov= ~ vs(ds(Env),units),
 data=dat_F)
```

=== 附录 6

```
rm(list=ls())
library(sommer)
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
#Genomic relationship matrix derived from markers
dat_M = scale(dat_M)
G = tcrossprod(dat_M)/dim(dat_M)[2]
dat_F$GID = factor(dat_F$GID,levels=row.names(G))
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#10 random partitions
K = 10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
```

```
#Example 3
Tab = data.frame(PT = 1:K)
set.seed(1)
for(k in 1:K)
{
 #M3
 Pos_tst = PT[,k]
 dat_F$y_NA = dat_F$y
 dat_F$y_NA[Pos_tst] = NA
 dat_F$y2_NA = dat_F$y2
 dat_F$y2_NA[Pos_tst] = NA
 A = mmer(cbind(y_NA,y2_NA) ~ 1,na.method.Y='include',
 random= ~ vs(GID,Gu=G) ,
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 #BLUPs
 b_ls = A$U$`u:GID`
 b_T1 = b_ls$y_NA# Trait 1
 b_T2 = b_ls$y2_NA# Trait 2
 b_mat = cbind(b_T1,b_T2)
 Pos = match(dat_F$GID,names(b_ls$y_NA))
 #Y "fitted"
 yp = A$fitted + b_mat[Pos,]
 #Prediction of testing for both traits
 yp_ts = yp[Pos_tst,1]# Trait 1
 y2p_ts = yp[Pos_tst,2]# Trait 2
 #MSEP and Cor
 #Trait 1
 Tab$MSEP_T1[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 Tab$Cor_T1[k] = cor(dat_F$y[Pos_tst],yp_ts)
 #Trait 2
 Tab$MSEP_T2[k] = mean((dat_F$y2[Pos_tst]-y2p_ts)^2)
 Tab$Cor_T2[k] = cor(dat_F$y2[Pos_tst],y2p_ts)
 #M32: Sigma_T diagonal
 A = mmer(cbind(y_NA,y2_NA) ~ 1,na.method.Y='include',
 random= ~ vs(GID,Gu=G,Gtc=diag(2)),
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 #BLUPs
 b_ls = A$U$`u:GID`
 b_T1 = b_ls$y_NA# Trait 1
 b_T2 = b_ls$y2_NA# Trait 2
 b_mat = cbind(b_T1,b_T2)
 Pos = match(dat_F$GID,names(b_ls$y_NA))
 #Y "fitted"
 yp = A$fitted + b_mat[Pos,]
 #Prediction of testing
 yp_ts = yp[Pos_tst,1]# Trait 1
 y2p_ts = yp[Pos_tst,2]# Trait 2
 #MSEP and Cor
 #Trait 1
 Tab$MSEP_T1_32[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 Tab$Cor_T1_32[k] = cor(dat_F$y[Pos_tst],yp_ts)
#Trait 2
 Tab$MSEP_T2_32[k] = mean((dat_F$y2[Pos_tst]-y2p_ts)^2)
 Tab$Cor_T2_32[k] = cor(dat_F$y2[Pos_tst],y2p_ts)
 # #M3
 # #dat_F$y2_NA = dat_F$y2
 # dat_F$y_NA = dat_F$y# Trait T1 is not NA
 # A = mmer(cbind(y_NA,y2_NA) ~ 1,na.method.Y='include',
 #  random= ~ vs(GID,Gu=G),
 #  rcov= ~ vs(units),#tolparinv = 1e-2,
 #  data=dat_F,verbose=FALSE)
 # #BLUPs
 # b_ls = A$U$`u:GID`
 # b_T1 = b_ls$y_NA# Trait 1
 # b_T2 = b_ls$y2_NA# Trait 2
 # b_mat = cbind(b_T1,b_T2)
 # Pos = match(dat_F$GID,names(b_ls$y_NA))
 # #Y "fitted"
 # yp = A$fitted + b_mat[Pos,]
 # #Prediction of testing
 # yp_ts = yp[Pos_tst,1]# Trait 1
 # y2p_ts = yp[Pos_tst,2]# Trait 2
 # #MSEP
 # Tab$MSEP_T1_31[k] = mean((dat_F$y[Pos_tst]-yp_ts)^2)
 # Tab$Cor_T1_31[k] = cor(dat_F$y[Pos_tst],yp_ts)
 # Tab$MSEP_T2_31[k] = mean((dat_F$y2[Pos_tst]-y2p_ts)^2)
 # Tab$Cor_T2_31[k] = cor(dat_F$y2[Pos_tst],y2p_ts)
 }
```

=== 附录 7

```
#Example 4
rm(list=ls())
library(sommer)
load('dat_ls_E4.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
dat_F = transform(dat_F, GID = as.character(GID))
#Genomic relationship matrix derived from markers
G = dat_ls$G
dat_F$GID = factor(dat_F$GID,levels=row.names(G))
dat_F = dat_F[order(dat_F$Env,dat_F$GID),]
#Fitting model M4 with data set
#A = mmer(cbind(GY,TESTWT) ~ Env,na.method.Y='include',
# random= ~ vs(GID,Gu=G) + vs(Env_GID,Gu=GE) ,
# rcov= ~ vs(units),
# data=dat_F,verbose=FALSE)
#Example 4
#10 random partitions
n = dim(dat_F)[1] ;K = 10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
#Model 5.6
#Y = mu + Env + GID + GID:Env + e
Tab = data.frame(PT = 1:K)
set.seed(1)
dat_F$Env_GID = paste(dat_F$Env,dat_F$GID,sep='_')
GE = kronecker(diag(length(unique(dat_F$Env))),G)
rnGWE = expand.grid(row.names(G),unique(dat_F$Env))
row.names(GE) = paste(rnGWE[,2],rnGWE[,1],sep='_')
colnames(GE) = row.names(GE)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 #M4
 Pos_tst = PT[,k]
 dat_F$GY_NA = dat_F$GY
 dat_F$GY_NA[Pos_tst] = NA
 dat_F$TESTWT_NA = dat_F$TESTWT
 dat_F$TESTWT_NA[Pos_tst] = NA
 A = mmer(cbind(GY_NA,TESTWT_NA ) ~ Env,na.method.Y='include',
 random= ~ vs(GID,Gu=G) + vs(Env_GID,Gu=GE) ,
 rcov= ~ vs(units),tolparinv = 1,
 data=dat_F,verbose=FALSE)
 #BLUPs
 b_ls = A$U$`u:GID`
 b_T1 = b_ls$GY_NA# Trait 1
 b_T2 = b_ls$TESTWT_NA# Trait 2
 b_mat = cbind(b_T1,b_T2)
 Pos = match(dat_F$GID,names(b_ls$TESTWT))
 #Y "fitted"
 yp = data.frame(A$fitted + b_mat[Pos,] )
 colnames(yp) = names(b_ls)
 plot(dat_F$GY,yp$GY_NA);abline(a=0,b=1)
 #Prediction of testing of both traits
 yp_tst = yp[Pos_tst,]
 #plot(dat_F$y2,yp[,2]); abline(a=0,b=1)
 #MSEP and Cor
 #Trait 1
 Tab$MSEPT1[k] = mean((dat_F$GY[Pos_tst]-yp_tst$GY_NA)^2)
 Tab$CorT1[k] = cor(dat_F$GY[Pos_tst],yp_tst$TESTWT_NA)
 #Trait 2
 Tab$MSEPT2[k] = mean((dat_F$TESTWT[Pos_tst]-yp_tst$TESTWT_NA)^2)
 Tab$CorT2[k] = cor(dat_F$TESTWT[Pos_tst],yp_tst$TESTWT_NA)
 #M42
 A42 = mmer(cbind(GY_NA,TESTWT_NA) ~ Env,na.method.Y='include',
 random= ~ vs(GID,Gu=G) + vs(Env_GID,Gu=GE,Gtc=diag(2)) ,
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 #BLUPs
 b_ls = A42$U$`u:GID`
 b_T1 = b_ls$GY_NA# Trait 1
 b_T2 = b_ls$TESTWT_NA# Trait 2
 b_mat = cbind(b_T1,b_T2)
 Pos = match(dat_F$GID,names(b_ls$TESTWT))
 #Y "fitted"
 yp = data.frame(A$fitted + b_mat[Pos,] )
 colnames(yp) = names(b_ls)
 #plot(dat_F$GY,yp$GY_NA);abline(a=0,b=1)
 #Prediction of testing of both traits
 yp_tst = yp[Pos_tst,]
 #MSEP and Cor
 #Trait 1
 Tab$MSEPT1_42[k] = mean((dat_F$GY[Pos_tst]-yp_tst$GY_NA)^2)
 Tab$CorT1_42[k] = cor(dat_F$GY[Pos_tst],yp_tst$TESTWT_NA)
 #Trait 2
 Tab$MSEPT2_42[k] = mean((dat_F$TESTWT[Pos_tst]-yp_tst$TESTWT_NA)^2)
 Tab$CorT2_42[k] = cor(dat_F$TESTWT[Pos_tst],yp_tst$TESTWT_NA)
 #M43
 A43 = mmer(cbind(GY_NA,TESTWT_NA) ~ Env,na.method.Y='include',
 random= ~ vs(GID,Gu=G,Gtc=diag(2)) +
 vs(Env_GID,Gu=GE,Gtc=diag(2)) ,
 rcov= ~ vs(units),
 data=dat_F,verbose=FALSE)
 #BLUPs
 b_ls = A43$U$`u:GID`
 b_T1 = b_ls$GY_NA# Trait 1
 b_T2 = b_ls$TESTWT_NA# Trait 2
 b_mat = cbind(b_T1,b_T2)
 Pos = match(dat_F$GID,names(b_ls$TESTWT))
 #Y "fitted"
 yp = data.frame(A$fitted + b_mat[Pos,] )
 colnames(yp) = names(b_ls)
 #plot(dat_F$GY,yp$GY_NA);abline(a=0,b=1)
 #Prediction of testing of both traits
 yp_tst = yp[Pos_tst,]
 #MSEP and Cor
 #Trait 1
 Tab$MSEPT1_43[k] = mean((dat_F$GY[Pos_tst]-yp_tst$GY_NA)^2)
 Tab$CorT1_43[k] = cor(dat_F$GY[Pos_tst],yp_tst$TESTWT_NA)
 #Trait 2
 Tab$MSEPT2_43[k] = mean((dat_F$TESTWT[Pos_tst]-yp_tst$TESTWT_NA)^2)
 Tab$CorT2_43[k] = cor(dat_F$TESTWT[Pos_tst],yp_tst$TESTWT_NA)
 A44 = mmer(cbind(GY_NA,TESTWT_NA) ~ Env,na.method.Y='include',
 random= ~ vs(GID,Gu=G,Gtc=diag(2)) +
 vs(Env_GID,Gu=GE,Gtc=diag(2)) ,
 rcov= ~ vs(units,Gtc=diag(2)),
 data=dat_F,verbose=FALSE)
 #A44$sigma
 #BLUPs
 b_ls = A44$U$`u:GID`
 b_T1 = b_ls$GY_NA# Trait 1
 b_T2 = b_ls$TESTWT_NA# Trait 2
 b_mat = cbind(b_T1,b_T2)
 Pos = match(dat_F$GID,names(b_ls$TESTWT))
 #Y "fitted"
 yp = data.frame(A$fitted + b_mat[Pos,] )
 colnames(yp) = names(b_ls)
 #plot(dat_F$GY,yp$GY_NA);abline(a=0,b=1)
 #Prediction of testing of both traits
 yp_tst = yp[Pos_tst,]
 #MSEP and Cor
 #Trait 1
 Tab$MSEPT1_44[k] = mean((dat_F$GY[Pos_tst]-yp_tst$GY_NA)^2)
 Tab$CorT1_44[k] = cor(dat_F$GY[Pos_tst],yp_tst$TESTWT_NA)
 #Trait 2
 Tab$MSEPT2_44[k] = mean((dat_F$TESTWT[Pos_tst]-yp_tst$TESTWT_NA)^2)
 Tab$CorT2_44[k] = cor(dat_F$TESTWT[Pos_tst],yp_tst$TESTWT_NA)
 cat('k=',k,'\n')
}
#Model 5.6 with Sigma_2T different for each Env
A4 = mmer(cbind(GY,TESTWT)~Env,
 random = ~vs(GID,Gu=G)+vs(ds(Env),GID,Gu=G),data=dat_F,
 rcov= ~ vs(units))
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Araus JL, Cairns JE (2014) Field high-throughput phenotyping: the new crop breeding frontier. Trends Plant Sci 19(1):52–61],
  [\[2\]], [Bates D, Maechler M, Bolker B, Walker S (2015) Fitting linear mixed-effects models using lme4. J Stat Softw 67(1):1–48],
  [\[3\]], [Borman S (2004) The expectation maximization algorithm: a short tutorial. https://www.lri.fr/\~sebag/COURS/EM\_algorithm.pdf],
  [\[4\]], [Brown H, Prescott R (2014) Applied mixed models in medicine. John Wiley & Sons, Hoboken, NJ],
  [\[5\]], [Budhlakoti N, Mishra DC, Rai A, Lal SB, Chaturvedi KK, Kumar RR (2019) A comparative study of single-trait and multi-trait genomic selection. J Comput Biol 26(10):1100–1112],
  [\[6\]], [Burgueño J, de los Campos G, Weigel K, Crossa J (2012) Genomic prediction of breeding values when modeling genotype × environment interaction using pedigree and dense molecular markers. Crop Sci 52(2):707–719],
  [\[7\]], [Cabrera-Bosquet L, Crossa J, von Zitzewitz J, Serret MD, Luis Araus J (2012) High-throughput phenotyping and genomic selection: the frontiers of crop breeding converge F. J Integr Plant Biol 54(5):312–320],
  [\[8\]], [Calus MP, Veerkamp RF (2011) Accuracy of multi-trait genomic selection using different methods. Genet Select Evol 43(1):26. https://doi.org/10.1186/1297-9686-43-26],
  [\[9\]], [Cappa EP, de Lima BM, da Silva-Junior OB, Garcia CC, Mansfield SD, Grattapaglia D (2019) Improving genomic prediction of growth and wood traits in Eucalyptus using phenotypes from non-genotyped trees by single-step GBLUP. Plant Sci 284:9–15],
  [\[10\]], [Covarrubias-Pazaran G (2016) Genome-assisted prediction of quantitative traits using the R package sommer. PLoS One 11(6):e0156744],
  [\[11\]], [Covarrubias-Pazaran G (2018) Software update: moving the R package sommer to multivariate mixed models for genome-assisted prediction. https://doi.org/10.1101/354639],
  [\[12\]], [Covarrubias-Pazaran G, Schlautman B, Diaz-Garcia L, Grygleski E, Polashock J, Johnson-Cicalese J et al (2018) Multivariate GBLUP improves accuracy of genomic selection for yield and fruit weight in biparental populations of Vaccinium macrocarpon Ait. Front Plant Sci 9:1310],
  [\[13\]], [Crossa J, Pérez-Rodríguez P, Cuevas J, Montesinos-López O, Jarquín D, de los Campos G et al (2017) Genomic selection in plant breeding: methods, models, and perspectives. Trends Plant Sci 22(11):961–975],
  [\[14\]], [Finch WH, Bolin JE, Kelley K (2019) Multilevel modeling using R. CRC Press, Boca Raton, FL],
  [\[15\]], [Ghosh S, Watson A, Gonzalez-Navarro OE, Ramirez-Gonzalez RH, Yanes L, Mendoza-Suárez M et al (2018) Speed breeding in growth chambers and glasshouses for crop breeding and model plant research. Nat Protoc 13(12):2944–2963],
  [\[16\]], [Goldstein H (2011) Multilevel statistical models. Wiley, Hoboken, NJ],
  [\[17\]], [Harville DA (1974) Bayesian inference for variance components using only error contrasts. Biometrika 61(2):383–385],
  [\[18\]], [Harville DA (1977) Maximum likelihood approaches to variance component estimation and to related problems. J Am Stat Assoc 72(358):320–338],
  [\[19\]], [Harville DA (1985) Decomposition of prediction error. J Am Stat Assoc 80(389):132–138],
  [\[20\]], [Henderson CR (1950) Estimation of genetic parameters. Ann Math Stat 21:309–310],
  [\[21\]], [Henderson CR (1975) Best linear unbiased estimation and prediction under a selection model. Biometrics 31:423–447],
  [\[22\]], [Henderson CR, Quaas RL (1976) Multiple trait evaluation using relatives’ records. J Anim Sci 43(6):1188–1197],
  [\[23\]], [Jarquín D, Crossa J, Lacaze X, Du Cheyron P, Daucourt J, Lorgeou J et al (2014) A reaction norm model for genomic selection using high-dimensional genomic and environmental data. Theor Appl Genet 127(3):595–607],
  [\[24\]], [Jennrich RI, Sampson PF (1976) Newton-Raphson and related algorithms for maximum likelihood variance component estimation. Technometrics 18(1):11–17],
  [\[25\]], [Jennrich RI, Schluchter MD (1986) Unbalanced repeated-measures models with structured covariance matrices. Biometrics 42:805–820],
  [\[26\]], [Jia Y, Jannink JL (2012) Multiple-trait genomic selection methods increase genetic value prediction accuracy. Genetics 192(4):1513–1522],
  [\[27\]], [Jiang J, Zhang Q, Ma L, Li J, Wang Z, Liu JF (2015) Joint prediction of multiple quantitative traits using a Bayesian multivariate antedependence model. Heredity 115(1):29–36],
  [\[28\]], [Johnson RA, Wichern DW (2002) Applied multivariate statistical analysis. Prentice Hall, Upper Saddle River, NJ],
  [\[29\]], [Krause MR, González-Pérez L, Crossa J, Pérez-Rodríguez P, Montesinos-López O, Singh RP et al (2019) Hyperspectral reflectance-derived relationship matrices for genomic prediction of grain yield in wheat. G3 9(4):1231–1247],
  [\[30\]], [Laird NM, Ware JH (1982) Random-effects models for longitudinal data. Biometrics 38:963–974],
  [\[31\]], [Leyland AH, Goldstein H (2001) Multilevel modelling of health statistics. Wiley, Hoboken, NJ],
  [\[32\]], [Lindstrom MJ, Bates DM (1988) Newton–Raphson and EM algorithms for linear mixed-effects models for repeated-measures data. J Am Stat Assoc 83(404):1014–1022],
  [\[33\]], [Lorenz AJ, Smith KP (2015) Adding genetically distant individuals to training populations reduces genomic prediction accuracy in barley. Crop Sci 55(6):2657–2667],
  [\[34\]], [Martini JW, Crossa J, Toledo FH, Cuevas J (2020) On Hadamard and Kronecker products in covariance structures for genotype × environment interaction. Plant Genome 13:e20033],
  [\[35\]], [McLean RA, Sanders WL, Stroup WW (1991) A unified approach to mixed linear models. Am Stat 45(1):54–64],
  [\[36\]], [Meeker W, Hong Y, Escobar L (2011) Degradation models and analyses. In: Encyclopedia of statistical sciences. Wiley, Hoboken, NJ. https://doi.org/10.1002/0471667196.ess7148],
  [\[37\]], [Meuwissen THE, Hayes BJ, Goddard ME (2001) Prediction of total genetic values using genome-wide dense marker maps. Genetics 157:1819–1829],
  [\[38\]], [Montesinos-López OA, Montesinos-López A, Crossa J, Toledo FH, Pérez-Hernández O, Eskridge KM, Rutkoski J (2016) A genomic Bayesian multi-trait and multi-environment model. G3 6(9):2725–2744],
  [\[39\]], [Muranty H, Troggio M, Sadok IB, Al Rifaï M, Auwerkerken A, Banchi E et al (2015) Accuracy and responses of genomic selection on key traits in apple breeding. Horticult Res 2(1):1–12],
  [\[40\]], [Okeke UG, Akdemir D, Rabbi I, Kulakow P, Jannink JL (2017) Accuracies of univariate and multivariate genomic prediction models in African cassava. Genet Sel Evol 49(1):88],
  [\[41\]], [Patterson HD, Thompson R (1971) Recovery of inter-block information when block sizes are unequal. Biometrika 58:545–554],
  [\[42\]], [Piepho HP, Möhring J, Melchinger AE, Büchse A (2008) BLUP for phenotypic selection in plant breeding and variety testing. Euphytica 161(1–2):209–228],
  [\[43\]], [Pinheiro JC, Bates DM (2000) Mixed-effects models in S and S-PLUS. Springer, New York],
  [\[44\]], [Poland J, Endelman J, Dawson J, Rutkoski J, Wu S, Manes Y et al (2012) Genomic selection in wheat breeding using genotyping-by-sequencing. Plant Genome 5(3):103–113],
  [\[45\]], [Raudenbush SW, Bryk AS (2002) Hierarchical linear models: applications and data analysis methods. Sage Publications, Inc, Thousand Oaks, CA],
  [\[46\]], [Rencher AC (2008) Linear models in statistics. Wiley, Hoboken, NJ],
  [\[47\]], [Robinson GK (1991) That BLUP is a good thing: the estimation of random effects. Stat Sci 6(1):15–32],
  [\[48\]], [Runcie D, Cheng H (2019) Pitfalls and remedies for cross validation with multi-trait genomic prediction methods. G3 9(11):3727–3741],
  [\[49\]], [Searle SR (1993) Applying the EM algorithm to calculating ML and REML estimates of variance components. In: Paper invited for the 1993 American Statistical Association Meeting, San Francisco],
  [\[50\]], [Searle SR, Casella G, McCulloch CE (2006) Variance components. Wiley, Hoboken, NJ],
  [\[51\]], [Speelman D, Heylen K, Geeraerts D (eds) (2018) Mixed-effects regression models in linguistics. Springer, New York],
  [\[52\]], [Stroup WW (2012) Generalized linear mixed models: modern concepts, methods and applications. CRC Press, Boca Raton, FL],
  [\[53\]], [VanRaden PM (2008) Efficient methods to compute genomic predictions. J Dairy Sci 91:4414–4423],
  [\[54\]], [Wang X, Xu Y, Hu Z, Xu C (2018) Genomic selection methods for crop improvement: current status and prospects. Crop J 6(4):330–340],
  [\[55\]], [Watson A, Hickey LT, Christopher J, Rutkoski J, Poland J, Hayes BJ (2019) Multivariate genomic selection and potential of rapid indirect selection with speed breeding in spring wheat. Crop Sci 59(5):1945–1959],
  [\[56\]], [West BT, Welch KB, Galecki AT (2014) Linear mixed models: a practical guide using statistical software. CRC Press, Boca Raton, FL],
  [\[57\]], [Zuur A, Ieno EN, Walker N, Saveliev AA, Smith GM (2009) Mixed effects models and extensions in ecology with R. Springer Science & Business Media, New York],
)

