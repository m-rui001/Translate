#import "../template.typ": *
// ---------------- 献词 ----------------
#page(numbering: none, header: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(5.2cm)
  #align(center)[
    #block(width: 72%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 1.05em, spacing: 0.55em)
      #text(size: 12pt, fill: luma(50), style: "italic")[
        献给未来一代的心理剧师与社会工作者——\
        愿本书的内容为你们的实践注入活力，\
        并改善你们所服务之人的生活。
      ]
    ]
  ]
]

// ---------------- 丛书序 ----------------
#h1([丛书序])

#v(0.2em)
我们很高兴向读者介绍施普林格·自然（Springer Nature）的这一套新心理剧丛书——《咨询、教练与教育中的心理剧》（*Psychodrama in Counselling, Coaching and Education*），由约亨·贝克尔-埃贝尔（Jochen Becker-Ebel）与斯科特·贾科穆奇（Scott Giacomucci，他也是本丛书第一本书的作者）共同主编。

本丛书将亚洲及更广大地区心理剧的实践与研究置于全球语境之中。它为这一领域的最新发展提供了独特而富有创新的资源，为治疗、教练与教育中的人本主义心理剧与社会剧（sociodrama）搭建了一个全面而包容的出版平台。本丛书出版经过同行评审的著作，内容涉及治疗、心理治疗、咨询、教练、人力资源开发、组织动力、教育与培训。丛书每年将出版两部专著、编著或教材。

过去一百年来，莫雷诺博士的方法——包括社会测量（sociometry）、心理剧与社会剧——的丰厚传统，主要通过私立的培训研究生院传播。这套学术丛书将这些体验式方法的创造性与创新性更充分地引入学术界，其出版物被收录于学术数据库，可供成千上万的学生、研究者与教授自由获取。

本丛书思考雅各布·L·莫雷诺博士之后、心理剧存在第二个世纪里的文化创造力与新发展。编者与来自巴西、德国、印度尼西亚、印度、台湾、土耳其和美国的、专长于不同学科与主题领域的杰出学者合作，欢迎与上述广泛心理剧研究相关的选题。本丛书中的著作还将着重呈现国际心理剧社群中涌现的独特历史与方法论。这一平台以英语呈现来自世界各地的心理剧实践智慧，使更广泛的读者得以接触。此外，本丛书还将收录系统地将心理剧哲学与实践整合进团体心理治疗、社会工作、咨询、心理学、教练、创伤理论、教育与组织发展等其他既有领域的著作。

本丛书致力于促进对心理剧与社会测量工具的理

解，这些工具与咨询师、督导师、培训师、教育者、创造性艺术治疗师、团体工作者以及社区或组织领袖密切相关。本丛书将吸引行为科学、社会科学、医学、心理学与商学领域的研究者、实践者与研究生，以及教育、企业与政治领域的领导者。

作为丛书主编，我们衷心感谢施普林格·自然、萨特温德·考尔（Satvinder Kaur）女士及其团队对心理剧的创造力与力量的信任。本丛书将致力于在跨学科语境中推广社会测量与心理剧的方法，最终增进全世界社会服务、心理治疗、教育、学术研究与研究的品质。

#v(0.7em)
#align(right)[
  #block(width: 62%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
    #text(size: 9.6pt)[
      印度金奈 / 德国汉堡\
      美国费城\
      2021 年 1 月\
      约亨·贝克尔-埃贝尔（Jochen Becker-Ebel）\
      斯科特·贾科穆奇（Scott Giacomucci）
    ]
  ]
]

// ---------------- 前言 ----------------
#h1([前　言])

我们的国家是建立在创伤之上的。我们是一个移民国家。所有自愿来到这里的最初移民，其创伤就在于他们把自己从家庭、社区和国家中连根拔起。许多移民来到这里时，只带着为自己和后代创造更好生活的希望与梦想。

其中一位移民就是雅各布·L·莫雷诺博士（Dr. Jacob L. Moreno）。他于 1925 年从维也纳移居纽约，带来了社会测量与心理剧的新思想，以及治愈社会的愿景。泽尔卡·托曼·莫雷诺（Zerka Toeman Moreno）也是一位移民，她于 1939 年从荷兰经伦敦移居纽约。他们二人都为被孤立者和被排斥者奔走呼号。他的事业是为妓女、囚犯与违法者去污名化；她的事业则是为男同性恋、女同性恋、双性恋与跨性别者，以及后来感染艾滋病毒（HIV）与患艾滋病（AIDS）的人去污名化。

最初的殖民者通过给原住民印第安人造成难以言说的创伤，建立了这个伟大的国家；这种创伤至今仍在延续。我们国家最大的财富，是建立在奴隶（1619—1865）的脊背、鲜血、汗水与泪水之上的。内战之后直到 20 世纪 60 年代的民权运动，大多数非裔美国人仍然生活在一个系统性压迫与合法化歧视的国家里。今天，在我们对待非裔美国公民的方式中，仍能找到系统性压迫与社会不公的残余。这些过去的创伤或许被我们的意识否认或压抑，但这些创伤有害而持久的余震仍存活于我们的无意识、我们的身体以及政治肌体之中。本书提供了一系列以行动为基础的工具，用以与个人、团体和社区一起应对创伤。

如今，在新冠疫情以及社会、政治、经济与环境动荡的推动下，变革之风正迅速席卷我们的国家与全球。有些人利用这些剧烈的变化来获取或维系权力。他们播撒不和与不信任。有些人用自己的言语和行动贬低并妖魔化他人，甚至将少数群体边缘化并定罪化。当人们恐惧、无知并怀有偏见时，他们更可能相信反科学、反犹、政治、种族与宗教的阴谋论，从而在家庭、社区与国家内部制造分裂。

这些分裂与隔阂，在很大程度上是由莫雷诺称为“社会动力效应”（the sociodynamic effect）的社会现象造成的，它构成了社会不平等的基础。在历史发展的这一特定时刻，逆转社会动力效应、走向社会正义，是至关重要的任务。

社会工作者与心理剧师体现了这样一种希望：“一项真正具有治疗作用的程序，其目标可以不低于全人类。”我们携起手来，就能弥合将我们分隔开的鸿沟，并再次尊重与珍视我们之间的差异。我们都认同：将我们联结在一起的东西，比将我们分开的东西更强大。我们都期盼更光明的未来、幸福健康的家庭、一份待遇良好的工作，以及让子女过上比我们更好生活的机会。

雅各布·莱维·莫雷诺医学博士（Jacob Levy Moreno, M.D.，1889—1974）与荣格、弗洛伊德和阿德勒一道，是 20 世纪最后一批伟大的精神病学家之一。莫雷诺博士是心理剧与社会测量的创始人，也是团体心理治疗与角色理论的共同创始人之一。

莫雷诺博士及其同事、以及他去世后的追随者，创造并精炼了一套复杂而全面的知识体系，涵盖自发性与创造性哲学、人的发展理论、人格理论、体量庞大的历史性科学研究（1920—1970）、当今世界各地的研究，以及 800 多种评估、干预与评价工具和技术。如此少的人作出了如此多的贡献，并对社会科学产生如此巨大的影响，实在令人瞩目。

斯科特·贾科穆奇博士（Dr. Scott Giacomucci, DSW, LCSW, BCD, FAAETS, PAT）正站在莫雷诺追随者新一代的前列，他横跨社会工作、团体工作、创伤治疗以及心理剧、社会测量与团体心理治疗的交汇地带。他具有独特的优势，能够教导和培训他人如何弥合性别、种族、宗教、社会经济地位与文化之间的裂痕。他将自己的智力、勇气、好奇心与魅力等天赋，发展成为才能，并忠诚而一贯地用于为被孤立、被遗忘、被边缘化与被压迫者服务。他对人类大家庭——而不仅仅是他出生的家庭——怀有无尽的爱意、热爱与忠诚。

贾科穆奇博士也是一位罕见而杰出的学术作者，他拥有深厚的临床实践积淀，能将历史、理论、研究、最佳实践与实际应用编织成清晰而实用的连贯叙述。一本书不会让人精通任何领域，但本书引领我们踏上一段旅程，激发我们的灵感，为我们注入热情与目标，并为我们提供前行的策略与工具。本书最好从头到尾通读，但各部分也可独立阅读，分别针对历史、理论、评估、干预与评价提供具体指导。在阅读本书时，你会发现有些术语、理论建构与干预工具对你而言是熟悉的，而更多的则提供了新颖、令人兴奋且实用的疗愈关系的方式。

小马丁·路德·金牧师博士（The Reverend Dr. Martin Luther King, Jr.）提醒我们，历史的弧线向正义弯曲。然而，除非有足够多的人致力于促成这种改变，否则弧线不会自行弯曲。社会工作者与心理剧师可以帮助历史的弧线向正义弯曲。当我们接受了创造力与自发性之艺术、科学与技艺的训练，我们就能为家庭、社区、国家与世界带来疗愈与和解。正如莫雷诺博士曾问道：“当我们自己的社会原子与文化原子（网络）内部都没有和平时，我们怎能期望世界有和平呢？”

在本书的最后几页，贾科穆奇博士分享了他对社会工作、心理剧与社会测量未来的愿景。他通过组合几种心理剧技术做到这一点：“书信”（The Letter）、“角色互换”（Role Reversal）与“未来投射技术”（The Future Projection Technique）。现在，我请作为读者的你，也未来投射到你职业生涯的终点，写一封来自未来自我的信，寄给现在的自我。在信中，列出你一路上学到的最重要的几课，以及学到这些课所带来的某些积极成果。在信的结尾，告诉现在的自我：你今天所做的哪一件事，让你最好的未来自我得以成真。

贾科穆奇博士分享了他的愿景。你也已经分享了你的愿景。

此时此刻，以及每一个时刻，你的世界都处在一个十字路口。你会选择哪条路？

#v(0.7em)
#align(right)[
  #block(width: 66%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
    #text(size: 9.6pt)[
      戴尔·理查德·布坎南博士（Dale Richard Buchanan, Ph.D., L.I.C.S.W., T.E.P.）\
      美国华盛顿特区圣伊丽莎白医院\
      临床治疗部（已退休）主任
    ]
  ]
]

// ---------------- 致谢 ----------------
#h1([致　谢])

本书的完成需要感谢许多在写作过程中支持我的人。本书的暖身过程始于我的心理剧训练与社会工作研究生教育。我对莫雷诺方法的基础理解，归功于我与爱德华·施赖伯（Edward Schreiber）、大卫·莫兰（David Moran）和凯特·哈金斯（Kate Hudgins）一起接受的训练。我要感谢宾夕法尼亚大学与布林莫尔学院（Bryn Mawr College）的教职员工——作为一名学生以及后来作为布林莫尔学院的兼职教授，我获得了卓越的社会工作研究生教育和学术指导。本书最初的想法产生于 2019 年夏天完成我的社会工作博士（DSW）课程之后——本书的一小部分内容重印自我的博士论文。我非常感谢我的论文委员会成员马西娅·马丁（Marcia Martin）、萨里·斯科尔尼克（Sari Skolnik）和凯茜·纽金特（Cathy Nugent）的指导。

本书的写作过程在很大程度上受到约亨·贝克尔-埃贝尔的影响，他给予了我许多鼓励、指导、倡议、编辑与洞见。约亨的贡献帮助我精炼了书稿文字，提升了其国际可读性，并顺利走完出版流程。我还要感谢萨特温德·考尔与施普林格·自然的出版支持，以及通过这套新丛书对心理剧的推广。我还要感谢乔治·克洛茨（Georgie Klotz）耗费许多小时制作本书中精美的图像与插图。本书中的历史照片之所以能够重印（出自《J. L. 莫雷诺纪念相册》），归功于塞尔吉奥·吉马良斯（Sérgio Guimarães）细致的历史研究，以及佐利·菲古什（Zoli Figusch）和乔纳森·莫雷诺（Jonathan Moreno）的许可。我还要感谢莱蒂西亚·涅托（Leticia Nieto）慷慨地帮助编辑与校对，同时帮助我看到本书人人可及的重要性——这让我对以开放获取方式出版本书的想法产生了兴趣。

激发我写作的灵感，来自我对社会工作、团体工作与心理剧社群领袖的敬仰——尤其是雅各布与泽尔卡·莫雷诺。我要感谢亚当·布拉特纳（Adam Blatner），他帮助我透过莫雷诺的创造性法则（Canon of Creativity）的视角，将写作视为一种创造行为——这一洞见在我内心引发了一次转变，“作者”这一角色由此在我身上生成。2016 年 4 月我与泽尔卡·莫雷诺的短暂相遇，使我下定决心帮助把心理剧传给下一代。本项目的动力很大程度上来自我目前在体验式创伤治疗凤凰中心（Phoenix Center for Experiential Trauma Therapy）、米尔蒙特治疗中心（Mirmont Treatment Center）和布林莫尔学院案主、学生与受训者。目睹他们通过心理剧触及自己内在的自主疗愈中心、自发性与天才，坚定了我的承诺：要确保莫雷诺的方法可供未来的学生与案主使用。

最后，我要感谢我的家人，尤其是我的妻子玛丽亚（Maria），感谢他们在我写作过程中的支持。本书的写作过程向我证明了远超我预期的东西，并且在好几个月里经常占据我在家时的思绪与讨论。玛丽亚与我进行了无数次关于本书内容以及写作过程情绪起伏的对话。作为伴侣和同行社会工作者，她的耐心、优雅与洞见，在很大程度上创造了本书得以诞生的抱持性环境。

#v(0.4em)
*致谢声明*　本书中若干部分的内容最初发表于作者的博士论文：Giacomucci, S. (2019). Social Group Work in Action: A Sociometry, Psychodrama, and Experiential Trauma Therapy Curriculum. Doctorate in Social Work (DSW) Dissertations. 124. https://repository.upenn.edu/cgi/viewcontent.cgi?article=1128&context=edissertations_sp2。

// ---------------- 赞誉 ----------------
#h1([对本书的赞誉])

#v(0.2em)
#set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.62em)

“斯科特·贾科穆奇写了一本出色而非常重要的书，把心理剧、社会测量与社会治疗学置于社会工作的脉络之中。本书向读者清晰地展示了莫雷诺三元体系的历史、哲学与实践，不仅让人更完整地理解这些方法，也理解其背后的使命。这确实是文献中的一项重要贡献，牢固地确立了莫雷诺三元体系与当今社会工作领域之间的联系。”

#align(right)[—蒂安·戴顿博士（Tian Dayton, Ph.D., TEP），梅多斯（The Meadows）高级研究员，纽约心理剧培训研究所主任，关系创伤修复模型（RTR）开发者，著有十五部书，包括《神经心理剧》（*Neuropsychodrama*, 2015）与《活的舞台》（*The Living Stage*, 2005）]

“这本精彩的书让莫雷诺栩栩如生地回到我们面前！我读得入了迷，直到最后一页才放下。它全景式地展现了心理剧广阔而无限的可能性，同时将其置于文化与系统视角之中。”

#align(right)[—赖念华博士（Nien-Hwa Lai, Ph.D., TEP），国立台北教育大学心理与咨商学系教授]

“本书恰如其分地献给未来一代的心理剧师与社会工作者。它是最全面的一本书，细致入微地讲述了心理剧与社会工作的历史、哲学与基础理论。这部学术著作应当成为这两个学科教师与学生的必读书，也将是准备认证考试的心理剧受训者的最佳资源。本书文笔优美，风格平易近人，读来令人爱不释手——这在学术写作中并不常见。”

#align(right)[—雅各布·格尔肖尼（Jacob Gershoni, LCSW, CGP, TEP），纽约社会测量研究所心理剧培训研究所联合主任；《21 世纪的心理剧》（*Psychodrama in the 21st Century*, 2003）编者]

“斯科特·贾科穆奇博士的书对心理剧、社会测量与社会工作的交汇进行了急需的重新审视，实践者、学生、培训者与研究者都会对此兴趣浓厚。他深入地呈现了心理剧的理论与实践，全面介绍了当代在个人、团体与社区场景中的应用。书中清晰而富有洞见地讨论了最前沿的研究发现。这本创新的书必将成为许多人类服务领域读者的及时而珍贵的资源。”

#align(right)[—霍德·奥尔基比博士（Hod Orkibi, Ph.D.），以色列海法大学创造性艺术治疗学院心理剧与戏剧治疗研究生项目终身高级讲师、研究者]

“本书把心理剧带出治疗咨询室，带到它与社会工作及社区实践交汇的十字路口。它探索并整合了支撑这些学科的理论与哲学，提供了在这些场景中使用行动方法、心理剧与社会测量的体验式视角，尤其聚焦于创伤工作。对于在任何这些领域工作的专业人士来说，这都是极好的藏书！”

#align(right)[—佐利·菲古什（Zoli Figusch），英国心理剧心理治疗师/培训师，西北心理剧协会丛书主编，编有两部巴西心理剧文集——《桑巴剧》（*Sambadrama*, 2005）与《从一对一心理剧到大型团体社会心理剧》（*From One-to-One Psychodrama to Large Group Socio-psychodrama*, 2009/2019）]

“当布鲁斯·斯普林斯汀的专辑《生来奔跑》发行时，评论家写道，斯普林斯汀是‘摇滚的未来’。贾科穆奇博士的书将成为未来几代团体治疗师的必读书。本书向读者——无论是经验丰富者还是新手——传达了那些难以捉摸、却能被每个人清楚理解并运用的基本要素。斯科特·贾科穆奇就是这一代团体治疗师的布鲁斯·斯普林斯汀。”

#align(right)[—理查德·贝克（Richard Beck, LCSW, BCD, CGP, FAGPA），国际团体心理治疗与团体过程协会主席；哥伦比亚大学社会工作学院讲师；威尔·康奈尔医学院精神科社会工作（志愿）讲师]

“斯科特·贾科穆奇博士承担了将 J. L. 莫雷诺博士的历史、实践与复杂理论的精髓，与一套同样复杂的社会工作观念、理论与实践相结合的任务。通过广泛的研究、勤勉与技巧，斯科特成功地在社会工作语境中呈现了莫雷诺工作的新面貌。本书以学术而卓越的方式推进了两个领域。我打算把本书作为我在马萨诸塞州剑桥市莱斯利大学（Lesley University）所授心理剧课程的核心教材。”

#align(right)[—爱德华·施赖伯（Edward Schreiber, DD, Ed.M, MSW, TEP），泽尔卡·莫雷诺基金会主任；雅各布·莫雷诺《天才自传》、《本质泽尔卡》与泽尔卡·莫雷诺《再次入梦》共同编者；莱斯利大学戏剧治疗项目兼职教授]

“斯科特·贾科穆奇博士是一位真正的先驱与革新者，富有伟大的创造力与生产力。这是一本才华横溢且非常有趣的书，为社会工作、社会测量与心理剧提供了创新的资源。他对体验式方法的创造力培育了一种重要的治疗与领导文化，使该领域的受训者、实践者与教育者鼓起勇气，为一个更美好的世界前行。”

#align(right)[—贾内尔·宾格尔（Caner Bingöl, MD, Ph.D., TEP, LCFT, LCTP），土耳其伊斯坦布尔阿里·巴巴奥卢博士心理剧研究所创始成员；国际团体心理治疗协会创伤/灾难工作组临时主席]

“这本科学著作内容全面、易于阅读，描绘了社会工作与心理剧的最前沿状态。各章包含可直接用于社会工作、心理剧及其他领域的实用内容。本书是必读之作，对多个领域都很有价值。”

#align(right)[—约亨·贝克尔-埃贝尔博士（Jochen Becker-Ebel, Ph.D.），德国 PIB 所有者，印度耶内波亚大学医学院心理剧兼职教授]

“贾科穆奇博士一直致力于将心理剧整合进社会工作。这本写得很好的书不仅以理论为基础，而且非常实用。本书内容出色、富有洞见，必将是心理剧与社会工作整合过程中的一个里程碑。随着中国社会工作的快速发展，社会测量与心理剧在胜任力为本的社会工作教育中具有巨大的应用潜力。”

#align(right)[—王晓慧博士（Xiaohui Wang, Ph.D.），中国劳动关系学院副教授]

// ---------------- 作者简介 ----------------
#h1([作者简介])

#v(0.2em)
斯科特·贾科穆奇博士（Dr. Scott Giacomucci, DSW, LCSW, BCD, FAAETS, PAT）是宾夕法尼亚州体验式创伤治疗凤凰中心（Phoenix Center for Experiential Trauma Therapy）的主任/创始人，也是米尔蒙特治疗中心（Mirmont Treatment Center）创伤服务主任。他是布林莫尔学院社会工作与社会研究研究生院的研究助理兼兼职教授，讲授心理剧与体验式创伤治疗课程。他在宾夕法尼亚大学获得了临床社会工作博士（DSW）学位，并被认定为委员会认证的临床社会工作文凭持有者。他还是美国创伤应激专家学院（American Academy of Experts in Traumatic Stress）院士和认证 EMDR 顾问。他在美国团体心理治疗与心理剧协会（ASGPP）执行委员会、国际体验式专业人士协会顾问委员会，以及国际团体心理治疗协会创伤与灾难工作组任职。他目前是 ASGPP 研究委员会与专业联络委员会的共同主席，并且是 ASGPP 社会治疗与社会正义委员会创始成员。他获得过多种国内与国际奖项，最近包括作为首位获得美国社会工作者协会（NASW）新锐社会工作领袖奖的人、ACA 团体工作专家协会（ASGW）2019 年团体实践奖，他的博士论文还获得了国际团体工作协会（IASWG）2018 年 SPARC 认可。他定期在地区、全国与国际活动中发表演讲。他发表了多篇同行评审论文，并于 2019 年共同编辑了心理剧创始人雅各布·莫雷诺新出版的《天才自传》。他还担任施普林格·自然最近宣布的首套国际心理剧丛书——《咨询、教练与教育中的心理剧》——的共同主编。

// ---------------- 图目录 ----------------
#h1([插图目录])

#v(0.3em)
#let lof-row(num, title, en) = grid(
  columns: (3.4em, 1fr),
  column-gutter: 0.4em,
  align: (left + top, left + top),
  [#text(weight: "bold", fill: c-main-d)[图 #num]], [#title \ #text(size: 8.4pt, fill: luma(90), style: "italic")[#en]],
)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em, spacing: 0.55em)
  #set text(size: 9.3pt)
  #lof-row("1.1", [雅各布·莫雷诺登上心理剧舞台], [Jacob Moreno ascending the psychodrama stage])
  #lof-row("1.2", [1925 年，雅各布·莫雷诺在维也纳], [Jacob Moreno in 1925 in Vienna])
  #lof-row("1.3", [社会工作与莫雷诺方法的交叉面向], [Intersecting aspects of social work and Moreno’s methods])
  #lof-row("3.1", [20 世纪 60 年代初的雅各布·莫雷诺], [Jacob Moreno in the early 1960s])
  #lof-row("3.2", [行动中的雅各布·莫雷诺], [Jacob Moreno in action])
  #lof-row("3.3", [比肯山疗养院，1951 年更名为莫雷诺疗养院], [Beacon Hill Sanitarium, later renamed Moreno Sanitarium in 1951])
  #lof-row("3.4", [1971 年，雅各布与泽尔卡·莫雷诺在阿姆斯特丹], [Jacob and Zerka Moreno in Amsterdam in 1971])
  #lof-row("3.5", [平行时间线：社会工作、团体治疗、莫雷诺、心理剧、心理学、医学与美国历史的交汇], [Parallel timelines depicting the intersections between social work, group therapy, Moreno, psychodrama, psychology, medicine, and USA history])
  #lof-row("4.1", [20 世纪 60 年代初的雅各布·莫雷诺], [Jacob Moreno in the early 1960s])
  #lof-row("4.2", [相遇模型], [The encounter model])
  #lof-row("4.3", [创造性法则：暖身过程以及自发性、创造性与文化保存物之间的关系], [Canon of creativity, depicting the warming up process and the relationship between spontaneity, creativity, and the cultural conserve])
  #lof-row("4.4", [社会测量概念：心灵中的身体、社会原子与文化原子], [Sociometric concept depicting the body within the psyche, social atom, and cultural atom])
  #lof-row("4.5", [社会工作核心价值], [Social work core values])
  #lof-row("4.6", [美国社会工作教育委员会（CSWE）教育政策与认证标准（EPAS）中的九项胜任力], [Council on social work education’s (CSWE) nine competencies outlined in the educational policy and accreditation standards (EPAS)])
  #lof-row("5.1", [社会原子示例与图例], [Social atom example with key])
  #lof-row("5.2", [文化原子示例与图例], [Cultural atom example with key])
  #lof-row("5.3", [某社会工作研究生课堂的社会图], [Sociogram from a graduate social work classroom])
  #lof-row("6.1", [雅各布·莫雷诺坐在心理剧舞台上], [Jacob Moreno seated on the psychodrama stage])
  #lof-row("6.2", [心理剧会谈的三个阶段（Shulman, 2015）], [Three phases of a psychodrama session (Shulman, 2015)])
  #lof-row("6.3", [心理剧演出的五个要素], [The five elements of a psychodrama enactment])
  #lof-row("6.4", [心理剧舞台的三层结构与楼座], [Psychodrama stage with its three levels and balcony])
  #lof-row("6.5", [团体工作与莫雷诺三元体系的相似之处], [Similarities between social work with groups and Moreno’s triadic system])
  #lof-row("7.1", [SAMHSA 的创伤知情原则], [SAMHSA’s trauma-informed principles])
  #lof-row("7.2", [TSM 创伤三角的角色转化], [TSM Trauma Triangle Role Transformations])
  #lof-row("9.1", [创伤后成长的五个领域], [Five domains of post-traumatic growth])
  #lof-row("12.1", [导演的四种角色], [The four roles of director])
  #lof-row("13.1", [心理剧螺旋], [The Psychodramatic Spiral])
  #lof-row("13.2", [霍兰德曲线], [The Hollander Curve])
  #lof-row("14.1", [心理剧演出中多层客体关系与角色关系], [Multiple layers of object relations and role relations within a psychodrama enactment])
  #lof-row("16.1", [玛丽的社会原子], [Mary’s social atom])
  #lof-row("16.2", [安德鲁的角色原子], [Andrew’s role atom])
  #lof-row("16.3", [安德鲁“丈夫”角色中的子角色], [Sub-roles within Andrew’s role of husband])
  #lof-row("18.1", [约 1920 年，雅各布·莫雷诺在奥地利], [Jacob Moreno around 1920 in Austria])
  #lof-row("20.1", [督导师的三种角色], [Three roles of supervisor])
  #lof-row("20.2", [专业角色原子], [Professional role atom])
  #lof-row("21.1", [社会工作与莫雷诺方法的交叉要素], [Intersecting elements of social work and Moreno’s methods])
  #lof-row("21.2", [1942 年，雅各布·莫雷诺在芝加哥], [Jacob Moreno in 1942 in Chicago])
]

// ---------------- 表目录 ----------------
#h1([表格目录])

#v(0.3em)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em, spacing: 0.55em)
  #set text(size: 9.3pt)
  #grid(columns: (4.2em, 1fr), column-gutter: 0.4em,
    [#text(weight: "bold", fill: c-main-d)[表 6.1]], [心理剧发展阶段与干预——替身、镜像与角色互换],
    [#text(weight: "bold", fill: c-main-d)[表 7.1]], [规定性角色与功能],
  )
]
