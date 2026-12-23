#import "../template.typ": *

#ch([第 19 章　反对透镜式建模：从“每个人都说”项目定位#box[黑人性的一些信笺]])

#origtitle([Against Lenticular Modeling: Missives on Locating Blackness from the WhatEvery1Says Project])

#byline([贾马尔·拉塞尔（Jamal Russell）])

在 2014 年的《Habeas Viscus》中，亚历山大·韦赫利耶把黑人性描述为指称“一个变化的不平等权力结构系统，它分配并限定哪些人能要求完整人的地位，哪些人不能”。#footnote[Alexander Weheliye, *Habeas Viscus: Racializing Assemblages, Biopolitics, and Black Feminist Theories of the Human* (Durham: Duke University Press, 2014), 3.] 金·加伦用这一定义作为参照点，论证：

#bq[
因此，人性与数字之间的任何连接都需要调查计算过程如何可能强化从种族化系统发展出的人性观念，即便它们促进组装或以其他方式建设替代人类模态的努力。#footnote[Kim Gallon, “Making a Case for the Black Digital Humanities,” in *Debates in the Digital Humanities*, eds. Matthew K. Gold and Lauren F. Klein (Minneapolis: University of Minnesota Press, 2019), 44.]
]

韦赫利耶与加伦都暗示，黑人性不是一个离散之物，而是一种强加于黑人身体、可依语境与目标朝多种目的操纵的永远变化的社会关系。从这点出发，我论证数字人文纪律领域中黑人性的未来必须考虑这一社会关系的多种效价，而非沉溺于塔拉·麦克弗森所称的透镜式逻辑。麦克弗森用透镜一词，指允许人在旋转或绕行明信片等物件时看到印在不同面的不同图像的透镜，以描述一种文化逻辑，“使同时观看一张卡片上包含的各种图像几乎不可能”。#footnote[Tara McPherson, “Why Are the Digital Humanities So White? or Thinking the Histories of Race and Computation,” in *Debates in the Digital Humanities*, eds. Gold and Klein, 144.] 这种逻辑在数字人文中的效果，在考虑建模作为数字人文方法的目标时变得特别重要；用威拉德·麦卡蒂的话，建模是“对世界明确、划界的构想”，它“实例化捕获现象动态、实验方面的尝试，而非把它冻结成非历史抽象”。#footnote[Willard McCarty, *Humanities Computing* (Basingstoke: Palgrave MacMillan, 2005), 22–23.]

基于我在 4Humanities 的 WhatEvery1Says（WE1S）项目五年任期内使用各种建模方法（尤其主题建模）的经验，我发现由于缺乏对韦赫利耶与加伦上述种族动态所经由的语言语境与使用的考虑，许多模型实例化了麦卡蒂警告的、涉及黑人性时的非历史抽象。我称此类模型为透镜式模型，论证它们向观看者呈现的数据可视化基于社会与技术范畴的关节切断。此外，这些模型再现数据时不考虑其构成语料本身被收集的语境，也不考虑模型被创造的语境。本文借鉴我在 WE1S 项目的经验，考察透镜式模型如何是缺乏考虑数字人文建模方法如何使黑人性特定效价在主题模型中不可见的产品。本文还把这些经验与概念与约翰娜·德鲁克、凯瑟琳·博德及 WE1S 项目主任艾伦·刘等数字人文理论家与学者关于语料收集与建模再现力的工作并置，开始勾画非透镜式数字人文建模实践会包含什么。我论证，这样的模型必须把社会与技术关联的行为作为建模工作流的基础方面，不仅包括建模界面的生成，也包括语料收集、停用词表创建与标记化等行为。

麦克弗森论证，透镜式不仅描述 1960 年代后美国的种族气候——尤其涉及身份政治的兴起，后者日益聚焦特定身份群体关切，以集体认同与行动为代价（有意或无意）——也描述她从 UNIX 编程语言发展史推导出并视为嵌入我们计算文化的模块化、封装与简单化冲动。用麦克弗森的话，“透镜式逻辑是碎片或块块的逻辑，一种把世界看作离散模块或节点的方式，一种压制关系与语境的模式”。#footnote[McPherson, “Why Are the Digital Humanities So White?” 144.] 我发现麦克弗森洞见与约翰娜·德鲁克长期对数字人文语境中再现与非再现建模的兴趣有根本联系。对德鲁克，前者由数据与显示之间的单向关系定义，数据先于显示，显示既“代表数据”，又“通常被视为呈现、陈述（事实、论证或过程），而非由复杂过程产生的再现（替身）”，即其作为数据和/或显示生产的相互关联的文化、技术与历史条件。#footnote[Johanna Drucker, “Non-representational Approaches to Modeling Interpretation in a Graphical Environment,” *Digital Scholarship in the Humanities* 33, no. 2 (2018): 249.] 后者构成德鲁克对这一状况的纠正，因为非再现模型会“使用图形手段，通过矛盾、含混、视差与视角等根本上诠释学特征的视觉论证结构产生诠释工作”。#footnote[同上。] 在此语境中，呈现手段不是遮蔽操作，而成为诠释诗学的基础，其操作必须被建模，作为把传统人文进路与数字人文计算方法整合的手段。在德鲁克案例中，2016 年汉堡大学主办的 3DH（三维/数字人文）项目即例证，她在那里发展了许多支撑其非再现建模概念的观念（这些本身是她学术研究与作为书艺家的艺术实践长期关切的产物）。换言之，德鲁克提议是她对麦克弗森呈现的困境的回答：一种非再现、从而非透镜式的建模进路，让人通过模型构想、设计与使用“捕获现象动态、实验方面”。#footnote[虽然超出本文范围，人们可 articulating 德鲁克非再现建模实践与人文地理学中通过 Nigel Thrift、Tim Ingold 等研究者工作发展出的非再现理论之间的若干共鸣。尤其德鲁克与上述研究者都关心质疑或至少考察再现对文化实践分析的中心性。例如见 Nigel Thrift, *Non-Representational Theory: Space, Politics, Affect* (London: Routledge, 2007); Tim Ingold, *Being Alive: Essays on Movement, Knowledge, and Description* (London: Routledge, 2011).]

主题建模作为呈现所建模语料划界构想的手段，具有德鲁克意义上再现模型的许多特征，从而也具有透镜式模型的许多特征。据泰德·安德伍德，主题建模是一种“从文档集合向后外推，以推断本可生成它们的论述（‘主题’）”的手段。#footnote[Ted Underwood, “Topic Modeling Made Just Simple Enough,” *The Stone and the Shell*, April 7, 2012, https://tedunderwood.com/2012/04/07/topic-modeling-made-just-simple-enough/.] 这通过使用 MALLET 等主题建模包，以及以特定方式可视化结果的界面，把文本转换成词袋，“向量化以供系统工程师与计算机科学家开发的各种黑箱程序使用”。#footnote[R.C. Alvarado, “Digital Humanities and the Great Project: Why We Should Operationalize Everything — and Study Those Who Are Doing So Now,” in *Debates in the Digital Humanities*, eds. Gold and Klein, 77.] 主题建模涉及的程序是计算机科学家 David Blei 的潜在狄利克雷分配（LDA）方法，它作为第一原理直觉认为文档展现多个主题，可按文档包含的代表特定主题的词比例分类。

主题建模作为人文方法、当然作为数字人文语境中考察黑人性手段的问题，可分解为两部分。一部分是，当人使用主题建模包生成给定语料模型时，整个过程中做了若干决定决定模型形状，但它们本身未被建模。技术上，这不仅涉及确定模型产生多少主题，也包括“预处理”伞下的一切：标记化过程把文档分解为词袋并消除语料中所有标点与大写字母；策展停用词表（或仅使用网上流传的许多预生成停用词表之一），并用它移除冠词、介词等表面不解析为 LDA 会直觉在文章中出现的主题类型的词；词形还原，使第一人称名词与现在时动词代表给定标记的所有版本；以及词干提取，把词归约到词根形式。这一过程除建模过程最终结果外不在主题模型中再现，正是这一问题激活德鲁克对数字人文建模实践的讨论。另一部分加剧此问题，即这些决定蕴含先前关于最基本分析单位将是什么的决定。最常见的是语义后果的单一实体如词，任何不是可能代表主题的语义后果词必须被当作噪音并停止掉，永不刻意包含进模型。如果想建模离散对象或数据点、留在透镜式领域，这是好实践，但使社会关系建模几乎不可能。

那么，涉及黑人性描绘的非透镜式模型目标，应类似弗雷德·莫滕在 2018 年《普遍机器》中理解光泽黑人的运作方式。该卷最后一篇《色彩饱和度》植根于 Ad Reinhardt 与 Cecil Taylor 的对话，对话是 1967 年《Arts/Canada》杂志关于“黑”主题更大论坛的一部分。Reinhardt 以 1954 至 1967 年制作的强调哑光黑画布闻名，采访中提到他不喜欢光泽黑，因为它们“不稳定”“超现实”，且因为它“反映房间里进行的全部社会活动”。#footnote[Ad Reinhardt, “Black as Symbol and Concept,” in *Art-as-Art: The Selected Writings of Ad Reinhardt*, ed. Barbara Rose (New York: The Viking Press, 1975), 87. 另见 Fred Moten, *The Universal Machine* (Durham: Duke University Press, 2018), 162.] 莫滕在引文中加上“必然社会的”，并把 Reinhardt 观点与 Taylor 对比；Taylor 理解黑人性为“审美社会性，来自黑色事物在其不可规管色彩性中的永恒、内部与地下异/民族”。#footnote[同上。] 黑人性总已暗示关系的多重性、可变性与不透明性，同时把自身吸收到极端并从自身排除到极端，这些品质可依黑人性如何被语境化而被强调与弱化。不建模关系就是不关注黑人性所有这些根本品质，因此就是不建模黑人性本身。#footnote[关注关系也包含关注关系的否定及其诗学。为此，讨论的补充可见 Édouard Glissant 对“不透明权”的呼吁及其对不透明作为与他者关系基础的阐释。见 Édouard Glissant, *Poetics of Relation*, trans. Betsy Wing (Ann Arbor: University of Michigan Press, 1997).]

我对这一主题的观察是我在 4Humanities 的 WhatEvery1Says 项目（WE1S）五年任期的产物。项目始于 2013 年艾伦·刘在加州大学圣巴巴拉分校开发并主导的试点，最终扩展为梅隆基金会资助的倡议，在其寿命最后三年 2017—2020；旨在“使用数字人文方法研究新闻媒体及其他来源关于人文学科的公共话语，在大数据尺度”。#footnote[WhatEvery1Says Project, “The WhatEvery1Says (WE1S) Project: A Prospectus,” October 10, 2017, https://we1s.ucsb.edu/about/we1s-prospectus/.] 这主要通过 MALLET 主题建模工具包追求，结果主要用 Andrew Goldstone 的 DfR-Browser 主题建模界面可视化。项目最后两年，我是一个项目子组成员并最终领导，该子组分析和阐明面向公众的人文学科叙事与广泛社会群体（最显著美国黑人）利益之间的联系。

团队最初无法在主语料模型中找到实质结果，这迫使决定建设自己的少数族裔与 LGBTQ 服务出版物语料库来建模考察。当我们最终建成语料（主要源自 ProQuest 的 Ethnic NewsWatch 与 GenderWatch 数据库，因为它们是唯一让我们从其收藏轻松生成主题建模工作流所需纯文本文件的平台），我们发现与主语料相似结果：研究两个主题之间无直接联系。我们并非一无所获，事实上远非如此，因为通过给定出版物纳入关于各种政治经济议题的人文评论，公众人文学科叙事与这些“利益群体”（我觉得这个词有问题，但指称由广泛族裔、种族、阶级、性别与性指标定义的分散群体的必要性总涉及不可避免的抹除）之间存在许多潜在连接。出版物，尤其《纽约时报》《华盛顿邮报》等记录性报纸，在需要关于族裔或种族议题的专家意见如“黑人的命也是命”运动时，毫不犹豫呼吁人文学者知识，且随着时间推移越来越多呼吁有色人文学者。然而它也告诉团队，我们需要为自己提出并回答的关键问题之一，不仅是公众人文学科叙事与这些利益群体关切之间联系是什么，或它们可能位于模型何处，而且是为何我们一开始如此难找到任何东西，尤其涉及黑人性？

值得说明的是，团队发现既反映我们能在模型中找到什么，也反映我们不能找到什么。许多时候，他们不仅须处理模型向我们传达关于语料的什么，还须处理主题建模工作流最初如何产模型。我们日益发现，主题模型把词彼此关节切断，不仅给我们讨论语料中黑人性在场或缺席的能力造成主要问题，甚至把“Black”“African”或“American”等词严格建模为 unigram 使这些词能出现在不仅关于种族与人文学科、也关于颜色、时尚与全球政治等主题中。这绝非可怕结果（对许多数字人文学者，此类偶然分组是预期结果），但当它发生在模型传达构成黑人性的社会关系并联系到公众人文学科论述能力受代价时，就成了问题。问题不仅是种族与这些其他主题一起出现，因为黑人在模型中意指，而且是会把它们联系进语料黑人性构想的半融贯概念的社会关系不存在。换言之，在语言中构造并展示这些关系，最终不是 unigram 单独的工作，而是 bigram、trigram、连字符、变位、连词与介词等常被标准主题建模工作流当作噪音的类词语言方面的功。#footnote[为此，Jennifer DeVere Brody 对标记如何表达、表演并思考文化姿态情感的多重方式的考察，与黑人性及更一般社会关系如何在主题建模等数字人文文本建模实践中呈现的问题特别相关。见 Jennifer DeVere Brody, *Punctuation: Art, Politics, and Play* (Durham: Duke University Press, 2008).]

某种意义上，我们的工作既努力追求又撞上主题建模等方法极限，不仅思考文化批评如何与数字人文中途相遇，也通过迭代探究发现数据域——刘的术语，指“数据集无论多丰富或多贫乏地被分面，其本体论、认识论、形式与社会—政治—经济来源，更一般说语境”——如何彼此重叠相交。#footnote[Alan Liu, “N+1: A Plea for Cross-Domain Data in the Digital Humanities,” in *Debates in the Digital Humanities*, eds. Gold and Klein, 562.] 模型描绘数据域之间与内部此类连接的能力，将不属当前构想的主题建模等透镜式实践，而属对生产手段自觉并让用户设计——找不到更好词——对其自觉性及其模型与构成语料运作语境的诠释的实践。

除德鲁克 3DH 项目外，还有许多数字人文建模与呈现收藏方法可通向有用的非透镜式数字人文研究进路。米里亚姆·波斯纳从“技术上坦白说，我们尚未弄清楚如何对待非二元、非一维或不稳定的范畴……”前提写作，讨论若干试图解决她在《下一步：数字人文激进未实现潜力》中提出困境的项目。#footnote[Miriam Posner, “What’s Next: The Radical, Unrealized Potential of Digital Humanities,” in *Debates in the Digital Humanities*, eds. Gold and Klein, 34.] 特别有趣的是 David Kim 为关于摄影师 Edward S. Curtis 项目建的模型。当为 Curtis 拍摄的美洲原住民照片建电子表格、后来为项目模型提供数据结构时，Kim 承认照片只提供对其主体“高度中介且精心建构”的视角，因此他“把数据可视化转回，把审查聚焦 Curtis 本人及其代表的西方意识形态”，#footnote[同上，37 页。] 类似于 Linda Tuhiwai Smith 对科学知识与原住民人口剥削关系的工作。此外，构建类似凯瑟琳·博德所称“文学系统的学术版本”也可作为数字人文建模非透镜式进路有价值，因为其目标是创造“在特定历史语境中被出版、流通、阅读——从而积累意义——的文学作品的模型，参照构成这些作品文献证据的传播史建构”。#footnote[Katherine Bode, *A World of Fiction: Digital Collections and the Future of Literary History* (Ann Arbor: University of Michigan Press, 2018), 4.] 简言之，没有能力建模语言连接词和/或被连接者实例化的关系，模型将保持透镜式，黑人性将很大程度上留在数字人文范式之外。方法与理论的脱钩，Tanya E. Clement 在数字人文批评中观察到，成为应反转的重要冲动。正是在数字人文建模方法中，来自人文学科探究领域的黑人性洞见才能成为数字人文作为学科充分实现的元素。

#refhead()
#refs-body[
Alvarado, R.C. “Digital Humanities and the Great Project: Why We Should Operationalize Everything — and Study Those Who Are Doing So Now.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold and Lauren F. Klein, 75–82. Minneapolis: University of Minnesota Press, 2019.\
Bode, Katherine. *A World of Fiction: Digital Collections and the Future of Literary History*. Ann Arbor: University of Michigan Press, 2018.\
Brody, Jennifer DeVere. *Punctuation: Art, Politics, and Play*. Durham: Duke University Press, 2008.\
Drucker, Johanna. “Non-representational Approaches to Modeling Interpretation in a Graphical Environment.” *Digital Scholarship in the Humanities* 33, no. 2 (2018): 248–63. doi: 10.1093/llc/fqx034.\
Gallon, Kim. “Making a Case for the Black Digital Humanities.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold and Lauren F. Klein, 42–49. Minneapolis: University of Minnesota Press, 2019.\
Glissant, Édouard. *Poetics of Relation*. Translated by Betsy Reed. Ann Arbor: University of Michigan Press, 1997.\
Gold, Matthew K., and Lauren F. Klein, eds. *Debates in the Digital Humanities*. Minneapolis: University of Minnesota Press, 2016.\
Ingold, Tim. *Being Alive: Essays on Movement, Knowledge, and Description*. London: Routledge, 2011.\
Liu, Alan. “N+1: A Plea for Cross-Domain Data in the Digital Humanities.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold and Lauren F. Klein, 559–68. Minneapolis: University of Minnesota Press, 2019.\
McCarty, Willard. *Humanities Computing*. Basingstoke: Palgrave MacMillan, 2005.\
McPherson, Tara. “Why are the Digital Humanities So White? or Thinking the Histories of Race and Computation.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold and Lauren F. Klein, 139–60. Minneapolis: University of Minnesota Press, 2019.\
Moten, Fred. *The Universal Machine*. Durham: Duke University Press, 2018.\
Posner, Miriam. “What’s Next: The Radical, Unrealized Potential of Digital Humanities.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold and Lauren F. Klein, 32–41. Minneapolis: University of Minnesota Press, 2019.\
Reinhardt, Ad. “Black as Symbol and Concept.” In *Art-as-Art: The Selected Writings of Ad Reinhardt*, edited by Barbara Rose, 86–88. New York: The Viking Press, 1975.\
Thrift, Nigel. *Non-Representational Theory: Space, Politics, Affect*. London: Routledge, 2007.\
Underwood, Ted. “Topic Modeling Made Just Simple Enough.” *The Stone and the Shell*, April 7, 2012. https://tedunderwood.com/2012/04/07/topic-modeling-made-just-simple-enough/.\
Weheliye, Alexander. *Habeas Viscus: Racializing Assemblages, Biopolitics, and Black Feminist Theories of the Human*. Durham: Duke University Press, 2014.\
WhatEvery1Says Project. “The WhatEvery1Says (WE1S) Project: A Prospectus,” October 10, 2017. https://we1s.ucsb.edu/about/we1s-prospectus/.
]

#block(width: 100%, above: 0.7em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.2pt, fill: luma(55))[致谢：感谢 WhatEvery1Says 项目的首席研究员（艾伦·刘、杰里米·道格拉斯、林赛·托马斯与斯科特·克莱曼），以及我在项目“社会群体与人文学科”团队中的队友（Sami Alsalloom、Susan Burtner、Melissa Filbeck、sam goli、Giorgina Paiella 与 Tyler Shoemaker），感谢他们对产生本文发现的工作的智识与技术贡献。没有我与这些人并肩的协作，本文不会存在。]
]
