#import "../template.typ": *


#counter("chap").update(17)
#counter(math.equation).update(0)
= 第 17 章　效应量计算和转换 <es-calc>

#fig-block((image("../figures/ch17_ch17-0002_effect_size_calculation.jpg", width: 100%),), none)

元分析师经常面临的一个问题是，无法从所有纳入的研究中提取合适的“原始”效应量数据。 #strong[meta] 包中的大多数函数，例如 `metacont` (第 4.2.2 节) 或 `metabin` (Risk & Odds Ratios)，只能在完整的原始效果大小数据可用时使用。

在实践中，这常常会导致困难。一些已发表的文章，尤其是较旧的文章，没有以允许提取所需（原始）效果大小数据的方式报告结果。经常会发现一项研究报告了 $t$ 检验、单向方差分析或 $χ^2$ 检验的结果，但没有报告我们进行荟萃分析所需的分组均值和标准差，或研究条件下的事件数量。

好消息是，我们有时可以将报告的信息#strong[转换]为所需的效果大小格式。这使得可以将受影响的研究纳入使用 `metagen` 的 #strong[预先计算] 数据 (第 4.2.1 节) 的荟萃分析中。例如，我们可以将双样本$t$检验的结果转换为标准化均值差及其标准误差，然后使用`metagen`对预先计算的SMD进行荟萃分析。 #strong[esc] 包@esc#h(0pt)提供了几个有用的函数，允许我们直接在#emph("R")中执行此类转换。


== 17.1　平均值和标准误差

当根据平均值和 #strong[标准误差] 计算 SMD 或 Hedges' $g$ 时，我们可以利用平均值的标准差定义为其标准误差这一事实，并“分解”样本量的平方根 @thalheimer2002calculate#h(0pt)：

$ "SD" ="SE"sqrt(n) $ <eq-esc1>

我们可以使用`esc_mean_se`函数计算SMD或Hedges的$g$。下面是一个示例：

#r-code("library(esc)\n\nesc_mean_se(grp1m = 8.5,   # mean of group 1\n            grp1se = 1.5,  # standard error of group 1\n            grp1n = 50,    # sample in group 1\n            grp2m = 11,    # mean of group 2\n            grp2se = 1.8,  # standard error of group 2\n            grp2n = 60,    # sample in group 2\n            es.type = \"d\") # convert to SMD; use \"g\" for Hedges' g")


== 17.2　回归系数

可以根据标准化或非标准化回归系数 @lipsey2001practical[附录 B]#h(0pt) 计算 SMD、Hedges' $g$ 或相关性 $r$。对于非标准化系数，我们可以使用#strong[esc]中的`esc_B`函数。这是一个例子：

#r-code("library(esc)\n\nesc_B(b = 3.3,       # unstandardized regression coefficient\n      sdy = 5,       # standard deviation of predicted variable y\n      grp1n = 100,   # sample size of the first group\n      grp2n = 150,   # sample size of the second group\n      es.type = \"d\") # convert to SMD; use \"g\" for Hedges' g")

#v(2.0mm)

#r-code("esc_B(b = 2.9,       # unstandardized regression coefficient\n      sdy = 4,       # standard deviation of the predicted variable y\n      grp1n = 50,    # sample size of the first group\n      grp2n = 50,    # sample size of the second group\n      es.type = \"r\") # convert to correlation")

#r-output("## Effect Size Calculation for Meta Analysis\n## \n##      Conversion: unstandardized regression coefficient \n##                  to effect size correlation\n##     Effect Size:   0.3611\n##  Standard Error:   0.1031\n##        Variance:   0.0106\n##        Lower CI:   0.1743\n##        Upper CI:   0.5229\n##          Weight:  94.0238\n##      Fisher's z:   0.3782\n##       Lower CIz:   0.1761\n##       Upper CIz:   0.5803")

#v(2.0mm)

标准化回归系数可以使用 `esc_beta` 进行转换。

#r-code("esc_beta(beta = 0.32,   # standardized regression coefficient\n         sdy = 5,       # standard deviation of the predicted variable y\n         grp1n = 100,   # sample size of the first group\n         grp2n = 150,   # sample size of the second group\n         es.type = \"d\") # convert to SMD; use \"g\" for Hedges' g")

#r-code("esc_beta(beta = 0.37,   # standardized regression coefficient\n         sdy = 4,       # standard deviation of predicted variable y\n         grp1n = 50,    # sample size of the first group\n         grp2n = 50,    # sample size of the second group\n         es.type = \"r\") # convert to correlation")

#r-output("## Effect Size Calculation for Meta Analysis\n## \n##      Conversion: standardized regression coefficient \n##                  to effect size correlation\n##     Effect Size:   0.3668\n##  Standard Error:   0.1033\n##        Variance:   0.0107\n##        Lower CI:   0.1803\n##        Upper CI:   0.5278\n##          Weight:  93.7884\n##      Fisher's z:   0.3847\n##       Lower CIz:   0.1823\n##       Upper CIz:   0.5871")

请注意，在荟萃分析中使用回归系数可能很棘手，因为我们假设所有研究中都使用了相同的模型。如果从多个回归模型中提取系数，这尤其成问题，因为研究可能控制了模型中的不同协变量，这意味着 $b$ 值不可直接比较。


== 17.3　相关性 <convert-corr>

对于#strong[相同]大小的组（$n_1=n_2$），我们可以使用以下公式从#strong[点双列]相关性@lipsey2001practical[第 3 章]#h(0pt)导出SMD。

$ r_(p b) = frac("SMD", sqrt("SMD"^2+4)) thin thin thin thin thin thin thin thin 
"SMD"=frac(2r_(p b), sqrt(1-r^2_(p b))) $ <eq-esc2>

对于 #strong[不相等] 大小的组，必须使用不同的公式 @aaron1998equating#h(0pt)：

$ r_(p b) &= frac("SMD", sqrt("SMD"^2+frac((N^2-2N), n_1n_2))) \ "SMD" &= frac(r_(p b), sqrt((1-r^2)(frac(n_1, N)×(1-frac(n_1, N))))) $ <eq-esc3>

要将$r_(p b)$转换为SMD或Hedges的$g$，我们可以使用`esc_rpb`函数。

#r-code("library(esc)\n\nesc_rpb(r = 0.25,      # point-biserial correlation\n        grp1n = 99,    # sample size of group 1\n        grp2n = 120,   # sample size of group 2\n        es.type = \"d\") # convert to SMD; use \"g\" for Hedges' g")


== 17.4　单向方差分析

我们还可以从具有#strong[两个]组的单向方差分析的 $F$ 值导出 SMD。可以通过查看#strong[自由度]来识别此类方差分析。在包含两组的单向方差分析中，自由度应始终从 1 开始（例如 $F_("1,147")$=5.31）。

用于转换的公式如下所示[基于\@rosnow1996computing； \@rosnow2000对比；参见\@thalheimer2002calculate]：

$ "SMD" = sqrt(F(frac(n_1+n_2, n_1 n_2))(frac(n_1+n_2, n_1+n_2-2))) $ <eq-esc4>

要根据 $F$ 值计算 SMD 或 Hedges $g$，我们可以使用 `esc_f` 函数。下面是一个示例：

#r-code("esc_f(f = 5.04,      # F value of the one-way anova\n      grp1n = 519,   # sample size of group 1 \n      grp2n = 528,   # sample size of group 2\n      es.type = \"g\") # convert to Hedges' g; use \"d\" for SMD")


== 17.5　两个样本 $t$-检验

表示为标准化均值差的效应大小也可以从#strong[独立]两个样本 $t$-检验值导出，使用以下公式 @rosnow2000contrasts#h(0pt)；@thalheimer2002calculate#h(0pt)：

$ "SMD" = frac(t(n_1+n_2), sqrt((n_1+n_2-2)(n_1n_2))) $ <eq-esc5>

在 #emph[R] 中，我们可以使用 `esc_t` 函数从 $t$ 值计算 SMD 或 Hedges' `g`。这是一个示例：

#r-code("esc_t(t = 3.3,     # t-value \n      grp1n = 100, # sample size of group1\n      grp2n = 150, # sample size of group 2\n      es.type=\"d\") # convert to SMD; use \"g\" for Hedges' g")


== 17.6　$p$-值

有时，研究仅报告效应大小（例如 Cohen 的 $d$ 值）、该效应的 $p$ 值，仅此而已。然而，为了汇总荟萃分析的结果，我们需要测量效应大小的#strong[精度]，最好是标准误差。

在这种情况下，我们必须根据效应大小的 $p$ 值估计标准误差。使用 Altman 和 Bland @altman2011obtain#h(0pt) 的公式，基于#strong[差异]（即 SMD）或#strong[比率]（即风险或比值比）的效应大小是可能的。这些公式在#emph("R")中的`se.from.p`函数中实现。

#callout("boxdmetar", [#strong[“se.from.p”函数]])[
#v(4.0mm)

`se.from.p` 函数包含在 #strong[dmetar] 包中。一旦 #strong[dmetar] 安装并加载到您的计算机上，该功能就可以使用了。如果您#strong[没有]安装#strong[dmetar]，请按照以下说明操作：

+ #link("https://raw.githubusercontent.com/MathiasHarrer/dmetar/master/R/SE_from_p.R")[在线]访问该函数的源代码。
+ 让 #emph[R] 通过将整个源代码复制并粘贴到控制台（R Studio 的左下窗格）中来“学习”该函数，然后按“Enter”。
]

假设一项涉及 $N=$ 71 名参与者的研究，报告效果大小为 $d=$ 0.71，其中 $p=$ 0.013，我们可以这样计算标准误差：

#r-code("library(dmetar)\n\nse.from.p(0.71,\n          p = 0.013,\n          N = 71,\n          effect.size.type = \"difference\")")

#r-output("##   EffectSize StandardError StandardDeviation  LLCI  ULCI\n## 1       0.71         0.286             2.410 0.149 1.270")

#v(2.0mm)

对于 $N=$ 200 名参与者的研究，报告效果大小为 OR = 0.91，$p=$ 0.38，标准误差计算方式如下：

#r-code("library(magrittr) # for pipe\n\nse.from.p(0.91, p = 0.38, N = 200,\n          effect.size.type = \"ratio\") %>% t()")

#r-output("##                        [,1]\n## logEffectSize        -0.094\n## logStandardError      0.105\n## logStandardDeviation  1.498\n## logLLCI              -0.302\n## logULCI               0.113\n## EffectSize            0.910\n## LLCI                  0.739\n## ULCI                  1.120")

当 `effect.size.type = "ratio"` 时，该函数还会自动计算 #strong[对数转换] 效应大小和标准误差，这是使用 `metagen` 函数 (第 4.2.1 节) 所需的。


== 17.7　$χ^2$ 测试

要将 $χ^2$ 统计量转换为优势比，可以使用 `esc_chisq` 函数（假设 d.f. = 1；例如 $χ^2_1$ = 8.7）。下面是一个示例：

#r-code("esc_chisq(chisq = 7.9,        # chi-squared value\n          totaln = 100,       # total sample size\n          es.type = \"cox.or\") # convert to odds ratio")


== 17.8　处理 <nnt>

所需的数量 从实际角度来看，效应大小（例如 Cohen 的 $d$ 或 Hedges 的 $g$）通常很难解释。想象一下，我们在荟萃分析中发现$g=$ 0.35 的干预效果。我们如何向患者、政府官员、医疗专业人员或其他利益相关者传达这种效应#strong[意味着什么]？

为了让其他人更容易理解结果，荟萃分析还经常报告#strong[需要治疗的人数] (NNT)。这种测量最常用于医学研究。它表示有多少额外的患者必须接受正在研究的治疗，以#strong[预防]一种额外的#strong[负面事件]（例如复发）或#strong[实现]一种额外的#strong[积极]事件（例如症状缓解、缓解）。例如，如果 NNT = 3，我们可以说必须有 3 个人接受治疗，才能避免增加 1 例复发病例；或者必须对三名患者进行治疗才能获得另一例可靠的症状缓解，具体取决于研究问题。

当我们处理二元效应量数据时，NNT 的计算相对容易。公式如下：

$ "NNT" = (p_(e_("treat"))-p_(e_("control")))^(-1) $ <eq-esc6>

在该公式中，$p_(e_("treat"))$ 和$p_(e_("control"))$ 分别是治疗组和对照组中经历过该事件的参与者的比例。这些比例与用于计算风险比（Risk Ratio）的“风险”相同，也称为#strong[实验组事件率]（EER）和#strong[对照组事件率]（CER）。根据其公式，NTT 也可以描述为（绝对）风险差的倒数。

将标准化均值差或 Hedges 的 $g$ 转换为 NNT 更为复杂。常用的方法有两种：

- #strong[Kraemer 和 Kupfer] @kraemer2006size#h(0pt) 的方法，根据#strong[曲线下面积] (AUC) 计算 NNT，定义为治疗组患者的结果优于对照组患者的概率。此方法允许直接从 SMD 或 $g$ 计算 NNT，无需任何额外信息。
- #strong[Furukawa 和 Leucht] 的方法使用 CER 或其合理估计来计算 SMD 的 NNT 值。与 Kraemer & Kupfer 方法@furukawa2011obtain#h(0pt) 相比，Furukawa 方法在估计真实 NNT 值方面已被证明更为优越。如果我们能够对 CER 做出合理的估计，那么古河方法应该始终是首选。

当我们使用风险或比值比作为效果大小度量时，可以使用 `nnt` 函数直接从 #strong[meta] 对象计算 NNT。使用 `metabin` (Risk & Odds Ratios) 运行元分析后，我们只需将结果插入 `nnt` 函数即可。下面是一个示例：

#r-code("library(meta)\ndata(Olkin1995)\n\n# Run meta-analysis with binary effect size data\nm.b <- metabin(ev.exp, n.exp, ev.cont, n.cont, \n               data = Olkin1995,\n               sm = \"RR\")\nnnt(m.b)")

#v(2.0mm)

`nnt` 函数提供了处理不同假定 CER 所需的数字。这三行显示了我们数据集中的最小、平均和最大 CER 的结果。平均 CER 估计值是通常报告的“典型”NNT。

也可以将 `nnt` 与 `metagen` 模型一起使用，只要汇总度量 `sm` 是 `"RR"` 或 `"OR"`。对于此类模型，我们还需要在`nnt`的`p.c`参数中指定假定的CER。以下是使用我们在 Pooling Pre-Calculated Binary Effect Sizes 中创建的 `m.gen_bin` 元分析对象的示例：

#r-code("# Also show fixed-effect model results\nm.gen_bin <- update(m.gen_bin, fixed = TRUE)\n\nnnt(m.gen_bin, \n    p.c = 0.1) # Use a CER of 0.1")

#v(4.0mm)

标准化均值差或 Hedges 的 $g$ 可以使用 #strong[dmetar] 中的 `NNT` 函数转换为 NNT。

#callout("boxdmetar", [#strong[“NNT”函数]])[
#v(4.0mm)

如果您#strong[没有]安装#strong[dmetar]，请按照以下说明操作：

#v(2.0mm)

+ #link("https://raw.githubusercontent.com/MathiasHarrer/dmetar/master/R/NNT.R")[在线] 访问`NNT` 函数的源代码。
+ 让 #emph[R] 通过将整个源代码复制并粘贴到控制台（R Studio 的左下窗格）中来“学习”该函数，然后按“Enter”。
]

要使用 Kraemer & Kupfer 方法，我们只需为 `NNT` 函数提供效应大小（SMD 或 $g$）。一旦提供 `CER` 值，就会自动使用古河方法。

#r-code("NNT(d = 0.245)\n\nNNT(d = 0.245, CER = 0.35)")

#callout("boximportant", [#strong[需要谨慎对待的数字：对 NNT 的批评]])[
#v(2.0mm)

虽然使用 NNT 来传达临床试验结果很常见，但并非没有争议。批评包括外行人经常误解它[尽管据称它是其他效果大小测量的“直观”替代方案，\@christensen2006number]；研究人员经常错误地计算 NNT @mendes2017number#h(0pt)。

#v(2.0mm)

此外，无法计算 NNT 的可靠标准误差（和置信区间），这意味着它们不能用于荟萃分析@hutton2010misleading#h(0pt)。只有在使用另一种效果大小测量进行合并后才能将结果转换为 NNT。
]


== 17.9　多臂研究 <pool-groups>

为了避免分析单位误差 (第 3.5.2 节)，有时需要在计算（标准化）均值差之前汇集两个或多个试验臂的平均值和标准差。为了汇集两组的连续效应大小数据，我们可以使用以下方程：

$ n_("pooled") &= n_1 + n_2 \ m_("pooled") &= frac(n_1m_1+n_2m_2, n_1+n_2) \ "SD"_("pooled") &= sqrt(frac((n_1-1)"SD"^(2)_(1)+ (n_2-1)"SD"^(2)_(2)+frac(n_1n_2, n_1+n_2)(m^(2)_1+m^(2)_2-2m_1m_2), n_1+n_2-1)) $

我们可以使用 `pool.groups` 函数在 #emph[R] 中应用此公式。

#callout("boxdmetar", [#strong[“pool.groups”函数]])[
#v(4.0mm)

`pool.groups` 函数包含在 #strong[dmetar] 包中。一旦 #strong[dmetar] 安装并加载到您的计算机上，该功能就可以使用了。如果您#strong[没有]安装#strong[dmetar]，请按照以下说明操作：

+ #link("https://raw.githubusercontent.com/MathiasHarrer/dmetar/master/R/pool.groups.R")[在线]访问该函数的源代码。
+ 让 #emph[R] 通过将整个源代码复制并粘贴到控制台（R Studio 的左下窗格）中来“学习”该函数，然后按“Enter”。
]

这是一个示例：

#r-code("library(dmetar)\n\npool.groups(n1 = 50,   # sample size group 1\n            n2 = 50,   # sample size group 2\n            m1 = 3.5,  # mean group 1\n            m2 = 4,    # mean group 2\n            sd1 = 3,   # sd group 1\n            sd2 = 3.8) # sd group2")


== 17.10　效应大小的聚合 <aggregate-es>

#strong[metafor] 中的 `aggregate` 函数可用于将多个相关的、#strong[预先计算的效应大小]聚合为一个估计值，例如，因为它们是同一研究或集群的一部分。这是避免#strong[分析单位错误]（参见第 3.5.2 节）的一种方法，但要求我们假设研究内相关性的值，该值通常是未知的。处理效应大小依赖性的另一种（通常是更好的）方法是（相关的）分层模型，如第 10 章所示。

在这个例子中，我们聚合了`Chernobyl`数据集的效应大小（参见第 10.2 节），这样每项研究只提供一种效应大小：

#r-code("library(metafor)\nlibrary(dmetar)\ndata(\"Chernobyl\")\n\n# Convert 'Chernobyl' data to 'escalc' object\nChernobyl <- escalc(yi = z,           # Effect size\n                    sei = se.z,       # Standard error\n                    data = Chernobyl)\n\n# Aggregate effect sizes on study level\n# We assume a correlation of rho=0.6\nChernobyl.agg <- aggregate(Chernobyl, \n                           cluster = author,\n                           rho = 0.6)\n\n# Show aggregated results\nChernobyl.agg[,c(\"author\", \"yi\", \"vi\")]")

#r-output("##                       author     yi     vi \n## 1 Aghajanyan & Suskov (2009) 0.2415 0.0079 \n## 2     Alexanin et al. (2010) 1.3659 0.0012 \n## 3             Bochkov (1993) 0.2081 0.0014 \n## 4      Dubrova et al. (1996) 0.3068 0.0132 \n## 5      Dubrova et al. (1997) 0.4453 0.0110\n## [...]")

请注意，`aggregate` 返回聚合效应大小 `yi` 及其#emph[方差] `vi`，其平方根是标准误差。

#align(right)[#text(fill: accent)[■]]
