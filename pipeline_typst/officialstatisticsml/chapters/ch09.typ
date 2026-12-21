#import "../template.typ": *
#import "../cetz_ch9.typ": *

// ============================================================
//  第 9 章  面向德国联邦就业局招聘广告分析的 BERT 模型领域适应
// ============================================================

#chapter-head(9, [面向德国联邦就业局招聘广告分析的 BERT 模型领域适应], [Domain Adaptation of a BERT Model for Analyzing Job Advertisements at the German Federal Employment Agency])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *拉尔斯·菲德勒*（Lars Fiedler）· *芭芭拉·霍夫曼*（Barbara Hofmann）· *托比亚斯·舍尔*（Tobias Scherl）\
    联邦就业局 IT 中心，德国纽伦堡；电子邮箱：Lars.Fiedler\@arbeitsagentur.de；barbara.hofmann3\@arbeitsagentur.de；Tobias.Scherl2\@arbeitsagentur.de \
    *科恩·洛格曼*（Koen Loogman）\
    FOM 经济与管理高等学校硕士研究生，德国纽伦堡；电子邮箱：koen.loogman\@fom-net.de
  ]
]

== 9.1　引言

每年有数百万个职位空缺发布在德国联邦就业局（FEA）的网页上。雇主可以通过不同渠道向 FEA 提交招聘广告。尽管存在无需 FEA 案件工作人员参与即可发布职位的途径，但在我们所述项目启动时，大部分招聘广告是通过电子邮件发送给案件工作人员的。随后，案件工作人员把招聘广告文本中的信息转入结构化数据——这是 IT 系统将求职者与职位匹配所要求的。

处理一则招聘广告需要案件工作人员花费数分钟。面对每年超过一百万则必须以这种方式处理的招聘广告，FEA 在 2021 年决定启动一个项目，以减少案件工作人员在该任务上花费的时间。该项目的目标是构建一套包含机器学习模型的软件，承担从这些招聘广告文本中抽取信息的任务，并把抽取的信息推荐给案件工作人员，由他们对推荐信息进行更正或核实。预期是显著减少案件工作人员把招聘广告转入 IT 系统所花费的时间。尽管据我们所知其他国家没有同样侧重点的项目，但公共部门中利用机器学习改进服务的项目正日益增多（European Commission, Joint Research Centre 2021）。

我们呈现关于该项目使用不同机器学习方法的洞见。手头任务是预测与招聘广告相关的不同实体与类别。有经验证据表明，语言模型的领域适应能带来性能提升（Gururangan et al. 2020），例如在生物医学领域（Lee et al. 2020）。我们使用了各种自然语言处理方法，并最终按照 Gnehm et al. (2022) 把 gBERT-base 模型适应到我们招聘广告文本的特定领域。

== 9.2　任务

在我们的项目中，约有 40 个不同属性需要由模型预测。各属性由独立模型预测，不考虑潜在的相互依赖。在本章中，我们只聚焦于表 9.1 所列、我们更详细考察的六个属性。我们在两类任务上呈现模型比较。第一，招聘广告文本的分类——多标签、多类或二分类；第二，命名实体识别（NER）。分类任务包括“工作类型”（二分类）、“集体工资协议约束”（二分类）、“合同类型”（多类）和“申请方式”（多标签分类）。我们选择呈现两个 NER 任务，其中一个模型抽取“联系方式”（姓名、邮箱地址和电话号码），另一个模型抽取“集体协议类型”。

#tab("9.1", [任务与说明], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.35fr, 1.55fr, 2.2fr),
    align: left,
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型任务（一般）*], [*模型任务（具体）*], [*标签说明*]),
    [二分类], [工作类型], [正式就业 vs. 学徒/双元制学习项目],
    [二分类], [受集体工资协议约束], [雇主受集体协议约束],
    [多标签分类], [申请方式], [通过邮件、当面、书面、门户等申请],
    [多类分类], [合同类型], [永久、固定期限或未说明],
    [NER], [集体工资协议], [雇主与工会之间具有法律约束力的协议。示例值如 TVÖD SuE、IG Metall],
    [NER], [联系方式], [联系人姓名、邮箱地址和电话号码],
  )
})

== 9.3　模型

*训练*

作为基础模型，我们使用来自 deepset 的 gBERT-base 模型（Chan et al. 2020）。它是一个基于 BERT 的 Transformer 模型，专门为处理和理解德语而开发。其架构与原始 BERT 模型相似，但完全在德语数据上训练。我们按照 Gnehm et al. (2022) 把 gBERT-base 模型适应到我们招聘广告文本的特定领域。我们使用与 Gnehm et al. (2022) 相同的超参数。该模型通过用 580,000 条招聘广告训练而适应领域。需要注意的是，训练领域适应模型不需要标注数据，而只使用招聘广告文本作为训练数据。这一训练耗时约一周，直到创建出我们称为 SteA-BERT 的最终模型。随后，我们使用适应后的模型训练针对“申请方式”或“合同类型”等属性的属性特定模型。这一过程可视化于图 9.1。

为观察领域适应的收益，我们也训练了 gBERT-base 以获得属性特定模型（图 9.2）。下面是我们针对模型性能不同方面的检验。它们都衡量属性特定模型的性能，以间接比较 gBERT-base 与 SteA-BERT。

*检验 1：不微调预训练编码器参数的训练*

为更好了解领域适应的影响，在一些评估检验中我们冻结了模型主体，即在训练期间不修改预训练编码器的参数，只训练分类层（模型头部）（图 9.3）。这可以在 PyTorch 中通过把编码器神经网络（NN）的 `requires_grad` 属性设为 `False` 来实现。

#fig("9.1", scale(106%, reflow: true, fig_9_1()), [属性特定模型的领域适应与训练过程可视化])

#fig("9.2", scale(106%, reflow: true, fig_9_2()), [基于 gBERT-base 和基于 SteA-BERT 训练属性特定模型])

*检验 2：微调预训练编码器参数的训练*

微调预训练编码器参数的训练是取得最佳结果的常用设置。这可以在 PyTorch 中通过把编码器 NN 的 `requires_grad` 属性设为 `True` 来实现。我们再次比较了 gBERT-base 与 SteA-BERT 的结果。在后续所有检验中，我们也使用这一设置。

*检验 3：减少样本量*

领域适应的另一收益是训练特定模型所需数据更少。因此，我们减少用于训练属性特定模型的数据量，以比较 gBERT-base 与 SteA-BERT 的结果。

*检验 4：比较任务特定微调的起点*

在一次训练运行中，模型需要一定数量的步骤才能达到最佳结果。所需步骤数影响训练运行的持续时间。领域适应模型应当有更好的起点，因而应当以更少步骤收敛。我们比较 gBERT-base 与 SteA-BERT，以观察它们的起点以及收敛到上限需要多少步骤。

#fig("9.3", scale(104%, reflow: true, fig_9_3()), [检验中预训练编码器（主体）参数在训练期间不被修改、只训练分类层（头部）的可视化])

== 9.4　数据

*基础模型（gBERT-Base）的数据*

gBERT-base 使用一些常见德语数据源训练（如 deepset 论文（Chan et al. 2020）所规定）：

#bullet-list(
  [OSCAR（Open Super-large Crawled ALMAnaCH Corpus），来自 Common Crawl 项目；规模：145 GB],
  [OPUS：不同领域（政治、科学、电影等）多样化文本的来源；规模：10 GB],
  [德语维基百科：通用文本来源；规模：6 GB],
  [OpenLegalData：法律文本集合；规模：2.4 GB]
)

*领域适应模型（SteA-BERT）的数据*

随后，上述基础模型使用我们内部系统的数据进行微调。我们有一个数据库，包含直至 2022 年 2 月的多年德国招聘广告。我们移除重复和过时数据，只使用由案件工作人员生成的数据。最终，我们得到约 580,000 条招聘广告，用于基础模型的领域适应。

*属性特定模型的数据*

该数据库还包含每则招聘广告的附加属性。这些属性是案件工作人员多年来填写的，因而这些数据可用于训练我们模型的标签。然而，我们发现预标注数据的质量不够。原因之一只是人为错误；另一个原因是案件工作人员对如何填写这些属性有不同看法。这导致数据不一致，对模型训练造成困惑。因此，对大多数属性，一个领域专家团队人工重新标注了数据。

对每个属性，数据最初被划分为训练（80%）、验证（10%）和测试（10%）数据。随后，我们用不同划分进行检验：训练（60%）、验证（20%）和测试（20%）。样本量因属性而异，并取决于使用的是预标注数据还是人工重新标注数据。表 9.2 列出了有关属性及所用数据的信息。

#tab("9.2", [任务与数据点], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.4fr, 2.0fr, 1fr),
    align: (left, left, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型任务（一般）*], [*模型任务（具体）*], [*$N$*]),
    [二分类], [工作类型], [200,000],
    [二分类], [受集体工资协议约束], [2,747],
    [多标签分类], [申请方式], [4,221],
    [多类分类], [合同类型], [1,584],
    [NER], [集体工资协议], [2,442],
    [NER], [联系方式], [2,205],
  )
})

== 9.5　结果

模型使用表 9.2 中的任务训练，除基础模型不同之外，采用相同的超参数、随机状态和数据分布。我们使用加权 F1 分数评估模型性能。

*检验 1：不微调预训练编码器参数的训练*

表 9.3 列出了模型主体冻结时的结果。总体而言，领域适应的 SteA-BERT 比其基础模型 gBERT-base 给出更好的结果（“合同类型”属性除外）。但除了“工作类型”属性的模型之外，即便是领域适应的结果也很差，从 0.3%（“集体工资协议”和“联系方式”）到 47.1%（“受集体工资协议约束”）。

#tab("9.3", [加权 F1 分数：不微调预训练编码器参数的结果], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (2.3fr, 1fr, 1fr),
    align: (left, right, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型任务*], [*gBERT-base*], [*SteA-BERT*]),
    [工作类型], [95.6%], [99.6%],
    [受集体工资协议约束], [46.2%], [47.1%],
    [申请方式], [17.9%], [19.1%],
    [合同类型], [36.6%], [34.6%],
    [集体工资协议], [0.0%], [0.3%],
    [联系方式], [0.1%], [0.3%],
  )
})

#tab("9.4", [加权 F1 分数：微调预训练编码器参数的结果], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (2.3fr, 1fr, 1fr),
    align: (left, right, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型任务*], [*gBERT-base*], [*SteA-BERT*]),
    [工作类型], [99.9%], [99.8%],
    [受集体工资协议约束], [82.3%], [85.8%],
    [申请方式], [89.7%], [89.3%],
    [合同类型], [76.7%], [84.8%],
    [集体工资协议], [87.5%], [85.5%],
    [联系方式], [96.8%], [96.7%],
  )
})

*检验 2：微调预训练编码器参数的训练*

转向表 9.4 中模型主体经过微调的结果，我们发现基于 SteA-BERT 的模型性能与基于 gBERT-base 的模型性能都显著提高。事实上，领域适应带来的相对性能收益缩小，甚至在“工作类型”“申请方式”和“集体工资协议”属性情形下变为负值。由于我们发现“工作类型”模型在冻结主体和微调主体时都表现良好，我们得出结论：每个属性的样本量在决定模型性能方面起重要作用，并可能抵消领域适应的影响。因此，我们考察了减少样本量时模型的性能。

*检验 3：减少样本量*

为考察样本量减少的影响，我们使用（i）1,000 个数据点以及（ii）随机抽样最多 5,000 个数据点。为避免验证和测试样本过小，我们在该检验中决定采用不同划分：训练（60%）、验证（20%）和测试（20%）。我们发现，较小的样本量凸显了领域适应的好处。表 9.5 与表 9.6 所列检验结果表明，更大的样本量同样有利于我们模型的性能。

#tab("9.5", [使用 1,000 个数据点的加权 F1 分数：微调预训练编码器参数的结果], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (2.05fr, 0.85fr, 0.85fr, 0.9fr),
    align: (left, right, right, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型任务*], [*gBERT-base*], [*SteA-BERT*], [*数据点数*]),
    [工作类型], [100.0%], [100.0%], [1,000],
    [受集体工资协议约束], [85.3%], [80.5%], [1,000],
    [申请方式], [84.7%], [86.5%], [1,000],
    [合同类型], [73.8%], [79.2%], [1,000],
    [集体工资协议], [78.2%], [80.9%], [1,000],
    [联系方式], [92.3%], [95.2%], [1,000],
  )
})

#tab("9.6", [最多 5,000 个数据点的加权 F1 分数：微调预训练编码器参数的结果], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (2.05fr, 0.85fr, 0.85fr, 0.9fr),
    align: (left, right, right, right),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*模型任务*], [*gBERT-base*], [*SteA-BERT*], [*数据点数*]),
    [工作类型], [99.6%], [99.8%], [5,000],
    [受集体工资协议约束], [86.6%], [88.9%], [2,747],
    [申请方式], [88.7%], [89.0%], [4,221],
    [合同类型], [77.8%], [84.0%], [1,584],
    [集体工资协议], [83.8%], [85.1%], [2,442],
    [联系方式], [96.0%], [96.3%], [2,205],
  )
})

*检验 4：比较任务特定微调的起点*

尽管我们能够用两种模型取得相似结果，但如图 9.4 所示，领域适应的 SteA-BERT 模型比 gBERT-base 有更好的起点。这意味着，与 gBERT-base 相比，使用 SteA-BERT 能在相同时间内以更少训练步骤进行更多训练检验。例如，当你有许多训练运行来寻找最优超参数或尝试不同建模方法时，这很有用。然而，结果也表明，SteA-BERT 更好起点的优势似乎随样本量增大而减小。

#fig("9.4", image("../figures/fig9.4.png", width: 84%), [在“合同类型”任务上使用 1,000 个数据点以及全样本并微调编码器时，训练 SteA-BERT 与 gBERT 的比较。展示了领域适应在微调模型时更好的起点])

== 9.6　结论

我们的方法表明，预训练模型的领域适应在预测与招聘广告相关的不同实体与类别时可以带来性能提升。我们发现，适应领域的影响取决于任务和样本量。我们的检验结果表明，在大多数任务中，更大的样本量有利于我们模型的性能。此外，如果已有足够多的高质量数据，领域适应并非必需，因为领域适应会在训练过程中发生。我们的结果还表明，即便任务与领域相关，也并非总是带来性能收益。在此类情形中，模型只是接触了某个领域的句法，却未从中受益。然而，如果任务受益于适应特定领域，我们发现实验会变得更快，因为模型有更好的起点——它已经熟悉相应领域。

#refs((
  [B. Chan, S. Schweter, T. Müller, German's next language model (2020). https://arxiv.org/abs/2010.10906],
  [European Commission, Joint Research Centre, Selected AI cases in the public sector (JRC129301) (2021). European Commission, Joint Research Centre (JRC) [Dataset] PID: http://data.europa.eu/89h/7342ea15-fd4f-4184-9603-98bd87d8239a],
  [A.-S. Gnehm, E. Bühlmann, S. Clematide, Evaluation of transfer learning and domain adaptation for analyzing German-speaking job advertisements, in _Proceedings of the Thirteenth Language Resources and Evaluation Conference_, ed. by N. Calzolari et al., Marseille (European Language Resources Association, Paris, 2022), pp. 3892–3901. https://aclanthology.org/2022.lrec-1.414],
  [S. Gururangan, A. Marasović, S. Swayamdipta, K. Lo, I. Beltagy, D. Downey, N.A. Smith, Don't stop pretraining: Adapt language models to domains and tasks (2020). https://arxiv.org/abs/2004.10964],
  [J. Lee, W. Yoon, S. Kim, D. Kim, S. Kim, C.H. So, J. Kang, BioBERT: a pre-trained biomedical language representation model for biomedical text mining. Bioinformatics 36(4), 1234–1240 (2020)],
))
