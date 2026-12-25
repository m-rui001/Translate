// 第 2 章  Preprocessing Tools for Data Preparation
// 自动生成，请勿手改；修改 translated/ch02_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 2 章　数据准备的预处理工具

== 2.1　固定效应还是随机效应

如第 1 章所述，固定效应模型（用于设计试验、回归模型、基因组预测模型等）通常推荐在以下情形使用：所研究的水平（由科学家收集）是研究中唯一感兴趣的水平，并且解释变量中观测到的水平或数量被当作非随机的。因此，固定因素被定义为一种分类或分组变量，用来表示特定条件，研究者已把研究中感兴趣的所有水平（或条件）都纳入模型。这意味着固定效应是与连续协变量或分类因素水平相关的未知常数参数，存在于任何固定效应或混合效应（固定效应 + 随机效应）模型中。固定效应模型或混合效应模型中这些固定参数的估计通常具有内在意义，因为它们表明了协变量与响应变量之间的关系。固定效应可以与连续协变量相关联，例如以千克计的动物体重、以吨/公顷计的玉米产量、参考测试的评分或社会经济水平，它们具有连续取值范围；也可以与性别、杂交种或组别处理等分类因素相关联。这意味着当我们对整个目标总体进行推断时，固定效应是最佳选择。

随机因素是一种分类变量，其水平可以从具有不同研究水平的总体中随机抽样，例如从总体中随机抽取的教室、地区、牛群或诊所。随机因素的所有可能水平并未全部出现在数据集中，但研究者的意图是根据所选因素水平的样本，对全部水平的总体作出推断。把随机因素纳入分析，是为了评估随机因素各水平对因变量的改变，并把数据分析结果推广到总体随机因素的所有水平。这意味着随机效应由随机变量表示（并非观测到的变量），我们通常假定这些随机变量具有某种特定分布，其中正态分布最为常见。基于上述原因，当我们想对目标总体的所有水平进行推断时，建议使用随机效应。

== 2.2　最佳线性无偏估计与最佳线性无偏预测

本节介绍 BLUE 与 BLUP 的概念和术语。由于这两个概念与混合模型有关，我们给出如下线性混合模型：

#eqn("2.1")[$ bold(Y) = bold(X) bold(beta) + bold(Z u) + bold(epsilon) \, $]

其中 $bold(Y)$ 是阶为 $n times 1$ 的响应变量向量，$bold(X)$ 是阶为 $n times p$ 的固定效应设计矩阵，$beta$ 是阶为 $p times 1$ 的 $beta$ 系数向量，$bold(Z)$ 是阶为 $n times q$ 的随机效应设计矩阵，$bold(u)$ 是服从 $N(0, bold(Sigma))$ 的随机效应向量，其中 $bold(Sigma)$ 是维数为 $q times q$ 的随机效应方差—协方差矩阵；$bold(epsilon)$ 是服从 $N(0, bold(R))$ 的残差向量，其中 $bold(R)$ 是维数为 $n times n$ 的残差效应方差—协方差矩阵。$bold(Y)$ 的无条件均值为 $E(bold(Y)) = bold(X) bold(beta)$，而给定随机效应时 $bold(Y)$ 的条件均值为 $E(bold(Y) | bold(u)) = bold(X) bold(beta) + bold(Z) bold(u)$。Henderson（1950, 1963, 1973, 1975, 1984）提出了一种联合“估计”参数 $beta$ 和 $bold(u)$ 的解法，即求解混合模型方程（MME）

#eqn("2.2")[$ mat(delim: "(", bold(X)^("T") bold(R)^(- 1) bold(X), bold(X)^("T") bold(R)^(- 1) bold(Z);  bold(Z)^("T") bold(R)^(- 1) bold(X), bold(Z)^("T") bold(R)^(- 1) bold(Z) + bold(Sigma)^(- 1)) vec(hat(bold(beta)),  hat(bold(u))) = vec(bold(X)^("T") bold(R)^(- 1) bold(y),  bold(Z)^("T") bold(R)^(- 1) bold(y)) $]

对 $beta$ 求得的解是 BLUE，对 $bold(u)$ 求得的解是 BLUP。

虽然这个求 $hat(bold(beta))$ 和 $hat(bold(u))$ 估计的表达式看起来可能相当复杂，但当观测数量大于固定效应数量与随机效应数量之和（$p + q$）时，它相当高效，因为只需计算小矩阵 $bold(R)$ 和 $bold(Sigma)$ 的逆。此外，为求得 $hat(bold(beta))$ 和 $hat(bold(u))$ 的解而需要求逆的左端矩阵阶为 $(p + q) times (p + q)$，在某些应用中这大大小于维数为 $n times n$ 的矩阵 $bold(V) = bold(Z) bold(Sigma) bold(Z)^("T") + bold(R)$；利用 $hat(bold(beta)) = (bold(X)^("T") bold(V)^(-1) bold(X))^(-1) bold(X)^("T") bold(V)^(-1) bold(y)$ 以及 $hat(bold(u)) = bold(Sigma) bold(Z)^("T") (bold(y) - bold(X) hat(bold(beta)))$，同样可以方便地求得这些参数的解。在两种求法中，对 $hat(bold(beta))$ 和 $hat(bold(u))$ 都假定协方差矩阵已知，但在实践中这些矩阵会被替换为估计值，所得结果称为经验 BLUE（EBLUE）和经验 BLUP（EBLUP）。

如果参数的线性组合能够由观测的无条件均值（仅涉及固定效应）的线性组合构造出来，就称为可估函数（Littell et al. 1996）。可估函数不依赖于随机效应。下面我们给出可估函数的形式化定义。

=== 可估函数的定义

若存在矩阵 $bold(T)$ 使得

#eqn(none)[$ bold(T)^("T") bold(E) (bold(Y)) = bold(T)^("T") bold(X) bold(beta) = bold(K)^("T") bold(beta) forall bold(beta) . $]

则称 $bold(K)^("T") bold(beta)$ 是可估的。检验候选矩阵是否可估的一种方法是利用以下结果：

#eqn(none)[$ bold(K)^("T") bold(beta) med "is" med "estimable" med "if" \, "and" med "only" med "if" \, bold(K)^("T") (bold(X)^("T") bold(X))^(-) (bold(X)^("T") bold(X)) = bold(K)^("T") \, $]

其中 $(bold(X)^("T") bold(X))^(-)$ 表示 $bold(X)^("T") bold(X)$ 的广义逆。诸如回归系数、处理均值、处理差异、对比以及析因试验中的简单效应等数量，都是可估函数的常见例子，它们所得的估计也是 BLUE 的例子（Littell et al. 2006）。BLUE 对应于宽泛推断（broad inference），因为它们对研究中的整个总体都有效，用 Zeger 等人（1998）的术语来说，也称为总体平均推断。表 2.1 给出了若干回归模型和一些常见试验设计的预测变量，并给出了预测变量的一些可估函数和不可估函数。

#tabx("2.1", [一些常见有用线性模型的各预测变量及部分可估与不可估函数], {
table(columns: (2.20fr, 2.20fr, 2.20fr, 2.20fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(align: left + horizon)[#text(weight: "bold")[预测变量]],
    table.cell(align: left + horizon)[#text(weight: "bold")[可估函数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[不可估函数]]
  ),
  table.cell(align: left + horizon)[完全随机设计（CRD）],
  table.cell(align: left + horizon)[$eta_i = eta_0 + tau_i$],
  table.cell(align: left + horizon)[$eta_0 + tau_i, tau_i - tau_(i'), i != i'$],
  table.cell(align: left + horizon)[$tau_i, eta_0$],
  table.cell(align: left + horizon)[随机完全区组设计（RCBD）],
  table.cell(align: left + horizon)[$eta_(i j) = eta_0 + tau_i + b_j$, $b_j tilde.op N(0, sigma_b^2)$],
  table.cell(align: left + horizon)[$eta_0 + tau_i, tau_i - tau_(i'), i != i'$],
  table.cell(align: left + horizon)[$tau_i, eta_0$],
  table.cell(align: left + horizon)[回归],
  table.cell(align: left + horizon)[$eta_i = eta_0 + sum_(j = 1)^p x_(i j) beta_j$],
  table.cell(align: left + horizon)[$eta_0 + sum_(j = 1)^p x_(i j) beta_j$, $eta_0 + x_(i j) beta_j$],
  table.cell(align: left + horizon)[$eta_0$],
  table.cell(align: left + horizon)[完全随机设计中的裂区设计],
  table.cell(align: left + horizon)[$eta_(i j k) = eta_0 + alpha_i + alpha(r)_(i k) + beta_j + (alpha beta)_(i j)$，$beta_j tilde.op N(0, sigma_beta^2)$，$(alpha beta)_(i j) tilde.op N(0, sigma_(alpha beta)^2)$，$alpha(r)_(i k) tilde.op N(0, sigma_(alpha(r))^2)$],
  table.cell(align: left + horizon)[$eta_0 + alpha_i$],
  table.cell(align: left + horizon)[$eta_0$],
  table.cell(align: left + horizon)[随机完全区组设计中的裂区设计],
  table.cell(align: left + horizon)[$eta_(i j k) = eta_0 + alpha_i + r_k + alpha(r)_(i k) + beta_j + (alpha beta)_(i j)$，$beta_j tilde.op N(0, sigma_beta^2)$，$(alpha beta)_(i j) tilde.op N(0, sigma_(alpha beta)^2)$，$r_k tilde.op N(0, sigma_r^2)$，$alpha(r)_(i k) tilde.op N(0, sigma_(alpha(r))^2)$],
  table.cell(align: left + horizon)[$eta_0 + alpha_i$],
  table.cell(align: left + horizon)[$eta_0$],
)
}, size: 8.3pt, long: false)

表 2.1 表明，用于获得 BLUE 的可估函数只是固定效应的线性组合，其推断关注的是整个目标总体上的平均表现。尽管固定效应有许多可能的线性组合可供用 BLUE 估计，其中最重要的处理均值（表示为 $eta_0 + tau_i$）、处理间差异 $tau_i - tau_(i')$ 以及简单效应。一般而言，最常见的 BLUE 可以利用表达式 $upright("BLUE") = g^(-1)(bold(X) hat(bold(beta)))$ 从任何拟合好的广义混合模型中获得，其中 $g^(-1)(dot)$ 是拟合该广义混合模型所用的逆连接函数，其推断与总体范围的平均（宽泛推断）有关。

可估性很重要，因为许多模型不是满秩的，例如方差分析（ANOVA）模型：在这些模型中，对效应本身求解估计方程并没有内在意义，其解完全取决于所用的广义逆。理论指出，构造广义逆的方式有无穷多种。可估函数与广义逆无关，因而具有可赋予的意义；也就是说，尽管效应估计本身没有任何正当解释，可估函数却有（Stroup 2012）。接下来给出一个在随机完全区组设计下求基因型（处理）BLUE 的例子。

=== 例 1

在随机完全区组设计中评价的五个基因型的籽粒产量。该试验的数据如表 2.2 所示。给出此例是为了说明估计基因型 BLUE 的过程。

#tabx("2.2", [随机完全区组设计下五个基因型的籽粒产量（Yield）], {
table(columns: (0.74fr, 1.05fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[区组]],
    table.cell(align: left + horizon)[#text(weight: "bold")[基因型]],
    table.cell(align: left + horizon)[#text(weight: "bold")[产量]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[5.25],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[6.25],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[4.5],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[5.5],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[6.5],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[9.5],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[6.75],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[4.25],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[6.5],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[6.25],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[5.5],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[4.5],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[5.25],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[8.75],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[6.75],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[6],
)
}, size: 8.8pt, long: false)

下面给出使用 lme4 库拟合混合模型、对表 2.2 数据估计基因型 BLUE 的 R 代码：

```
Data_RCBD=read.table("Example_RCBD.csv", header =T, sep = ",")
Data_RCBD
library(lme4)
Data_RCBD$Genotype=as.factor(Data_RCBD$Genotype)
Data_RCBD$Block=as.factor(Data_RCBD$Block)
Fitted=lmer(Yield~ Genotype + (1 | Block), Data_RCBD)
Fitted
####Extracting design matrix of fixed effects (Intercept and Genotype)
X=Fitted@pp$X
X=X[!duplicated(X), ]
X
####Extracting the beta coefficients
Beta=Fitted@beta #fixef(Fitted)
####Obtaining the BLUEs of genotypes
BLUEs_Gen=X%*%Beta
BLUEs_Gen
```

上述代码表明，基因型被指定为固定效应，而区组被指定为随机效应。需要指出的是，两个效应都转换成了因子。该拟合模型的输出如下。

```
> Fitted
Linear mixed model fit by REML ['lmerMod']
Formula: Yield ~ Genotype + (1 | Block)
 Data: Data_RCBD
REML criterion at convergence: 43.1701
Random effects:
 Groups Name Std.Dev.
 Block (Intercept) 0.6922
 Residual 0.6739
Number of obs: 20, groups: Block, 4
Fixed Effects:
(Intercept) Genotype2 Genotype3 Genotype4 Genotype5
 5.688 2.688 0.625 -1.125 0.125
> ####Extracting design matrix
> X=Fitted@pp$X
> X=X[!duplicated(X), ]
> X
 (Intercept) Genotype2 Genotype3 Genotype4 Genotype5
1 1 0 0 0 0
5 1 1 0 0 0
9 1 0 1 0 0
13  1 0 0 1 0
17  1 0 0 0 1
> ####Extracting the fixed effects
> Beta=Fitted@beta
> ####Obtaining the BLUEs of genotypes
> BLUEs_Gen=X%*%Beta
> BLUEs_Gen
 [,1]
1 5.6875
5 8.3750
9 6.3125
13 4.5625
17 5.8125
```

上述代码表明，区组随机效应的标准差为 0.6922，而残差的标准差为 0.6739。在“Fixed Effects”部分，可以找到固定效应的 $beta$ 系数估计，由此可获得每个基因型的 BLUE。利用 `Fitted@pp$X` 可以提取 lmer 实现的固定效应设计矩阵，利用 `X[!duplicated(X),]` 可以删除因区组而产生的重复行。然后，利用 `Fitted@beta` 提取固定效应的 $beta$ 系数，最后利用 `X%*%Beta` 得到每个基因型的 BLUE。由于基因型（处理）的可估函数（表 2.1）是 $eta_0 + tau_i$，每个基因型的 BLUE 计算为 5.688 + 0 = 5.688（基因型 1 的 BLUE）、5.688 + 2.688 = 8.376（基因型 2 的 BLUE）、5.688 + 0.625 = 6.313（基因型 3 的 BLUE）、5.688 − 1.125 = 4.563（基因型 4 的 BLUE）以及 5.688 + 0.125 = 5.813（基因型 5 的 BLUE）。由于对于更复杂的模型，求基因型的 BLUE 可能相当繁琐，可以直接用以下几行代码获得：

```
library(lsmeans)
Lsmeans_Gen=lsmeans(Fitted,~ Genotype)
#Lsmeans_Gen
BLUEs_Gen=data.frame(GID=Lsmeans_Gen$Genotype,
 BLUEs=Lsmeans_Gen$lsmean,
 SE_BLUEs=Lsmeans_Gen$SE)
BLUEs_Gen
```

这样我们得到

```
> BLUEs_Gen
 GID BLUEs SE_BLUEs
1 1 5.6875 0.4830459
2 2 8.3750 0.4830459
3 3 6.3125 0.4830459
4 4 4.5625 0.4830459
5 5 5.8125 0.4830459
```

=== 可预测函数

固定效应和随机效应的线性组合 $bold(K)^("T") bold(beta) + bold(M)^("T") bold(u)$ 称为可预测函数，也就是说，它们可以由条件均值的线性组合构成：如果 $bold(K)^("T") bold(beta)$ 可估，则 $bold(K)^("T") bold(beta) + bold(M)^("T") bold(u)$ 是一个可预测函数。基于这些可预测函数的推断称为窄泛推断（narrow inference）；与宽泛推断不同，它包含随机效应等额外项，并把注意力限制在抽样随机水平的一个组上（Littell et al. 2006）。然后，把从混合模型方程（2.2）得到的估计代入可预测函数，$bold(K)^("T") hat(bold(beta)) + bold(M)^("T") hat(bold(u))$ 就给出相应可预测函数的最佳线性无偏预测（BLUP）。从理论观点看，BLUP 预期比 BLUE 具有更好的基因型预测准确性，这对于选择新品种或者甚至用于选择亲本的遗传值（加性效应）都很重要（Piepho et al. 2008）。在基于 BLUP 的选择之前，作物育种中的选择基于基因型的简单算术均值或 BLUE，这些也可以在混合模型框架下基于固定基因型效应来计算（Piepho et al. 2008）。

BLUP 在动物科学选择中有悠久的传统，但它在植物育种中的应用却非常晚近。因此，对这两个术语作出清晰区分很重要。

表 2.3 给出了表 2.1 所述相同模型对应的可预测函数。

#tabx("2.3", [表 2.1 中相同模型的一些可预测函数], {
table(columns: (2.20fr, 2.20fr, 2.20fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[模型]],
    table.cell(align: left + horizon)[#text(weight: "bold")[预测变量]],
    table.cell(align: left + horizon)[#text(weight: "bold")[可预测函数]]
  ),
  table.cell(align: left + horizon)[完全随机设计（CRD）],
  table.cell(align: left + horizon)[$eta_i = eta_0 + tau_i$],
  table.cell(align: left + horizon)[无（因为不存在随机效应）],
  table.cell(align: left + horizon)[随机完全区组设计（RCBD）],
  table.cell(align: left + horizon)[$eta_(i j) = eta_0 + tau_i + b_j$，$b_j tilde.op N(0, sigma_b^2)$],
  table.cell(align: left + horizon)[$eta_0 + tau_i + b_j$],
  table.cell(align: left + horizon)[回归],
  table.cell(align: left + horizon)[$eta_i = eta_0 + sum_(j = 1)^p x_(i j) beta_j$],
  table.cell(align: left + horizon)[无（因为不存在随机效应）],
  table.cell(align: left + horizon)[完全随机设计中的裂区设计],
  table.cell(align: left + horizon)[$eta_(i j k) = eta_0 + alpha_i + alpha(r)_(i k) + beta_j + (alpha beta)_(i j)$，$beta_j tilde.op N(0, sigma_beta^2)$，$(alpha beta)_(i j) tilde.op N(0, sigma_(alpha beta)^2)$，$alpha(r)_(i k) tilde.op N(0, sigma_(alpha(r))^2)$],
  table.cell(align: left + horizon)[$eta_0 + alpha_i + beta_j + (alpha beta)_(i j)$],
  table.cell(align: left + horizon)[随机完全区组设计中的裂区设计],
  table.cell(align: left + horizon)[$eta_(i j k) = eta_0 + alpha_i + r_k + alpha(r)_(i k) + beta_j + (alpha beta)_(i j)$，$beta_j tilde.op N(0, sigma_beta^2)$，$(alpha beta)_(i j) tilde.op N(0, sigma_(alpha beta)^2)$，$r_k tilde.op N(0, sigma_r^2)$，$alpha(r)_(i k) tilde.op N(0, sigma_(alpha(r))^2)$],
  table.cell(align: left + horizon)[$eta_0 + alpha_i + beta_j + (alpha beta)_(i j)$],
)
}, size: 8.8pt, long: false)

需要指出的是，BLUE 和 BLUP 并不局限于线性混合模型（式 2.1），因为对于任何拟合好的广义线性混合模型，都可以利用表达式 $upright("BLUP") = g^(-1)(bold(X) hat(bold(beta)) + bold(Z) hat(bold(u)))$ 以近似方式获得它们（Stroup 2012）。例如，表 2.4 给出了在具有固定效应和随机效应的预测变量下一些最流行响应变量的 BLUE 和 BLUP。

#tabx("2.4", [不同类型响应变量的均值响应 BLUE 与条件均值响应 BLUP], {
table(columns: (2.20fr, 2.00fr, 1.58fr, 0.63fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[响应变量类型]],
    table.cell(align: left + horizon)[#text(weight: "bold")[分布]],
    table.cell(align: left + horizon)[#text(weight: "bold")[连接函数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BLUE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[BLUP]]
  ),
  table.cell(align: left + horizon)[连续型],
  table.cell(align: left + horizon)[正态],
  table.cell(align: left + horizon)[恒等],
  table.cell(align: left + horizon)[$bold(X) hat(bold(beta))$],
  table.cell(align: left + horizon)[$bold(X) hat(bold(beta))$+$bold(Z) hat(bold(u))$],
  table.cell(align: left + horizon)[二分类],
  table.cell(align: left + horizon)[二项],
  table.cell(align: left + horizon)[Logit],
  table.cell(align: left + horizon)[$frac(1, 1 + exp (- bold(X) hat(bold(beta))))$],
  table.cell(align: left + horizon)[$frac(1, 1 + exp (- bold(X) hat(bold(beta)) - bold(Z) hat(bold(u))))$],
  table.cell(align: left + horizon)[二分类],
  table.cell(align: left + horizon)[二项],
  table.cell(align: left + horizon)[Probit],
  table.cell(align: left + horizon)[$Phi (bold(X) hat(bold(beta)))$],
  table.cell(align: left + horizon)[$Phi (bold(X) hat(bold(beta)) + bold(Z) hat(bold(u)))$],
  table.cell(align: left + horizon)[计数],
  table.cell(align: left + horizon)[Poisson],
  table.cell(align: left + horizon)[对数],
  table.cell(align: left + horizon)[$exp #scale(x: 180%, y: 180%)[\(] bold(X) hat(bold(beta))$)],
  table.cell(align: left + horizon)[$exp #scale(x: 180%, y: 180%)[\(] bold(X) hat(bold(beta)) + bold(Z) hat(bold(u))$)],
  table.cell(align: left + horizon)[计数],
  table.cell(align: left + horizon)[负二项],
  table.cell(align: left + horizon)[对数],
  table.cell(align: left + horizon)[$exp #scale(x: 180%, y: 180%)[\(] bold(X) hat(bold(beta))$)],
  table.cell(align: left + horizon)[$exp #scale(x: 180%, y: 180%)[\(] bold(X) hat(bold(beta)) + bold(Z) hat(bold(u))$)],
  table.cell(align: left + horizon)[连续比例],
  table.cell(align: left + horizon)[Beta],
  table.cell(align: left + horizon)[Logit],
  table.cell(align: left + horizon)[$frac(1, 1 + exp (- bold(X) hat(bold(beta))))$],
  table.cell(align: left + horizon)[$frac(1, 1 + exp (- bold(X) hat(bold(beta)) - bold(Z) hat(bold(u))))$],
  table.cell(align: left + horizon)[连续正值],
  table.cell(align: left + horizon)[Gamma],
  table.cell(align: left + horizon)[逆],
  table.cell(align: left + horizon)[$frac(1, bold(X) hat(bold(beta)))$],
  table.cell(align: left + horizon)[$frac(1, bold(X) hat(bold(beta)) + bold(Z) hat(bold(u)))$],
)
}, size: 8.3pt, long: false)

总之，仅涉及固定效应的线性组合称为可估函数，它们给出 BLUE。求解混合模型方程可得到形如 $bold(K)^("T") bold(beta)$ 的线性组合的估计即 BLUE。固定效应与随机效应的线性组合称为可预测函数。求解混合模型方程可得到预测值即 BLUP，用于获得诸如 $bold(K)^("T") bold(beta) + bold(M)^("T") bold(u)$ 这类线性组合的 BLUP。“最佳”一词对 BLUE 和 BLUP 来说都意味着这些估计具有最小均方误差（参见 Searle et al. 2006），尽管各自应用的标准含义不同。

在实际应用中，BLUE 和 BLUP 都无法真正计算出来，因为需要 $bold(R)$ 和 $bold(Sigma)$ 的真实方差—协方差值，而我们只能获得这些方差—协方差矩阵的估计。因此，只可能得到经验 BLUE 和经验 BLUP，因为我们使用方差—协方差参数估计（$hat(bold(R))$ 和 $hat(bold(Sigma))$）来求解关于 $beta$ 和 $bold(u)$ 的混合模型方程。

下面，我们以表 2.2 中已求得基因型 BLUE 的数据集为例，说明如何计算基因型的 BLUP。再次使用 `lmer()` 函数，但现在把基因型假定为随机效应而非固定效应，得到如下拟合模型输出。可以看到，基因型的标准差为 1.3575，区组的标准差为 0.6922，残差的标准差为 0.6739，截距等于 6.15。

```
> #####BLUP of genotypes
> Fitted2=lmer(Yield~ (1|Genotype) + (1 | Block), Data_RCBD)
> Fitted2
Linear mixed model fit by REML ['lmerMod']
Formula: Yield ~ (1 | Genotype) + (1 | Block)
 Data: Data_RCBD
REML criterion at convergence: 58.8152
Random effects:
 Groups Name Std.Dev.
 Genotype (Intercept) 1.3575
 Block (Intercept) 0.6922
 Residual 0.6739
Number of obs: 20, groups: Genotype, 5; Block, 4
Fixed Effects:
(Intercept)
 6.15
```

从拟合模型（`Fitted2`）中，我们现在用 `fixef(Fitted2)` 提取截距，用 `c(ranef(Fitted2)$Genotype)` 提取基因型的随机效应；然后把这两项相加，得到基因型的 BLUP（称为 `BLUP_Gen2`）；最后，我们计算同一批基因型的 BLUP 与前面所得 BLUE 之间的相关系数。该相关系数等于 1，这表明不应期待基因型的 BLUP 与 BLUE 在使用上有很大差异；不过，也有大量经验证据表明应当优先选择 BLUP 而非 BLUE，而且两者并不总是产生相同的结果。

```
> #####Fixed effect=Intercept######
> Intercept=fixef(Fitted2)
> str(Intercept)
Named num 6.15
 - attr(*, "names")= chr "(Intercept)"
> #####Random effects of genoytpes
> U_ref=c(ranef(Fitted2)$Genotype)
> U_ref
$'(Intercept)'
[1] -0.4356567 2.0958619 0.1530686 -1.4953621 -0.3179116
> ########BLUP of Genotypes#####
> BLUP_Gen2=Intercept+U_ref$'(Intercept)'
> BLUP_Gen2
[1] 5.714343 8.245862 6.303069 4.654638 5.832088
> cor(c(BLUEs_Gen),BLUP_Gen2)
[1] 1
```

== 2.3　标记净化

首先，我们定义什么是标记及其重要性。标记有利于构建精确的遗传关系、确定亲本以及鉴定和定位数量性状位点（QTL）。1970 年至 2001 年间，畜牧业的大部分遗传进展都是通过利用系谱和表型信息取得的。然而，在 2001 年人类基因组计划第一版草图完成之后（The International SNP Map Working Group 2001），利用单核苷酸多态性（SNP）进行基因分型的成本开始大幅下降，如今其成本至少降低了 1000 倍。因此，Stonecking（2001）指出，SNP 已成为 DNA 序列变异的“主食”，对于确定家畜和植物育种的遗传潜力至关重要。

然而，同样需要指出的是，人们还发现了其他类型的 DNA 标记，例如限制性片段长度多态性（RFLP）、简单序列重复（SSR）、多样性阵列技术（DArT）、简单序列长度多态性（SSLP）、扩增片段长度多态性（AFLP）等。不过，由于以下一些原因，SNP 已成为检测 DNA 变异的主要标记：（a）SNP 数量丰富，遍布整个基因组，包括基因内区和基因外区（Schork et al. 2000）；（b）它们代表最常见的遗传变异；（c）就 DNA 中的位置而言，它们存在于内含子、外显子、启动子、增强子或基因间区；（d）它们易于通过自动化手段进行评估；（e）其中许多对植物和动物的目标性状有直接影响；（f）它们通常是双等位的；（g）如今它们基因分型便宜且容易。

需要记住，DNA（脱氧核糖核酸）以成对的染色体形式组织，每条染色体遗传自双亲之一。生物体之间发现的多样性源于 DNA 序列的变异以及环境效应。遗传变异非常可观，一个物种的每个个体（同卵双胞胎除外）都具有独特的 DNA 序列。DNA 变异是突变的结果，包括单个核苷酸的替换（单核苷酸多态性，SNP）、不同长度 DNA 片段的插入或缺失（从单个核苷酸到数千个核苷酸），或者 DNA 片段的重复或倒位（Marsjan and Oldenbroek 2007）。因此，基因组由四种不同的核苷酸（A、C、T 和 G）组成。下面我们给出两个重要定义，它们是理解标记如何用于基因组选择的关键。

=== 遗传标记

遗传标记是在染色体上具有已知位置的基因或 DNA 序列，通常用于识别个体，因此它是探索遗传多样性的有力工具。它可以描述为由于基因组位点发生突变或改变而可能产生、并可被观察到的一种变异。遗传标记可以是一段短的 DNA 序列，例如围绕单个碱基对改变的序列（单核苷酸多态性，SNP，见图 2.1），也可以是较长的序列，例如小卫星和微卫星。分子标记可用于分子生物学和生物技术中，在未知 DNA 的混合样本中识别特定 DNA 序列。例如，DNA 被用于寻找有用基因，也用于标记辅助选择、亲子鉴定和食品溯源。在 GS 中，对全基因组测得的遗传标记用于度量个体之间的基因组相似性；从理论上说，这可以比系谱信息更精确。

#figx("figures/ch02_2_Fig1.png", "2.1", [上方 DNA 分子与下方 DNA 分子在单个碱基对位置不同（一个 C/A 多态性）], width: 16.30cm)

标记可用于估计个体之间共享染色体区段的比例，包括识别状态相同（IBS）的基因。需要指出的是，由系谱（$bold(A)$ 矩阵）产生的概率在近亲之间是离散的。例如，全同胞共享 0.5 的相同来源等位基因（基因组），即遗传自共同祖先的等位基因。单核苷酸多态性（SNP）是广泛使用的标记。

作为对此类数据的初步描述性分析，为深入了解基因型数据结构的某些特征，我们可以计算数据中的基因型频率，即每种基因型的比例，这有助于描述基因变异。更常见的基因变异描述是等位基因频率，即每个等位基因在群体中出现的比例；当个体为二倍体时，每个基因由两个等位基因贡献比例（Griffiths et al. 2005）。在一个具有两个等位基因 $A$ 和 $a$ 的二倍体群体中，如果 $n_A$、$n_(A a)$ 和 $n_a$ 是 $n$ 个个体样本中三种基因型（$A A$、$A a$、$a a$）的频率，那么等位基因 $A$ 和 $a$ 的频率分别由 $frac(2 n_A + n_(A a), 2 n) = n_A / n + frac(n_(A a), 2 n)$ 和 $frac(2 n_a + n_(A a), 2 n) = n_a / n + frac(n_(A a), 2 n)$ 给出。此时，频率较低的等位基因称为次等位基因，另一个称为主要等位基因。

为了说明标记的重新编码与净化，考虑以下对八株植物进行七个 SNP 基因分型的例子。

利用表 2.5 中的信息，我们首先找出每个标记的次等位基因（较少见）和主要等位基因（最常见）。在标记 1（SNP1）中，次等位基因是 G，因为 G\_G 仅在八株植物中的一株出现；主要等位基因是 C，因为 C\_C 出现在八株植物中的两株。在 SNP2 中，次等位基因是 G，因为它没有出现在八株植物中的任何一株，而 C\_C 出现在八株中的三株，因此 C 是主要等位基因。在 SNP3 中，次等位基因和主要等位基因分别是 A（A\_A 在 1/8 中观察到）和 T（T\_T 在 2/8 中观察到）。按照这一逻辑，表 2.6 给出了每个标记的次等位基因和主要等位基因。

#tabx("2.5", [八株植物和七个 SNP（记为 SNP1, …, SNP7）的标记信息], {
table(columns: (0.74fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[植株]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP4]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP5]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP6]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP7]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[T\_T],
  table.cell(align: left + horizon)[G\_T],
  table.cell(align: left + horizon)[G\_G],
  table.cell(align: left + horizon)[T\_C],
  table.cell(align: left + horizon)[G\_G],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[A\_A],
  table.cell(align: left + horizon)[G\_T],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[?\_?],
  table.cell(align: left + horizon)[T\_A],
  table.cell(align: left + horizon)[G\_T],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[T\_C],
  table.cell(align: left + horizon)[?\_?],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[G\_G],
  table.cell(align: left + horizon)[?\_?],
  table.cell(align: left + horizon)[T\_T],
  table.cell(align: left + horizon)[T\_T],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[T\_C],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[T\_A],
  table.cell(align: left + horizon)[G\_T],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[T\_T],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[?\_?],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[T\_A],
  table.cell(align: left + horizon)[G\_T],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[?\_?],
  table.cell(align: left + horizon)[G\_G],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[T\_A],
  table.cell(align: left + horizon)[G\_G],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[C\_G],
  table.cell(align: left + horizon)[C\_C],
  table.cell(align: left + horizon)[T\_A],
  table.cell(align: left + horizon)[G\_G],
  table.cell(align: left + horizon)[G\_C],
  table.cell(align: left + horizon)[T\_C],
  table.cell(align: left + horizon)[G\_G],
)
}, size: 7.1pt, long: false)

#tabx("2.6", [每个标记的次等位基因（minorAllele）和主要等位基因（majorAllele）], {
table(columns: (0.84fr, 1.37fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[标记]],
    table.cell(align: left + horizon)[#text(weight: "bold")[次等位基因（minorAllele）]],
    table.cell(align: left + horizon)[#text(weight: "bold")[主要等位基因（majorAllele）]]
  ),
  table.cell(align: left + horizon)[SNP1],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[C],
  table.cell(align: left + horizon)[SNP2],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[C],
  table.cell(align: left + horizon)[SNP3],
  table.cell(align: left + horizon)[A],
  table.cell(align: left + horizon)[T],
  table.cell(align: left + horizon)[SNP4],
  table.cell(align: left + horizon)[T],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[SNP5],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[C],
  table.cell(align: left + horizon)[SNP6],
  table.cell(align: left + horizon)[T],
  table.cell(align: left + horizon)[C],
  table.cell(align: left + horizon)[SNP7],
  table.cell(align: left + horizon)[C],
  table.cell(align: left + horizon)[G],
)
}, size: 8.8pt, long: false)

一旦获得了这些信息（次等位基因和主要等位基因），就可以用来拟合加性效应模型，但首先需要按照以下规则对标记信息重新编码：

#eqn(none)[$ x = {0 med "if" med "the" med "SNP" med "is" med "homozygous" med "for" med "the" med "major" med "allele"\
 1 med "if" med "the" med "SNP" med "is" med "heterozygous"\
 2 med "if" med "the" med "SNP" med "is" med "homozygous" med "for" med "the" med "other" med "allele" $]

按照上述规则以加性效应表示的重新编码信息见表 2.7，其中编码取值变为 0、1 和 2。相应地，缺失的基因型被重新编码为 NA。

#tabx("2.7", [对八株植物和七个 SNP（记为 SNP1, …, SNP7）重新编码为 0、1、2 的标记信息], {
table(columns: (0.74fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[植株]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP4]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP5]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP6]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP7]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[NA],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[NA],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[NA],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[NA],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[NA],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
)
}, size: 7.1pt, long: false)

接下来，我们给出每个标记的次等位基因频率（MAF）、缺失值频率（NA 的频率）以及杂合基因型频率（freHetero）。等位基因频率可以像前面所述那样由基因型频率计算得到，并由此推出次等位基因及其频率；而一旦标记信息按表 2.7 编码，等价地，MAF 也可以计算为表 2.7 中每一列均值除以 2（不考虑缺失值），即 $"MAF" = frac(sum_(i = 1)^(n_c) x_i^(*), 2 n_c)$，其中 $x_i^(*)$（$i = 1, dots, n_c$）是某个标记非缺失个体的编码基因型值。例如，标记 SNP2 的 MAF 等于 $"MAF"_("SNP" 2) = frac(0 + 1 + 1 + 1 + 0 + 0, 2 times 6) = 3 / 12 = 0.25$。其余标记的 MAF 见表 2.8；该表还报告了每个标记的 NA 频率（freqNA），它等于每一列中缺失值（NA）的个数除以个体数（8）。此外，还计算了杂合基因型频率（freqHetero）（即仅统计 1 的总和除以非缺失值个数）。

#tabx("2.8", [每个标记的次等位基因频率（MAF）、缺失值频率（freqNA）和杂合频率（freqHetero）], {
table(columns: (0.84fr, 1.37fr, 1.37fr, 0.74fr, 0.84fr, 1.26fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[标记]],
    table.cell(align: left + horizon)[#text(weight: "bold")[次等位基因（minorAllele）]],
    table.cell(align: left + horizon)[#text(weight: "bold")[主要等位基因（majorAllele）]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAF]],
    table.cell(align: center + horizon)[#text(weight: "bold")[freqNA]],
    table.cell(align: center + horizon)[#text(weight: "bold")[freqHetero]]
  ),
  table.cell(align: left + horizon)[SNP1],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[C],
  table.cell(align: center + horizon)[0.429],
  table.cell(align: center + horizon)[0.125],
  table.cell(align: center + horizon)[0.571],
  table.cell(align: left + horizon)[SNP2],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[C],
  table.cell(align: center + horizon)[0.250],
  table.cell(align: center + horizon)[0.250],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: left + horizon)[SNP3],
  table.cell(align: left + horizon)[A],
  table.cell(align: left + horizon)[T],
  table.cell(align: center + horizon)[0.438],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[SNP4],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[T],
  table.cell(align: center + horizon)[0.438],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[SNP5],
  table.cell(align: left + horizon)[G],
  table.cell(align: left + horizon)[C],
  table.cell(align: center + horizon)[0.438],
  table.cell(align: center + horizon)[0.000],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[SNP6],
  table.cell(align: left + horizon)[T],
  table.cell(align: left + horizon)[C],
  table.cell(align: center + horizon)[0.429],
  table.cell(align: center + horizon)[0.125],
  table.cell(align: center + horizon)[0.571],
  table.cell(align: left + horizon)[SNP7],
  table.cell(align: left + horizon)[C],
  table.cell(align: left + horizon)[G],
  table.cell(align: center + horizon)[0.357],
  table.cell(align: center + horizon)[0.125],
  table.cell(align: center + horizon)[0.429],
)
}, size: 7.8pt, long: false)

数据按这种方式格式化之后，我们就可以计算所有个体两两之间的基因组关系矩阵，即实现遗传相似性矩阵。

需要指出的是，0、1、2 取值的重新编码过程可以使用 synbreed 库自动完成，但我们首先需要把表 2.5 的完整信息载入 R。然后，我们使用该库提供的方法进行重新编码和插补；这些任务所用的代码见附录 1。下面解释输出结果。

首先，我们调用 synbreed 库，然后载入保存在名为 `MarkersToy.csv` 文件中的标记信息，并将其保存到名为 `snp7` 的对象中。当打印出所有标记信息时，可以清楚地看到它与表 2.5 给出的信息一致，只是没有第一列。

```
 > library(synbreed)
> ####Loading the marker information
> snp7 <- read.csv("MarkersToy.csv",header=T)
> snp7=snp7[,-1]
> snp7
 SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
1 C_G C_C T_T G_T G_G T_C G_G
2 C_G C_G A_A G_T C_C C_C G_C
3 C_C ?_? T_A G_T G_C T_C ?_?
4 G_G ?_? T_T T_T G_C T_C G_C
5 C_C C_G T_A G_T G_C T_T C_C
6 ?_? C_G T_A G_T C_C ?_? G_G
7 C_G C_C T_A G_G G_C C_C G_C
8 C_G C_C T_A G_G G_C T_C G_G
```

接下来，我们把 `snp7` 对象（标记信息矩阵）的行重命名为 ID1 到 ID8。然后在该矩阵中选择值等于 `?_?` 的位置，再把这些值替换为 `NA`。最后再次打印 `snp7` 对象，可以看到 `?_?` 的值已被替换为 `NA`。

```
> ####Set names for individuals
> rownames(snp7) <- paste("ID",1:8,sep="")
> pos.NA=which(snp7=="?_?", arr.ind=TRUE)
> snp7[pos.NA]=NA
> snp7
 SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
ID1 C_G C_C T_T G_T G_G T_C G_G
ID2 C_G C_G A_A G_T C_C C_C G_C
ID3 C_C NA T_A G_T G_C T_C NA
ID4 G_G NA T_T T_T G_C T_C G_C
ID5 C_C C_G T_A G_T G_C T_T C_C
ID6 NA C_G T_A G_T C_C NA G_G
ID7 C_G C_C T_A G_G G_C C_C G_C
ID8 C_G C_C T_A G_G G_C T_C G_G
```

之后，把带有标记信息的对象 `snp7` 转换为 `gpData` 类的对象。

```
> ####Creating an object of class 'gpData'
> gp <- create.gpData(geno=snp7)
```

使用函数 `codeGeno()` 并以标记对象 `gp` 作为输入，我们把标记信息重新编码为 0、1、2。然后提取并打印重新编码的标记信息，可以看到用该库执行的重新编码与前面手动得到并在表 2.7 中展示的结果完全一致。

```
> ####Recoding to 0, 1, and 2 values the genotypic data
> gp.coded <-codeGeno(gp)
> Geno_Recoded=gp.coded$geno
> Geno_Recoded
  SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
ID1 1 0 0 1 2 1 0
ID2 1 1 2 1 0 0 1
ID3 0 NA 1 1 1 1 NA
ID4 2 NA 0 2 1 1 1
ID5 0 1 1 1 1 2 2
ID6 NA 1 1 1 0 NA 0
ID7 1 0 1 0 1 0 1
ID8 1 0 1 0 1 1 0
```

最后，我们再次使用函数 `codeGeno()`，但还添加 `input=T` 和 `inpute.type="random"`；它会像以前一样把对象 `gp` 重新编码为 0、1、2，但同时还会使用随机插补方法填补缺失的 NA 单元格。最后展示按 0、1、2 编码的标记矩阵，其中 NA 已用随机方法插补为 0、1、2。需要指出的是，该库还有其他插补选项，例如 `"family"`、`"beagle"`、`"beagleAfterFamily"`、`"beagleNoRand"`、`"beagleAfterFamilyNoRand"` 和 `"fix"`，但每种插补方法的技术细节超出了本书的范围。

```
> ####Recoding to values of 0, 1, and 2 the genotypic data and inputting
> Imputed_Geno<-codeGeno(gp,impute=T,impute.type="random")
> Imputed_Geno$geno
 SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
ID1 1 0 0 1 2 1 0
ID2 1 1 2 1 0 0 1
ID3 0 0 1 1 1 1 2
ID4 2 0 0 2 1 1 1
ID5 0 1 1 1 1 2 2
ID6 2 1 1 1 0 0 0
ID7 1 0 1 0 1 0 1
ID8 1 0 1 0 1 1 0
```

== 2.4　计算基因组关系矩阵的方法

这里描述的三种计算基因组关系矩阵（GRM）的方法基于 VanRaden（2008）的论文《Efficient methods to compute genomic predictions》，每种方法的更多理论支持都能在该文中找到。我们假定有一个阶为 $J times p$ 的标记矩阵，其中 $J$ 表示品系数，$p$ 表示标记数；该矩阵不含缺失值，并按 0、1、2 或 −1、0、1 编码，分别表示主要等位基因纯合、杂合和次等位基因纯合。注意，后一种编码与前一种编码的关系为 $bold(X)_2 = bold(X) + bold(1)_J bold(1)_p^("T")$，其中 $bold(X)_2$ 是按 −1、0、1 编码的标记信息矩阵，$bold(X)$ 是按 0、1、2 编码的标记信息，$bold(1)_q$ 是所有元素均为 1 的 $q$ 维列向量。

方法 1。该方法按如下公式计算 GRM：

#eqn(none)[$ bold(G) = 1 / p bold(X) bold(X)^("T") \, $]

其中 $bold(X)$ 是维数为 $J times p$ 的标记基因型矩阵。当标记信息按前面所述编码为 −1、0、1 时，$p bold(G)$ 的对角元素统计每个品系的纯合位点数，而 $p bold(G)$ 的非对角元素度量两个品系共享的等位基因数（VanRaden 2008）。为了说明如何在该方法下计算 GRM，我们将使用上一节得到的标记基因型矩阵 `Imputed_Geno$geno`，其矩阵形式等于

#eqn(none)[$ bold(X) = mat(delim: "[", 1, 0, 0, 1, 2, 1, 0; 1, 1, 2, 1, 0, 0, 1; 0, 0, 1, 1, 1, 1, 2; 2, 0, 0, 2, 1, 1, 1; 0, 1, 1, 1, 1, 2, 2; 2, 1, 1, 1, 0, 0, 0; 1, 0, 1, 0, 1, 0, 1; 1, 0, 1, 0, 1, 1, 0) $]

然后，利用 R 代码，我们按第一种方法计算 GRM 如下：

```
##Computing the genomic relationship matrix—Method1
> G_M1=tcrossprod(X)/dim(X)[2]
> G_M1
 ID1 ID2 ID3 ID4 ID5 ID6 ID7 ID8
ID1 0.875 0.250 0.500 0.875 0.625 0.375 0.375 0.500
ID2 0.250 1.000 0.625 0.625 0.750 0.750 0.500 0.375
ID3 0.500 0.625 1.000 0.750 1.125 0.250 0.500 0.375
ID4 0.875 0.625 0.750 1.375 0.875 0.750 0.500 0.500
ID5 0.625 0.750 1.125 0.875 1.500 0.375 0.500 0.500
ID6 0.375 0.750 0.250 0.750 0.375 0.875 0.375 0.375
ID7 0.375 0.500 0.500 0.500 0.500 0.375 0.500 0.375
ID8 0.500 0.375 0.375 0.500 0.500 0.375 0.375 0.500
```

方法 2。该方法中的 GRM 与方法 1 类似，但首先用次等位基因频率的两倍对每个标记进行中心化：

#eqn(none)[$ bold(G) = frac((bold(X) - bold(mu)_(bold(E))) (bold(X) - bold(mu)_(bold(E)))^("T"), 2 sum_(j = 1)^p p_j (1 - p_j)) \, $]

其中 $p_j$ 是 SNP $j$（$j = 1, dots, p$）的次等位基因频率（MAF），$mu_E$ 是根据等位基因频率估计得到的 Hardy–Weinberg 平衡下矩阵 $bold(X)$ 的期望值（Griffiths et al. 2005），即 $mu_E = bold(1)_J [2 p_1, dots, 2 p_p]$。项 $2 sum_(j = 1)^p p_j (1 - p_j)$ 是每个标记方差估计之和，它使 GRM 类似于分子关系矩阵（VanRaden 2008）。

现在，利用以下 R 代码，我们按方法 2 计算 GRM 如下：

```
##Computing the genomic relationship matrix—Method2
> phat=colMeans(X)/2#Minor allele frequency
> phat
 SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
 0.5000 0.1875 0.4375 0.4375 0.4375 0.3750 0.4375
> X2=scale(X,center=TRUE,scale=FALSE)
> k=2*sum(phat*(1-phat))
> G_M2=tcrossprod(X2)/k
> round(G_M2,3)
 ID1 ID2 ID3 ID4 ID5 ID6 ID7 ID8
ID1 0.930 -0.766 -0.227 0.352 -0.265 -0.227 -0.072 0.275
ID2 -0.766 0.930 -0.072 -0.419 -0.111 0.545 0.082 -0.188
ID3 -0.227 -0.072 0.776 -0.188 0.737 -0.766 0.005 -0.265
ID4 0.352 -0.419 -0.188 1.007 -0.227 0.120 -0.342 -0.304
ID5 -0.265 -0.111 0.737 -0.227 1.316 -0.805 -0.342 -0.304
ID6 -0.227 0.545 -0.766 0.120 -0.805 1.084 0.005 0.043
ID7 -0.072 0.082 0.005 -0.342 -0.342 0.005 0.467 0.198
ID8 0.275 -0.188 -0.265 -0.304 -0.304 0.043 0.198 0.545
```

方法 3。在该方法下，GRM 应按下式计算：

#eqn(none)[$ bold(G) = frac(bold(Z) bold(Z)^("T"), p) \, $]

其中 $bold(Z)$ 是缩放后的 SNP 编码矩阵，$p$ 是 SNP 数量，即 $z_(i j) = frac(x_(i j) - 2 p_j, sqrt(2 p_j (1 - p_j)))$。

最后，对于第三种方法，GRM 可以按如下方式计算：

```
> ##Computing the genomic relationship matrix—Method3
> X3=scale(X,center=TRUE,scale=TRUE)
> G_M3=tcrossprod(X3)/ncol(X3)
> round(G_M3,3)
 ID1 ID2 ID3 ID4 ID5 ID6 ID7 ID8
ID1 0.962 -0.880 -0.093 0.435 -0.221 -0.397 -0.028 0.223
ID2 -0.880 1.084 -0.133 -0.507 -0.014 0.667 0.012 -0.228
ID3 -0.093 -0.133 0.619 -0.112 0.490 -0.658 0.023 -0.136
ID4 0.435 -0.507 -0.112 1.058 -0.241 0.022 -0.350 -0.305
ID5 -0.221 -0.014 0.490 -0.241 1.181 -0.539 -0.391 -0.265
ID6 -0.397 0.667 -0.658 0.022 -0.539 1.053 -0.057 -0.092
ID7 -0.028 0.012 0.023 -0.350 -0.391 -0.057 0.516 0.276
ID8 0.223 -0.228 -0.136 -0.305 -0.265 -0.092 0.276 0.527
```

== 2.5　基因组育种值及其估计

在植物和动物育种中，一种常见的做法是根据个体的真实育种值（TBV，也称为加性遗传值）对个体（植物或动物）进行排序和选择。然而，由于我们看不见基因和育种值，这项工作并不简单，因此要利用观测到的表型间接估计。所得估计值称为估计育种值（EBV），这意味着 TBV 是一个潜变量，只能用可观测变量（表型）来近似。

当使用 TBV 时，遗传改变预期比使用 EBV 时更大；但当 EBV 被准确估计时，这种差异很小。EBV 反映个体（植物或动物）的真实遗传潜力或真实遗传传递能力。传统上，EBV 是根据其亲本、同胞、后代以及自身的生产性能记录，在矫正管理、季节、年龄等各种环境因素后估计出来的。当根据高可靠性的育种值选择亲本时，预期所得群体会取得更快的遗传进展。因此，估计育种值的过程在任何育种计划中都至关重要。

估计基因组估计育种值（GEBV）的方法有若干种，但我们首先介绍最佳线性无偏预测（BLUP）方法。当使用 BLUP 方法估计 GEBV 时，我们需要使用前面描述的混合模型方程（2.2）来估计 BLUE 和 BLUP。使用该方程（2.2）时，取决于矩阵 $bold(Z)$ 和 $bold(Sigma)$ 所取的形式，最终可以采用 GBLUP 方法或 SNP-BLUP 方法来估计育种值。首先，我们解释 GBLUP 方法：在该方法中，我们把 $bold(Z)$ 和 $bold(Sigma)$ 矩阵替换为基因型的关联矩阵，以及由 VanRaden（2008）第 2.4 节所述方法之一根据等位基因频率计算得到的基因组关系矩阵（GRM）。在 GBLUP 方法下，GEBV 可以作为混合模型方程的解 $hat(bold(u))$ 获得：

#eqn("2.3")[$ vec(hat(bold(beta)),  hat(bold(u))) = mat(delim: "(", bold(X)^("T") bold(R)^(- 1) bold(X), bold(X)^("T") bold(R)^(- 1) upright(bold(1));  upright(bold(1))^("T") bold(R)^(- 1) bold(X), upright(bold(1))^("T") bold(R)^(- 1) upright(bold(1)) + sigma_g^(- 2) med bold(G)^(- 1))^(- 1) vec(bold(X)^("T") bold(R)^(- 1) bold(y),  upright(bold(1))^("T") bold(R)^(- 1) bold(y)) \, $]

其中 $bold(Z)$ 被替换为 $bold(Z) = bold(1)$，$bold(Sigma)$ 被替换为 $sigma_g^2 bold(G)$，后者是用第 2.4 节所述某种方法计算得到的基因组关系矩阵，而基因组方差组分（$sigma_g^2$）应当被估计。由于所用模型为 $bold(Y) = bold(X) bold(beta) + bold(u) + bold(epsilon)$，其中 $bold(u) tilde.op N(bold(0), sigma_g^2 bold(G))$，$sigma_g^2$ 是基因组方差组分，$bold(G)$ 是用第 2.4 节三种方法之一计算得到的 $q times q$ 维 GRM，其他项与式（2.2）完全相同，因此最终得到式（2.3）给出的方程组。使用 GBLUP 方法获得 GEBV 的最大优势之一是设计矩阵的维数至多等于所研究品系的数量。另一方面，在 SNP-BLUP 下，我们把式（2.2）中的 $bold(Z)$ 和 $bold(Sigma)$ 矩阵分别替换为 $bold(M)$（阶为 $n times p$ 的缩放标记信息矩阵）和 $sigma_M^2 bold(I)$。在 SNP-BLUP 方法下，混合模型方程等于

#eqn("2.4")[$ vec(hat(bold(beta)),  hat(bold(u))) = mat(delim: "(", bold(X)^("T") bold(R)^(- 1) bold(X), bold(X)^("T") bold(R)^(- 1) bold(M);  bold(M)^("T") bold(R)^(- 1) bold(X), bold(M)^("T") bold(R)^(- 1) bold(M) + sigma_M^(- 2) bold(I)^(- 1))^(- 1) vec(bold(X)^("T") bold(R)^(- 1) bold(y),  bold(M)^("T") bold(R)^(- 1) bold(y)) $]

在该混合模型方程下，$bold(u)$ 现在是标记的随机效应，因此为了获得 GEBV，我们使用标记效应估计（$hat(bold(u))$）和 $upright("GEBV") = bold(M) hat(bold(u))$，因为现在所用的模型为 $bold(Y) = bold(X) bold(beta) + bold(M) bold(u) + bold(epsilon)$，其中 $bold(u) tilde.op N(bold(0), sigma_M^2 bold(I))$。

接下来，我们说明如何在这两种 BLUP 方法下估计 GEBV。为此，我们在表 2.9 中给出一个包含八个品系（在两个环境中评价）籽粒产量的数据集，并对其使用第 2.3 节中插补后的七个标记。

#tabx("2.9", [两个环境中八个品系的籽粒产量（y）], {
table(columns: (0.55fr, 0.74fr, 0.74fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr, 0.63fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[品系]],
    table.cell(align: center + horizon)[#text(weight: "bold")[y]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP4]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP5]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP6]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SNP7]]
  ),
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[L1],
  table.cell(align: center + horizon)[5.215],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[L2],
  table.cell(align: center + horizon)[4.998],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[L3],
  table.cell(align: center + horizon)[5.284],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[L4],
  table.cell(align: center + horizon)[5.157],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[L5],
  table.cell(align: center + horizon)[6.601],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[L6],
  table.cell(align: center + horizon)[5.735],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[L7],
  table.cell(align: center + horizon)[5.565],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[L8],
  table.cell(align: center + horizon)[5.829],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
)
}, size: 7.1pt, long: false)

以下是保存在 `data.for.GEBV.csv` 文件中的表 2.9 数据。我们使用 rrBLUP 库通过混合模型方程来估计 GEBV。

```
> library(rrBLUP)
> data=read.csv("data.for.GEBV.csv")
> data
 X Env Lines y  SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
1 1 E1 L1 5.215 1 0 0 1 2 1 0
2 2 E1 L2 4.998 1 1 2 1 0 0 1
3 3 E1 L3 5.284 0 0 1 1 1 1 2
4 4 E1 L4 5.157 2 0 0 2 1 1 1
5 5 E2 L5 6.601 0 1 1 1 1 2 2
6 6 E2 L6 5.735 2 1 1 1 0 0 0
7 7 E2 L7 5.565 1 0 1 0 1 0 1
8 8 E2 L8 5.829 1 0 1 0 1 1 0
```

在矩阵 `M` 中，只选择与标记信息对应的列。利用 R 的 `scale` 命令按列缩放该信息，缩放后的标记保存在 `MS` 矩阵中；我们利用该信息按第 2.4 节的方法 3 计算 GRM。这里我们获得了环境和品系的设计矩阵，并且把品系设计矩阵右乘 GRM 的 Cholesky 分解，从而把基因组信息加入品系设计矩阵；这也可以作为获得育种值的一种替代方式。这是因为 GBLUP 模型（2.1）可以等价地表示为：

#eqn(none)[$ bold(Y) = bold(X) bold(beta) + bold(Z)^(*) bold(u)^(*) + bold(epsilon) \, $]

其中现在 $bold(Z)^(*) = bold(Z) bold(L)^("T")$，$bold(G) = bold(L)^("T") bold(L)$ 是 $bold(G)$ 的 Cholesky 分解，$bold(u)^(*)$ 是服从 $N(bold(0), sigma_g^2 bold(I)_q)$ 的随机向量。

```
> M=data[,5:11]
> MS=scale(M) #Scales matrix of markers
> G=MS%*%t(MS)/ncol(MS) #Genomic relationship matrix method 3
> X_E=model.matrix(~0+Env,data=data) #Matrix design of environments
> X_L1=model.matrix(~0+Lines,data=data)#Matrix design of lines
> L=chol(G) #Cholesky decomposition of G
> X_L=X_L1%*%t(L)#Modified matrix design of lines, Z∗
```

然后，利用 rrBLUP 包的 `mixed.solve()` 函数，以响应变量（`y`）、品系的 `X_L1` 矩阵和 GRM 矩阵 `G` 作为输入，我们求解混合模型方程（2.3）并得到 GEBV，再用 `fm1$u` 提取它们。

```
> #######################Solution GBLUP############################
> y = data$y
> fm1=mixed.solve(y=y, Z=X_L1, K=G, X=X_E, method="REML",
+ bounds=c(1e-09, 1e+09), SE=FALSE, return.Hinv=FALSE)
> fm1$u
[1] 0.08371533 -0.13384553 0.15177641 0.02540245 0.63649420 -0.22942366 -0.39877555 -0.13534366
###################Alternative solution GBLUP######################
> fm1a=mixed.solve(y=y, Z=X_L, K=diag(dim(G)[1]), X=X_E, method="REML",
 bounds=c(1e-09, 1e+09), SE=FALSE, return.Hinv=FALSE)
>#GEBV
>X_L%*%fm1a$u
```

下面给出使用 SNP-BLUP 方法、同样使用 `mixed.solve()` 函数来获得 GEBV 的代码。不过，这里不用把 GRM 作为输入，而是以 `Z`（即包含缩放标记矩阵的 `MS` 矩阵）作为输入。现在用 `fm2$u` 提取标记的随机效应，为了获得 GEBV，还需要把这些随机效应左乘缩放后的标记设计矩阵：

```
> #######################Solution SNP-BLUP#########################
> fm2=mixed.solve(y=y, Z=MS, X=X_E, method="REML",
+ bounds=c(1e-09, 1e+09), SE=FALSE, return.Hinv=FALSE)
> fm2$u
SNP1 SNP2 SNP3 SNP4 SNP5 SNP6 SNP7
-0.121863421 0.115618300 -0.040677892 0.083526359 0.016201822 0.184761140 -0.001827558
> beta_Mar=fm2$u
> GEBV=c(MS%*%beta_Mar)
> GEBV
[1] 0.08373722 -0.13385647 0.15181358 0.02538892 0.63650107 -0.22940375 -0.39883111 -0.13534946
```

这表明两种方法（GBLUP 和 SNP-BLUP）给出的育种值估计完全相同。然而，尽管两种方法的设定几乎相同且估计相似，但基于全部 SNP 的 SNP-BLUP 需要更多计算时间；对于包含更多标记的更大数据集，这种差异会更加明显。因此，在这些情况下我们可以选择 GBLUP 方法。

使用 Henderson 方程获得 GEBV 的一些优点是：

#listblock(
  [(a)], [它能很好地融入现有的 BLUP 软件和现有理论。],
  [(b)], [它可以从左端矩阵（线性 Henderson 系统）的逆中提供准确性度量。],
  [(c)], [它能够容纳所有个体（植物或动物）。],
)

然而，它也有一些不便之处，例如：

#listblock(
  [(a)], [它不能方便地容纳主效基因（除非在构建 $bold(G)$ 时使用权重）。],
  [(b)], [计算 $bold(G)$ 及其逆可能具有挑战性。],
)

需要指出的是，GEBV 也可以通过其他估计方法获得，例如贝叶斯方法。GS 的贝叶斯方法将在后续章节中详细解释，但这里我们说明如何使用 BGLR 包估计 GBLUP 贝叶斯方法和 SNP-BLUP 贝叶斯方法。

我们首先给出 GBLUP 贝叶斯方法的代码。预测变量 `ETA` 是一个列表，包含两个子列表成分：第一个用于环境效应，采用固定模型（`model="FIXED"`），对每个 $beta$ 系数使用无信息先验；第二个成分是 RKHS 模型，用于指定品系随机效应的分布，一般形式为 $N(bold(0), sigma_g^2 bold(K))$，在本例中使用 GRM，因此 $bold(K) = bold(G)$。然后利用函数 `BGLR()` 拟合贝叶斯 GBLUP 模型，最后用 `fm1$ETA$Gen$u` 获得 GEBV。响应向量值在函数 `BGLR` 的第一个选项中指定，即 `y=y`；用 `nIter=20000` 和 `burnIn=10000` 分别指定所涉及 MCMC 方法的迭代次数，以及 MCMC 开始时将被丢弃的迭代次数。

```
> library(BGLR)
> ####################GBLUP-BLUP Bayesian#########################
> ETA=list(Env=list(X=X_E[,-1], model="FIXED"),Gen=list(K=G, model="RKHS"))
> fm1=BGLR(y=y,ETA=ETA,nIter=20000,burnIn=10000,verbose=F)
> fm1$ETA$Gen$u
[1] 0.02581315 -0.08430838 0.12806091 0.03949064 0.32406895 -0.17367228
[7] -0.16452623 -0.09492676
```

随后拟合 SNP-BLUP 贝叶斯 GEBV，但现在还把环境设计矩阵作为输入，在第二项中放入缩放后的标记设计矩阵。此时所用的模型是贝叶斯岭回归（BRR），它为每个标记效应赋予均值为零、方差组分相同的正态分布先验。

```
> ########################SNP-BLUP Bayesian########################
> ETA=list(Env=list(X=X_E[,-1], model="FIXED"), Gen=list(X=MS, model="BRR"))
> fm1=BGLR(y=y,ETA=ETA,nIter=20000,burnIn=10000,verbose=F)
> beta_Mar_Bayes=fm1$ETA$Gen$b
>
> GEBV_Bayes=c(MS%*%beta_Mar_Bayes)
> GEBV_Bayes
[1] 0.03187469 -0.09663427 0.12920479 0.04973765 0.34695500 -0.18172760
[7] -0.18217036 -0.09723989
```

这里可以观察到，两种方法给出的 GEBV 非常相似，但由于蒙特卡洛抽样而略有不同。不过，这些贝叶斯 GEBV 与上面利用 Henderson 混合模型方程得到的 GEBV 不同，因为估计 GEBV 所用的机制不同。GS 贝叶斯方法的细节将在后续章节中给出。

最后需要指出，GBLUP 相对于 SNP-BLUP 的优势在于，拟合混合模型方程时方程组的规模等于个体（品系或动物）的数量，而个体数量大多数时候少于标记（SNP）数量。这一优势在贝叶斯版本下也同样存在，因为标记的设计矩阵通常大于基因组关系矩阵的维数。

== 2.6　归一化方法

本节描述输入与输出变量的四类归一化方法。这里，归一化是指把原本以不同尺度测量的不同输入或输出调整到同一尺度的过程。在把输入和输出送入大多数统计机器学习算法之前，进行归一化过程非常重要，因为它有助于提高某些算法估计过程的数值稳定性；当输入或输出处于不同尺度时尤其建议这样做。不过需要指出，在某些统计机器学习软件中，归一化过程是在内部完成的，此时不需要手动执行这一过程。下面我们描述的五种归一化方法是中心化、缩放、标准化、最大值归一化和最小—最大值归一化。

=== 中心化

这种归一化是从每个变量（输入或输出）中减去其均值 $mu$；也就是说，中心化值计算为

#eqn(none)[$ X_i^(*) = X_i - mu $]

中心化变量 $X_i^(*)$ 的均值为零。

=== 缩放

这种归一化是把每个变量（输入或输出）除以其标准差 $sigma$。缩放后的值计算为：

#eqn(none)[$ X_i^(*) = X_i / sigma . $]

缩放变量 $X_i^(*)$ 具有单位方差。

=== 标准化

这种归一化过程是先计算每个输入或输出的均值 $mu$ 和标准差 $sigma$，然后按如下方式计算标准化值：

#eqn(none)[$ X_i^(*) = frac(X_i - mu, sigma) . $]

该过程针对每个输入或输出变量进行，并且需要谨慎操作，因为必须使用每个变量对应的均值和标准差。标准化得分的输出均值为零、方差为 1，这意味着大多数标准化值落在 −3.5 到 3.5 之间。

=== 最大值归一化

这种归一化是把输入或输出的值除以该变量的最大值（max），也就是说，该得分计算为：

#eqn(none)[$ X_i^(*) = X_i / max $]

当输入中没有负值时，这种归一化很有用，它可以保证归一化后的变量位于 0 与 1 之间。

=== 最小—最大值归一化

为了实现这种归一化，我们首先需要计算每个输入或输出的最小值（min）和最大值（max）；然后使用以下表达式计算最小—最大值得分：

#eqn(none)[$ X_i^(*) = frac(X_i - min, max - min) $]

最小—最大值归一化所得得分位于 0 与 1 之间。这种方法的一个缺点是，具有长尾分布的输入或输出会被具有均匀分布的输入或输出所主导。

需要指出的是，归一化过程并不局限于自变量（输入）；当处理不同尺度的多个结果时，它也可以用于因变量（输出）。不过，对于单变量预测模型，或当开发用于预测混合结果的机器时，因变量的归一化并非必需，因为分布的原始尺度可以损失，例如预测两类结果（二分类和连续型）、预测三类结果（有序型、连续型和计数型），或预测四类结果（二分类、有序型、连续型和计数型）。另一方面，当开发用于预测不同尺度的四个连续结果的机器时（例如以吨/公顷计的籽粒产量、以厘米计的株高、0 至 120 天的成熟天数以及以毫克计的维生素含量），在这些情况下建议对每个响应变量分别进行归一化，以避免训练过程被变异性大的因变量所主导，否则训练出的机器将只能以最高精度预测这一个响应变量。不过，在某些统计机器学习模型中，不必对因变量进行归一化，因为它们允许用户为每个因变量赋予不同权重，从而更公平地训练模型。

== 2.7　删除或添加输入变量的一般建议

以下是删除输入变量的一般指南：

#listblock(
  [(a)], [若自变量（输入）方差为零，即该输入只有一个唯一取值，则删除该变量（Kuhn and Johnson 2013）。],
  [(b)], [若自变量（输入）方差接近零，即该输入的取值很少，则删除该变量。],
  [(c)], [若某个自变量（输入）与另一个输入变量高度相关（几乎完全相关），则删除该变量，因为它们度量的是相同的潜在信息（Kuhn and Johnson 2013）。在统计机器学习科学中，这称为共线性；这种现象很重要，因为一旦存在共线性，某些机器学习算法（例如基于梯度下降的算法）的参数估计就会被放大（无法准确估计）。],
)

这三个问题在基因组预测中非常常见，因为一部分自变量是标记信息，其中许多标记的方差为零或接近零，另一些成对标记之间则具有很高的相关性。在建模过程之前删除输入信息的一个优点是，它可以减少实现统计机器学习算法所需的计算资源；此外，还可能得到更简洁、更易解释的模型。另一个优点是，输入相关性较低的模型更不容易出现参数估计不稳定、数值误差和预测性能下降（Kuhn and Johnson 2013）。

以下是添加输入变量的一般规则：

#listblock(
  [(a)], [从名义或分类输入创建哑变量。],
  [(b)], [从连续变量手动创建分类变量。],
  [(c)], [使用特定变换对原始输入变量进行变换。],
)

首先，我们描述从分类（名义或有序）输入创建哑变量的过程。在大多数监督统计机器学习方法中，都需要把分类输入转换为哑变量，因为直接提供原始自变量（未转换为哑变量）是不正确的，统计机器学习方法的实践者应当避免这样做。不过需要指出，当因变量是分类变量时，大多数统计机器学习方法并不要求把它转换为哑变量。例如，假设我们研究两个环境（E1 和 E2）中的三个基因型（G1、G2 和 G3），并收集了以下籽粒产量数据。

利用表 2.10 中的信息，我们为每个分类变量创建了哑变量。首先给出环境变量的哑变量（表 2.11）。

#tabx("2.10", [在两个环境中评价籽粒产量，每个环境评价三个基因型], {
table(columns: (1.37fr, 1.37fr, 1.05fr, 1.79fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[观测]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[基因型]],
    table.cell(align: center + horizon)[#text(weight: "bold")[籽粒产量（y）]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[G1],
  table.cell(align: center + horizon)[5.3],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[G2],
  table.cell(align: center + horizon)[5.6],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[E1],
  table.cell(align: left + horizon)[G3],
  table.cell(align: center + horizon)[5.8],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[G1],
  table.cell(align: center + horizon)[6.5],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[G2],
  table.cell(align: center + horizon)[6.8],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[E2],
  table.cell(align: left + horizon)[G3],
  table.cell(align: center + horizon)[6.9],
)
}, size: 8.3pt, long: false)

#tabx("2.11", [环境变量对应的哑变量], {
table(columns: (1.37fr, 0.63fr, 0.63fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[观测]],
    table.cell(align: left + horizon)[#text(weight: "bold")[Env1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[Env2]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
)
}, size: 8.8pt, long: false)

接下来，我们给出基因型的哑变量（表 2.12）。

#tabx("2.12", [基因型对应的哑变量], {
table(columns: (1.37fr, 0.55fr, 0.55fr, 0.55fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[观测]],
    table.cell(align: left + horizon)[#text(weight: "bold")[G1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[G2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[G3]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[1],
)
}, size: 8.3pt, long: false)

需要指出的是，在 R 中可以使用 `model.matrix()` 从分类自变量创建哑变量。首先，我们用原始数据集创建一个名为 `grain.yield` 的数据框：

```
grain.yield=data.frame(Environment=c(“E1”,“E1”, “E1”, “E2”, “E2”, “E2”), Genotype=c(“G1”,“G2”,“G3”, “G1”,“G2”,“G3”), y=c(5.3, 5.6,5.8,6.5, 6.8,6.9))
```

然后打印数据

```
> grain.yield
  Environment Genotype y
 1 E1 G1 5.3
 2 E1 G2 5.6
 3 E1 G3 5.8
 4 E2 G1 6.5
 5 E2 G2 6.8
 6 E2 G3 6.9
```

接下来，我们使用 `model.matrix()` 函数为分类变量环境创建哑变量，如下：

```
 ZE=model.matrix(~0+Environment, data=grain.yield)
```

得到的带有环境哑变量的矩阵称为环境设计矩阵，在本例中为：

```
> ZE
 EnvironmentE1 EnvironmentE2
1 1  0
2 1  0
3 1  0
4 0  1
5 0  1
6 0  1
```

需要指出的是，如果在 `model.matrix()` 函数中使用 `~1+Environment` 而不是 `~0+Environment`，就会得到不同形式的环境设计矩阵：

```
> ZE
 (Intercept) EnvironmentE2
1  1 0
2  1 0
3  1 0
4  1 1
5  1 1
6  1 1
```

严格来说，两个设计矩阵包含相同的信息，因为只需要 $C - 1$ 个哑变量就能捕捉分类变量的全部信息：一旦获得 $C - 1$ 个哑变量的信息，就可以推断缺失的那个哑变量的信息。不过，是否包含全部哑变量取决于所选的统计机器学习算法。在 `model.matrix()` 函数创建的第二个设计矩阵版本中，`ZE` 没有包含对应第一个环境的列（哑变量），而是加入了一个截距（所有行均为 1 的列）。带有截距的设计矩阵在一些统计机器学习算法中非常重要，例如大多数广义回归模型、神经网络和深度学习模型。在某些情况下，如果不包含这个截距，可学习参数（$beta$ 系数或权重、截距等）的估计就会出现数值问题。原因在于，对于每一行（观测），这些变量加起来等于 1，这会提供与截距相同的信息（Kuhn and Johnson 2013）。然而，当统计机器学习对不包含截距不敏感时（如第一个设计矩阵），使用完整的哑变量集合有助于改进模型解释。

以同样的方式，基因型的设计矩阵（哑变量）用以下 R 代码创建：

```
 ZG=model.matrix(~0+Genotype, data=grain.yield)
```

它给出以下存放在 `ZG` 矩阵中的哑变量：

```
> ZG
 GenotypeG1 GenotypeG2 GenotypeG3
1  1  0  0
2  0  1  0
3  0  0  1
4  1  0  0
5  0  1  0
6  0  0  1
```

该设计矩阵由三列组成，因为分类变量有三个类别（G1、G2 和 G3）。每一列代表一个基因型，并且对每个基因型都用指示变量 0（该行中不存在）和 1（该行中存在）创建了一个哑变量。现在，使用 `model.matrix(~1+Genotype, data=grain.yield)`，我们得到带有截距但不含基因型 1 哑变量的设计矩阵：

```
> ZG
 (Intercept) GenotypeG2 GenotypeG3
1  1  0  0
2  1  1  0
3  1  0  1
4  1  0  0
5  1  1  0
6  1  0  1
```

如前所述，两个基因型设计矩阵都是有效的，因为它们包含相同的信息；要捕捉分类变量的全部信息，在设计矩阵中只报告 $C - 1$ 个哑变量就足够了。不过，选择哪一个主要取决于要使用的统计机器学习模型。还需要指出的是，`model.matrix()` 函数在包含截距时，会删除与分类变量第一水平对应的哑变量；但从统计观点来看，只要保留 $C - 1$ 个哑变量，删除其他任何哑变量都不会损失信息。

关于第二点（b：从连续变量手动创建分类变量），指的是手动把连续变量转换为分类变量的过程。例如，假设我们测量了以厘米为单位的株高，然后决定把这个响应变量分为五组（株高小于 100 cm 为第 1 组，100 至 125 cm 为第 2 组，125 至 150 cm 为第 3 组，150 至 175 cm 为第 4 组，株高大于 175 cm 为第 5 组）。有时需要这种分类，但我们建议避免以这种方式把连续结果分类，因为这会损失大量信息，并影响训练模型的预测性能。此外需要指出，创建的类别越少，信息损失越大。还有一些研究者如 Austin 和 Brunner（2004）报告称，对连续输入进行分类会提高假阳性率（Kuhn and Johnson 2013）。不过，如果研究者能够证明分类是必要的，就应当使用模型框架对连续输入或输出进行分类，以便更精确地完成这一过程。

关于添加或创建输入的第三种方法，即使用特定变换对原始输入变量进行变换，指的是使用核：输入变量被变换，变换后的输入用于建模过程，而变换类型取决于研究目标。用核进行变换的类型将在后续章节中详细讨论。此外，很多时候还会应用变换，以保证正态性或对目标变量的其他分布假设。

== 2.8　作为压缩方法的主成分分析

主成分分析（PCA）是一种常用于压缩输入数据且尽量少损失信息的方法。PCA 作用于一个矩形矩阵，其中行表示观测（$n$），列表示自变量（$p$）。PCA 创建信息矩阵 $bold(X)$ 各列的线性组合，至多生成 $p$ 个线性组合，称为主成分。这些线性组合即主成分可以按如下方式获得：

#eqn(none)[$ "PC"_1 = bold(w)_1 bold(X) = w_11 X_1 + w_12 X_2 + dots.h.c + w_(1 p) X_p\
 dots.h.c\
 "PC"_p = bold(w)_p bold(X) = w_(p 1) X_1 + w_(p 2) X_2 + dots.h.c + w_(p p) X_p $]

这些线性组合的构造方式是：第一主成分 $upright("PC")_1$ 捕捉最大方差，第二主成分 $upright("PC")_2$ 捕捉第二大方差，以此类推。因此，预期少数主成分（$k < p$）就能解释原始矩形矩阵（$bold(X)$）中所包含的最大变异性；这意味着压缩后的矩阵 $bold(X)^(*)$ 包含了原始矩阵的大部分变异性，同时列数显著减少。用矩阵记号表示，全部主成分由下式获得：

#eqn(none)[$ upright(bold(P C)) = bold(X W) \, $]

其中 $bold(W)$ 是 $p times p$ 的权重矩阵，其列是 $bold(Q) = bold(X)^("T") bold(X)$ 的特征向量。也就是说，我们首先需要计算 $bold(Q)$ 的特征值分解，它等于 $bold(Q) = bold(W) bold(Lambda) bold(W)^("T")$，其中 $bold(W)$ 表示特征向量矩阵，$bold(Lambda)$ 是包含特征值的 $p times p$ 对角矩阵。因此，如果我们使用 $k < p$ 个主成分，降维（压缩）后的矩阵阶为 $n times k$，计算为：

#eqn(none)[$ bold(X)^(*) = bold(X) bold(W)^(*) \, $]

其中 $bold(W)^(*)$ 包含与 $bold(W)$ 相同的行，但只保留前 $k$ 列而不是原来的 $p$ 列。选择保留多少个主成分非常关键，因此我们给出这一过程的一些经典规则：

#listblock(
  [(a)], [选择所需数量的主成分，以覆盖一定量的方差，例如 80% 或 90%。],
  [(b)], [把特征值从大到小排序，然后绘制每个有序特征值对其位置的图，并选择这样一个主成分数：从该数目开始，再保留额外特征值所增加的方差已经很少。这种图称为碎石图（scree plot）。],
  [(c)], [舍弃那些与低于某一水平（通常设为平均方差）的特征值相关的成分。特别地，当处理由输入矩阵 $bold(X)$ 构建的相关矩阵时，主成分的平均值为 1，这一规则导致选择大于 1 的特征值。],
)

需要指出，主成分可以由协方差矩阵 $bold(Q) = frac(1, n - 1) bold(X)^("T") bold(X)$（其中 $bold(X)$ 的每一列都已中心化）获得，也可以由相关矩阵 $bold(Q) = frac(1, n - 1) bold(X)^("T") bold(X)$（其中原始信息矩阵的每一列都已标准化）获得。当所有自变量都以同一尺度测量时，使用协方差矩阵计算主成分；但如果它们以不同尺度测量，我们建议用相关矩阵计算主成分，这与自变量以不同尺度测量时建议采用的归一化方法一致。

假设我们测量了 15 个观测（品系）和五个自变量，收集到的数据如表 2.13 所示。

然后，我们把这些数据（表 2.13）放入称为 `Data` 的数据框。由于数据处于不同尺度，使用 R 中的 `scale` 函数对每一列进行标准化，缩放后变量的前六个观测如下。生成如下输出的完整代码见附录 2。

#tabx("2.13", [不同尺度下的五个自变量], {
table(columns: (0.63fr, 0.74fr, 1.37fr, 1.58fr, 1.47fr, 1.89fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[品系]],
    table.cell(align: center + horizon)[#text(weight: "bold")[产量]],
    table.cell(align: left + horizon)[#text(weight: "bold")[株高]],
    table.cell(align: center + horizon)[#text(weight: "bold")[开花天数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[成熟天数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[鲜株重]]
  ),
  table.cell(align: left + horizon)[L1],
  table.cell(align: center + horizon)[5.49],
  table.cell(align: left + horizon)[179.98],
  table.cell(align: center + horizon)[64.6],
  table.cell(align: center + horizon)[119.39],
  table.cell(align: left + horizon)[43.86],
  table.cell(align: left + horizon)[L2],
  table.cell(align: center + horizon)[6.84],
  table.cell(align: left + horizon)[181.1],
  table.cell(align: center + horizon)[64.68],
  table.cell(align: center + horizon)[121.67],
  table.cell(align: left + horizon)[44.72],
  table.cell(align: left + horizon)[L3],
  table.cell(align: center + horizon)[6.75],
  table.cell(align: left + horizon)[181],
  table.cell(align: center + horizon)[64.38],
  table.cell(align: center + horizon)[120.1],
  table.cell(align: left + horizon)[45.36],
  table.cell(align: left + horizon)[L4],
  table.cell(align: center + horizon)[4.98],
  table.cell(align: left + horizon)[180.41],
  table.cell(align: center + horizon)[64.03],
  table.cell(align: center + horizon)[120.47],
  table.cell(align: left + horizon)[44.21],
  table.cell(align: left + horizon)[L5],
  table.cell(align: center + horizon)[8.36],
  table.cell(align: left + horizon)[180.89],
  table.cell(align: center + horizon)[66.13],
  table.cell(align: center + horizon)[122.3],
  table.cell(align: left + horizon)[45.42],
  table.cell(align: left + horizon)[L6],
  table.cell(align: center + horizon)[4.43],
  table.cell(align: left + horizon)[179.74],
  table.cell(align: center + horizon)[63.26],
  table.cell(align: center + horizon)[119.88],
  table.cell(align: left + horizon)[43.65],
  table.cell(align: left + horizon)[L7],
  table.cell(align: center + horizon)[6.67],
  table.cell(align: left + horizon)[180.49],
  table.cell(align: center + horizon)[64.83],
  table.cell(align: center + horizon)[120.22],
  table.cell(align: left + horizon)[44],
  table.cell(align: left + horizon)[L8],
  table.cell(align: center + horizon)[4.44],
  table.cell(align: left + horizon)[177.94],
  table.cell(align: center + horizon)[62.31],
  table.cell(align: center + horizon)[118.46],
  table.cell(align: left + horizon)[42.6],
  table.cell(align: left + horizon)[L9],
  table.cell(align: center + horizon)[5.62],
  table.cell(align: left + horizon)[178.91],
  table.cell(align: center + horizon)[63.41],
  table.cell(align: center + horizon)[120.64],
  table.cell(align: left + horizon)[44.07],
  table.cell(align: left + horizon)[L10],
  table.cell(align: center + horizon)[6.96],
  table.cell(align: left + horizon)[179.93],
  table.cell(align: center + horizon)[64.03],
  table.cell(align: center + horizon)[119.99],
  table.cell(align: left + horizon)[43.53],
  table.cell(align: left + horizon)[L11],
  table.cell(align: center + horizon)[5.91],
  table.cell(align: left + horizon)[181.21],
  table.cell(align: center + horizon)[64.03],
  table.cell(align: center + horizon)[120.86],
  table.cell(align: left + horizon)[43.82],
  table.cell(align: left + horizon)[L12],
  table.cell(align: center + horizon)[5.59],
  table.cell(align: left + horizon)[180.32],
  table.cell(align: center + horizon)[64.89],
  table.cell(align: center + horizon)[120.98],
  table.cell(align: left + horizon)[45.21],
  table.cell(align: left + horizon)[L13],
  table.cell(align: center + horizon)[5.27],
  table.cell(align: left + horizon)[180.97],
  table.cell(align: center + horizon)[63.75],
  table.cell(align: center + horizon)[120.14],
  table.cell(align: left + horizon)[44.29],
  table.cell(align: left + horizon)[L14],
  table.cell(align: center + horizon)[4.32],
  table.cell(align: left + horizon)[177.79],
  table.cell(align: center + horizon)[62.47],
  table.cell(align: center + horizon)[118.72],
  table.cell(align: left + horizon)[42.28],
  table.cell(align: left + horizon)[L15],
  table.cell(align: center + horizon)[5.48],
  table.cell(align: left + horizon)[180.04],
  table.cell(align: center + horizon)[63.82],
  table.cell(align: center + horizon)[120.08],
  table.cell(align: left + horizon)[43.86],
)
}, size: 7.8pt, long: false)

```
> Data=read.csv("Simulated_PCA.csv", header = T)
>
> ####We scale each column of the predictors
> Rscaled=scale(Data[,-1])
> head(Rscaled)
 Yield PlantHeight DaysFlowering DaysMaturity WeightFreshPlant
[1,] -0.2814557 -0.06307151 0.57645346 -0.8738660 -0.2214903
[2,] 0.9159136 0.97575340 0.65900049 1.4162657 0.7373101
[3,] 0.8360890 0.88300118 0.34944911 -0.1607110 1.4508360
[4,] -0.7337952 0.33576305 -0.01169416 0.2109332 0.1687191
[5,] 2.2640628 0.78097373 2.15516550 2.0490652 1.5177291
[6,] -1.2216124 -0.28567685 -0.80620937 -0.3816886 -0.4556160
```

然后，我们计算缩放后的方差（相关矩阵）$bold(Q) = frac(1, n - 1) bold(X)^("T") bold(X)$，并由该矩阵利用 R 的 `eigen()` 函数计算特征值分解。接下来，提取特征向量和特征值，并利用特征值信息计算每个主成分的方差，如下所示。

```
> n=nrow(Rscaled)
> Q_scaled=(t(Rscaled)%*%Rscaled)/(n-1) #Q_scaled=var(Rscaled)
> ####Eigenvalue decomposition
> SVD_Rscaled=eigen(Q_scaled)
>
> ####Extracting eigenvectors and eigenvalues
> EVectors=SVD_Rscaled$vectors
> Eigenvalues=SVD_Rscaled$values
> Standar.deviations.PC=sqrt(Eigenvalues)
> Standar.deviations.PC
[1] 2.0090648 0.6469991 0.4964878 0.4356803 0.3297472
```

之后，我们使用表达式 $upright("PC") = bold(X) bold(W)$ 手动计算主成分，其中 $bold(W)$ 是前面代码中提取并记为 `EVectors` 的特征向量矩阵。这里使用的是缩放后的矩阵（`Rscaled`），而不是原始自变量矩阵。

```
> ####Principal components for all the p=5 variables
> PCM=Rscaled%*%EVectors
> head(PCM)
  [,1] [,2] [,3]  [,4]  [,5]
[1,] -0.371645755 0.02096745 0.6294630 0.59140700 -0.58621466
[2,] 2.096405335 -0.02185667 -0.2605723 -0.54289807 0.12914892
[3,] 1.489539155 -0.30245825 0.5022823 0.73805410 0.79018009
[4,] -0.001842872 -0.78507631 -0.2113135 -0.06274286 -0.24361792
[5,] 3.931856138 1.09587334 -0.4321212 0.05736360 -0.17988334
[6,] -1.403180027 -0.72567496 -0.2400658 -0.12744453 -0.08832723
```

然后，我们绘制碎石图，它是用于选择保留主成分数量的三种工具之一。

```
> ####Scree plot
> Ordered_Eigenvalues=sort(Eigenvalues,decreasing =T )
> plot(Ordered_Eigenvalues, type = "l",ylab="Variances", xlab="Principal components")
```

图 2.2 表明，在提取两个主成分之后，再增加主成分对解释方差的增益不再显著。因此，我们可以选择前两个主成分，它们解释了完整数据集总方差的 89.09%。

#figx("figures/ch02_2_Fig2.svg", "2.2", [不同尺度下五个自变量的碎石图], width: 16.30cm)

最后，代码的下一部分只选择前两个主成分来替代整个缩放后的自变量矩阵（这里记为 `Rscaled`）。因此，选择过程只是提取包含全部主成分的矩阵的前两列，如下面的代码所示。随后，这个降维矩阵会替换原始自变量矩阵，作为任何统计机器学习算法的输入。

```
> ####Principal components for the first k=2 principal components
> X_star=PCM[,1:2]
> head(X_star)
 [,1] [,2]
[1,] -0.371645755 0.02096745
[2,] 2.096405335 -0.02185667
[3,] 1.489539155 -0.30245825
[4,] -0.001842872 -0.78507631
[5,] 3.931856138 1.09587334
[6,] -1.403180027 -0.72567496
```

需要指出，上述代码用于手动计算称为主成分的新变量。不过，R 中也有许多库可以用来自动完成这一过程。其中一个函数是 `prcomp()`，当唯一输入是缩放后（或未缩放）的原始输入矩阵时，它执行主成分分析。下面我们展示如何使用该函数进行主成分分析。接着，利用 `summary()` 函数提取五个主成分各自的标准差，以及每个主成分解释的方差比例和主成分解释方差的累计比例。这里可以看到，利用该函数得到的标准差与前面用 `eigen()` 函数手动提取主成分时得到的标准差相同。

```
> ####PCA analysis using the function prcomp
> PCA=prcomp(Rscaled)
> summary(PCA)
Importance of components:
   PC1 PC2  PC3 PC4 PC5
Standard deviation 2.0091 0.64700 0.4965 0.43568 0.32975
Proportion of Variance 0.8073 0.08372 0.0493 0.03796 0.02175
Cumulative Proportion 0.8073 0.89099 0.9403 0.97825 1.00000
```

然后我们展示如何提取使用 `prcomp()` 函数得到的全部主成分。提取出的主成分显然相同，只是数值带有负号，这不是问题，因为并不改变解。

```
> ###Extracting the principal components####
> PC_All=PCA$x
> head(PCA$x)
  PC1  PC2 PC3 PC4  PC5
[1,] -0.371645755 -0.02096745 0.6294630 -0.59140700 -0.58621466
[2,] 2.096405335 0.02185667 -0.2605723 0.54289807 0.12914892
[3,] 1.489539155 0.30245825 0.5022823 -0.73805410 0.79018009
[4,] -0.001842872 0.78507631 -0.2113135 0.06274286 -0.24361792
[5,] 3.931856138 -1.09587334 -0.4321212 -0.05736360 -0.17988334
[6,] -1.403180027 0.72567496 -0.2400658 0.12744453 -0.08832723
```

最后，我们利用 `prcomp()` 函数的输出绘制碎石图，该图的结果与图 2.2 给出的结果完全相同。

```
> #####Variances of each principal component and scree plot####
> Var_PC=PCA$sdev*PCA$sdev
> plot(Var_PC, type = "l",ylab="Variances", xlab="Principal components")
```

=== 附录 1

```
rm()
library(synbreed)
####Loading the marker information
snp7 <- read.csv("MarkersToy.csv",header=T)
snp7=snp7[,-1]
snp7
####Set names for individuals
rownames(snp7) <- paste("ID",1:8,sep="")
pos.NA=which(snp7=="?_?", arr.ind=TRUE)
snp7[pos.NA]=NA
snp7
####Creating an object of class 'gpData'
gp <- create.gpData(geno=snp7)
####Recoding to 0, 1, and 2 values the genotypic data
gp.coded <-codeGeno(gp)
Geno_Recoded=gp.coded$geno
Geno_Recoded
####Recoding to values of 0, 1, and 2 the genotypic data and inputting
Imputed_Geno<-codeGeno(gp,impute=T,impute.type="random")
Imputed_Geno$geno
```

=== 附录 2

```
rm(list=ls())
Data=read.csv("Simulated_PCA.csv", header = T)
####We scale each column of the predictors
Rscaled=scale(Data[,-1])
head(Rscaled)
n=nrow(Rscaled)
Q_scaled=(t(Rscaled)%*%Rscaled)/(n-1) #Q_scaled=var(Rscaled)
####Eigenvalue decomposition
SVD_Rscaled=eigen(Q_scaled)
####Extracting eigenvectors and eigenvalues
EVectors=SVD_Rscaled$vectors
Eigenvalues=SVD_Rscaled$values
Standar.deviations.PC=sqrt(Eigenvalues)
Standar.deviations.PC
####Principal components for all the p=5 variables
PCM=Rscaled%*%EVectors
head(PCM)
####Scree plot
Ordered_Eigenvalues=sort(Eigenvalues,decreasing =T )
plot(Ordered_Eigenvalues, type = "l",ylab="Variances", xlab="Principal components")
####Principal components for the first k=2 principal components
X_star=PCM[,1:2]
head(X_star)
####PCA analysis using the function prcomp
PCA=prcomp(Rscaled)
summary(PCA)
###Extracting the principal components####
PC_All=PCA$x
head(PCA$x)
#####Variances of each principal component and scree plot####
Var_PC=PCA$sdev*PCA$sdev
plot(Var_PC, type = "l",ylab="Variances", xlab="Principal components")
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Austin PC, Brunner LJ (2004) Inflation of the type I error rate when a continuous confounding variable is categorized in logistic regression analyses. Stat Med 23(7):1159–1178],
  [\[2\]], [Griffiths JF, Griffiths AJ, Wessler SR, Lewontin RC, Gelbart WM, Suzuki DT, Miller JH (2005) An introduction to genetic analysis. Macmillan, New York],
  [\[3\]], [Henderson CR (1950) Estimation of genetic parameters. Ann Math Stat 21:309–310],
  [\[4\]], [Henderson CR (1963) Selection index and expected genetic advance. In: Hanson WD, Robinson HF (eds) Statistical genetics and plant breeding, Publication 982. Washington, DC, National Academy of Sciences, National Research Council, pp 141–163],
  [\[5\]], [Henderson CR (1973) Sire evaluation and genetic trends. In: Proceedings of the animal breeding and genetics symposium in honor of J. L. Lush. Blackburgh, Champaign, IL, American Society for Animal Science, pp 10–41],
  [\[6\]], [Henderson CR (1975) Best linear unbiased estimation and prediction under a selection model. Biometrics 31:423–447],
  [\[7\]], [Henderson CR (1984) Applications of linear models in animal breeding. University of Guelph, Guelph],
  [\[8\]], [Kuhn M, Johnson K (2013) Applied predictive modeling. Springer, New York],
  [\[9\]], [Littell RC, Milliken GA, Stroup WW, Wolfinger RD (1996) SAS for mixed models. SAS Institute, Inc., Cary, NC],
  [\[10\]], [Littell RC, Milliken GA, Stroup WW, Schabenberger O, Wolfinger RD (2006) SAS for mixed models, 2nd edn. SAS Institute, Cary, NC],
  [\[11\]], [Marsjan PA, Oldenbroek JK (2007) Molecular markers, a tool for exploring genetic diversity. In: The state of the world’s animal genetic resources for food and agriculture. FAO, Rome. ISBN 9789251057629],
  [\[12\]], [Piepho HP, Möhring J, Melchinger AE, Büchse A (2008) BLUP for phenotypic selection in plant breeding and variety testing. Euphytica 161:209–228. https://doi.org/10.1007/s10681-007-9449-8],
  [\[13\]], [Schork NJ, Fallin D, Lanchbury S (2000) Single nucleotide polymorphisms and the future of genetic epidemiology. Clin Genet 58:250–264],
  [\[14\]], [Searle SR, Casella G, McCulloch CE (2006) Variance components. Wiley, Hoboken, NJ],
  [\[15\]], [Stonecking M (2001) From the evolutionary past. Nature 409:821–822],
  [\[16\]], [Stroup WW (2012) Generalized linear mixed models: modern concepts, methods and applications. CRC Press, Boca Raton, FL],
  [\[17\]], [The International SNP Map Working Group (2001) A map of human genome sequence variation containing 1.42 million single nucleotide polymorphisms. Nature 409:928–933],
  [\[18\]], [VanRaden PM (2008) Efficient methods to compute genomic predictions. J Dairy Sci 91:4414–4423],
  [\[19\]], [Zeger SL, Liang KY, Albert PS (1998) Models for longitudinal data: a generalized estimating equation approach. Biometrics 44(4):1049–1060],
)

