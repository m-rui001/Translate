#import "../template.typ": *

#chapter-head(5, "充分利用调查数据：多层次回归与事后分层",
  "Getting the Most Out of Surveys: Multilevel Regression and Poststratification",
  "Joseph T. Ornstein")

#abstract-box[
  好的因果推断需要好的测量；即便是设计最周密的研究，也可能被噪声数据带偏。由于政策学者常常把公众舆论作为关键的因变量或自变量，仔细关注调查中测量误差的来源，是探测因果关系的重要一步。本章介绍多层次回归与事后分层（MRP）——一种调整公众舆论估计以考虑调查样本与所关注总体之间观测不平衡的方法。本章涵盖 MRP 的历史、近期进展、带代码的示例分析，并以对该方法最佳实践与局限的讨论作结。
]

#objective-box(items: (
  [解释 MRP 的动机以及适合实施它的情境。],
  [描述生成 MRP 估计的两个步骤：模型拟合与事后分层。],
  [通过改编所提供的示例代码生成 MRP 估计。],
  [在适当之处实施更精细的 MRP 变体，包括堆叠回归与事后分层（SRP）或多层次回归与合成事后分层（MrsP）。],
))

#sec[5.1　引言]

你正在读的这本书是社会科学“可信性革命”的一个见证（Angrist & Pischke, 2010）——一场跨越多个学科、旨在发展可信的基于设计的因果推断路径的广泛努力。这场革命对经验社会科学的影响怎么强调都不为过，而政策制定者越来越重视以好的研究设计为政策提供信息，也是一个可喜的趋势。

但正如实验心理学中持续进行的可重复性危机所表明的（Button et al., 2013），仅靠好的研究设计不足以产生好的科学。毕竟，双盲随机对照试验是可信因果推断的“黄金标准”，但小样本量与有噪声的测量造成了这样一种局面：许多已发表的效应估计在进一步审视后无法复现（Loken & Gelman, 2017）。要自信地探测因果关系，既需要好的研究设计，也需要好的测量。

政策研究者常常对某个问题上的公众舆论感兴趣，无论作为自变量还是因变量。但我们用来测量公众舆论的调查常常在某个重要方面不具代表性。也许其受访者来自便利样本（Wang et al., 2015），或者无应答偏误使本来随机的样本发生偏斜。又或者数据代表了某个更大总体（即全国随机样本），但观测太少，无法对感兴趣的某个子组作出推断。即便是最大的美国公众舆论调查，也没有足够多的受访者来对州或市镇等较低层级政治实体作出可靠推断。从低频观测中得出的结论——即便是在大样本调查中——也可能极具误导性（Ansolabehere et al., 2015）。

这给研究者提出了一个挑战：如何取不具代表性的调查数据并加以调整，使其对我们的特定研究问题有用。在本章中，我将展示一种名为多层次回归与事后分层（MRP）的方法。使用这一方法，研究者首先构建一个公众舆论模型（多层次回归），然后根据所关注总体的观测特征重新加权模型的预测（事后分层）。在以下各节中，我将详细描述这一方法，并附上 R 统计语言的复现代码。

正如我们将看到的，MRP 估计的准确性关键取决于第一阶段模型是否作出好的样本外预测。最好的第一阶段模型是正则化的（Gelman, 2018），以避免对调查数据的过度拟合与欠拟合。带组水平预测变量的正则化集成模型（Ornstein, 2020）往往产生最佳估计，特别是在大型调查数据集上训练时。

#sec[5.2　它如何运作]

MRP 最早由 Gelman 与 Little（1997）引入，在随后几十年中，它帮助处理了政治学中多样化的研究问题。从使用不具代表性的调查数据生成选举预测（Wang et al., 2015），到评估州（Lax & Phillips, 2012）与地方（Tausanovitch & Warshaw, 2014）政策制定者对其选民政策偏好的回应性。

为展示该方法如何运作，下一节将引入一个取自合作选举研究（Cooperative Election Study; Schaffner et al., 2021）的工作示例，这是一项针对美国选民、受访者超过 50,000 人的研究。该研究 2020 年波次包含一个问题，询问受访者是否支持一项“把街头警察数量减少 10%，并增加其他公共服务资金”的政策。由于警察改革是美国地方政府拥有相当大自主权的一个政策问题，了解这一议题上的意见如何因地而异将很有用，而不必在每个地区分别开展昂贵调查。

问题在于，即便是像 CES 这样大的调查，在某些感兴趣的小区域中受访者也相对较少。例如，如果我们想知道底特律选民对警察改革的看法，一项从全美随机抽取 50,000 人的调查平均只会包含 100 名底特律人。来自如此小样本的估计不会很精确。更重要的是，这 100 人不太可能代表底特律总体，因为该调查设计为在全美范围内具有代表性。

MRP 路径的核心洞见是：我们可以使用来自相似地区（例如克利夫兰、芝加哥或匹兹堡）的相似受访者，来改进我们对底特律公众舆论的推断。我们这样做的方式是：首先使用调查数据集中个体层面预测变量（例如种族、年龄、性别、教育）与组层面预测变量（例如收入中位数、人口密度）拟合一个公众舆论统计模型。然后，我们重新加权模型的预测，使其与底特律的观测人口特征与特征相匹配。这样，我们就能从调查所包含的信息中获得最大收益，并对底特律居民的想法产生比仅靠底特律小样本所能产生的更好的估计。

#sec[5.3　工作示例]

为帮助展示这一过程，我们将从 CES 调查中抽取一个小的随机样本，并仅使用该样本尝试估计美国各州在警察改革上的州级公众舆论。这样，我们就可以评估 MRP 估计的准确性，并探索对该方法的各种细化如何改进预测准确性。这一路径呼应 Buttice 与 Highton（2013），他们使用来自美国大规模选民调查的分解回应作为目标估计量来评估 MRP 的表现。合作选举研究数据可在此处获取，我们将使用由 R/cleanup-ces-2020.R 脚本创建的整理版数据集。#footnote[所有复现代码与数据可在公共仓库获取（https://github.com/joeornstein/mrp-chapter）。全文中，我将使用“tidyverse”（Wickham et al., 2019）的 R 函数使代码更易读。]

```r
library(tidyverse)
library(ggrepel)

load('data/CES-2020.RData')
```

这一整理版数据只包含受访者至少 500 人的 33 个州。首先，让我们按州绘出支持“取消资助”警察#footnote[显然这个说法对不同的人意味着不同的事情。在本例中，我们沿用 CES 提出的政策：把警察人员减少 10%，并将这些支出转用于其他优先事项。]的 CES 受访者百分比。

```r
truth <- ces %>%
    group_by(abb) %>%
    summarize(truth = mean(defund_police))

truth %>%
    mutate(abb = fct_reorder(abb, truth)) %>%
    ggplot(mapping = aes(x=truth, y=abb)) +
    geom_point(alpha = 0.7) +
    labs(x = 'Percent Who Support Police Reform Policy',
         y = 'State') +
    theme_minimal()
```

俄勒冈是唯一一个多数受访者支持这一政策提案的州。请注意，图 5.1 很可能高估了支持此类政策的总人口百分比，因为自我认同的民主党人在 CES 样本中过度代表。但尽管如此，这些总体层面参数将成为评估 MRP 估计表现的有用目标。

#fig("5.1", [各州支持减少警察预算的 CES 受访者百分比。这些是我们的目标估计量。], image("../figures/fig_5_1.svg", width: 78%), width: 84%)

#subsec[5.3.1　抽取样本]

假设我们无法访问整个 CES 数据集，而只能访问 1,000 名受访者的随机样本。我们在估计那些州级均值方面能做得有多好？

```r
# 抽取样本
sample_data <- ces %>%
     slice_sample(n = 1000)

sample_summary <- sample_data %>%
     group_by(abb) %>%
     summarize(estimate = mean(defund_police),
                num = n())

sample_summary

## # A tibble: 33 x 3
##      abb     estimate     num
##      <chr>      <dbl> <int>
##    1 AL         0.55      20
##    2 AR         0           4
##    3 AZ         0.438     16
##    4 CA         0.435     85
##    5 CO         0.478     23
##    6 CT        0.375        8
##     7 FL       0.402      87
##    8 GA       0.346     26
##    9 IA       0.308     13
## 10 IL           0.28       50
## # ... with 23 more rows
```

在只有 1,000 名受访者的样本中，有几个州的受访者非常少（或没有）。例如注意，这一样本只包含四名阿肯色州受访者，其中零人支持减少警察预算。简单地分解并取样本均值不太可能产生好的估计，正如把这些样本均值与真值相比较所看到的那样（图 5.2）。

#fig("5.2", [来自分解样本数据的估计。], image("../figures/fig_5_2.svg", width: 78%), width: 84%)

```r
# 一个把州级估计与真值对照绘图的函数
compare_to_truth <- function(estimates, truth){

  d <- left_join(estimates, truth, by = 'abb')

  ggplot(data = d,
         mapping = aes(x=estimate,
                       y=truth,
                       label=abb)) +
    geom_point(alpha = 0.5) +
    geom_text_repel() +
    theme_minimal() +
    geom_abline(intercept = 0, slope = 1, linetype = 'dashed') +
    labs(x = 'Estimate',
         y = 'Truth',
         caption = paste0('Correlation = ', round(cor(d$estimate, d$truth), 2),
                          ', Mean Absolute Error = ', round(mean(abs(d$estimate - d$truth)), 3)))
}

compare_to_truth(sample_summary, truth)
```

这些显然是对州级公众舆论的糟糕估计。来自阿肯色州的四名受访者根本不能给我们足够的信息来充分测量该州的公众舆论。但 MRP 背后的关键洞见之一是：阿肯色州的受访者并不是唯一能给我们关于阿肯色州信息的受访者！例如，密苏里州还有其他在其观测特征上与阿肯色州居民相似的受访者。如果我们能利用整个调查样本确定预测对警察改革支持的特征，那么我们就可以把这些预测——结合关于阿肯色人的入口学信息——用于生成更好的估计。诀窍本质上是：我们对阿肯色州的估计将从其他州的相似受访者那里借用信息。

该方法分三步进行。

#subsubsec[5.3.1.1　步骤 1：拟合模型]

首先，我们使用调查受访者的观测特征作为预测变量，拟合一个结果模型。为作演示，让我们拟合一个简单的逻辑回归模型，只包含四个人口学预测变量：性别、教育、种族与年龄。

```r
model <- glm(defund_police ~
               gender + educ + race + age,
             data = sample_data,
             family = 'binomial')
```

#subsubsec[5.3.1.2　步骤 2：构造事后分层框]

事后分层阶段要求研究者知道（或估计）预测变量在每个州中的联合频率分布。这一信息存储在一个“事后分层框”中，这是一个矩阵，其中每一行是特征的一个唯一组合，以及该组合的观测频率。通常，人们从人口普查微观数据中构造这一频率分布（Lax & Phillips, 2009）。为作演示，我将直接从 CES 计算它。

```r
psframe <- ces %>%
     count(abb, gender, educ, race, age)

head(psframe)

## # A tibble: 6 x 6
##      abb   gender educ     race     age      n
##     <chr> <chr>    <chr>   <chr> <dbl> <int>
## 1 AL       Female 2_year Black       26      1
## 2 AL       Female 2_year Black       27      2
## 3 AL       Female 2_year Black       29      1
## 4 AL       Female 2_year Black       31      1
## 5 AL       Female 2_year Black       34      2
## 6 AL       Female 2_year Black       35      2
```

#subsubsec[5.3.1.3　步骤 3：预测与事后分层]

有了模型与事后分层框，最后一步是生成公众舆论的频率加权预测。对事后分层框中的每个单元格，附加模型预测的支持取消警察资助的概率。

```r
psframe$predicted_probability <- predict(model, psframe, type = 'response')
```

然后，事后分层估计就是这些预测的频率加权均值。

```r
poststratified_estimates <- psframe %>%
     group_by(abb) %>%
     summarize(estimate = weighted.mean(predicted_probability, n))
```

让我们看看这些估计与已知值相比如何（图 5.3）。

```r
compare_to_truth(poststratified_estimates, truth)
```

这些估计虽然与真值的相关仍不完美，但比之前来自分解的估计好得多。特别要注意，阿肯色州的估计从 0% 上升到大约 39%，反映了利用比样本中四名阿肯色人所能提供的信息更多的信息所带来的显著改进。

#fig("5.3", [来自完全合并模型的欠拟合 MRP 估计。], image("../figures/fig_5_3.svg", width: 78%), width: 84%)

但我们仍然可以做得更好。在以下各节中，我将展示对第一阶段模型的逐次改进如何产生更可靠的事后分层估计。

#subsec[5.3.2　当心过度拟合]

社会科学家构建模型时的一种常见本能是采取“厨房水槽”路径，纳入尽可能多的解释变量（Achen, 2005）。当目标是样本外预测准确性时，这适得其反。为作说明，让我们估计一个为每个州设置单独截距项的模型——一个“固定效应”模型。因为我们的样本包含若干观测非常少的州，这些州特定截距将对抽样变异性过度拟合（图 5.4）。

#fig("5.4", [来自固定效应模型的过度拟合 MRP 估计。], image("../figures/fig_5_4.svg", width: 78%), width: 84%)

```r
# 拟合模型
model2 <- glm(defund_police ~
                 gender + educ + race + age +
                   abb,
               data = sample_data,
               family = 'binomial')

# 构造事后分层框
psframe <- ces %>%
    count(abb, gender, educ, race, age)

# 作出预测
psframe$predicted_probability <- predict(model2, psframe, type = 'response')

# 事后分层
poststratified_estimates <- psframe %>%
    group_by(abb) %>%
    summarize(estimate = weighted.mean(predicted_probability, n))

compare_to_truth(poststratified_estimates, truth)
```

这些事后分层估计的表现与图 5.2 中分解估计差不多。因为每个州的截距是分别估计的，过度拟合模型放弃了“部分合并”（Park et al., 2004）的优势，即从其他州受访者借用信息。注意阿肯色州的估计再次为 0%。

#subsec[5.3.3　部分合并]

更好的路径是估计一个多层次模型（也称为“变截距”或“随机效应”模型），纳入组层面协变量。在下面的模型中，我按美国人口普查分区估计变截距，并纳入该州 2020 年民主党得票率作为协变量。结果相比图 5.3 有明显改进（特别是俄勒冈、华盛顿与加利福尼亚等西海岸州）（图 5.5）。

#fig("5.5", [来自部分合并模型的 MRP 估计。], image("../figures/fig_5_5.svg", width: 78%), width: 84%)

```r
library(lme4)

# 拟合模型
model3 <- glmer(defund_police ~       gender + educ + race + age +
                   (1 + biden_vote_share | division),
                data = sample_data,
                family = 'binomial')

# 构造事后分层框
psframe <- ces %>%
    count(abb, gender, educ, race, age, division, biden_vote_share)

# 作出预测
psframe$predicted_probability <- predict(model3, psframe, type = 'response')

# 事后分层
poststratified_estimates <- psframe %>%
    group_by(abb) %>%
    summarize(estimate = weighted.mean(predicted_probability, n))

compare_to_truth(poststratified_estimates, truth)
```

#subsec[5.3.4　样本量至关重要]

MRP 的表现在很大程度上取决于研究者调查样本的质量与规模。到目前为止，我们一直在使用 1,000 名受访者的随机样本，尽管所得估计比原始样本均值更好，但其表现多少有些令人失望。假设我们有一个 5,000 名受访者的样本（图 5.6）。

```r
sample_data <- ces %>%
  slice_sample(n = 5000)

# 拟合模型
model3 <- glmer(defund_police ~        gender + educ + race + age +
                   (1 + biden_vote_share | division),
                data = sample_data,
                family = 'binomial')

# 构造事后分层框
psframe <- ces %>%
  count(abb, gender, educ, race, age, division, biden_vote_share)

# 作出预测
psframe$predicted_probability <- predict(model3, psframe, type = 'response')

# 事后分层
poststratified_estimates <- psframe %>%
  group_by(abb) %>%
  summarize(estimate = weighted.mean(predicted_probability, n))

compare_to_truth(poststratified_estimates, truth)
```

#fig("5.6", [调查样本为 5,000 人时的事后分层估计。], image("../figures/fig_5_6.svg", width: 78%), width: 84%)

现在 MRP 真正大放异彩了。有了更多观测，第一阶段模型能更好地预测样本外受访者的意见，从而大幅改善事后分层估计。

#subsec[5.3.5　堆叠回归与事后分层（SRP）]

归根结底，一个人事后分层估计的准确性取决于第一阶段模型的样本外预测表现。正如我们在上文所看到的，挑战在于在过度拟合与欠拟合之间穿针引线。若干近期论文（Bisbee, 2019; Broniecki et al., 2022; Ornstein, 2020）表明，机器学习方法有助于自动化这一过程，特别是在大型调查样本上。

在下面的代码中，我将展示模型集成——使用同一组预测变量但用不同方法把它们组合成预测——如何能产生优于单个多层次回归模型的表现。具体而言，我将拟合一个“堆叠回归”（Breiman, 1996），它基于多个模型的加权平均作出预测，权重由交叉验证预测表现分配（van der Laan et al., 2007）。关于集成模型的文献很广泛，但作为好的切入点，我推荐 Breiman（1996）、Breiman（2001）与 Montgomery 等人（2012）（图 5.7）。

#fig("5.7", [来自集成第一阶段模型的估计。], image("../figures/fig_5_7.svg", width: 78%), width: 84%)

```r
# 构造事后分层框
psframe <- ces %>%
  count(abb, gender, educ, race, age, division, biden_vote_share)

# 拟合模型（随机森林与逻辑回归的集成）
library(SuperLearner)

SL.library <- c("SL.ranger", "SL.glm")

X <- sample_data %>%
  select(gender, educ, race, age, division, biden_vote_share)

newX <- psframe %>%
  select(gender, educ, race, age, division, biden_vote_share)

sl <- SuperLearner(Y = sample_data$defund_police,
                   X = X,
                   newX = newX,
                   family = binomial(),
                   SL.library = SL.library, verbose = FALSE)

# 作出预测
psframe$predicted_probability <- sl$SL.predict

# 事后分层
poststratified_estimates <- psframe %>%
  group_by(abb) %>%
  summarize(estimate = weighted.mean(predicted_probability, n))

compare_to_truth(poststratified_estimates, truth)
```

图 5.7 中的表现提升反映了对公众舆论预测变量中“深层交互”建模所带来的改进（Ghitza & Gelman, 2013）。例如，如果收入在某些州能更好地预测党派性而在其他州不能（Gelman et al., 2007），那么捕捉这种调节效应的模型将比不捕捉的模型产生更好的事后分层估计。像随机森林（Breiman, 2001）这样的机器学习技术对于自动探测与表示此类深层交互特别有用，而堆叠回归与事后分层（SRP）在模拟中往往优于 MRP，特别是对于大样本量的训练数据（Ornstein, 2020）。

#subsec[5.3.6　合成事后分层]

研究者很少能获得个体层面协变量的完整联合分布。这可能造成限制，因为可能有一个变量想纳入第一阶段模型，却因不在事后分层框中而无法纳入。Leemann 与 Wasserfallen（2017）提出了 MRP 的一种扩展，他们（令人愉快地）称之为“多层次回归与合成事后分层”（MrsP）。在缺乏用于事后分层的协变量完整联合分布时，人们可以通过假定额外协变量彼此统计独立来构造一个合成事后分层框。只要第一阶段模型是线性可加的，这一路径就能产生与知道真实联合分布相同的预测！#footnote[数学证明见 Ornstein（2020）附录 A。] 即便第一阶段模型不是线性可加的，模拟也表明来自额外预测变量的表现改进往往超过事后分层阶段引入的误差。

以下是一些我们可能想纳入警察改革模型中的 CES 协变量：

#bullet-list((
  [宗教对受访者有多重要？],
  [受访者住在城市、乡村还是郊区？],
  [受访者本人或受访者家庭成员是否是退伍军人？],
  [受访者拥有还是租住房屋？],
  [受访者是否是 18 岁以下儿童的父母或监护人？],
))

这些变量很可能是关于警察改革意见的有用预测变量，纳入它们可以改进第一阶段模型。但并没有（据我所知）哪个数据集能让我们计算每个变量在州层面的联合概率分布。相反，我们通常只知道每个协变量的边缘分布（例如，一个州居民中军人家庭的百分比或住在城市地区的百分比）。因此，合成事后分层方法可能被证明是有帮助的。

为创建合成事后分层框，我们创建一组边缘概率分布并把它们相乘。#footnote[SRP 包包含一个用于此操作的便利函数（更多信息见其 vignette）。]

```r
# 拟合模型
model4 <- glmer(defund_police ~     gender + educ + race + age +
                     pew_religimp + homeowner + urban +
                     parent + military_household +
                     (1 + biden_vote_share | division),
                 data = sample_data,
                 family = 'binomial')

# 构造事后分层框
psframe <- ces %>%
  count(abb, gender, educ, race, age,
        division, biden_vote_share) %>%
  # 把频率转换为概率
  group_by(abb) %>%
  mutate(prob = n/sum(n))

# 为每个新变量寻找边缘分布
marginal_pew_religimp <- ces %>%
  count(abb, pew_religimp) %>%
  group_by(abb) %>%
  mutate(marginal_pew_religimp = n/sum(n))

marginal_homeowner <- ces %>%
  count(abb, homeowner) %>%
  group_by(abb) %>%
  mutate(marginal_homeowner = n/sum(n))

marginal_urban <- ces %>%
  count(abb, urban) %>%
  group_by(abb) %>%
  mutate(marginal_urban = n/sum(n))

marginal_parent <- ces %>%
  count(abb, parent) %>%
  group_by(abb) %>%
  mutate(marginal_parent = n/sum(n))

marginal_military_household <- ces %>%
  count(abb, military_household) %>%
  group_by(abb) %>%
  mutate(marginal_military_household = n/sum(n))

# 把边缘分布合并在一起
synthetic_psframe <- psframe %>%
    left_join(marginal_pew_religimp, by = 'abb') %>%
    left_join(marginal_homeowner, by = 'abb') %>%
    left_join(marginal_urban, by = 'abb') %>%
    left_join(marginal_parent, by = 'abb') %>%
    left_join(marginal_military_household, by = 'abb') %>%
    # 并相乘
    mutate(prob = prob * marginal_pew_religimp *
             marginal_homeowner * marginal_urban *
             marginal_parent * marginal_military_household)
```

然后，使用合成事后分层框照常进行事后分层（图 5.8）。

#fig("5.8", [来自合成事后分层的估计，包含额外协变量。], image("../figures/fig_5_8.svg", width: 78%), width: 84%)

```r
# 作出预测
synthetic_psframe$predicted_probability <- predict(model4, synthetic_psframe,
                                                   type = 'response')

# 事后分层
poststratified_estimates <- synthetic_psframe %>%
  group_by(abb) %>%
  # （注意这里用 prob 而不是 n 加权）
  summarize(estimate = weighted.mean(predicted_probability, prob))

compare_to_truth(poststratified_estimates, truth)
```

#subsec[5.3.7　表现最佳]

作为最后一个演示，假设我们可以访问这些协变量的完整联合分布，并且我们的第一阶段模型是一个 Super Learner 集成。这一组合产生了迄今表现最佳的估计（图 5.9）。

#fig("5.9", [使用大调查样本、集成第一阶段模型与完整预测变量集的表现最佳估计。], image("../figures/fig_5_9.svg", width: 78%), width: 84%)

```r
# 构造事后分层框
psframe <- ces %>%
    count(abb, gender, race, age, educ,
          division, biden_vote_share,
          pew_religimp, homeowner, urban,
          parent, military_household)

# 拟合 Super Learner
SL.library <- c("SL.ranger", "SL.glm")

X <- sample_data %>%
    select(gender, race, age, educ,
           division, biden_vote_share,
           pew_religimp, homeowner, urban,
           parent, military_household)

newX <- psframe %>%
    select(gender, race, age, educ,
           division, biden_vote_share,
           pew_religimp, homeowner, urban,
           parent, military_household)

sl <- SuperLearner(Y = sample_data$defund_police,
                   X = X,
                   newX = newX,
                   family = binomial(),
                   SL.library = SL.library,
                   verbose = FALSE)

# 作出预测
psframe$predicted_probability <- sl$SL.predict

# 事后分层
poststratified_estimates <- psframe %>%
    group_by(abb) %>%
    summarize(estimate = weighted.mean(predicted_probability, n))

compare_to_truth(poststratified_estimates, truth)
```

图 5.9 所示结果反映了来自更大样本量、集成建模以及完整个体层面与组层面预测变量集的所有收益。

#sec[5.4　结论]

对于对公众舆论感兴趣的政策研究者，MRP 及其各种细化提供了一种有用的路径，以从调查数据中获得最大收益。我在本章呈现的结果提示了在把 MRP 应用于自己的研究时应牢记的若干教训。

第一，警惕对调查数据欠拟合或过度拟合的第一阶段模型。正如我们在图 5.3 所看到的，预测变量太少的 MRP 估计倾向于向总均值过度收缩。#footnote[在极限情况下，零预测变量的第一阶段模型会为每个州产生相同的事后分层估计，等于调查样本均值。] 使用此类估计来为后续因果推断提供信息会低估地区之间的差异。相反，对调查数据过度拟合的模型（例如图 5.4）则会夸大地区差异。

第二，诸如合成事后分层与堆叠回归等新技术可以帮助研究者管理欠拟合与过度拟合之间的权衡。合成事后分层允许纳入更多相关预测变量，而正则化集成模型有助于确保预测不会对带噪声的调查样本过度拟合。最好的估计往往来自把这两种方法结合起来。

最后，回想在我们的演示中，最显著的表现提升并非来自更复杂的建模技术，而是来自更多数据。正如我们在图 5.6 所看到的，使用更大的调查带来的改进超过了对第一阶段建模选择的任何修补。MRP 不是万灵药，人们应当对来自小样本调查的估计保持怀疑，无论它们如何被操作化。

在上面的代码中，我强调 MRP 的“自己动手”路径——分别拟合模型、构建事后分层框并生成估计。但现在已经有许多 R 包提供有用的函数来帮助简化这一过程。特别地，我鼓励好奇的读者探索 autoMrP 包（Broniecki et al., 2022），它实现了上文所述的集成建模路径，并且在模拟中与现有包相比表现相当好。

#subsec[进一步推荐读物]

#bullet-list((
  [McElreath, Richard. 2020. _Statistical Rethinking: A Bayesian Course with Examples in R and Stan_. 2nd ed. Boca Raton: Taylor and Francis, CRC Press.（特别是第 13 章）。],
  [Gelman, Andrew, Jennifer Hill, and Aki Vehtari. 2021. _Regression and Other Stories_. Cambridge, United Kingdom: Cambridge University Press.（特别是第 17 章）。],
))

#point-box("复习问题")[
  #num-list((
    [如果可以获得，还有哪些个体层面或组层面变量可能有助于纳入关于警察改革意见的第一阶段模型？],
    [为什么正则化对于构造良好的第一阶段 MRP 模型至关重要？],
    [使用合成事后分层框有哪些好处与潜在缺点？],
  ))
]

#refs-heading()

#ref-entry[Achen, C. H. (2005). Let’s put garbage-can regressions and garbage-can probits where they belong. _Conflict Management and Peace Science, 22_(4), 327–339. https://doi.org/10.1080/07388940500339167]

#ref-entry[Angrist, J. D., & Pischke, J.-S. (2010). The credibility revolution in empirical economics: How better research design is taking the con out of econometrics. _Journal of Economic Perspectives, 24_(2), 3–30. https://doi.org/10.1257/jep.24.2.3]

#ref-entry[Ansolabehere, S., Luks, S., & Schaffner, B. F. (2015). The perils of cherry picking low frequency events in large sample surveys. _Electoral Studies, 40_(December), 409–410. https://doi.org/10.1016/j.electstud.2015.07.002]

#ref-entry[Bisbee, J. (2019). BARP: Improving mister P using Bayesian additive regression trees. _American Political Science Review, 113_(4), 1060–1065. https://doi.org/10.1017/S0003055419000480]

#ref-entry[Breiman, L. (1996). Stacked regressions. _Machine Learning, 24_, 49–64. https://doi.org/10.17485/ijst/2016/v9i28/98380]

#ref-entry[Breiman, L. (2001). Random forests. _Machine Learning, 45_(1), 5–32. https://doi.org/10.1023/A:1010933404324]

#ref-entry[Broniecki, P., Leemann, L., & Wüest, R. (2022). Improved multilevel regression with poststratification through machine learning (autoMrP). _The Journal of Politics, 84_(1). https://doi.org/10.1086/714777]

#ref-entry[Buttice, M. K., & Highton, B. (2013). How does multilevel regression and poststratification perform with conventional national surveys? _Political Analysis, 21_(4), 449–467. https://doi.org/10.1093/pan/mpt017]

#ref-entry[Button, K. S., Ioannidis, J. P. A., Mokrysz, C., Nosek, B. A., Flint, J., Robinson, E. S. J., & Munafò, M. R. (2013). Power failure: Why small sample size undermines the reliability of neuroscience. _Nature Reviews Neuroscience, 14_(5), 365–376. https://doi.org/10.1038/nrn3475]

#ref-entry[Gelman, A. (2018, May 19). Regularized prediction and poststratification (The generalization of Mister P). _Statistical Modeling, Causal Inference, and Social Science_ (Blog). https://statmodeling.stat.columbia.edu/2018/05/19/]

#ref-entry[Gelman, A., & Little, T. C. (1997). Poststratification into many categories using hierarchical logistic regression. _Survey Methodology, 23_(2), 127–135.]

#ref-entry[Gelman, A., Shor, B., Bafumi, J., & Park, D. (2007). Rich state, poor state, red state, blue state: What’s the matter with Connecticut? _Quarterly Journal of Political Science, 2_(June 2006), 345–367. https://doi.org/10.1561/100.00006026]

#ref-entry[Ghitza, Y., & Gelman, A. (2013). Deep interactions with MRP: Election turnout and voting patterns among small electoral subgroups. _American Journal of Political Science, 57_(3), 762–776. https://doi.org/10.1111/ajps.12004]

#ref-entry[Lax, J. R., & Phillips, J. H. (2009). How should we estimate public opinion in the states? _American Journal of Political Science, 53_(1), 107–121. https://doi.org/10.1111/j.1540-5907.2008.00360.x]

#ref-entry[Lax, J. R., & Phillips, J. H. (2012). The democratic deficit in the states. _American Journal of Political Science, 56_(1), 148–166. https://doi.org/10.1111/j.1540-5907.2011]

#ref-entry[Leemann, L., & Wasserfallen, F. (2017). Extending the use and prediction precision of subnational public opinion estimation. _American Journal of Political Science, 61_(4), 1003–1022.]

#ref-entry[Loken, E., & Gelman, A. (2017). Measurement error and the replication crisis. _Science, 355_(6325), 584–585. https://doi.org/10.1126/science.aal3618]

#ref-entry[Park, D. K., Gelman, A., & Bafumi, J. (2004). Bayesian multilevel estimation with poststratification: State-level estimates from national polls. _Political Analysis, 12_(4), 375–385. https://doi.org/10.1093/pan/mph024]

#ref-entry[Schaffner, B., Ansolabehere, S., & Luks, S. (2021). _Cooperative Election Study common content, 2020_. Edited by YouGov and Add your team name(s) here. https://doi.org/10.7910/DVN/E9N6PH.]

#ref-entry[Tausanovitch, C., & Warshaw, C. (2014). Representation in municipal government. _The American Political Science Review, 108_(03), 605–641. https://doi.org/10.1017/S0003055414000318]

#ref-entry[van der Laan, M. J., Polley, E. C., & Hubbard, A. E. (2007). Super learner. _Statistical Applications in Genetics and Molecular Biology, 6_(1).]

#ref-entry[Wang, W., Rothschild, D., Goel, S., & Gelman, A. (2015). Forecasting elections with non-representative polls. _International Journal of Forecasting, 31_(3), 980–991. https://doi.org/10.1016/j.ijforecast.2014.06.001]

#ref-entry[Wickham, H., Averick, M., Bryan, J., Chang, W., McGowan, L., François, R., Grolemund, G., et al. (2019). Welcome to the Tidyverse. _Journal of Open Source Software, 4_(43), 1686. https://doi.org/10.21105/joss.01686]
