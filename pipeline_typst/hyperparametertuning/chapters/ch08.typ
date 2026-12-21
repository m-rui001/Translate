#import "../style.typ": *

#chapter("第 8 章　案例研究 I：调优随机森林（Ranger）", authors: ("Thomas Bartz-Beielstein", "Sowmya Chandrasekaran", "Frederik Rehbach", "Martin Zaefferer"))

#abstract[本案例研究对本书讨论的超参数调优（Hyperparameter Tuning，HPT）方法给出亲手实践的描述。之所以选择随机森林（Random Forest，RF）方法及其实现 `ranger`，是因为它在许多机器学习（ML）任务中是首选方法。RF 易于实现且稳健，能够处理连续与离散输入变量。本案例研究与后续两个案例研究遵循相同的 HPT 流水线：提供并预处理数据集之后，建立实验设计；接着执行 HPT 实验。R 包 SPOT 被用作“数据望远镜”（datascope），从多个视角分析 HPT 运行结果：除分类与回归树（CART）之外，分析还把曲面图、敏感性图和平行图的结果与经典回归分析结合起来。我们使用严重性从错误统计视角讨论结果的实际相关性。成熟可靠的 R 包 `mlr` 被用作从 SPOT 与 SPOTMisc 包的方法到 ML 方法的统一接口。相应源代码以易懂的方式加以解释。]

== 8.1　引言

在本案例研究中，我们为一个分类任务调优 RF 算法的超参数，将使用 R 包 `ranger` 中的实现。所用数据集是 Census-Income (KDD) 数据集（CID）。#footnote[CID 数据来自历史数据，其中关于人的措辞或类别并不代表或反映作者与编者的任何观点。]

R 包 SPOTMisc 提供了一个统一接口，用于启动本书中执行的超参数调优运行。R 包 `mlr` 被用作机器学习模型的统一接口。所有额外代码随本书一并提供。文中还给出了创建调优结果可视化的示例。

超参数调优可按如下方式启动：

```r
startCensusRun(model = "ranger")
```

本案例研究处理 RF。不过，也可以选择第 3 章讨论的可用方法集合中的任何 ML 方法，即 `glmnet`、`kknn`、`ranger`、`rpart`、`svm` 与 `xgb`。`xgb` 将在第 9 章分析。

函数 `startCensusRun` 执行表 8.1 中的以下步骤：

#tab("8.1", [机器学习超参数调优流水线。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([1], [`getDataCensus`：数据获取], [`dfCensus`], [下载数据。编译为 R 数据框]),
    ([2.1], [`getMlConfig`：ML 模型与任务配置], [—], [组合三个子程序]),
    ([2.1.1], [`getMlrTask`：获取 ML 任务], [`task`], [mlr 任务]),
    ([2.1.2], [`getModelConf`：模型配置], [`cfg`], [模型配置]),
    ([2.1.3], [`getMlrResample`：把数据划分为训练与测试数据], [`data`], [划分后的数据]),
    ([2.2], [`getObjf`：目标函数], [`objf`], [目标函数]),
    ([3], [`spot`：超参数调优], [`result`], [结果列表]),
    ([4], [`evalParamCensus`：在测试数据上评估], [`Score`], [指标]),
  )
  table(
    columns: (auto, 1.8fr, auto, 1.4fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*步骤*], [*描述、函数*], [*结果*], [*细节*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d)) => (a, b, c, d)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

下面详细描述四个主要步骤以及流水线：

+ *数据*：获取并准备 CID 数据集。调用函数 `getDataCensus` 执行这些步骤；见 8.2.1 节。
+ *2.1 设计*：建立实验设计。该步骤包括指定度量、配置超参数调优器以及配置 ML 模型。调用函数 `getMlConfig` 执行子程序 2.1.1 至 2.1.3：
  + *2.1.1 任务*：定义 ML 任务。函数 `getMlrTask` 执行该步骤，生成一个 mlr 任务对象；见 8.3.2.1 节。
  + *2.1.2 配置*：超参数配置。函数 `getModelConf` 设置模型的超参数；见 8.3.2.2 节。
  + *2.1.3 划分*：生成训练与测试数据。这里使用函数 `getMlrResample`，它返回包含相应数据集的列表；见 8.3.2.3 节。
+ *2.2 目标*：通过 `getObjf` 定义目标函数；见 8.4.4 节。
+ *3 调优*：调用超参数调优器，即函数 `spot`；见 8.5 节。
+ *4 评估*：在测试数据上评估。为评估结果，可使用函数 `evalParamCensus`；见 8.6.2 节。

这些步骤如图 8.1 所示。

#fig("8.1", [概览。本章介绍的超参数调优流水线包括四个主要步骤。完成数据获取（`getDataCensus`）后，配置 ML 模型（`getMlConfig`）并指定目标函数（`getObjf`）。调用超参数调优器 SPOT（`spot`），最后评估结果（`evalParamCensus`）。通过 `getMlConfig` 进行的 ML 配置组合了三个子程序的结果，即 `getMlrTask`、`getModelConf` 与 `getMlrResample`。], [#figph("8.1")])

== 8.2　数据描述

=== 8.2.1　Census 数据集

为开展研究，我们选择 CID；它可通过 UCI ML 仓库等途径获得。#footnote[#link("https://archive.ics.uci.edu/ml/datasets/Census-Income+(KDD)")]本研究中，我们将访问 openml.org 平台上数据记录 ID 45353 所提供的数据集版本（Vanschoren et al. 2013）。该数据集摘录自美国人口普查局编制的 1994 与 1995 年当前人口调查，包含 $n = 299,285$ 个观测、41 个关于人口统计与就业的特征。该数据集相对较大，具有许多水平较多的类别特征，并且与官方统计的应用领域非常契合。

CID 数据集很适合我们的研究问题，因为它相对较大且具有许多类别特征。其中若干类别特征具有广泛的水平种类。该数据集可以很容易地用于生成不同的分类与回归问题。

数据预处理包括以下步骤：

- 删除特征 24（个体权重 `MARSUPWT`）。该特征描述相应观测所代表的人口数量。这对数据理解相关，但不应作为 ML 模型的输入。
- 若干特征被编码为数值（整数）变量，但实际上是类别变量。例如，特征 3（行业代码 `ADTIND`）被编码为整数。由于相应整数代表不同行业部门的离散代码，它们没有内在次序，应被编码为类别特征。
- 数据集有时包含 NA 值（缺失数据）。这些 NA 值在建模前被替换。对于类别特征，用观测最频繁的类别（众数）插补；对于整数特征，用中位数插补；对于实值特征，用均值插补。
- 作为本书唯一研究的无法直接处理类别特征的模型，`xgboost` 不能直接使用类别特征。这将在第 12 章的实验中变得相关。在那种情况下（仅对 `xgboost`），类别数据特征被转换为虚拟编码。对类别特征的每个类别，创建一个新的二元特征，指明某个观测是否属于相应类别。
- 最后，我们把数据随机划分为测试数据（40% 的观测）与训练数据（60%）。

除这些一般预处理步骤外，我们针对个别实验改变数据集的属性，以覆盖各种假设（特别是在第 12 章）。可以说，我们本可以使用完全不同的数据集，每个数据集涵盖不同研究对象（即不同特征数或不同 $m$）。我们决定坚持使用单一数据集并改变它，而不是生成具有不同属性、可比较的新数据集。这样可以在各个变体之间合理比较结果。通过这种方式，我们生成多个数据集，详细涵盖不同方面与问题。虽然它们都源自同一个数据集（CID），但都具有不同特征：类别特征数、数值特征数、基数（cardinality）、观测数以及目标变量。这些特征可以按照 12.5.4 节讨论的难度加以量化。

具体而言，我们改变以下方面：

- *目标*：数据集原始目标变量是收入类别（低于/高于 50000 美元）。我们改为选择年龄作为目标变量。对于分类实验，年龄将被离散化为两类：`age < 40` 与 `age >= 40`。对于回归，年龄保持不变。这一选择旨在建立两个实验组（分类、回归）之间的可比性。
- *基数*（cardinality）：类别数量（基数）。为创建类别特征基数不同的数据集变体，我们把类别合并为新的、更大的类别。例如，对特征 35（出生国家 `PENATVTY`），首先通过合并来自特定大洲的所有国家来合并原籍国。这降低了基数，剩下 6 个类别（中等基数）。为进一步降低（低基数）到三个类别，数据被合并为 unknown、US 与 abroad。其他特征的类似变化记录在源代码中。对我们的实验，该预处理步骤产生的数据集的基数水平为：低（最多 15 个类别）、中（最多 24 个类别）、高（最多 52 个类别）。
- *数值特征数*（`nnumericals`）：为改变特征数量，个别特征被加入或从数据集中移除。这对类别特征与数值特征分别进行，产生 `nnumericals` 的四个水平（低：0，中：4，高：6，完整：7）。
- *类别特征数*（`nfactors`）：相应地，我们得到 `nfactors` 的四个水平（低：0，中：8，高：16，完整：33）。注意，如果基数较低，这些数字会有所减少（低：0，中：7，高：13，完整：27）。原因是合并类别时某些特征可能变得冗余。
- *观测数*（`n`）：为改变 $n$，从数据集中随机抽样观测。我们在对数尺度上从 $10^4$ 到 $10^5$ 测试五个水平：10000、17783、31623、56234 与 100000。此外，我们用完整数据集（即 299285 个观测）进行单独测试。

为保持结果可比，本书大多数案例研究（第 9、10 与 12 章）使用相同的 CID 数据集预处理。只有第 12 章同时考虑 CID 数据集的若干变体。

#note(title: "背景：实现细节", [
  包 SPOTMisc 中的函数 `getDataCensus` 使用 R 包 OpenML 中的函数 `setOMLConfig` 与 `getOMLDataSet`，即 CID 也可以如下方式下载：

  ```r
  OpenML::setOMLConfig(cachedir = "oml.cache")
  dataOML <- OpenML::getOMLDataSet(4535)$data
  ```

  虽然并非严格必要，但为 OpenML 数据集设置永久缓存目录是个好主意。否则，每个新实验都会重新下载数据集，不必要地加重 OpenML 服务器负担。
])

CID 数据集 42 列的信息如表 8.2 所示。

#tab("8.2", [CID 数据集。], {
  set text(size: 7.2pt)
  set par(first-line-indent: 0pt, leading: 0.54em, spacing: 0pt)
  let rows = (
    ([`V1`], [num], [73 58 18 9 10 48 42 28 47 34 ...]),
    ([`V2`], [Factor w/ 9 levels “Federal government”, ...], [4 7 4 4 4 5 5 5 2 5 ...]),
    ([`V3`], [num], [0 4 0 0 0 40 34 4 43 4 ...]),
    ([`V4`], [num], [0 34 0 0 0 10 3 40 26 37 ...]),
    ([`V5`], [Factor w/ 17 levels “10th grade”, ...], [13 17 1 11 11 17 10 13 17 17 ...]),
    ([`V6`], [num], [0 0 0 0 0 1200 0 0 876 0 ...]),
    ([`V7`], [Factor w/ 3 levels “College or university”, ...], [3 3 2 3 3 3 3 3 3 3 ...]),
    ([`V8`], [Factor w/ 7 levels “Divorced”, “Married-A F spouse present”, ...], [7 1 5 5 5 3 3 5 3 3 ...]),
    ([`V9`], [Factor w/ 24 levels “Agriculture”, ...], [15 5 15 15 15 7 8 5 6 5 ...]),
    ([`V10`], [Factor w/ 15 levels “Adm support including clerical”, ...], [7 9 7 7 7 11 3 5 1 6 ...]),
    ([`V11`], [Factor w/ 5 levels “Amer Indian Aleut or Eskimo”, ...], [5 5 2 5 5 1 5 5 5 5 ...]),
    ([`V12`], [Factor w/ 10 levels “All other”, “Central or South American”, ...], [1 1 1 1 1 1 1 1 1 1 ...]),
    ([`V13`], [Factor w/ 2 levels “Female”, “Male”], [1 2 1 1 1 1 2 1 1 2 ...]),
    ([`V14`], [Factor w/ 3 levels “No”, “Not in universe”, ...], [2 2 2 2 2 1 2 2 1 2 ...]),
    ([`V15`], [Factor w/ 6 levels “Job leaver”, ...], [4 4 4 4 4 4 4 2 4 4 ...]),
    ([`V16`], [Factor w/ 8 levels “Children or Armed Forces”, ...], [3 1 3 1 1 2 1 7 2 1 ...]),
    ([`V17`], [num], [0 0 0 0 0 ...]),
    ([`V18`], [num], [0 0 0 0 0 0 0 0 0 0 ...]),
    ([`V19`], [num], [0 0 0 0 0 0 0 0 0 0 ...]),
    ([`V20`], [Factor w/ 6 levels “Head of household”, ...], [5 1 5 5 5 3 3 6 3 3 ...]),
    ([`V21`], [Factor w/ 6 levels “Abroad”, “Midwest”, ...], [4 5 4 4 4 4 4 4 4 4 ...]),
    ([`V22`], [Factor w/ 51 levels “?”, “Abroad”, ...], [37 6 37 37 37 37 37 37 37 37 ...]),
    ([`V23`], [Factor w/ 38 levels “Child \<18 ever marr not in subfamily”, ...], [30 21 8 3 3 37 21 36 37 21 ...]),
    ([`V24`], [Factor w/ 8 levels “Child 18 or older”, ...], [7 5 1 3 3 8 5 6 8 5 ...]),
    ([`V25`], [num], [1700 1054 992 1758 1069 ...]),
    ([`V26`], [Factor w/ 10 levels “?”, “Abroad to MSA”, ...], [1 4 1 6 6 1 6 1 1 6 ...]),
    ([`V27`], [Factor w/ 9 levels “?”, “Abroad”, ...], [1 9 1 7 7 1 7 1 1 7 ...]),
    ([`V28`], [Factor w/ 10 levels “?”, “Abroad”, ...], [1 10 1 8 8 1 8 1 1 8 ...]),
    ([`V29`], [Factor w/ 3 levels “No”, “Not in universe under 1 year old”, ...], [2 1 2 3 3 2 3 2 2 3 ...]),
    ([`V30`], [Factor w/ 4 levels “?”, “No”, “Not in universe”, ...], [1 4 1 3 3 1 3 1 1 3 ...]),
    ([`V31`], [num], [0 1 0 0 0 1 6 4 5 6 ...]),
    ([`V32`], [Factor w/ 5 levels “Both parents present”, ...], [5 5 5 1 1 5 5 5 5 5 ...]),
    ([`V33`], [Factor w/ 43 levels “?”, “Cambodia”, ...], [41 41 42 41 41 32 41 41 41 41 ...]),
    ([`V34`], [Factor w/ 43 levels “?”, “Cambodia”, ...], [41 41 42 41 41 41 41 41 41 41 ...]),
    ([`V35`], [Factor w/ 43 levels “?”, “Cambodia”, ...], [41 41 42 41 41 41 41 41 41 41 ...]),
    ([`V36`], [Factor w/ 5 levels “Foreign born-Not a citizen of U S”, ...], [5 5 1 5 5 5 5 5 5 5 ...]),
    ([`V37`], [num], [0 0 0 0 0 2 0 0 0 0 ...]),
    ([`V38`], [Factor w/ 3 levels “No”, “Not in universe”, ...], [2 2 2 2 2 2 2 2 2 2 ...]),
    ([`V39`], [num], [2 2 2 0 0 2 2 2 2 2 ...]),
    ([`V40`], [num], [0 52 0 0 0 52 52 30 52 52 ...]),
    ([`V41`], [num], [95 94 95 94 94 95 94 95 95 94 ...]),
    ([`V42`], [Factor w/ 2 levels “–50000.”, “50000+.”], [1 1 1 1 1 1 1 1 1 1 ...]),
  )
  table(
    columns: (auto, 3.2fr, 2.2fr),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*变量*], [*类型、因子水平*], [*示例数据*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

=== 8.2.2　getDataCensus：从 OML 获取数据

CID 数据集可以针对目标变量、任务以及数据复杂度（例如样本数、基数）进行配置。定义了以下变量：

```r
target <- "age"
task.type <- "classif"
nobs <- 1e4
nfactors <- "high"
nnumericals <- "high"
cardinality <- "high"
data.seed <- 1
cachedir <- "oml.cache"
```

这些变量将被传给函数 `getDataCensus` 以获取数据框 `dfCensus`（图 8.2）。函数 `getDataCensus` 用于获取 OML 数据（从缓存或从服务器）。可以使用参数 `target`、`task.type`、`nobs`、`nfactors`、`nnumericals`、`cardinality` 与 `cachedir`，见表 8.3。

```r
dfCensus <- getDataCensus(
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, cachedir = cachedir, target = target
)
```

案例研究中使用的 `dfCensus` 数据集有 10000 个观测、23 个变量，如表 8.4 所示。

#tab("8.3", [用于获取 CID 数据集的参数。详细描述见 8.2.1 节。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`Target`], [“age”], [目标变量。年龄小于或大于 40 岁]),
    ([`Cachedir`], [“oml.cache”], [缓存数据的位置]),
    ([`task.type`], [“classif”], [分类任务。目标变量用于定义类别]),
    ([`Nobs`], [1e4], [完整数据集有 299285 个观测。随机抽取 `nobs` 个观测]),
    ([`nfactors`], [“high”], [类别特征数]),
    ([`nnumericals`], [“high”], [数值特征数]),
    ([`Cardinality`], [“high”], [类别数]),
    ([`data.seed`], [1], [用于抽样 `nobs` 个观测的种子]),
  )
  table(
    columns: (auto, auto, 2.6fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*案例研究中使用的值*], [*描述*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#tab("8.4", [`dfCensus` 数据集。], {
  set text(size: 7.8pt)
  set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0pt)
  let rows = (
    ([`Capital_gains`], [Num], [Double], [0], [min: 0, max: 9.9999 × $10^4$。3.56% 有资本收益]),
    ([`Capital_losses`], [Num], [Double], [0], [min: 0, max: 3900。1.66% 有资本损失]),
    ([`Sivdends_from_stocks`], [Num], [Double], [0], [min: 0, max: 9.9999 × $10^4$。9.96% 有股票股息]),
    ([`Num_persons_-worked_for_employer`], [Num], [Integer], [0], [min: 0, max: 6]),
    ([`Wage_per_hour`], [Num], [Double], [0], [min: 0, max: 6800]),
    ([`Weeks_worked_in_year`], [Num], [Integer], [0], [min: 0, max: 52]),
    ([`Class_of_worker`], [Factor], [9], [“Federal government”], [—]),
    ([`Industry_code`], [Factor], [51], [“0”], [—]),
    ([`Occupation_code`], [Factor], [47], [“0”], [—]),
    ([`Education`], [Factor], [17], [“10th grade”], [—]),
    ([`Marital_status`], [Factor], [7], [“Divorced”], [—]),
    ([`Major_industry_code`], [Factor], [24], [“Agriculture”], [—]),
    ([`Major_occupation_code`], [Factor], [15], [“Adm support including clerical”], [—]),
    ([`Race`], [Factor], [5], [“Amer Indian Aleut or Eskimo”], [—]),
    ([`Hispanic_origin`], [Factor], [10], [“All other”], [—]),
    ([`Sex`], [Factor], [2], [“Female”, “Male”], [—]),
    ([`Tax_filer_status`], [Factor], [6], [“Head of household”], [—]),
    ([`Detailed_household_and_family_stat`], [Factor], [29], [“Child \< 18 ever marr not in subfamily”], [—]),
    ([`Detailed_household_summary_in_household`], [Factor], [8], [“Child 18 or older”], [—]),
    ([`Country_of_birth_self`], [Factor], [42], [“?”, “Cambodia”], [—]),
    ([`Citizenship`], [Factor], [5], [“Foreign born-Not a citizen of U S”], [—]),
    ([`Income_class`], [Factor], [2], [“–50000.”, “50000+.”], [—]),
    ([`Target`], [Factor], [2], [“FALSE”, “TRUE”], [—]),
  )
  table(
    columns: (1.55fr, auto, auto, auto, 1.9fr),
    stroke: none,
    column-gutter: 0.35em,
    row-gutter: 1pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*变量*], [*类型*], [*存储*], [*水平/模式*], [*示例/描述*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e)) => (a, b, c, d, e)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#attention(title: "离群值与不一致数据", [
  - *目标*：目标变量的取值并不均衡，因为 61.27% 的值为 TRUE，即年龄大于 40 岁。
  - 数值变量 `num_persons_worked_for_employer` 与 `weeks_worked_in_year` 可视为整数。
  - 因子 `income_class` 可视为逻辑值。
  - 数值变量的摘要：

  ```r
  summary(dfCensus[, sapply(dfCensus, is.numeric)])
  ##  wage_per_hour  capital_gains capital_losses divdends_from_stocks
  ##  Min.   :   0.00   Min.   :   0.0   Min.   :   0.00   Min.   :   0.0
  ##  1st Qu.:   0.00   1st Qu.:   0.0   1st Qu.:   0.00   1st Qu.:   0.0
  ##  Median :   0.00   Median :   0.0   Median :   0.00   Median :   0.0
  ##  Mean   :  51.46   Mean   : 452.1   Mean   :  31.22   Mean   : 202.2
  ##  3rd Qu.:   0.00   3rd Qu.:   0.0   3rd Qu.:   0.00   3rd Qu.:   0.0
  ##  Max.   :6800.00   Max.   :99999.0   Max.   :3900.00   Max.   :99999.0
  ##  num_persons_worked_for_employer weeks_worked_in_year
  ##  Min.   :0.000                    Min.   : 0.00
  ##  1st Qu.:0.000                    1st Qu.: 0.00
  ##  Median :1.000                    Median : 6.00
  ##  Mean   :1.922                    Mean   :22.75
  ##  3rd Qu.:4.000                    3rd Qu.:52.00
  ##  Max.   :6.000                    Max.   :52.00
  ```

  - `capital_gains` 与 `divdends_from_stocks` 共享同一上限 $9.9999 × $10^4$$，这看起来是人为上限。
  - 每小时工资：有一条记录为 6800，但收入类别为 –50000。
])

#fig("8.2", [本章介绍的超参数调优流水线第 1 步：数据获取（`getDataCensus`）生成数据集 `dfCensus`，它是表 8.2 所示完整 CID 数据集的子集，因为选择了参数设置 `nobs = 1e4`、`nfactors = "high"`、`nnumericals = "high"` 与 `cardinality = "high"`。], [#figph("8.2")])

== 8.3　实验设置与随机森林模型配置

=== 8.3.1　getMlConfig：配置机器学习模型

由于我们考虑二分类问题（年龄，即年轻对年老），mlr 的 `task.type` 设为 `classif`。随机森林（`ranger`）将用于分类。

```r
model <- "ranger"
cfg <- getMlConfig(
  target = target, model = model, data = dfCensus,
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, prop = 2 / 3
)
```

调用 `getMlConfig` 后得到列表 `cfg`。该列表有 13 个条目，汇总于表 8.5。

#tab("8.5", [调用 `getMlConfig` 得到的含 13 个条目的配置列表。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`Learner`], [“classif.ranger”], [学习器]),
    ([`Tunepars`], [“num.trees”、“mtry”、“sample.fraction”、“replace”与“respect.unordered.factors”], [模型的超参数]),
    ([`Defaults`], [—], [`tunepars` 的默认超参数设置]),
    ([`Lower`], [—], [超参数下界]),
    ([`Upper`], [—], [超参数上界]),
    ([`Type`], [“numeric”、“integer”或“factor”], [超参数变量类型]),
    ([`Fixpars`], [—], [固定超参数]),
    ([`Factorlevels`], [—], [每个因子变量的水平]),
    ([`Transformations`], [—], [应用的变换]),
    ([`Dummy`], [—], [虚拟编码，由 `xgboost` 使用]),
    ([`Relpars`], [—], [相对于其他参数的参数]),
    ([`Task`], [—], [mlr 任务对象]),
    ([`Resample`], [—], [来自 mlr 的重采样策略]),
  )
  table(
    columns: (auto, 2.6fr, 1.4fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.4pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*值/说明*], [*描述*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

=== 8.3.2　实现细节：getMlConfig

函数 `getMlConfig` 组合以下函数的结果：

- `getMlrTask`
- `getModelConf`
- `getMlrResample`

下面解释这些函数（图 8.3）。

==== 8.3.2.1　getMlrTask：问题设计与机器学习任务定义

数据集的目标变量是 `age`（年龄低于或高于 40 岁）。问题设计描述目标与任务类型、观测数，以及因子、数值与基数变量的数量。这里也可以指定数据种子。

```r
task <- getMlrTask(
  dataset = dfCensus, task.type = "classif", data.seed = 1
)
```

函数 `getMlrTask` 是 mlr 包中函数 `makeClassifTask` 的接口。得到的 `task` “封装数据，并通过其子类规定任务类型。它还包含一个描述对象，详细说明数据的其他方面”（Bischl et al. 2016）。

#note(title: "背景：getMlrTask 的实现", [
  数据集 `dfCensus` 被传给函数 `getMlrTask`，后者计算 mlr 任务，如下所示：

  ```r
  getMlrTask <- function(dataset,
                         task.type = "classif", data.seed = 1) {
    target <- "target"
    task.nobservations <- nrow(dataset)
    task.nfeatures <- ncol(dataset)
    task.numericals <- lapply(dataset, class) != "factor"
    task.numericals[target] <- FALSE
    task.factors <- lapply(dataset, class) == "factor"
    task.factors[target] <- FALSE
    task.nnumericals <- sum(task.numericals)
    task.nfactors <- sum(task.factors)
    task.nlevels <-
      as.numeric(lapply(dataset, function(x) {
        length(unique(x))
      }))
    task.nlevels[!task.factors] <- 0
    task.nlevels.max <- max(task.nlevels)
    task <- makeClassifTask(data = dataset, target = target)
    task <- impute(task,
      classes = list(
        factor = imputeMode(), integer = imputeMedian(),
        numeric = imputeMean()
      )
    )$task
    return(task)
  }
  ```

  因为函数 `getMlrTask` 生成 mlr `Task` 实例，其元素可以用 mlr 方法访问，即 mlr 的函数可应用于 `Task` `task`。例如，基于数据的特征名可以用 mlr 函数 `getTaskFeatureNames` 获得：
])

```r
head(getTaskFeatureNames(task))
## [1] "class_of_worker" "industry_code" "occupation_code" "education"
## [5] "wage_per_hour"   "marital_status"
```

`Task` `task` 为执行超参数调优所需信息提供了基础。额外信息由接下来介绍的 `getModelConf` 函数生成。

#fig("8.3", [本章介绍的超参数调优流水线第 2 步：`getMlConfig` 生成列表 `cfg`。], [#figph("8.3")])

==== 8.3.2.2　getModelConf：算法设计——模型的超参数

函数 `getModelConf` 生成一个列表，条目包括 `learner`、`tunepars`、`defaults`、`lower`、`upper`、`type`、`fixpars`、`factorlevels`、`transformations`、`dummy`、`relpars`、`task` 与 `resample`，汇总于表 8.5。

ML 配置列表 `modelCfg` 包含 `ranger` 模型的超参数信息；见表 8.6。

```r
nFeatures <- sum(task$task.desc$n.feat)
modelCfg <- getModelConf(
  task.type = task.type, model = model, nFeatures = nFeatures
)
```

#note(title: "背景：来自 getModelConf 的模型信息", [
  关于 `ranger` 超参数、其范围与类型的信息被编译为列表，可通过函数 `getModelConf` 访问。该函数按如下方式管理 `ranger` 模型的信息：
])

#tab("8.6", [`ranger` 超参数。`NFeats` 表示 `getTaskNFeats(task)` 的输出。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`x1`], [`num.trees`], [Numeric], [8.965784], [0], [11], [`2pow_round`]),
    ([`x2`], [`mtry`], [Integer], [4], [1], [22], [`id`]),
    ([`x3`], [`sample.fraction`], [Numeric], [1], [0.1], [1], [`id`]),
    ([`x4`], [`Replace`], [Factor], [2], [1], [2], [`id`]),
    ([`x5`], [`respect.unordered.factors`], [Factor], [1], [1], [2], [`id`]),
  )
  table(
    columns: (auto, 1.7fr, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.35em,
    row-gutter: 1.3pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*变量*], [*名称*], [*类型*], [*默认值*], [*下界*], [*上界*], [*变换*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f, g)) => (a, b, c, d, e, f, g)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

```r
learner <- paste(task.type, "ranger", sep = ".")
tunepars <- c(
  "num.trees", "mtry", "sample.fraction", "replace",
  "respect.unordered.factors"
)
defaults <- c(
  log(500, 2), floor(sqrt(nFeatures)), 1, 2, 1
)
lower <- c(0, 1, 0.1, 1, 1)
upper <- c(11, nFeatures, 1, 2, 2)
type <- c(
  "numeric", "integer", "numeric", "factor", "factor"
)
fixpars <- list(num.threads = 1)
factorlevels <-
  list(
    respect.unordered.factors = c(
      "ignore", "order", "partition"
    ),
    replace = c(FALSE, TRUE)
  )
transformations <- c(
  trans_2pow_round, trans_id, trans_id, trans_id, trans_id
)
dummy <- FALSE
relpars <- list()
```

每个 ML 模型都提供类似信息。注意：该列表独立于 mlr，即它不使用任何 mlr 类。

==== 8.3.2.3　getMlrResample：训练与测试数据

函数 `getMlrResample` 是 `getMlConfig` 使用的第三个也是最后一个子程序。它负责根据 `prop` 把数据划分为训练数据 $X^("train")$ 与测试数据 $X^("test")$。SPOTMisc 包中的函数 `getMlrResample` 是 mlr 函数 `makeFixedHoldoutInstance` 的接口，后者生成用于重采样的固定留出实例。

```r
rsmpl <- getMlrResample(
  task = task, dataset = dfCensus, data.seed = 1, prop = 2 / 3
)
```

`rsmpl` 规定训练数据集 $X^("train")$，它包含 $prop = 2/3$ 的数据，以及测试数据集 $X^("test")$，包含其余 $1 - prop = 1/3$ 的数据。它实现为一个列表，核心组件是用于选择相应训练或测试数据集成员的索引列表。

#note(title: "背景：getMlrResample", [
  数据划分信息存储在 `cfg` 列表中，即 `cfg$resample`。它们也可以直接使用函数 `getMlrResample` 计算。该函数计算由 `makeFixedHoldoutInstance` 生成的 mlr 重采样实例。

  ```r
  getMlrResample <- function(task,
                             dataset, data.seed = 1, prop = NULL) {
    set.seed(data.seed)
    train.id <- sample(1:getTaskSize(task),
      size = getTaskSize(task) * prop, replace = FALSE
    )
    test.id <- (1:getTaskSize(task))[-train.id]
    rsmpl = makeFixedHoldoutInstance(train.id,
      test.id, getTaskSize(task)
    )
    return(rsmpl)
  }
  ```

  函数 `getMlrResample` 从 `makeResampleInstance` 类实例化一个 mlr 重采样策略对象。该 mlr 类封装从数据集生成的、用于多次迭代的训练与测试数据集。它本质上存储一组整数向量，为每次迭代提供训练与测试样本（Bischl et al. 2016）。第一个条目 `desc` 描述训练与测试数据之间的划分及其属性，例如重采样期间预测什么：“train”、“test”或“both”集合。第二个条目 `size` 存储待重采样数据集的大小。第三和第四个元素是包含训练与测试索引的列表，即 $X^("train")$ 数据集的 6666 个索引与 $X^("test")$ 数据集的 3334 个索引。这些索引将用于所有迭代。最后一个元素是可选的，编码特定迭代是否“属于一起”（Bischl et al. 2016）。
])

```r
str(rsmpl)
## List of 5
##  $ desc      :List of 7
##   ..$ split     : num 0.667
##   ..$ id        : chr "holdout"
##   ..$ iters     : int 1
##   ..$ predict   : chr "test"
##   ..$ stratify  : logi FALSE
##   ..$ fixed     : logi FALSE
##   ..$ blocking.cv: logi FALSE
##   ..- attr(*, "class")= chr [1:2] "HoldoutDesc" "ResampleDesc"
##  $ size      : int 10000
##  $ train.inds:List of 1
##   ..$ : int [1:6666] 1017 8004 4775 9725 8462 4050 8789 1301 8522 1799 ...
##  $ test.inds :List of 1
##   ..$ : int [1:3334] 1 10 11 12 13 17 20 23 25 28 ...
##  $ group     : Factor w/ 0 levels:
##  - attr(*, "class")= chr "ResampleInstance"
```

#attention(title: "训练与测试数据", [
  mlr 的函数 `resample` 需要关于测试数据的信息，因为它在内部管理训练与测试数据的划分。在 ML 中，通常把“不把测试集传给 ML 模型”视为最佳实践。据我们所知，在 mlr 中这无法做到。

  因此，具有 `nobs = 104` 个观测的完整数据集（训练与测试数据）被传给 `resample` 函数。由于 mlr 是成熟的 R 包，我们信任其作者会让 mlr 分别保存训练与测试数据。

  如果测试数据集 $X^("test")$ 包含标签未知的数据，即具有未知水平的因子，就会出现另一个问题。若这些未知水平被传给已训练模型，则无法计算预测。
])

== 8.4　目标函数（模型性能）

=== 8.4.1　性能度量

评估超参数值需要一种质量度量，用来确定所得模型的表现如何。对于分类实验，我们使用式 (2.2) 定义的平均误分类误差（Mean Mis-Classification Error，MMCE）。超参数调优器序列参数优化工具箱（SPOT）使用测试数据集上的这些 MMCE 来确定更好的超参数值。

除 MMCE 外，我们还记录运行时间（模型评估的总运行时间、预测运行时间、训练运行时间）。为模拟真实用例，我们为调优器指定固定运行时间预算。这限制了调优器寻找潜在最优超参数值可花费的时间。

对大多数模型而言，单次评估（训练 + 预测）的运行时间很难预测，若参数选择不当，很容易变得过长。在极端情况下，单次评估的运行时间可能大幅超过计划运行时间；这样就没有足够时间测试不同超参数值。为防止这种情况，我们为单次评估运行时间指定上限，称为 `timeout`。当模型超过 `timeout` 时，评估将中止。实验期间，我们把 `timeout` 设为调优器总运行时间预算的二十分之一。

```r
timebudget <- 60 ## secs
timeout <- timebudget / 20
```

决策树（DT，`rpart`）实验是例外：由于 `rpart` 评估极快（在我们的实验中通常远不到一秒），所以不需要 `timeout`。实际上，在这种情况下使用 `timeout` 会给评估时间增加相当可观的开销。

HPT 任务可以通过指定大于一的 `nthread` 值并行化。实验中只使用一个线程。除均方根误差（RMSE）与 MMCE 外，我们还记录运行时间（模型评估总运行时间、预测运行时间、训练运行时间）。可以指定若干替代指标。

#exmp("改变损失函数", [
  例如，可以如下选择 `logloss`：

  ```r
  if (task.type == "classif") {
    fixpars <- list(
      eval_metric = "logloss", nthread = 1
    )
  } else {
    fixpars <- list(
      eval_metric = "rmse", nthread = 1
    )
  }
  ```
])

=== 8.4.2　处理错误

如果评估中止（例如由于超时或某些数值不稳定），我们仍需要一个质量值返回给调优器，以便搜索继续。该返回值应选择得使具有高运行时间的额外评估被避免。同时，该值应与实际质量度量处于相近尺度，以免破坏底层代理模型。为此，当评估中止时我们返回以下值：

- *分类*：仅预测训练数据众数时的模型质量。
- *回归*：仅预测训练数据均值时的模型质量。

=== 8.4.3　缺失数据插补

缺失值的插补可以使用 mlr 的内置方法实现。这些插补基于超参数类型：因子变量使用 `imputeMode`，整数使用 `imputeMedian`，数值使用 `imputeMean`。

#attention(title: "插补", [
  有两种情况可以应用插补：

  + *缺失数据*，即 CID 数据不完整。这种插补可以由本节描述的 mlr 方法处理。
  + *缺失结果*，即 ML 方法的性能值（如损失或准确率）。这种插补可以由 `spot` 处理。
])

=== 8.4.4　getObjf：目标函数

通过 `getMlConfig` 编译 ML 配置之后，必须生成目标函数。

```r
objf <- getObjf(
  config = cfg, timeout = timeout
)
```

`getObjf` 从 `cfg` 中编译信息以及预算信息（`timeout`）（图 8.4）。

#note(title: "背景：getObjf 作为 mlr 重采样函数的接口", [
  注意，除超参数信息外，`cfg` 还包括 mlr 任务的信息。`getObjf` 调用 mlr 函数 `makeLearner`。这些信息用于执行 `resample` 函数，它把由 `learner` 指定的模型拟合到任务上。对重采样方法指定的所有训练集与测试集计算预测与性能度量（Bischl et al. 2016）。

  下面展示实现 `getObjf` 基本元素的简化版本。设置参数名之后，执行参数变换并编译完整参数集：这包括把整数水平转换为类别参数的因子水平、设置固定参数（它们不被调优，但也不设为其默认值），以及设置相对于其他参数的参数（例如，`minbucket` 相对于 `minsplit`）。接下来，通过 mlr 的函数 `makeLearner` 生成学习器 `lrn`，并定义度量。这里使用固定集合 `mmce`、`timeboth`、`timetrain` 与 `timepredict`。设置随机数生成器（Random Number Generator，RNG）种子后，调用 mlr 函数 `resample`。`resample` 函数把学习器指定的模型拟合到任务上，并对重采样实例 `config$resample` 指定的所有训练集 $X^("train")$ 与测试集 $X^("test")$ 计算性能度量；该重采样实例由 8.3.2.3 节描述的 `getMlrResample` 函数生成。

  ```r
  getObjf <- function(config, timeout = 3600) {
    objfun <- function(x, seed) {
      params <- as.list(x)
      names(params) <- config$tunepars
      for (i in 1:length(params)) {
        params[[i]] <- config$transformations[[i]](params[[i]])
      }
      params <- int2fact(params, config$factorlevels)
      params <- c(params, config$fixpars)
      nrel <- length(config$relpars)
      for (i in 1:nrel) {
        params[names(config$relpars)[i]] <-
          with(params, eval(config$relpars[[i]]))
      }
      lrn <- makeLearner(config$learner, par.vals = params)
      measures <- list(mmce, timeboth, timetrain, timepredict)
      set.seed(seed)
      res <- resample(lrn,
        config$task, config$resample, measures = measures
      )
      timestamp <- as.numeric(Sys.time())
      return(matrix(c(res$aggr, timestamp), 1))
    }
    objvecf <- function(x, seed) {
      res <- NULL
      for (i in 1:nrow(x)) {
        res <- rbind(res, objfun(x[i, , drop = FALSE], seed[i]))
      }
      return(res)
    }
  }
  ```
])

#fig("8.4", [本章介绍的超参数调优流水线第 3 步：（`getObjf`）生成函数 `objf`。], [#figph("8.4")])

由 `getObjf` 生成的目标函数返回值 `res` 在测试集 $X^("test")$ 上评估。

```r
names(res$aggr)
## [1] "mmce.test.mean"     "timeboth.test.mean" "timetrain.test.mean"
## [4] "timepredict.test.mean"
```

HPT 过程中不定义显式验证集 $X^("val")$。重要的是，随机化由 `spot` 通过其 `seedFun` 参数管理种子来处理。种子管理保证两个不同超参数配置 $lambda_i$ 与 $lambda_j$ 在同一测试数据 $X^("test")$ 上评估。但如果同一配置被第二次评估，它将获得新的测试数据集。

== 8.5　spot：超参数调优器的实验设置

R 包 SPOT 用于执行实际的超参数调优（优化）。超参数调优器本身有参数，例如初始设计的类型与大小、处理非数值数据的方法（如 `Inf`、`NA`、`NaN`）、代理模型与优化器、搜索边界、重复次数、处理噪声的方法。

由于通用 SPOT 设置已在 4.5 节介绍，本节重点说明为 ML 运行对通用设置所作的修改。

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
      target = "ei", useLambda = TRUE, reinterpolate = TRUE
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

`spot` 运行的结果是结果列表 `result`，可以写入文件。运行本案例研究的完整 R 代码见 8.10 节，SPOT 参数列于表 8.7。

#note(title: "背景：函数 spot 的实现细节", [
  初始设计由拉丁超立方抽样（Latin Hypercube Sampling，LHS；Leary et al. 2003）创建。该设计的大小（抽样的超参数配置数）对应 $2 × k$，其中 $k$ 是超参数数量。
])

#fig("8.5", [超参数调优流水线：调用超参数调优器 SPOT（`spot`）。], [#figph("8.5")])

#tab("8.7", [用于 ML 超参数调优的 SPOT 参数。以列表实现的参数在表 8.8 中描述。本表只显示为 ML 与 DL 超参数调优任务修改过的参数。完整列表见表 4.2。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`x`], [`x0`], [起始点]),
    ([`fun`], [`objf`], [如 8.4.4 节所述的目标函数]),
    ([`lower`], [`cfg$lower`], [下界]),
    ([`upper`], [`cfg$upper`], [上界]),
    ([`control`], [`list`], [见表 8.8 描述]),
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

#tab("8.8", [用于 ML 超参数调优的 SPOT 控制列表参数。本表只显示为 ML 与 DL 超参数调优任务修改过的参数。完整列表见表 4.2。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([`funEvals`], [Inf], [目标函数评估次数]),
    ([`multiStart`], [2], [多重起点数]),
    ([`noise`], [TRUE], [假定噪声]),
    ([`parNames`], [`cfg$tunepars`], [超参数名称]),
    ([`seedFun`], [123], [目标函数随机种子]),
    ([`time`], [List (`maxTime = timebudget / 60`)], [换算为分钟]),
    ([`transformFun`], [`cfg$transformations`], [变量变换]),
    ([`Types`], [`cfg$type`], [变量类型]),
    ([`designControl`], [Replicates `Rinit`; Size `initSizeFactor * length(cfg$lower)`], [设计控制]),
    ([`yImputation`], [List], [插补控制]),
    ([`modelControl`], [—], [模型控制]),
    ([`optimizerControl`], [funEvals `multFun * length(cfg$lower)`], [优化器控制]),
  )
  table(
    columns: (auto, 2.2fr, 1.4fr),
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

== 8.6　可调性

以下分析基于 `spot` 运行的结果，它们存储在本书的 data 文件夹中。可用以下命令加载：

```r
load("supplementary/ch08-CaseStudyI/ranger00001.RData")
```

现在，由 `spot` 生成并存储在结果列表中的信息（如 8.5 节所述）在 R 环境中可用。

=== 8.6.1　进展

函数 `prepareProgressPlot` 生成可用于可视化超参数调优进展的数据框。该数据框可以传给 `ggplot`。图 8.6 可视化了本研究描述的 `ranger` 超参数调优过程中的进展。

60 分钟后，共评估了 582 个 `ranger` 模型。将 HPT 期间观测到的最差配置与最佳配置比较，获得了 25.8442% 的降幅。在包含 20 次评估的初始阶段之后，最小 MMCE 为 0.179964。图 8.6 中的红色虚线说明了这一结果。最终最佳值为 0.1712657，即 MMCE 降低了 4.8333%。这些值与进展图（图 8.6）所示结果结合，表明快速的 HPT 运行能够改进 `ranger` 方法的质量。它还表明，增加运行时间并不会显著改进 MMCE。

#fig("8.6", [`ranger`：超参数调优进展。红色虚线表示初始设计找到的最佳值。蓝色虚线表示整个运行中的最佳值。], [#figph("8.6")])

#attention([这些结果不能替代健全的统计比较；它们只是指标，不是最终结论。])

=== 8.6.2　evalParamCensus：在测试数据上比较默认与调优参数

作为比较基准，额外进行一个 `ranger` 实验，其中所有超参数值保持模型默认设置；另外再进行一个额外实验，其中使用调优后的超参数。在这些情况下，没有设置评估超时。由于不发生搜索，默认值的总运行时间无论如何都远低于 `spot` 的运行时间。最终比较基于式 (2.2) 定义的分类误差。该比较的动机来自可调性定义；见定义 2.26。

为理解调优的影响，对获得的最佳解进行 $n$ 次重复评估，并与默认设置的性能（MMCE）比较。进行如 5.6.5 节所述的功效分析，以估计重复次数 $n$。

相应数值见表 8.9。函数 `evalParamCensus` 用于执行该比较。默认与调优超参数配置在测试数据上评估的结果被保存到相应文件。

`ranger` 模型的默认结果与调优结果分别可在补充数据文件夹中以 `rangerDefaultEvaluation.RData` 与 `ranger00001Evaluation.RData` 获得。

#attention(title: "重要", [
  如 8.4.4 节所解释，HPT 过程中不定义显式验证集 $X^("val")$。响应面函数 $psi^("test")$ 被优化。但由于我们可以随机生成新数据集 $(X, Y)$，比较基于若干随机生成的样本。

  #note(title: "背景：额外分数", [
    分数存储为矩阵。属性用于标记各项度量。除 `mmce` 外，每次重复还计算以下度量：accuracy、f1、logLoss、mae、precision、recall 与 rmse。这些结果存储在相应 RData 文件中。
  ])
])

默认配置与调优配置的超参数见表 8.9。

#tab("8.9", [`ranger` 模型默认与调优超参数比较。`r.u.f.` 表示 `respect.unordered.factors`，`s.f` 表示 `sample.fraction`。], {
  set text(size: 7.6pt)
  set par(first-line-indent: 0pt, leading: 0.56em, spacing: 0pt)
  let rows = (
    ([Default], [8.966], [4], [1.0], [2], [1], [0.1803], [0.1879], [0.1929], [0.1913], [0.1952], [0.1998]),
    ([Tuned], [9.305], [20.000], [0.142], [2.000], [2.000], [0.1737], [0.1809], [0.1872], [0.1856], [0.1889], [0.1986]),
    ([Tuned OCBA], [9.305], [20.000], [0.142], [2.000], [2.000], [0.1737], [0.1809], [0.1872], [0.1856], [0.1889], [0.1986]),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.25em,
    row-gutter: 1.2pt,
    align: (left + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top, right + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*配置*], [*num.trees*], [*mtry*], [*s.f*], [*Replace*], [*r.u.f.*], [*Min.*], [*1st Qu.*], [*Median*], [*Mean*], [*3rd Qu.*], [*Max.*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f, g, h, i, j, k, l)) => (a, b, c, d, e, f, g, h, i, j, k, l)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("8.7", [`ranger` 算法在默认（D）与调优（T）超参数下的比较。分类误差（MMCE）。竖线标出相应分布的分位数（0.25、0.5、0.75）。数值见表 8.9。], [#figph("8.7")])

用于复现该实验的相应 R 代码可在 code 文件夹中获得。可以加载结果文件，并可视化所得 MMCE 的小提琴图，如图 8.7 所示。可以看出，调优后的解在留出测试数据集 $(X, Y)^("test")$ 上提供了更好的 MMCE。

== 8.7　分析随机森林调优过程

为分析表 8.6 定义的 `ranger` 模型超参数之间的效应与交互作用，可以使用图 8.8 所示的简单回归树。

#fig("8.8", [回归树。案例研究 I。`ranger`。], [#figph("8.8")])

回归树支持以下观察：`sample.fraction`、`num.trees` 与 `respect.unordered.factors` 的超参数值对 MMCE 影响最大。

```r
##              sample.fraction num.trees respect.unordered.factors       mtry    replace
## 1             0.010297452     0.006007073                  0.0015083938 0.0013354262 0.00015087878
```

平行图可视化超参数之间的关系。SPOTMisc 函数 `ggparcoordPrepare` 提供了从函数 `spot` 返回的数据框 `result` 到包 GGally 的函数 `ggparcoord` 的接口。参数 `probs` 指定用于对结果值进行分类的分位数概率。在图 8.9 中，分位数概率设为 `c(0.25, 0.5, 0.75)`。指定三个值产生四个性能递增的类别，即第一类别（0–25%）包含较差结果，第二与第三类别（25–50% 与 50–75%）包含中等值，而最后类别（75–100%）包含最佳值。

除标记最佳配置外，也可以标记最差配置。

`spot` 运行的结果可以传给函数 `plotSenstivity`，后者生成如图 8.10 所示的敏感性图。使用 `plotSenstivity` 基本上可以生成两类敏感性图：使用参数 `type = "best"` 时，使用最佳超参数配置；或者使用 `type = "agg"`，在所有超参数设置范围内执行模拟。注意，第二种选择需要额外计算，并依赖模拟输出（通常是非确定性的）。第二种选择的输出如图 8.11 所示。

#fig("8.9", [`ranger` 超参数调优过程的平行图。展示 `num.trees`（x1）、`mtry`（x2）、`sample.fraction`（x3）、`replace`（x4）与 `respect.unordered.factors`（x5）。最佳配置为绿色。], [#figph("8.9")])

#fig("8.10", [敏感性图（最佳）。展示 `num.trees`（x1）、`mtry`（x2）、`sample.fraction`（x3）、`replace`（x4）与 `respect.unordered.factors`（x5）。], [#figph("8.10")])

#fig("8.11", [`ranger`：敏感性图（聚合）。展示 `num.trees`（x1）、`mtry`（x2）、`sample.fraction`（x3）、`replace`（x4）与 `respect.unordered.factors`（x5）。], [#figph("8.11")])

若使用参数 `type = "best"` 与 `type = "agg"` 的结果在定性上相似，则在本书余下部分只展示基于 `type = "best"` 的图。平行图也以类似方式处理。生成所有图的源代码均已提供。

SPOT 提供若干分析交互作用的工具。强烈推荐使用如图 8.12 所示的等高线图。

最后，可以拟合一个简单线性回归模型到数据。基于 SPOT 结果列表中的数据，把超参数 `replace` 与 `respect.unordered.factors` 转换为因子，并应用 R 函数 `lm`。摘要表如下所示。

#fig("8.12", [曲面图：x3（`sample.fraction`）对 x1（`num.trees`）作图。], [#figph("8.12")])

```r
##
## Call:
## lm(formula = y ~ ., data = df)
##
## Residuals:
##        Min         1Q     Median         3Q        Max
## -0.0122996 -0.0013971 -0.0000444  0.0014070  0.0162966
##
## Coefficients:
##                             Estimate Std. Error  t value Pr(>|t|)
## (Intercept)               1.991e-01  1.198e-03  166.275  < 2e-16 ***
## num.trees                -2.220e-03  1.052e-04  -21.115  < 2e-16 ***
## mtry                      3.907e-05  3.647e-05    1.071   0.2845
## sample.fraction           1.716e-02  1.038e-03   16.533  < 2e-16 ***
## replaceTRUE               1.431e-03  5.580e-04    2.564   0.0106 *
## respect.unordered.factorsTRUE -6.276e-03 6.378e-04 -9.840  < 2e-16 ***
## ---
## Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
##
## Residual standard error: 0.0026 on 576 degrees of freedom
## Multiple R-squared:  0.7682, Adjusted R-squared:  0.7662
## F-statistic: 381.7 on 5 and 576 DF,  p-value: < 2.2e-16
```

尽管该线性模型需要详细考察（需要进行设定偏误分析），它也与先前的观察一致：超参数 `sample.fraction`、`num.trees` 与 `respect.unordered.factors` 对损失函数有显著效应。

结果表明 `sample.fraction` 是主导超参数，其设置对 `ranger` 性能影响最大。例如，敏感性图 8.10 显示较小的 `sample.fraction` 值能改进性能；较大的值明显改进性能。回归树分析（见图 8.8）支持这一假设，因为 `sample.fraction` 是树的根节点，并推荐小于 0.48 的值。此外，回归树分析表明，如果 `num.trees` 大于等于 2，还可获得额外改进。平行图与曲面图也支持这些观察。线性模型可以类似方式解释。

== 8.8　严重性：验证结果

现在，让我们分析所取得性能改进的统计显著性。预实验运行的结果表明差异为 $overline(x) = 0.0057$。由于该值为正，我们暂且假定调优后的解更优。相应标准差为 $s_d = 0.0045$。基于式 (5.14)，取 $alpha = 0.05$、$beta = 0.2$、$delta = 0.005$，我们用 `getSampleSize` 函数确定完整实验所需的运行次数。

对相关差异 0.005，每个算法大约需要 10 次运行。由于我们评估了 30 次重复，现在可以评估严重性并分析通过调优 `ranger` 参数所取得的性能改进。

汇总结果统计量列于表 8.10。基于 $p$ 值的决策是拒绝原假设，即“调优后的参数设置提供显著性能改进（以 MMCE 计）”这一主张得到支持。效应量表明差异幅度较大。对所选 $delta = 0.005$，严重性值为 0.8，因此强烈支持拒绝 $H_0$ 的决策。严重性图如图 8.13 所示。严重性表明小于或等于 0.005 的性能差异得到良好支持。

#tab("8.10", [案例研究 I：结果分析。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([$p$-value], [Decision], [Power], [Cohen's $d$], [Hedge's $g$], [Severity]),
    ([0], [$H_0$ 被拒绝], [0.9999941], [1.0329001], [1.0194859], [$delta <= 0.005$ 得到良好支持]),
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

#fig("8.13", [调优随机森林。拒绝 $H_0$ 的严重性（红色）、功效（蓝色）与误差（灰色）。左：观测均值 $overline(x) = 0.0057$ 大于割点 $c_(1-alpha) = 0.0014$。右：声称真实差异与 0.005 一样大，得到严重性良好支持；但任何大于 0.005 的差异都不被严重性支持。], [#figph("8.13")])

== 8.9　总结与讨论

分析表明，超参数 `sample.fraction` 对算法性能影响最大。推荐的 `sample.fraction` 值为 0.1416，远小于 1。

本案例研究演示如何组合 R 包 `mlr` 与 SPOT 中的函数，执行结构良好的超参数调优与分析。通过 `maxTime` 指定时间预算，用户可以系统地改进超参数设置。在把 RF 等 ML 算法应用于复杂分类或回归问题之前，推荐使用 HPT。可以避免错误的超参数设置，并获得对 ML 算法行为的洞见。

== 8.10　程序代码

```r
library("SPOT")
library("SPOTMisc")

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

model <- "ranger"
cfg <- getMlConfig(
  target = target, model = model, data = dfCensus,
  task.type = task.type, nobs = nobs, nfactors = nfactors,
  nnumericals = nnumericals, cardinality = cardinality,
  data.seed = data.seed, prop = 2 / 3
)

task <- getMlrTask(
  dataset = dfCensus, task.type = "classif", data.seed = 1
)

nFeatures <- sum(task$task.desc$n.feat)
cfg <- getModelConf(
  task.type = task.type, model = model, nFeatures = nFeatures
)

rsmpl <- getMlrResample(
  task = task, dataset = dfCensus, data.seed = 1, prop = 2 / 3
)

timebudget <- 60 ## secs
timeout <- timebudget / 20

cfg <- append(cfg, list(
  task = task, resample = rsmpl
))

objf <- getObjf(
  config = cfg, timeout = timeout
)

result <- spot(
  x = NULL, fun = objf, lower = cfg$lower, upper = cfg$upper,
  control = list(
    types = cfg$type, time = list(maxTime = timebudget / 60),
    noise = TRUE, seedFun = 123,
    designControl = list(
      replicates = 2, size = length(cfg$lower)
    ),
    replicates = 2, funEvals = Inf,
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

#block(width: 100%, above: 1.2em, below: 0.6em, stroke: (top: 0.5pt + luma(170), bottom: 0.5pt + luma(170)), inset: (y: 6pt), {
  set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.35em)
  set text(size: 8.6pt, fill: luma(60))
  [开放获取 本章依据知识共享署名 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0/]）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供知识共享许可协议链接，并说明是否作了修改。]
  parbreak()
  [本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定条例许可或超出许可使用范围，则需直接向版权持有人取得许可。]
})
