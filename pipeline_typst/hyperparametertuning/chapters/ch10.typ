#import "../style.typ": *

#chapter("第 10 章　案例研究 III：调优深度神经网络", authors: ("Thomas Bartz-Beielstein", "Sowmya Chandrasekaran", "Frederik Rehbach"))

#abstract[本章提出一种基于代理模型的深度学习（Deep Learning，DL）超参数调优（Hyperparameter Tuning，HPT）方法，演示如何优化在 keras/tensorflow 中实现的深度神经网络（Deep Neural Network，DNN）架构级参数（超参数）。调优过程的实现完全可以通过 R（统计计算软件环境）访问。本章将示例说明软件包（`keras`、`tensorflow` 与 SPOT）如何以非常高效且有效的方式结合。我们调优一个标准 DNN 的超参数，并把本书讨论的六种机器学习（ML）方法的性能与 DNN 结果比较。本研究为若干方法的可调性提供了宝贵洞见，这对从业者非常重要。]

== 10.1　引言

本章描述的 DNN 超参数研究使用与第 8、9 章 ML 研究相同的数据和相同的 HPT 流程。10.2 节描述数据预处理；10.3 节解释实验设置与 DL 模型配置；10.4 节定义目标函数；10.5 节描述超参数调优器 `spot`。基于该设置，分析实验结果：在 10.6 节根据 HPT 进展讨论可调性之后，10.6.2 节比较默认超参数 $lambda_0$ 与调优超参数 $lambda^*$。10.7 节分析 DL 调优过程；10.8 节使用严重性验证结果；10.9 节总结本章。用于实验的 DL 超参数调优流水线汇总于表 10.1 并图示于图 10.1。本章前几节重点介绍该流水线最重要的步骤，执行实验的程序代码见 10.10 节。

`keras` 是 TensorFlow（TF）的高级应用程序编程接口（API），设计重点是支持快速实验。TF 是一个基于数据流图进行数值计算的开源软件库（Abadi et al. 2016）。数学运算表示为图中的节点，图的边表示多维数据数组（张量）（O’Malley et al. 2019）。在 R 统计计算与图形软件环境中，可通过 `tensorflow` 包访问完整 TF API。

附录包含关于如何设置所需 Python 软件环境以使用 `keras`、SPOT 与 SPOTMisc 执行 HPT 的信息。执行实验的源代码将包含在 R 包 SPOTMisc 中。更多信息发布在 #link("https://www.spotseven.de")，并会稍有延迟地发布在综合 R 档案网络（CRAN，#link("https://cran.r-project.org/package=SPOT")）上。这种延迟是由 CRAN 团队执行的密集代码检查造成的，它保证了高质量开源软件，是提供可靠软件（而非昙花一现）的重要特征。

#fig("10.1", [概览。本章介绍的 HPT 流水线包括以下步骤：完成数据获取（`getDataCensus`）后，数据被划分为训练、验证与测试集。这些数据集通过函数 `genericDataPrep` 处理。`keras` 通过函数 `getKerasConf` 配置。调用超参数调优器 `spot`，最后评估结果（`evalParamCensus`）。], [#figph("10.1")])

#tab("10.1", [深度学习超参数流水线。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([1], [获取数据], [`getDataCensus`], [`dfCensus`], [数据框]),
    ([2.1], [把数据划分为训练、验证与测试数据], [`getGenericTrainValTestData`], [`data`], [划分后的数据]),
    ([2.2], [指定 `genericDataPrep`], [`specList`], [`specList`], [包含以下数据的列表]),
    ([2.3.1], [`keras` 配置], [`getKerasConf`], [`kerasConf`], [`keras` 配置列表]),
    ([2.3.2], [模型配置], [`getModelConf`], [`cfg`], [模型配置]),
    ([3], [超参数调优], [`spot`], [`Result`], [结果列表]),
    ([4], [在测试数据上评估], [`evalParamCensus`], [`Score`], [指标]),
  )
  table(
    columns: (auto, 1.5fr, 1.55fr, auto, 1.1fr),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1.3pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*步骤*], [*描述*], [*函数*], [*结果*], [*细节*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e)) => (a, b, c, d, e)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

== 10.2　数据描述

与 ML 案例研究相同，本章的 DL 案例研究使用 Census-Income (KDD) 数据集（CID），它例如可通过加州大学欧文分校（UCI）机器学习仓库获得。#footnote[#link("https://archive.ics.uci.edu/ml/datasets/Census-Income+(KDD)")] #footnote[CID 数据来自历史数据，其中关于人的措辞或类别并不代表或反映作者与编者的任何观点。]

=== 10.2.1　getDataCensus：从 OpenML 获取数据

在训练 DNN 之前，把数据重塑为 DNN 可处理的形状，从而完成预处理。函数 `getDataCensus` 用于获取开放机器学习（OpenML）数据（从缓存或服务器）。使用与先前 ML 研究相同的选项，即表 8.3 中的参数设置。

```r
target <- "age"
task.type <- "classif"
nobs <- 1e4
nfactors <- "high"
nnumericals <- "high"
cardinality <- "high"
data.seed <- 1
cachedir <- "oml.cache"
prop <- 2 / 3
dfCensus <- getDataCensus(
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, cachedir = cachedir, target = target
)
```

=== 10.2.2　getGenericTrainValTestData：划分训练、验证与测试数据

数据框 `dfCensus`（$(X, Y) ⊂ (X, Y)$）有 10000 个观测、23 个变量。根据 `prop`，数据被划分为训练、验证与测试数据集，分别为 $(X, Y)^("train")$、$(X, Y)^("val")$ 与 $(X, Y)^("test")$。若 `prop = 2/3`，则训练数据集有 4444 个观测，验证数据集有 2222 个观测，测试数据集为其余 3334 个观测。

```r
data <- getGenericTrainValTestData(dfGeneric = dfCensus, prop = prop)
```

=== 10.2.3　genericDataPrep：规格

数据预处理的第三步生成 `specList`。

```r
batch_size <- 32
specList <- genericDataPrep(data = data, batch_size = batch_size)
```

函数 `genericDataPrep` 按 10.2.3.1–10.2.3.5 节所述工作。

==== 10.2.3.1　迭代器：从数据框到数据集

辅助函数 `df_to_dataset`#footnote[#link("https://tensorflow.rstudio.com/tutorials/advanced/structured/classify/")] 把数据框 `dfCensus` 转换为数据集。该过程使处理非常大的逗号分隔值（CSV）文件成为可能（大到无法装入内存）。训练数据集的元素被随机打乱。最后，该数据集连续元素合并为批次。

应用函数 `df_to_dataset` 会生成张量列表。每个张量代表一列。与 R 数据框最显著的区别是 TF 数据集是一个迭代器。

```r
train_ds_generic <-
  df_to_dataset(data$trainGeneric, batch_size = batch_size)
val_ds_generic <-
  df_to_dataset(data$valGeneric, shuffle = FALSE, batch_size = batch_size)
```

#note(title: "背景：迭代器", [
  每次调用迭代器，它都会从数据集中产生不同的一批行。可以如下调用迭代器函数 `iter_next` 以显示批次：

  ```r
  train_ds %>%
    reticulate::as_iterator() %>%
    reticulate::iter_next()
  ```
])

数据集 `train_ds_generic` 返回列名（来自数据框）的列表，这些列名映射到数据框中各行的列值。

==== 10.2.3.2　feature_spec 对象：指定目标

TF 具有执行常见输入转换的内置方法。#footnote[#link("https://tensorflow.rstudio.com/tutorials/beginners/load/load_csv/")]强大的 `feature_column` 系统可通过用户友好的高层接口 `feature_spec` 访问。处理结构化数据（如 CSV 数据）时，可以初始化和指定列变换与表示。在模型 A 内部实现数据预处理的一个实际好处是：导出 A 时，预处理已包含在内；这种情况下，新数据可以直接传给 A。

#attention(title: "Keras 预处理层", [
  `keras` 与 `tensorflow` 处于持续开发中。SPOTMisc 当前实现使用特征列对结构化数据分类。相应 TF 模块是为 TF 版本 1 估计器设计的，它不在兼容性保证范围内。#footnote[#link("https://www.tensorflow.org/tutorials/structured_data/feature_columns?authuser=0")]新开发的 `keras` 模块使用“预处理层”构建 keras 原生输入处理流水线。未来版本的 SPOTMisc 将基于预处理层。不过，由于两种预处理层的底层思想相似（TF 提供了迁移指南#footnote[#link("https://www.tensorflow.org/guide/migrate/migrating_feature_columns")]），下面将介绍最重要的预处理步骤。
])

首先定义 `spec` 对象 `specGeneric`。响应变量（这里是 `target`）可以使用公式指定，见 Chambers and Hastie（1992）与 R 函数 `formula`。

```r
specGeneric <- feature_spec(dataset = train_ds_generic, target ~ .)
```

==== 10.2.3.3　向 feature_spec 对象添加步骤

CID 数据集包含多种数据类型。这些混合数据类型被转换为固定长度向量供 DL 模型处理。根据特征类型、数据类型或水平，各列会被区别对待。创建 `feature_spec` 对象后，可以使用表 10.2 中的步骤函数添加进一步步骤。视数据类型而定，步骤函数规定数据变换。表 10.3 显示这些类型。

R 包 `tfdatasets` 提供选择特定变量类型与范围的选择器，例如 `all_numeric` 选择所有数值变量，`all_nominal` 选择所有字符变量，或 `has_type("float32")` 根据 TF 变量类型选择变量。根据表 10.3 所示的特征与数据类型，应用表 10.2 中的数据变换。我们将分别考虑连续与类别数据的特征规格。

#tab("10.2", [步骤：视数据类型而定数据变换。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`step_numeric_column`], [数值变量]),
    ([`step_categorical_with_vocabulary_list`], [具有固定词表的类别变量]),
    ([`step_categorical_column_with_hash_bucket`], [使用哈希技巧的类别变量]),
    ([`step_categorical_column_with_identity`], [存储为整数的类别变量]),
    ([`step_categorical_column_with_vocabulary_file`], [词表存储在文件中]),
  )
  table(
    columns: (auto, 2.4fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*步骤函数*], [*描述*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b)) => (a, b)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#tab("10.3", [数据集中使用的 CID 特征与数据类型描述（$(X, Y) ⊂ (X, Y)$）。], {
  set text(size: 7.8pt)
  set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0pt)
  let rows = (
    ([`capital_gains`], [Num], [Double]),
    ([`capital_losses`], [Num], [Double]),
    ([`dividends_from_stocks`], [Num], [Double]),
    ([`wage_per_hour`], [Num], [Double]),
    ([`weeks_worked_in_year`], [Num], [Integer]),
    ([`class_of_worker`], [Factor], [9]),
    ([`industry_code`], [Factor], [51]),
    ([`occupation_code`], [Factor], [47]),
    ([`Education`], [Factor], [17]),
    ([`marital_status`], [Factor], [7]),
    ([`major_industry_code`], [Factor], [24]),
    ([`major_occupation_code`], [Factor], [15]),
    ([`Race`], [Factor], [5]),
    ([`hispanic_origin`], [Factor], [10]),
    ([`Sex`], [Factor], [2]),
    ([`tax_filer_status`], [Factor], [6]),
    ([`detailed_household_and_family_stat`], [Factor], [29]),
    ([`detailed_household_summary_in_household`], [Factor], [8]),
    ([`country_of_birth_self`], [Factor], [42]),
    ([`Citizenship`], [Factor], [5]),
    ([`income_class`], [Factor], [2]),
    ([`Target`], [Factor], [2]),
  )
  table(
    columns: (2fr, auto, auto),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.2pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*列*], [*特征类型*], [*数据类型/水平*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

==== 10.2.3.4　特征规格：连续数据

对于连续数据（即数值变量），将使用函数 `step_numeric_column`，所有数值变量都会被标准化（缩放）。R 包 `tfdatasets` 提供缩放函数 `scaler_min_max`，它使用数值变量的最小值和最大值；以及函数 `scaler_standard`，它使用均值和标准差。

==== 10.2.3.5　特征规格：类别数据

DNN 模型 A 无法直接处理类别（名义）数据——必须对它们进行变换，使其能够表示为数字。把类别变量表示为一组独热编码列在实践中广泛使用（Chollet and Allaire 2018）。为类别变量指定数值表示种类基本上有两个选项：指示列（indicator columns）或嵌入列（embedding columns）。

#note(title: "背景：嵌入", [
  假设不是一个只有少数水平的因子（例如红、绿、蓝三个类别特征），而是有数百个甚至更多水平。随着水平数变得非常大，使用独热编码训练 DNN 就变得不可行。在这种情况下应使用嵌入：数据不表示为非常大的独热向量，而存储为低维实数向量。注意，嵌入的维度是一个必须调优的参数（Abadi et al. 2015）。

  SPOTMisc 中的实现使用两个步骤：首先，根据水平数（即以下代码中参数 `minLevelSizeEmbedding` 的值），确定应使用嵌入的列集合。然后，应用函数 `step_indicator_column` 或函数 `step_embedding_column`。

  ```r
  minLevelSizeEmbedding <- 100
  embeddingDim <- floor(log(minLevelSizeEmbedding))
  df <- data$trainGeneric
  df <- df[-which(names(df) == "target")]
  embeddingVars <-
    names(df %>%
      mutate_if(is.character, factor) %>%
      select_if(~ is.factor(.) & nlevels(.) > minLevelSizeEmbedding))
  noEmbeddingVars <-
    names(df %>%
      mutate_if(is.character, factor) %>%
      select_if(~ is.factor(.) & nlevels(.) <= minLevelSizeEmbedding))
  specGeneric <- specGeneric %>%
    step_numeric_column(all_numeric(),
      normalizer_fn = scaler_standard()
    ) %>%
    step_categorical_column_with_vocabulary_list(all_nominal()) %>%
    step_indicator_column(matches(noEmbeddingVars)) %>%
    step_embedding_column(matches(embeddingVars), dimension = embeddingDim)
  ```
])

添加步骤后，需要拟合 `specGeneric` 对象：

```r
specGeneric_prep <- fit(specGeneric)
```

最后，可获得以下数据结构：

+ `train_ds_generic`（分批，基于 4444 个样本）；
+ `val_ds_generic`（分批，基于 2222 个样本）；
+ `specGeneric_prep`；
+ `testGeneric`（其余 3334 个样本）。

这些数据由函数 `genericDataPrep` 作为列表 `specList` 返回。

```r
specList <- genericDataPrep(data = data, batch_size = batch_size)
```

可以列出用 TF 特征列机制准备的稠密特征。共有 22 个稠密特征会被传给 DNN。

```r
names(specList$specGeneric_prep$dense_features())
##  [1] "wage_per_hour"                       "capital_gains"
##  [3] "capital_losses"                      "divdends_from_stocks"
##  [5] "num_persons_worked_for_employer"     "weeks_worked_in_year"
##  [7] "indicator_class_of_worker"           "indicator_industry_code"
##  [9] "indicator_major_industry_code"       "indicator_occupation_code"
## [11] "indicator_major_occupation_code"     "indicator_education"
## [13] "indicator_marital_status"            "indicator_race"
## [15] "indicator_hispanic_origin"           "indicator_sex"
## [17] "indicator_tax_filer_status"          "indicator_detailed_household_and_family_stat"
## [19] "indicator_detailed_household_summary_in_household"
## [21] "indicator_country_of_birth_self"     "indicator_citizenship"
## [23] "indicator_income_class"
```

== 10.3　实验设置与深度学习模型配置

=== 10.3.1　getKerasConf：keras 与 TensorFlow 配置

在 SPOTMisc 内设置 `keras` 配置是一个简单步骤：调用函数 `getKerasConf`。函数 `getKerasConf` 把额外参数传给 `keras` 函数，例如：

- `activation`：最后一个神经网络（NN）层的激活函数。默认：“sigmoid”。
- `active`：活动变量向量，例如 `c(1, 10)` 指定 `spot` 只考虑第一个与第十个变量。该机制允许把全部可调参数集合 $lambda$ 缩小为更小的集合，例如当用户想研究一个或少数超参数的可调性（或效应）时。
- `callbacks`：训练期间要调用的回调列表。默认：`list()`。
- `clearSession`：在 `keras` 建模结束时是否调用 `k_clear_session`。默认：FALSE。
- `encoding`：数据准备期间使用的编码。默认：“oneHot”。
- `loss`：`keras` 包中用于 `compile` 的损失函数 $L$。例如式 (2.3) 定义的二元交叉熵（Binary Cross Entropy，BCE）损失。默认：“loss_binary_crossentropy”。
- `metrics`：用于 `compile` 的度量函数。默认：“binary_accuracy”。
- `model`：通过 `getModelConf` 指定的模型 A。默认：“dl”。SPOTMisc 后续版本将提供额外的 DNN 模型类型，例如卷积神经网络（CNN）。
- `nClasses`：分类（多类）中的类别数。指定最后一层（softmax 之前）的单元数。默认：1（二分类）。
- `resDummy`：若为 TRUE，生成用于测试的虚拟（模拟）结果；若为 FALSE，运行 `keras` 与 `tensorflow` 评估。默认：FALSE。
- `returnValue`：返回值，可为 “trainingLoss”、 “negTrainingAccuracy”、 “validationLoss”、 “negValidationAccuracy”、 “testLoss” 或 “negTestAccuracy”。
- `returnObject`：返回对象，可为 “evaluation”、“model” 或 “pred”。默认：“evaluation”。
- `shuffle`：逻辑值（是否在每个 epoch 前打乱训练数据 $(X, Y)^("train")$）或字符串（用于 “batch”）。用于函数 `df_to_dataset`。“batch” 是处理层次数据格式（HDF）版本 5 数据限制的特殊选项，它按批次大小分块打乱。默认：FALSE。
- `testData`：测试数据 $(X, Y)^("test")$，在优化结束时使用函数 `evaluate` 评估损失 $L$ 及模型指标 $psi^("test")$。
- `tfDevice`：TensorFlow 设备，CPU/GPU 分配。通过 `tf$device(kerasConf$tfDevice)` 传给 TensorFlow。默认：“/cpu:0”（仅使用 CPU）。
- `trainData`：训练数据 $(X, Y)^("train")$，每个 epoch 结束时评估损失与模型指标。
- `validationData`：验证数据 $(X, Y)^("val")$，每个 epoch 结束时评估损失 $psi^("val")$ 与模型指标。
- `validation_split`：0 到 1 之间的浮点数。A 内部用作验证数据 $(X, Y)^("valtrain")$ 的训练数据 $(X, Y)^("train")$ 比例。A 将分出这部分训练数据，不在其上训练，并在每个 epoch 结束时在 $(X, Y)^("valtrain")$ 上评估损失与模型指标。$(X, Y)^("valtrain")$ 从所提供训练数据 $(X, Y)^("train")$ 的最后样本中选出（打乱之前）。默认：0.2。
- `verbose`：详细模式（0 = 静默，1 = 进度条，2 = 每个 epoch 一行）。默认：0。

默认设置适用于本章分析的二分类任务。只把参数 `kerasConf$clearSession` 设为 TRUE，并把 `kerasConf$verbose` 设为 0。

```r
kerasConf <- getKerasConf()
kerasConf$clearSession <- TRUE
kerasConf$verbose <- 0
```

=== 10.3.2　getModelConf：深度学习超参数

```r
cfg <- getModelConf(model = "dl")
```

如果使用函数 `getKerasConf` 的默认值，超参数向量 $lambda$ 包含以下元素：dropout 率（各层的 dropout 率将被分别调优）、单元数（单层的单个输出数量）、学习率（控制在每次更新模型权重时，针对估计误差调整 DNN 模型的程度）、训练 epoch 数（一个训练 epoch 是对完整数据集的一次前向和反向传播）、内层循环的优化器 $O_("inner")$ 及其参数（即 $beta_1$、$beta_2$ 以及 $epsilon$），以及层数。这些超参数及其范围列于表 10.4。

#tab("10.4", [DNN（实现全连接网络）的超参数 $lambda$。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`x1`], [`dropout`：第一层 dropout 率], [Numeric], [0], [0], [0.4]),
    ([`x2`], [`dropoutfact`：dropout 乘子], [Numeric], [0], [0], [0.5]),
    ([`x3`], [`units`：第一层每层单元数], [Integer], [32], [1], [32]),
    ([`x4`], [`unitsfact`：单元乘子], [Numeric], [0.2], [0.25], [1]),
    ([`x5`], [`learning_rate`：优化器学习率], [Numeric], [$10^(-3)$], [$10^(-6)$], [$10^(-2)$]),
    ([`x6`], [`epochs`：内层循环 $O_("inner")$ 的训练 epoch 数], [Integer], [16], [8], [128]),
    ([`x7`], [`beta_1`], [Numeric], [0.9], [0.9], [0.99]),
    ([`x8`], [`beta_2`], [Numeric], [0.999], [0.999], [0.9999]),
    ([`x9`], [`layers`], [Integer], [1], [1], [4]),
    ([`x10`], [`epsilon`], [Numeric], [$10^(-7)$], [$10^(-9)$], [$10^(-8)$]),
    ([`x11`], [`optimizer`], [Factor], [5], [1], [7]),
  )
  table(
    columns: (auto, 2fr, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1.3pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*变量*], [*超参数*], [*类型*], [*默认值*], [*下界*], [*上界*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f)) => (a, b, c, d, e, f)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#tab("10.5", [可通过超参数 x11 选择的优化器。默认优化器 $O_("inner")$ 为 adam。SPOTMisc 中的函数 `selectKerasOptimizer` 实现该选择。相应 R 函数带有 `optimizer_` 前缀，例如 adamax 可通过 `optimizer_adamax` 调用。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([1], [sgd], [支持动量、学习率衰减与 Nesterov 动量的 SGD 优化器], [Ruder (2017)]),
    ([2], [rmsprop], [RMSProp 优化器], [Ruder (2017)]),
    ([3], [adagrad], [Adagrad 优化器], [Duchi et al. (2011)]),
    ([4], [adadelta], [Adadelta 优化器], [Zeiler (2012)]),
    ([5], [adam], [Adam 优化器], [Kingma and Ba (2014)]),
    ([6], [adamax], [Adamax 优化器], [Kingma and Ba (2014)]),
    ([7], [nadam], [Nesterov Adam 优化器], [Sutskever et al. (2013)]),
  )
  table(
    columns: (auto, auto, 2.4fr, auto),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.3pt,
    align: (left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*水平*], [*名称*], [*描述*], [*文献*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d)) => (a, b, c, d)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

为兼容其他优化器的学习率范围，adadelta 的学习率在内部映射为 $1 - "learning"_"rate"$。即学习率 0 映射为 1（adadelta 的默认学习率）。adagrad 与 sgd 的学习率在内部映射为 $10 times "learning"_"rate"$。即学习率 0.001 映射为 0.01（adagrad 与 sgd 的默认值）。adamax 与 nadam 的学习率 `learning_rate` 在内部映射为 $2 times "learning"_"rate"$。即学习率 0.001 映射为 0.002（adamax 与 nadam 的默认值）。

编码优化器的超参数 x11 实现为因子。代表可用优化器的因子水平列于表 10.5。

关于 DNN 超参数 $lambda$、其设置建议及更多信息的讨论见 3.8 节。R 函数 `getModelConf` 提供超参数名称、范围与类型的信息。

=== 10.3.3　神经网络

#note(title: "背景：SPOTMisc 中的网络实现", [
  SPOTMisc 函数 `getModelConf` 选择一个预先指定但未预训练的 DL 网络 A。该网络通过 `funKerasGeneric`（即 `spot` 的接口）调用。`funKerasGeneric` 使用的网络实现如下：

  为在 `keras` 中构建 DNN，使用处理特征列规格的函数 `layer_dense_features`（图 10.2）。它接收数据集 `specGeneric_prep` 作为输入，并返回所有稠密特征的数组：

  ```r
  layer <-
    layer_dense_features(
      feature_columns = dense_features(specList$specGeneric_prep)
    )
  ```

  可以调用迭代器查看（缩放后的）输出：

  ```r
  specList$train_ds_generic %>%
    reticulate::as_iterator() %>%
    reticulate::iter_next() %>%
    layer()
  ```

  在确定损失函数 $L$（决定 DNN 预测好坏，基于 $(X, Y)^("val")$）、优化器（即 $O_("inner")$，A 的更新机制，利用反向传播调整权重）与度量之后，可以编译 NN 模型。度量 `metrics` 监控训练与测试期间的进展，通过 `keras` 的 `compile` 函数指定。
])

#attention(title: "超参数值", [
  为提高代码可读性，下面代码片段中显示被评估的（“强制”的）超参数 $lambda$ 值，而不是从调优器 `spot` 传给函数 `funKerasGeneric` 的参数。
])

```r
units1 <- 2
model <- keras_model_sequential() %>%
  layer_dense_features(dense_features(specList$specGeneric_prep)) %>%
  layer_dense(units = units1, activation = "relu") %>%
  layer_dense(units = 1, activation = "sigmoid")
model %>% compile(
  loss = loss_binary_crossentropy,
  optimizer = "adam",
  metrics = "binary_accuracy"
)
```

DNN 训练可以如下开始（使用 `keras` 的 `fit` 函数）。在 CPU 上使用设置 `tf$device("/cpu:0")`，在验证数据集上训练模型：

```r
with(tf$device("/cpu:0"), {
  historyD <-
    model %>% fit(
      dataset_use_spec(specList$train_ds_generic,
        spec = specList$specGeneric_prep
      ),
      epochs = 25,
      validation_data =
        dataset_use_spec(
          specList$val_ds_generic, specList$specGeneric_prep
        ),
      verbose = 0
    )
})
```

DNN 模型的预测如下代码片段所示。张量值是最终 DNN 层在应用 sigmoid 函数之后的输出，取值位于区间 $[0, 1]$，表示概率：小于 0.5 的值解释为预测 “age < 40”，否则为 “age ≥ 40”。

```r
specList$test_ds_generic %>%
  reticulate::as_iterator() %>%
  reticulate::iter_next() %>%
  model()
## tf.Tensor(
## [[0.31883082]
##  [0.47055224]
##  [0.99928933]
##  ...
##  [0.6045456 ]
##  [0.9993542 ]
##  [0.9992539 ]], shape=(32, 1), dtype=float32)
```

#fig("10.2", [基于本节代码的简单 DNN。], [#figph("10.2")])

#fig("10.3", [DNN 训练。内层优化循环的历史。], [#figph("10.3")])

图 10.3 显示了训练期间展示的量：（i）网络在训练与验证数据上的损失 $psi^("train")$ 与 $psi^("val")$；（ii）网络在训练与验证数据上的准确率 $f_"acc"^("train")$ 与 $f_"acc"^("val")$。该图说明可以很快在训练数据 $(X, Y)^("train")$ 上达到超过 80% 的准确率。

图 10.3 可以指示（即使这只是一次短暂的拟合过程）建模是否受到过拟合影响。若发生这种情况，实现 dropout 层或使用其他防止过拟合的方法可能有用。

HPT 的效应与 A 的可调性将在以下各节描述。最后，使用 `keras` 的 `evaluate` 函数，可以在 $X^("test")$ 上检查 DNN 模型性能。

```r
model %>%
  evaluate(specList$test_ds_generic %>%
    dataset_use_spec(specList$specGeneric_prep), verbose = 0)
##      loss binary_accuracy
## 0.3550636       0.8068387
```

$psi^("train")$、$psi^("val")$ 与 $psi^("test")$ 之间的关系，以及 $f_"acc"^("train")$、$f_"acc"^("val")$ 与 $f_"acc"^("test")$ 之间的关系，可以用序列参数优化工具箱（SPOT）分析，因为它计算并报告这些值。

== 10.4　funKerasGeneric：目标函数

超参数调优器（如 `spot`）在调优运行期间执行模型选择：训练数据 $X^("train")$ 用于拟合（训练）模型（例如 DNN 的权重）。每个训练好的模型 $A_(lambda_i)^(X^("train"))$ 将在验证数据 $X^("val")$ 上评估，即按式 (2.9) 计算损失。基于 $(lambda_i, psi_i^("val"))$，在外层优化循环的每次迭代中拟合一个代理模型 $S^((t))$，例如使用 `spot` 的 `buildKriging` 函数的贝叶斯优化（BO）（Kriging）模型。

对每个超参数配置 $lambda_i$，目标函数 `funKerasGeneric` 报告相关 DNN 模型 $A_(lambda_i)$ 的以下信息：

+ 训练损失 $psi^("train")$；
+ 训练准确率 $f_"acc"^("train")$；
+ 验证（测试）损失 $psi^("val")$；
+ 验证（测试）准确率 $f_"acc"^("val")$。

== 10.5　spot：超参数调优器的实验设置

4.5 节介绍的 R 包 SPOT 将用于 DL 超参数调优（Bartz-Beielstein et al. 2021）。预算设为十二小时，即 DL 调优运行时间长于 ML 调优运行时间。把 `spot` 运行的预算设为此值，是因为超参数搜索空间的复杂性以及 DNN 相对较长的运行时间。

SPOT 提供若干调整 HPT 参数的选项，例如基于代理模型的优化（SMBO）模型 $S$ 与优化器 $O$ 的类型，以及初始设计的大小 $n_("init")$。这些参数可通过 `spotControl` 函数传给 `spot`。例如，可以不用默认代理 $S$（即 BO，通过 `buildKriging` 实现），而选择随机森林（RF，通过 `buildRanger` 实现）。

#fig("10.4", [概览。DL HPT 数据工作流。], [#figph("10.4")])

通用 DL HPT 数据工作流如下：首先把训练数据 $(X, Y)^("train")$ 送入 DNN。DNN 随后学习关联图像与标签。根据 `keras` 参数 `validation_split`，训练数据被划分为（更小的）训练数据集 $X^("train")$ 与验证数据集 $(X, Y)^("valtrain")$。训练好的 DNN 根据 $(X, Y)^("val")$ 数据为验证生成预测。DL HPT 数据工作流如图 10.4 所示。

与 8.1 节为 ML 描述的过程类似，DL 的超参数调优可以如下启动：

```r
startCensusRun(model = "dl")
```

函数 `startCensusRun` 执行以下步骤：

+ 提供 CID 数据集 $(X, Y)^("CID")$，见 8.2.1 节。
+ 生成大小为 `nobs` 的随机样本 $(X, Y) ⊂ (X, Y)^("CID")$。
+ 定义实验设计，包括性能度量。
+ 配置超参数调优器 $T$。
+ 配置 DL 模型 A。
+ 执行实验。

此外，可以决定是否使用默认超参数设置 $lambda_0$ 作为起始点。使用表 10.6 与表 10.7 中的参数规定后，即可执行 HPT 运行：可以启动 `spot`。

#tab("10.6", [用于深度学习超参数调优的 SPOT 参数。控制列表内部还包含更多列表，见表 10.7。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`x`], [`x0`], [起始点，超参数向量 $lambda$，见表 10.4 与表 10.5]),
    ([`fun`], [`funKerasGeneric`], [目标函数 $O_("outer")$]),
    ([`lower`], [`cfg$lower`], [$x$ 即 $lambda$ 的下界]),
    ([`upper`], [`cfg$upper`], [$x$ 即 $lambda$ 的上界]),
    ([`control`], [List], [—]),
    ([`kerasConf`], [`kerasConf`], [目标函数 `funKerasGeneric` 使用的参数]),
    ([`specList`], [`specList`], [目标函数 `funKerasGeneric` 使用的参数]),
  )
  table(
    columns: (auto, auto, 2.4fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*值*], [*描述*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#tab("10.7", [用于深度学习超参数调优的 SPOT 列表参数。], {
  set text(size: 7.8pt)
  set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0pt)
  let rows = (
    ([`Control`], [`Types`], [`cfg$type`]),
    ([], [`Verbosity`], [`Verbosity`]),
    ([], [`Time`], [`List` (`maxTime = timebudget / 60`)]),
    ([], [`Plots`], [`Plots`]),
    ([], [`Progress`], [TRUE]),
    ([], [`Model`], [`spotModel`]),
    ([], [`Optimizer`], [`spotOptim`]),
    ([], [`Noise`], [`Noise`]),
    ([], [`OCBA`], [`OCBA`]),
    ([], [`OCBABudget`], [`OCBABudget`]),
    ([], [`seedFun`], [NA]),
    ([], [`seedSPOT`], [`tuner.seed`]),
    ([], [`designControl`], [Replicates `Rinit`; Size `initSizeFactor * length(cfg$lower)`]),
    ([], [`modelControl`], [Target `krigingTarget`; useLambda `krigingUseLambda`; Reinterpolate `krigingReinterpolate`]),
    ([], [`optimizerControl`], [funEvals `multFun * length(cfg$lower)`]),
    ([], [`yImputation`], [handleNAsMethod `handleNAsMethod`; imputeCriteriaFuns `imputeCriteriaFuns`; penaltyImputation 3]),
  )
  table(
    columns: (auto, auto, 2.4fr),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1.2pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*列表*], [*参数*], [*值*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

== 10.6　可调性

关于定义 2.26 定义的可调性，本章面对一种特殊情况，因为 DNN 没有普遍接受的“默认”超参数配置 $lambda_0$。这个问题在 ML 中不那么明显，因为相应方法有很长的历史，即大多数浅层方法都有出版物可给出如何选择适当 $lambda$ 值的提示。这些信息收集并总结在第 3 章。本章分析的 DNN 的“默认”超参数设置基于我们自己的经验，并结合文献建议。Chollet and Allaire（2018）可视为该领域的参考。#footnote[在撰写本文时，Chollet and Allaire（2018）的更新版本正在准备中。更多信息见作者网页：#link("https://www.manning.com/books/deep-learning-with-r")。]

可以加载 `spot` 运行的结果列表。它包含表 4.6 所示的 14 个值，例如表 10.4 引入的被调优超参数名称：

```r
result$control$parNames
##  [1] "dropout"      "dropoutfact"  "units"        "unitsfact"
##  [5] "learning_rate" "epochs"       "beta_1"       "beta_2"
##  [9] "layers"       "epsilon"      "optimizer"
```

HPT 内层优化循环如图 10.5 所示。DNN 使用表 10.8 中的调优超参数 $lambda^*$。模型训练支持调优器 `spot` 找到的结果：训练 epoch 数应为 32。读者可以把图 10.3 与图 10.5 中默认超参数与调优超参数的内层优化循环进行比较。

调优后的 DNN 模型具有以下结构：

```r
## $model
## Model: "sequential_1"
## ________________________________________________________________________________
## Layer (type)                   Output Shape         Param #
## ================================================================================
## dense_features_2 (DenseFeatures) multiple            0
## dense_2 (Dense)                 multiple            8864
## dense_3 (Dense)                 multiple              33
## ================================================================================
## Total params: 8,897
## Trainable params: 8,897
## Non-trainable params: 0
## ________________________________________________________________________________
##
## $history
## Final epoch (plot to see history):
## loss: 0.2983
## binary_accuracy: 0.8508
## val_loss: 0.3343
## val_binary_accuracy: 0.8132
```

#fig("10.5", [使用调优超参数设置 $lambda^*$ 训练 DL（内层优化循环）。], [#figph("10.5")])

#tab("10.8", [DNN 配置。“lr” 表示 “learning_rate”。损失 $y$ 的总体均值为 0.3691，标准差为 0.1152；而 OCBA 找到的最佳 HPT 配置 $lambda^*$ 的均值为 0.3346，标准差为 0.0343。], {
  set text(size: 7.6pt)
  set par(first-line-indent: 0pt, leading: 0.56em, spacing: 0pt)
  let rows = (
    ([0], [0], [5], [0.5], [0.001], [4], [0.9], [0.999], [1], [0], [5], [0.346]),
    ([0.038], [0.793], [5], [0.742], [0.002], [5], [0.913], [0.994], [1], [0], [4], [0.335]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.3em,
    row-gutter: 1.2pt,
    align: (left + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*dropout*], [*dropoutfact*], [*units*], [*unitsfact*], [*lr*], [*epochs*], [*beta_1*], [*beta_2*], [*layers*], [*epsilon*], [*optimizer*], [*Loss*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f, g, h, i, j, k, l)) => (a, b, c, d, e, f, g, h, i, j, k, l)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

=== 10.6.1　进展

加载实验结果后，可以可视化分析超参数调优进展。首先，使用结果列表信息可视化通往解的路径：图 10.6 中，损失函数值 $psi^("val")$ 对迭代次数 $t$ 作图。每个点表示在时间步（`spot` 迭代）$t$ 对一个 DNN 模型 $A_(lambda^((t)))$ 的一次评估。

包含默认超参数设置 $lambda_0$ 的初始设计得到损失值 $psi_("init")^("val") = 0.3371$。调优期间找到的最佳值为 $y_("val")^((*)) = 0.3285$。这些值必须谨慎看待，因为它们只代表对 $A_lambda$ 的一次评估。基于 OCBA（它通过函数 `funKerasGeneric` 考虑模型评估中的噪声），最佳函数值为 $y_("val")^((O C B A *)) = 0.3346$。12 小时后，共评估了 914 个 `dl` 模型。将 HPT 期间观测到的最差配置与最佳配置比较，BCE 损失降低了 81.773%。在包含 44 次评估的初始阶段之后，最小 BCE 为 0.3370858。图 8.6 中的虚线说明了这一结果。最终最佳值为 0.3285304，即 BCE 降低了 2.5381%。这些值与进展图（图 8.6）所示结果结合，表明相对较短的 HPT 运行能够改进 DNN 模型的质量。它还表明，增加运行时间并不会显著改进 BCE。完整的 DL 与 ML 算法性能比较（分别使用默认 $lambda_0$ 与调优 $lambda^*$ 超参数）见 10.9 节。

#fig("10.6", [进展图。与用于 ML 方法的进展图不同，该图显示 BCE 损失而非 MMCE 对迭代次数（调优器的函数评估次数）作图。], [#figph("10.6")])

#fig("10.7", [双对数图。], [#figph("10.7")])

#attention([这些结果不能替代健全的统计比较；它们只是指标，不是最终结论。])

相应代码见附录。相关超参数值见表 10.8。

如从图 10.6 与图 10.7 所见，损失存在较大方差。后者可视化了与前图相同的数据，但使用双对数坐标轴。

=== 10.6.2　evalParamCensus：在测试数据上比较默认与调优参数

函数 `evalParamCensus` 在 CID 数据集上评估 ML 与 DL 超参数配置。它编译一个数据框，包含若干超参数配置的性能分数，也可以处理默认设置的结果。该数据框可用于比较默认与调优超参数 $lambda_0$ 与 $lambda^*$。比较的小提琴图如图 10.8 所示，基于对 $lambda_0$ 与 $lambda^*$ 的 30 次评估，并且与 DNN 进展图中的值不同，它显示平均误分类误差（MMCE）。选择 MMCE 是为了能够把 DL 结果与本书所示 ML 结果比较。第 8、9 与 12 章进行了相同的评估。本书六种 ML 方法与 DL 方法的全局比较将在 10.9 节给出。

#fig("10.8", [DL 算法在默认（D）与调优（T）超参数下的比较。两种配置的平均误分类误差（MMCE）。竖线标出相应分布的分位数（0.25、0.5、0.75）。数值见表 10.8。], [#figph("10.8")])

== 10.7　分析深度学习调优过程

本节用于分析的值是有偏的，因为它们没有使用实验设计（空间填充或析因设计），而是使用来自 `spot` 调优过程的数据，即受到代理 $S$ 上搜索策略（期望改进（Expected Improvement，EI））的偏倚。

与 ML 方法分析相同，可以使用图 10.9 所示的简单回归树分析超参数 $lambda$ 之间的效应与交互作用。

回归树支持以下观察：`units` 与 `epochs` 对验证损失影响最大。随机森林分析得到的参数重要性见表 10.9。

为执行敏感性分析，可以使用平行图与敏感性图。平行图（图 10.10）表明，超参数 `units` 应设为 32（变换后的值范围为 1 到 32），`epochs`（即 x6）应设为 32（变换后的值范围为 8 到 128），`layers`（即 x9）应设为 1（变换后的值范围为 1 到 4），优化器（即 x11）应设为 4（变换后的值范围为 1 到 7）。

观察图 10.11，可以得出以下结论：与平行图（图 10.10）的结果类似，敏感性图显示 `epochs`（即 x6）与优化器（即 x11）影响最大：前者在较大值时导致较差结果，后者在相对较小的值时产生较差结果。这表明训练 epoch 数不应太大（可能是为防止过拟合，见图 10.5），并且推荐 adadelta 或 adam 优化器（图 10.12）。

#fig("10.9", [回归树。深度学习模型。显示变换后的超参数值。], [#figph("10.9")])

#tab("10.9", [DL 模型超参数的变量重要性。], {
  set text(size: 7.6pt)
  set par(first-line-indent: 0pt, leading: 0.56em, spacing: 0pt)
  let rows = (
    ([$lambda_i$], [`units`], [`epochs`], [`beta_2`], [`layers`], [`lr`], [`beta_1`], [`eps`], [`opt.`], [`dropoutfact`], [`dropout`], [`unitsfact`]),
    ([变量重要性], [6.04], [1.69], [1.36], [0.63], [0.47], [0.46], [0.42], [0.33], [0.22], [0.19], [0.10]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.32em,
    row-gutter: 1.3pt,
    align: (left + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top),
    table.hline(stroke: 0.8pt + luma(40)),
    ..rows.map(((a, b, c, d, e, f, g, h, i, j, k, l)) => (a, b, c, d, e, f, g, h, i, j, k, l)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("10.10", [最佳配置以绿色显示。], [#figph("10.10")])

#fig("10.11", [敏感性图（最佳）。], [#figph("10.11")])

#fig("10.12", [曲面图：`epochs` x6 对优化器 x11 作图。该图表明更长训练（更大的 `epochs` 值）会降低性能，并且优化器 adadelta 表现良好。注意：平台由离散与因子变量造成。], [#figph("10.12")])

最后，可以拟合一个简单线性回归模型到数据。基于 SPOT 结果列表中的数据，可以如下进行：

```r
##
## Call:
## lm(formula = y ~ ., data = df)
##
## Residuals:
##       Min        1Q    Median        3Q       Max
## -0.19062 -0.04055 -0.00477 -0.00044  1.16255
##
## Coefficients:
##                  Estimate Std. Error  t value Pr(>|t|)
## (Intercept)     2.291e+00  1.494e+00    1.533  0.125532
## dropout         9.491e-02  3.804e-02    2.495  0.012776 *
## dropoutfact     3.807e-02  3.167e-02    1.202  0.229606
## units           9.670e-03  3.544e-03    2.729  0.006484 **
## unitsfact      -5.514e-02  2.225e-02   -2.478  0.013396 *
## learning_rate   8.281e+00  1.509e+00    5.488  5.29e-08 ***
## epochs          4.832e-02  4.628e-03   10.442  < 2e-16 ***
## beta_1          3.456e-01  1.705e-01    2.028  0.042888 *
## beta_2         -2.589e+00  1.486e+00   -1.743  0.081739 .
## layers          2.360e-02  4.573e-03    5.161  3.03e-07 ***
## epsilon        -1.522e+06  7.284e+05   -2.089  0.036961 *
## optimizer2      4.672e-02  1.783e-02    2.620  0.008933 **
## optimizer3      2.791e-02  1.575e-02    1.772  0.076659 .
## optimizer4     -9.552e-03  1.343e-02   -0.711  0.477196
## optimizer5      1.282e-01  2.094e-02    6.121  1.39e-09 ***
## optimizer6      6.941e-02  1.572e-02    4.415  1.13e-05 ***
## optimizer7      1.172e-01  3.020e-02    3.880  0.000112 ***
## ---
## Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
##
## Residual standard error: 0.09997 on 897 degrees of freedom
## Multiple R-squared: 0.2595, Adjusted R-squared: 0.2463
## F-statistic: 19.65 on 16 and 897 DF,  p-value: < 2.2e-16
```

尽管该线性模型需要详细考察（建议进行设定偏误分析，例如见 Spanos 1999），它可以与本节其他探索性数据分析（EDA）工具与可视化结合使用，以发现意外和/或有趣的效应。它不应单独用于最终决策。尽管调整后的 $R^2$ 相对较低，回归输出显示——与先前观察一致——增加 epoch 数会降低模型性能。

== 10.8　严重性：验证结果

考虑实验运行的结果，差异为 $overline(x) = 0.0054$。由于该值为正，我们暂且假定调优后的解更优。相应标准差为 $s_d = 0.0056$。基于式 (5.14)，取 $alpha = 0.05$、$beta = 0.2$、$delta = 0.006$。

接下来，我们用 `getSampleSize` 函数确定完整实验所需运行次数。对相关差异 0.006，每个算法大约需要 11 次完整运行。因此，可以直接评估严重性并分析通过调优 DL 模型参数所取得的性能改进。

#tab("10.10", [案例研究 III：结果分析。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([$p$-value], [Decision], [Power], [Cohen's $d$], [Hedge's $g$], [Severity]),
    ([0], [$H_0$ 被拒绝], [0.9999849], [0.695314], [0.686284], [$delta <= 0.0045$ 得到良好支持]),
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

#fig("10.13", [调优 DL。拒绝 $H_0$ 的严重性（红色）、功效（蓝色）与误差（灰色）。左：观测均值 $overline(x) = 0.0054$ 大于割点 $c_(1-alpha) = 0.0017$。右：声称真实差异与 0.006 一样大或更大，不被严重性支持；但任何小于 0.0045 的差异得到严重性支持。], [#figph("10.13")])

结果摘要列于表 10.10。基于 $p$ 值的决策是拒绝原假设，即“调优后的参数设置提供显著性能改进（以 MMCE 计）”这一主张得到支持。效应量表明差异幅度中等。对所选 $delta = 0.006$，严重性值为 0.29，因此不支持拒绝 $H_0$ 的决策。严重性图如图 10.13 所示。严重性表明只有小于 0.0045 的性能差异得到良好支持。

== 10.9　总结与讨论

本章提出并示例说明了一种基于 SMBO 的 HPT 方法。它使用统计编程环境 R 中 `keras`、SPOT 与 SPOTMisc 包的函数，因此提供了完全可从 R 访问的 HPT 环境。虽然 HPT 可以用 R 函数执行，但必须安装底层 Python 环境。该安装过程在附录中说明。

本书前三个案例研究以七种方法（六种 ML 方法与一种 DL 方法）的全局比较作结。这些研究的主要目标是分析在笔记本或台式计算机上（不使用高性能计算（HPC）硬件）执行的相对较短的 HPT 运行能否改进性能。或者换个说法：

> 在进行更长研究之前，先做一次短 HPT 运行是否值得？

为示例说明性能增益（可调性），将给出七种方法的最终比较。首先确定重复次数：

使用样本量确定的近似公式。读者可参阅 5.6.5 节与 Senn（2021）了解细节。选择 30 次实验的样本量，即总共执行 210 次运行。

来自 R 函数 `spot` HPT 运行的结果列表存储关于配置与实验结果的相关信息。

可以使用小提琴图（图 10.14）。这些观察基于从默认与调优参数设置收集的数据。虽然绝对最佳值由极端梯度提升（XGBoost）找到，但支持向量机（SVM）也应考虑，因为其性能相似而方差低得多。本研究简要解释了如何把 HPT 用作优化 DNN 超参数的数据望远镜。这个简要研究的结果只是触及 HPT 工具集的表面。特别是对 DL，SPOT 允许给出改进建议，并提供使用不同损失与度量、在不同数据集上（例如 $psi^("train")$、$psi^("val")$ 与 $psi^("test")$）进行比较的工具。

在讨论超参数调优结果时，HPT 并不仅仅寻找最终最佳解。超参数从业者当然对最佳解感兴趣。但即使从这种贪心视角看，考虑通往解的路径也非常重要，因为分析这条路径能够促进学习，并且从长远看可能比贪心策略高效得多。

#exmp("通往解的路径", [
  考虑一个分类任务，它必须在具有相似数据的不同语境中执行多次。与其盲目地（自动地）为每个分类任务单独运行超参数优化（HPO）过程（即使自动执行，也可能需要大量时间和资源），不如执行少数几次 HPT 过程。从 HPT 获得的洞见可能有助于避免设定不当的参数范围、过短的运行时间以及其他陷阱。
])

除了有效且高效地确定最优超参数之外，SPOT 还提供了理解算法性能的手段（我们将使用数据望远镜，类似生物学中的显微镜与天文学中的望远镜）。考虑 4.1 节所述研究目标，本研究提出的 HPT 方法提供了许多工具与解决方案。

为结束本章，除 4.1 节的研究目标（R-1）至（R-8）之外，还提出对 DNN 中 HPT 特别重要的目标：

- 选择适当的性能度量是相关的。Kedziora et al.（2020）声称，“ML 性能评估的研究分支可以说仍然杂乱无章，……典型的 ML 基准关注同时最小化损失函数与处理时间，而这未必囊括人类需求的全部。”此外，需要健全的测试问题规定，即训练、验证与测试集应明确规定。重要的是，初始化（类似优化中起始点的规定）程序应当透明。由于 DL 方法需要大量计算资源，应考虑使用代理基准（类似优化中使用计算流体力学（CFD）模拟）。大多数 ML 与 DL 方法都有噪声，因此应考虑重复。第 5 章介绍的检验功效、严重性及相关工具可为选择适当值（即多少次运行可行或必要）提供提示。基于严重性等工具确定有意义的差异（就损失函数或准确率的规定而言）对实际应用极其重要。记住：科学相关性不等于统计显著性。此外，应避免地板与天花板效应，即比较不应基于太难（或太容易）的问题。强烈建议与基线（例如默认设置或随机搜索（RS））比较。
- 模型 A 必须明确规定，即应解释初始化、预训练（优化中的起始点）。超参数（范围、类型）应明确规定。若有任何额外（不可调）参数，也应解释。可复现性如何保证（由谁保证）？最后但同样重要的是：应提供开源代码与开放数据。

三个案例研究（第 8–10 章）的最终结论可表述如下：

> HPT 提供了比较、分析并为未知真实世界问题选择适当 ML 或 DL 方法的工具。它只需要适量的计算资源（笔记本或台式计算机）和有限时间。从业者可以在工作日结束时启动 HPT 运行，第二天早上就会发现结果已经准备就绪。

#fig("10.14", [ML 算法在默认（D）与调优（T）超参数下的比较。分类误差（MMCE）。注意：由于本研究所用深度学习模型没有“默认”超参数设置，我们基于自身经验与文献建议选择了一个设置，见 10.6 节讨论。], [#figph("10.14")])

== 10.10　程序代码

```r
runNr <- "000"
batch_size <- 16
prop <- 2 / 3
dfGeneric <- getDataCensus(target = target, nobs = 1000)
# dfGeneric <- MASS::Boston
# names(dfGeneric)[names(dfGeneric) == "medv"] <- "target"
data <- getGenericTrainValTestData(dfGeneric = dfGeneric, prop = prop)
specList <- genericDataPrep(data = data, batch_size = batch_size)
## model configuration:
model <- "dl"
cfg <- getModelConf(list(model = model))
x <- matrix(cfg$default, nrow = 1)
# kerasConf <- getKerasConf()
kerasConf <- getKerasConf()
kerasConf$nClasses <- 1
kerasConf$activation <- NULL
kerasConf$verbose <- 0
kerasConf$loss <- "mse"
kerasConf$metrics <- "mae"
## Only some variables are tuned
# kerasConf$active <- c("layers", "units", "epochs")
### First example: simple function call:
message("objectiveFunctionEvaluation(): x before transformX().")
print(x)
if (length(cfg$transformations) > 0) {
  x <- transformX(xNat = x, fn = cfg$transformations)
}
message("objectiveFunctionEvaluation(): x after transformX().")
print(x)
funKerasGeneric(x, kerasConf = kerasConf, specList = specList)
### Second example: evaluation of several (three) hyperparameter settings:
xxx <- rbind(x, x, x)
funKerasGeneric(xxx, kerasConf = kerasConf, specList)
### Third example: spot call
kerasConf$verbose <- 0
result <-
  spot(
    x = NULL, fun = funKerasGeneric, lower = cfg$lower, upper = cfg$upper,
    control = list(
      funEvals = 25,
      # time = list(maxTime = 5),
      noise = TRUE, types = cfg$type, plots = TRUE, progress = TRUE,
      seedFun = 1, seedSPOT = 1, replicates = 2, OCBA = TRUE,
      OCBABudget = 2, parNames = cfg$tunepars,
      designControl = list(
        replicates = 2, size = 1 * length(cfg$lower)
      ),
      yImputation = list(
        handleNAsMethod = handleNAsMean,
        imputeCriteriaFuns = list(is.infinite, is.na, is.nan),
        penaltyImputation = 3
      ),
      modelControl = list(
        target = "ei", useLambda = TRUE, reinterpolate = FALSE
      ),
      transformFun = cfg$transformations
    ),
    kerasConf = kerasConf, specList = specList
  )
x <- result$xbest
message("objectiveFunctionEvaluation(): x before transformX().")
print(x)
if (length(cfg$transformations) > 0) {
  x <- transformX(xNat = x, fn = cfg$transformations)
}
message("objectiveFunctionEvaluation(): x after transformX().")
print(x)
df <- data.frame(x)
names(df) <- cfg$tunepars
print(df)
save(result, file = paste0(model, runNr, ".RData"))
dfRun <- prepareProgressPlot(model, runNr, directory = ".")
ggplotProgress(dfRun)
library("rpart")
library("rpart.plot")
library("SPOT")
x <- result$x
# cfg <- getModelConf(model="dl")
transformFun <- cfg$transformations
message("predDlCensus(): x before transformX().")
print(x)
if (length(cfg$transformations) > 0) {
  x <- transformX(xNat = x, fn = cfg$transformations)
}
message("predDlCensus(): x after transformX().")
print(xt)
fitTree <- buildTreeModel(
  x = xt, y = result$y,
  control = list(xnames = result$control$parNames)
)
rpart.plot(fitTree$fit)
kerasConf$returnObject <- "pred"
x <- result$xbest
if (length(cfg$transformations) > 0) {
  x <- transformX(xNat = x, fn = cfg$transformations)
}
x
evalKerasGeneric(
  x = x, kerasConf = kerasConf, specList = specList
)
```

```r
library("SPOT")
library("SPOTMisc")
runNr <- "OCBA"
batch_size <- 32
prop <- 2 / 3
target <- "age"
dfGeneric <- getDataCensus(target = target, nobs = 1e4)
# dfGeneric <- MASS::Boston
# names(dfGeneric)[names(dfGeneric) == "medv"] <- "target"
data <- getGenericTrainValTestData(dfGeneric = dfGeneric, prop = prop)
specList <- genericDataPrep(data = data, batch_size = batch_size)
## model configuration:
model <- "dl"
cfg <- getModelConf(list(model = model))
# x <- matrix(cfg$default, nrow=1)
x <- result$xBestOcba
# kerasConf <- getKerasConf()
# kerasConf$nClasses <- 1
# kerasConf$activation <- NULL
# kerasConf$verbose <- 2
# kerasConf$loss <- "mse"
# kerasConf$metrics <- "mae"
## Only some variables are tuned
# kerasConf$active <- c("layers", "units", "epochs")
### First example: simple function call:
message("objectiveFunctionEvaluation(): x before transformX().")
print(x)
if (length(cfg$transformations) > 0) {
  x <- transformX(xNat = x, fn = cfg$transformations)
}
message("objectiveFunctionEvaluation(): x after transformX().")
print(x)
evalKerasGeneric(
  x = x, kerasConf = kerasConf, specList = specList
)
```

#block(width: 100%, above: 1.2em, below: 0.6em, stroke: (top: 0.5pt + luma(170), bottom: 0.5pt + luma(170)), inset: (y: 6pt), {
  set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.35em)
  set text(size: 8.6pt, fill: luma(60))
  [开放获取 本章依据知识共享署名 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0/]）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供知识共享许可协议链接，并说明是否作了修改。]
  parbreak()
  [本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定条例许可或超出许可使用范围，则需直接向版权持有人取得许可。]
})
