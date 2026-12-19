#import "../template.typ": *
#import "../cetzfigs.typ": *

#heading(level: 1, numbering: none)[关于作者]
<about-the-authors>
#link("https://github.com/al2na")[#emph[Dr.~Altuna Akalin]] 组织了本书的整体结构，撰写了本书的大部分内容，并编辑了其余部分。他是一位生物信息学科学家，现任柏林马克斯·德尔布吕克分子医学中心（Max Delbrück Center）柏林医学系统生物学研究所生物信息学与组学数据科学平台负责人。自 2002 年以来，他一直致力于开发用于分析和整合大规模基因组学数据集的计算方法。他的研究兴趣是利用机器学习和统计学来揭示与疾病状态和类型等重要生物学变量相关的模式。为了从事计算基因组学相关的研究工作和接受相关教育，他曾在美国、挪威、土耳其、日本和瑞士生活。他目前工作的根本目标是利用复杂的分子特征为疾病诊断和生物标志物发现提供决策支持系统。除了科研工作和实验室管理之外，自 2015 年以来，他一直在柏林组织和讲授计算基因组学课程，学员来自世界各地。本书主要源自为这些课程以及此前在纽约威尔康奈尔医学院（Weill Cornell Medical College）和瑞士巴塞尔弗里德里希·米舍尔研究所（Friedrich Miescher Institute）的教学工作所编写的材料。

Dr.~Akalin 和以下几位撰稿作者在基因组学数据分析方面拥有数十年的综合经验。他们是 #link("https://bioconductor.org/packages/release/bioc/html/methylKit.html")[#strong[methylKit]]、#link("https://bioconductor.org/packages/release/bioc/html/genomation.html")[#strong[genomation]]、#link("https://bioconductor.org/packages/release/bioc/html/RCAS.html")[#strong[RCAS]] 和 #link("https://bioconductor.org/packages/release/bioc/html/netSmooth.html")[#strong[netSmooth]] 等 Bioconductor 包的开发者。此外，他们还在开发名为 #link("http://bioinformatics.mdc-berlin.de/pigx/")[PiGx] 的端到端基因组学数据分析流程方面发挥了关键作用，该流程涵盖 RNA-seq、ChIP-seq、Bisulfite-seq 和单细胞 RNA-seq。

#strong[撰稿作者]

#link("https://github.com/borauyar")[#emph[Dr.~Bora Uyar]] 撰写了第 8 章“RNA-seq 分析”。他在萨班哲大学（Sabanci University，土耳其伊斯坦布尔）开始接受生物信息学训练并获得本科学位。随后，他在西蒙弗雷泽大学（Simon Fraser University，加拿大温哥华）获得硕士学位，之后在德国海德堡的欧洲分子生物学实验室（European Molecular Biology Laboratory）获得博士学位。自 2015 年以来，他一直担任柏林医学系统生物学研究所生物信息学平台与组学数据科学平台的生物信息学科学家。他通过研究、合作、服务以及数据分析方法开发为生物信息学平台做出贡献。他目前的主要研究兴趣是整合多种类型的组学数据集，以发现癌症的预后/诊断生物标志物。

#link("https://github.com/frenkiboy")[#emph[Dr.~Vedran Franke]] 撰写了第 9 章“ChIP-seq 分析”。他在萨格勒布大学（University of Zagreb）获得博士学位。他的研究工作聚焦于早期胚胎发生过程中小 RNA 分子的生物发生与功能，以及多能性的建立。在攻读博士学位之前，他曾在挪威卑尔根大学（University of Bergen）Boris Lenhard 课题组担任科研人员，专注于基因增强子功能的基本原理。他目前在柏林医学系统生物学研究所的生物信息学与组学数据科学平台继续从事研究工作。他开发多组学数据整合工具，重点关注单细胞 RNA 测序和表观基因组学。他将细胞生理学的综合知识与娴熟的数据分析能力相结合，能够为困难的生物学问题找到创造性的解决方案。

#link("https://github.com/jonathanronen")[#emph[Dr.~Jonathan Ronen]] 撰写了第 11 章“多组学分析”。Dr.~Ronen 于 2010 年在挪威科技大学（Norwegian University of Science and Technology）获得控制工程硕士学位。此后，他曾在奥斯陆、布鲁塞尔和慕尼黑担任软件开发工程师。在此期间，他还是 www.holderdeord.no 网站的创始团队成员，该网站将挪威议会的投票与各党派竞选纲领中的承诺关联起来。2014—2015 年，他在纽约大学社交媒体与政治参与实验室（Social Media and Political Participation lab）担任数据科学家。在此期间，他还创建了 www.lahadam.co.il 网站，用于追踪以色列政治人物的 Facebook 帖子。他于 2020 年获得计算生物学博士学位，期间发表了利用先验信息进行单细胞 RNA-seq 插补的工具，以及利用深度学习进行多组学数据整合分析的工具。
