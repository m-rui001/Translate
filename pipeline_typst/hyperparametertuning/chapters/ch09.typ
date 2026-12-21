#import "../style.typ": *

#chapter("第 9 章　案例研究 II：调优梯度提升（xgboost）", authors: ("Thomas Bartz-Beielstein", "Sowmya Chandrasekaran", "Frederik Rehbach"))

#abstract[本案例研究对本书讨论的超参数调优（Hyperparameter Tuning，HPT）方法给出亲手实践的描述。之所以选择极端梯度提升（Extreme Gradient Boosting，XGBoost）方法及其实现 `xgboost`，是因为它在许多机器学习（ML）任务中是最强大的方法之一，特别是在分析标准表格数据时。本案例研究遵循与第一和第三个研究相同的 HPT 流水线：提供并预处理数据集之后，建立实验设计；接着执行 HPT 实验。R 包 SPOT 被用作“数据望远镜”，从多个视角分析 HPT 运行结果：除分类与回归树（CART）之外，分析还把曲面图、敏感性图和平行图的结果与经典回归分析结合起来。我们使用严重性从错误统计视角讨论结果的实际相关性。成熟可靠的 R 包 `mlr` 被用作从 SPOT 与 SPOTMisc 包的方法到 ML 方法的统一接口。相应源代码以易懂的方式加以解释。]

== 9.1　引言

本章考虑 3.6 节详细介绍的 XGBoost 算法。我们将讨论如何寻找合适的参数值与边界，并针对以下九个 XGBoost 超参数开展实验：`nrounds`、`eta`、`lambda`、`alpha`、`subsample`、`colsample`、`gamma`、`maxdepthx` 与 `minchild`。

== 9.2　数据描述

第一步与第 8 章 `ranger` 例子中的步骤相同，因为将使用 Census-Income (KDD) 数据集（CID）。#footnote[CID 数据来自历史数据，其中关于人的措辞或类别并不代表或反映作者与编者的任何观点。]因此，使用表 8.3 中的参数调用函数 `getDataCensus`，以获取表 8.2 中的 CID 数据。完整数据集 $(X, Y)$ 包含 $n = 299,285$ 个观测、41 个关于人口统计与就业的特征。

== 9.3　getMlConfig：梯度提升模型的实验设置与配置

同样，提供 $n = 10^4$ 个样本的子集，定义 $(X, Y)$ 的子集。项目设置也与 8.1 节所述的设置类似。因此，只展示不同之处。完整脚本见 9.10 节。

调用 `getMlConfig` 时使用与第 8 章相同的参数，只有一个例外：`model` 设为 `"xgboost"`。函数 `getMlConfig` 定义 ML 任务、模型配置以及数据划分（生成训练与测试数据集，即 $(X, Y)^("train")$ 与 $(X, Y)^("test")$）。为实现该目标，执行 `getMlTask`、`getModelConf` 与 `getMlrResample`。结果得到含 13 个元素的列表 `cfg`，见表 9.1。

```r
model <- "xgboost"
cfg <- getMlConfig(
  target = target, model = model, data = dfCensus,
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, prop = 2 / 3
)
```

#tab("9.1", [函数 `getMlConfig` 的结果：`cfg` 列表。], {
  set text(size: 8pt)
  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0pt)
  let rows = (
    ([`learner`], [chr], [“classif.xgboost”]),
    ([`tunepars`], [chr [1:9]], [“nrounds”、“eta”、“lambda”、“alpha”……，见表 9.2]),
    ([`defaults`], [num [1, 1:9]], [0、−1.74、0、−10、1……]),
    ([`lower`], [num [1:9]], [0、−10、−10、−10、0.1……]),
    ([`upper`], [num [1:9]], [11、0、10、10、1、1、10、15、7]),
    ([`type`], [chr [1:9]], [“numeric”、“numeric”……]),
    ([`fixpars`], [list], [eval_metric：“logloss”及线程数]),
    ([`factorlevels`], [list()], [空]),
    ([`transformations`], [List of 9], [变换函数，见表 9.2]),
    ([`dummy`], [logi], [TRUE]),
    ([`relpars`], [list()], [空列表（没有参数彼此相对）]),
    ([`task`], [List of 6], [mlr 任务对象]),
    ([`resample`], [List of 5], [重采样信息]),
  )
  table(
    columns: (auto, auto, 2.6fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*类型*], [*值*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

=== 9.3.1　getMlrTask：问题设计与机器学习任务定义

问题设计描述目标与任务类型、观测数，以及因子、数值与基数变量的数量。已在 8.3.2.1 节描述。

=== 9.3.2　getModelConf：算法设计——模型的超参数

由 `getMlConf` 调用的函数 `getModelConf` 计算适当的 XGBoost 超参数设置。将使用 3.6 节表 3.6 中的文献示例作为指南。这些值按如下方式修改：

- `nrounds`：选择了与随机森林（RF）配置相似的上界值（25）。该值小于 Probst et al.（2019a）使用的值 5000。
- `colsample_bytree`：下界值选为 `1/getTaskNFeats(task)`。这是对 Probst et al.（2019a）所用设置的微小偏离。修改理由很简单：下界值 0 没有意义，因为通过 `colsample` 至少应选择一个特征。
- `gamma`：选择了下界值 −10。该值小于 Thomas et al.（2018）选用的值。相应地，选择了比 Thomas et al.（2018）更大的上界值（10）。

超参数变换见表 9.2 的 `trans` 列。这些变换与 Probst et al.（2019a）和 Thomas et al.（2018）所用变换类似，只有一个微小变化：对超参数 `nrounds` 应用 `trans_2pow_round`。

ML 配置列表 `cfg` 包含 XGBoost 模型超参数的信息，见表 9.2。

#tab("9.2", [XGBoost 超参数。`NFeats` 表示 `getTaskNFeats(task)` 的输出。], {
  set text(size: 7.6pt)
  set par(first-line-indent: 0pt, leading: 0.56em, spacing: 0pt)
  let rows = (
    ([`nrounds`], [integer], [–], [1], [Inf], [0], [5], [2pow_round]),
    ([`eta`], [numeric], [0.3], [0], [1], [−10], [0], [2pow]),
    ([`lambda`], [numeric], [1], [0], [Inf], [−10], [10], [2pow]),
    ([`alpha`], [numeric], [0], [0], [Inf], [−10], [10], [2pow]),
    ([`subsample`], [numeric], [1], [0], [1], [0.1], [1], [id]),
    ([`colsample_bytree`], [numeric], [1], [0], [1], [1/NFeats], [1], [id]),
    ([`gamma`], [numeric], [0], [0], [Inf], [−10], [10], [2pow]),
    ([`max_depth`], [integer], [6], [0], [Inf], [1], [15], [id]),
    ([`min_child_weight`], [numeric], [1], [0], [Inf], [0], [7], [2pow]),
  )
  table(
    columns: (1.3fr, auto, auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.32em,
    row-gutter: 1.2pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*名称*], [*类型*], [*默认值*], [*下界 (mlr)*], [*上界 (mlr)*], [*下界 (SPOT)*], [*上界 (SPOT)*], [*变换*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f, g, h)) => (a, b, c, d, e, f, g, h)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#note(title: "背景：XGBoost 超参数", [
  XGBoost 超参数的完整列表也可使用函数 `getModelConf` 显示。注意：超参数 `colsample_bytree` 是相对超参数，即它依赖特征数（`nFeatures`），见 3.6 节讨论。因此，在计算超参数边界之前必须先确定 `nFeatures` 的值。

  ```r
  nFeatures <- sum(task$task.desc$n.feat)
  modelCfg <- getModelConf(
    task.type = task.type, model = model, nFeatures = nFeatures
  )
  ```

  超参数列表存储为列表元素 `tunepars`，见表 9.2。

  此外，所有因子特征都被替换为其虚拟变量。推荐对 XGBoost 使用虚拟变量：内部使用 `model.matrix`，非因子特征保持不变并传给结果。可以设置种子以提高可复现性。最后，这些设置被编译为列表 `cfg`。
])

=== 9.3.3　getMlrResample：训练与测试数据

完整数据集的划分如 8.3.2.3 节所述。`rsample` 规定训练数据集包含 2/3 的数据，测试数据集包含其余 1/3 的数据。

== 9.4　目标函数（模型性能）

由于 XGBoost 方法比 RF 更复杂，建议增加计算预算，例如为调优选 $6 × 3600$ 秒即 6 小时的预算。增加的预算用在全球研究中（第 12 章）。对于本章进行的实验，预算没有增加。

在调用超参数调优器之前定义目标函数：该函数接收调优实验的配置，并返回一个由 `spot` 调优的目标函数。目标函数的详细描述见 8.4.4 节。

== 9.5　spot：超参数调优器的实验设置

R 包 SPOT 用于执行实际的调优（优化）。由于通用序列参数优化工具箱（SPOT）设置已在 4.5 节介绍，本节重点说明为 `xgboost` 超参数调优实验对通用设置所作的修改。

如图 8.5 所示，超参数调优流水线第三步启动 SPOT 超参数调优器。

```r
result <- spot(
  x = NULL, fun = objf, lower = cfg$lower, upper = cfg$upper,
  control = list(
    types = cfg$type, time = list(maxTime = timebudget / 60),
    noise = TRUE, OCBA = TRUE, OCBABudget = 3, seedFun = 123,
    designControl = list(
      replicates = Rinit, size = initSizeFactor * length(cfg$lower)
    ),
    replicates = 2, funEvals = Inf,
    modelControl = list(
      target = "ei", useLambda = TRUE, reinterpolate = FALSE
    ),
    optimizerControl = list(funEvals = 200 * length(cfg$lower)),
    multiStart = 2, parNames = cfg$tunepars,
    yImputation = list(
      handleNAsMethod = handleNAsMean,
      imputeCriteriaFuns = list(is.infinite, is.na, is.nan),
      penaltyImputation = 3
    )
  )
)
```

结果被写入文件，可通过以下方式访问：

```r
load("supplementary/ch09-CaseStudyII/xgboost00001.RData")
```

运行本案例研究的完整 R 代码见附录（9.10 节）。

== 9.6　可调性

=== 9.6.1　进展

函数 `prepareProgressPlot` 生成可用于可视化超参数调优进展的数据框。该数据框可以传给 `ggplot`。图 9.1 可视化了 `spot` 调优过程中 `ranger` 超参数调优过程的进展。

60 分钟后，共评估了 157 个 `xgboost` 模型。将 HPT 期间观测到的最差配置与最佳配置比较，获得了 66.3743% 的降幅。在包含 18 次评估的初始阶段之后，最小平均误分类误差（MMCE）为 0.1793641。图 8.6 中的虚线说明了这一结果。最终最佳值为 0.1724655，即 MMCE 降低了 3.8462%。这些值与进展图（图 8.6）所示结果结合，表明快速 HPT 运行能够改进 `xgboost` 方法的质量。它还表明，增加运行时间并不会显著改进 MMCE。

#fig("9.1", [XGB：超参数调优进展。验证损失对函数评估次数（即评估的 XGBoost 模型数）作图。红色虚线表示初始设计找到的最佳值，用于展示超参数调优进展。蓝色虚线表示整个运行中的最佳值。], [#figph("9.1")])

#attention([这些结果不能替代健全的统计比较；它们只是指标，不是最终结论。])

=== 9.6.2　evalParamCensus：在测试数据上比较默认与调优参数

作为比较基准，使用默认超参数值运行 XGBoost。用于复现该实验的相应 R 代码可在 code 文件夹中获得。报告三十次重复中的最佳（最小 MMCE）结果。相应数值见表 9.3。函数 `evalParamCensus` 用于执行该比较。通过指定 ML 模型（例如 `"xgboost"`）与 `runNr`，调用函数 `evalParamCensus`。

可以加载结果文件并可视化所得 MMCE 的小提琴图（图 9.2）。可以看出，调优后的解提供了更好的 MMCE。`ranger` 模型的默认结果与调优结果分别以 `rangerDefaultEvaluation.RData` 与 `xgboost00001Evaluation.RData` 获得。

分数存储为矩阵，属性用于标记各项度量。对每个超参数设置计算以下度量：accuracy、ce、f1、logLoss、mae、precision、recall 与 rmse。比较基于式 (2.2) 定义的 MMCE。默认配置与调优配置的超参数见表 9.3。从零开始获得默认 `xgboost` 超参数的完整流程见 9.10 节。

#tab("9.3", [XGBoost 方法默认与调优超参数比较。`colsample` 表示 `colsample_bytree`。表中显示变换后的值。注意：`alpha` 与 `gamma` 值相同，它们计算为 $2^(-10)$，即下界值，因为理论默认值 0 不可行。另见表 3.8。], {
  set text(size: 7.8pt)
  set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0pt)
  let rows = (
    ([Default], [1], [0.3], [1], [0.001], [1], [1], [0.001], [6], [1]),
    ([Tuned], [1873], [0.058], [155.3], [2.46], [0.992], [0.408], [0.004], [13], [1.83]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.35em,
    row-gutter: 1.3pt,
    align: (left + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*方法*], [*nrounds*], [*eta*], [*lambda*], [*alpha*], [*subsample*], [*colsample*], [*gamma*], [*max_depth*], [*min_child_weight*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f, g, h, i, j)) => (a, b, c, d, e, f, g, h, i, j)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("9.2", [XGBoost 方法在默认（D）与调优（T）超参数下的比较。分类误差（MMCE）绘制在横轴上。小提琴图中的竖线标出相应分布的分位数（0.25、0.5、0.75）。数值见表 9.3。], [#figph("9.2")])

== 9.7　分析梯度提升调优过程

分析与可视化基于变换后的值。

为分析 XGBoost 模型超参数之间的效应与交互作用，可以使用图 9.3 与图 9.4 所示的简单回归树。

#fig("9.3", [回归树。案例研究 II。XGBoost。], [#figph("9.3")])

#fig("9.4", [回归树。案例研究 II。XGBoost。超参数为变换后的值。], [#figph("9.4")])

#fig("9.5", [最佳配置以绿色显示。], [#figph("9.5")])

#fig("9.6", [敏感性图（最佳）。过大的 `alpha` 值会导致较差结果。], [#figph("9.6")])

同样的树使用变换后的值：回归树支持以下观察：超参数 `alpha`、`lambda`、`gamma` 与 `nrounds` 对 MMCE 影响最大。

```r
##      alpha    lambda     gamma   nrounds subsample     eta colsample_bytree
## 1 0.23112227 0.04431784 0.04039483 0.014028719 0.012203015 0.009397272 0.0028057437
```

`alpha` 是最相关的超参数。为执行敏感性分析，可以使用平行图与敏感性图（图 9.5 与图 9.6）。

#fig("9.7", [曲面图：x3 对 x1 作图。该曲面图表明 `alpha` 有很大影响。过大的 `alpha` 值会导致较差结果。], [#figph("9.7")])

`spot` 运行的结果可以传给函数 `plotSenstivity`，后者生成如图 8.10 所示的敏感性图。敏感性图已在 8.6 节介绍。等高线图见图 9.7。

最后，可以拟合一个简单线性回归模型到数据。基于 SPOT 结果列表中的数据，摘要如下所示。

```r
##
## Call:
## lm(formula = y ~ ., data = df)
##
## Residuals:
##       Min        1Q    Median        3Q       Max
## -0.073397 -0.015307 -0.008367  0.001629  0.223535
##
## Coefficients:
##                  Estimate Std. Error t value Pr(>|t|)
## (Intercept)      0.2561669  0.0184896  13.855  < 2e-16 ***
## nrounds         -0.0032016  0.0012827  -2.496  0.01366 *
## eta             -0.0003031  0.0016994  -0.178  0.85870
## lambda           0.0021936  0.0007939   2.763  0.00646 **
## alpha            0.0072423  0.0007848   9.228  2.77e-16 ***
## subsample       -0.1033194  0.0137081  -7.537  4.55e-12 ***
## colsample_bytree  0.0050479  0.0132658   0.381  0.70411
## gamma            0.0010887  0.0009034   1.205  0.23007
## max_depth        0.0023106  0.0010527   2.195  0.02974 *
## min_child_weight 0.0082803  0.0025515   3.245  0.00145 **
## ---
## Signif. codes: 0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
##
## Residual standard error: 0.04047 on 147 degrees of freedom
## Multiple R-squared: 0.5222, Adjusted R-squared: 0.493
## F-statistic: 17.85 on 9 and 147 DF, p-value: < 2.2e-16
```

尽管该线性模型需要详细考察（需要进行设定偏误分析），它也与先前的观察一致：超参数 `alpha`、`lambda`、`gamma`、`nrounds` 对损失函数有显著效应。

== 9.8　严重性：验证结果

现在，我们利用假设检验与严重性分析所取得性能改进的统计显著性。考虑预实验运行的结果，差异为 $overline(x) = 0.0199$。由于该值为正，我们暂且假定调优后的解更优。相应标准差为 $s_d = 0.0081$。基于式 (5.14)，取 $alpha = 0.05$、$beta = 0.2$、$delta = 0.01$，用 `getSampleSize()` 函数确定完整实验所需运行次数。

#tab("9.4", [案例研究 II：结果分析。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([$p$-value], [Decision], [Power], [Cohen's $d$], [Hedge's $g$], [Severity]),
    ([0], [$H_0$ 被拒绝], [0.9999999], [2.3978067], [2.3666664], [$delta <= 0.015$ 得到良好支持]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.5pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    ..rows.map(((a, b, c, d, e, f)) => (a, b, c, d, e, f)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("9.8", [调优 XGB。拒绝 $H_0$ 的严重性（红色）、功效（蓝色）与误差（灰色）。左：观测均值 $overline(x) = 0.0199$ 大于割点 $c_(1-alpha) = 0.0024$。右：声称真实差异与 0.01 一样大或更大，得到严重性良好支持；但任何大于 0.015 的差异都不被严重性支持。], [#figph("9.8")])

对相关差异 0.01，每个算法大约需要 8 次运行。因此，我们可以评估严重性并分析通过调优 `xgboost` 参数所取得的性能改进。

汇总结果统计量列于表 9.4。基于 $p$ 值的决策是拒绝原假设，即“调优后的参数设置提供显著性能改进（以 MMCE 计）”这一主张得到支持。效应量表明差异幅度较大。对所选 $delta = 0.01$，严重性值为 1，因此强烈支持拒绝 $H_0$ 的决策。严重性图如图 9.8 所示。严重性表明小于 0.015 的性能差异得到良好支持。

== 9.9　总结与讨论

分析表明，超参数 `alpha` 对算法性能影响最大。推荐的 `alpha` 值为 7.2791，远大于默认值。

本案例研究演示如何组合 R 包 `mlr` 与 SPOT 中的函数，执行结构良好的超参数调优与分析。通过 `maxTime` 指定时间预算，用户可以系统地改进超参数设置。在把 XGBoost 等 ML 算法应用于复杂分类或回归问题之前，推荐使用 HPT。可以避免错误的超参数设置，并获得对 ML 算法行为的洞见。

== 9.10　程序代码

```r
target <- "age"
task.type <- "classif"
nobs <- 1e4
nfactors <- "high"
nnumericals <- "high"
cardinality <- "high"
data.seed <- 1
cachedir <- "oml.cache"

dfCensus <- getDataCensus(
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, cachedir = cachedir, target = target
)

task <- getMlrTask(
  dataset = dfCensus, task.type = "classif", data.seed = 1
)

model <- "xgboost"
cfg <- getMlConfig(
  target = target, model = model, data = dfCensus,
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, prop = 2 / 3
)

transformX(cfg$defaults, cfg$transformations)
##           [,1] [,2] [,3] [,4]         [,5] [,6] [,7]         [,8] [,9]
## [1,]         1  0.3    1 0.0009765625    1    1 0.0009765625    6    1
```

#block(width: 100%, above: 1.2em, below: 0.6em, stroke: (top: 0.5pt + luma(170), bottom: 0.5pt + luma(170)), inset: (y: 6pt), {
  set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.35em)
  set text(size: 8.6pt, fill: luma(60))
  [开放获取 本章依据知识共享署名 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0/]）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供知识共享许可协议链接，并说明是否作了修改。]
  parbreak()
  [本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定条例许可或超出许可使用范围，则需直接向版权持有人取得许可。]
})
