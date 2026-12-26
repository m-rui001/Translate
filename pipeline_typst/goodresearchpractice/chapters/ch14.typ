#import "../template.typ": *
#import "../figures.typ": *

#chap(14, [电子实验记录本与实验设计助手])

#byline([Björn Gerlach, Christopher Untucht, and Alfred Stefan])

#affil-note(([B. Gerlach (\*)], [PAASP GmbH, Heidelberg, Germany], [e-mail: bjoern.gerlach\@paasp.net], [C. Untucht], [AbbVie Deutschland GmbH, Neuroscience Discovery, Ludwigshafen am Rhein, Germany], [e-mail: christopher.untucht\@abbvie.com], [A. Stefan], [AbbVie Deutschland GmbH, Information Research, Ludwigshafen am Rhein, Germany], [e-mail: alfred.stefan\@abbvie.com],))

#chap-outline((([1], [纸质实验记录本与电子实验记录本]), ([2], [寻找 eLN]), ([3], [eLN 的质量层级]), ([4], [实验设计方面的辅助]), ([5], [eLN 中与数据相关的质量方面]), ([6], [作为数据管理核心要素的实验记录本]), ([7], [实验的组织与记录]),))

实验记录对于最佳研究实践至关重要，并能确保

科学透明度和数据完整性。传统上，纸质实验记录本

（pLN）一直用于记录实验过程，但在

过去几十年间，电子工具的引入

改变了研究格局以及工作的开展方式。如今，

几乎所有的数据采集、分析、呈现和归档都借助

电子工具完成。电子工具的使用带来了许多新的可能性，也

带来了挑战，尤其是在记录和数据质量方面。

最大的障碍之一是在带有大量元数据的

不同设备上进行数据管理。透明度和完整性必须得到确保，

并且必须体现在实验记录本中的记录里。有鉴于此，电子

实验记录本（eLN）应运而生，使实验记录更加

简便，随着增强功能的开发，其使用逐渐变得更加广泛。

本章对 eLN 作总体概述

在科学环境中，重点关注支持质量所带来的优势

以及研究的透明度。本章就采用电子实验记录本（eLN）提供指导，

并举例说明如何在实验室中建立唯一的研究编号（Study-ID），以维持

并提升最佳实践。总体而言，本章强调了

eLN 在支持实验记录与可重复性方面的核心作用。

#kw-line[数据管理 · 实验记录 · 实验记录本 · 纸质与电子实验记录本 · 研究编号（Study-ID）]

#sec("1", [纸质实验记录本与电子实验记录本])

实验记录对于确保研究中的最佳实践至关重要，对于理解和评判数据完整性不可或缺。详细且结构化的记录既便于研究者承担责任，也便于数据的可追溯与可重复性。此外，它还可用于解决知识产权问题。历史上，这一工作一直通过在传统纸质实验记录本（pLN）中记录来完成。实验记录本（LN）被视为研究数据的主要记录场所，用于记录假设、实验、分析以及最终对数据的解释。最初，原始数据和初级数据直接记录在实验记录本中，并作为向科学界报告和展示数据的基础（图 1a），从而满足了透明且可重复的科学工作的需要。

随着电子工具进入实验室环境，情况变得复杂得多。如今大多数实验数据均以数字化方式采集，数据的总体数量与复杂性也显著增加（图 1b）。数据通常由某款软件应用程序采集，并由专用数据分析软件包等次级工具进行处理。这就形成了不同的数据库，其数据量和所生成数据的类型各不相同。此外，还存在不同处理层级的数据，使得辨认未处理的原始数据变得困难。实验数据还必须以结构化、可追溯且独立于项目或数据源的方式归档。这些关键问题需要新的数据管理方法，因为在当今的数字化环境中，传统纸质实验记录本已不再是可行的选择。

使用电子实验记录本（eLN）可以妥善应对当前数据在类型、积累速度和数量上的变化。能够用于记录流程某些方面的 eLN 是改进数据管理的第一步（图 1b）。最终，eLN 将成为数据存储与关联的核心工具，并将提高科学家之间的透明度与沟通，本章最后两节将对此进行讨论。

#figimg("14.1", [（a）传统数据流：纸质实验记录本是科研数据流的组成部分并服务于科研工作；（b）现代数据流：电子工具扩展并改善了数据管理。], "figures/f14_1.png", width: 86%)

尽管纸质和电子实验记录本各有优缺点（表 1），但研究者从使用纸质实验记录本（pLN）全面转向使用 eLN 终究是不可避免的。用于采集、分析的电子工具被广泛使用

#tableblock("14.1", [纸质实验记录本与电子实验记录本优缺点概览], table(columns: (0.2000fr, 0.4000fr, 0.4000fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[特征]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[纸质实验记录本]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[电子实验记录本]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据可及性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[访问受限，需要复印，研究人员离开实验室后常常无法获取]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[高级数据共享，可直接链接到各类文件]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据组织]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[按实验时间顺序记录并标注页码]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可灵活组织实验数据，可并行记录不同项目]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据呈现]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[所有电子数据都必须打印或注明引用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[通过链接直接访问大型数据文件]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[模板]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[无]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[借助模板促进文档记录]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[同行评议与信息共享]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[困难]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可向个人和群体授予查看/编辑权限]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[关键词检索]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[不可能]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可能]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[易用性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[易于使用、直观、灵活]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[多种不同解决方案，自行搭建（DIY）]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[审计追踪]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[以签名见证]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[以电子签名见证，对于自行搭建的电子实验记录本（eLN）并非总是简便易行]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[IT 支持]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[不需要]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[需要 IT 基础设施，跨设备可访问性并非总能实现]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[成本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[低]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可能较高]],
  table.hline(stroke: 0.9pt),
), note: none)

此外，数据管理使传统纸质实验记录本（pLN）在现代科学中变得不切实际。尽管如此，向电子实验记录本（eLN）的转换是渐进的，需要时间。若干研究团队记录并发表了他们的经验，讨论了建立 eLN 标准化使用所面临的最大障碍。Kanza 等人基于问卷调查进行了详细分析，聚焦于在学术实验室环境中应用 eLN 的潜在障碍（Kanza et al. 2017）。根据他们的结果，主要障碍是成本、易用性以及跨设备的可访问性。诚然，这些方面乍看之下似乎确实成立，需要仔细加以考虑。更深入的分析提供了解决这些问题的途径，因为定制解决方案的开发已经取得了进展。

如前所述，在采用 eLN 时，成本往往是需要克服的最大障碍。在这方面，pLN 具有明显优势，因为它几乎不需要任何基础设施。相比之下，eLN 的设备选项多种多样、差异悬殊，从免费软件到复杂的解决方案皆有，每位研究人员的成本最高可达数千欧元。不过，随着基于云的软件即服务（SaaS）产品可供按月订阅，这一情况正在发生变化。SaaS 的主要优势之一是软件版本始终保持最新。如今，许多此类 SaaS 解决方案以在线工具的形式提供，也可在防火墙内部使用，以获得最大

#tableblock("14.2", [实验室记录本不同复杂度级别概览], table(columns: (0.3000fr, 0.7000fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[类型]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[说明]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[纸质实验记录本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[以纸质形式报告完整的原始实验数据]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[自行搭建的电子实验记录本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[eLN 的最简单形式。存在多种可用作构建模块的可能性，并可将其组合以创建定制解决方案（例如 OneNote、MS Office 文档、Dropbox、OneDrive）]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[专用电子实验记录本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[用于报告和归档完整原始实验数据的复杂且专用的软件解决方案]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[系统性电子实验记录本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[如上所述，并包含完整的实验室库存管理系统]],
  table.hline(stroke: 0.9pt),
), note: none)

数据的保护。然而，大多数数字化解决方案需要搭建并更新相应的硬件和基础设施。

与 eLN 相比，pLN 无需 IT 支持，因此可立即使用、不会崩溃且操作直观。然而，在大多数情况下，数据无法直接使用，而必须打印出来；并且，一旦创建记录的科研人员离开实验室，就无法在传统实验记录本中进行全面检索。因此，纸质记录本的主要缺点是无法共享信息、无法关联电子数据、无法检索信息以及无法按关键词搜索。

不同类型的实验记录本（LN）汇总于表 2。pLN 可视为报告研究工作的首要场所。简单的电子工具，如文字处理软件或自己动手（DIY）解决方案（Dirnagl and Przesdzing 2017），可以电子格式实现这一点。DIY eLN 是在没有专用软件的情况下对电子数据进行有组织的整理，转而使用简单的软件和数据组织工具（如 Windows Explorer、OneNote、文本编辑器或文字处理软件）来记录和整理研究数据（关于如何创建 DIY eLN 的提示见本章最后两节）。与之相对，专用版和系统版 eLN 提供工作流程、标准数据录入以及检索与可视化工具等功能。系统性 eLN 还提供与实验室信息管理系统（LIMS）的额外连接，后者能够从不同方面组织日常实验室工作的信息，例如化学品、抗体、质粒、克隆、细胞系和动物的管理，以及用于安排仪器设备使用时间的日历。在正确获取超大规模数据集（如成像、下一代测序、高通量筛选）之后，eLN 应支持其存储与可访问性，成为存储、关联、编辑和共享信息的中心平台。

传统的 pLN 在学术环境中仍被广泛使用，可作为实验室工作记录的主要资源。简单版本的 eLN 可改进数据记录与管理，例如在检索、可访问性、模板创建和信息共享方面。然而，随着越来越多的工作在复杂的数字化实验室环境中开展，以及随之而来的数据管理方面的挑战，能够连接、控制、编辑和共享不同数据来源的 eLN 将成为至关重要的研究工具。

#sec("2", [寻找 eLN])

现有的 eLN 种类繁多，找到合适的解决方案可能是一项繁琐的工作。当需要覆盖不同研究领域时，这一点尤为困难。已有多篇发表的文章和网页就此问题提供了指导（下文各段进行了总结，表 3 中提供了延伸阅读资料）。然而，迄今为止尚未开发出一款适合所有情况的专用产品。若干独立

#tableblock("14.3", [已发表数据中关于 eLN 选择与使用情况的汇总], table(columns: (0.2100fr, 0.4200fr, 0.3700fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[作者与年份]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[标题]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[描述]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Rubacha et al. (2011)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对当前市场上可获得的电子实验记录本的综述]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对 2011 年市场上电子实验记录本的非常全面的分析；区分了五个不同类别]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Nussbeck et al. (2014)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[21 世纪的实验记录本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对电子实验记录本的一般性倡导；提供了关于其优势的良好背景信息]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Oleksik and Milic-Frayling (2014)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对协作式科研环境中出现的电子实验记录本设计及其实践的研究]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在物理学研究实验室中建立 DIY 电子实验记录本（OneNote）的全面用户体验]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Guerrero et al. (2016)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[某生物医学研究所中电子实验记录本的分析与实施]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对六种电子实验记录本（eLN）进行了相当全面的比较，并对其中两种产品（PerkinElmer 和 OneNote）作了更深入的考察]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Kanza et al. (2017)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[电子实验记录本：它们能取代纸质记录吗？]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[关于 eLN 使用的广泛而翔实的背景信息]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Riley et al. (2017)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[基于云的电子实验记录本在生物过程工程教学实验室中的实施与应用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[以教学实验室为例，介绍搭建 eLN（LabArchives）的实践指导]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Dirnagl and Przesdzing (2017)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[学术生命科学领域电子实验记录本袖珍指南]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[关于在学术实验室中搭建 eLN 的经验报告]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Maya]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[云端企业：实验室运营数字化]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[简要介绍若干将实验室设备与电子实验记录本相连接的商业工具]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Kwok b]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[如何选择电子实验记录本]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[选择电子实验记录本时需考虑的若干方面汇总]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Gurdon 研究所 c]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[电子实验记录本——面向潜在用户]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[关于不同电子实验记录本的全面且最新的指导]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[Atrium Research d]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[电子实验记录本产品]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[目前市场上可获得的电子实验记录本的最全面清单]],
  table.hline(stroke: 0.9pt),
), note: [a https://www.sciencemag.org/features/2017/02/companies-cloud-digitizing-lab-operations。b https://www.nature.com/articles/nphys3675。c https://www.gurdon.cam.ac.uk/research/resources/gurdon-elns。d https://www.atriumresearch.com/products-services/notebook/（2019 年访问）。])

部分解决方案是专为特定目的开发的，而其他 eLN 则提供了安装“程序内应用”的可能性。这些附加应用可为不同研究领域提供特定功能，例如用于克隆。

因此，第一步行动必须是明确研究部门的需求，并寻找合适的解决方案。该解决方案很可能仍无法覆盖所有特定要求，但应具备作为多种不同类型数据之中心资源的功能。这样，eLN 就成为各种形式信息的集中存储位置，并嵌入实验室环境中，以实现透明度和便捷的数据交换。理想情况下，eLN 是存储信息、支持研究过程以及精简和优化工作流程的场所。

为确定最佳解决方案，必须考虑以下几点：

#glist([该组织是否具备引入 eLN 的能力？研究部门必须依据不同参数判断 eLN 实施的可行性：], [财务资源：建立 eLN 在多年内可能成本高昂，尤其是在新近出现的“SaaS”（软件即服务）模式下，软件并非购买而是租用并按月付费。], [信息技术能力：研究部门内部须具备相关知识，以便搭建 eLN 并为用户提供培训以使其采用 eLN，或者至少配备一名受过培训的专职人员，能够解答日常问题并为新员工提供一些基础培训。], [技术基础设施：必须为研究部门提供并维护支持 eLN 的技术设备，尤其是在 eLN 托管于研究部门内部而非外部服务器时。], [eLN 应在何种层面上部署，其研究兴趣是什么？阐明这两点考虑即可大幅减少适用于研究实验室的潜在 eLN 数量。例如，覆盖更多研究领域的较大研究部门将需要通用型 eLN，而较小的团队则可以获得针对其特定需求量身定制的 eLN。药物化学就是一个具有非常特定解决方案的领域实例：用于此类实验室的 eLN 应具备绘制分子和化学反应路径的功能，而动物研究或图像分析实验室则不需要这些功能。清楚了解研究部门的需求和必要功能，将有助于选择正确的 eLN 资源。], [将使用哪些设备来运行 eLN 软件？许多研究人员要求在实验台或其他实验区域（例如进行活体显微成像）以及实验室内外其他设备（例如在设施中运行高通量机器人筛选）上能够“实时”创建或更新记录。或者，研究人员可能希望使用语音识别工具，或先准备手写笔记，然后再转录到自己电脑上更整洁、更有条理的记录中。还应注意，有些供应商可能会对在不同设备类型上运行其软件的应用收取额外费用。], [资助协议是否要求特定的数据安全/合规措施？有些资助机构要求将所有数据存储在特定的地理位置，以确保符合当地的数据保护法规（例如《通用数据保护条例》(GDPR)）。然而，有些 eLN 系统设计为仅将内容和数据存储在其自己的服务器（即“云端”）上，在这种情况下，可以协商解决方案，或者无法使用该提供商。], [考虑 eLN 的导出能力。这是一个非常关键的问题，因为 eLN 市场不断变化，相关公司可能不稳定。eLN 市场已存在近 20 年，在此期间出现了若干解决方案，有的消失，有的被其他公司收购。伴随着这些变化，用户面临某些相关风险，例如定价方案和/或数据格式可能发生变化，或者 eLN 可能停止服务。因此，我们认为以下要求是绝对必要的：所有数据都能轻松导出为一种可广泛读取、可供其他应用使用的格式。])

建议在研究单位内指定一名专人，负责拟定实验室需求大纲，接受有关可用技术解决方案的培训，并编制一份候选清单。随后，必须对系统进行测试。迄今为止我们接触过的所有 eLN 提供商都愿意提供免费试用版本供测试。此外，他们通常还为研究人员提供培训课程和在线支持，以帮助更快地适应系统。

选择 eLN 时，尤其是在学术界，一个重要问题始终是成本以及如何避免成本。关于使用开源软件（即带有某些限制的免费版本）还是自行构建（DIY）解决方案，存在一些争论。在此背景下，Atrium Research & Consulting 的网页是一个很好的资源，该机构是一家科学市场研究与咨询公司，提供了开源解决方案的全面清单（http://atriumresearch.com/eLN.html）。需要注意的是，开源并不总是真正的开源——往往只是对非商业组织免费使用。它们还可能带有一些限制，例如所有修改都必须在“源网站”上发布。然而，业界已准备好接受开源，涌现出许多例子，例如 Tomcat 或 Apache，根据我们的经验，它们正成为事实上的行业标准。选择开源软件时需要考虑的重要因素包括：

#glist([维护该系统的社区的活跃程度（例如 CyNote (https://sourceforge.net/projects/cynote/) 和 LabJ-ng (https://sourceforge.net/projects/labj/) 已多年未更新，而 eLabFTW (https://www.elabftw.net) 或 OpenEnventory (https://sourceforge.net/projects/enventory/) 似乎得到了积极维护。], [文档系统的成熟度与结构。], [如果预期用途处于受监管环境中，则本地 IT 部门必须承担起责任。])

开源软件，尤其是在最佳文档记录实践的背景下，会产生风险，这些风险需要被处理并加以缓解。这包括确保质量体系本身的完整性，并保证数据完整性和防止数据丢失。据我们所知，大多数开源解决方案无法保证这一点。这也是不存在全球性开源电子实验记录本（eLN）的原因之一：没有能够被问责并承担起确保数据完整性责任的所有者。

SaaS 模式通常以云服务作为基础设施，例如 Amazon Web Services 或 Microsoft Azure。这些服务为基于 Web 的 eLN 提供基础，非常易于搭建、测试和使用。这些系统对较小规模的组织具有显著优势，值得对其进行评估。它们以更实惠的价格提供真正专业的数据中心服务，不仅吸引了较小的研究单位，也吸引大型制药公司转向采用 SaaS 解决方案以节省成本。

#sec("3", [eLN 的质量层级])

原则上，eLN 的“质量特征”可归为三类，在选择或建立 eLN 时必须加以考虑：（1）系统，（2）数据和（3）支持。

与系统相关的特征指软件的功能和能力：

#glist([不同的用户权限：能够创建不同的用户级别，例如在 eLN 内“不共享”、只读、评论、修改或创建内容，是其主要优势之一。通过直接访问和精细调整的用户级别来共享信息，既允许对信息进行个别共享，又能在需要时实现完全的透明度。], [审计追踪：在此必须提及一项非常重要的电子记录法规，即 CFR21 第 11 部分。CFR 代表 Code of Federal Regulations（美国联邦法规），第 21 编对应美国食品药品监督管理局（FDA）的法规，而第 21 编第 11 部分与电子记录和电子签名有关。它规定了电子记录和电子签名被视为值得信赖、可靠且等效于纸质记录的标准（https://www.accessdata.fda.gov/scripts/cdrh/cfdocs/cfcfr/CFRSearch.cfm?CFRPart=11）。因此，在选择 eLN 供应商时，产品符合这些法规十分重要，因为这将确保妥善的记录保存。在此，妥善的记录保存意味着软件应用中实现了完整的审计追踪。], [归档：科学家需要不断地访问和审查研究实验。因此，访问和检索与实验相关的信息是一项基本要求。归档面临的挑战在于数据在未来的可读性和可访问性。在选择用于归档数据的 eLN 时，必须考虑以下几点：])

– 数据格式在未来的可持续性始终存在不确定性，当原始数据以专有格式保存时尤为重要（原始数据格式困境促成了多项旨在使数据格式标准化和协调统一的举措）。

– eLN 可能导致对供应商和系统本身的依赖。

——目前大多数 IT 系统不具备归档数据并将其从应用程序中导出的能力。这导致电子实验记录本（eLN）实际上成为数据采集系统，随着数据量的增加，其性能会随时间推移而下降。

与数据相关的特性涉及处理不同科学记数法和命名法的能力，但最重要的是支持研究者设计、执行和分析实验。对于科学记数法和命名法，需要支持所谓的命名空间，以及以开放、通用的数据格式导出与实验相关的元数据的能力。目前正在开发若干工具，旨在协助研究者设计、执行和分析实验。这些工具将提升并增强实验数据的质量，从而为从纸质实验记录本（pLN）转向电子实验记录本（eLN）创造有意义的激励。后续各节将详细探讨这一点。

与支持相关的质量特性影响支撑系统和数据的基础设施的稳定性与可靠性。最基本的问题是硬件的可靠性与维护。与此相应，必须提供快速以太网和互联网连接，以确保加载数据时等待时间较短。必须确保系统的安全性，以防止第三方入侵，这可以通过设置适当的防火墙保护和病毒扫描来解决。相应地，纳入系统定期更新程序也非常重要。相比之下，由社区开发的开源软件可能难以确保这一点。只要社区保持积极参与，软件安全性通常能够得到维护。然而，如果没有负责任的供应商，情况可能会迅速且无预警地发生变化。只有采用系统化的方法，才能确保对风险以及增强、升级和补丁的影响进行评估。

#sec("4", [实验设计方面的辅助])

实验设计（DOE）于 1920 年由 Ronald Aylmer Fisher 及其团队首次提出，旨在描述实验的各种变异性及其对结果的影响。DOE 也指一种统计规划程序，包括比较、统计重复、随机化（见“盲法与随机化”一章）和区组。设计实验可能是实验阶段最关键的部分，因为在此引入的误差决定了实验的进展，且往往无法在后期阶段纠正。因此，在早期阶段咨询有经验的研究者、统计学家或 IT 支持人员可以改善实验结果。目前已存在许多在 DOE 规划阶段支持研究者的工具。尽管

这些工具大多需要购买，但也有一些可免费获取，例如脚本语言 R，它在统计学家中被广泛使用，并提供了大量附加脚本（Groemping 2018）。

用于临床前体内研究设计与分析的交互式工具的一个例子，是基于 R 应用程序（R-vivo）MANILA（MAtched ANImaL Analysis，匹配动物分析）的在线工具。R-vivo 是一个 R 软件包的基于浏览器的界面，主要用于改进和完善临床前干预研究的实验设计与统计分析。分析功能分为两个主要子类别：干预前分析和干预后分析。两个部分都需要特定的数据格式，应用程序会自动检测最适合上传到系统的文件格式。其中实现了基于匹配的建模方法，用于分配最优的干预组，随机化和功效计算充分考虑了干预前基线时复杂的动物特征。该工具提供的建模方法及其开源、基于网络的软件实现使研究人员能够开展具有充分统计功效且完全盲法的临床前干预研究（Laajala et al. 2016）。

体内研究的另一个值得注意的解决方案是国家替代、优化和减少动物研究中心（NC3R）提供的免费实验设计助手（Experimental Design Assistant，EDA）。NC3R 是一家总部位于英国的科研组织，致力于寻找替代、优化和减少研究中使用动物的解决方案（https://www.nc3rs.org.uk/experimental-design-assistant-eda）。作为目标之一，NC3R 开发了 EDA，这是一个在线网络应用程序，可对各项实验信息进行规划、保存和共享。该工具允许建立实验计划，其引擎会提出评述并就如何改进实验提出建议。相关网站包含大量关于实验设计的信息和建议，以避免此前已指出的诸多问题，包括未能避免主观偏倚、使用错误的动物数量以及随机化方面的问题等。这一支持工具及相关资源可实现更好的实验设计并提高研究质量，是电子研究设计工具的优秀范例。将这些在线工具与电子实验记录本（eLN）结合使用，将提高科学研究质量与可重复性。

#sec("5", [eLN 中与数据相关的质量方面])

除对实验设计的支持外，另一个与数据相关的质量考量涉及元数据。元数据是其他研究人员理解实验所需的重要信息。元数据通常由程序本身生成，需要研究人员手动整理才能达到完整。原则上，输入系统的元数据越多，数据的价值就越高，因为这样可以更详细地对其进行分析和理解，从而在后续实验中可重复。

关于如何处理元数据的详细指导见“数据存储”一章，其背景是 FAIR 原则和 ALCOA。简言之，ALCOA（及其近期扩展版本 ALCOAplus）是 FDA、WHO、PIC/S 和 GAMP 用于指导确保数据完整性的行业标准。该指南指出了几个重要方面，这也解释了该缩写的含义：

#glist([可归属（Attributable）：谁获取了数据或执行了某项操作，在何时进行？], [清晰、可追溯且持久（Legible, Traceable and Permanent）：你能否读取数据及任何条目？], [同步记录（Contemporaneous）：是否在事件发生时即予记录？是否有时间戳？], [这是数据首次被记录的地方吗？原始数据是否也已保存？], [准确：所有细节都正确吗？])

额外的“加”项包括以下方面：

#glist([完整：是否包含所有数据（是否对样本进行过任何重复或再分析）？], [一致：所有要素是否按时间顺序记录？分析的所有要素是否按预期顺序标注了日期或时间戳？], [持久：所有记录和笔记是否在较长时期内得以保存？], [可获取：在记录的生命周期内，能否访问数据以供审阅？])

这些指导原则既可用于纸质实验记录本（LN），也可用于电子实验记录本，研究人员在记录实验时都可以提出这些问题。然而，eLN 可以通过采用遵循这些指导原则的模板来支持遵循上述规定，从而提高数据的透明度和可信度。电子系统可以借助“元数据”帮助管理所有这些要求，而纸质实验记录本更难确保这一点，或者至少需要调整某些习惯。

落实这些原则是重要的第一步。然后，还需要考虑数据将在不同系统之间传输。将数据从一个专用系统传输到另一个专用系统往往容易出错，例如复制粘贴错误、元数据丢失、格式不同等。因此，每当复制信息时都必须考虑到这一点，尤其是当数据在一个程序中进行处理、然后存储到另一个程序中时。还必须确保数据处理能被其他研究人员重现。这一步骤应记录在 LN 中，而 eLN 可以通过链接到文件的不同版本提供有价值的支持。处理原始数据的应用程序数不胜数，它们各有自己的文件格式。理想情况下，这些文件保存在数据库（eLN 或应用程序数据库）中，eLN 可以通过专用接口（应用程序编程接口，API）在分析软件与数据库之间建立连接。这一步确保元数据得以保持。通过在存储位置选择数据、同时仍使用专用软件，可以确保不同应用程序之间对数据的无缝连接和使用。对于某些应用程序，该问题通过专用的数据传输协议得以解决，这些协议为数据的导出和导入提供了格式。使用专用 API 所面临的挑战

已被多个组织认识到，并促成了若干倡议的建立，包括 Pistoia Alliance（https://www.pistoiaalliance.org）和 Allotrope Foundation（https://www.allotrope.org）。这些倡议旨在与供应商、软件制造商和制药公司合作，定义开放的数据格式。特别是，Allotrope 已为某些技术发布了数据格式，这将成为将 eLN 有效且可持续地整合进实验室环境的必要条件。因此，值得花时间寻找支持研究数据的存储、维护和传输的解决方案。

#sec("6", [作为数据管理核心要素的实验记录本])

当今的研究人员面对大量原始数据文件，在许多情况下，这些文件往往停留在彼此分离的数据生成与分析系统中。此外，科学家通过一次实验所能产生的数据量呈指数级增长。来自组学和成像方法的大型数据集在科研工作中产生了新的数据流，而这些数据流根本没有被电子实验记录本（eLN）捕获，主要原因在于缺乏连通性。因此，eLN 需要一种结构化的方法来将所有实验数据与原始数据关联起来（图 2）。这很有可能仍然可以通过纸质实验记录本（pLN）来实现，但来自数字工具的支持显然具有优势，其形式可以是专用的 eLN，甚至可以是自行搭建（DIY）的方式。无论如何，该方法都必须从科学家自身对集成数据管理系统的标准出发进行演进，以满足若干要求：知识产权的产生过程记录、集成的原始数据存储与链接解决方案，以及加强与实验室设备、同事和科学界的连通性。

若干 eLN 提供用于生成文档的用户界面：无论创建何种类型的文档，eLN 都应作为起点，创建一个唯一的研究编号（Study-ID），并直接添加、或至少链接该科学家的身份凭证信息到该文档。有些 eLN 要求输入一些基本信息，如项目、所用方法或参与合作的同事，并会据此汇编一份包含若干关键元数据的项目主文件。随后，现有的文件（如方案或数据包）可以链接到该主文件中。eLN 中的项目主文件相当于一张地图，勾勒出属于同一项目的科学实验全貌。在 DIY 方式中，这些步骤也可以在文件夹系统（如 OneNote、Windows Explorer 等）中手动创建，并以文字处理软件文件（如 MS Office Word）或 OneNote 页面内的一页来创建主文件。当然，这也可以在 pLN 中实现，但同样地，对信息进行结构化整理并保持全局概览需要付出更多精力。在所有情况下，科学实验过程的每一步都可以由 eLN 自动追踪或手动追踪，以便快速定位数据并实现高可重复性。即使被复制到别处，借助唯一的研究编号，也很容易恢复并识别其归属。在一系列实验或项目结束时，研究人员或 eLN 内的人工智能会决定将哪些文件汇集到一个 PDF 文件中，经过校对后，可由某人将该项目标记为已完成。由此，最终文档（最好为 PDF 文件形式）将不仅包含一些主要文件，还包含带有各研究编号的主文件，这些研究编号

#figimg("14.2", [以电子实验记录本/实验室信息管理系统（eLN/LIMS）为中心的实验室工作流程。], "figures/f14_2.svg", width: 88%)

所有数据集，可在组织的服务器范围内搜索和识别。这还将允许使用智能搜索词，使实验数据的组织变得非常简便。

为组织内各项目设置唯一研究标识符（Unique Study-ID），是将各类文档和数据文件关联到同一项目的关键前提（关于如何建立，见下一节）。在项目的数据生成阶段、甚至从一开始就使用电子实验记录本（eLN）作为管理软件来连接各个环节，可使研究人员免于在项目结束时仓促行事。此类软件可方便地与现有的实验室库存管理系统（LIMS）结合，不仅履行记录职责，还能带来项目映射的价值。

无论如何，增强的连接性是实现透明度成功的关键。增强的连接性可以理解为不同地点之间以及不同科研人员之间的连接。就不同地点而言，研究人员可以在办公室和实验室区域通过 eLN 访问数据，例如实验方案。平板电脑可以方便地放在实验台旁边，显示可通过书面或语音备注进行修订的方案。计时器和计算功能并不

新鲜，但它们构成了日常实验室工作必不可少的部分，需要能够便捷地使用。在非常先进的应用中，增强的连接性通过实验室护目镜中的摄像头辅助来实现，用以捕捉实验的关键步骤。如果与光学字符识别（OCR）和人工智能（AI）相结合，用于识别所使用的设备和材料并记录备注，那么最终的照片记录就可能成为文档记录的一部分。试剂瓶上的信息将可被检索，并可轻松重新订购。与化合物数据库的连接只需点击一下即可提供分子量信息，可帮助研究人员在实验过程中核查化合物浓度。一台能够连接实验室设备的平板电脑可用于显示隔壁的离心机已就绪，或无菌工作台或显微镜有空位。这些优势使得无需额外费力即可实现无缝、透明且详细的文档记录。

组织内研究人员之间的连接性可以通过使用电子工具以另一种方式加以优化。在某个阶段，结果可能需要以幻灯片的形式在会议上向他人展示。假设采用了最佳的会议实践，这些幻灯片将被上传到某个文件夹或 SharePoint 中。过一段时间后，可能有必要再次访问上传到 SharePoint 的文件中所展示的数据。SharePoint 知识通常缺乏与原始数据以及与未参加特定会议的研究人员之间的连接。然而，为项目文件设置唯一标识符将使其可被检索，甚至可能使 SharePoint 数据集合变得多余。来自演示的反馈和数据讨论的结果可以直接添加到一组数据中，而不是添加到对原始数据进行解读的演示文稿中。数据生成、从不同方面对其进行的解读和讨论，以及随后的想法产生、再分析和新实验，这一整个过程在使用电子工具后可以变得更加透明。eLN 还可能用于提高想法和实验工作归属的清晰度。

#sec("7", [实验的组织与记录])

唯一的研究编号（Study-ID）是进行恰当且透明的记录与数据管理的重要组成部分。建立一种结构化的方法来获取实验数据是相当直接的，尽管这需要自律。无论使用何种实验记录本（LN），所有实验室环境都应使用唯一的研究编号。这里以 DIY 电子实验记录本（DIY eLN）为例来讨论如何组织数据，这可以借助 OneNote 等通用软件实现（如 Oleksik 和 Milic-Frayling（2014）所述），也可以在 Windows 资源管理器和 Word 等文本编辑程序中实现。专用的 eLN 会自动提供研究编号，但在 DIY eLN（或 LN）的情况下，必须由研究人员自行设置和组织。存在多种可能性，人们可以富有创意但保持一致，以避免任何混淆。研究编号不仅有助于识别实验，还能帮助科学家总体上组织其数据。因此，它应当保持简单且易读。

#tableblock("14.4", [实施唯一 Study-ID 系统的示例], table(columns: (0.1400fr, 0.1900fr, 0.1700fr, 0.2700fr, 0.2300fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验类别编号]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验类别描述]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[类别内的实验编号]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[示例文件名]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[唯一标识符（可进一步区分以标注材料）]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[01]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[IHC – 脑]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[01 02 …]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[01.01 处理 X 的效应 01.02 针对 01.01 的验证性实验 …]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[01.01 01.02 …]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[02]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[SH-SY5Y]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[01 02 …]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[02.01 雷帕霉素滴定以检测纤维长度 02.02 处理 Y 后的基因表达分析 …]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[02.01 02.02 …]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[03]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[原代皮层细胞]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[01 02 …]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[03.01 用于测定处理 G 后蛋白质表达的 Western blot 分析 03.02 检测 X 与 Y 相互作用的 X 下拉实验 …]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[03.01 03.02 …]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[04]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[…]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[…]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[…]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[…]],
  table.hline(stroke: 0.9pt),
), note: none)

一种可能的标记策略是纳入日期，可根据偏好采用多种格式（如 DDMMYY、YY-MM-DD、YYMMDD）。不过，建议就一种格式达成一致，并在整个研究单元中统一使用。例如，后一种格式（YYMMDD）的优点是：若用作文件名的前缀，或在更理想的情况下用作后缀，文件就会直接按日期排序。用作后缀时，具有相同起始名称的文件将始终按日期排序。若同一天计划进行多项实验，可以添加一个以字母形式表示的简短附加后缀来区分各实验（YYMMDD.A 和 YYMMDD.B）。这样的唯一标识符可以在实验计划当天创建，并应始终贯穿整个实验用于标识实验材料（如用于标记细胞培养板、试管、免疫组织化学载玻片、Western blot 等）。此外，建议在文件夹名称中添加更多信息以获得更清晰的概览，而对临时性物品或标记空间有限的物品（如细胞培养板和试管）仅使用 Study-ID 和简短编号。

对实验进行分类的另一种可能性是使用由研究者创建的“结构化”编号和类别，再利用流水编号来生成唯一 ID。表 4 给出了可能的类别示例。研究者在此可以发挥创造力，建立一套适合自己的系统。其主要目的是建立一个透明的系统，以便能够准确追溯实验室中的每个样品。

人们发现，这对于可能需要再次分析的样品尤其有用，例如半年后再次进行免疫印迹以用不同抗体染色的细胞裂解物。要达到这种组织程度，试管只需标记一个由几位数字组成的编号。以表 4 为例，六个试管分别标记为 Study-ID（03.01）加上一个区分试管的附加编号（如 03.01.1 至 03.01.6）。这一方法清晰地标识了实验 03.01 的裂解物，即在六种不同条件组合下用物质“G”处理的原代皮层细胞的裂解物。如果实验室中的所有实验材料都采用这种标记系统，就能确保每个物品都能被明确识别。

这一唯一标识符应用于实验期间在每台设备上创建的所有文件。如果同一研究单元中有多名研究者采用此类系统，则还需创建另一个前缀（如姓名首字母），或为每位研究者建立专用文件夹，以避免混淆。该系统也可用于组织存放各项不同实验的文件夹。为了更易于了解一项实验的全部内容，每个文件夹中应有一个主文件，提供该实验的基本信息。该主文件可以是一个始终由同一模板生成、包含一项实验最重要信息的文本文件。这类模板易于创建，可简化实验室工作，为 eLN 相较 pLN 提供了优势。主文件的模板至少应包含以下各节或指向获取信息位置的链接：

(a) 含唯一 ID 的页眉 (b) 研究者姓名 (c) 日期 (d) 项目 (e) 实验目的 (f) 试剂与材料 (g) 实验步骤 (h) 原始数据存储文件夹的名称或路径（若与上级文件夹不同） (i) 结果 (j) 分析 (k) 结论 (l) 参考文献

主文件应以 PDF 格式保存，并应加盖时间戳，以妥善记录其创建时间。使用主文件需要得到组织的同意、研究者的坚持以及控制机制。取决于组织情况和定期采用的方法，书面标准操作规程（SOP）可以确保一致的实验质量水平。这些文件可以轻松复制到主文件中，只需记录潜在的偏离。建议对完整的实验文件夹进行备份或归档。具体如何实现取决于设施的基础设施。一种可能是，为每位研究者按年归档文件，或者仅在研究者离开实验室时归档。

这带来了很大的灵活性，使查找某些实验比在纸质实验记录本（pLN）中方便得多。这种简单的电子化组织方式结合了 pLN 与电子实验记录本（eLN）的优势：所有电子文件可以存储在一处或直接链接，并且可以进行电子检索，从而在不产生任何额外成本的情况下提高透明度。

结构良好的科学数据可以更容易地迁移到 eLN，甚至 eLN 系统的变更也不会对原始文件的组织产生破坏性影响。基于对数据记录的要求，我们提出以下步骤，以建立更好的数据记录政策，最终提高数据的可重复性：

1. 确定最适合您需求的系统：

在实验室环境中记录数据的方式多种多样。

确定适合实验室特定要求的最佳方法可以优化工作流程，从而节省时间和资源。

2. 组织您的数据：

结构良好的数据提高了查找和检索信息的可能性。

使用唯一的研究 ID（Study-ID）是实现这一目标的良好步骤。

3. 组织数据来源和存储位置：

整理数据存储位置、将其与实验记录相关联并考虑备份方案，对于透明度至关重要。

在研究单元内就最低运行标准达成一致，以满足长——

在研究单元内商定满足长期需求的最低操作标准，例如遵守 ALCOA、实验的设计与记录

或知识产权归属规定。5. 修订你的数据策略，并寻求改进：

寻找能够实现更好连通性并简化文档记录的工具。

总之，文档记录是良好研究实践的核心，必须妥善执行，以建立透明度并确保数据完整性。采用电子实验记录本（eLN）并养成常规应用的习惯，将有助于实现这一良好实践。研究人员自身必须投入时间和资源，通过测试不同供应商来为其研究单元确定合适的工具。一旦确定了合适的工具，只有定期培训和持续鼓励才能确保文档记录的可持续实践。

#sec-plain([参考文献])

#refs-list(([Dirnagl U, Przesdzing I (2017) A pocket guide to electronic laboratory notebooks in the academic life sciences \[Version 1; Referees: 4 Approved\]. Referee Status 1–11. https://doi.org/10.12688/f1000research.7628.1], [Groemping U (2018) CRAN task view: design of experiments (DoE) & analysis of experimental data. https://CRAN.R-project.org/view=ExperimentalDesign], [Guerrero S, Dujardin G, Cabrera-Andrade A, Paz-y-Miño C, Indacochea A, Inglés-Ferrándiz M, Nadimpalli HP et al (2016) Analysis and Implementation of an electronic laboratory notebook in a Biomedical Research Institute. PLoS One 11(8):e0160428. https://doi.org/10.1371/journal. pone.0160428], [Kanza S, Willoughby C, Gibbins N, Whitby R, Frey JG, Erjavec J, Zupančič K, Hren M, Kovač K (2017) Electronic lab notebooks: can they replace paper? J Cheminf 9(1):1–15. https://doi.org/10.1186/s13321-017-0221-3.], [Laajala TD, Jumppanen M, Huhtaniemi R, Fey V, Kaur A, Knuuttila M, Aho E et al (2016) Optimized design and analysis of preclinical intervention studies in vivo. Sci Rep. https://doi. org/10.1038/srep30723], [Nussbeck SY, Weil P, Menzel J, Marzec B, Lorberg K, Schwappach B (2014) The laboratory notebook in the twenty-first century. EMBO Rep 6(9):1–4. https://doi.org/10.15252/embr.201338358.], [Oleksik G, Milic-Frayling N (2014) Study of an electronic lab notebook design and practices that 592 emerged in a collaborative scientific environment. Proc ACM Conf Comput Support Coop Work CSCW:120–133. https://doi.org/10.1145/2531602.2531709], [Riley EM, Hattaway HZ, Felse PA (2017) Implementation and use of cloud-based electronic lab notebook in a bioprocess engineering teaching laboratory. J Biol Eng:1–9. https://doi.org/10.1186/s13036-017-0083-2], [Rubacha M, Rattan AK, Hosselet SC (2011) A review of electronic laboratory notebooks available in the market today. J Lab Autom 16(1):90–98. https://doi.org/10.1016/j.jala.2009.01.002],))

#oa-note()
