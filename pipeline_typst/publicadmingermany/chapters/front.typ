#import "../template.typ": *

// ---------- 丛书页 ----------
#page(numbering: "i", header: none)[
  #set par(first-line-indent: 0pt)
  #v(1.8cm)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, weight: "bold", fill: accent)[国际行政科学学会丛书：治理与公共管理]
  #v(0.5em)
  #text(font: "Times New Roman", size: 11pt)[IIAS Series: Governance and Public Management]
  #v(0.8em)
  #line(length: 100%, stroke: 0.8pt + accent2)
  #v(0.8em)
  #set par(justify: true, leading: 0.85em, spacing: 0.8em)
  #text(size: 10pt)[
    国际行政科学学会（International Institute of Administrative Sciences，IIAS）致力于在全球范围内设定治理议程。丛书由保罗·乔伊斯（Paul Joyce）主编。

    为覆盖其会员的多样性，IIAS 设立了四个分支机构：

    #list-item([–], [欧洲公共行政小组（EGPA）])
    #list-item([–], [国际行政学校与学院协会（IASIA）])
    #list-item([–], [拉丁美洲公共行政小组（LAGPA）])
    #list-item([–], [亚洲公共行政小组（AGPA）])

    *治理与公共管理丛书*

    这套关于治理与公共管理的 IIAS 丛书，其关注点与广度体现了国际行政科学学会的关切。该学会成立于 1930 年，汇集了世界各地的学者与政府。学会的工作既支持实务工作者，也支持学者：它鼓励产出关于公共治理与公共管理的相关知识，并促进这些知识的传播与运用。

    本丛书旨在收入具有前瞻性、注重理论与实践、建立在对经验现实深刻理解之上，并就改善公共治理与公共管理提出理念与对策的著作。这意味着，丛书不仅包括关于原因与结果的事实，也包括对未来公共治理与管理具有积极意义的行为与战略构想。丛书将就未来十年公共治理与管理面临的重大挑战——例如可持续发展、气候危机、技术变革与人工智能、贫困、社会排斥、国际合作与开放政府——提出应对观点。

    丛书中的所有著作均经过帕尔格雷夫严格的同行评审程序：https://www.palgrave.com/gb/demystifying-peer-review/792492

    有关本丛书的更多信息，请访问：http://www.palgrave.com/gp/series/15021
  ]
]

// ---------- 前言 ----------
#page(numbering: "i", header: none)[
  #heading(level: 2, numbering: none, outlined: false, bookmarked: false)[前　言]
  #set par(justify: true, leading: 0.85em, spacing: 0.8em)
  各国政府在日益多边化和国际化的环境中行动。然而，这种合作能否奏效，仍在很大程度上取决于各国行政机关的能力。在许多情况下，其基本形态由悠久的传统塑造；另一些国家则经历了转型过程。在欧盟的背景下，成员国必须认识到，只有当公共行政能够应对所有新挑战时，欧洲政策才能有效运作。为帮助外界理解我们的运作方式，我们决定向国际公共行政学界提供一版最新的文献，介绍并分析德国的制度，包括近期的挑战与改革。

  我们选择在欧洲公共行政网络（EUPAN）——一个由成员国和欧盟委员会组成的欧盟政府间合作论坛——的场合发布本书的开放获取版本。该论坛与本书共同关注有效且高效的公共行政的基础与标准：以公民为导向，并增进对公共机构的信任。这可以支持欧洲的各项倡议，改善公共项目的执行，并首先促进欧盟与其成员国之间的合作。

  在国际公共行政学者与实务工作者群体中，对当今德国行政制度及其近期改革的知识与信息、分析与评论、评估与总结的需求日益增长。德国的研究者与实务工作者经常被请求提供一部著作以满足这一需求，尤其是在国际行政科学学会（IIAS）及其区域机构欧洲公共行政小组（EGPA）的舞台上，以及在德国国际合作机构（GIZ）遍布全球的公共行政项目中。本卷旨在回应研究与教学需求，并就实际做法与改革提供信息。

  德国分会深切感谢波茨坦大学的萨宾·库尔曼（Sabine Kuhlmann）教授、波茨坦大学的伊莎贝拉·普罗勒（Isabella Proeller）教授、退休国务秘书迪特·希曼克（Dieter Schimanke，马格德堡／汉堡）以及施派尔德国公共行政研究所的扬·齐科（Jan Ziekow）教授，感谢他们提出本出版物的构想，并与一批德国公共行政领域的高层专家共同将其变为现实。

  #v(1em)
  #grid(columns: (1fr, auto), column-gutter: 2em)[
    #[
      #set par(first-line-indent: 0pt, leading: 0.8em)
      联邦内政、建设与家园部国务秘书\
      国际行政科学学会德国分会主席
    ]
    #[
      #set par(first-line-indent: 0pt, leading: 0.8em)
      #align(right)[汉斯-格奥尔格·恩格尔克（Hans-Georg Engelke）]
    ]
  ]
  #v(0.4em)
  #footnote[参见 König, K., von Oertzen, H.J., Wagener, F. (eds.) (1983). *Public Administration in the Federal Republic of Germany*. Deventer: Kluwer；König, K., Siedentopf, H. (eds.) (2001). *Public Administration in Germany*. Baden-Baden: Nomos。]
]

// ---------- 致谢 ----------
#page(numbering: "i", header: none)[
  #heading(level: 2, numbering: none, outlined: false, bookmarked: false)[致　谢]
  #set par(justify: true, leading: 0.85em, spacing: 0.8em)
  我们感谢国际行政科学学会（IIAS）德国分会对编者的信任，启动本书项目并在整个写作过程中给予支持。我们十分珍视与二十七位撰稿作者的合作，并感谢他们为本书成稿所付出的热忱与奉献。我们能够在不到两年时间内完成本项目，正是他们敬业与自律的明证。

  我们还要感谢德国国际合作机构（Deutsche Gesellschaft für Internationale Zusammenarbeit，GIZ）对本书出版的慷慨支持。GIZ 是一家国有服务提供者，致力于在各大洲开展可持续发展领域的国际合作。除其他领域外，它专长于公共部门改革、行政转型与公民社会参与。本出版物也旨在支持 GIZ 的各项活动，并为不同国家背景下的制度建设与政策咨询提供一个可资借鉴的参考模式。

  此外，我们特别感谢德国联邦政府，尤其是联邦内政、建设与家园部（Bundesministerium des Innern, für Bau und Heimat，BMI）。除共同资助本出版项目（开放获取版）外，部分撰稿作者也隶属于该部。

  本书的二十二章虽然各有特定的主题视角，但都建立在关于德国公共行政主要特征、属性、方法以及最相关改革的共同理解之上。为达成这种理解并为各章构建一个连贯的框架，编者与作者之间进行了密集的沟通与互动。在此，我们要感谢德国县联合总会（Deutscher Landkreistag，DLT）承办作者工作坊，为深入讨论本书构想及各章内容提供了机会。

  编辑工作是一项艰苦的工作，将手稿整理成最终出版格式并非易事。编者很大程度上依赖 Tomás Vellani 在整体出版管理方面的出色支持，以及 Pearl Wallace 的语言编辑。我们对他们深表谢意。

  最后，我们要感谢 IIAS，尤其是 IIAS 科学主任 Fabienne Maron，感谢我们的出版商帕尔格雷夫，并首先感谢 IIAS 出版主任 Paul Joyce，感谢他们对在“治理与公共管理”丛书中出版本书所表现出的兴趣与一贯支持。

  #v(1em)
  #align(right)[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    汉堡、波茨坦与施派尔\
    萨宾·库尔曼、伊莎贝拉·普罗勒、迪特·希曼克、扬·齐科
  ]
]

// ---------- 推荐语 ----------
#page(numbering: "i", header: none)[
  #heading(level: 2, numbering: none, outlined: false, bookmarked: false)[对《德国公共行政》的赞誉]
  #set par(justify: true, leading: 0.85em, spacing: 0.9em)
  #block(inset: (left: 12pt), stroke: (left: 1.2pt + accent2))[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    “在西方乃至更广的世界，若没有德国‘法治国’（Rechtsstaat）的法律传统，或马克斯·韦伯的‘官僚制’，公共行政不会是今天的样子。本书不仅展示了德国制度的基础，还全面而令人信服地解释了德国‘模式’如何转型并适应当前与未来的挑战，同时坚守法治、民主与福利国家的坚实原则。因此，对于所有研究公共行政与改革制度的人来说，本书都是一座灯塔。”
    #v(0.25em)
    #align(right)[——赫尔特·鲍卡尔特（Geert Bouckaert），比利时鲁汶大学公共治理研究所教授，国际行政科学学会（IIAS）前主席]
  ]
  #block(inset: (left: 12pt), stroke: (left: 1.2pt + accent2))[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    “关于这个孕育了现代官僚制的国家，你想知道的关于公共行政的一切！对于试图理解当代德国政治、社会与经济成功背后那架迷人行政引擎的学生、学者和实务工作者而言，本书是必读之作。”
    #v(0.25em)
    #align(right)[——让-米歇尔·艾梅里-杜赞（Jean-Michel Eymeri-Douzans），法国图卢兹政治学院教授，欧洲公共行政小组（EGPA）主席]
  ]
  #block(inset: (left: 12pt), stroke: (left: 1.2pt + accent2))[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    “本书是一次令人赞叹的尝试，涵盖历史根基、政府间关系以及德国当前面临的其他务实政策问题等重要议题。我们应当祝贺德国学者成功编纂了这部杰出的著作。”
    #v(0.25em)
    #align(right)[——中村章（Akira Nakamura），日本东京明治大学政治经济学部荣休特聘教授，亚洲公共行政协会（AAPA）前主席]
  ]
  #block(inset: (left: 12pt), stroke: (left: 1.2pt + accent2))[
    #set par(first-line-indent: 0pt, leading: 0.82em)
    “我们对公共行政的全球理解，始于对一个国家一个国家的认识。因此，我很高兴欢迎本书的出版。对于任何想要了解德国制度的人——尤其是像我这样的‘局外人’——它都是一部权威的资源。未来数十年，本书都将成为德国行政制度的标准参考书。”
    #v(0.25em)
    #align(right)[——詹姆斯·L·佩里（James L. Perry），美国印第安纳大学布鲁明顿分校保罗·H·奥尼尔公共与环境事务学院荣休特聘教授]
  ]
]
