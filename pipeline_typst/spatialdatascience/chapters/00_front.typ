// index（自动装配；译文源：work/typst/spatialdatascience/translated/index.md）
#import "../template.typ": *

= 前言

数据科学关注的是根据已有数据寻找问题的答案，并将这一过程传播出去。除了展示结果，这种传播还包括共享所使用的数据，并以全面且可复现的方式揭示通向答案的路径。它还承认可用数据可能不足以回答问题，并且任何答案都以所采用的数据采集或抽样方案为条件。

本书介绍并解释#emph[空间]数据背后的概念：点、线、多边形、栅格、覆盖、几何属性、数据立方体、参考系统，以及更高层的概念，包括属性如何与几何相关联，以及这种关联如何影响分析。属性与几何之间的关系称为支撑（support），改变支撑也会改变属性的特征。有些数据生成过程在空间上是连续的，可能在任何位置都被观测到。另一些过程是离散的，在镶嵌式的容器中被观测。在现代空间数据分析中，镶嵌式方法常常用于所有数据，跨越了传统上对点过程、地统计和格点模型的划分。正是支撑（以及对支撑的理解）构成了空间表示重要性的基础。本书面向希望掌握如何在分析中使用空间数据的数据科学家。为了示范具体做法，本书使用 R。在未来的版本中，我们希望用 Python（例如参见 Bivand 2022）和 Julia 的示例加以扩展。

人们常常认为，空间数据不过是在数据集中拥有观测值的经度和纬度，然后把它们像任何其他变量一样对待。这会带来错失机会和产生无意义分析的风险。例如：

#glist([坐标对确实是成对的，若独立处理就会失去大部分意义], [观测值常常不与点位置相关联，而是与空间线、区域或格网像元相关联], [观测值之间的空间距离常常不能很好地用直线距离表示，而要用大圆距离、通过网络的距离，或者用从 A 到 B 所付出努力来度量])

我们介绍空间数据、坐标参考系统和空间分析背后的概念，并介绍若干包，包括 #strong[sf]（Pebesma 2018, 2022a）、#strong[stars]（Pebesma 2022b）、#strong[s2]（Dunnington, Pebesma, and Rubak 2023）和 #strong[lwgeom]（Pebesma 2023），以及若干空间 #strong[tidyverse]（Wickham et al. 2019; Wickham 2022）扩展，还有若干可与这些包配合使用的空间分析和可视化包，包括 #strong[gstat]（Pebesma 2004; Pebesma and Graeler 2022）、#strong[spdep]（Bivand 2022b）、#strong[spatialreg]（Bivand and Piras 2022）、#strong[spatstat]（Baddeley, Rubak, and Turner 2015; Baddeley, Turner, and Rubak 2022）、#strong[tmap]（Tennekes 2018, 2022）和 #strong[mapview]（Appelhans et al. 2022）。

与数据科学一样，空间数据科学似乎是一个自下而上地产生于许多现有科学学科和工业活动之中的领域，它关注空间数据的应用，而不是某一现有科学学科的子学科。尽管有各种活动试图通过专题会议、研讨会、教席和研究项目来界定其范围，但我们相信，空间数据应用和问题的多样性会使这样的界定十分困难。把本书命名为“空间数据科学”，并不是又一次界定该领域边界的尝试，而是试图以我们三四十年间与来自不同领域、愿意公开分享研究问题、数据和借助软件解决问题尝试的研究者合作的经验，为该领域作出贡献。因此，本书的选题对我们自身的研究兴趣和经验领域带有一定偏向。帮助创建开放研究社区的平台包括 ai-geostats 和 r-sig-geo 邮件列表、SourceForge、R-Forge、GitHub，以及自 2007 年起每年举办的 OpenGeoHub 暑期学校。当前跨越数据科学语言障碍的可能性与意愿，开启了一个崭新而令人兴奋的前景（sdsl2026）。我们为该领域作贡献的动机，是相信开放科学会带来更好的科学，而更好的科学可能有助于建设一个更可持续的世界。

== 印刷版

本书的印刷版（第 1 版）可从 Routledge/CRC 或 Taylor and Francis 网站获取。封面原画由 Allison Horst 创作。

== 引用本书

完整引用格式为：Pebesma, E.; Bivand, R. (2023). Spatial Data Science: With Applications in R (1st ed.). 314 pages. Chapman and Hall/CRC, Boca Raton. https://doi.org/10.1201/9780429459016

BibTeX 引用：

#codeblock("@book{sds,\n  author = {Edzer Pebesma and Roger Bivand},\n  year = 2023,\n  title = {Spatial Data Science: With Applications in {R}},\n  publisher = {Chapman and Hall/CRC},\n  address = {Boca Raton},\n  URL = {https://doi.org/10.1201/9780429459016},\n  doi = {10.1201/9780429459016}\n}", size: 8pt)

== 致谢

我们感谢整个 r-spatial 社区，特别是以下各位：

#glist([开发 r-spatial 包或为其开发作出贡献的人；], [在 Twitter 和 Mastodon 的 `#rspatial` 或 GitHub 上参与讨论的人；], [在课程、暑期学校或会议上提出意见或问题的人。])

我们尤其感谢 Dewey Dunnington 实现了 #strong[s2] 包，感谢 Sahil Bhandari 的积极贡献，感谢 Jonathan Bahlmann 为第 6 章“数据立方体”绘制插图，感谢 Claus Wilke、Jakub Nowosad，感谢 2021 和 2022 年“基于 R 的空间数据科学”课程的学员，也感谢通过 GitHub 议题、拉取请求或讨论积极作出贡献的各位：

#glist([本书仓库（Nowosad、jonathom、JaFro96、singhkpratham、liuyadong、hurielreichel、PPaccioretti、Robinlovelace、Syverpet、jonas-hurst、angela-li、ALanguillaume、florisvdh、ismailsunni、andronaco）；], [sf 仓库（aecoleman、agila5、andycraig、angela-li、ateucher、barryrowlingson、bbest、BenGraeler、bhaskarvk、Bisaloo、bkmgit、christophertull、chrisyeh96、cmcaine、cpsievert、daissi、dankelley、DavisVaughan、dbaston、dblodgett-usgs、dcooley、demorenoc、dpprdan、drkrynstrng、etiennebr、famuvie、fdetsch、florisvdh、gregleleu、hadley、hughjonesd、huizezhang-sherry、jeffreyhanson、jeroen、jlacko、joethorley、joheisig、JoshOBrien、jwolfson、kadyb、karldw、kendonB、khondula、KHwong12、krlmlr、lambdamoses、lbusett、lcgodoy、lionel-、loicdtx、marwahaha、MatthieuStigler、mdsumner、MichaelChirico、microly、mpadge、mtennekes、nikolai-b、noerw、Nowosad、oliverbeagley、Pakillo、paleolimbot、pat-s、PPaccioretti、prdm0、ranghetti、rCarto、renejuan、rhijmans、rhurlin、rnuske、Robinlovelace、robitalec、rubak、rundel、statnmap、thomasp85、tim-salabim、tyluRp、uribo、Valexandre、wibeasley、wittja01、yutannihilation、Zedseayou）；], [stars 仓库（a-benini、ailich、ateucher、btupper、dblodgett-usgs、djnavarro、ErickChacon、ethanwhite、etiennebr、flahn、floriandeboissieu、gavg712、gdkrmr、jannes-m、jeroen、JoshOBrien、kadyb、kendonB、mdsumner、michaeldorman、mtennekes、Nowosad、pat-s、PPaccioretti、przell、qdread、Rekyt、rhijmans、rubak、rushgeo、statnmap、uribo、yutannihilation）；], [s2 仓库（kylebutts、spiry34、jeroen、eddelbuettel）。])
