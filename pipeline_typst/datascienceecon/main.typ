// 经济学与金融学的数据科学：方法论与应用
// 原书：Data Science for Economics and Finance: Methodologies and Applications
// 编者：Sergio Consoli, Diego Reforgiato Recupero, Michaela Saisana
// Springer, 2021（开放获取，CC BY 4.0）
// 中文翻译：坟头草

#import "template.typ": *

#set document(
  title: "经济学与金融学的数据科学：方法论与应用",
  author: ("Sergio Consoli", "Diego Reforgiato Recupero", "Michaela Saisana", "坟头草（译）"),
)
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.25cm, bottom: 2.1cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
         lang: "zh", region: "cn", hyphenate: false)
#set par(justify: true, leading: 0.85em, spacing: 0.8em,
        first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show: book

// ---------- 封面 ----------
#page(numbering: none, margin: (x: 2.2cm, top: 2.4cm, bottom: 2.2cm))[
  #v(2.2cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.14em)[DATA SCIENCE FOR ECONOMICS AND FINANCE]
    #v(0.3cm)
    #text(size: 9.5pt, fill: luma(120), tracking: 0.10em)[METHODOLOGIES AND APPLICATIONS]
    #v(1.2cm)
    #text(size: 30pt, weight: "bold")[经济学与金融学的]
    #v(0.45cm)
    #text(size: 30pt, weight: "bold")[数据科学]
    #v(0.7cm)
    #text(size: 17pt)[方法论与应用]
    #v(2.1cm)
    #text(size: 14pt)[塞尔吉奥·孔索利　迭戈·雷福尔贾托·雷库佩罗　米凯拉·赛萨纳　编]
    #v(0.45cm)
    #text(size: 10.5pt, fill: luma(80))[Sergio Consoli　Diego Reforgiato Recupero　Michaela Saisana]
    #v(0.55cm)
    #text(size: 11pt, fill: luma(90))[施普林格（Springer）　2021]
    #v(1.8cm)
    #text(size: 14pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 8.5pt, fill: luma(120))[原文 © 2021 编者及作者，CC BY 4.0 许可；本译本仅供学习交流。])
]

// ---------- 版权页 ----------
#page(numbering: none)[
  #v(4.6cm)
  #set par(first-line-indent: 0em, justify: false, leading: 0.85em)
  #align(center)[
    #text(size: 10pt)[
      *经济学与金融学的数据科学：方法论与应用*\
      原著：Sergio Consoli, Diego Reforgiato Recupero, Michaela Saisana（编）\
      *Data Science for Economics and Finance:\
      Methodologies and Applications*\
      Springer Nature Switzerland AG, 2021\
      ISBN 978-3-030-66890-7　ISBN 978-3-030-66891-4（eBook）\
      DOI: \#link("https://doi.org/10.1007/978-3-030-66891-4")[https://doi.org/10.1007/978-3-030-66891-4] \
      原文采用知识共享署名 4.0 国际许可协议（CC BY 4.0）。\
      中译本由坟头草翻译，仅供学习交流；原文版权归编者及作者所有。
    ]
  ]
]

// ---------- 目录 ----------
#set page(numbering: "i", header: none)
#show outline.entry.where(level: 1): it => {
  v(0.4em, weak: true)
  strong(it)
}
#outline(title: [目　录], depth: 2, indent: auto)

// ---------- 序言 ----------
#page(numbering: "i")[
  #fronthead("序　言")
  为了帮助修复冠状病毒大流行造成的经济和社会损害，我们需要一次变革性的复苏。早在 2019 年秋天，世界的社会和经济局势就已受到动摇：当时全球四分之一的发达国家正经历社会动荡，半数以上国家面临民粹主义威胁，其严峻程度前所未有。冠状病毒加速了这些趋势，我预计其后果将糟糕得多。改革社会的紧迫性将达到最高点。人工智能和数据科学将成为这种变革的关键推动力，它们有潜力彻底改变我们的生活方式并创造新的机遇。

  将数据科学和人工智能用于经济学与金融学，正在通过改进现有的经济预测数据分析方法，为科学家、专业人士和政策制定者带来益处，从而使我们的社会更好地为明天的挑战做好准备。

  本书是一个很好的例证，说明如何把欧盟委员会、美国和欧洲的大学、金融与经济机构以及多边组织的专业知识结合起来，从研究视角到政策评估，共同提出关于数据科学应用于经济学与金融学之益处的愿景。它展示了数据科学如何重塑商业领域，收录了新型大数据来源的实例，以及先进机器学习、自然语言处理、网络分析、时间序列分析与预测等方法在经济和金融领域的一些成功应用。与此同时，本书呼吁在经济与金融领域进一步采用这些新颖应用，使其充分发挥潜力，并支持政策制定者和相关利益攸关方推动社会的变革性复苏。

  我们不仅是在修复经济和社会所受的损害，目标更是为下一代建设更美好的世界。这些问题本质上是跨学科和全球性的，因此需要国际合作以及对协作工作的投入。我们最好去了解彼此正在做什么，去学习每个学科带来的工具和语言，并且最好从现在就开始。本书正是一个很好的起点。

  #v(0.6em)
  #align(right)[
    斯隆管理学院管理学教授 \
    罗伯托·里戈邦（Roberto Rigobon） \
    麻省理工学院应用经济学教授 \
    美国马萨诸塞州剑桥
  ]
]

// ---------- 前言 ----------
#page(numbering: "i")[
  #fronthead("前　言")
  国际组织、各国政府和中央银行所构想的经济与财政政策，在很大程度上依赖于经济预测，尤其是在我们最近经历的冠状病毒在全球蔓延这样的经济和社会动荡时期。然而，经济预测与即时预测（nowcasting）模型的准确性仍然成问题，因为现代经济会受到众多冲击，这使得预测和即时预测任务无论在短期还是中长期都极为困难。

  在这种背景下，将近年来的数据科学技术用于改进多种经济与金融应用的预测和即时预测，具有很大的潜力。当今可用的海量数据——即所谓的“大数据时代”——为经济学家和科学家开辟了巨大的机遇，前提是数据得到恰当的处理、加工、关联和分析。从过去仅靠少量观测和少数变量预测经济指数，到如今我们拥有数百万条观测和数百个变量。以前只能延迟数月甚至数年才能回答的问题，现在几乎可以实时得到解答。大数据、通过（深度）机器学习技术开展的相关分析，以及性能越来越强的硬件（云计算基础设施、GPU 等）的可用性，可以整合并增强各国和国际统计机构发布的公开汇总变量所承载的信息。通过降低粒度，数据科学技术能够揭示出这样的经济关系：当变量在众多产品、个人或时间段上被汇总时，这些关系往往并不明显。与此密切相关的是，信息通信技术的发展促成了多种决策工具的开发，帮助投资者做出决策。这一演进还催生了金融科技（FinTech，金融技术的缩写），其目标是利用前沿技术与传统金融方法竞争，提供金融服务。

  本书的灵感源于推动数据科学解决方案在经济学与金融学中应用的愿望，旨在全面描绘数据科学作为推动这些领域发展的新科学与技术范式的图景。因此，本书探讨了数据科学的广泛核心议题，从其基本概念、演进、技术挑战和基础设施，到它在经济和金融领域所扮演的角色及其带来的巨大机遇。此外，本书还展示了一些成功的应用案例，说明如何利用先进的数据科学解决方案从数据中提取新知识，以改进经济预测和即时预测模型。本书的主题处于学术界、统计机构和中央银行经济研究的前沿。而且，在过去几年里，欧洲及国际顶尖机构和大学出现了多个数据科学与经济学硕士项目。考虑到当前有众多举措正在推动数据分析在经济领域的应用，本书致力于突出数据科学与人工智能在经济和金融部门的成功应用。本书延续了最近出版的一本施普林格著作《医疗健康中的数据科学：方法论与应用》（*Data Science for Healthcare: Methodologies and Applications*），该书由塞尔吉奥·孔索利博士、迭戈·雷福尔贾托·雷库佩罗教授和米兰·佩特科维奇教授共同编辑，从不同数据分析角度探讨了医疗健康领域。

  #subsec("", "本书结构")
  本书涵盖数据科学在经济学与金融学中的应用，包括先进机器学习、大数据分析、语义网技术、自然语言处理、社交媒体分析和时间序列分析等，并特别关注模型可解释性。本书适合在国际组织、研究机构和企业中用作教学材料。全书以一篇关于数据科学技术在经济学与金融学中应用的导论开篇，随后是 13 章，展示具体数据科学技术在这些领域成功应用的故事，尤其涉及以下主题：用于经济分析的新型大数据来源与技术（例如社交媒体和新闻）；依托监督/无监督（深度）机器学习的大数据模型；用于构建经济和金融指标的自然语言处理（例如情感分析、信息检索、知识工程）；经济变量的预测与即时预测（例如时间序列分析和机器人交易）。

  #subsec("", "目标读者")
  本书面向所有参与经济学与金融学数字化、数据密集型研究的人员，帮助他们理解主要的机遇与挑战，熟悉（深度）机器学习的最新方法学发现，并学会使用和评估新型数据科学与人工智能工具及框架的性能。本书主要面向从事经济学与金融学数据科学技术的数据科学家、商业分析管理者、政策制定者、分析师、教育工作者和从业人员，也可作为相关学科和研究生的有用资源。有兴趣的读者将能够学习现代而有效的数据科学解决方案，为经济学与金融学创造切实的创新。建议潜在读者具备数据科学、经济学和金融学基本概念方面的先备知识，以便顺利理解本书。

  #v(0.5em)
  #align(right)[
    意大利伊斯普拉（VA）　塞尔吉奥·孔索利 \
    意大利卡利亚里　迭戈·雷福尔贾托·雷库佩罗 \
    意大利伊斯普拉（VA）　米凯拉·赛萨纳
  ]
]

// ---------- 致谢 ----------
#page(numbering: "i")[
  #fronthead("致　谢")
  我们感谢施普林格的 Ralf Gerstner 及其整个团队在出版过程中给予我们的大力支持。

  此外，特别感谢科学委员会成员认真审阅各自负责的章节（每章均由其中三到四位审阅），这大大提高了本书的质量。他们按字母顺序为：Arianna Agosto、Daniela Alderuccio、Luca Alfieri、David Ardia、Argimiro Arratia、Andres Azqueta-Gavaldon、Luca Barbaglia、Keven Bluteau、Ludovico Boratto、Ilaria Bordino、Kris Boudt、Michael Bräuning、Francesca Cabiddu、Cem Cakmakli、Ludovic Calès、Francesca Campolongo、Annalina Caputo、Alberto Caruso、Michele Catalano、Thomas Cook、Jacopo De Stefani、Wouter Duivesteijn、Svitlana Galeshchuk、Massimo Guidolin、Sumru Guler-Altug、Francesco Gullo、Stephen Hansen、Dragi Kocev、Nicolas Kourtellis、Athanasios Lapatinas、Matteo Manca、Sebastiano Manzan、Elona Marku、Rossana Merola、Claudio Morana、Vincenzo Moscato、Kei Nakagawa、Andrea Pagano、Manuela Pedio、Filippo Pericoli、Luca Tiozzo Pezzoli、Antonio Picariello、Giovanni Ponti、Riccardo Puglisi、Mubashir Qasim、Ju Qiu、Luca Rossini、Armando Rungi、Antonio Jesus Sanchez-Fuentes、Olivier Scaillet、Wim Schoutens、Gustavo Schwenkler、Tatevik Sekhposyan、Simon Smith、Paul Soto、Giancarlo Sperlì、Ali Caner Türkmen、Eryk Walczak、Reinhard Weisser、Nicolas Woloszko、Yucheong Yeung 以及 Wang Yiru。

  特别缅怀安东尼奥·皮卡列洛（Antonio Picariello）——一位备受敬重的同事和朋友，他在本书写作期间突然离世，未能看到本书出版。

  #v(0.5em)
  #align(right)[
    意大利伊斯普拉（VA）　塞尔吉奥·孔索利 \
    意大利卡利亚里　迭戈·雷福尔贾托·雷库佩罗 \
    意大利伊斯普拉（VA）　米凯拉·赛萨纳
  ]
]

// ---------- 正文 ----------
#set page(numbering: "1", header: none)
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
