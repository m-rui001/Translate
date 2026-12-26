#import "../template.typ": *
#import "../cetzfigs.typ": *

= 基于监督机器学习的预测建模
<sec-supervisedLearning>
在本章中，我们将介绍用于预测建模的监督机器学习应用。在基因组学中，我们经常需要利用大量数据来回答生物学问题。其中一些问题很容易归入机器学习的范畴：算法通过学习输入数据的数学模型，来对模型此前未曾见过的类似数据做出决策。我们常常试图利用基因组学方法获得的分子特征来预测感兴趣的医学或生物学变量。为了让你有更清晰的认识，下面列出了机器学习在基因组学中的一些应用：

- 根据表观遗传修饰预测基因表达 \(Dong et al. 2012)。
- 预测基因位置 \(Mathe et al. 2002)。
- 预测增强子或其他调控区域 \(Fernandez and Miranda-Saavedra 2012)。
- 基于基因组学预测药物反应 \(Wang et al. 2011)。
- 基于基因组学预测健康/疾病状态或疾病亚型 \(Kourou et al. 2015)。
- 预测 SNP 对基因调控的影响 \(Zhou and Troyanskaya 2015)。
- SNP 检测 \(Poplin et al. 2018)。

除了预测结果之外，机器学习还可以用来了解哪些预测变量对预测性能最为重要，这往往也能带来对生物学的洞见。许多机器学习算法要么内置了变量重要性评估，要么可以与模型无关的变量重要性方法结合使用。例如，我们可能想知道哪些表观遗传修饰对基因表达预测最为重要。尽管数十年的分子生物学研究对此已有相当清楚的认识，但我们也可以通过构建一个机器学习模型，利用组蛋白修饰 H3K27ac、H3K27me、H3K4me1、H3K4me3 和 DNA 甲基化来预测基因表达，从而得出类似的结论。随后，我们可以借助变量重要性度量来检验其中哪些修饰对基因表达预测最为重要。

在本章中，我们将展示如何使用监督机器学习模型来解决基因组学中的问题。我们会介绍机器学习应用的一般步骤，此外还会介绍如何在实践中使用一些最流行的监督机器学习模型。

== 机器学习模型是如何拟合的？
<how-are-machine-learning-models-fit>
对于机器学习模型是如何拟合的，我们已经有了相当深入的了解。前面我们见过聚类方法，它们属于无监督机器学习模型；我们也见过线性回归，如果不考虑其统计推断的目标，它就是一个简单的机器学习模型。

机器学习模型的核心是优化方法，它们都依赖于定义一个需要最小化的“代价”或“损失”函数。例如，在线性回归中，被最小化的是预测值与原始值之间的差异。当我们拥有带有正确答案（如原始值或类别标签）的数据集时，这被称为监督学习。我们利用数据中的结构来预测某个值，而优化方法则帮助我们利用数据中正确的结构或模式。监督机器学习方法使用预测变量（如基因表达值或其他基因组评分）来构建一个数学函数，或者说一种映射方法。该函数将给定样本的预测变量向量或矩阵映射到响应变量：标签/类别或数值。响应变量也被称为“因变量”。于是，预测结果就是数学函数的输出 $f \( X \)$。这些函数以预测变量 $X$ 作为输入。$X$ 中的变量也被称为“自变量”“解释变量”或“特征”。这些函数还拥有帮助将 $X$ 映射到预测值的内部参数。优化过程作用于 $f \( X \)$ 的参数，并试图最小化函数输出与原始响应变量（$Y$）之间的差异：$sum \( Y - f \( X \) \)^2$。当然，这只是对实际“代价”或“损失”函数的简化。特别是在分类问题中，代价函数可以有不同的形式，但思想是相同的：你拥有一个数学表达式，可以通过搜索最优参数值来使其最小化。机器学习算法的核心要素是相同的，列举如下：

#callout[
#set enum(numbering: "1)", start: 1)
+ 定义一个预测函数或方法 $f \( X \)$。
+ 设计一个函数（称为损失函数或代价函数）来优化预测值与观测值之间的差异，例如 $sum \( Y - f \( X \) \)^2$。
+ 应用数学优化方法，针对代价/损失函数寻找 $f \( X \)$ 的最优参数值。
]

类似地，聚类和降维技术也可以使用优化方法，但它们没有可供预测或训练的正确答案。在这种情况下，它们是在不试图估计正确答案的前提下，从数据中发现模式或结构。这些模式是样本或变量的分组，例如可以通过 PCA 等降维技术获得的共同基因表达模式。一般而言，降维算法可以看作是试图最小化 $X - W H$ 的优化过程。这里，$X$ 是我们的原始数据集，$W H$ 是可能由两个低维矩阵 $W$ 和 $H$ 相乘得到的乘积。在这种情况下，优化过程有望为我们给出低维空间，使我们能够在不损失太多信息的前提下表示数据。

=== 机器学习与统计学
<machine-learning-vs.-statistics>
机器学习和统计学是相互关联、有时相互重叠的领域。统计推断是统计学的主要目的，其目标在于发现底层数据的统计性质，并估计这些性质的不确定性。不过，在这样做的同时，统计学也发展出了降维和回归技术，而这些正是机器学习应用的基石。

机器学习和统计学有着相同的总体目标，即从数据中学习。两者的区别在于，机器学习更强调优化和性能，而非统计推断。统计学同样关心性能，但它还希望计算与模型参数相关联的不确定性，并试图从样本数据点对总体统计量进行建模，以评估这种不确定性。话虽如此，许多机器学习算法（包括我们下面将介绍的几个）都是由自称为统计学家、在大学统计系工作的科学家们开发的。

== 监督式机器学习的步骤
<steps-in-supervised-machine-learning>
可用于监督学习问题的方法有很多。然而，无论你选择哪种机器学习方法进行训练，都需要遵循一些相似的步骤。下面简要描述这些步骤，本章稍后还会详细展开：

- 数据预处理：我们可能需要使用归一化和数据变换等操作。
- 训练集与测试集的划分：确定用于评估的策略。稍后你需要使用测试集来评估你的模型。
- 训练模型：这一步就涉及你对监督学习算法的选择了。“训练”通常是指利用数据集对损失函数进行优化，从而求出 $f \( x \)$ 的参数。
- 估计模型性能：这一步涉及选用哪些指标来评估性能，以及如何计算这些指标。
- 模型调优与选择：我们尝试不同的参数，并选出最优的模型。

对于不同的监督学习方法，上述许多步骤都是相同的。因此，我们将使用 #link("http://topepo.github.io/caret/index.html")[`caret`] 包来执行这些步骤，它简化了流程，并为不同的监督学习方法提供了统一的接口。还有其他类似的包，例如 #link("https://mlr.mlr-org.com/")[`mlr`]，也能提供类似的功能。目前，我们将重点关注分类模型，它是监督学习模型的一个子类。在这类模型中，我们试图基于预测变量来预测一个分类型的响应变量，例如患者是否患病，或者患者所患疾病的类型。

== 应用案例：从基因组数据预测疾病亚型
<use-case-disease-subtype-from-genomics-data>
我们将使用一个来自肿瘤活检的真实数据集来开始机器学习的讲解。我们将使用来自癌症基因组图谱（The Cancer Genome Atlas）计划的胶质母细胞瘤肿瘤样本的基因表达数据，并尝试利用分子标志物来预测该疾病的亚型。这一亚型的特征是被称为“CpG 岛甲基化表型”（CpG island methylator phenotype，简称 “CIMP”）的大规模表观遗传改变 \(Noushmehr et al. 2010)\; 在我们的数据集中，一半的患者具有该亚型，其余患者则没有，我们将尝试预测哪些患者属于 CIMP 亚型。本练习需要两个数据对象：一个是每个肿瘤样本的基因表达值，另一个是每位患者的亚型注释。在表达数据集中，每一行是一位患者，每一列是一个基因表达值，共有 184 个肿瘤样本。对于实际应用而言，这个数据集可能偏小，但它与本书的基因组学主题非常契合，而且小数据集训练起来耗时更短，有利于结果的可重复性。现在，我们使用 `readRDS()` 函数从 #strong[compGenomRData] 包中读取这些数据集。

```r
# get file paths
fileLGGexp=system.file("extdata",
                      "LGGrnaseq.rds",
                      package="compGenomRData")
fileLGGann=system.file("extdata",
                      "patient2LGGsubtypes.rds",
                      package="compGenomRData")
# gene expression values
gexp=readRDS(fileLGGexp)
head(gexp[,1:5])
```

```
##       TCGA-CS-4941 TCGA-CS-4944 TCGA-CS-5393 TCGA-CS-5394 TCGA-CS-5395
## A1BG       72.2326      24.7132      46.3789      37.9659      19.5162
## A1CF        0.0000       0.0000       0.0000       0.0000       0.0000
## A2BP1     524.4997     105.4092     323.5828      19.7390     299.5375
## A2LD1     144.0856      18.0154      29.0942       7.5945     202.1231
## A2ML1     521.3941     159.3746     164.6157      63.5664     953.4106
## A2M     17944.7205   10894.9590   16480.1130    9217.7919   10801.8461
```

```r
dim(gexp)
```

```
## [1] 20501   184
```

```r
# patient annotation
patient=readRDS(fileLGGann)
head(patient)
```

```
##              subtype
## TCGA-FG-8185    CIMP
## TCGA-DB-5276    CIMP
## TCGA-P5-A77X    CIMP
## TCGA-IK-8125    CIMP
## TCGA-DU-A5TR    CIMP
## TCGA-E1-5311    CIMP
```

```r
dim(patient)
```

```
## [1] 184   1
```

== 数据预处理
<data-preprocessing>
在开始训练之前，我们需要对数据进行预处理。这可能包括探索性数据分析，以了解变量与样本之间的相互关系。例如，我们可能想检查预测变量之间的相关性，并只保留该组变量中的一个。此外，某些训练算法可能对数据的尺度或离群值敏感，我们应当在这一步处理这些问题。有时数据中可能存在缺失值，我们可以选择删除含有缺失值的样本，或者尝试对其进行插补。许多机器学习算法都无法处理缺失值。

我们将展示如何使用 `caret::preProcess()` 函数和 R 基础函数在实践中完成这一操作。请注意，可用的预处理选项比我们在这里展示的要多。`caret::preProcess()` 函数和 R 基础函数中还有更多可能性，本节只介绍一些基础内容。

=== 数据变换
<data-transformation>
我们要做的第一件事是数据归一化和变换。我们必须处理可能由实验操作方式以及数据收集过程中潜在问题引起的数据尺度问题。理想情况下，每个肿瘤样本的基因表达值应具有相似的分布。肿瘤样本之间的系统性差异必须得到校正。我们使用箱线图来检查是否存在这类差异。为了避免图形过于拥挤，我们只绘制前 50 个肿瘤样本。得到的箱线图见 #ref(<fig-boxML>)。

```r
boxplot(gexp[,1:50],outline=FALSE,col="cornflowerblue")
```

#figure(image("../figures/boxML-1.png", width: 60.0%),
  caption: [     基因表达值的箱线图。   ]
)
<fig-boxML>

看起来这些数据已经做过某种归一化处理。每个样本的基因表达值似乎具有相同的尺度。然而，它们呈现出长尾分布，因此对数变换可能可以解决这个问题。这些长尾分布含有离群值，可能会对模型产生不利影响。下面我们展示对数变换对某位患者基因表达谱的影响。我们加入伪计数 1 以避免出现 `log(0)`。得到的直方图见 #ref(<fig-logTransform>)。

```r
par(mfrow=c(1,2))
hist(gexp[,5],xlab="gene expression",main="",border="blue4",
     col="cornflowerblue")
hist(log10(gexp+1)[,5], xlab="gene expression log scale",main="",
     border="blue4",col="cornflowerblue")
```

#figure(image("../figures/logTransform-1.png", width: 60.0%),
  caption: [     第 5 位患者的基因表达分布（左）。同一位患者经对数变换后的基因表达分布（右）。   ]
)
<fig-logTransform>

由于取对数似乎能有效抑制极端值，我们在下面进行这一操作，并加入 $1$ 伪计数以便处理 $0$ 值：

```r
gexp=log10(gexp+1)
```

与此配合，我们还可以对数据进行缩尾处理（winsorize），即将极端值截断到第 1 和第 99 百分位数，或用户自定义的其他百分位数。但在继续之前，我们应该先对数据进行转置。在本例中，预测变量是基因表达值，它们应位于列的方向上。之前为了用箱线图检查系统性误差，将它们放在行的方向上没有问题，但机器学习算法要求预测变量位于列的方向上。

```r
# transpose the data set
tgexp <- t(gexp)
```

=== 数据过滤与标准化
<filtering-data-and-scaling>
我们可以过滤掉变异程度较低的预测变量。由于变异不大，它们不太可能具有任何预测价值，只会拖慢我们的算法。一般而言，变量越多，算法运行越慢。`caret::preProcess()` 函数可以帮助过滤近似零方差的预测变量。

```r
library(caret)
# remove near zero variation for the columns at least
# 85% of the values are the same
# this function creates the filter but doesn't apply it yet
nzv=preProcess(tgexp,method="nzv",uniqueCut = 15)

# apply the filter using "predict" function
# return the filtered dataset and assign it to nzv_tgexp
# variable
nzv_tgexp=predict(nzv,tgexp)
```

此外，我们也可以为变异性任意设定截断值。例如，我们可以选择保留变异程度最高的 1000 个预测变量。

```r
SDs=apply(tgexp,2,sd )
topPreds=order(SDs,decreasing = TRUE)[1:1000]
tgexp=tgexp[,topPreds]
```

我们还可以对数据中心化，正如第 4 章所述，即减去均值。经过这一步，预测变量的均值将为零。此外，我们还可以对数据进行标准化（scaling）。标准化时，预测变量的每个值都除以其标准差，因此各预测变量将具有相同的标准差。这些操作通常用于提高某些计算的数值稳定性。在基于距离的度量中，至少对数据进行中心化可能是有益的。我们现在使用 `preProcess()` 函数对数据进行中心化。这比 `scale()` 函数更实用，因为当我们得到新的数据点时，可以使用 `predict()` 函数和 `processCenter` 对象，按照与训练样本相同的方式对其进行处理。

```r
library(caret)
processCenter=preProcess(tgexp, method = c("center"))
tgexp=predict(processCenter,tgexp)
```

接下来，我们将过滤高度相关的预测变量。你也可以选择不这样做，因为某些方法能够处理预测变量之间的相关性。然而，预测变量越少，模型拟合的速度就越快。

```r
# create a filter for removing higly correlated variables
# if two variables are highly correlated only one of them
# is removed
corrFilt=preProcess(tgexp, method = "corr",cutoff = 0.9)
tgexp=predict(corrFilt,tgexp)
```

=== 处理缺失值
<dealing-with-missing-values>
在实际情况中，数据中会存在缺失值。在基因组学中，由于实验中的技术问题，某些基因或基因组位置可能没有值。我们必须能够处理这些缺失值。出于演示目的，我们现在在数据中引入 NA 值——在 R 中，"NA" 值通常用于表示缺失值。然后我们将展示如何检查和处理这些缺失值。一种方法是对其进行插补；这里，我们再次使用机器学习算法来猜测缺失值。另一种选择是丢弃含有缺失值的样本，或丢弃含有缺失值的预测变量。首先，我们将其中一个值替换为 NA，并检查它是否存在。

```r
missing_tgexp=tgexp
missing_tgexp[1,1]=NA
anyNA(missing_tgexp) # check if there are NA values
```

```
## [1] TRUE
```

接下来，我们将尝试从数据集中移除该基因。移除基因或样本各有缺点。你可能会移除一个对预测很重要的预测变量。移除含有缺失值的样本则会减少训练集中的样本数量。下面的代码检查矩阵中哪些值是 NA，然后计算列和，并保留列和等于 0 的所有列。含有 NA 值的列的列和会大于 0，具体数值取决于该列中 NA 值的数量。

```r
gexpnoNA=missing_tgexp[ , colSums(is.na(missing_tgexp)) == 0]
```

接下来，我们将尝试对缺失值进行插补。插补可以很简单，例如将缺失值赋为该变量的均值或中位数，或者赋为该缺失值所在样本的最近邻值的均值/中位数。我们将使用 `caret::preProcess()` 函数展示这两种方法。首先，让我们运行中位数插补。

```r
library(caret)
mImpute=preProcess(missing_tgexp,method="medianImpute")
imputedGexp=predict(mImpute,missing_tgexp)
```

另一种比中位数插补更精确的插补方法是基于样本的最近邻来插补缺失值。在这种情况下，算法会找出与含有 NA 值的样本向量最相似的样本。接着，算法对这些邻居的非缺失值取平均，并用该平均值替换缺失值。

```r
library(RANN)
knnImpute=preProcess(missing_tgexp,method="knnImpute")
knnimputedGexp=predict(knnImpute,missing_tgexp) 
```

== 拆分数据
<splitting-the-data>
此时，我们可能会选择将数据拆分为测试集和训练集。这样做的原因是，我们需要一个未参与训练的独立测试。这一点在接下来的章节中会更加清晰，但如果没有单独的测试集，我们就无法评估模型的性能，也无法对其进行恰当的调优。

=== 留出测试数据集
<holdout-test-dataset>
数据拆分策略有多种。首先，我们将 30% 的数据拆分出来作为测试集。这种方法是检验模型性能的黄金标准。通过这种方式，我们得到了一个模型从未见过的独立数据集。首先，我们创建一个同时包含预测变量和响应变量的单一数据框。

```r
tgexp=merge(patient,tgexp,by="row.names")

# push sample ids back to the row names
rownames(tgexp)=tgexp[,1]
tgexp=tgexp[,-1]
```

现在响应变量（即类别标签）已经合并到我们的数据集中，我们可以使用 `caret::createPartition()` 函数将其拆分为测试集和训练集。

```r
set.seed(3031) # set the random number seed for reproducibility 

# get indices for 70% of the data set
intrain <- createDataPartition(y = tgexp[,1], p= 0.7)[[1]]

# seperate test and training sets
training <- tgexp[intrain,]
testing <- tgexp[-intrain,]
```

=== 交叉验证
<cross-validation>
在某些情况下，我们的数据点可能太少，而将数据集中相当大的一部分留作留出测试集的代价又太高。在这些情况下，像交叉验证这样的基于重采样的技术可能会很有用。

交叉验证的做法是将数据随机拆分为 $k$ 个子集，称为 k 折（k-folds）。举例来说，对于 100 个数据点进行 5 折交叉验证时，我们会创建 5 折，每折包含 20 个数据点。然后我们构建模型并估计误差 5 次。每次将其中四组合并（得到 80 个数据点）用于训练模型，再用未参与模型构建的第 5 组 20 个数据点来估计测试误差。在 5 折交叉验证中，我们会得到 5 个误差估计值，可以对它们取平均，从而获得更稳健的测试误差估计。

k 折交叉验证的一种极端情形，是将 $k$ 设为数据点的数量，也就是我们这里肿瘤样本的数量。这被称为留一法交叉验证（LOOCV）。它可能优于 k 折交叉验证，但如果数据点数量很大，训练这么多模型会耗费太多时间。

`caret` 包}为所有机器学习方法内置了交叉验证功能，我们将在后面的章节中使用它。

=== Bootstrap 重采样
<bootstrap-resampling>
另一种估计预测误差的方法是使用 bootstrap 重采样。这是一种通用方法，我们已经在 #ref(<sec-stats>) 中介绍过。它可以用来估计任何统计参数的变异性。在这里，该参数就是测试误差或测试准确率。

我们从原始数据集中有放回地抽取训练集（与原数据集大小相同），然后用这个 bootstrap 重采样集构建模型。接着，我们取那些未被抽入随机样本的数据点，并对它们进行标签预测。这些数据点被称为“袋外（OOB）样本”。我们多次重复这一过程，并记录 OOB 样本的误差。我们可以对 OOB 误差取平均来估计真实的测试误差。这是一种强大的方法，不仅用于估计测试误差，还被融入了某些机器学习方法（如随机森林）的训练过程。通常，我们应该将这一过程重复数百次乃至上千次，以获得良好的估计。然而，限制因素在于构建和测试这么多模型所需的时间。如果训练的时间成本太高，重复 20 到 30 次可能就足够了。同样，`caret` } 包为许多机器学习模型提供了 bootstrap 接口，可用于训练前的抽样以及在 OOB 样本上估计误差。

== 用 k 近邻预测疾病亚型
<predicting-the-subtype-with-k-nearest-neighbors>
在尝试预测疾病亚型这类标签时，最容易理解的做法之一就是寻找相似的样本，并将这些相似样本的标签赋予我们的样本。

从概念上讲，k 近邻（k-NN）与我们之前看到的聚类算法非常相似。如果我们有一种度量样本间距离的方法，就可以找出与新样本最近的 $k$ 个样本，并使用投票方法来决定新样本的标签。

让我们用癌症数据运行 k-NN 算法。为了便于说明，我们对训练数据和测试数据提供相同的数据集。将训练数据同时作为测试数据提供，可以让我们看到训练误差或训练准确率，也就是模型在训练所用数据上的表现。下面我们使用 `caret:knn3()` 函数运行 k-NN。最重要的参数是 `k`，即要考虑的最近邻数量。这里我们将其设为 5。稍后我们会讨论如何找到最优的 `k`。

```r
library(caret)
knnFit=knn3(x=training[,-1], # training set
            y=training[,1], # training set class labels
            k=5)
# predictions on the test set
trainPred=predict(knnFit,training[,-1])
```

== 评估我们模型的性能
<assessing-the-performance-of-our-model>
我们需要定义一些指标来检验模型是否有效。该算法试图降低分类误差，换句话说，就是试图提高训练准确率。在性能评估方面，还有其他一些不同的指标需要考虑。所有用于二分类的指标都依赖于下表，表中列出了真阳性（TP）、假阳性（FP）、真阴性（TN）和假阴性（FN）的数量，类似于我们之前在统计学一章的假设检验一节中使用过的表格。

#figure(
  align(center)[#table(
    columns: (22.22%, 29.17%, 30.56%),
    align: (auto,center,center,),
    table.header([], [实际为 CIMP], [实际为 noCIMP],),
    table.hline(),
    [预测为 CIMP], [真阳性（TP）], [假阳性（FP）],
    [预测为 noCIMP], [假阳性（FN）], [真阴性（TN）],
  )]
  , kind: table
  )

准确率是需要首先关注的指标。该指标就是 $\( T P + T N \) \/ \( T P + T N + F P + F N \)$，表示我们判断正确的次数所占的比例。还有其他一些重要的准确率类指标，它们由 `caret` 函数输出，我们将在下文介绍其中的几种。

精确率，即 $T P \/ \( T P + F P \)$，反映的是我们对自己做出的 CIMP 判定有多大的信心。如果我们的方法非常精确，假阳性就会很少。这意味着每当我们判定出一个 CIMP 事件时，都能比较有把握地确定它不是假阳性。

灵敏度，即 $T P \/ \( T P + F N \)$，衡量的是我们把 CIMP 样本漏判为 noCIMP 的频率。在 noCIMP 样本上犯的错误越少，我们的灵敏度就越高。你也可以在患病/健康的情境中理解灵敏度：灵敏度很高的方法善于在人确实患病时将其判定为患病。

特异度，即 $T N \/ \( T N + F P \)$，反映的是我们判定某个样本为 noCIMP 时有多大把握。如果我们的方法特异度不够高，就会把许多实际上并不属于该亚型的患者判定为 CIMP。在患病/健康的情境中，特异度很高的方法善于不把健康人误判为患病。

作为前面介绍的准确率的一种替代指标，有“平衡准确率”（balanced accuracy）。当各类别的样本数量相差悬殊（类别不平衡）时，准确率的表现并不好。例如，如果有 90 个 CIMP 样本和 10 个 noCIMP 样本，只要把所有样本都判定为 CIMP，准确率默认就会达到 0.9。在这类情况下，使用“平衡准确率”指标会有所帮助。它就是 $\( P r e c i s i o n + S e n s i t i v i t y \) \/ 2$。在上面类别不平衡的场景中，“平衡准确率”将是 0.5。另一个考虑到了偶然因素也可能产生的准确率的指标是“Kappa 统计量”或“Cohen's Kappa”。该指标将期望准确率纳入其中，而期望准确率会受到训练集中类别不平衡的影响，因此它提供了一个针对这种影响进行校正的度量。

在上面的 k-NN 例子中，我们在同一份数据上进行了训练和测试。模型返回的是针对训练数据的预测标签。我们可以使用 `caret::confusionMatrix()` 函数计算这些准确率指标，这有时被称为训练准确率。如果取 $1 - a c c u r a c y$，得到的就是“训练误差”。

```r
# get k-NN prediction on the training data itself, with k=5
knnFit=knn3(x=training[,-1], # training set
            y=training[,1], # training set class labels
            k=5)

# predictions on the training set
trainPred=predict(knnFit,training[,-1],type="class")

# compare the predicted labels to real labels
# get different performance metrics
confusionMatrix(data=training[,1],reference=trainPred)
```

```
## Confusion Matrix and Statistics
## 
##           Reference
## Prediction CIMP noCIMP
##     CIMP     65      0
##     noCIMP    2     63
##                                           
##                Accuracy : 0.9846          
##                  95% CI : (0.9455, 0.9981)
##     No Information Rate : 0.5154          
##     P-Value [Acc > NIR] : <2e-16          
##                                           
##                   Kappa : 0.9692          
##                                           
##  Mcnemar's Test P-Value : 0.4795          
##                                           
##             Sensitivity : 0.9701          
##             Specificity : 1.0000          
##          Pos Pred Value : 1.0000          
##          Neg Pred Value : 0.9692          
##              Prevalence : 0.5154          
##          Detection Rate : 0.5000          
##    Detection Prevalence : 0.5000          
##       Balanced Accuracy : 0.9851          
##                                           
##        'Positive' Class : CIMP            
## 
```

现在，让我们再次使用 `knn` 函数，并在预测类别和真实类别上应用 `confusionMatrix()` 函数，看看测试集准确率的情况。

```r
# predictions on the test set, return class labels
testPred=predict(knnFit,testing[,-1],type="class")

# compare the predicted labels to real labels
# get different performance metrics
confusionMatrix(data=testing[,1],reference=testPred)
```

```
## Confusion Matrix and Statistics
## 
##           Reference
## Prediction CIMP noCIMP
##     CIMP     27      0
##     noCIMP    2     25
##                                           
##                Accuracy : 0.963           
##                  95% CI : (0.8725, 0.9955)
##     No Information Rate : 0.537           
##     P-Value [Acc > NIR] : 2.924e-12       
##                                           
##                   Kappa : 0.9259          
##                                           
##  Mcnemar's Test P-Value : 0.4795          
##                                           
##             Sensitivity : 0.9310          
##             Specificity : 1.0000          
##          Pos Pred Value : 1.0000          
##          Neg Pred Value : 0.9259          
##              Prevalence : 0.5370          
##          Detection Rate : 0.5000          
##    Detection Prevalence : 0.5000          
##       Balanced Accuracy : 0.9655          
##                                           
##        'Positive' Class : CIMP            
## 
```

测试集的准确率通常不如训练集的准确率，这也是常见的情况。正因如此，评估性能的最佳方式是使用模型训练时未曾用到的测试数据。这能让你了解模型在真实场景中的表现——届时模型将用于预测它从未见过的数据。

=== 受试者工作特征（ROC）曲线
<receiver-operating-characteristic-roc-curves>
评估模型性能时，一个重要且常用的指标是受试者工作特征（ROC）曲线。ROC 曲线的绘制方法是：在一系列连续变化的阈值上评估模型的类别概率。通常，在二分类问题中，方法会返回样本属于某一类的概率。如果该概率高于 $0.5$，就将其判定为，比如，A 类；如果低于 $0.5$，则判定为 B 类。然而，我们可以移动这个阈值，从而改变 A 类或 B 类的判定标准。对每个候选阈值，将得到的灵敏度与 1−特异度相互作图。最理想的预测结果会落在左上角，代表 100% 的灵敏度（没有假阴性）和 100% 的特异度（没有假阳性）。对于最好的模型，曲线几乎呈方形。由于这是重要的信息，人们会计算曲线下面积（AUC）。AUC 是一个介于 0 和 1 之间的量，越接近 1，说明分类器在灵敏度和特异度方面的表现越好。对于一个没有信息量的分类模型，AUC 将为 $0.5$。虽然 ROC 曲线最初是为二分类问题设计的，但后来的扩展使其也能用于多分类问题。

ROC 曲线还可以用来为二分类问题确定类别概率的其他截断值。然而，这总是会在灵敏度与特异度之间产生权衡。有时我们可能希望限制假阳性的数量，因为这类错误对具体个案而言代价太高。例如，如果预测你患有某种疾病，你可能会被建议接受手术。但如果你的分类器假阳性率较高、特异度较低，你可能就会无缘无故地接受手术。通常，我们希望分类模型同时具有高特异度和高灵敏度，但这在现实世界中并不总是可行的。你可能需要针对具体问题权衡哪个更重要，并设法提高它。

接下来，我们将展示如何在 k-NN 应用中使用 ROC 曲线。该方法要求分类概率的格式为：概率 0 表示类别 "noCIMP"，概率 1 表示类别 "CIMP"。这样，通过改变判定样本为 "noCIMP" 或 "CIMP" 的概率截断值，就可以绘制出 ROC 曲线。下面我们从 k-NN 得到一个类似的概率，但需要将其转换为上述格式。然后，我们将这些类别概率输入 `pROC::roc()` 函数来计算 ROC 曲线和曲线下面积。得到的 ROC 曲线如 #ref(<fig-ROC>) 所示。

```r
library(pROC)

# get k-NN class probabilities
# prediction probabilities on the test set
testProbs=predict(knnFit,testing[,-1])

# get the roc curve
rocCurve <- pROC::roc(response = testing[,1],
                predictor = testProbs[,1],
              ## This function assumes that the second
              ## class is the class of interest, so we
              ## reverse the labels.
              levels = rev(levels(testing[,1])))
# plot the curve
plot(rocCurve, legacy.axes = TRUE)
```

#figure(image("../figures/ROC-1.png", width: 60.0%),
  caption: [     k-NN 的 ROC 曲线。   ]
)
<fig-ROC>

```r
# return area under the curve
pROC::auc(rocCurve)
```

```
## Area under the curve: 0.976
```

== 模型调优与避免过拟合
<model-tuning-and-avoiding-overfitting>
我们如何知道自己选取的 $k$ 是最优的？一种直接的方法是尝试许多不同的 $k$ 值，并检验模型的准确率。我们先来考察不同 $k$ 值对训练准确率的影响。下面，我们将遍历许多 $k$ 值，并计算每个值对应的训练准确率。

```r
set.seed(101)
k=1:12 # set k values
trainErr=c() # set vector for training errors
for( i in k){
  
  knnFit=knn3(x=training[,-1], # training set
              y=training[,1], # training set class labels
              k=i)

  # predictions on the training set
  class.res=predict(knnFit,training[,-1],type="class")

  # training error
  err=1-confusionMatrix(training[,1],class.res)$overall[1]
  trainErr[i]=err
}

# plot training error vs k
plot(k,trainErr,type="p",col="#CC0000",pch=20)

# add a smooth line for the trend
lines(loess.smooth(x=k, trainErr,degree=2),col="#CC0000")
```

#figure(image("../figures/trainingErrork-1.png", width: 60.0%),
  caption: [     k-NN 对胶质瘤样本分类的训练误差。   ]
)
<fig-trainingErrork>

得到的训练误差图如 #ref(<fig-trainingErrork>) 所示。我们可以看到 $k$ 对训练误差的影响：随着 $k$ 增大，模型在训练集上的表现往往略差。这是合理的，因为当 $k$ 很大时，我们会纳入越来越多的近邻，到了某个程度就会开始把其他类的数据点也考虑进来，从而降低准确率。

然而，正如前面提到的，查看训练准确率并不是检验模型的正确方式。模型通常要在构建模型时未使用的数据集上进行检验。有多种策略可以做到这一点。我们已经把数据集的一部分划为测试集，下面就用代码看看如何在测试数据上进行检验。得到的图如 #ref(<fig-testTrainErr>) 所示。

```r
set.seed(31)
k=1:12
testErr=c()
for( i in k){

  knnFit=knn3(x=training[,-1], # training set
              y=training[,1], # training set class labels
              k=i)

  # predictions on the training set
  class.res=predict(knnFit,testing[,-1],type="class")
  testErr[i]=1-confusionMatrix(testing[,1],
                                 class.res)$overall[1]
 
}

# plot training error
plot(k,trainErr,type="p",col="#CC0000",
     ylim=c(0.000,0.08),
     ylab="prediction error (1-accuracy)",pch=19)
# add a smooth line for the trend
lines(loess.smooth(x=k, trainErr,degree=2), col="#CC0000")

# plot test error
points(k,testErr,col="#00CC66",pch=19) 
lines(loess.smooth(x=k,testErr,degree=2), col="#00CC66")
# add legend
legend("bottomright",fill=c("#CC0000","#00CC66"),
       legend=c("training","test"),bty="n")
```

#figure(image("../figures/testTrainErr-1.png", width: 60.0%),
  caption: [     k-NN 对胶质瘤样本分类的训练误差与测试误差。   ]
)
<fig-testTrainErr>

当然，测试数据展现了不同的情形。无限增大 $k$ 并不是最佳策略。测试错误率在一段时间后会上升。增大 $k$ 会让过多的数据点影响对新样本类别的判定，这可能并不可取，因为这种策略最终可能把其他类的点也纳入进来。另一方面，如果把 $k$ 设得太低，我们就限制了模型只能查看少数几个近邻。

此外，在训练集上表现最佳的 $k$ 值并不一定是对测试集最佳的 $k$。事实上，如果我们坚持把 $k = 1$ 当作从训练集得到的最优 $k$，那么在测试集上的表现会更差。这时我们就可以谈到过拟合的概念。过拟合指的是模型对训练集中的数据拟合得极好，但在测试数据上却表现不佳；换句话说，模型无法泛化。类似地，当模型没有从训练数据中学到足够的信息、过于简单时，就会出现欠拟合。理想情况下，在调优模型时，我们应该使用能够估计真实测试误差的方法，例如交叉验证、自助法或留出测试集。

=== 模型复杂度与偏差—方差权衡
<model-complexity-and-bias-variance-trade-off>
过拟合与欠拟合的问题与模型复杂度以及相关的偏差—方差权衡密切相关。下面我们将介绍这些概念。首先需要指出，预测误差取决于测试样本类别标签的真实值与预测值。测试样本的标签或取值并不依赖于预测；这里唯一可变的是模型。因此，如果我们能够用不同的数据集为同一个问题训练多个模型，我们对测试集的预测结果就会有所不同。这意味着我们的预测误差也会随之变化。有了这个设定，我们就可以讨论给定机器学习模型的期望预测误差。即：如果你能训练多个模型，那么在测试集上得到的平均误差就是期望预测误差。这一期望预测误差在很大程度上可以分解为两部分：由模型变异性导致的预测波动（方差），以及期望预测值与响应变量正确值之间的差异（偏差）。形式上，期望预测误差 $E \[ E r r o r \]$ 可分解如下：

$ E \[ E r r o r \] = B i a s^2 + V a r i a n c e + sigma_e^2 $ 注意，在上式中 $sigma_e^2$ 是不可约误差。这是任何模型从根本上都无法解释的噪声项。偏差在形式上就是期望预测值与正确响应值之间的差异，即 $Y$：$B i a s = \( Y - E \[ P r e d i c t e d V a l u e \] \)$。方差则是指我们针对同一问题用不同训练集多次构建模型时，预测值的波动程度：$V a r i a n c e = E \[ \( P r e d i c t e d V a l u e - E \[ P r e d i c t e d V a l u e \] \)^2 \]$。注意，这个方差的值并不依赖于测试样本的正确值。

高方差的模型通常是比较复杂的模型，它们拥有许多可调节的旋钮或参数，能够很好地拟合训练数据。这类模型由于过于灵活，可能对训练数据拟合过度，从而在新数据集上表现不佳。另一方面，简单的、复杂度较低的模型缺乏足够的灵活性去完美拟合每一个数据集，因此可以避免过拟合。然而，如果它们不够灵活，无法建模或至少近似预测变量与响应变量之间的真实关系，就可能出现欠拟合。偏差项主要反映模型的一般性能（预测的期望值或平均值），可以归因于用较简单的模型去近似现实问题。这些简单模型的预测波动较小，因此其预测误差将主要由偏差项构成。

在现实中，偏差与方差之间总是存在权衡（见 #ref(<fig-varBias>)）。用复杂模型增大方差会降低偏差，但可能导致过拟合。相反，简单模型会以增大模型方差为代价提高偏差，从而可能导致欠拟合。模型复杂度存在一个最优点，即过拟合与欠拟合之间的平衡点。在实践中，并没有解析方法可以找到这个最优复杂度。我们必须使用准确的预测误差度量，探索不同的模型复杂度水平，并选择使总体误差最小的复杂度。另一种方法是使用“一个标准误规则”。我们不选择使误差估计最小的参数，而是选择误差估计落在最优模型一个标准误范围之内的最简单模型（见 \(Friedman et al. 2001)第 7 章）。其背后的理由是：由于该模型的性能与最优模型没有统计显著差异，选择简单模型有望在未见过的数据上表现更好。你可能会在某些机器学习软件包中看到选择“一个标准误”模型的选项。

#figure(image("../figures/Variance-bias.png", width: 80.0%),
  caption: [     偏差—方差权衡的示意图：总预测误差的各组成部分与模型复杂度的关系。   ]
)
<fig-varBias>

在我们的 k-NN 例子中，较小的 $k$ 值会产生更灵活的模型。这可能有违直觉，但正如我们之前解释过的，较小的 $k$ 值会以一种高度依赖具体数据的方式拟合数据，很可能泛化不佳。因此从这个角度看，较小的 $k$ 值会导致复杂度更高、方差更大的模型。相反，较大的 $k$ 值会导致方差较小但偏差较大。#ref(<fig-kNNboundary>) 展示了 $k = 2$ 和 $k = 12$ 两个不同 k-NN 模型的决策边界。为了能在二维平面上绘制，我们在训练数据集的主成分 1 和主成分 2 上运行模型，并预测该二维空间中许多点的类别标签。可以看到，$k = 2$ 产生了一个多变的模型，它激进地试图将所有训练样本都归入正确的类别。这造成了一个高方差模型，因为该模型在不同数据集之间可能发生剧烈变化。另一方面，设置 $k = 12$ 会产生一个决策边界更平滑的模型。由于该模型在决策时考虑了许多点，因此方差更小，决策边界也更平滑。

#figure(image("../figures/knnDecisionBoundPCA.png", width: 70.0%),
  caption: [     k-NN 模型中不同 k 值对应的决策边界。k=12 产生平滑的决策边界，并忽略边界两侧的某些数据点。k=2 的边界则不那么平滑，且更多变。   ]
)
<fig-kNNboundary>

=== 用于模型调优和测试的数据划分策略
<data-split-strategies-for-model-tuning-and-testing>
数据划分策略对于准确预测测试误差至关重要。正如我们在模型复杂度/偏差—方差的讨论中所看到的，估计预测误差是模型调优的核心，以便找到复杂度合适的模型。因此，我们将重新审视这一话题，展示在实践中如何构建和测试模型，并度量它们的预测误差。

==== 训练—验证—测试
<training-validation-test>
这种数据拆分策略会将数据集划分为三部分：训练集、验证集和测试集。在该策略中，训练集用于训练数据，验证集用于将模型调整到尽可能好的状态。最后一部分即“测试集”，只用于最终测试，不应参与模型调优。它被视为模型在真实世界中的预测误差。这种策略适用于数据量足够大、能够进行三路划分的情况。上文使用的测试集很可能太小，仅凭一个测试集难以可靠地度量预测误差。在这种情况下，自助法或交叉验证能得到更稳定的结果。

==== 交叉验证
<cross-validation-1>
当数据量不足以进行三路划分时，更切合实际的做法是交叉验证。在模型调优阶段，你也可以使用交叉验证，而不是只做一次训练集—验证集划分。与三路划分一样，最终的预测误差仍可以用测试集来估计。换言之，我们可以将 80% 的数据用于结合交叉验证的模型构建，而最终模型性能则在测试集上度量。

我们已经把胶质瘤数据集拆分成了训练集和测试集。现在，我们将演示如何使用 `caret::train()` 函数运行带交叉验证的 k-NN 模型。该函数会通过交叉验证为不同的 $k$ 值训练模型。每个 $k$ 值都会经过交叉验证的训练与测试，以估计每个 $k$ 对应的预测性能。随后我们将绘制交叉验证误差，所得图形见 #ref(<fig-kknCv>)。

```r
set.seed(17)
# this method controls everything about training
# we will just set up 10-fold cross validation
trctrl <- trainControl(method = "cv",number=10)

# we will now train k-NN model
knn_fit <- train(subtype~., data = training, 
                 method = "knn",
                 trControl=trctrl,
                 tuneGrid = data.frame(k=1:12))

# best k value by cross-validation accuracy
knn_fit$bestTune
```

```
##   k
## 4 4
```

```r
# plot k vs prediction error
plot(x=1:12,1-knn_fit$results[,2],pch=19,
     ylab="prediction error",xlab="k")
lines(loess.smooth(x=1:12,1-knn_fit$results[,2],degree=2),
      col="#CC0000")
```

#figure(image("../figures/kknCv-1.png", width: 60.0%),
  caption: [     k-NN 模型中 k 的预测误差交叉验证估计。   ]
)
<fig-kknCv>

根据 #ref(<fig-kknCv>)，交叉验证准确率表明 $k = 5$ 是最佳的 $k$ 值。另一方面，我们也可以尝试自助法重抽样，通过这种方式检验预测误差。我们同样使用 `caret::trainControl()` 函数进行自助抽样并估计基于 OOB 的误差。然而，对于像本例中这样较少的样本量，预测误差的估计值与真实值之间的差异可能很大。下面我们展示如何在 k-NN 模型中使用自助法。

```r
set.seed(17)
# this method controls everything about training
# we will just set up 100 bootstrap samples and for each 
# bootstrap OOB samples to test the error
trctrl <- trainControl(method = "boot",number=20,
                       returnResamp="all")

# we will now train k-NN model
knn_fit <- train(subtype~., data = training, 
                 method = "knn",
                 trControl=trctrl,
                 tuneGrid = data.frame(k=1:12))
```

== 变量重要性
<variable-importance>
机器学习模型的另一个重要用途，是弄清哪些变量对预测更为重要。这类信息可能带来潜在的生物学洞见，或有助于设计更好的数据采集方法与实验方案。

变量重要性度量可以分为两类：依赖于模型的和不依赖于模型的。许多机器学习方法自带内置的变量重要性度量，它们或许能将预测变量之间的相关结构纳入重要性的计算之中。而模型无关的方法则无法利用任何模型内部信息。下面我们将介绍一些模型无关的策略。至于依赖模型的重要性度量，将在介绍那些内置变量重要性度量的机器学习方法时再作说明。

一种简单的变量重要性方法是计算相关性或应用统计检验，来检验预测变量与响应变量之间的关联。变量可以依据这些关联的强度进行排序。对于分类问题，可以通过对预测变量设定阈值来计算 ROC 曲线，并为每个变量计算 AUC，再据此对变量排序。然而，这些方法完全忽略了变量在其他变量存在时的表现。`caret::filterVarImp()` 函数实现了其中一些策略。

如果某个变量对预测很重要，那么在模型训练之前移除该变量会导致性能下降。基于这一认识，我们可以逐个移除变量，在缺少该变量的情况下训练模型，并根据性能损失的大小对变量进行排序。最重要的变量必然会造成最大的性能损失。这种策略需要训练和测试模型的次数与预测变量的数目相同，这会耗费大量时间。一种相关但更实用的方法已被提出，它以与模型无关的方式度量变量重要性，而且无需重新训练 \(Biecek 2018; Fisher et al. 2018)。在这种情况下，不是在训练阶段移除变量，而是在测试阶段对变量进行置换。预测性能的损失通过比较原始响应变量的标签/值与将置换后的测试数据输入模型所得的标签/值来计算。这被称为“变量丢弃损失”（variable dropout loss）。在这种情况下，我们并没有真正丢弃变量，而是通过置换来破坏它们与响应变量之间的关系。丢弃损失会与“最坏情况”进行比较，即对响应变量本身进行置换，再与原始响应变量进行比较，这被称为“基线损失”（baseline loss）。该算法根据变量的变量丢弃损失，或根据变量丢弃损失与基线损失的比值来对变量排序。这两个量成比例，但第二个量还包含有关基线损失的信息。

下面，我们运行 `DALEX::explain()` 函数，对变量执行置换丢弃策略。该函数需要机器学习模型以及新数据及其标签，才能执行基于置换的丢弃策略。这里我们向函数传入的是用于训练的数据。在可视化方面，可以使用 `DALEX::feature_importance()` 函数绘制损失，不过本例中我们不绘制结果。在接下来的小节中，我们将讨论特定方法的变量重要性度量。

```r
library(DALEX)
set.seed(102)
# do permutation drop-out
explainer_knn<- DALEX::explain(knn_fit, 
                               label="knn", 
                               data =training[,-1], 
                               y = as.numeric(training[,1]))

viknn=feature_importance(explainer_knn,n_sample=50,type="difference")
plot(viknn)
```

尽管变量逐一剔除策略在变量很多时依然会很慢，但它的优点是你可以使用任何黑箱模型，只要你能访问该模型并运行新的预测即可。本章后面的章节将介绍带有内置变量重要性度量的方法，由于这些度量是在训练过程中计算的，因此额外的计算开销较小。

== 如何处理类别不平衡
<how-to-deal-with-class-imbalance>
在基因组数据的许多机器学习应用中，一个常见的障碍是严重的类别不平衡。不平衡指的是被分类的各个组在规模上的相对差异。例如，如果我们的示例数据集存在类别不平衡，训练集中 CIMP 样本可能远多于 noCIMP 样本，或者相反。另一个类别不平衡严重的例子是增强子预测 \(Libbrecht and Noble 2015)。取决于你使用的训练数据集，人类基因组中增强子位置的正例样本可能只有几百个，也可能多达数千个。但无论哪种情况，负例集合（即“非增强子”）都会在训练中占据压倒性优势，因为人类基因组长达 30 亿个碱基对，其中大部分并不与增强子注释重叠。无论你采用何种策略构建负例集合，它包含的数据点都会远多于正例集合。正如我们在上文模型性能部分提到的，如果类别规模严重不平衡，训练算法可能仅仅通过把所有样本都判为同一类就能获得更高的准确率。这一点会体现在特异性和敏感性指标以及相关的平衡准确率指标上。下面我们将讨论几种在训练集存在类别不平衡时可能有帮助的技术。

=== 通过抽样实现类别平衡
<sampling-for-class-balance>
如果我们通过观察各类别的相对规模以及模型的相关准确率指标，判断类别不平衡是一个问题，那么有几种方法可能有帮助。首先，我们可以在构建训练集时尝试抽样或“分层”抽样。简单来说，就是在训练之前，用数据的样本子集来构建分类模型，使各类别规模相同。这可以是对数据点过多的类别进行下采样。为此，你可以直接使用 `sample()` 或 `caret::downSample()` 函数，在建模之前创建训练集。此外，也可以通过有放回抽样（类似于自助法抽样）对少数类进行上采样，以补足缺失的数据点数量，例如使用 `caret::upSample()` 函数。还有更高级的上采样方法，例如合成上采样方法 SMOTE \(Chawla et al. 2002)。在该方法中，少数类的每个数据点通过以下方式被合成地扩充：从该数据点的 k 近邻中选取一个，将其预测变量向量与原数据点预测变量向量之间的差值乘以一个介于 $0$ 和 $1$ 之间的随机数，然后加到原数据点的预测变量上。这样就生成了与原数据点相似但不完全相同的合成数据点。该方法以及其他类似的合成抽样方法都可以在 CRAN 上的 #link("https://cran.r-project.org/web/packages/smotefamily/index.html")[`smotefamily`] 包 } 中找到。

除了上述策略之外，一些方法还可以在训练过程中进行抽样，以应对类别不平衡的影响。例如，随机森林在训练过程中有一个抽样步骤，可以将这一步骤改为分层抽样。我们将在本章后面介绍随机森林。

然而，即使我们在训练集上进行抽样以避免上述问题，测试集的类别比例仍应保持原始类别标签的比例，以便在真实情境下评估模型性能。

=== 调整样本权重
<altering-case-weights>
对于某些方法，我们可以按照少数类所受不平衡的程度成比例地设置不同的样本权重。这意味着来自少数类的样本将拥有更高的样本权重，其效果相当于对少数类进行了上采样。基于逻辑回归的方法和提升（boosting）方法都是可以利用样本权重的算法示例，这两者都将在后文介绍。

=== 选择不同的分类分数阈值
<selecting-different-classification-score-cutoffs>
处理类别不平衡的另一种简单方法，是根据类别不平衡的方向，选择一个能最小化多余真阳性或假阳性的预测分数阈值。这可以简单地通过 ROC 曲线来实现。例如，二分类问题的经典预测阈值是 0.5。我们可以调整这一阈值，以优化敏感性和特异性。

== 处理相关预测变量
<dealing-with-correlated-predictors>
高度相关的预测变量会导致共线性问题，这会大大增加模型方差，尤其是在回归的情境下。在某些情况下，多个预测变量之间可能存在相关关系，这被称为多重共线性。存在相关变量会导致模型不必要地复杂，包含超出所需的预测变量。从数据收集的角度来看，花费时间和金钱去收集相关变量可能是徒劳无功的。就线性回归或基于回归的模型而言，共线性问题更为严重，因为它会造成模型不稳定，使统计推断变得困难或不可靠。另一方面，如果训练集和未来测试数据集中的相关结构相同，那么变量之间的相关性可能不会影响预测性能。然而，更常见的情况是，训练集内部的相关结构可能导致过拟合。

如果共线性是个问题，可以采取以下几种做法：

- 我们可以对训练数据做主成分分析（PCA），这会创建新变量并消除它们之间的共线性。然后可以在这些新维度上训练模型。缺点是这些变量更难解释，因为它们现在是原始变量的线性组合，变量重要性也更难解读。

- 正如我们在数据预处理一节中已经展示的，可以尝试变量过滤，减少相关变量的数量。然而，这可能无法解决多重共线性问题——即变量之间虽然不直接相关，但它们的线性组合却可能相关。

- 一些方法特定的技术（如正则化）可以减弱共线性的影响。正如我们将在后面的章节中看到的，正则化是一种用于防止过拟合的技术，它也能抑制共线性的影响。此外，基于决策树的方法受共线性影响较小。

== 树与森林：随机森林实战
<trees-and-forests-random-forests-in-action>
=== 决策树
<decision-trees>
决策树是各种机器学习任务中的常用方法，主要因为它具有极高的可解释性。决策树是对预测变量的一系列过滤操作，这一系列过滤最终给出一个类别预测。每个过滤器都是一个二元的是/否问题，从而在过滤序列中产生分叉，形成树状结构。过滤器取决于预测变量的类型。如果变量是分类型的，例如性别，那么过滤器可以是“性别是否为女性”这类问题。如果变量是连续型的，例如基因表达，过滤器可以是“PIGX 表达量是否大于 210？”。我们基于这些问题对样本进行过滤的每个位置都称为“决策节点”。决策树拟合算法会根据决策节点在应用后能否将样本较好地划分到各个类别，来寻找决策节点上的最佳变量。决策树既能处理分类型预测变量，也能处理数值型预测变量，易于解释，并且可以处理缺失变量。尽管有这些优点，决策树如果生长得很深就容易过拟合，可能学到不规则的模式。

基于树的机器学习算法有很多变体。不过，大多数算法都以自顶向下的方式构建决策节点。它们根据划分后样本集的同质性程度来选择用于决策节点的最佳变量。同质性的一种度量是“基尼不纯度”。该度量在划分后对每个子集分别计算，然后以加权平均的方式求和。在一个两类问题中，如果一个决策节点将数据完美划分，其基尼不纯度为 $0$；如果一个节点将数据划分成一个包含 50% 类 A 和 50% 类 B 的子集，其不纯度为 $0.5$。形式上，对于包含 $K$ 个类别、且类别标签已知的一组样本，其基尼不纯度 $I_G \( p \)$ 定义如下，其中 $p_i$ 是在该子集中观察到类别 $i$ 的概率：

$ I_G \( p \) = sum_(i = 1)^K p_i \( 1 - p_i \) = sum_(i = 1)^K p_i - sum_(i = 1)^K p_i^2 = 1 - sum_(i = 1)^K p_i^2 $

例如，如果划分后的某个数据子集包含 75% 类 A 和 25% 类 B，其不纯度为 $1 - \( 0.75^2 + 0.25^2 \) = 0.375$。如果另一个子集包含 5% 类 A 和 95% 类 B，其不纯度为 $1 - \( 0.95^2 + 0.05^2 \) = 0.095$。如果划分后两个子集的大小相等，则总的加权不纯度为 $0.5 * 0.375 + 0.5 * 0.095 = 0.235$。这些计算会针对每个候选变量和划分方式进行，每个节点都基于基尼不纯度的下降来构建。如果变量是连续型的，则根据最佳不纯度来确定切分值。例如，基因表达值的划分形如“PIGX 表达 \< 2.1”，其中 $2.1$ 是产生最佳不纯度的切分值。还有其他同质性度量方法，但基尼不纯度是随机森林所使用的度量，我们接下来将介绍随机森林。

=== 从树到森林
<trees-to-forests>
随机森林正是为了克服决策树的缺点而设计的。它本质上就是决策树的集成。每棵树都用数据中随机选取的不同部分以及随机选取的预测变量进行训练。引入随机性的目的是降低模型的方差，从而避免过拟合，代价是偏差略有增加以及可解释性有所损失。这种策略通常能提升最终模型的性能。

随机森林算法试图使各棵树之间去相关，让它们从数据中学到不同的东西。它通过选取随机子集的变量来实现这一点。如果一个或少数几个预测变量对响应变量具有很强的预测能力，这些特征会在许多树中被选中，导致这些树彼此相关。对预测变量进行随机子抽样可以确保并非每棵树都总是选中整体上最佳的预测变量，从而使模型有机会学习数据的其他特征。

构建随机森林模型时引入的另一种抽样方法是在构建每棵树之前进行自助法重抽样。这带来了袋外（OOB）误差预测的优势。在这种情况下，可以对那些处于袋外（即在某些比例的树中未参与训练）的训练样本估计预测误差。每个样本的预测误差可以从该样本为袋外的那些树中估计得到。据称，OOB 估计是交叉验证误差估计的一种良好替代方法 \(Breiman 2001)。

#figure(image("../figures/ml-random-forest-features.png", width: 70.0%),
  caption: [     随机森林概念。通过抽样策略构建单棵决策树，各棵树的投票决定最终的类别。   ]
)
<fig-RFcartoon>

出于演示目的，我们将使用 `caret` }包接口来调用 `ranger` 随机森林包}。这是原始随机森林算法的一个快速实现。对于随机森林，我们有两个关键参数。其中最关键的参数之一是树的每次分裂时要抽样的预测变量数量。该参数控制各棵树之间的独立性，如前所述，这可以限制过拟合。下面，我们将为肿瘤亚型问题拟合一个随机森林模型。为简单起见，我们将设置 `mtry=100`，并且不执行训练过程来寻找最佳的 `mtry` 值。然而，更好的做法是通过交叉验证运行模型，并让它根据交叉验证性能自动选择最佳参数。其默认值为预测变量数的平方根。另一个可以调节的变量是树中终端节点的最小节点大小（`min.node.size`）。它控制所生长树的深度。将其设置为较大的数值可能会带来轻微的精度损失，但算法会运行得更快。

```r
set.seed(17)

# we will do no resampling based prediction error
# although it is advised to do so even for random forests
trctrl <- trainControl(method = "none")

# we will now train random forest model
rfFit <- train(subtype~., 
               data = training, 
               method = "ranger",
               trControl=trctrl,
               importance="permutation", # calculate importance
               tuneGrid = data.frame(mtry=100,
                                     min.node.size = 1,
                                     splitrule="gini")
               )
# print OOB error
rfFit$finalModel$prediction.error
```

```
## [1] 0.01538462
```

=== 变量重要性
<variable-importance-1>
随机森林自带变量重要性度量。其中一种度量类似于“变量剔除度量”，即对预测变量进行置换。在这种情况下，使用 OOB（袋外）样本，并逐个对变量进行置换。每次都将带有置换变量的样本输入网络，并测量精度的下降。利用这一量值，可以对变量进行排序。

一种代价更低且性能相近的方法是使用基尼不纯度（gini impurity）。每当一个变量在树中被用于分裂时，子节点的基尼不纯度都会低于父节点。该方法将每个变量在各棵树中的基尼不纯度下降量累加起来，再除以森林中树的数量。这一度量通常与置换重要性度量一致 \(Breiman 2001)。下面，我们将绘制基于置换的重要性度量。该度量已在上面的模型运行过程中计算完成。我们将使用 `caret::varImp()` 函数获取重要性值，并用 `plot()` 函数进行绘图；结果如 #ref(<fig-RFvarImp>) 所示。

```r
plot(varImp(rfFit),top=10)
```

#figure(image("../figures/RFvarImp-1.png", width: 50.0%),
  caption: [     基于置换方法得到的随机森林分类的前 10 个重要变量。   ]
)
<fig-RFvarImp>

== 逻辑回归与正则化
<logistic-regression-and-regularization>
逻辑回归是一种统计方法，用于基于预测变量对二元响应变量进行建模。虽然它最初是为两类或二元响应问题设计的，但该方法可以推广到多类问题。不过，我们的示例肿瘤样本数据是一个二元响应或两类问题，因此本章不会深入讨论多类情形。

逻辑回归在概念上与线性回归非常相似，它可以被看作一个“最大似然估计”问题：我们试图找到使观测数据从感兴趣的统计分布中被抽出的似然最大化的统计参数。这也与监督机器学习算法中常见的代价/损失函数方法密切相关。对于二元响应变量，简单的线性回归模型（如 $y_i tilde.op beta_0 + beta_1 x_i$）是一个糟糕的选择，因为它很容易产生超出 $0$ 到 $1$ 边界的值。我们需要的是一个将预测的下界限制为零、上界限制为 $1$ 的模型。实现这一要求的第一步是以不同的方式表述问题。如果 $y_i$ 只能取 $0$ 或 $1$，我们可以将 $y_i$ 表述为一个随机变量的实现，该随机变量分别以概率 $p_i$ 和 $1 - p_i$ 取值 1 和 0。这个随机变量服从伯努利分布，于是我们可以不直接预测二元变量，而是将问题表述为 $p_i tilde.op beta_0 + beta_1 x_i$。然而，我们最初的问题依然存在：简单线性回归仍会产生超出 $0$ 和 $1$ 边界的值。满足边界要求的模型是如下所示的概率方程。

$ p_i = frac(e^(\( beta_0 + beta_1 x_i \)), 1 + e^(\( beta_0 + beta_1 x_i \))) $

通过以下变换，该方程可以被线性化

$ "logit" \( p_i \) = ln (frac(p_i, 1 - p_i)) = beta_0 + beta_1 x_i $ 等式左侧被称为 logit，即“logistic unit”的缩写。它也被称为对数几率（log odds）。在这种情况下，我们的模型将在对数尺度上产生数值，借助上面的概率方程，我们可以将这些数值变换到 $0 - 1$ 范围内。现在问题依然存在：“对于我们的训练集，最佳的参数估计是什么”。在 #ref(<sec-stats>) 中提到的最大似然框架下，最佳参数估计是使统计模型实际产生观测数据的似然最大化的参数。你可以把这种拟合想象成将一个概率分布拟合到观测数据集上。概率分布的参数应当使观测数据来自该分布的似然最大化。如果我们使用的是高斯分布，我们会不断调整均值和方差参数，直到观测数据更有可能来自那个特定的高斯分布。

在逻辑回归中，响应变量用二项分布或其特例伯努利分布来建模。每个响应变量 $y_i$ 的取值为 0 或 1，我们需要找出能够生成这样一个由 0 和 1 组成的分布的参数 $p_i$ 值。如果我们能为每个肿瘤样本 $i$ 找到最佳的 $p_i$ 值，就相当于在观测数据上最大化了模型的对数似然函数。我们这个二元响应变量情形下的最大对数似然函数如 式 (5.1) 所示。

#align(center)[#grid(columns: (1fr, auto), align: (center + horizon, right + horizon), column-gutter: 1em, $ ln \( L \) = sum_(i = 1)^N #scale(x: 240%, y: 240%)[\[] ln \( 1 - p_i \) + y_i ln (frac(p_i, 1 - p_i)) #scale(x: 240%, y: 240%)[\]] $, text(size: 9.5pt)[(5.1)])] <eq-logLik>

为了最大化这个方程，我们需要找到最优的 $p_i$ 值，它依赖于参数 $beta_0$ 和 $beta_1$，同时也依赖于预测变量 $x_i$ 的取值。我们可以对方程进行改写，用 logistic 方程替换 $p_i$。此外，许多优化函数求的是最小值而非最大值。因此，我们将使用负对数似然，它也被称为“对数损失”或“logistic 损失”函数。下面的函数就是“对数损失”函数。我们把 $p_i$ 替换为 logistic 方程，并对表达式进行了简化。

#align(center)[#grid(columns: (1fr, auto), align: (center + horizon, right + horizon), column-gutter: 1em, $ "L"_(l o g) = - ln \( L \) = - sum_(i = 1)^N #scale(x: 240%, y: 240%)[\[] - ln \( 1 + e^(\( beta_0 + beta_1 x_i \)) \) + y_i (beta_0 + beta_1 x_i) #scale(x: 240%, y: 240%)[\]] $, text(size: 9.5pt)[(5.2)])] <eq-llog>

现在，让我们看看这在实践中是如何运作的。首先，与上面的例子一样，我们将使用一个预测变量，即一个基因的表达，来将肿瘤样本分类为“CIMP”和“noCIMP”亚型。我们将使用 PDPN 基因的表达，它是我们随机森林模型中最重要的变量之一。我们将使用 `caret` 中的公式接口，在公式中提供响应变量和预测变量的名称。在本例中，我们将使用 `stats` 包中的一个 R 核心函数 `glm()`。} “glm”代表广义线性模型，它是 R 中进行各种类型回归的主要接口。

```r
# fit logistic regression model
# method and family defines the type of regression
# in this case these arguments mean that we are doing logistic
# regression
lrFit = train(subtype ~ PDPN,  
               data=training, trControl=trainControl("none"),
               method="glm", family="binomial")

# create data to plot the sigmoid curve
newdat <- data.frame(PDPN=seq(min(training$PDPN),
                               max(training$PDPN),len=100))

# predict probabilities for the simulated data
newdat$subtype = predict(lrFit, newdata=newdat, type="prob")[,1]

# plot the sigmoid curve and the training data
plot(ifelse(subtype=="CIMP",1,0) ~ PDPN, 
     data=training, col="red4",
     ylab="subtype as 0 or 1", xlab="PDPN expression")
lines(subtype ~ PDPN, newdat, col="green4", lwd=2)
```

#figure(image("../figures/logReg1-1.png", width: 60.0%),
  caption: [     基于单个预测变量进行亚型预测的 S 形曲线。   ]
)
<fig-logReg1>

#ref(<fig-logReg1>) 展示了由逻辑回归拟合得到的 S 形曲线。“noCIMP”亚型的 PDPN 基因表达高于“CIMP”亚型。换言之，PDPN 的值越高，肿瘤样本就越有可能被分类为“noCIMP”。我们还可以用测试集和训练集来评估模型的性能。让我们再次使用 `caret::predict()` 和 `caret::confusionMatrix()` 函数来做这件事。

```r
# training accuracy 
class.res=predict(lrFit,training[,-1])
confusionMatrix(training[,1],class.res)$overall[1]
```

```
##  Accuracy 
## 0.9461538
```

```r
# test accuracy 
class.res=predict(lrFit,testing[,-1])
confusionMatrix(testing[,1],class.res)$overall[1]
```

```
##  Accuracy 
## 0.9259259
```

测试准确率略低于训练准确率。总体而言，这不如 k-NN，但请记住，我们只使用了一个预测变量。我们有数千个基因可以作为预测变量。现在我们将尝试在分类问题中使用所有这些基因。拟合模型后，我们将检查训练准确率和测试准确率。我们再次使用 `caret::train()` 函数来拟合模型。

```r
lrFit2 = train(subtype ~ .,  
                data=training, 
                # no model tuning with sampling
                trControl=trainControl("none"),
                method="glm", family="binomial")

# training accuracy 
class.res=predict(lrFit2,training[,-1])
confusionMatrix(training[,1],class.res)$overall[1]
```

```
## Accuracy 
##        1
```

```r
# test accuracy 
class.res=predict(lrFit2,testing[,-1])
confusionMatrix(testing[,1],class.res)$overall[1]
```

```
##  Accuracy 
## 0.4259259
```

训练准确率为 $1$，因此训练误差为 $0$，训练集中没有任何样本被错误分类。然而，测试准确率/误差却近乎糟糕，只比随机猜测好一点点。如果我们随机分配类别标签，将得到 0.5 的准确率。尽管训练准确率达到 100%，测试集准确率却只有 0.55。这是因为模型对训练数据发生了过拟合。模型中的变量太多了。预测变量的数量是样本数量的 \~6.5 倍。预测变量的过剩使模型非常灵活（高方差），从而导致过拟合。

=== 通过正则化避免过拟合
<regularization-in-order-to-avoid-overfitting>
如果我们能限制模型的灵活性，这可能有助于提升模型在未见过的新数据集上的表现。一般来说，任何为了提升模型在未见数据集上的表现而对学习方法所做的修改都称为正则化（regularization）。我们需要通过正则化为模型引入偏差并降低方差。这可以通过在损失函数中加入一个惩罚项来实现，该惩罚项能有效地收缩系数的估计值。因此，在回归框架内，这类方法也被称为“收缩”（shrinkage）方法或“惩罚回归”（penalized regression）方法。

确保收缩的一种方法是在损失函数中加入惩罚项 $lambda sum beta_j^2$。这个惩罚项也被称为 L2 范数或 L2 惩罚。它的计算方式是向量各分量平方和的平方根。这一项有助于将回归中的系数向零收缩。新的损失函数如下所示，其中 $p$ 是模型中参数/系数的总数，$L_(l o g)$ 是 式 (5.2) 中的对数损失函数。

#align(center)[#grid(columns: (1fr, auto), align: (center + horizon, right + horizon), column-gutter: 1em, $ L_(l o g) + lambda sum_(j = 1)^p beta_j^2 $, text(size: 9.5pt)[(5.3)])] <eq-L2norm>

这种带惩罚的损失函数被称为“岭回归”（ridge regression）\(Hoerl and Kennard 1970)。当我们加入惩罚项后，优化过程要保持整体损失函数最小，唯一的途径就是给系数赋予更小的值。$lambda$ 参数控制着惩罚项受重视的程度。$lambda$ 值越高，回归中就会有越多的系数被推向零。然而，它们永远不会恰好等于零。如果我们希望模型能够筛选出重要的变量，这就不太理想了。对惩罚项做一个小改动，即用 $B_j$ 的绝对值代替平方值。这种惩罚被称为“L1 范数”或“L1 惩罚”。使用 L1 惩罚的回归方法被称为“Lasso 回归”\(Tibshirani 1996)。

$ L_(l o g) + lambda sum_(j = 1)^p \| beta_j \| $ However, the L1 penalty tends to pick one variable at random when predictor variables are correlated. In this case, it looks like one of the variables is not important although it might still have predictive power. The Ridge regression on the other hand shrinks coefficients of correlated variables towards each other, keeping all of them. It has been shown that both Lasso and Ridge regression have their drawbacks and advantages \(Friedman et al. 2010). More recently, a method called "elastic net" was proposed to include the best of both worlds \(Zou and Hastie 2005). This method uses both L1 and L2 penalties. The equation below shows the modified loss function by this penalty. As you can see the $lambda$ parameter still controls the weight that is given to the penalty. This time the additional parameter $alpha$ controls the weight given to L1 or L2 penalty and it is a value between 0 and 1. $ L_(l o g) + lambda sum_(j = 1)^p \( alpha beta_j^2 + \( 1 - alpha \) \| beta_j \| \) $

现在我们已经理解了正则化背后的概念，接下来看看它在实践中如何发挥作用。我们将在肿瘤亚型预测问题中使用弹性网络（elastic net）。我们将让交叉验证来选择最佳的 $lambda$，并将 $alpha$ 参数固定为 $0.5$。

```r
set.seed(17)
library(glmnet)

# this method controls everything about training
# we will just set up 10-fold cross validation
trctrl <- trainControl(method = "cv",number=10)

# we will now train elastic net model
# it will try
enetFit <- train(subtype~., data = training, 
                 method = "glmnet",
                 trControl=trctrl,
                 # alpha and lambda paramters to try
                 tuneGrid = data.frame(alpha=0.5,
                                       lambda=seq(0.1,0.7,0.05)))

# best alpha and lambda values by cross-validation accuracy
enetFit$bestTune
```

```
##   alpha lambda
## 1   0.5    0.1
```

```r
# test accuracy 
class.res=predict(enetFit,testing[,-1])
confusionMatrix(testing[,1],class.res)$overall[1]
```

```
##  Accuracy 
## 0.9814815
```

可以看到，正则化起了作用，调参步骤选出了 $lambda = 1$，并且我们用最佳模型在测试集上取得了令人满意的准确率。

=== 变量重要性
<variable-importance-2>
惩罚回归的变量重要性，尤其是 lasso 和弹性网络，基本上是“开箱即用”的。如前所述，这些方法会将无关变量的回归系数设为零。这提供了一种筛选重要变量的机制，但不一定提供对它们进行排序的方法。利用回归系数的大小是给预测变量排序的一种方式，但如果数据未经归一化，不同变量会得到不同的尺度。在我们的例子中，我们对数据做了归一化，因此可以确定各变量在进入训练之前具有相同的尺度。我们可以利用这一点，根据回归系数对变量进行排序。`caret::varImp()` 函数利用系数对弹性网络模型中的变量进行排序。下面我们将绘制最重要的 10 个变量，其重要性已相对于最重要变量的重要性做了归一化。

```r
plot(varImp(enetFit),top=10)
```

#block(breakable: false)[
#figure(image("../figures/varImpEnet-1.png", width: 60.0%),
  caption: [     弹性网络的变量重要性度量。该度量使用回归系数作为重要性。   ]
)
<fig-varImpEnet>
]

#callout[
#strong[想了解更多吗？]

- Trevor Hastie 关于正则化回归的讲座。要跟上这个讲座，你可能需要先了解回归的基础知识及其相关术语。不过，这个讲座并不涉及太多数学。https:\/\/youtu.be/BU2gjoLPfDc

]
== 其他监督算法
<other-supervised-algorithms>
接下来，为了内容的完整性，我们将简要介绍另外几种监督算法，但不会展开太多细节。这些算法与我们上面介绍的其他算法一样流行，对计算基因组学感兴趣的人会在该领域中看到它们被用于解决各种不同的问题。这些算法同样符合优化代价/损失函数的一般框架。然而，构建代价函数的方法以及代价函数本身在每种情况下都有所不同。

=== 梯度提升
<gradient-boosting>
梯度提升是一种与随机森林类似的、使用决策树集成的预测模型。不过，决策树是按顺序依次加入的，因此这类模型也被称为“多重可加回归树（MART）”\(Friedman and Meulman 2003)。此外，在文献中你还会看到类似的方法被称为“梯度提升机（GBM）”\(Friedman 2001)或“提升回归树（BRT）”\(Elith et al. 2008)。

一般而言，“提升”指的是一种迭代学习方法，其中每个新模型都试图专注于之前的简单模型集成预测不佳的数据点。梯度提升是对此的改进，每个新模型都试图专注于前一个模型的残差误差（即当前模型集成的预测误差）。具体来说，在梯度提升中，简单模型就是树。与随机森林一样，会生长许多树，但在这里树是按顺序依次生长的，且每棵树都专注于弥补之前树的不足。#ref(<fig-GBMcartoon>)展示了这一概念。目前使用最广泛的梯度提升算法之一是 `XGboost`，即“极端梯度提升”\(Chen and Guestrin 2016)。下面我们将在我们的问题上演示如何使用它。`XGboost`}以及其他梯度提升方法都有许多用于正则化和优化模型复杂度的参数。为你的问题找到最佳参数可能需要一些时间。不过，这种灵活性也带来了好处；基于 `XGboost` 的方法已经赢得了许多机器学习竞赛\(Chen and Guestrin 2016)。

#figure(image("../figures/ml-GBM-features.png", width: 70.0%),
  caption: [     梯度提升机示意图。各个决策树按顺序依次构建，以修正之前树的误差。   ]
)
<fig-GBMcartoon>

最重要的参数是树的数量（`nrounds`）、树的深度（`max_depth`）以及学习率或收缩率（`eta`）。一般而言，树越多，算法学得越好，因为每棵树都试图修正之前的树集成未能解决的分类错误。但树太多可能会导致过拟合。不过，学习率参数 eta 可以通过收缩每棵新树的贡献来对抗这一问题。如果树很多，可以将其设置为较低的值。你可以先设置大量的树，然后用学习率参数来调节模型；也可以把学习率设得较低，比如 $0.01$ 或 $0.1$，然后调节树的数量。类似地，树的深度也控制着过拟合。树越深，通常越容易过拟合，因此也需要调节；默认值为 6。你可以在默认值附近探索一个范围。除此之外，与随机森林一样，你可以对训练数据和/或预测变量进行子抽样。这些策略也有助于对抗过拟合。

现在我们将在癌症亚型分类问题上结合 caret 包使用 `XGboost`。我们将尝试不同的学习率参数。在本例中，我们在训练每棵树之前还对数据集进行了子抽样。"subsample" 参数控制这一行为，我们将其设为 0.5，这意味着在训练一棵树之前，我们会抽取 50% 的数据，并仅使用这部分数据来训练该树。

```r
library(xgboost)
set.seed(17)

# we will just set up 5-fold cross validation
trctrl <- trainControl(method = "cv",number=5)

# we will now train elastic net model
# it will try
gbFit <- train(subtype~., data = training, 
                 method = "xgbTree",
                 trControl=trctrl,
                 # paramters to try
                 tuneGrid = data.frame(nrounds=200,
                                       eta=c(0.05,0.1,0.3),
                                       max_depth=4,
                                       gamma=0,
                                       colsample_bytree=1,
                                       subsample=0.5,
                                       min_child_weight=1))
                                       

# best parameters by cross-validation accuracy
gbFit$bestTune
```

```
##   nrounds max_depth eta gamma colsample_bytree min_child_weight subsample
## 2     200         4 0.1     0                1                1       0.5
```

与随机森林类似，我们可以通过每次在树中选中某个变量时 gini 不纯度或其他性能相关指标的改进，来估计梯度提升中的变量重要性。同样，可以使用 `caret::varImp()` 函数来绘制重要性指标。

#callout[
#strong[想了解更多吗？]

- 关于梯度提升和 XGboost 的更多背景知识：(https:\/\/xgboost.readthedocs.io/en/latest/tutorials/model.html)。其中更详细地解释了代价/损失函数和正则化。
- Trevor Hastie 关于梯度提升和随机森林的讲座：(https:\/\/youtu.be/wPqtzj5VZus)

]
=== 支持向量机（SVM）
<support-vector-machines-svm>
支持向量机（SVM）在 20 世纪 90 年代因该算法的高效性和良好性能而广受欢迎 \(Boser et al. 1992)。该算法通过确定最优决策边界将数据点划分为不同的组（或类别），然后基于这一分离边界预测新观测的类别。视具体情况而定，不同组之间可能可以用一条线性直线分开，也可能需要非线性的边界线或平面来分开。如果你回顾 #ref(<fig-kNNboundary>) 中 k-NN 的决策边界，可以看到该决策边界并不是线性的。SVM 既可以处理线性决策边界，也可以处理非线性决策边界。

首先，SVM 可以将数据映射到更高维的空间，使决策边界在该空间中是线性的。这可以通过对预测变量空间施加某些数学函数（称为“核函数”）来实现。例如，可以对预测变量施加二次多项式，从而生成新的变量，在这个新空间中问题就是线性可分的。#ref(<fig-SVMcartoon>) 展示了这一概念：特征空间中的点被映射到二次空间，在那里可以进行线性分离。

#figure(image("../figures/kernelSVM.png", width: 80.0%),
  caption: [     支持向量机的概念。借助核函数，特征空间中的点被映射到更高维的空间，在那里可以进行线性分离。   ]
)
<fig-SVMcartoon>

其次，SVM 不仅试图找到一条决策边界，还试图找到两侧具有最大缓冲区的边界。拥有较大缓冲区（正式名称为“间隔”（margin））的边界，对于未参与模型训练的新数据点会有更好的表现（间隔在 #ref(<fig-SVMcartoon>) 中有标注）。此外，SVM 在计算决策边界时允许一定的误差。正如我们所见，并不总是能够找到一条能完美分离各类别的线性边界。SVM 会容忍一定程度的误差，例如位于决策边界错误一侧的数据点。

该算法的另一个重要特点是，SVM 仅依靠“地标”数据点（正式名称为“支持向量”）来确定决策边界。这些点最接近决策边界，也最难分类。只需跟踪这些点来构建决策边界，算法的计算复杂度就得以降低。然而，这取决于间隔或缓冲区的大小。如果间隔较大，那么地标点就会很多。间隔的大小还与偏差-方差权衡有关。如果允许的间隔较小，分类将试图找到一条在训练集中犯错更少的边界，因此可能过拟合。如果间隔较大，它将容忍训练集中更多的错误，从而可能具有更好的泛化能力。在实践中，这由我们下面将要展示的 SVM 示例中的 "C" 或 "Cost" 参数控制。我们要做的另一个重要选择是核函数。下面我们使用径向基核函数。该函数提供了一个额外的预测变量维度，使问题在该空间中线性可分。我们将使用的模型只有一个参数，即 "C"。建议将 $C$ 设为 $2^k$ 的形式，其中 $k$ 的取值范围在 -5 到 15 之间 \(Hsu et al. 2003)。另一个可以调节的参数与径向基函数有关，称为 "sigma"。较小的 sigma 意味着偏差更小、方差更大，而较大的 sigma 意味着方差更小、偏差更大。同样，建议使用指数序列来调节该参数 \(Hsu et al. 2003)。下面出于演示目的，我们将其设为 1。

```r
#svm code here
library(kernlab)
set.seed(17)

# we will just set up 5-fold cross validation
trctrl <- trainControl(method = "cv",number=5)

# we will now train elastic net model
# it will try
svmFit <- train(subtype~., data = training, 
                # this SVM used radial basis function
                 method = "svmRadial", 
                 trControl=trctrl,
                tuneGrid=data.frame(C=c(0.25,0.5,1),
                                    sigma=1))
```

#callout[
#strong[想了解更多吗？]

- Patrick Winston 在 MIT 讲授的 SVM 讲座：https:\/\/youtu.be/\_PwhiWxHK8o. 该讲座结合一定的数学背景讲解这一概念，理解起来并不难。如果你知道向量是什么，并且对导数和基本代数有一定了解，就应该能够跟上。
- SVM 在线演示：(https:\/\/cs.stanford.edu/people/karpathy/svmjs/demo/)。你可以调整径向基 SVM 的 sigma 和 C 参数，观察它们如何影响决策边界。

]
=== 神经网络及其深层版本
<neural-networks-and-deep-versions-of-it>
神经网络是另一种流行的机器学习方法，近来重新受到关注。该算法的早期版本在 20 世纪 80 年代和 90 年代广为流行。神经网络的优点与 SVM 类似：它们可以对非线性决策边界建模。神经网络的基本思想是组合预测变量，从而将响应变量建模为非线性函数。在神经网络中，输入变量会经过若干层，这些层将变量组合起来、对这些组合进行变换，并根据网络层数的多少对输出进行再组合。在 #ref(<fig-neuralNetDiagram>) 的概念示例中，输入节点接收预测变量，并以 $sum \( w_i x i + b \)$ 的形式对它们进行线性组合。简单来说，就是将变量与权重相乘再求和。这就是我们所说的“线性组合”。这些量随后被送入另一层，即所谓的隐藏层，在隐藏层中对求和结果施加激活函数。这些结果再被送入输出节点；假设我们在处理一个分类算法，输出节点会输出类别概率。还可以有更多的隐藏层，进一步组合其前面隐藏层的输出。该算法最终也有一个代价函数，类似于逻辑回归的代价函数，但现在它必须估计所有的权重参数：$w_i$。由于需要估计的参数数量众多，这是一个比逻辑回归更复杂的问题，但神经网络凭借其参数空间的灵活性，也能够拟合复杂的函数。

#figure(image("../figures/neuralNetDiagram.png", width: 80.0%),
  caption: [     简单神经网络的示意图：变量的组合经过隐藏层，并再次组合后产生输出。预测变量被输入网络，通过调整权重来优化代价函数。   ]
)
<fig-neuralNetDiagram>

从实际应用的角度来看，可以通过控制隐藏层的节点数量（size）以及对权重施加某种正则化来防止过拟合。这就是所谓的计算（decay）参数，用于控制过拟合。

我们将在癌症数据集上训练一个简单的神经网络。在这个简单示例中，网络架构在某种程度上是固定的。我们只能选择隐藏层的节点数（记为 "size"）和一个正则化参数（记为 "decay"）。增加隐藏层的节点数，或在其他实现中增加隐藏层的数量，有助于建模非线性关系，但可能导致过拟合。对抗过拟合的一种方法是限制隐藏层的节点数；另一种方法是对权重进行正则化。decay 参数正是起这个作用的，它通过 $d e c a y \( w e i g t h s^2 \)$ 对损失函数进行惩罚。在下面的示例中，出于简单性和运行时间的考虑，我们尝试在隐藏层中使用 1 个或 2 个节点。此外，我们设置 `decay=0`，这相当于不做任何正则化。

```r
#svm code here
library(nnet)
set.seed(17)

# we will just set up 5-fold cross validation
trctrl <- trainControl(method = "cv",number=5)

# we will now train neural net model
# it will try
nnetFit <- train(subtype~., data = training, 
                 method = "nnet",
                 trControl=trctrl,
                 tuneGrid=data.frame(size=1:2,decay=0
                                      ),
                 # this is maximum number of weights
                 # needed for the nnet method
                 MaxNWts=2000) 
```

我们上面使用的示例有点过时了。现代的“深度”神经网络在节点数量、层数和正则化选项方面提供了更大的灵活性。在许多领域，尤其是计算机视觉领域，深度神经网络是最先进的技术 \(LeCun et al. 2015)。这些现代的神经网络实现可以通过 `keras`} 包在 R 中使用，也可以通过 `caret`} 包以我们到目前为止所展示的类似接口进行训练。

#callout[
#strong[想了解更多吗？]

- R 中的深度神经网络：（https:\/\/keras.rstudio.com/）。其中有关于深度神经网络的示例和背景信息。
- 神经网络的在线演示：（https:\/\/cs.stanford.edu/\~karpathy/svmjs/demo/demonn.html）。你可以观察隐藏层数量和节点数量对决策边界的影响。

]
=== 集成学习
<ensemble-learning>
集成学习模型就是不同机器学习模型的组合。到目前为止，我们已经在随机森林和梯度提升中介绍了集成学习的概念。然而，这一概念可以推广到组合各种不同的模型。“随机森林”是同一类型模型（决策树）的集成。我们也可以拥有不同类型模型的集成。例如，我们可以组合随机森林、k-NN 和弹性网络模型，并根据这些不同模型的投票结果进行类别预测。下面我们将展示如何做到这一点。我们将在测试集上获取三个不同模型的预测结果，使用多数投票来决定类别标签，然后用 `caret::confusionMatrix()` 检查性能。

```r
# predict with k-NN model
knnPred=as.character(predict(knnFit,testing[,-1],type="class"))
# predict with elastic Net model
enetPred=as.character(predict(enetFit,testing[,-1]))
# predict with random forest model
rfPred=as.character(predict(rfFit,testing[,-1]))

# do voting for class labels
# code finds the most frequent class label per row
votingPred=apply(cbind(knnPred,enetPred,rfPred),1,
                 function(x) names(which.max(table(x))))

# check accuracy
confusionMatrix(data=testing[,1],
                reference=as.factor(votingPred))$overall[1]
```

```
##  Accuracy 
## 0.9814815
```

在测试集上，我们通过投票获得了完美的准确率。构建集成还有更复杂、更准确的方法。我们也可以使用类别概率的均值而非投票来得到最终的类别预测。我们甚至可以在基于回归的方案中组合模型，为每个模型的投票或预测类别概率分配权重。在这些情况下，集成的预测性能也可以通过交叉验证等抽样技术进行检验。你可以把这看作是对不同模型结果进行组合的另一层优化或建模。我们在本章中不会进一步深入探讨这一点，但诸如 #link("https://cran.r-project.org/web/packages/caretEnsemble/")[`caretEnsemble`]、#link("https://cran.r-project.org/web/packages/SuperLearner/index.html")[`SuperLearner`] 或 #link("https://mlr.mlr-org.com/")[`mlr`] 等包可以按上述各种方式组合模型。 } } }

== 预测连续变量：用机器学习进行回归
<predicting-continuous-variables-regression-with-machine-learning>
到目前为止，我们只考虑了能帮助我们预测类别标签的方法。然而，我们介绍的所有方法也可以用来预测连续变量。在这种情况下，这些方法会尝试优化预测误差，误差通常采用平方误差和（SSE）的形式：$S S E = sum \( Y - f \( X \) \)^2$，其中 $Y$ 是连续的响应变量，$f \( X \)$ 是机器学习模型的输出。

在本节中，我们将展示如何使用监督学习方法进行回归。我们之前在分类背景下介绍的所有方法也都可以进行回归。从技术上讲，这只是代价函数形式的一个简单改变，优化步骤仍然尝试优化代价函数的参数。在许多情况下，如果你的响应变量是数值型的，`caret` 包中的方法会自动进行回归。

=== 应用案例：从 DNA 甲基化预测年龄
<use-case-predicting-age-from-dna-methylation>
我们将使用另一个具有连续响应变量的数据集来演示随机森林回归。这次我们将尝试从个体的 DNA 甲基化水平预测其年龄。甲基化是一种 DNA 修饰，与基因调控和细胞状态密切相关。我们在 #ref(<sec-intro>) 和 #ref(<sec-bsseq>) 中已经深入介绍过 DNA 甲基化，不过现在我们只需要知道：人类基因组中大约有 2400 万个 CpG 二核苷酸。它们的甲基化状态可以通过定量实验测量，取值介于 0 和 1 之间。如果值为 0，表示该 CpG 在样本的所有细胞中均未甲基化；如果值为 1，则表示该 CpG 在样本的所有细胞中均已甲基化。已有研究表明，甲基化可以预测样本来源个体的年龄 \(Numata et al. 2012; Horvath 2013)。现在，我们将用一个包含数百名个体及其年龄和 \~27000 个 CpG 甲基化值的数据集来验证这一点。我们首先读入文件并构建训练集。

=== 数据的读取与处理
<reading-and-processing-the-data>
我们首先读入数据。运行 summary 并绘制直方图后可以看到，甲基化值介于 $0$ 和 $1$ 之间，共有 $108$ 个样本（见 #ref(<fig-readMethAge>) ）。通常，甲基化值呈双峰分布。在本例中，许多值集中在 $0$ 附近，第二常见的取值区间则在 $0.9$ 附近。

```r
# file path for CpG methylation and age
fileMethAge=system.file("extdata",
                      "CpGmeth2Age.rds",
                      package="compGenomRData")

# read methylation-age table
ameth=readRDS(fileMethAge)
dim(ameth)
```

```
## [1]   108 27579
```

```r
summary(ameth[,1:3])
```

```
##       Age            cg26211698        cg03790787     
##  Min.   :-0.4986   Min.   :0.01223   Min.   :0.05001  
##  1st Qu.:-0.4027   1st Qu.:0.01885   1st Qu.:0.07818  
##  Median :18.8466   Median :0.02269   Median :0.08964  
##  Mean   :25.9083   Mean   :0.02483   Mean   :0.09300  
##  3rd Qu.:49.6110   3rd Qu.:0.02888   3rd Qu.:0.10423  
##  Max.   :83.6411   Max.   :0.04883   Max.   :0.16271
```

```r
# plot histogram of methylation values
hist(unlist(ameth[,-1]),border="white",
      col="cornflowerblue",main="",xlab="methylation values")
```

#figure(image("../figures/readMethAge-1.png", width: 60.0%),
  caption: [     用于年龄预测的训练集中甲基化值的直方图。   ]
)
<fig-readMethAge>

共有 $med 27000$ 个预测变量。我们可以去除那些在样本间变异较低的变量。在本例中，甲基化值介于 $0$ 和 $1$ 之间。变异较低的 CpG 不太可能与年龄存在任何关联；它们可能只是实验的技术性变异。我们将去除标准差小于 0.1 的 CpG。

```r
ameth=ameth[,c(TRUE,matrixStats::colSds(as.matrix(ameth[,-1]))>0.1)]
dim(ameth)
```

```
## [1]  108 2290
```

=== 运行随机森林回归
<running-random-forest-regression>
现在我们可以使用随机森林回归，从甲基化值预测年龄。随后我们将绘制预测年龄与观测年龄的对比图，看看预测效果如何。所得图形显示在 #ref(<fig-predictAge>) 中。

```r
set.seed(18)

par(mfrow=c(1,2))

# we are not going to do any cross-validatin
# and rely on OOB error
trctrl <- trainControl(method = "none")

# we will now train random forest model
rfregFit <- train(Age~., 
               data = ameth, 
               method = "ranger",
               trControl=trctrl,
               # calculate importance
               importance="permutation", 
               tuneGrid = data.frame(mtry=50,
                                     min.node.size = 5,
                                     splitrule="variance")
               )
# plot Observed vs OOB predicted values from the model
plot(ameth$Age,rfregFit$finalModel$predictions,
     pch=19,xlab="observed Age",
     ylab="OOB predicted Age")
mtext(paste("R-squared",
            format(rfregFit$finalModel$r.squared,digits=2)))

# plot residuals
plot(ameth$Age,(rfregFit$finalModel$predictions-ameth$Age),
     pch=18,ylab="residuals (predicted-observed)",
     xlab="observed Age",col="blue3")
abline(h=0,col="red4",lty=2)
```

#figure(image("../figures/predictAge-1.png", width: 80.0%),
  caption: [     观测年龄与预测年龄（左图）。残差图显示对于年龄较大的人误差会增大（右图）。   ]
)
<fig-predictAge>

在本例中，我们使用的是 OOB 误差和 $R^2$ 值，后者反映了模型在 OOB 样本上的表现。该模型能够捕捉总体趋势，其 OOB 表现是可以接受的。但它并不完美：在预测年龄时平均误差接近 10 年，而且对年龄较大的人误差更为严重（#ref(<fig-predictAge>)）。这可能是因为用于建模的老年人样本较少，或者预测变量缺失或不充分。不过，我们在分类部分讨论的所有内容在这里同样适用。我们的数据点比分类问题时还要少，因此没有划分出测试集。但对于回归问题，同样应该进行这样的划分，尤其是当我们需要比较不同模型的性能，或者想更清楚地了解模型在真实场景中的表现时。与分类问题一样，我们可能还想知道哪些变量最重要；我们可以使用 `caret:varImp()` 函数来获取随机森林特有的变量重要性度量。

== 习题
<exercises>
=== 分类
<classification>
在这组习题中，我们将使用来自胶质母细胞瘤患者的基因表达数据和患者注释数据。你可以按照如下方式读入数据：

```r
library(compGenomRData)
# get file paths
fileLGGexp=system.file("extdata",
                      "LGGrnaseq.rds",
                      package="compGenomRData")
fileLGGann=system.file("extdata",
                      "patient2LGGsubtypes.rds",
                      package="compGenomRData")
# gene expression values
gexp=readRDS(fileLGGexp)

# patient annotation
patient=readRDS(fileLGGann)
```

+ 我们的第一个任务是不使用任何数据变换直接进行分类。在不做任何变换或缩放的情况下，对数据运行 k-NN 分类器。这对 k-NN 预测患者 CIMP 与 noCIMP 状态的分类准确率有何影响？\[难度：#strong[初级]\]

+ 自助法重抽样可用于衡量预测误差的变异性。请将自助法重抽样与 k-NN 结合使用来估计预测准确率。对于不同的 $k$ 值，其结果与交叉验证有多大差异？\[难度：#strong[中级]\]

+ 获取分类问题变量重要性的方法有多种。请对上面的分类问题运行随机森林。比较随机森林给出的变量重要性度量与从 DALEX 得到的结果。排名前 10 的变量中有多少是相同的？\[难度：#strong[高级]\]

+ 将来自随机森林和 DALEX 的重要性得分归一化，然后取这些得分的平均值，从而得到一个统一的重要性得分。\[难度：#strong[高级]\]

=== 回归
<regression>
在这组习题中，我们将使用之前尝试由甲基化值预测样本年龄的回归数据集。数据可以按如下方式载入：

```r
# file path for CpG methylation and age
fileMethAge=system.file("extdata",
                      "CpGmeth2Age.rds",
                      package="compGenomRData")

# read methylation-age table
ameth=readRDS(fileMethAge)
```

+ 运行随机森林回归并绘制重要性度量。\[难度：#strong[初级]\]

+ 将甲基化-年龄数据的 20% 划分为测试数据，在训练部分上运行弹性网络回归来调节参数，并在测试部分上进行检验。\[难度：#strong[中级]\]

+ 使用 #strong[caretEnsemble] 或 #strong[mlr] 包运行一个用于回归的集成模型，并将其结果与弹性网络模型和随机森林模型进行比较。测试准确率提高了吗？#strong[提示：]你需要安装这些额外的包，并学习如何在集成模型的情境中使用它们。\[难度：#strong[高级]\]
