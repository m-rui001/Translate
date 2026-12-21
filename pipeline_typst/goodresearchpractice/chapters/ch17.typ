#import "../template.typ": *
#import "../figures.typ": *

#chap(17, [出版者在促进数据质量与可重复性中的责任])

#byline([Iain Hrynaszkiewicz])

#affil-note(([I. Hrynaszkiewicz (\*)], [Public Library of Science (PLOS), Cambridge, UK], [e-mail: ihrynaszkiewicz\@plos.org],))

#chap-outline((([1], [引言]), ([2], [理解研究人员的问题与动机]), ([2.1], [理解共享数据的动机]), ([3], [提高认识与改变行为]), ([3.1], [期刊政策]), ([3.1.1], [期刊研究数据政策的标准化与协调统一]), ([3.2], [期刊研究数据政策的有效性]), ([4], [提高同行评审过程的质量、透明度与客观性]), ([4.1], [报告指南的实施]), ([4.2], [支持透明度与可重复性的编辑和同行评审程序]), ([4.3], [图像篡改与剽窃检测]), ([5], [更好的学术传播基础设施与创新]), ([5.1], [应对发表（报告）偏倚]), ([5.1.1], [期刊]), ([5.1.2], [研究预注册]), ([5.2], [研究数据仓储]), ([5.3], [研究数据工具与服务]), ([5.4], [让研究数据更容易被找到]), ([6], [强化激励机制]), ([6.1], [新型期刊与期刊文章类型]), ([6.2], [数据与软件引用]), ([6.3], [透明度数字徽章：一种新型激励措施]), ([7], [使研究出版更加开放和易于获取]), ([7.1], [开放获取与研究再利用许可]), ([7.2], [开放的出版商（元）数据]), ([7.3], [开放以促进协作]), ([7.3.1], [学术交流的未来？]),))

#abstract-box[
学术出版机构可以通过促进透明度与开放性，帮助提高数据质量和研究的可重复性。出版机构可以在六个关键领域提高透明度：(1) 通过开展调查并对调查结果作出回应，理解研究者面临的问题和动机；(2) 通过实行一致的期刊政策以共享研究数据、代码和材料，提高对相关问题的认识并促进行为和文化转变；(3) 通过实施报告指南和核查清单并利用技术识别学术不端行为，提高同行评审过程的质量和客观性；(4) 完善学术传播基础设施，包括发表所有科学上可靠研究的期刊、推广研究注册、与数据仓储库合作，以及提供改善数据共享和数据管理的服务；(5) 通过数据期刊和软件期刊以及对数据引用和透明度徽章的采用，增强开展开放研究的激励；(6) 通过开放获取出版选项、允许文本与数据挖掘、共享出版机构的数据和元数据，以及通过产业界与学术界的合作，使研究传播更加开放和可及。本章介绍出版机构在这六个领域正在采取的实际做法、其进展与成效，以及对发表研究成果的研究人员的启示。
]

#kw-line[数据共享 · 开放获取 · 开放科学 · 同行评审 · 出版 · 报告指南 · 可重复研究 · 研究数据 · 学术传播]

#sec("1", [引言])

学术出版机构有责任维护已发表学术记录的完整性。科学常被描述为具有自我纠错能力，而当已发表记录中发现错误时，出版机构有责任予以更正。这通过发表更正、表达关注，或有时撤稿来实现。已发表研究中的错误可能是诚实的错误，例如数据表中的排印错误或源材料链接失效，但错误也可能源于研究不端行为，包括欺诈性或不道德的研究，以及剽窃。已发表研究中只有一小部分——不到 0.1%（Grieneisen and Zhang 2012）——被撤稿，而且论文因不端行为被撤稿的可能性高于因诚实错误被撤稿（Fang et al. 2012）。

然而，已报告的更正和撤稿数量并未反映一个更为紧迫的问题：很大一部分已发表——被假定为准确的——研究结果无法重复，而可重复性和可复制性本是科学的基石。制药公司曾报告，同行评审出版物中报告的结果只有不到 25% 能在其实验室中被重复（Prinz et al. 2011）。一项针对 1,500 名研究者的调查发现，超过半数的受访者无法重复自己的结果，超过 70% 的受访者无法重复他人的结果（Baker 2016）。2015 年的一项经济分析

#tableblock("17.1", [临床前研究中可重复性差与数据质量差的原因], table(columns: (0.3000fr, 0.7000fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[研究实施]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[本教材其他相关章节]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验设计]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[“良好研究实践的指南与倡议”“借鉴循证医学原则以优化非临床研究实践”“临床前研究设计的一般原则”“盲法与随机化”“失控？在设置对照组的研究中管理基线变异性”“将稳健性融入转化研究”及“荟萃分析研究的设计”各章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[质量控制]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[“研究工具的质量”“生物医学研究中的质量治理”及“在研究实践中实施质量的成本”各章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验室监督与培训]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[遵循伦理标准]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[“良好研究实践：来自动物护理与使用的经验教训”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[只发表部分结果而不发表其他结果的文化]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[“解决临床前生物医学研究中探索性与验证性之间的张力”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[研究结果报告]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[方法描述的完整性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[第“开展、报告和组织体外研究的最低信息与质量标准”章及“体内研究中的最低信息”章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[图像、图和图形的准确性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[研究数据、方案、计算机代码的可用性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[第“研究工具的质量”章、“电子实验记录本与实验设计辅助工具”章及“数据存储”章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[统计学报告]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[第“P 值漫谈：局部证据与全局误差”章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[发表所有科学上可靠的结果，无论其结果如何]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]],
  table.hline(stroke: 0.9pt),
), note: none)

估计不可重复的临床前研究每年造成 280 亿美元的成本（Freedman et al. 2015）。

不可重复性和数据质量欠佳的原因众多（表 1）。其中一些原因与研究如何实施和监督有关，另一些原因则与研究被报告得如何充分或完整有关。若不完整、透明地报告研究并提供可重复使用的研究产出，就无法评估数据质量和可重复性。学术出版机构有责任推动可重复研究（Hrynaszkiewicz et al. 2014），但它们对研究报告方式的影响力大于对研究实施方式的影响力。透明度是可重复性的前提，可由期刊和出版机构予以支持（Nature 2018）。

出版机构可通过多种方式提高研究报告的透明度以及研究的再利用潜力：

1. 理解研究人员的问题与动机 2. 提高认识并改变行为 3. 提高同行评议过程的质量、透明度与客观性 4. 改进学术传播基础设施并推动创新 5. 强化激励机制 6. 使研究出版更加开放和可获取

本章介绍出版机构在这六个领域为实现更高透明度所采取的实际做法，并讨论其进展与成效以及对研究人员的启示。

#sec("2", [理解研究人员的问题与动机])

希望提高透明度和可重复性的出版机构需要了解研究人员在实践可重复和透明研究时面临的问题（或“挑战”）。共享研究数据对可重复研究至关重要，2016 至 2018 年间，出版公司和出版技术公司开展了多项大型研究人员调查，为了解研究人员自述的数据共享实践与行为、以及哪些因素激励或阻碍研究人员共享研究数据提供了洞察。

出版商 Springer Nature 开展并于 2018 年发表了一项调查，探讨研究人员在数据共享方面面临的“实际挑战”，共收到 7,719 份回复，是同类调查中规模最大的之一。76% 的受访者表示其研究数据的可发现性对他们很重要，63% 的受访者此前曾共享过与同行评议文章相关的数据。然而，研究人员也报告了共享数据中的常见问题，包括“以可呈现且有用途的方式整理数据”存在困难（46% 的受访者）、不确定数据的许可和版权（37%）以及不知道应使用哪个数据存储库（33%）。时间不足（26%）和无力承担数据共享的费用（19%）也被普遍提及（Stuart et al. 2018）（图 1）。

调查还发现了学科间的差异。生物科学研究者报告的数据共享水平最高（75%），医学科学研究者报告其面临的最大挑战是版权与许可（数据所有权）问题。医学科学研究者也最有可能报告对数据敏感性、数据误用的担忧，以及对保护研究参与者的担忧，这与针对临床研究者的其他调查（Rathi et al. 2012）结果一致。

出版商 Wiley（Wiley Open Science Researcher Survey 2016）与 Elsevier（Berghmans et al. 2017）以及出版技术公司 Digital Science（Science et al. 2017）开展的调查也发现了类似结果，涉及报告共享数据的研究者比例以及

#figimg("17.1", [在一项大型调查（n = 7,719）中，以可呈现且有用的方式组织数据是研究者进行数据共享时最常见的问题。图改编自 Stuart et al. (2018)], "figures/f17_1.png", width: 86%)

研究者共享数据的方式（表 2）。所报告的最常见数据共享方式往往并非最优：电子邮件是私有数据共享最常用的方式（Allin 2018），期刊补充材料则是公开数据共享最常用的方式（对于私有数据共享而言电子邮件不够安全；对于公开数据共享而言，数据存储库优于补充材料）（Michener 2015）。

#subsec("2.1", [理解共享数据的动机])

共享研究数据与研究者论文被引次数的增加（Piwowar et al. 2007; Piwowar and Vision 2013; Colavizza et al. 2019）以及研究项目产出的论文数量的增加（Pienta and Alter 2010）相关。一些研究者报告，学术认可度的提升（Science et al. 2017）以及其研究可见度的提高（Wiley Open Science Researcher Survey 2016; Schmidt et al. 2016）促使他们共享研究数据。出版商及其他面向研究者的服务提供方既可帮助解决问题，也可增强这些动机，特别是与学术认可、影响力和可见度相关的动机（见第 6 节）。

#tableblock("17.2", [综合五项大型调查的结果，70% 的研究人员报告称他们共享数据，但仅有 26% 的研究人员使用数据存储库], table(columns: (0.2200fr, 0.1700fr, 0.1400fr, 0.1400fr, 0.1700fr, 0.1600fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[调查回复与结果]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Springer Nature 全球调查 a]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Nature Japan 调查 b]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Elsevier 调查]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Wiley 调查]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Digital Science 调查]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[受访者人数]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[7,719]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1,966]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1,200]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[4,668]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2,352]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[发表年份（开展年份）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2018 (2017)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2018 (2018)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2017 (2016)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2017 (2016)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2017 (2017)]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[报告的数据共享水平 %]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[63]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[64]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[69]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[60]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[报告的数据存储库使用情况 %]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[21]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[25]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[13]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[41]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[30]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[最常见的数据共享问题]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[以清晰易用且实用的方式整理数据]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对数据被滥用的担忧]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据所有权]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[知识产权或保密问题]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据敏感性]],
  table.hline(stroke: 0.9pt),
), note: [a 侧重于共享与同行评审论文相关的数据，而非一般意义上的数据共享。b 明确包括私下（点对点）数据共享和公开数据共享。])

#sec("3", [提高认识与改变行为])

学术出版商和期刊可凭借其广泛的读者群或以特定群体为对象的读者群，通过社论、观点文章以及会议报道和新闻报道，帮助提高人们对相关问题的认识。改变期刊和出版商的政策可以促成行为改变，因为研究人员在投稿时会有动力遵守这些政策 (Schmidt et al. 2016)。

#subsec("3.1", [期刊政策])

期刊政策和作者指南包含大量信息，涵盖从稿件格式、研究伦理到利益冲突等主题。自 2015 年以来，许多期刊和出版商已认可——并开始实施——透明度与开放性促进（TOP）指南。TOP 指南是一套全面但带有理想化色彩的期刊政策，包含八项模块化标准，每项标准设有严格程度递增的三个级别，涵盖数据、代码和方案的透明度（Nosek et al. 2014）。一套要求汇总表可在开放科学中心（Center for Open Science）的公共领域获取（表 3）。完全遵循 TOP 指南是

#tableblock("17.3", [TOP 指南汇总表 a], table(columns: (0.1500fr, 0.1900fr, 0.2200fr, 0.2200fr, 0.2200fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[未实施]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[I 级]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[II 级]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[III 级]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[引用标准]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励引用数据、代码和材料，或未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊在作者指南中描述数据引用方式，并给出明确的规则和示例]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章按照期刊作者指南的要求，为所使用的数据和材料提供了适当的引用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章按照期刊作者指南为数据和材料提供适当引用后方可发表]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[数据透明度]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励数据共享或未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明数据是否可用；若可用，说明获取途径]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[数据必须存放于可信存储库。例外情况必须在投稿时说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[数据必须存放于可信存储库，且所报告的分析将在发表前被独立重现]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[分析方法（代码）透明度]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励代码共享或未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明代码是否可用；若可用，说明获取途径]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[代码必须存放于可信存储库。例外情况必须在投稿时说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[代码必须存放于可信存储库，且所报告的分析将在发表前被独立重现]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[研究材料透明度]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励共享材料或未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明材料是否可获取，若可获取，则说明获取途径]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[材料必须存放于可信存储库。例外情况必须在投稿时注明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[材料必须存放于可信存储库，且所报告的分析将在发表前独立重复]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[设计与分析透明度]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励设计与分析透明度或未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊明确阐述设计透明度标准]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊要求在审稿和发表时遵循设计透明度标准]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊要求并强制在审稿和发表时遵循设计透明度标准]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[研究预注册]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明研究是否存在预注册，如存在，则说明可在何处获取]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明研究是否存在预注册，如存在，则允许期刊在同行评审期间获取以进行核实]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊要求研究进行预注册，并在文章中提供链接和徽章以表明符合要求]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[分析计划预注册]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明研究是否存在预注册，如存在，则说明可在何处获取]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[文章说明是否存在附有分析计划的预注册，如存在，则允许期刊在同行评审期间获取以进行核实]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊要求研究进行附有分析计划的预注册，并在文章中提供链接和徽章以表明符合要求]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[重复研究]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊不鼓励提交重复研究，或未作任何说明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励提交重复研究]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊鼓励提交重复研究，并对结果实施盲法评审]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.8pt)[期刊将注册报告作为重复研究的一种投稿选项，即在观察到研究结果之前进行同行评议]],
  table.hline(stroke: 0.9pt),
), note: [经许可转载，可从开放科学中心获取，依知识共享公有领域 CC0 豁免条款发布。])

这通常是期刊和出版商的长期目标，各项要求的落实往往逐步推进，最初的进展主要体现在研究数据共享政策方面。

#subsubsec("3.1.1", [期刊研究数据政策的标准化与协调统一])

尽管仅靠研究数据的可获取性并不能实现可重复的研究，但已有研究表明，数据不可获取 (Ioannidis et al. 2009) 以及数据管理不当 (Hardwicke et al. 2018) 会导致结果无法重复。从历史上看，很少有期刊制定了研究数据政策；而在已有政策的情况下，这些政策缺乏标准和一致性，这可能会令研究人员（作者）和研究支持人员感到困惑 (Naughton and Kernohan 2016; Barbui 2016)。2016 年，出版 2500 余种期刊的 Springer Nature 开始在其旗下期刊中推行标准化、协调一致的研究数据政策 (Hrynaszkiewicz et al. 2017a)。2017 年，其他几家最大的期刊出版商 Elsevier、Wiley 和 Taylor and Francis 也推出了类似举措，大大提高了期刊数据共享政策的普及率。这些大型出版商为期刊提供了数量可控的（通常为四种或五种）数据政策类型，其中既有要求较少的基本政策，也有更为严格的政策（表 4）。

为期刊数据政策提供若干选项是必要的，因为在多个研究学科中，一些研究群体及其期刊比其他群体和期刊更有能力引入严格的数据共享要求。与这些

#tableblock("17.4", [Springer Nature 期刊数据政策类型及具有相应政策类型的期刊示例汇总], table(columns: (0.1100fr, 0.3700fr, 0.2500fr, 0.2700fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[政策类型/层级]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[政策摘要]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[期刊示例]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[网页链接]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[鼓励数据共享]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[Cardiovascular Drugs and Therapy]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[https://www.springer.com/medicine/cardiology/journal/10557]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[鼓励数据共享、提供数据共享证明以及数据可用性声明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[Clinical Drug Investigation]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[https://www.springer.com/adis/journal/40261]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[鼓励数据共享，并要求提供数据声明]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[Nature]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[http://www.nature.com/authors/policies/data/dataavailability-statements-datacitations.pdf]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[要求数据共享、数据共享的证据、数据可用性声明以及对数据的同行评审]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[Scientific Data]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[https://www.nature.com/sdata/policies/data-policies]],
  table.hline(stroke: 0.9pt),
), note: none)

个别出版商的数据政策倡议、一个由出版商及研究领域的其他利益相关方组成的全球协作组织，共同创建了一个总体研究数据政策框架，该框架可满足所有期刊和出版商的要求（Hrynaszkiewicz et al. 2017b, 2019）。

此外还有来自期刊团体和期刊编辑的研究数据政策倡议。2010 年，生态学与进化生物学领域的期刊联合支持一项联合数据存档政策（Joint Data Archiving Policy, JDAP）（Whitlock et al. 2010）；美国公共科学图书馆（Public Library of Science, PLOS）于 2014 年在其所有期刊中引入严格的共享数据政策；2017 年，国际医学期刊编辑委员会（ICMJE）为其成员期刊引入了一项标准化的数据共享政策（Taichman et al. 2017），这些成员期刊包括 BMJ、Lancet、JAMA 和 New England Journal of Medicine。ICMJE 政策的主要要求并非强制共享数据，而是要求临床试验的报告包含一份数据共享声明。

数据共享声明（亦称数据可用性声明）是期刊和出版商数据政策中的常见要素。此类声明说明支持已发表文章中报告结果的数据可在何处找到——包括在适用情况下，指向研究期间分析或生成的公开存档数据集的超链接。许多期刊和出版商就如何编写数据可用性声明提供了指导（例如 https://www. springernature.com/gp/authors/research-data-policy/data-availability-statements/12330880）。所有 Public Library of Science (PLOS)、Nature 和 BMC 期刊均要求提供数据可用性声明（Colavizza et al. 2019）。一些研究资助机构——包括英国的七家研究理事会（UK Research and Innovation 2011）——也要求已发表文章中提供数据可用性声明。

在 2019 年及以后发表研究成果的实验药理学研究人员，无论其目标期刊为何，至少应准备好提供一份关于支持其论文结果的研究数据的可用性与可及性的声明。

#sec-plain([参考文献])

计算机代码和软件（及其支持文档）也很重要——同样重要的是在适用情况下共享研究材料。材料包括样本、细胞系和抗体。关于共享代码、软件和材料的期刊与出版商政策日益普遍，但与研究数据政策相比，总体而言发展尚不成熟，确立程度也较低。

2015 年，Nature 系列期刊推出了一项覆盖其所有研究类期刊的政策，鼓励所有作者共享其代码并在论文中提供“代码可用性”声明（Nature 2015）。Nature Neuroscience 进一步推进了该政策，在该期刊中试行了与研究论文相关代码的同行评审（Nature 2017）。以软件为侧重点的期刊，如 Journal of Open Research Software 和 Source Code for Biology and Medicine，往往对代码的可用性和可用性（usability）有着最严格的要求。

#subsec("3.2", [期刊研究数据政策的有效性])

期刊投稿指南可促进作者采用透明的研究实践（Giofrè et al. 2017; Nuijten et al. 2017）。较高的期刊影响因子与更严格的数据共享政策相关（Vasilevsky et al. 2017）。与被动鼓励数据共享的政策（Vines et al. 2013）相比，强制要求并核查作者共享数据、且要求提供数据可用性声明的更严格数据政策，在确保数据长期可用方面更为有效（Vasilevsky et al. 2017）。许多期刊政策要求作者至少“根据合理请求”提供支撑数据。这种数据共享方式在医学研究中可能是必要的，以保护参与者隐私，但联系论文作者获取数据集副本是一种不可靠的数据共享方法（Vanpaemel et al. 2015; Wicherts et al. 2006; Savage and Vickers 2009; Rowhani-Farid and Barnett 2016）。采用更正式的数据共享（数据使用）协议可提高作者应请求共享数据的意愿（Polanin and Terzian 2018），编辑和出版商也已制定了将临床数据存放于受控访问存储库的指南，作为公共数据共享的一种切实可行的替代方案（Hrynaszkiewicz et al. 2016）。出版商也在支持编辑提高政策的有效性和实施的一致性（Graf 2018）。

#sec("4", [提高同行评审过程的质量、透明度与客观性])

在医疗保健研究中，研究方法、干预措施、统计学以及药物危害数据的报告，以及期刊论文中结果的呈现方式，屡次被发现不够充分（Simera et al. 2010）。借助报告指南和核对清单提高研究论文中关键信息报告的一致性和详细程度，有助于在同行评审过程中对论文进行更客观的评估。

#subsec("4.1", [报告指南的实施])

由 EQUATOR Network（http://www.equator-network.org）编目的报告指南在期刊中的普及率和认可度在过去十年中大幅提高。报告指南通常包含一份应纳入稿件的关键信息核对清单，以便理解研究并评估研究质量。报告指南适用于多种研究设计，例如随机试验（CONSORT 指南）、系统综述（PRISMA 指南）和动物临床前研究（ARRIVE 指南；本卷另一章将详细讨论）。

然而，期刊对报告指南的认可所产生的积极影响有限（Percie du Sert et al. 2018），部分原因是报告指南往往仅通过在期刊网站上被动认可（即将其列入作者须知）来实施。部分期刊，如医学期刊 BMJ 和 PLOS Medicine，已强制要求作者在投稿时提交某些已填写的报告指南（如 CONSORT）作为条件。在影响因子较高的期刊中，报告指南的认可与实施更为普遍（Shamseer et al. 2016）。在编辑流程中强制执行政策的更积极干预措施通常更有效，数据共享政策即证明了这一点（Vines et al. 2013），但这些干预措施成本也更高，因为它们增加了作者和编辑的时间投入。对于发表多种类型研究的大型多学科期刊而言，识别并执行数量日益增多的相关报告指南（其因所投稿件不同而各异）本身就更加复杂和耗时。不过，可以使用诸如 https://www.penelope.ai/ 之类的人工智能工具来支持这些核查稿件是否符合指南的流程。

多学科科学期刊 Nature 针对这一问题采取了另一种方法，即引入一份标准化的编辑核查清单，以促进透明报告，该清单可适用于多种不同的研究设计和研究学科。该清单由期刊与研究人员及资助机构合作制定（Anon 2013），由专业编辑实施，并要求所有作者填写。核查清单的要素侧重于对解读

研究结果至关重要的实验设计和分析设计要素。这包括对可能引入偏倚或影响稳健性的方法学参数的描述，以及对可能受生物学变异性影响的试剂（如细胞系和抗体）的表征。在一项对该核查清单有效性的独立评估中，该清单改善了体内研究偏倚风险的报告，也改善了随机化、盲法、排除和样本量计算的报告；但体外数据的符合情况并未得到改善（Macleod and The NPQIP Collaborative Group 2017; The NPQIP Collaborative Group 2019）。

2017 年，Nature 核查清单演变为两份文件：一份侧重于实验设计、试剂和分析的“报告摘要”，以及一份涵盖数据和代码可及性及研究伦理等问题的“编辑政策核查清单”。报告摘要文件与相关论文一同发表，并以开放获取许可发布，以便其他期刊和机构重复使用（Announcement 2017）（图 2）。

#subsec("4.2", [支持透明度与可重复性的编辑和同行评审程序])

同行评审对于评估和改进已发表研究的质量十分重要（尽管其有效性常受到质疑（Smith 2010））。可以理解的是，大多数期刊都不愿给同行评审人增加额外的强制性任务（由于出版物数量持续增长，他们可能已经不堪重负（Kovanis et al. 2016）），以确保期刊政策得到遵守并对研究数据和代码进行评估。期刊政策通常鼓励评审人考虑作者对数据共享政策的遵守情况，但正式的数据同行评审往往只出现在少数专业期刊中，例如数据期刊（见本章后文）以及数据共享政策最为严格的期刊。Springer Nature 的四种研究数据政策类型中，最严格的一种要求同行评审人访问期刊中每篇出版物的支撑数据，并包含针对数据同行评审人的指南：

同行评审人应在适用时考虑稿件的“数据可用性声明”（Data availability statement，DAS）。他们应考虑作者是否遵守了期刊关于研究数据可用性的政策，以及作者是否已作出合理努力，使支持该研究结果的数据可供其他研究人员重复利用或再利用。对于数据可用性声明，评审人应考虑：

• 是否提供了适当的 DAS？ • 读者如何访问数据是否清晰明确？ • 若 DAS 中提供了链接，这些链接是否有效/可用？ • 若数据访问受到限制，访问控制是否有正当理由且适当？ • 若数据被描述为随稿件和/或补充信息文件一并提供，这一描述是否准确？

对于可获取的数据文件，评审人应考虑：

#figimg("17.2", [Nature Research 报告摘要清单（Nature Research Reporting Summary Checklist），依据知识共享署名许可获取，地址为 https://www.nature.com/authors/policies/ReportingSummary.pdf], "figures/f17_2.png", width: 86%)

• 数据是否存放在最合适的存储库中？ • 数据是否以严谨且方法学合理的方式产生？ • 数据及任何元数据是否符合研究领域的文件格式和报告标准？ • 作者提交的数据文件是否完整，是否与稿件中的描述相符？ • 数据是否包含可识别个人身份、敏感或不适当的信息？

然而，截至 2019 年，只有不到十种期刊将这种正式数据同行评审政策作为强制性要求加以实施，而期刊关于数据共享和可重复性的政策往往侧重于透明报告，例如包含指向数据来源的链接。这使有积极性的同行评审人能够更深入地评估研究的某些方面（如数据和代码），但这并非常规要求。

在特定学科、期刊和研究设计中，通常会采用额外的编辑评估和统计评审。一些医学期刊（如 The Lancet）一贯邀请对临床试验进行统计评审，且研究发现统计评审人能够提高生物医学文章的报道质量（Cobo et al. 2007）。并非所有期刊（例如没有全职编辑人员的期刊）都拥有足够的资源对所有研究论文进行统计评审。作为替代，期刊可能依靠编辑和非统计同行评审人来判断是否有必要进行统计评审，并逐案邀请统计评审。

一些期刊在评估可重复性和透明度方面采取了更为深入的做法。期刊 Biostatistics 设有专门负责可重复性的副主编，由其授予文章“可重复性标志”（kite marks）；该标志的授予取决于代码和数据的可获取性，以及负责可重复性的副主编能否重现论文中的结果 (Peng 2009)。另一本期刊 npj Breast Cancer 则引入了一位额外的编辑——研究数据编辑（专业的数据库管理员），由其评估每一篇被接收的文章，并为作者提供编辑支持，以描述并分享与其文章所依据的数据集之间的链接 (Kirk and Norton 2019)。

#subsec("4.3", [图像篡改与剽窃检测])

剽窃和自我剽窃是常见的不端行为形式，也是论文被撤稿的常见原因 (Fang et al. 2012)。在过去十年中，许多出版商采用了剽窃检测软件，部分出版商将其系统性地应用于所有投稿。剽窃检测软件（如 iThenticate）的工作原理是将稿件与一个包含数十亿个网页和 1.55 亿条内容条目（其中包括来自参与 CrossRef Similarity Check 的 800 家学术出版商的 4900 万篇作品，https://www.crossref.org/services/similarity-check/）的数据库进行比对。剽窃检测是出版商、编辑和同行审稿人维护学术记录质量与完整性的重要机制。还有一种用于自动检测图像篡改的软件也可供期刊使用，尽管其在编辑流程中的使用尚不够系统——图像篡改是生物医学文献中约 40% 撤稿的一个因素，据认为影响 6% 的已发表论文 (Bucci 2018)。

图像篡改检测——约 40% 的生物医学文献撤稿涉及这一因素，据认为影响了 6% 的已发表论文——也向期刊开放使用（Bucci 2018）。

#sec("5", [更好的学术传播基础设施与创新])

出版商提供并利用学术传播基础设施，它既可能是可重复性的促进因素，也可能成为障碍。在本章中，“学术传播基础设施”指期刊、文章类型、数据存储库、出版平台与网站、内容生产与分发系统，以及稿件投稿与同行评审系统。

#subsec("5.1", [应对发表（报告）偏倚])

发表偏倚又称报告偏倚，是指只有部分研究结果被发表并因而可用于指导循证决策的现象。报告“阳性结果”（例如药物对某种病症或疾病具有阳性效应）的论文更有可能被发表、更有可能快速发表，也往往更容易获得同行审稿人的好评 (McGauran et al. 2010; Emerson et al. 2010)。在与医疗保健相关的研究中，这是一个危害严重的问题：当获取未发表的结果和数据并将其与已发表的结果在荟萃分析中结合时，一些广泛使用的医疗干预措施——如抗抑郁药瑞波西汀 (Eyding et al. 2010)——被发现无效或可能有害。

#subsubsec("5.1.1", [期刊])

提供足够范围的期刊是解决发表偏倚的一种手段。一些期刊专门致力于发表“阴性”结果，尽管它们一直是小众出版物，而且许多已经停刊 (Teixeira da Silva 2015)。但有许多期刊鼓励发表所有方法学上严谨的研究，无论结果如何。BioMed Central (BMC) 期刊于 2000 年创刊，其宗旨是评估科学准确性而非影响力或重要性，并促进阴性结果和单项实验的发表 (Butler 2000)。此后涌现了更多“合理科学”期刊——通常为多学科“巨型期刊”，包括 PLOS One、Scientific Reports 和 PeerJ——几乎完全基于仅在线开放获取的出版模式 (Björk 2015)。发表科学严谨研究的期刊并不短缺，但发表偏倚依然存在。超过一半的临床试验结果仍未发表 (Goldacre et al. 2018)。

#subsubsec("5.1.2", [研究预注册])

在收集数据或招募患者之前，在专用数据库中预注册研究和研究方案，是减少发表偏倚的另一种手段。临床试验的注册已十分成熟——而且是强制性的——使用 ClinicalTrials.gov 和 ISRCTN 注册库等数据库。临床试验的前瞻性注册有助于确保数据分析计划、受试者纳入和排除标准以及计划研究的其他细节在结果发表之前即可公开获取。当这些信息已经处于公共领域时，可减少结果转换或在研究报告结果中出现的其他偏倚来源的可能性 (Chan et al. 2017)。自 2005 年 ICMJE 将试验前瞻性注册作为其成员期刊发表的条件以来，临床试验注册已变得普遍。出版商和编辑在向期刊落实这一要求方面发挥了重要作用。

预注册已被其他研究领域采用，现已有了用于系统综述预注册的数据库（PROSPERO 数据库）以及用于所有其他类型研究的数据库，包括开放科学框架 (Open Science Framework, OSF) 和国际发展影响评估注册库 (Registry for International Development Impact Evaluations, RIDIE)。

#sec-plain([参考文献])

即所谓的注册报告。注册报告是一种期刊论文类型，其研究方法和分析计划均在结果已知之前预先注册并提交给期刊进行同行评议 (Robertson 2017)。非凡的结果可能使审稿人对实验不那么挑剔，而借助注册报告，期刊可以在结果已知之前对研究作出原则上接受的決定，从而避免传统同行评议过程中可能发生的无意识偏倚。用于注册报告的同行评议过程的第一阶段评估研究的假设、方法和设计，第二阶段则考察实验在多大程度上遵循了方案，以及结论是否得到数据的支持 (Nosek and Lakens 2014)。自 2017 年以来，多个出版商（包括 Springer Nature、Elsevier、PLOS 和 BMJ Group）旗下的一些期刊开始接受注册报告。

#sec-plain([参考文献])

2000 年代中期，研究人员可以将完整的研究方案作为同行评审文章发表在《Trials》等期刊上（Li et al. 2016）。另一种在研究结果经过同行评审或投稿至期刊之前进行早期共享的形式是预印本共享。预印本共享在物理科学领域已普遍存在四分之一世纪甚至更久，但自 2010 年代以来，面向生物科学（biorxiv.org）及其他学科的预印本服务器相继出现并迅速发展（Lin 2018）。期刊和出版商也越来越多地鼓励使用预印本（Luther 2017）。

#subsec("5.2", [研究数据仓储])

研究数据仓储注册库 re3data（https://www.re3data. org/）中列出了 2000 多个数据仓储（而在关于数据标准、政策和数据库的精选 FAIRsharing 资源 https://fairsharing.org/ 中则有 1100 多个数据库）。出版商的研究数据政策通常倾向于使用第三方或研究界的数据仓储，而非由期刊自行托管原始数据。出版商可以帮助促进数据仓储在学术交流中的使用、可见度和价值认可。这对研究人员和出版商都有利，因为将研究论文与其底层数据相关联已被证明与论文被引次数的增加有关（Dorch et al. 2015; Colavizza et al.2019）。

出版商通常在其数据政策中提供推荐或可信数据仓储的列表，以引导研究人员选择合适的数据仓储（Callaghan et al. 2014），并链接到免费可用的仓储选择工具（如 https://repositoryfinder.datacite.org/）。一些出版商——例如 Springer Nature 通过其研究数据支持服务台（Astell et al. 2018）——为研究人员寻找合适的数据仓储提供免费咨询。《Scientific Data》期刊在创建和管理其数据仓储列表时，已为可信数据仓储制定了标准，并将其推荐仓储列表公开供重复使用（Scientific Data 2019）。

在有条件的情况下，出版商通常会推广使用社区数据仓储——即专注于特定数据类型或格式的学科专用数据仓储和数据库，例如用于遗传序列数据的 GenBank。然而，许多研究数据——有时被称为研究数据的“长尾”（Ferguson et al. 2014）——并没有通用的数据库，对于这些数据，figshare、Dryad、Dataverse 和 Zenodo 等通用仓储对于实现所有研究数据的永久、持久共享十分重要。

出版商及其使用的内容投稿与出版平台可以与研究数据仓储——特别是这些通用仓储——进行集成，以促进支撑发表论文的研究数据的共享。Dryad 仓储已在不同程度上与 Editorial Manager 和 Scholar One 等多种常见稿件投稿系统集成。与仓储的集成使作者能够更轻松、更高效地共享支撑其论文的数据。《Scientific Data》期刊使作者能够在投稿过程中将数据无缝存入 figshare，从而使超过三分之一的作者将数据存入 figshare（数据可通过 http://scientificdata.isa-explorer.org 获取）。许多出版商已在技术上投入，将作为补充信息文件与期刊文章共享的小型数据集自动存入 figshare，以提高其可获取性和再利用潜力。

#subsec("5.3", [研究数据工具与服务])

出版商正在多元化其提供给研究者的产品与服务，以支持研究者开展可重复研究（Inchcoombe 2017）。例如，最大的学术出版商 Elsevier（RELX 集团）已收购了供……使用的软件

研究人员在向期刊投稿之前，可使用诸如电子实验记录本 Hivebench 等工具。出版方认识到，将学术交流基础设施与研究人员的工作流程及研究工具更好地衔接起来，是促进透明度与可重复性的一种途径，并且出版方正越来越多地与研究工作流程工具开展更紧密的合作（Hrynaszkiewicz et al. 2014）。

尽管“以清晰易用且实用的方式整理数据”是数据共享的一大障碍（Stuart et al. 2018），但作为一门独立职业、技能或活动的数据策展在学术研究中往往被低估且资源投入不足（Leonelli 2016）。Springer Nature 于 2018 年推出了研究数据支持服务（https://www.springernature.com/gp/authors/research-data/research-data-support），为需要专业编辑协助共享其论文支撑数据的研究人员提供数据存缴与策展支持。使用该服务与元数据质量提高相关（Grant et al. 2019; Smith et al. 2018）。包括 Springer Nature 和 Elsevier 在内的出版商为研究机构提供研究数据管理方面的学术培训课程。一些数据存储库（如 Dryad）提供元数据策展，研究人员通常还可以从所在机构以及数字策展中心（Digital Curation Centre）等其他第三方获得培训与支持。

#subsec("5.4", [让研究数据更容易被找到])

出版平台可以通过改善研究论文与存储库中的数据及材料之间的联系，来促进可重复性和来源追踪。确保期刊文章与数据集之间的链接存在、有效且准确，在技术上是简单的，但当涉及多个数据库时，在流程上实施起来可能颇具挑战。以标准化方式、动态且可普遍采用的方式，在多个出版平台和数据存储库之间连接已发表的文章和研究数据，是非常理想的。这正是出版商与 CrossRef、DataCite 和 OpenAIRE 等其他学术基础设施提供商之间合作项目的目标。这一学术链接交换（或称“Scholix”）项目使文章与数据之间链接的信息能够在所有出版商和存储库之间以统一的方式共享（Burton et al. 2017）。出版商是该方法的重要实施者，这意味着读者在出版商平台、文献数据库或数据存储库（如 Science Direct、EU PubMed Central 或 Dryad）上访问文章时，将获得有关与其他期刊或数据库中文章相链接的数据集的最新、动态信息，反之亦然。

#sec("6", [强化激励机制])

在同行评审期刊上发表论文及被引次数，是认可学术贡献的既定机制，也是研究者和机构证明其研究产出与影响力的既定方式。出版商可以提供

#tableblock("17.5", [数据、软件、方法与方案类期刊示例], table(columns: (0.2000fr, 0.4500fr, 0.3500fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[期刊类型]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[期刊]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[出版商]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Scientific Data]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Springer Nature]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Earth Systems Science Data]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Copernicus]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Data in Brief]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Elsevier]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[GigaScience]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Oxford University Press/BGI]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[软件期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Journal of Open Research Software]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Ubiquity Press]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[软件期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Source Code for Biology and Medicine]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Springer Nature]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[软件期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[SoftwareX]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Elsevier]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[方案期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Nature Protocols]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Springer Nature]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[方案期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Current Protocols]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Wiley]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[方法学期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Nature Methods]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[施普林格·自然]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[方法学期刊]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[MethodsX]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[爱思唯尔]],
  table.hline(stroke: 0.9pt),
), note: none)

通过提供发表附加文章和获得引用的机会，以及数字徽章等新型激励形式，来促进透明度的激励措施。

#subsec("6.1", [新型期刊与期刊文章类型])

在过去 10 年中，涌现出更多期刊和期刊文章类型，用于发表描述研究项目特定部分的文章。传统研究论文偏向印刷的版式并不总能提供足够的空间来传达研究项目的各个方面。这些新出版物包括专门发表描述数据集或软件（代码）、方法或方案文章的期刊。已有期刊也引入了描述数据、软件、方法或方案的新文章类型（表 5）。

在这些期刊和文章类型中，数据期刊和数据论文最为常见。数据论文不像传统研究论文那样包含结果或结论。它们通常以足够的细节描述一个公开可用的数据集，使其他研究者能够查找、理解并重用该数据。数据期刊通常不发表原始数据，而是发表描述数据集的同行评审论文（Hrynaszkiewicz and Shintani 2014）。数据论文往往包含更详细或更具技术性的信息，而这些信息可能被排除在传统研究论文之外，或仅在传统研究论文中以补充文件的形式出现。数据论文既可以与传统的研讨论文并行发表，也可以是独立的文章，从而使那些不被视为传统出版物的 important 数据集和数据库得以发表。

发表在数据期刊上的论文能够获得引用。尽管数据期刊发表的文章数量在稳步增长，但它们在整个已发表文献中仍只占很小比例（Berghmans et al. 2017）。

#subsec("6.2", [数据与软件引用])

研究数据、软件和其他研究成果在数字存储库中发布时，可以像研究论文和书籍章节一样被分配数字对象标识符（DOI），从而使这些研究成果能够被单独发现和引用，并以同样的方式衡量其引用情况。

引用数据和软件可通过实现研究成果的关联和来源追踪来促进可重复性。论文可以持久地链接到其描述的实验所使用或生成的数据和代码的版本。当论文中的主张基于已发表的数据时，数据引用还可以为这些主张提供更具体的证据。引用数据和软件受到鼓励，在某些情况下甚至是许多期刊数据共享和可重复研究政策的要求（Hrynaszkiewicz et al. 2017a）。一些资助机构，如美国国家科学基金会（National Science Foundation），鼓励研究者在书目简介中（除传统出版物外）列出数据集和软件（Piwowar 2013）。

从研究者（作者）的角度来看，在参考文献列表中引用数据和软件与引用期刊文章和书籍章节相同。本章引用了若干数据集，例如 Smith et al.（Smith et al. 2018）；同样，当软件存放在分配 DOI 的存储库中时，也可以被引用。通常建议将代码和软件存放在 Zenodo 和 figshare，以便它们能够被引用。

为促进数据引用并使数据引用和链接对读者更加醒目，出版商对已发表内容的结构（期刊论文数字版所依据的 XML）进行了调整（Cousijn et al. 2017, 2018）。出版商与其他学术基础设施提供方（如为数字研究成果生成 DOI 的成员组织 DataCite 和 CrossRef）正在开展合作，以使数据引用的实施和实践保持一致，无论研究人员在何处发表成果。数据引用出现在文章参考文献列表（书目）中的情况历来在已发表文献中所占比例很小，但数据引用逐年增长（Garza and Fenner 2018）。研究人员表示，他们重视通过数据引用获得的认可，在某些情况下，这种认可对他们而言等同于其论文被引用所获得的认可（Science et al. 2017）。

#subsec("6.3", [透明度数字徽章：一种新型激励措施])

开放科学中心（Center for Open Science）提供数字徽章，展示在已发表的文章上，用以突出或奖励数据和材料可公开获取的论文，以及经过预注册的研究。徽章向读者表明相关内容已公开可获取，并证明其可在持久位置访问。2018 年，有 40 多种期刊提供或正在尝试授予徽章以促进透明度（Blohowiak 2013）。数字

#figimg("17.3", [按期刊和半年统计的报告开放数据的文章比例。深色线表示《心理科学》（Psychological Science），红色虚线表示《心理科学》引入徽章而对照期刊均未引入的时间点。图和图例转载自 Kidwell et al. (2016)], "figures/f17_3.png", width: 76%)

徽章在心理学和人类行为研究期刊中最为普遍，但也有一些微生物学、灵长类动物学和地球科学期刊使用。

向作者授予数字徽章与作者数据共享率的提高相关。当《心理科学》（PSCI）期刊为带开放数据的文章引入徽章后，带开放数据的文章比例相比该期刊以往的数据共享水平有所上升（图 3）。与其他心理学期刊相比，该期刊的数据共享也有所增加（Munafò et al. 2017; Kidwell et al. 2016）。

数字徽章是促进数据共享的有效激励措施，这一点也已在一项系统综述中得到证实（Rowhani-Farid et al. 2017）。《生物统计学》（Biostatistics）期刊由副编辑授予的可重复性徽章也与数据共享的增加相关，不过在同一研究中，徽章对代码共享没有影响（Rowhani-Farid and Barnett 2018）。

徽章通常由作者自我披露信息而授予，或作为同行评议过程的一部分授予。BMC Microbiology 采用的另一种授予徽章的方法是由出版商独立评估每篇论文的数据可用性声明（Springer Nature 2018）。

框 1 研究人员支持

可重复研究发表的实际建议

在开展研究之前

• 了解你所在机构或雇主、资助机构以及目标期刊在共享和管理研究数据、材料与代码方面，或者更广义地在可重复性与开放科学方面的政策。– 就如何遵守这些政策寻求建议和支持，必要时包括正式培训。– 注意，期刊的数据共享政策通常并不区分研究是由产业界还是学术界资助的。

• 考虑你将如何存储和管理数据及其他研究产出，并据此制定计划，包括是否需要额外或专项经费来支付相关成本。– 建议编制数据管理计划（DMP），资助机构和机构政策往往也要求编制。https://dmponline.dcc.ac.uk/ 等免费工具可协助创建 DMP。

• 确定你所在学科在数据共享方面是否存在标准与期望，以及数据存储库等现有基础设施。– 利用 https://fairsharing.org/ 等资源了解相关标准、政策、数据库与报告指南。– 确认你所生成的数据类型是否已有现成的存储库。若存在，学科专属存储库用于存放你的数据，其他数据类型则使用通用存储库。

• 熟悉有助于实现可重复性和版本控制的工具，尤其是针对计算工作（Markowetz 2015）。

• 在存在合适数据库的情况下，考虑对研究进行预注册（临床试验在合规数据库中注册是强制性的），以此减少分析中出现偏倚的可能性。

• 尤其是临床研究，应将研究方案作为经同行评议的文章发表，或者至少准备好与期刊编辑和同行评议人共享。– https://www.nature.com/protocolexchange/ 与 https://www.protocols.io/ 等免费工具可用于共享方法学知识。

• 如果你的目标期刊提供注册报告（registered report）选项，可考虑准备一份。

准备向期刊提交研究结果时

• 注册 ORCID 标识符，并鼓励合著者同样注册。

• 在 bioRxiv 等存储库中发布论文的预印本，使学界能够对你的工作给予反馈，并让你能够及早主张所有权并为自己的工作获得认可。

（续）

框 1（续）

• 准备数据与代码以便存入存储库，并将其提供给编辑和同行评议人。– 数据集和代码应使用存储库，而非补充信息文件。

• 考虑发表数据论文、软件论文或以方法为重点的论文，作为对传统研究论文的补充，尤其是当有助于理解和重复利用你研究的详细信息未包含在传统论文中时。

• 如果你的研究结果尚无定论，且显示比较组之间没有差异（“阴性结果”），也应将其发表。许多期刊接收此类论文。

• 在出版物中始终明确说明研究数据以及研究所生成或使用之代码的可获得性。– 如果数据的可获得性与再利用存在合理限制，应在数据可获得性声明中予以说明。– 尽可能在出版物中提供支持性数据集的链接——这有助于提高可重复性，并与论文引用次数的增加相关。

• 准备好向编辑和同行评审专家分享任何可能用于验证、重复或再现结果的支持性材料。– 许多存储库支持在发表前私下共享数据，并在需要时以保护同行评审专家匿名性的方式进行共享。

• 在参考文献列表和书目中引用你的研究所生成或再利用的任何持久、公开可用的数据集。

研究发表之后

• 准备好回应其他科学家提出的合理的数据再利用请求。– 不遵守期刊的数据共享政策可能导致论文被更正、发布关注声明或撤稿。

• 尽量将发现已发表工作中——无论你自己的还是他人的——诚实错误，视为科学自我纠错本质的积极组成部分。

• 请记住，透明且可重复地开展工作不仅有益于科学和社会，也有益于你作为研究者的声誉、生产力和影响力 (Markowetz 2015)。

#sec("7", [使研究出版更加开放和易于获取])

出版方可以促进透明度的第六个也是最后一个方面，涉及出版方作为组织的开放程度与可及性。这首先指出版方所分发的内容，其次指出版方提供的其他信息与资源的可及性。

#subsec("7.1", [开放获取与研究再利用许可])

以开放获取方式发表更多研究，使论文可免费且即时地在线获取，是提高透明度的一种显而易见的手段。每年以开放获取方式发表的学术文献比例正以 10–15% 的速度增长。2015 年，开放获取占已发表文章的 17% (Johnson et al. 2017)，而世界上最大的两本期刊——Scientific Reports 和 PLOS One——均为开放获取期刊。

开放获取出版不仅仅意味着对研究的获取；它还意味着通过宽松的版权许可促进研究的自由再利用与再分发 (Suber 2012)。开放获取期刊和文章通常依据知识共享署名许可（如 CC BY）发表，这意味着任何人都可以自由复制、分发、修改和改编该作品，前提是署名原作者（本章中的图即为此种做法的示例）。

以 CC BY 或等效版权许可发表研究成果，对于促进研究的可重复性十分重要，因为这使得已发表的研究成果能够被人类和机器高效地重复利用。采用这种方式，研究进展就不必因需要与研究者和机构协商再利用权利与协议而放缓。与此同时，通过引用承认既有工作的学术规范以及版权制度中关于署名的法律要求，将确保研究者为其贡献获得认可（Hrynaszkiewicz and Cockerill 2012）。

研究文献的再利用对于文本与数据挖掘研究至关重要，而借助对已发表文献的无限制获取与再利用，此类研究可以更高效地推进。出版商可以通过文本与数据挖掘政策及协议，使订阅期刊和开放获取期刊上发表的研究内容能够被再利用。出版商通常允许学术研究者以程序化方式访问其出版物（例如通过安全的内容应用程序编程接口（API）），以开展文本与数据挖掘研究（Text and Data Mining – Springer；Text and Data Mining Policy – Elsevier）。

#subsec("7.2", [开放的出版商（元）数据])

对于其他类型的内容（包括研究数据），出版商可以通过采用并制定内容许可标准来促进便捷的获取与再利用，这些标准使

再利用变得容易。2006 年，多家出版商签署了一份联合声明，同意不对研究数据主张版权（STM, ALPSP 2006）。出版商还推动了宽松的公有领域法律工具在研究数据和元数据中的应用。出版商 BMC 于 2013 年推出了一项默认政策：在其 250 多种期刊中发表的任何数据都将以公有领域形式提供，采用知识共享 CC0 弃权声明（Hrynaszkiewicz et al. 2013）。出版商还可以开放提供有关其内容目录的数据（元数据）。例如，Springer Nature 的 SciGraph 是一个面向学术领域的关联开放数据平台，汇集了来自资助机构、研究项目、会议、机构隶属关系和出版物的元数据（SciGraph）。许多出版商还将其所有出版物（无论订阅还是开放获取）的参考文献（引用列表）以“开放引文”形式公开提供（Shotton 2013; I4OC）。

除已发表的文章、期刊及相关元数据之外，出版商还可以公开共享其他信息。这包括调查结果（表 1）以及旨在提高透明度与可重复性的项目结果——例如围绕数据共享政策（Hrynaszkiewicz et al. 2017a）和研究数据管理（Smith et al. 2018）的项目。由出版商制作和整理的各种资源也可以提供给更广泛的群体使用（如 Scientific Data 2019）。

#subsec("7.3", [开放以促进协作])

出版商可以通过合作促进透明度。要促进更多可重复研究的发表，最大的政策与基础设施挑战只能通过多家出版商作为行业开展合作，并与支持研究实施和交流的其他组织——知识库、机构和持久标识符提供方——协作来应对。此类合作已取得的进展体现在数据引用（Cousijn et al. 2017）、数据政策标准化（Hrynaszkiewicz et al. 2017b）、提升可重复性的报告标准（McNutt 2014），以及通过 ORCID（https://orcid.org/organizations/publishers/best-practices）等持久识别计划对研究成果和研究人员进行溯源追踪等方面。所有这些因素综合起来，有助于出版商和更广泛的研究界切实改进研究交流，从而支持提升数据质量与可重复性。

#subsubsec("7.3.1", [学术交流的未来？])

在某些方面，学术交流的未来已经到来：动态的、可重复的论文（Lewis et al. 2018）、工作流发表、数据整合以及交互式数据、图表和代码都已成为可能，尽管规模相对较小。然而，这些创新的分布仍然极不均衡，已发表的学术论文大多数仍是基本静态的对象，PDF 格式依然受到许多读者的欢迎。与大多数科学进步一样，学术交流的进展往往不是通过巨大的飞跃实现的，

而是通过缓慢、稳定、渐进的改进实现的。然而，许多大型出版商已表达了对开放科学的强烈支持，并正在采取实际措施来引入和加强关于所有研究成果透明度的政策，将其作为提升可重复性的前提条件。研究人员应当预期期刊的透明度政策将持续扩展，并应为对其研究报告提出更高透明度要求做好准备（研究人员实用建议见框 1）。随着计算机化和论文机器可读性的不断提高，数据与代码的整合以及元数据的增强日益增加，将促进可重复性并催生新的研究质量评估形式。这将有助于研究界比不恰当的、基于期刊的影响因子指标更具体地评估单个研究项目。大型出版商将继续使其发表的内容类型多元化，并使业务多元化，逐步演变为面向研究人员和机构的服务提供方，在出版服务之外，将内容发现、研究计量、研究工具、培训和分析纳入其业务活动。技术和服务的实施只是实现可重复研究的一部分，而文化和行为层面的转变——以及展示可重复研究的价值与影响——将继续受到研究领域所有利益相关方政策的激励。监测透明度和可重复性政策的依从情况仍是一项挑战，但政策的日益标准化将有助于在依从性监测方面实现规模经济。

利益冲突 在撰写本章时，作者（IH）受雇于 Springer Nature。自 2019 年 7 月起，作者受雇于 Public Library of Science（PLOS）。两家雇主均未在本章的撰写或批准中发挥任何作用。

#sec-plain([参考文献])

#refs-list(([Allin K (2018) Research data: challenges and opportunities for Japanese researchers – Springer Nature survey data. https://figshare.com/articles/Research\_data\_challenges\_and\_opportunities\_ for\_Japanese\_researchers-\_Springer\_Nature\_survey\_data/6328952/1], [Announcement (2017) Towards greater reproducibility for life-sciences research in Nature. Nature 546:8], [Anon J (2013) Announcement: reducing our irreproducibility. Nature 496:398–398], [Astell M, Hrynaszkiewicz I, Grant R, Smith G, Salter J (2018) Have questions about research data? Ask the Springer Nature helpdesk. https://figshare.com/articles/Providing\_advice\_and\_guid ance\_on\_research\_data\_a\_look\_at\_the\_Springer\_Nature\_Helpdesk/5890432], [Baker M (2016) 1,500 scientists lift the lid on reproducibility. Nature 533:452–454], [Barbui C (2016) Sharing all types of clinical data and harmonizing journal standards. BMC Med 14:63], [Berghmans S et al (2017) Open Data: the researcher perspective – survey and case studies. https://data.mendeley.com/datasets/bwrnfb4bvh/1], [Björk B-C (2015) Have the “mega-journals” reached the limits to growth? PeerJ 3:e981], [Blohowiak BB (2013) Badges to acknowledge open practices. https://osf.io/tvyxz/files/?\_ga=2.252581578.297610246.1542300800-587952028.1539080384], [Bucci EM (2018) Automatic detection of image manipulations in the biomedical literature. Cell Death Dis 9:400], [Burton A et al (2017) The Scholix framework for interoperability in data-literature information exchange. D-Lib Mag 23:1], [Butler D (2000) BioMed central boosted by editorial board. Nature 405:384], [Callaghan S et al (2014) Guidelines on recommending data repositories as partners in publishing research data. Int J Digit Curation 9:152–163], [Colavizza et al (2019) The citation advantage of linking publications to research data. https://arxiv. org/abs/1907.02565], [Chan A-W et al (2017) Association of trial registration with reporting of primary outcomes in protocols and publications. JAMA 318:1709–1711], [Cobo E et al (2007) Statistical reviewers improve reporting in biomedical articles: a randomized trial. PLoS One 2:e332], [Cousijn H et al (2017) A data citation roadmap for scientific publishers. BioRxiv. https://doi.org/10.1101/100784], [Cousijn H et al (2018) A data citation roadmap for scientific publishers. Sci Data 5:180259], [Dorch BF, Drachen TM, Ellegaard O (2015) The data sharing advantage in astrophysics. Proc Int Astron Union 11:172–175], [Emerson GB et al (2010) Testing for the presence of positive-outcome bias in peer review: a randomized controlled trial. Arch Intern Med 170:1934–1939], [Eyding D et al (2010) Reboxetine for acute treatment of major depression: systematic review and meta-analysis of published and unpublished placebo and selective serotonin reuptake inhibitor controlled trials. BMJ 341:c4737], [Fang FC, Steen RG, Casadevall A (2012) Misconduct accounts for the majority of retracted scientific publications. Proc Natl Acad Sci U S A 109:17028–17033], [Ferguson AR, Nielson JL, Cragin MH, Bandrowski AE, Martone ME (2014) Big data from small data: data-sharing in the “long tail” of neuroscience. Nat Neurosci 17:1442–1447], [Freedman LP, Cockburn IM, Simcoe TS (2015) The economics of reproducibility in preclinical research. PLoS Biol 13:e1002165], [Garza K, Fenner M (2018) Glad you asked: a snapshot of the current state of data citation. https://blog.datacite.org/citation-analysis-scholix-rda/], [Giofrè D, Cumming G, Fresc L, Boedker I, Tressoldi P (2017) The influence of journal submission guidelines on authors’ reporting of statistics and use of open research practices. PLoS One 12: e0175583], [Goldacre B et al (2018) Compliance with requirement to report results on the EU Clinical Trials Register: cohort study and web resource. BMJ 362:k3218], [Graf C (2018) How and why we’re making research data more open. Wiley, Hoboken. https://www. wiley.com/network/researchers/licensing-and-open-access/how-and-why-we-re-makingresearch-data-more-open], [Grant R, Smith G, Hrynaszkiewicz I (2019) Assessing metadata and curation quality: a case study from the development of a third-party curation service at Springer Nature. BioRxiv. https://doi. org/10.1101/530691], [Grieneisen ML, Zhang M (2012) A comprehensive survey of retracted articles from the scholarly literature. PLoS One 7:e44118], [Hardwicke TE et al (2018) Data availability, reusability, and analytic reproducibility: evaluating the impact of a mandatory open data policy at the journal Cognition. R Soc Open Sci 5:180448], [Hrynaszkiewicz I, Cockerill MJ (2012) Open by default: a proposed copyright license and waiver agreement for open access research and data in peer-reviewed journals. BMC Res Notes 5:494], [Hrynaszkiewicz I, Shintani Y (2014) Scientific Data: an open access and open data publication to facilitate reproducible research. J Inf Process Manag 57:629–640], [Hrynaszkiewicz I, Busch S, Cockerill MJ (2013) Licensing the future: report on BioMed Central’s public consultation on open data in peer-reviewed journals. BMC Res Notes 6:318], [Hrynaszkiewicz I, Li P, Edmunds SC (2014) In: Stodden V, Leisch F, Peng RD (eds) Implementing reproducible research. CRC Press, Boca Raton], [Hrynaszkiewicz I, Khodiyar V, Hufton AL, Sansone S-A (2016) Publishing descriptions of non-public clinical datasets: proposed guidance for researchers, repositories, editors and funding organisations. Res Integr Peer Rev 1:6], [Hrynaszkiewicz I et al (2017a) Standardising and harmonising research data policy in scholarly publishing. Int J Digit Curation 12:65], [Hrynaszkiewicz I, Simons N, Goudie S, Hussain A (2017b) Research Data Alliance Interest Group: data policy standardisation and implementation. https://www.rd-alliance.org/groups/data-pol icy-standardisation-and-implementation], [Hrynaszkiewicz et al (2019) Developing a research data policy framework for all journals and publishers. https://doi.org/10.6084/m9.figshare.8223365.v1], [I4OC: initiative for open citations. https://i4oc.org/], [Inchcoombe S (2017) The changing role of research publishing: a case study from Springer Nature. Insights 30:13–19], [Ioannidis JPA et al (2009) Repeatability of published microarray gene expression analyses. Nat Genet 41:149–155], [Johnson R, Focci M, Chiarelli A, Pinfield S, Jubb M (2017) Towards a competitive and sustainable open access publishing market in Europe: a study of the Open Access Market and Policy Environment. OpenAIRE, Brussels, p 77], [Kidwell MC et al (2016) Badges to acknowledge open practices: a simple, low-cost, effective method for increasing transparency. PLoS Biol 14:e1002456. https://doi.org/10.1371/journal. pbio.1002456], [Kirk R, Norton L (2019) Supporting data sharing. NPJ Breast Cancer 5:8], [Kovanis M, Porcher R, Ravaud P, Trinquart L (2016) The global burden of journal peer review in the biomedical literature: strong imbalance in the collective enterprise. PLoS One 11:e0166387], [Leonelli S (2016) Open data: curation is under-resourced. Nature 538:41], [Lewis LM et al (2018) Replication study: transcriptional amplification in tumor cells with elevated c-Myc. Elife 7], [Li T et al (2016) Review and publication of protocol submissions to trials – what have we learned in 10 years? Trials 18:34], [Lin J (2018) Preprints growth rate ten times higher than journal articles. https://www.crossref.org/blog/preprints-growth-rate-ten-times-higher-than-journal-articles/], [Luther J (2017) The stars are aligning for preprints – the scholarly kitchen. https://scholarlykitchen. sspnet.org/2017/04/18/stars-aligning-preprints/], [Macleod MR, The NPQIP Collaborative Group (2017) Findings of a retrospective, controlled cohort study of the impact of a change in Nature journals’ editorial policy for life sciences research on the completeness of reporting study design and execution. BioRxiv. https://doi.org/10.1101/187245], [Markowetz F (2015) Five selfish reasons to work reproducibly. Genome Biol 16:274], [McGauran N et al (2010) Reporting bias in medical research – a narrative review. Trials 11:37], [McNutt M (2014) Journals unite for reproducibility. Science 346:679], [Michener WK (2015) Ten simple rules for creating a good data management plan. PLoS Comput Biol 11:e1004525], [Munafò MR et al (2017) A manifesto for reproducible science. Nat Hum Behav 1:0021], [Nature (2015) Ctrl alt share. Sci Data 2:150004], [Nature (2017) Extending transparency to code. Nat Neurosci 20:761], [Nature (2018) Checklists work to improve science. Nature 556:273–274], [Naughton L, Kernohan D (2016) Making sense of journal research data policies. Insight 29:84–89], [Nosek BA, Lakens D (2014) Registered reports. Soc Psychol 45:137–141], [Nosek B et al (2014) Transparency and openness promotion (TOP) guidelines. https://osf.io/xd6gr/?\_ga=2.251468229.297610246.1542300800-587952028.1539080384], [Nuijten MB et al (2017) Journal data sharing policies and statistical reporting inconsistencies in psychology. Collabra Psychol 3:31], [Peng RD (2009) Reproducible research and biostatistics. Biostatistics 10:405–408], [Percie du Sert N et al (2018) Revision of the ARRIVE guidelines: rationale and scope. BMJ Open Sci 2:e000002], [Pienta AM, Alter GC (2010) The enduring value of social science research: the use and reuse of primary research data. Russell. http://141.213.232.243/handle/2027.42/78307], [Piwowar H (2013) Altmetrics: value all research products. Nature 493:159], [Piwowar HA, Vision TJ (2013) Data reuse and the open data citation advantage. PeerJ 1:e175], [Piwowar HA, Day RS, Fridsma DB (2007) Sharing detailed research data is associated with increased citation rate. PLoS One 2:e308], [Polanin JR, Terzian M (2018) A data-sharing agreement helps to increase researchers’ willingness to share primary data: results from a randomized controlled trial. J Clin Epidemiol 106:60–69], [Prinz F, Schlange T, Asadullah K (2011) Believe it or not: how much can we rely on published data on potential drug targets? Nat Rev Drug Discov 10:712], [Rathi V et al (2012) Clinical trial data sharing among trialists: a cross-sectional survey. BMJ 345: e7570], [Robertson M (2017) Who needs registered reports? BMC Biol 15:49], [Rowhani-Farid A, Barnett AG (2016) Has open data arrived at the British Medical Journal (BMJ)? An observational study. BMJ Open 6:e011784], [Rowhani-Farid A, Barnett AG (2018) Badges for sharing data and code at biostatistics: an observational study. \[version 2; referees: 2 approved\]. F1000Res 7:90], [Rowhani-Farid A, Allen M, Barnett AG (2017) What incentives increase data sharing in health and medical research? A systematic review. Res Integr Peer Rev 2:4], [Savage CJ, Vickers AJ (2009) Empirical study of data sharing by authors publishing in PLoS journals. PLoS One 4:e7078], [Schmidt B, Gemeinholzer B, Treloar A (2016) Open data in global environmental research: the Belmont forum’s open data survey. PLoS One 11:e0146695], [Science D et al (2017) The state of open data report 2017. Digital Science, London], [Scientific Data (2019) Scientific Data recommended repositories. https://figshare.com/articles/Sci entific\_Data\_recommended\_repositories\_June\_2015/1434640], [SciGraph | For Researchers | Springer Nature. https://www.springernature.com/gp/researchers/scigraph], [Shamseer L, Hopewell S, Altman DG, Moher D, Schulz KF (2016) Update on the endorsement of CONSORT by high impact factor journals: a survey of journal “Instructions to Authors” in 2014. Trials 17:301], [Shotton D (2013) Publishing: open citations. Nature 502:295–297], [Simera I et al (2010) Transparent and accurate reporting increases reliability, utility, and impact of your research: reporting guidelines and the EQUATOR Network. BMC Med 8:24], [Smith R (2010) Classical peer review: an empty gun. Breast Cancer Res 12(Suppl 4):S13], [Smith G, Grant R, Hrynaszkiewicz I (2018) Quality and completeness scores for curated and non-curated https://figshare.com/articles/Quality\_and\_completeness\_scores\_for\_ datasets. curated\_and\_non-curated\_datasets/6200357], [Springer Nature (2018) Springer Nature launches Open data badges pilot – Research in progress blog. http://blogs.biomedcentral.com/bmcblog/2018/10/08/springer-nature-launches-opendata-badges-pilot/], [STM, ALPSP (2006) Databases, data sets, and data accessibility – views and practices of scholarly publishers. https://www.stm-assoc.org/2006\_06\_01\_STM\_ALPSP\_Data\_Statement.pdf], [Stuart D et al (2018) Whitepaper: practical challenges for researchers in data sharing. https://figshare.com/articles/Whitepaper\_Practical\_challenges\_for\_researchers\_in\_data\_sharing/5975011], [Suber P (2012) Open access. MIT Press, Cambridge. http://mitpress.mit.edu/sites/default/files/titles/content/9780262517638\_sch\_0001.pdf], [Taichman DB et al (2017) Data sharing statements for clinical trials. BMJ 357:j2372], [Teixeira da Silva JA (2015) Negative results: negative perceptions limit their potential for increasing reproducibility. J Negat Results Biomed 14:12], [Text and Data Mining | Springer Nature | For Researchers | Springer Nature. https://www. springernature.com/gp/researchers/text-and-data-mining], [Text and Data Mining Policy – Elsevier. https://www.elsevier.com/about/policies/text-and-datamining], [The NPQIP Collaborative Group (2019) Did a change in Nature journals’ editorial policy for life sciences research improve reporting? BMJ Open Sci 3:e000035], [UK Research and Innovation (2011) Common principles on data policy. https://www.ukri.org/funding/information-for-award-holders/data-policy/common-principles-on-data-policy/], [Vanpaemel W, Vermorgen M, Deriemaecker L, Storms G (2015) Are we wasting a good crisis? The availability of psychological research data after the storm. Collabra 1], [Vasilevsky NA, Minnier J, Haendel MA, Champieux RE (2017) Reproducible and reusable research: are journal data sharing policies meeting the mark? PeerJ 5:e3208], [Vines TH et al (2013) Mandated data archiving greatly improves access to research data. FASEB J 27:1304–1308], [Whitlock MC, McPeek MA, Rausher MD, Rieseberg L, Moore AJ (2010) Data archiving. Am Nat 175:145–146], [Wicherts JM, Borsboom D, Kats J, Molenaar D (2006) The poor availability of psychological research data for reanalysis. Am Psychol 61:726–728], [Wiley Open Science Researcher Survey (2016) https://figshare.com/articles/Wiley\_Open\_Science\_ Researcher\_Survey\_2016/4748332/2],))

#oa-note()
