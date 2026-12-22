#import "../template.typ": *

#ch([第 6 章　具身数据库：种族、性别与社会正义])

#origtitle([Embodying the Database: Race, Gender, and Social Justice])

#byline([多萝西·金（Dorothy Kim）])

在塔拉·麦克弗森 2012 年开创性文章《为什么数字人文如此白人？或思考种族与计算的历史》中，她解释道：

#bq[
[我]们在把关于种族（或其他差异模式）的讨论与数字人文内的技术生产（或我们对代码的研究）编织在一起时遇到的困难，实际上是我们技术系统设计本身的效果，这些设计出现在二战后的计算文化中。数字的这些起源继续萦绕我们对计算机的学术介入，支撑着我们如此轻易地在数字人文与数字媒介研究中把种族考量隔开。#footnote[Tara McPherson, “Why Are the Digital Humanities So White? or Thinking the Histories of Race and Computation,” in *Debates in the Digital Humanities*, ed. Matthew K. Gold (Minneapolis: University of Minnesota Press, 2012), 140.]
]

她问批评者是否可以“论证数字计算的结构本身至少部分地发展出来，正是为了隔离并容纳种族？进一步，我们能否理解，我们自己的批判方法论正是这一认识论转变的继承人？”#footnote[同上，143 页。] 她援引奥米与威南特，追问道：“我们该如何理解二战后种族组织原则向知识的技术组织的注入？”#footnote[同上。另见 Michael Omi and Howard Winant, *Racial Formation in the United States*, 3rd edn. (New York: Routledge, 2014).] 她的文章随后把 UNIX 的发展与结构框架——关乎模块化目标，以“减少‘全局复杂性’并干净地把一个‘邻居’与另一个分开”——与城市白人逃亡、空间隔离，以及冷战期间成为中心的文学理论传统新批评并置。#footnote[McPherson, “Why Are the Digital Humanities So White?” 149.] 正如她从克里斯托弗·纽菲尔德与杰拉尔德·格拉夫的工作所解释的，新批评“无情的形式主义，是‘去政治化’的‘逻辑推论’[……]，它‘以技术取代能动性’”；这一批判讨论把新批评的框架与商业管理文化、模块化系统以及计算模块化代码的框架对齐。#footnote[同上，149–50 页。] 把语境与关系性从文本文化中解耦，成为让身体远离文本、文本性、数据与数据库中心的手段。

麦克弗森写作并发表这篇文章的世界，是她所描述的“后种族”世界。我认为，在这个特定的政治、文化与批判时刻，我们已经揭穿了“后种族”的神话。#footnote[同上，152 页。] 她呼吁扩展“代码”“算法”“界面”素养的批判方法论，如今已成为晚期法西斯监控文化中的日常期刊文章；这一文化在过去五年里想告诉我们：AI 是种族主义和性别主义的；亚马逊与 Palantir（彼得·蒂尔从其 Cambridge Analytica 工作发展出的公司）正帮助定位无证美国人，帮助 ICE 驱逐他们；23andMe 与 Ancestry.com 正在收集你的生物识别与 DNA 档案，以便交给执法部门及其他乐意用于监控的人。#footnote[同上，154 页。另见 Chris Mooney and Juliet Eilperin, “EPA Website Removes Climate Science Site from Public View after Two Decades,” *Washington Post*, April 29, 2017, https://www.washingtonpost.com/news/energy-environment/wp/2017/04/28/epa-website-removes-climate-science-site-from-public-view-after-two-decades/; Samantha Schmidt and Peter Holley, “A ‘Dreamer’ Claims He Was Secretly Deported. The Government Claims It Never Happened,” *Washington Post*, April 19, 2017, https://www.washingtonpost.com/news/morning-mix/wp/2017/04/19/the-trump-administration-has-deported-a-dreamer-for-first-time-advocates-say/; Evan Taparata, “President Trump, How Is Letting Internet Providers Sell Consumers’ Browsing Data in the Public Interest?” *PRI*, April 16, 2017, https://www.pri.org/stories/2017-04-16/president-trump-how-letting-internet-providers-sell-consumers-browsing-data.] 我们每天在个人、地方、国家与全球层面被轰炸：数字数据、工具、算法与界面多么不中立。正如我们在过去四年选举（2016—2020）中所见，明显清楚的是，我们的数字工具、数字系统、学术与身体都是政治的。没有躲在中立标志后面的余地。

事实上，我们可以通过考察萨菲娅·诺布尔的《压迫的算法》来更新这一观点；她在开篇简明指出：“本书关乎新自由主义时代算法的权力，以及那些数字决策强化压迫性社会关系、实施新种族 profiling 模式的方式，我称之为技术性红线。”#footnote[Safiya Umoja Noble, *Algorithms of Oppression: How Search Engines Reinforce Racism* (New York: NYU Press, 2018), 1.] 这本书承接了麦克弗森的方法论行动号召，要求一种重视“更广阔语境、有意义关系与杂糅边界穿越”的实践。#footnote[McPherson, “Why Are the Digital Humanities So White?” 154.] 但诺布尔考虑了数据计算的更长历史，并解释：“在互联网和我们日常技术使用中，歧视也嵌入计算机代码，并越来越多地嵌入我们无论自愿与否都依赖的人工智能技术中。我相信人工智能将成为二十一世纪主要人权问题。”#footnote[Noble, *Algorithms of Oppression*, 1.] 我们如何走到这个关口：二十一世纪下一个——关于种族、性别、性取向、残障等——人权舞台将是 AI 技术的发展？我要论证，人工智能以及我们当前对其潜在危害的讨论，始于对我们过去与计算数据库及数据生命政治互动的考察。

我将通过信息传播（也常称书籍史）的历史透镜，从监控研究角度，运用西尔维娅·温特与亚历山大·韦赫利耶关于黑人女性主义与生命政治的工作，以及文学读者反应与接受理论，来考察数据库、数据与信息文本性。本文方法论借鉴媒介考古学；正如洛里·爱默生《读写界面》所写，“媒介考古学[……]提供一种发人深省的概念摩擦：某些与该领域认同的理论家[……]用它来进行‘对‘新’逆着过去纹理的诠释学阅读，而不是从过去到现在讲述技术史’”。#footnote[Lori Emerson, *Reading Writing Interfaces: From the Digital to the Bookbound* (Minneapolis: University of Minnesota Press, 2014), xii.] 这不是技术凯旋主义的线性历史，也不是可读、轻易、直线或按序阅读过去。本文既探索文本物质性、平台研究与媒介考古学，也考察交互媒介结构的设计。我的要点是提出并尝试回答麦克弗森文章中心的那个问题：“所以，如果我们总是已经与机器共谋，我们该做什么？”#footnote[McPherson, “Why Are the Digital Humanities So White?” 152.]

在本章中，我们将遇见麦克弗森所期望的数字人文另一种愿景：“混合实践者、艺术家—理论家、编程人文主义者、行动主义学者、理论档案员、批判种族编码者”。#footnote[同上，154 页。] 我将处理身体的可见性与可读性，以及“监控”与“下层监视”中使用的“战术”。正如西蒙娜·布朗在《黑暗之事：论黑人性的监控》中所解释：“[史蒂夫]·曼发展出‘下层监视’一词，命名对监控所包含权力关系的主动倒转。对曼而言，下层监视是‘由一个对监视对象不拥有权力或权威的实体进行观察与记录’的行为。”#footnote[Simone Browne, *Dark Matters: On the Surveillance of Blackness* (Durham: Duke University Press, 2015), 18–19. 另见 Steve Mann, “‘Reflectionism’ and ‘Diffusionism’: New Tactics for Deconstructing the Video Surveillance Superhighway,” *Leonardo* 31, no. 2 (1998): 93–102.] 因此，本文筛选并考察数据库的纹理——讲述其系统中身体的故事，使那些身体可见并标记出来，让那些身体找到实施下层监视的方式。

我讲述数据库的杂糅历史：跨历史、跨大西洋、跨媒介。这是一部未装订的数据库史：一种具有中世纪时间开端的资讯与文本形式。作为一种技术信息结构，数据库总有结构化种族主义、性别主义、健全主义及其他压迫系统的陷阱。因为数据库组织数据——从而组织身体——其组织机制、各种界面模式始终与身体感官经验相关。数据库是一种组织交流的折衷机制，因为它也是关于数字人文讲述的基础叙事。然而，还有哪些数据库模型会故障并重新排列我们的框架？我要论证，媒介史的方向性并非以进步模式线性移动，而是有多个角度与射线。数字人文中的数据库史一直以一种特别传统、中世纪、白人、进步模式的方式被讲述，推崇一个偶然而无辜的起源点。本文提供数据库更杂糅的历史，恰恰因为数据是具身的，而数据库对某些种族化、性别化、残障、非异性恋规范的身体有如此可怕的政治与物质后果。二十世纪计算数据库的历史，也是种族化、宗教性种族灭绝的历史。

此外，我的叙述不是标准叙述——允许我们恢复并颂扬这些历史中女性与边缘群体。我们也必须处理困难的历史，包括白人至上主义与纳粹种族灭绝政治，它们使某些身体亲密地成为建造与运行种族灭绝数据库的一部分。这样，我使用福柯的谱系概念，打断技术进步的觀念以及神话般无辜的起源。我把这种福柯式数字人文谱系拿回来，因为我相信，作为人文学者，我们必须对人文计算的实证主义历史书写感到不安。我相信，如果我们要塑造数字人文，就必须以社会正义与数据伦理为中心原则。而这就是我文章结尾试图处理的——是否有方法与方式去打断、抵抗我们身处这些数字种族灭绝机器中的处境？我的文章行程始于前殖民与前哥伦布美洲，前往工业化十九世纪法国与英格兰，然后是美国与欧洲之间的跨大西洋讨论。时间上，我始于中世纪晚期，但地点在美洲。

#sec([数字交互数据库的另类历史：基普])

我杂糅媒介史中的第一个信息界面，把我们置于美洲的中世纪时间空间。在此，这一时间／地理位置让我们能斜视另一个传统框架——书籍史。在马特·科恩与杰弗里·格洛弗为《殖民媒介景观》写的导论中，他们解释如何扩展欧洲中心书籍史的框架，以把其他传播形式带入讨论。他们的扩展背离了书籍史讨论中进步与发展的线性模型。#footnote[Matt Cohen and Jeffrey Glover, “Introduction,” in *Colonial Mediascapes*, eds. Matt Cohen and Jeffrey Glover (Lincoln: University of Nebraska Press, 2014), 1–43.] 受伊丽莎白·布恩与瓦尔特·米尼奥洛编的《无字书写》推动，科恩与格洛弗尤其认识到米尼奥洛的观点：“书写史不是驱动走向字母表的进化过程，而是一系列共同进化过程，其中不同书写系统遵循自身转变。”#footnote[同上，3 页。见 Walter Mignolo, “Literacy and Colonization: The New World Experience,” in *1492/1993: Re/discovering Colonial Writing*, eds. René Jara and Nicholas Spadaccini (Minneapolis: Prisma Institute, 1989), 62. 另见 Elizabeth Hill Boone and Walter Mignolo, eds., *Writing without Words: Alternative Literacies in Mesoamerica and the Andes* (Durham: Duke University Press, 1994).] 因此，他们论证“媒介塑造但不决定交流中的意义”。#footnote[Cohen and Glover, “Introduction,” 3. 他们进一步解释，就标题而言，方法上取自“后殖民人类学与历史媒介研究，其中媒介范畴的重新定义提供了抵抗目的论文化发展故事吸引力的方式，这些故事源于对书写与印刷的推崇”（3）。] 他们背离以西欧学术叙事为中心的书写、文本与书籍史，转向“媒介”，以打开非字母驱动的传播形式，包括“表演及其他非文本传播与临时媒介的重构”。#footnote[同上，4 页。关于使用“书籍史”与“识字”来处理前哥伦布、前殖民与殖民媒介的问题，见 Germaine Warkentin, “Dead Metaphor or Working Model? ‘The Book’ in Native America,” in *Colonial Mediascapes*, eds. Matt Cohen and Jeffrey Glover (Lincoln: University of Nebraska Press, 2014), 47–75; Andrew Newman, “Early Americanist Grammatology: Definitions of Writing and Literacy,” in *Colonial Mediascapes*, 76–98.]

然而，把书籍史联系原住民历史重铸的工作，也已被原住民学者处理。在丽莎·布鲁克斯的《共同之锅》中，她解释：

#bq[
正如原住民作家把词与图像的二元编制为关系框架，他们也挑战我们避免“把口述与书写分离的对立思维，其中口述构成真实文化，书写构成污染文化”，正如穆斯科吉作家克雷格·沃马克在《红对红》中所争辩。他提出这种观念实际上可能阻碍我们理解原住民美洲“庞大且被大大低估的书写传统”。像西尔科一样，沃马克举出抄本为例——“接触前用玛雅图画符号书写，接触后用拉丁字母的玛雅语书写”——作为“这些方面迷人的研究”。正如他正确指出：“这些书被用作口述传统的补充而非替代。这些书在接触前的学校里被背诵甚至阅读，以教育年轻人口述传统。于是，书作为传递重要文化信息的有效方式这一观念是古老的，与口述传统本身一致。”\
\
同样，西尔科强烈谈论口述与书写传统的相互依赖，并指出采用字母书写作为一种适应形式。[……][她]讲述原始玛雅抄本有补充文本，是在欧洲人到来后创作的。她解释这些文本用西班牙语和拉丁语写成，“由[玛雅孩子]第一代在神父送进的学校里书写。他们会读会写。他们回家时，长老们看到口述传统无法维持，因为你在这种规模上有种族灭绝[……]。老人们思考它，让人向他们解释书写是什么。他们恍然大悟；它是一种工具。它是一种工具。”#footnote[Lisa Tanya Brooks, *The Common Pot: The Recovery of Native Space in the Northeast* (Minneapolis: University of Minnesota Press, 2008), xxii. 她引用 Laura Coltelli 对 Silko 的访谈，见 Allen Richard Chavkin, ed., *Leslie Marmon Silko’s Ceremony: A Casebook* (Oxford: Oxford University Press, 2002), 153.]
]

我还要在此限定：正如批评者恰当地指出，原住民作家即使使用了他们对帝国定居者殖民工具——对书信史、英语写作与殖民修辞的理解——来建构马莱亚·鲍威尔以十九世纪两位原住民知识分子萨拉·温内穆卡·霍普金斯与查尔斯·亚历山大·伊斯特曼为例所描述的“生存修辞”，他们也容易被从英美记录中抹除。她写道：

#bq[
尽管数百年压力，先来自欧洲殖民者，后来自欧裔美国人，美洲印第安人并未消失。尽管我们的可见性在美国民族叙事中被反复抹除，我们同样坚持地重新塑造自己并重新出现。[……]在欧裔美国人坚持我们缺席中，我们变得永久在场。[……]我的要点是，即便我们以不那么慷慨的方式接受了欧裔美国人文化参与的工具，原住民一直用那些意在移除、保留、同化、文化化、废除并看不见我们的关于“印第安人”的政策与信念，作为重新构想我们历史、以我们自己的多样而多重形象重新想象印第安性、在这片大陆上创造并再创造我们在场的主要工具。#footnote[Malea Powell, “Rhetorics of Survivance: How American Indians Use Writing,” *College Composition and Communication* 53, no. 3 (2002): 427–28.]
]

最后，讨论原住民性、媒介与文本／文本性，也意味着我们应考察玛丽莎·埃伦娜·杜阿尔特在《网络主权》中的工作。她在第一章问：

#bq[
技术概念如何与原住民性概念相关？塑造当代日常生活的技术装置如何被编织进那些定义何为原住民的时刻？[……]这些平行想象如何编织在一起？以网络与关系思考，如何帮助我们理解技术与社会之间的分界如何在原住民语境中显现？理解技术、原住民性与网络概念，需要理解传播技术与原住民族——印第安人——在现代技术推进的民族国家形成中完成的功能。\
\
我们可以考虑无线移动电话的谱系，在固定电话之前，在无线电报之前，当铁路大亨竞相修建横贯大陆铁路时。在美国与加拿大部分地区，十九世纪末意味着日益工业化现代性时代的开始，也是针对原住民族百年运动的世纪。[……]随着蒸汽机与电报的发明，以及弗雷德里克·杰克逊·特纳逐渐兴起的昭昭天命愿景，横贯大陆交通、传播与航运的梦想似乎非常可能。#footnote[Marisa Elena Duarte, *Network Sovereignty* (Seattle and London: University of Washington Press, 2017), 9–10.]
]

我不认为杜阿尔特同时使用织物艺术——编织——的语言与技术谱系及定居者殖民种族灭绝问题，只是偶然巧合。这样，我们可以看到数字与计算技术的历史总是与暴力、种族灭绝以及对最边缘最脆弱社区的毁灭性伤害缠绕在一起。

在考虑杂糅数据库史、生存修辞、定居者殖民主义与北美的纠缠以及书籍史时，我把目光转向美国“媒介”的一个典型例子——安第斯基普中“非文本”传播形式。在早期记述中——例如塞缪尔·珀切斯的《珀切斯游记：包含英国人及其他人的海上航行与陆地旅行世界史》，在其“论世界各民族所使用字母多样性”一节——南美基普被想象为一种视觉传播字母表。珀切斯写道：

#bq[
至于多样性与不同形式，技艺已极大丰富：无论在主题还是工具上，有些用铅笔书写，如日本人和中国人；有些用笔；有些用铁制工具，如马拉巴尔人；用宝石、黄铜或其他金属；在写字板、叶子、树皮、木头、石头、空气、沙、尘、金属、纸、布、羊皮纸以及无数其他材料上；在形式与方式上，用石头或线绳中的基普，如秘鲁；用图像，如墨西哥，以及埃及象形文字……#footnote[Samuel Purchas, *Hakluytus posthumus, or Purchas his Pilgrimes*, Vol. I (1642; repr. New York: Macmillan, 1905), 492. 另见 Molly Farrell, *Counting Bodies: Population in Colonial American Writing* (Oxford: Oxford University Press, 2016), 23.]
]

相反，基普是一种触觉的、具身感知的原住民数据库系统。我提出基普作为例子，以抵抗数据库进化进步模型的观念。基普是一个另类媒介史节点，是信息传播漫长历史的一部分；此外，它展示数据库及其组织身体所能涵盖的不同方向与能力。#footnote[Cohen and Glover, “Introduction,” 34. Cohen 与 Glover 指出 Frank Salomon 的工作。Salomon 写“一种更全向的铭刻模式”（6）。见 Frank Salomon, *The Cord Keepers: Khipus and Cultural Life in a Peruvian Village* (Durham: Duke University Press, 2004), 6.]

安第斯基普是一种早期信息传播数据库，被认为组织人口普查、食物与农业清单、村庄及其他人口中心、历法、谱系，从而各种统计、会计与叙事信息。据称来自西班牙殖民者证词，基普也用来记录书信、历史、家庭信息与叙事故事。#footnote[本文在 Gary Urton 性骚扰指控公开信息已知前定稿。我在此写明以承认这一点，并致歉无法修订以使他的工作不那么突出。Gary Urton, *Signs of the Inka Khipu: Binary Coding in the Andean Knotted-String Records* (Austin: University of Texas Press, 2003), 1–3. 见基普数据库项目：http://khipukamayuq.fas.harvard.edu.] 它是一种信息媒介数据库，其历史始于印加帝国（约 1450—1532）之前，但其名称基普取自帝国行政世界语言克丘亚语中“结”一词。#footnote[Urton, *Signs of the Inka Khipu*, 1.] 作为由皮肤与结构成的数据系统，它是交互的、触觉的 mise-en-système（系统内布置）。

约翰娜·德鲁克在其《图写：知识生产的视觉形式》中讨论了数字媒介环境如何是一种 mise-en-système。#footnote[Johanna Drucker, *Graphesis: Visual Forms of Knowledge Production* (Cambridge: Harvard University Press, 2014).] 正如我所写，这意味着它们需要“多模态阅读、创造与解释”；交互的 mise-en-système 用德鲁克的话说，是“行动的环境”。#footnote[Dorothy Kim, “Building Pleasure and the Digital Archive,” in *Bodies of Information: Intersectional Feminism and the Digital Humanities*, eds. Elizabeth Losh and Jacqueline Wernimont (Minneapolis: University of Minnesota Press, January 2019), 233.] 我曾论证，尽管中世纪书籍史发明了“页面布置”（mise-en-page）的组织框架——布局、边注、副文本、栏、目录、索引、章标题等——中世纪手稿也可以是一种交互 mise-en-système。我们在这里，在前哥伦布与前殖民与欧洲抄本的接触中，发现的是一种交互的“数字”（与手和手指界面互动）mise-en-système，它是一套始终流动的信息生态系统，其中“提出的主要问题是界面如何迭代地在不同时刻‘ enunciate’主体／用户／读者”。#footnote[Kim, “Building Pleasure,” 4.]

基普是数字交互且触觉的 mise-en-système 信息数据库，要求动态多模态具身制作与阅读。它已经总是一个行动环境，本质上是一个具身而有活力的数字系统。基普通过手工（用人类手指）扭转、打结、编织各种棉线和／或动物毛发线制成，被印加基普的领军学者称为一种“二进制代码”。正如加里·厄顿解释，基普是“一种基于信息单位的传播系统，信息单位采取符号或信号串的形式，每个个别单位代表一对替代性（通常相反）身份或状态中的一个或另一个”。#footnote[Urton, *Signs of the Inka Khipu*, 1.] 2017 年初，萨宾·海兰在《当代人类学》的文章揭示，安第斯圣胡安·德·科拉塔村十七与十八世纪较晚的基普，可能是语素音节书写系统的证据，它使用不同绳子（用多种动物毛发）和十四种不同颜色，允许九十五种绳模式，创造代表音节或词的组合。#footnote[Sabine Hyland, “Writing with Twisted Cords: The Inscriptive Capacity of Andean Khipus,” *Current Anthropology* 58, no. 3 (2017): 412–19; Daniel Stone, “Discovery May Help Decipher Ancient Inca String Code,” *National Geographic*, April 19, 2017, http://news.nationalgeographic.com/2017/04/inca-khipus-code-discovery-peru/.] 海兰近来的研究也凸显一种原住民媒介物件的复杂性，它有从中世纪时期到当下安第斯生活使用的长时段历史。于是，这是一部复杂的、迭代的、不断变化的美国原住民媒介数据库史。2017 年底，哈佛本科生曼尼·梅德拉诺似乎开始破解基普代码，他最近发表在《族裔史》上。#footnote[Manuel Medrano and Gary Urton, “Toward the Decipherment of a Set of Mid-Colonial Khipus from the Santa Valley, Coastal Peru,” *Ethnohistory* 65, no. 1 (2018): 1–23.] 厄顿与梅德拉诺比较了 1670 年代西班牙人口普查文件与秘鲁特定地区的基普：

#bq[
殖民者称之为 revisita（重访），是对生活在秘鲁西部圣塔河谷雷瓜伊村周围六个氏族的一次重新评估。该文件在同一地区、同一时间制作，与他数据库中一组六个基普对应，所以理论上它与基普记录的是同样东西。\
\
检查后，厄顿发现文本中列有 132 名贡赋缴纳者，基普中有 132 根绳。细节也吻合，绳上的数字与西班牙文件所说征收的费用相匹配[……]。梅德拉诺费力地生成基普数据表，并梳理它们以寻找匹配模式。今年，他与厄顿首次表明，垂绳系在主绳上的方式表明个人属于哪个氏族。#footnote[Daniel Cossins, “We Thought the Incas Couldn’t Write: These Knots Change Everything,” *New Scientist*, September 26, 2018, https://www.newscientist.com/article/mg23931972-600-we-thought-the-incas-couldnt-write-these-knots-change-everything/.]
]

这两项关于基普的独立研究发现都清楚表明，基普确实编码叙事信息。海兰解释，她的基普揭示“这是一种本质上三维的书写系统，依赖触摸与视觉”。#footnote[同上。] 厄顿相信基普可能是“语义图式的，一种传达信息而不绑定单一语言的符号系统。换句话说，它们类似于路标，我们都知道符号含义而无需拼读”。#footnote[同上。] 换言之，基普可能是一种触觉的、感官的代码系统。

其媒介考古学基于处理过的动物毛发（“小羊驼、羊驼、原驼、大羊驼、鹿与啮齿动物兔鼠”）和棉花编织的硬件。#footnote[Stone, “Discovery May Help Decipher Ancient Inca String Code.”] 厄顿与其他基普学者讨论的有趣问题之一是，究竟谁“制造”了基普。#footnote[Urton, *Signs of the Inka Khipu*, 121–25.] 谁制造这一数据库装置的硬件，谁结构其编码软件？这个问题困扰学者，因为南美早期西班牙殖民文件中没有确定记述解释究竟谁制造它们。然而，厄顿强调“十七世纪奥斯定会修士安东尼奥·德·拉·卡兰查”在其《秘鲁圣奥古斯丁修会伦理编年史》中一段有启发的段落。#footnote[同上，121 页。] 卡兰查描述基普卡马约克（khipukamayuq，结的制作者／记录者／阅读者）#footnote[同上，3 页。] 的工作如下：

#bq[
[基普卡马约克]不断研究符号、密码与关系，把它们教给继任者，这类秘书很多，每个被分配特定类别的材料，必须把故事、传说或歌谣套到（或配合）作为索引与“地点记忆点”[punto para memoria local] 的结上。#footnote[同上，122 页。这是 Urton 对 Antonio de la Calancha, *Crónica moralizada del orden de San Augustín en el Perú con sucesos ejemplares en esta monarquía*, Vol. 1: Transcripción, studio crítico, notas bibliográficas e índices de Ignacio Prado Pastor (1638; repr. Lima: Universidad Nacional Mayor de San Marcos, 1974), 205 的翻译。]
]

描述表明，基普卡马约克的角色是能够加减、阅读、解释并基本为这一媒介数据库做数据录入的人；其他人创造媒介数据库的物理组件，也设定软件编码（结、颜色等的框架）。厄顿解释，关于谁创造基普组件的明确讨论可能太明显，西班牙殖民文献记述不认为需要讨论。安第斯文化有高度纺织品生产与产出。女性创造纺织品；女性会“纺、捻、染、结”线。#footnote[Urton, *Signs of the Inka Khipu*, 123.] 正如我们在费利佩·瓜曼·波马·德·阿亚拉的《新编年史与善政》中这张图所见，#footnote[同上，123 页。手稿数字版见 http://www.kb.dk/permalink/2006/poma/info/en/frontpage.htm.] 有“被选中的女性”纺线。研究——尽管厄顿与其他学者希望有更多证据——表明女性制造媒介数据库的硬件（线、编织等），也创造软件——即把基普框定为媒介数据库的代码本身。早在西欧对以二进制代码建构的交互多模态数据库系统的看法之前，我们就有这种数据库的漫长 capacious 历史，由安第斯原住民女性作为其深厚纺织编织文化的一部分建造、设计与生产。

正是从瓜曼·波马·德·阿亚拉的《新编年史》中，#footnote[手稿，约 1615 或 1616 年。见 Farrell, *Counting Bodies*, 21–28.] 我们也有一个例子，说明触觉的、数字交互数据库 mise-en-système 如何能被翻译为欧洲抄本 mise-en-page。《新编年史》讨论“印加社会中男人与女人的‘道路’”的第一书写页，其页面布置看起来是一种中介形式。页面顶部布置为下降三角形，波马·德·阿亚拉似乎“在页面上添加线条[……]像基普上的绳一样垂下”。#footnote[Ralph Bauer, “Titu Cusi Yupanqui’s Account of the Conquest of Peru,” in *Colonial Mediascapes*, eds. Matt Cohen and Jeffrey Glover (Lincoln: University of Nebraska Press, 2014), 338.] 因此，媒介史的方向性并不线性地从 mise-en-page 进步到 mise-en-système，而是有多条路径与循环。此外，拉尔夫·鲍尔题为《作为基普的“书写”》的文章论证，书《印加唐·迭戈·德·卡斯特罗·蒂图·库西·尤潘基致唐·洛佩·加西亚·德·卡斯特罗学士的指示》——1571 年蒂图·库西·尤潘基（印加王朝倒数第二位统治者）与“一位奥斯定会修士兼梅斯蒂索秘书”的合作——揭示蒂图·库西把欧洲抄本书写文化视为一种基普。蒂图·库西也把奥斯定会修士与混血秘书框定为基普卡马约克，能把他的传播塑造成西班牙文献文化合适的材料与文类形式。#footnote[同上，325 页。] 这些例子表明，一直存在数字交互与触觉媒介的模型，尤其在超越建立进步叙事观念的西欧模型之外。它们也揭示媒介与文化翻译是多方向的。

#sec([织机、循环、洛芙莱斯])

文本／纺织／文本性的并置，一直是媒介传播史尤其是数据库史中的持续联系。它成为英国浪漫主义与早期维多利亚文学及科学史的中心隐喻。在这一时间／地理实例中，数据库史回到物质性的纹理以及布与织物的隐喻，形式是提花织机、阿达·洛芙莱斯伯爵夫人以及计算数据库软件的理论化。

数字数据库的通行叙事始于十八世纪晚期的丝织机与里昂城。正如一位纺织品保护的新近批评者解释：“织机像计算机一样，使用二进制代码处理无限复杂的信息。”#footnote[Amanda Grace Sikarskie, *Textile Collections: Preservation, Access, Curation, and Interpretation in the Digital Age* (New York: Rowan and Littlefield, 2016), 1.] 里昂丝绸业的创新是约瑟夫-玛丽·提花改良并发明可编程织机，以更快生产提花丝织物（即锦缎）。这通过使用纸打孔卡引导织机精确编织提花丝织物实现，把生产速度从每天两英寸材料变为每天两英尺。#footnote[同上，2 页。James Essinger, *Jacquard’s Web: How a Hand-Loom Led to the Birth of the Information Age* (Oxford: Oxford University Press, 2007), 1–44.] 这也使许多先前手工把图案送入织机的人失业。提花织机 1801 年发明并获专利，揭示织机本身是这一计算系统的硬件，打孔卡是软件。

在英格兰，查尔斯·巴贝奇与阿达·洛芙莱斯伯爵夫人都迷恋提花织机，尤其是这些打孔卡的作用。#footnote[James Essinger, *Ada’s Algorithm: How Lord Byron’s Daughter Ada Lovelace Launched the Digital Age* (Brooklyn: Melville House, 2014), 131–48.] 奥古斯塔·阿达·拜伦（1815—1852）是浪漫主义诗人拜伦勋爵与安娜贝拉·米尔班克唯一婚生子女。

#bq[
你的面容可像你母亲，我美丽的孩子！阿达！我家族与心灵唯一的女儿？上次我见你年轻的蓝眼睛，它们微笑，然后我们分别——不像现在这样分别，而是带着希望。——猛然惊醒，水在我周围翻涌；高处风扬起声音：我离去，去向未知；但时辰已过，那时阿尔比恩渐小的海岸能令我眼忧伤或欢喜。#footnote[Lord Byron, “Childe Harold’s Pilgrimage,” Canto 3, 1816. 引自 Stephen Greenblatt, ed., *The Norton Anthology of English Literature*, Vol. D: The Romantic Period, eds. Deidre Shauna Lynch and Jack Stillinger, 9th edn. (New York: W. W. Norton and Company, 2012), 622.]
]

她生命第一个月认识父亲，此后从未再见他。据所有记述，母亲抚养教育她，试图遏制任何诗意与过度浪漫倾向——她受数学与音乐逻辑训练。她与母亲在著名科学家与发明家查尔斯·巴贝奇的伦敦沙龙中交际，巴贝奇常客包括 varied 知识圈，其中有女性数学家与科学家玛丽·萨默维尔。萨默维尔显然通过阅读维多利亚刺绣杂志——其中为读者包含复杂数学谜题——而热衷数学。#footnote[Essinger, *Jacquard’s Web*, 127.] 1833 年 6 月巴贝奇的一次沙龙上，阿达·洛芙莱斯首次遇见巴贝奇的差分机。#footnote[同上，85 页。] 这是由蒸汽驱动、使用打孔卡的自动计算机器。她与巴贝奇就共同数学与科学兴趣、尤其是他下一轮蒸汽引擎分析机通信多年。分析机因缺乏资金从未生产，但其观念被讨论并在纸上原型化。伦敦科学博物馆使用分析机设计图，在二十一世纪组装了一台。#footnote[同上，113–30 页。] 1843 年，阿达·洛芙莱斯发表从法文翻译的意大利工程师路易吉·梅纳布雷亚对巴贝奇分析机的解释。译后，洛芙莱斯添加一长组译者注，既解释引擎，也理论化其可能性。#footnote[同上，149–80 页。另见 L.F. Menabrea, “Sketch of the Analytic Engine Invented by Charles Babbage with Notes upon the Memoir by the Translator, Ada Augusta, Countess of Lovelace,” Fourmilab, https://www.fourmilab.ch/babbage/sketch.html.] 她写道：

#bq[
差分机实际上（已部分解释）只能做加法；任何其他过程，甚至简单减法、乘法与除法，也只能在通过明智数学安排与技巧可把它们归结为一系列加法的范围内由它执行。[……]相反，分析机可以同样便利地加、减、乘或除；并直接执行这四种操作，不需其他三种辅助。这一事实意味着一切；几乎不必指出，例如，差分机只能制表而不能发展，分析机则既能制表也能发展。#footnote[Menabrea, “Sketch of the Analytic Engine.”]
]

两种引擎可能性之间的具体差异，随后被洛芙莱斯移入文本／纺织／纹理隐喻的语言：

#bq[
分析机的显著特征，以及使它可能被赋予如此广泛能力——足以使这引擎成为抽象代数的执行右手——的，是把提花为通过打孔卡调节锦缎织物制造中复杂图案而设计的原理引入其中。两种引擎的区别就在于此。差分机中不存在任何此类东西。我们可以最恰当地说，分析机编织代数图案，正如提花织机编织花朵与叶子。#footnote[同上。]
]

洛芙莱斯在“程序化计算机”实际存在近一百年前就指认了其愿景。她通过诗性隐喻表达这一技术愿景。这一诗性隐喻把她扎根于我们现在会认作环境人文的东西中——她把计算网络框定为自然生态系统。这样，她的《译者注》成为艺术与数学科学协作的文本。她的文章成为西欧数字数据库框架从中涌出的基础。

洛芙莱斯还为分析机写了若干命令序列，并在完成这些序列时使用、玩弄并精炼若干结构“技巧”——子程序、循环与跳转。#footnote[Howard Rheingold, “The First Programmer Was a Lady,” in *Tools for Thought: The History and Future of Mind-Expanding Technology* (Cambridge: MIT Press, 2000), 35.] 这些术语与实践在计算处理中是标准的，尤其指向纺织品与触觉在计算数据库史中的重要性。尤其“循环”观念成为创建指令的方式，使引擎或计算机能返回并重复先前序列。#footnote[同上。] 洛芙莱斯于是发明了计算“循环”——正如霍华德·莱因戈尔德解释，“每种当代编程语言中最基本的程序”。#footnote[同上。]

洛芙莱斯设想的分析机未来潜能之一是它能创作复杂音乐。2015 年，博德利图书馆的皮普·威尔科克斯与一组音乐学家及计算机科学家用分析机和洛芙莱斯对编程音乐的兴趣做实验。他们进行一系列人文“制作”实验，涉及多种技术：“从软件模拟器、网络应用与计算机代数系统的使用，到 arduino 微控制器硬件构建、基于智能体的模拟以及现代专业音频工具的脚本编写。”#footnote[见 Pip Wilcox, “Numbers into Notes — Ada Lovelace and Music,” Bodleian Digital Library, December 14, 2015, https://blogs.bodleian.ox.ac.uk/digital/2015/12/14/numbers-into-notes-ada-lovelace-and-music/; “Research Uncovered — The Imagination of Ada Lovelace: Creative Computing and Experimental Humanities,” Bodleian Digital Library, January 9, 2017, https://blogs.bodleian.ox.ac.uk/digital/2017/01/09/pipwillcox/.] 这些实验通过计算制造创造了一个分析机声景。史蒂夫·古德曼在《声音研究读本》中的文章《振动力的本体论》解释，声音“来拯救思想而非相反，迫使思想振动，放松其被组织或石化的身体”。#footnote[见 Christopher Roman and Dorothy Kim, “Introduction: Medieval Sound,” *Sounding Out!* April 4, 2016, https://soundstudiesblog.com/2016/04/04/17060/; Steve Goodman, “The Ontology of Vibrational Force,” in *The Sound Studies Reader* (New York: Routledge, 2012), 70.] 这正是使我们在感官上重新评估计算编程创造与技术开端之纹理、联系当代身体的实验。

2015 年，李维斯公司与谷歌合作推出名为 Jacquard 的新产品。承接纺织品历史，也承接着计算机编码史，他们努力创造一件智能夹克，其中导电计算机线与纺织品让夹克充当计算装置。#footnote[Julian Chokkattu, “I Wore Levi’s Smart Jacket for Three Months, and It Changed How I Use My Phone,” *Digital Trends*, April 9, 2018, https://www.digitaltrends.com/wearables/levis-smart-jacket-changed-how-i-use-my-phone/.] 它是编织的、触觉的计算装置，一种可穿戴技术，触摸、滑动及其他触觉动作控制你是否能关掉音乐、倒回、解释你何时到达目的地等。相比“智能手表”，Jacquard 夹克也是一种编织的、计算形式的生物识别监控。#footnote[Avi Marciano, “Reframing Biometric Surveillance: From a Means of Inspection to a Formal of Control,” *Ethics and Information Technology* 21, (2019): 127–36.] 它能定位你的位置，并像其他生物识别监控形式——智能手表、23andMe、脸书等——一样可被使用，且结构上带有有毒种族主义、性别主义与健全主义等。#footnote[Mark Maguire, “Biopower, Racialization and New Security Technology,” *Social Identities* 18, no. 5 (2012): 593–607. 另见 Simone Browne, *Dark Matters*.] 于是 Jacquard 的历史成为一部把监控国家与生物权力议程编织到最脆弱社区之上的历史。

但正是埃德蒙·Y. 张的章节《为什么数字人文如此异性恋？》最精细地玩弄早期软件计算的纹理／文本／纺织元素。#footnote[Edmond Y. Chang, “Why Are the Digital Humanities So Straight?”（本书）。] 这篇文章用代码写成，是一款真正的文本游戏，某处问你想扮演艾伦·图灵、阿达·洛芙莱斯，还是普尔纳（Techland 2011 年《死亡岛》游戏中的角色）。如果你选择阿达·洛芙莱斯，你玩一个设在“织机房”的文本游戏，房间充满各种编织、纹理、挂毯、簇绒与刺绣织物。然后你遇到以文本代码创造的她的形象。这样，张的文本／文本性／纹理文章／游戏执行一个循环：它回到提花织机与查尔斯·巴贝奇。它循环回巴贝奇在沙龙向客人展示为珍奇之物的提花编织图像——约瑟夫-玛丽·提花与其织机及行业工具的图像，初看像蚀刻画，但正如阿尔伯特亲王正确猜到的，实际上是编织纺织品，用两万四千张打孔卡制成。它循环回维多利亚女性刺绣杂志中的数学谜题；它回到阿达自己名字中的“蕾丝”。#footnote[Menabrea, “Sketch of the Analytic Engine”; Sikarskie, *Textile Collections*, 1–10.]

如果张选择阿达让我们循环回计算机软件与数据库编程史以及性别化纺织／文本性／文本的隐喻，那么张选择扮演普尔纳——2011 年僵尸游戏《死亡岛》中的黑人女性角色——恰恰提醒我们种族主义、性别主义与压迫系统如何被建进编码机器。创造《死亡岛》的游戏公司意外把非零售版本送给 Steam；一位电脑玩家解锁游戏代码，发现普尔纳被分配一个可解锁技能，允许她“对男性受害者造成额外伤害”。游戏中称为“性别战争”，但代码显示计算机编码者与设计师命名为“FeministWhorePurna”（女性主义婊子普尔纳）。如果你疑惑为什么人工智能模型目前是种族主义与性别主义的，你可以把这看作数字计算设计如何是其创造者身体延伸的例子。这就是让我们的数字人文如此白人、如此异性恋的效果。

创造软件以编织、循环并链接代数代码，以及能把数字计算机文本与图式变成音乐与视觉艺术的计算制造，揭示计算数据库的可能性。但在这些常常令人敬畏、屏息的例子中，总有机器中的编码幽灵。当我们跟随打孔卡的媒介物件与纹理，我们回到塔拉·麦克弗森的问题：“所以如果我们总是已经与机器共谋，我们该做什么？”#footnote[McPherson, “Why Are the Digital Humanities So White?”] 除非我们知道并处理数据库史，否则永远无法处理我们的共谋。

#sec([打孔卡的故事：数字人文与数据伦理])

2016 年总统选举后，科技行业出现一份在线请愿与行动主义团体。他们在网站“never again”（http://neveragain.tech）贴出誓约，开始收集美国科技工作者签名：

#bq[
我们，签署者，是设在美国的科技组织与公司的雇员。我们是工程师、设计师、商业高管，以及工作包括管理或处理关于人的数据的其他人。我们选择与穆斯林美国人、移民以及所有生命与生计受即将上任政府拟议数据收集政策威胁的人团结一致。我们拒绝基于宪法保护的宗教信仰建立人的数据库。我们拒绝促成政府认为不受欢迎的人的大规模驱逐。\
\
我们已教育自己这些威胁的历史，以及技术与技术专家在实施它们中的角色。我们看到 IBM 如何合作使大屠杀数字化并精简，促成六百万犹太人及数百万其他人的死亡。我们记得二战期间日裔美国人的拘禁。我们认识到大规模驱逐促成了“种族灭绝”一词被创造来描述的那场暴行：土耳其 150 万亚美尼亚人被谋杀。我们承认种族灭绝不仅是遥远过去的遗物——在我们有生之年，图西族卢旺达人与波斯尼亚穆斯林等都是受害者。\
\
今天我们站在一起说：不在我们眼皮底下，永不重演。#footnote[“Our Pledge,” neveragain.tech, http://neveragain.tech/.]
]

这一誓约清楚表明数字人文领域一个中心而突出的要点：身体是一种数据；数据总是具身的。然而，这些与数据伦理相关的个人誓约也凸显数字研究中持续进行的讨论。萨菲娅·诺布尔与丽莎·中村最近在“数字民主”会议上都讨论了用“伦理”优先个人行为而非基于社区与群体的社会变革的问题。#footnote[“Digital Democracies,” Simon Fraser University, http://www.sfu.ca/digital-democracies/2019-conference.html. Lisa Nakamura 讨论同理心、伦理与 VR 游戏：“VR 2.0 想象它能成为‘种族同理心机器’，用相机侵入贫困与少数群体空间。它产生的是‘美德’与‘愉快痛苦’的‘有毒再具身’ \#digidemsfu \#digitaldemocracies” (\@kglynes (Krista Lynes), Twitter, May 18, 2019, 7:06AM, https://twitter.com/kglynes/status/1129750201353342976)。另见 Safiya Noble 的发言，此处总结良好：\@tanbob (Dr. Tannis Morgan), Twitter, May 21, 2019, 10:18AM, https://twitter.com/tanbob/status/1130885554462003200.] 他们都指出，我们必须超越个人伦理观念或让数字教人们“伦理”，走向更政治化的运动，去组织、抗议、争取拆解数字技术与科技行业的可怕暴力。事实上，这似乎正是萨菲娅·诺布尔的“科技中的真相”项目在做的事。#footnote[The Truth in Tech Initiative, https://truthintechinitiative.org.]

然而，技术作为针对性系统暴力工具的问题有更长的历史。驱动第三帝国自动化大屠杀能力的，是 IBM 的霍勒里斯打孔卡机。IBM 的霍勒里斯打孔卡平台是一种西蒙娜·布朗定义为“种族化监控”的技术：“当监控的实施沿种族线物化边界、边界与身体，结果往往是对被这种监控负面种族化的人的歧视性对待。”#footnote[Browne, *Dark Matters*, 16.] 霍勒里斯打孔卡系统被发明，并首先用作大规模数据处理平台来制表 1890 年美国人口普查。赫尔曼·霍勒里斯的制表机器公司最终成为国际商业机器公司，当霍勒里斯 1911 年把公司卖给查尔斯·弗林特，托马斯·J. 沃森成为其 CEO。托马斯·J. 沃森正是同时深度参与第三帝国大屠杀自动化与第一个所谓“数字人文项目”的人物。#footnote[Edwin Black, *IBM and the Holocaust: The Strategic Alliance between Nazi Germany and America’s Most Powerful Corporation* (New York: Three Rivers Press, 2001), 26, 30–40.]

在众多数字人文文集——《数字人文手册》《定义数字人文》《数字人文辩论》——中，#footnote[见 Susan Schreibman, Ray Siemens, and John Unsworth, eds., *A Companion to the Digital Humanities*, Blackwell Companions to Literature and Culture (Malden: Blackwell Publishing, 2004); Melissa Terras, Julianne Nyhan, and Edward Vanhoutte, eds., *Defining Digital Humanities: A Reader* (New York: Routledge, 2013); Matthew K. Gold and Lauren F. Klein, *Debates in the Digital Humanities* (Minneapolis: University of Minnesota Press, 2016).] “人文计算的历史”被描述为“可追溯至 1940 年代以及罗伯托·布萨神父的工作，这位意大利耶稣会神父发起了一个对圣托马斯·阿奎那著作进行文本检索的工具”。#footnote[Adeline Koh, “Niceness, Building, and Opening the Genealogy of the Digital Humanities: Beyond the Social Contract of Humanities Computing,” *differences: A Journal of Feminist Cultural Studies* 25, no. 1: 95.] 虽然这一谱系史一直是数字人文历史书写的中心之一，我想重新考虑当时在欧洲发生的地缘政治历史。布萨神父数字《托马斯索引》愿景从 1949 年起得到 IBM 的开发、资助、培训与技术支持。但它也始于二战期间在意大利写的博士论文项目；“直到 1945 年底”，布萨在“轰炸、德国人、游击队员、劣质食物及各种灾难包围”中研究托马斯·阿奎那哲学文本。#footnote[R. Busa, “The Annals of Humanities Computing: The Index Thomisticus,” *Computers and the Humanities* 14 (1980): 83.] IBM 赞助这一早期人文计算项目数十年。正如布萨自己描述项目，它始于 IBM 开发的打孔卡系统：“他们给我一台 IBM 858 Cardatype，它是一种单元记录与数据处理机器之间的过渡环节。”#footnote[同上，84 页。] 事实上，深入这一早期数字人文历史书写的最新著作称之为《神父与打孔卡》。#footnote[Steven E. Jones, *Roberto Busa, S.J., and the Emergence of Humanities Computing: The Priest and the Punched Cards* (New York: Routledge, 2016).]

要理解布萨神父的《托马斯索引》如何与第三帝国对大屠杀的数据管理相连，你必须理解霍勒里斯机器与 IBM 858 Cardatype 基本上是从 1933 年发展到 1950 年代的同一计算平台。#footnote[见 Black, *IBM and the Holocaust*; Jones, *The Priest and the Punched Cards*; James Essinger, *Jacquard’s Web: How a Hand-Loom Led to the Birth of the Information Age* (Oxford: Oxford University Press, 2007), 149–204.] 此外，正如阿伦·雅各布的章节《在国际 Busa 机器叙事上打孔》所解释，布萨 1940—43 年是墨索里尼法西斯意大利军队的随军司铎，似乎在 858 Cardatype（1955）可用之前就在更早的 IBM 机器上做项目。#footnote[Arun Jacob, “Punching Holes in the International Busa Machine Narrative”（本书）。] 在分析布萨自己关于如何为《托马斯索引》创建数据库的写作时，雅各布指出布萨 1980 年文章讨论他如何决定使用这一平台的这段话：

#bq[
尽管有人说我是计算机在人文学科中的先驱，这样的头衔需要大量细致说明[……]在纽约市 IBM 图书馆的书架上，我发现了一本书（标题我已忘记），它印刷于 1920 至 1940 年间：其中有人提到，可以用打孔卡制作姓名列表。#footnote[R. Busa, “The Annals of Humanities Computing: The Index Thomisticus,” *Computers and the Humanities* 14, no. 2 (1980): 83.]
]

雅各布有说服力地论证，这本书很可能是奥地利工程师古斯塔夫·陶舍克的著作，他 1928 年获得“打孔卡乘法器”专利。他 1931—35 年为 IBM 工作，期间 IBM 也获得他多项专利。陶舍克此前为莱茵金属（原 Rheinische Metallwaaren- und Maschinenfabrik AG）的专利会被德国 IBM 子公司 Dehomag 买下。因此，布萨讨论的书，很可能是陶舍克解释打孔卡会计机如何能处理大量姓名数据的著作。#footnote[Jacob, “Punching Holes in the International Busa Machine Narrative.”] 于是，布萨创建《托马斯索引》所依据的数据库模型，基于后来成为驱动犹太人大屠杀的 IBM 机器的媒介硬件与过程。

虽然本章目前是突出媒介考古方法的考察，我也要承认，大屠杀历史学家的工作已清楚表明大屠杀历史书写在伦理、媒介以及比较方法潜力与陷阱讨论中的利害。#footnote[Wulf Kantsteiner and Todd Presner, “The Field of Holocaust Studies and the Emergence of Global Holocaust Culture,” in *Notes from Probing the Ethics of Holocaust Culture*, eds. Claudio Fogu, Wulf Kansteiner, and Todd Presner (Cambridge: Harvard University Press, 2016).] 正如坎施泰纳与普雷斯纳所解释：

#bq[
今天，纳粹主义与大屠杀的学术认知与变动的政治景观、历史语境与文化价值深深相连，这已是既定事实。要理解这是如何形成的，我们可以把目光投回过去。二战后几乎立即，全球权力经纪人就部署两个跨国政治主导叙事，在纳粹过去与冷战当下之间建立有意义的联系：东方的马克思列宁主义与西方的反极权主义。两个叙事世界都有独裁者、纳粹暴徒、英雄抵抗战士、道德无瑕的士兵、邪恶资本家与受苦平民。然而，两个主导叙事都不承认犹太受害者身份。#footnote[同上，5 页。]
]

坎施泰纳与普雷斯纳也指出媒介在历史书写项目中的深度纠缠与嵌入。他们强调，把犹太人大屠杀受害者居中首先成为优先事项，不是在学术圈，而是在电视媒介再现中，始于 1978 年 NBC 迷你剧《大屠杀》。#footnote[同上，7–8 页。] 学术辩论围绕两个未把犹太受害者居中的范式：“意向主义与结构主义／功能主义”。#footnote[同上，8 页。] 然而，正是索尔·弗里德兰德 1998 与 2007 年的工作，把大屠杀受害者作为大屠杀历史书写的基础居中。#footnote[同上，10–12 页。] 这场大屠杀历史书写中的持续讨论，也与海登·怀特的工作平衡；他倡导历史学家作为“伦理叙事者”。#footnote[同上，12 页。] 这一历史书写讨论在黑人女性主义历史学家与跨大西洋奴隶贸易文化学者的优先事项与讨论中有类似轨迹。在赛迪娅·哈特曼的基础著作（《臣服的场景：十九世纪美国的恐怖、奴隶制与自我造就》和《两幕中的维纳斯》）中，#footnote[Saidiya Hartman, *Scenes of Subjection: Terror, Slavery, and Self-Making in Nineteenth-Century America* (Oxford: Oxford University Press, 1997); Saidiya Hartman, “Venus in Two Acts,” *Small Axe* 12, no. 2 (2008): 1–14.] 与历史书写伦理以及个体男人、女人、孩子在历史叙事中位置相关的类似问题，也作为深层方法论问题被讨论。

坎施泰纳与普雷斯纳组织了一次会议并编辑了随后一卷，在大屠杀历史书写中引发复杂性与智识摩擦，谈到另一场深刻影响该领域的媒介转变。因此，他们写道：

#bq[
取决于视角，历史危机要么从未发生，要么远未结束，也许只能由来自文学与艺术等领域的再现技术来处理。但两个阵营在 1990 年都无法预料的是，流行记忆文化、全球化与大屠杀数字化带来的比较与尺度的新认识论与伦理挑战。#footnote[Wulf Kantsteiner and Todd Presner, “The Field of Holocaust Studies and the Emergence of Global Holocaust Culture,” in *Notes from Probing the Ethics of Holocaust Culture*, eds. Claudio Fogu, Wulf Kansteiner, and Todd Presner (Cambridge: Harvard University Press, 2016), 21–22.]
]

与数字化相关的尺度问题，回望一条坎施泰纳与普雷斯纳指为犹太史基石的史学线索：“另一个风险是以复制或抽象受害者生活的方式量化大屠杀，并参与齐格蒙特·鲍曼在其开创性著作《现代性与大屠杀》中认定为种族灭绝可能性条件的同一种理性化现代性逻辑，即量化、模块化、距离化与技术化的冲动。”#footnote[同上，32 页。见 Zygmunt Bauman, *Modernity and the Holocaust* (Ithaca: Cornell University Press, 1989).] 后一讨论为我们将开始看到的数字数据库谱系媒介考古学奠定基础。本文后半更贴近媒介考古学与监控研究方法，思考意图、结构、媒介亲密性与共谋如何创造对边缘社区的暴力系统。这样，它跟随诺布尔《压迫的算法》的工作，聚焦于结构了种族化、宗教暴力的数据库、数字与计算系统。

考察大屠杀的媒介考古学时，跳出来的是其不可思议的亲密性。1933 年，第三帝国开始首次重大人口普查（主要识别德国一系列不受欢迎的身体，尤其识别犹太人身体），与德国 IBM（Dehomag，Deutsche Hollerith-Maschinen Gesellschaft mbH）签约为数据系统完成此任务。这次及后来人口普查范围不仅包括姓名、年龄、性别，还包括宗教、种族与残障信息；最终包括医疗信息、从教会登记与洗礼簿提取的谱系信息、来自银行的财务信息（因为银行都用 Dehomag），以及学校考试成绩。这使第三帝国在 1933 年首次人口普查后，能够开始为人口健康与福祉强制绝育，并开始生物工程改造优越雅利安种族的进程。#footnote[Black, *IBM and the Holocaust*, 52–74, 89–96, 113–18.] DEHOMAG 霍勒里斯打孔卡机平台使第三帝国能够创造哈格蒂与埃里克森“监控装配”的早期版本，其中“监控装配把被观察的人体‘通过从其领土环境中抽象出来而分解’，然后在别处重新装配……”；在此案例中，重新装配进打孔卡计算数据库。#footnote[Browne, *Dark Matters*, 16.] 于是，通过打孔卡理解的工业纺织代码，从提花织机，到维多利亚想象的计算数据库，到创建美国人口普查数据库中的第一批“监控装配”，最终回到欧洲用于第三帝国的毁灭性用途。

IBM 的全球政策是从不出售机器，而总是出租机器、零件，为机器制造特定材料（即打孔卡本身），并为每个客户特定项目与目标定制一切。#footnote[Black, *IBM and the Holocaust*, 52–168.] 因此，为第三帝国服务的 IBM 霍勒里斯平台按他们最大客户的规格定制设计并持续升级、开发与扩展。IBM 从其霍勒里斯机器平台创建各自特定系统，设计包括德国空军战争机器零件的系统清单；整个德国铁路系统及其时刻表与货物；以及德国犹太人的登记、识别、分类与种族灭绝，最终扩大到所有其他被入侵领土。#footnote[同上，87–101、174–86 页。] IBM 不仅供应机器与打孔卡，他们亲密参与从零创建与设计整个数据库。#footnote[同上，49–50、115 页。] 他们参与每个项目，决定打孔卡本身要编程哪些字段，包括在其六十列乘十水平字段格式中使用什么。这允许六百个“打孔可能性”，从而无穷信息组合：生物、残障、位置、谱系、种族、身体特征、收入、职业、家庭成员等。#footnote[同上，56–59 页。]

正如早期计算机科学与计算史中的标准，大部分工作、微调与处理数据的人是女性。因此，例如 1933 年第一次纳粹人口普查，Dehomag 使用与德国劳工阵线相连的柏林职业介绍所——该团体以其激进纳粹倾向闻名。他们在首批职位的招聘广告中使用纳粹爱国主义。#footnote[同上，56 页。] 他们雇了九百多名女性，对她们进行两周数据处理沉浸课程培训。这些女性把书面人口普查问卷数据打孔，然后“排序”“制表”“核实”、交叉参照并完成其他数据处理任务。#footnote[同上。] 因此，当她们把书面人口普查问卷翻译为打孔卡代码时，她们就在书写计算代码。计算机科学史已有许多工作开始承认并提升对这个领域如此不可或缺的女性——包括阿达·洛芙莱斯、二战布切利园女性，甚至更近的书与电影《隐藏人物》讨论 NASA 的非裔美国女性计算员。然而，较少讨论的是我所说的这段历史的另类女性主义或纳粹女性主义。#footnote[Flavia Dzodan, “The New Alt-Feminism: When White Supremacy Met Women’s Empowerment,” *Medium*, January 5, 2017, https://medium.com/this-political-woman/the-new-alt-feminism-when-white-supremacy-met-womens-empowerment-b978b088db33. 另见 Jessie Daniels, “Rebekah Mercer Is Leading an Army of Alt-Right Women,” *Dame*, September 26, 2017, https://www.damemagazine.com/2017/09/26/rebekah-mercer-leading-army-alt-right-women/.] 同样，打孔卡不是一种坚固、易得或稳定的材料。由于每台霍勒里斯机器的“精致”，打孔卡有精确材料、尺寸与其他规格：

#bq[
因为机器中的电流感应矩形孔，甚至微观瑕疵都会使卡片无法使用，并可能搞乱整个运作。\
\
所以 IBM 生产规格严格。针叶化学纸浆被研磨、处理与固化，制造纸料含灰不超过 5%，不含磨木、石灰纤维、加工化学品、胶碳或其他可能导电并“因此导致机器感应错误”的杂质。残渣即使微量，也会在齿轮及其他机构上累积，最终导致卡纸与系统关闭。电气测试隔离缺陷纸张是强制的。纸张切割后必须平躺不卷曲不起皱，双面具有坚硬光滑表面，产生“良好脆响或咔嗒声”。\
\
公差需要实验室般工厂条件。纸厚：0.0067 英寸，正负仅 0.0005 英寸。宽：3.25 英寸，变化正 0.007 或负 0.003 英寸。生产两种基本长度：5.265 英寸与 7.375 英寸，两者正负仅 0.005 英寸。边缘切成真正直角，角为完美 60 度，上边四分之一英寸、侧边八分之三英寸，全无刀痕，纸纹沿卡片长度方向。相对湿度 50%、温度 70—75 华氏度始终要求，包括运输与存储。#footnote[Black, *IBM and the Holocaust*, 97.]
]

IBM 垄断卡片，在 30 与 40 年代不同时期，其收入三分之一来自用于数据处理的卡片销售。#footnote[同上，98 页。] 卡片是一种媒介考古形式，它们告诉我们的关于这一计算处理平台的是：它需要大量身体与手才能高效运作。这些始终是定制的计算系统，需要持续手工维护，以及附近卫星式制造单位生产零件与卡片本身。设计、建造、运行与维护这些机器的人，亲密参与这些机器被建造来做什么。这不是抽象或远距离数据处理。Dehomag 清楚知道他们已创造第三帝国人口的总体种族化监控系统。他们甚至用它来宣传服务，引用使这一切可能的媒介材料本身——打孔卡。#footnote[同上，98–104 页。]

霍勒里斯系统是一种亲密的、手工的、劳动密集型数据处理方法。这意味着整个帝国集中营也有各种强度、类型与年代的霍勒里斯系统。#footnote[同上，351–52 页。] 我想以奥斯维辛的例子结束这一节，因为它如此明确地清楚表明数据本身多大程度关乎显性与隐性具身。

从 1933 年开始，以及随后每次人口普查和兼并更多欧洲领土，霍勒里斯系统给每个犹太人一个号码，然后允许他们在系统内被追踪。最近，奥斯维辛发掘的文件明确表明，霍勒里斯号码在 1943 年夏被纹在奥斯维辛犹太人身上，尽管纹身号码后来会分支成不同系统。#footnote[同上，351–74 页。Edwin Black, “Infamous Auschwitz Tattoo Began as an IBM Number,” *History News Network*, July 28, 2008, http://historynewsnetwork.org/article/52879; Steven E. Jones, *Roberto Busa, S.J., and the Emergence of Humanities Computing: The Priest and the Punch Cards* (New York: Routledge, 2016), 10.] 这是“生物识别”的可怕例子，也是布朗、哈格蒂与埃里克森所解释的“监控装配的标记，把血肉还原为纯信息”的例子。#footnote[Browne, *Dark Matters*, 26.]

于是，霍勒里斯卡片信息被纹在血肉上。正如档案员最近发现，这意味着集中营有一个 IBM 客户点。客户点是莫诺维茨集中营中巨大的 I.G. 法本工厂复合体。它运行奥斯维辛所有三个主要区域：奥斯维辛一号，处理“转运、劳动与拘禁”的营地；奥斯维辛二号，又称比克瑙，毒气室与焚尸炉进行灭绝的地方；奥斯维辛三号，称莫诺维茨，是奴隶劳动营。这个特定 IBM 中心在奥斯维辛的规模会包括十几台打孔机、一台分类机与一台制表机。运行数据处理所需身体大约为三十至四十名女性及其德国主管。#footnote[Black, “Infamous Nazi Tattoo Began as an IBM Number.”]

如果 IBM 参与帮助为托马斯·阿奎那数据创建索引项目是数字人文的一条谱系，那么 1940 年代同时发生的另一条交织谱系，是 IBM 与第三帝国谈判使用霍勒里斯打孔卡机自动化识别人口普查数据、登记表与政府记录中的犹太人，使德国能够管理并自动化大屠杀，本质上创造种族灭绝的种族化监控装配。

正如中世纪图写（graphesis，知识可视化）与十二世纪经院大学教育发明并精炼索引、词语索引与目录形式，这种不可思议的中世纪／现代数字历史有一种相当令人不安的恰切性。这段犹太—基督教纠缠史强调数据伦理以及驱动人文计算诞生的计算数据的毁灭、破坏与恐怖。托德·普雷斯纳在其文章《算法的伦理：近距离与远距离聆听大屠杀基金会视觉历史档案》中写到数字人文与犹太研究中交织的伦理问题。#footnote[Todd Pressner, “The Ethics of the Algorithm: Close and Distant Listening to the Shoah Foundation Visual History Archive,” in *Probing the Ethics of Holocaust Culture*, eds. Claudio Fogu, Wulf Kansteiner, and Todd Presner (Cambridge: Harvard University Press, 2016), 175–202.] 普雷斯纳引用 IBM 与霍勒里斯打孔卡机，前景讨论大屠杀数字项目以及他所讨论的算法限度与可能性。本质上，IBM 与第三帝国的合作及其对计算人口普查处理的精炼，“发明了种族人口普查——不仅列宗教归属，还列可追溯数代的血液谱系[……]。不仅统计犹太人——而且识别他们”。#footnote[Black, *IBM and the Holocaust*, 10.] 在此案例中，人文计算的开始，导向布萨《托马斯索引》的计算算法的开始，作为数据库系统如此高效与完整——它灭绝了数百万欧洲犹太人。因此，数字人文第一个大数据项目是一个种族与宗教种族灭绝项目。

#sec([布萨、炸弹、DARPA])

1949 年，托马斯·J. 沃森在纽约会见罗伯托·布萨，布萨说服他为整个托马斯·阿奎那拉丁语语料库——这位十三世纪意大利神学家——建造词语索引提供技术与财政支持，#footnote[Jones, *The Priest and the Punch Cards*, 2.] 这构成“圣托马斯·阿奎那的大规模词元化词语索引[……]”。#footnote[同上，1–2 页。] 这一关系持续数十年。布萨决定用计算方法做索引时有几个选项，其中一个是打孔卡系统，但他有包括万尼瓦尔·布什快速选择器在内的其他选项。最终，他选择 Cardatype 与打孔卡系统。IBM 帮他在意大利加拉拉泰的旧布厂定制、建立并装备项目。（这也是循环，回到媒介数据库的纺织／文本根源。）他们帮他创建、运行并资助一个 1956 年建立的文学数据处理中心（CAAL）。他有一批年轻天主教女性成为数据处理操作员，做手工、细致处理、校准与数据工作。这段早期计算机编码史最近被梅丽莎·特拉斯、朱莉安·尼汉等人在文章中强调。#footnote[同上，18–20、39–42 页。Melissa Terras and Julianne Nyhan, “Father Busa’s Female Punch Card Operatives,” in *Debates in the Digital Humanities*, ed. Matthew K. Gold (Minneapolis: University of Minnesota Press, 2016), available online at http://dhdebates.gc.cuny.edu/debates/text/57.]

数字人文的起源神话总回到这个神父让 IBM CEO 资助并技术支持一个数字中世纪主义项目的故事。#footnote[Jones, *The Priest and the Punch Cards*, 27–51.] 然而，不那么常被讨论的是，布萨大约 1956 年到 60 年代初也为国防部工作。布萨不仅从意大利政府获得资金，也从欧洲原子能共同体（Euratom）获得资金；当时他与乔治城语言学教授利昂·多斯特为五角大楼的国防高级研究计划局（DARPA）谈成一个英俄项目。这个英俄项目寻求机器翻译方法。但布萨不是在机器翻译拉丁语，他在尝试把西里尔语与俄语科学摘要机器翻译成英语。通常这些是物理学摘要，因而与核军备竞赛相关。军工复合体、冷战框架及其对数据与数字人文发展的意义，需要成为该领域起源故事的组成部分。#footnote[同上，11–12、111–12 页。] 正如数字人文账号 \@DHDarksider 曾推文：“罗伯托·布萨不只是第一个数字人文爱好者。他是一长串为‘那家伙’工作的爱好者中的第一个。”#footnote[Jones, *The Priest and the Punchcard*, 10; \@DHDarkSider (DH Dark Sider), Twitter, July 18, 2014, 6:14am.] 在此案例中，布萨不仅为二十世纪上半叶最有势力的商业人物之一工作——一个有据可查大规模战争牟利并亲密参与使大屠杀如此总体、如此高效的数据处理机器的人物——他也为五角大楼工作，美国世纪中叶的另一位“那家伙”。

DARPA 1958 年由国会创立，作为国防部分支。其使命是“在军事科学中创造革命，并保持对世界其他地区的技术主导”。#footnote[Annie Jacobsen, *The Pentagon’s Brain: An Uncensored History of DARPA, America’s Top-Secret Military Research Agency* (New York: Back Bay Books, 2015), 5.] 它不是内部研发机构，而是“雇用国防承包商、学者与其他政府单位做工作”。#footnote[同上。] 它驱动核战争的研究与持续创造，这是 50 与 60 年代其发展兴趣的焦点。它被视为“五角大楼的大脑”或“军工复合体的心脏”。#footnote[同上，7 页。] 它是政府最神秘、最独立的单位之一。DARPA 传播的正面公关指出它创造了互联网、GPS 与“隐形技术”。#footnote[同上，6 页。] 除其他事项外，它在越战期间开始创造无人机，并在 2001 年阿富汗战争中最终有效武装它们。#footnote[同上，248–50 页。]

女性在 CAAL 为布萨定制拉丁语、希伯来语与西里尔语编码。就希伯来语而言，这是《死海古卷》工作。然而，这意味着布萨与其他天主教神父合作，把犹太学者排除在接触《死海古卷》之外。#footnote[见 Hershel Shanks, “The Dead Sea Scroll Monopoly,” *Washington Post*, October 8, 1991, https://www.washingtonpost.com/archive/opinions/1991/10/08/the-dead-sea-scroll-monopoly/8e1e4100-4c5f-4bcc-8c96-07c7d9a5993d/; John Noble Wilford, “Monopoly Over Dead Sea Scrolls Is Ended,” *New York Times*, September 22, 1991, https://www.nytimes.com/1991/09/22/us/monopoly-over-dead-sea-scrolls-is-ended.html; Batya Ungar-Sargon, “Dead Sea Scrolls Go To Court,” *Tablet*, January 14, 2013, https://www.tabletmag.com/jewish-arts-and-culture/books/121361/dead-sea-scrolls-go-to-court. 感谢 Lynn Kaye（布兰代斯大学）向我指出关于二战后死海古卷工作的这一学术叙事。] 因此，她们也是数字人文隐藏历史的一部分，这段隐藏历史包括一支天主教女性编码者、数据处理者与工作者大军，做人文数据库项目手工、细致、定制工作，也从事冷战核军备竞赛。正如我们在第三帝国所见，这是亲密任务，意味着为每个项目从零建造数据库系统与机器界面，并不断为每个人文项目特定框架重新编程打孔卡字段。

我想以考虑特朗普政府自 2017 年起如何纪念全国大屠杀纪念日来结束本文这部分；这尤其新鲜，因为我们目睹了松鼠山匹兹堡犹太教堂的屠杀。#footnote[Paul Krause, “The Squirrel Hill Massacre. The Squirrel Hill Idyll. It’s Complicated,” *Pittsburgh Post-Gazette*, November 11, 2018, https://www.post-gazette.com/opinion/Op-Ed/2018/11/11/div-class-libPageBodyLinebreak-The-Squirrel-Hill-massacre-br-The-Squirrel-Hill-idyll-br-It-s-complicated-br-div/stories/201811110009.] 白宫照 Breitbart 与白人民族主义者的剧本，通过抹除犹太人来纪念。让我们不要通过未能直面数字人文一条谱系分支的起源所揭示的东西，来重演类似抹除。数字人文一直有造成无尽伤害的能力；“大数据”从最早开端起，一直意味着最边缘者被针对、驱逐、绝育与杀害。数字与具身数据库，当被创造与使用时，一直是政治的。如果我们要思考如何塑造数字人文，就必须以社会正义与数据伦理为中心。

“never again”请愿是近来数字数据集中化与社会正义行动主义高涨的例子。我们最近看到人们帮助把白宫页面归档到互联网档案馆，把与气候变化相关的所有数据提取并移出美国，甚至政府机构拒绝把数据交给特朗普政府作为道德抗议。我们听到呼吁抹除 DACA 学生数据——他们在奥巴马政府期间自愿提交信息登记。我们看到图书管理员、科学家与其他信息工作者拯救濒危数据免被当前政府抹除，或绘制全美政府拘留营所有地点。那么，我想问，我们是否到达了数字人文另一个关键转折？

再次，我们如何回答塔拉·麦克弗森的问题：“所以如果我们总是已经与机器共谋，我们该做什么？”

#sec([共谋机制的设计与《列车》])

这个问题的一个答案，是考虑是否有方式用机器强调第三帝国用它进行种族化种族灭绝的伦理教训。我看向布伦达·罗梅罗在《机制即信息》中的工作。#footnote[Brenda Romero, “Work,” *Brenda Romero*, http://www.blromero.com/work-1/.] 在这个系列中，模拟游戏也是“观念艺术”形式。#footnote[Brian Upton, *The Aesthetic of Play* (Cambridge: MIT Press, 2015), 269.] 罗梅罗，一位重要的女性主义游戏先驱，试图处理共谋经验，利用游戏机制让玩家面对各种世界灾难悲剧中的伦理、社会且常毁灭性的共谋，所有灾难都与各种种族与宗教歧视相关。尤其我想把注意力转向《列车》。罗梅罗的所有游戏——她完成了《新世界》（关于中间航程）、《爱尔兰游戏》（关于克伦威尔征服爱尔兰及其屠杀爱尔兰人）、《我们每人落下一人》（关于眼泪之路）与《列车》，她目前正在原型化《墨西哥厨房工人》（关于无证厨房工人）——都不面向公众购买市场，每款游戏只有一份，她保存在家中。她亲自构造这些模拟游戏，常意味着她逐一绘制部件、制作某些道具，并把个人物品带入游戏世界。她——像打孔卡操作员——与游戏机制的物质与结构部分有亲密关系。

《列车》通常在大学与艺术博物馆组织活动中作为混合游戏／艺术装置玩。她在视频演讲中谈过《列车》；《列车》有广泛媒体报道，还有几个视频记录群体在某些活动中玩《列车》。否则，除非你看过它被玩，或通过视频、文章及与见证者私人交谈的记述滤镜研究它，否则无法真正考察游戏。#footnote[感谢 Brian Upton 告诉我他观看“Train”时所见，尤其关于打字机中损坏的规则。另见 Stephen Totilo, “How People Played a Holocaust Game,” *Kotaku*, December 14, 2010, http://kotaku.com/5713483/how-people-played-a-holocaust-game; Jamin Brophy-Warren, “The Board Game No One Wants to Play More Than Once,” *Speakeasy*, *The Wall Street Journal*, June 24, 2009, https://blogs.wsj.com/speakeasy/2009/06/24/can-you-make-a-board-game-about-the-holocaust-meet-train/; Brenda Brathwaite, “How I Dumped Electricity and Learned to Love Design,” paper presentation, The Game Developers Conference Austin/Online 2009, http://www.gdcvault.com/play/1012259/Train-.] 《列车》设置在白色框架窗顶上的三条铁轨上，一端有黑色纳粹打字机，还有几列火车与许多黄色木制人偶。游戏规则放在打字机里。

正如布赖恩·厄普顿解释，《列车》的“目标是把小黄兵棋子装入棚车，并尽可能多沿铁轨送到最终目的地。起初，玩家没有得到这些动作任何语境——游戏只呈现为后勤挑战。直到第一节棚车到达、‘奥斯维辛’卡揭示，他们先前动作的隐喻意义才变得明显”。#footnote[Upton, *The Aesthetic of Play*, 269.] 厄普顿进一步解释，使这款游戏成为“艺术作品的是规则如何构成。罗梅罗创造了一套故意损坏的规则。它们包含奇怪矛盾与歧义。玩家玩游戏时被迫提出自己协商的解释”。#footnote[同上。] 几次不同游玩导致玩家不同行动。有些人在看到设置后立即拒绝玩，游戏于是结束。另一些人只在第一张卡读到后才意识到，然后用余下游戏寻找破坏游戏的方式：玩家让火车脱轨、释放黄色人偶，或藏起人偶，使火车到达目的地时没有任何身体。罗梅罗描述，她有一组含一位特别好胜的玩家，他实际上被游戏玩法席卷，以把所有犹太身体送到各集中营完成游戏。这组在这位好胜玩家“赢得”游戏后崩溃。他们开始对这位玩家一系列愤怒指责，回响远超游戏结束。因此，这款游戏及其效果是“可携带的”，超越游戏本身空间。#footnote[Brenda Brathwaite, “How I Dumped Electricity.”]

视觉上，几位玩家立即把《列车》物件识别为大屠杀的一部分。窗玻璃最终被一位玩家完全砸碎；窗象征水晶之夜。纳粹打字机把《列车》联系到霍勒里斯打孔卡机及其致命效率。她还使用难处理尺寸的黄色棋子，使把这些身体装上火车车厢需要玩家不适与艰难。罗梅罗在游戏设计／观念艺术中结构的是共谋故事。她用那种共谋的困难、恐怖、剧烈不适与可读叙事，迫使玩家面对自己在暴力系统与政权中的位置。这款游戏迷人的副作用是，它随后迫使玩家伸展伦理同理心。

所以回答塔拉·麦克弗森的问题：“所以如果我们总是已经与机器共谋，我们该做什么？”

我会回答：我们居中那种艰难感受与共谋叙事，并把劳动转向抵抗。在罗梅罗《列车》的例子中，我们可以看到游戏系统设计如何帮助改变玩家／用户／读者在我们世界毁灭性政治中伦理介入的利害。我们设计计算数据库、数据、算法与系统时，以正义为中心，理解我们的共谋，提醒我们领域的可怕历史。

#sec([数据库设计与边缘读者居中])

因为它是交互叙事游戏系统，数字与电子游戏设计的一个标准原则是你总为玩家建造。同样，在交互数字人文数据库与档案项目中，我们总为所谓的公众受众设计。但我们在设计建造中把哪些玩家／用户／读者身体居中？数据库不是中立的，因为受众本身也不中立。

我们的学术数据库设计优待一个想象的普遍共同体：白人、男性、善意而仁慈的受众成员。我们的数据、算法与计算机语言也如此，它们一直被吹捧为“普遍”“适合所有人”，但实际上为“那家伙”设计。我要论证，“普遍”受众是联系白人男性启蒙主体的。然而，正如生命政治工作、尤其西尔维娅·温特与亚历山大·韦赫利耶所讨论，哪些身体重要？在亚历山大·韦赫利耶的《人身保护令：种族化装配、生命政治与黑人女性主义的人类理论》中，他阐述一种通过黑人女性主义过滤的生命政治，去中心化白人性并在讨论中把种族居中。韦赫利耶描述黑人研究与黑人女性主义对生命政治的介入。基于西尔维娅·温特的工作，他解释种族不是“生物”或“文化”的，而是“把人类规训为完整人类、半人类与非人类的社会政治关系集合”。#footnote[见 Alexander G. Weheliye, *Habeas Viscus: Racializing Assemblages, Biopolitics, and Black Feminist Theories of the Human* (Durham: Duke University Press, 2014); Katherine McKittrick, *Sylvia Wynter: On Being Human as Praxis* (Durham: Duke University Press, 2015).] 本质上，种族是政治系统，安排哪些身体重要，并包含那些身体的社会文化与生命政治讨论。韦赫利耶尤其批判围绕生命政治与赤裸生命的论述，阐明它们在思考“人类”范畴方面多大程度忽视了批判种族研究，并想象一种与种族分离的普遍生物实体。韦赫利耶与温特的工作给我们压力：建造数据库时把边缘社区与边缘身体居中。我们必须问哪些身体重要，以及如果我们把最交叉最脆弱的身体居中于数字学术工作，会发生什么？谁有资格成为人？

把最边缘身体作为数字人文数据库、项目与档案的想象受众共同体居中，还有另一紧迫性。在文学研究中，两种文本阅读理论——读者反应理论与接受理论——有漫长而深厚的历史。#footnote[见 Lois Tyson, “Reader-Response Criticism,” in *Critical Theory Today: A User-Friendly Guide*, 3rd edn. (New York: Routledge, 2015), 161–95; Stanley Fish, *Is there a Text in This Class? The Authority of Interpretive Communities* (Cambridge: Harvard University Press, 1982); Louise Rosenblatt, *The Reader, the Text, the Poem: The Transactional Theory of the Literary Work* (Carbondale: Southern Illinois University Press, 1978).] 我可以指出中世纪读者常写在手稿侧边的潦草边注，以及塞缪尔·珀切斯《致读者》开篇一节，来说明这一历史的长度。这两种文学理论都聚焦读者个体如何解释文学作品。我把种族化生命政治与读者反应及历史接受理论放在一起的焦点，是考察批判种族研究与批判白人性研究如何改变我们的数字设计决策。尽管我们已理论化并考虑“抵抗的”甚至“怀疑的”读者世界，我们处在关键关口，必须处理敌意的、骚扰性的读者——对“另类事实”解释与法西斯意识形态宣传感兴趣——的位置并决定我们与他们的介入（或脱离）。我们不能再以中立的“普遍”受众／读者共同体来建造，因为这个另类右翼受众把我们文学与文化经典某些区域的中立解读为一个白人至上主义和／或法西斯议程的场所。#footnote[Dylan Matthews, “The Alt-Right Is More Than Warmed-Over White Supremacy. It’s That, But Way Way Weirder,” *Vox*, August 25, 2016, http://www.vox.com/2016/4/18/11434098/alt-right-explained.]

作为中世纪学者，我可以说这种居中必须由英语文学世界所有领域来做，因为白人至上主义者、白人民族主义者与法西斯主义者——目前坐在白宫要职——的文本与视觉修辞也是中世纪以及更近简·奥斯汀的鉴赏家。我们迫切需要重新思考数字学术结构、数据库、数据与项目，联系一个敌意的、骚扰性的、有毒的受众——他们把我中立解读为同意其白人至上主义意识形态。例如，最多人通过数字电子游戏文化接触中世纪。然而，数字电子游戏文化把中世纪过去的观念居中为总是白人，从而成为白人民族主义叙事一部分。你看到一张历史十字军图像，不可能不被识别为法西斯符号。或者，正如反法西斯主义者解释他们在得克萨斯大学奥斯汀分校的涂鸦行动，他们把“凯尔特十字涂鸦”——雅利安民族符号——识别为白人至上主义文化符号，而他们自己在特定兄弟会的涂鸦正与之战斗。#footnote[“University of Texas, Austin: Frat Vandals Issue Statement,” *It’s Going Down*, April 21, 2017, https://itsgoingdown.org/university-texas-statement-from-frat-vandals/.] 这些经典文学文化物件不再中立，也不被视为良性。相反，我们有一个敌意受众准备好重新利用它们，把这些文学文化人物、文本与物件的权力动态转化为白人至上主义修辞工具。

同样，迫切需要支持、设计、建造并保存聚焦边缘群体文化生产的数字人文数据库与档案项目。同一个敌意、骚扰性的白人至上主义／白人民族主义／男性圈阅读共同体一直在收编这些历史人物、作者、文本与物件。例如，南方贫困法律中心与萨菲娅·诺布尔关于迪伦·鲁夫数字白人至上的工作，是收编如何发生的例子。#footnote[见 Safiya U. Noble, “Google and the Misinformed Public,” *The Chronicle of Higher Education*, January 15, 2017, http://www.chronicle.com/article/Googlethe-Misinformed/238868; “Google and the Miseducation of Dylann Roof,” Southern Poverty Law Center, January 18, 2017, https://www.splcenter.org/20170118/google-and-miseducation-dylann-roof.] 鲁夫谷歌“马丁·路德·金”，发现一系列献给 MLK 的白人至上主义网站。他进一步互联网研究让他进入信息级联：打开一个这样的白人至上主义 MLK 链接，算法会建议其他类似网站。#footnote[同上。] 同样，一位同事最近告诉我，几年前她谷歌“阿兹特兰”时，白人至上主义／白人民族主义与反移民网站会在谷歌搜索结果顶部。这就是为什么我们需要投资像“Chicana por mi Raza”这样的项目所做的工作。#footnote[Chicana por mi Raza, http://chicanapormiraza.org.]

我认为我们可以从“为什么数字人文如此白人”的问题，转向“我们如何制造反法西斯数字人文？”或“我们如何制造以社会正义为中心的数字人文？”——一种能为边缘社区利用数字人文力量的数字人文。在 2017 年密歇根州立大学全球数字人文会议上，爱德华·阿里亚加论证全球南方正通过开源社交媒体平台使数字去殖民化，社区正为自身文化与政治目的重新利用它们——Instagram、推特、Tumblr、脸书等。#footnote[会议议程全文见 “Schedule,” Michigan State University Global Digital Humanities Symposium, March 16–17, 2017, http://www.msuglobaldh.org/schedule/] 我同意这是边缘社区数字去殖民性正在发生的空间。然而，我也相信我们不能让出制度空间，尤其在法西斯危机时刻。

我想要一种抵抗的数字人文。我以我在反法西斯科学共同体中所见为模型，尤其是 \#BlackandStem 对科学游行的直言批判 \#MarginSci，#footnote[Chanda Prescod-Weinstein, Sarah Tuttle, and Joseph Osmundson, “We Are the Scientists against a Fascist Government,” *The Establishment*, February 2, 2017, https://theestablishment.co/we-are-the-scientists-against-a-fascist-government-d44043da274e.] 以及最近由萨帕塔主义者组织的会议“Los Zapatistas y las ConCiencias por la Humanidad”。#footnote[DNLee, “You Should Know: Stephani Page and \#BLACK and STEM,” *The Urban Scientist, Scientific American*, July 13, 2014, https://blogs.scientificamerican.com/urban-scientist/you-should-know-stephani-page-and-blackandstem/.] 该会议聚焦成对且交织的主题：“审问作为压迫力量的科学，以及通过这种意识，为原住民社区利用科学力量的潜力。”#footnote[ConCiencias por la Humanidad, http://conciencias.org.mx; Sophie Duncan, “Zapatistas Reimagine Science as Tool of Resistance,” *Free Radicals*, April 5, 2017, https://freerads.org/2017/04/04/zapatistas-reimagine-science-as-tool-of-resistance/.] 这两个应成为数字人文的成对目标。我们必须审问数字人文作为压迫力量的历史，然后通过这种意识为边缘社区利用其力量。这是一种政治数字人文，有意成为抵抗并与白人至上主义及法西斯主义战斗的运动一部分。正如诺布尔解释，我们需要成为科学家为对抗大烟草所做之事的学术臂膀。

我以一个新人问题结尾：我们如何为反法西斯抵抗建造一种以种族、性别、性取向、残障为中心的数字人文？数字人文抵抗是什么样子？

#refhead()
#refs-body[
Bauer, Ralph. “Titu Cusi Yupanqui’s Account of the Conquest of Peru.” In *Colonial Mediascapes*, edited by Matt Cohen and Jeffrey Glover, 325–56. Lincoln: University of Nebraska Press, 2014.\
Bauman, Zygmunt. *Modernity and the Holocaust*. Ithaca: Cornell University Press, 1989.\
Black, Edwin. *IBM and the Holocaust: The Strategic Alliance between Nazi Germany and America’s Most Powerful Corporation*. New York: Three Rivers Press, 2001.\
———. “Infamous Auschwitz Tattoo Began As an IBM Number.” *History News Network*. July 28, 2008. http://historynewsnetwork.org/article/52879.\
Boone, Elizabeth Hill, and Walter Mignolo, eds. *Writing without Words: Alternative Literacies in Mesoamerica and the Andes*. Durham: Duke University Press, 1994.\
Brathwaite, Brenda. “How I Dumped Electricity and Learned to Love Design.” Paper presentation, Game Developers Conference, Austin, TX, and broadcast online, 2009. http://www.gdcvault.com/play/1012259/Train-.\
Brooks, Lisa Tanya. *The Common Pot: The Recovery of Native Space in the Northeast*. Minneapolis: University of Minnesota Press, 2008.\
Brophy-Warren, Jamin. “The Board Game No One Wants to Play More Than Once.” *Speakeasy*, *The Wall Street Journal*. June 24, 2009. https://blogs.wsj.com/speakeasy/2009/06/24/can-you-make-a-board-game-about-the-holocaust-meet-train/.\
Browne, Simone. *Dark Matters: On the Surveillance of Blackness*. Durham: Duke University Press, 2015.\
Busa, Roberto. “The Annals of Humanities Computing: The Index Thomisticus.” *Computers and the Humanities* 14 (1980): 83–90. https://www.jstor.org/stable/30207304.\
De la Calancha, Antonio. *Crónica moralizada del orden de San Agustín en el Perú con sucesos ejemplares en esta monarquía*, Vol. 1: Transcripción, studio crítico, notas bibliográficas e índices de Ignacio Prado Pastor. Translated by Gary Urton. Lima: Universidad Nacional Mayor de San Marcos, 1974. First published in 1638.\
Chavkin, Allen Richard, ed. *Leslie Marmon Silko’s Ceremony: A Casebook*. Oxford: Oxford University Press, 2002.\
Chicana por mi Raza. http://chicanapormiraza.org.\
Chokkattu, Julian. “I Wore Levi’s Smart Jacket for Three Months, and It Changed How I Use My Phone.” *Digital Trends*. April 9, 2018. https://www.digitaltrends.com/wearables/levis-smart-jacket-changed-how-i-use-my-phone/.\
Cohen, Matt, and Jeffrey Glover. “Introduction.” In *Colonial Mediascapes*, edited by Matt Cohen and Jeffrey Glover, 1–43. Lincoln: University of Nebraska Press, 2014.\
ConCiencias por la Humanidad. http://conciencias.org.mx.\
Cossins, Daniel. “We Thought the Incas Couldn’t Write. These Knots Change Everything.” *New Scientist*, September 26, 2018. https://www.newscientist.com/article/mg23931972-600-we-thought-the-incas-couldnt-write-these-knots-change-everything/.\
Daniels, Jessie. “Rebekah Mercer Is Leading an Army of Alt-Right Women.” *Dame*, September 26, 2017. https://www.damemagazine.com/2017/09/26/rebekah-mercer-leading-army-alt-right-women/.\
“Digital Democracies Conference Page.” Simon Fraser University. http://www.sfu.ca/digital-democracies/2019-conference.html.\
DNLee. “You Should Know: Stephani Page and \#BLACK and STEM.” *The Urban Scientist, Scientific American*. July 13, 2014. https://blogs.scientificamerican.com/urban-scientist/you-should-know-stephani-page-and-blackandstem/.\
Drucker, Johanna. *Graphesis: Visual Forms of Knowledge Production*. Cambridge: Harvard University Press, 2014.\
Duarte, Marisa Elena. *Network Sovereignty*. Seattle: University of Washington Press, 2017.\
Duncan, Sophie. “Zapatistas Reimagine Science as Tool of Resistance.” *Free Radicals*, April 5, 2017. https://freerads.org/2017/04/04/zapatistas-reimagine-science-as-tool-of-resistance/.\
Dzodan, Flavia. “The New Alt-Feminism: When White Supremacy Met Women’s Empowerment.” *Medium*. January 5, 2017. https://medium.com/this-political-woman/the-new-alt-feminism-when-white-supremacy-met-womens-empowerment-b978b088db33.\
Emerson, Lori. *Reading Writing Interfaces: From the Digital to the Bookbound*. Minneapolis: University of Minnesota Press, 2014.\
Essinger, James. *Ada’s Algorithm: How Lord Byron’s Daughter Ada Lovelace Launched the Digital Age*. Brooklyn: Melville House, 2012.\
Essinger, James. *Jacquard’s Web: How a Hand-Loom Led to the Birth of the Information Age*. Oxford: Oxford University Press, 2007.\
Farrell, Molly. *Counting Bodies: Population in Colonial American Writing*. Oxford: Oxford University Press, 2016.\
Fish, Stanley. *Is there a Text in This Class? The Authority of Interpretive Communities*. Cambridge: Harvard University Press, 1982.\
Gold, Matthew K., and Lauren F. Klein, eds. *Debates in the Digital Humanities*. Minneapolis: University of Minnesota Press, 2016. https://dhdebates.gc.cuny.edu/projects/debates-in-the-digital-humanities-2016.\
Goodman, Steve. “The Ontology of Vibrational Force.” In *The Sound Studies Reader*, edited by Jonathan Sterne, 70–72. New York: Routledge, 2012.\
“Google and the Miseducation of Dylann Roof.” Southern Poverty Law Center, January 18, 2017. https://www.splcenter.org/20170118/google-and-miseducation-dylann-roof.\
Greenblatt, Stephen, ed. *The Norton Anthology of English Literature*, Vol. D: The Romantic Period, edited by Deidre Shauna Lynch and Jack Stillinger. 9th edition. New York: W. W. Norton and Company, 2012.\
Hartman, Saidiya. *Scenes of Subjection: Terror, Slavery, and Self-Making in Nineteenth-Century America*. Oxford: Oxford University Press, 1997.\
———. “Venus in Two Acts.” *Small Axe* 12, no. 2 (2008): 1–14.\
Hyland, Sabine. “Writing with Twisted Cords: The Inscriptive Capacity of Andean Khipus.” *Current Anthropology* 58, no. 3 (2017): 412–19. doi: 10.1086/691682.\
Jacobsen, Annie. *The Pentagon’s Brain: An Uncensored History of DARPA, America’s Top-Secret Military Research Agency*. New York: Back Bay Books, 2015.\
Jones, Steven E. *Roberto Busa, S.J., and the Emergence of Humanities Computing: The Priest and the Punched Cards*. New York: Routledge, 2016.\
Kantsteiner, Wulf, and Todd Presner. “The Field of Holocaust Studies and the Emergence of Global Holocaust Culture.” In *Notes from Probing the Ethics of Holocaust Culture*, edited by Claudio Fogu, Wulf Kansteiner, and Todd Presner, 1–42. Cambridge: Harvard University Press, 2016.\
\@kglynes (Krista Lynes). Twitter. May 18, 2019, 7:06AM. https://twitter.com/kglynes/status/1129750201353342976.\
Khipu Database Project. September 2018. http://khipukamayuq.fas.harvard.edu.\
Kim, Dorothy. “Building Pleasure and the Digital Archive.” In *Bodies of Information: Intersectional Feminism and the Digital Humanities*, edited by Elizabeth Losh and Jacqueline Wernimont, 230–60. Minneapolis: University of Minnesota Press, 2018.\
Koh, Adeline. “Niceness, Building, and Opening the Genealogy of the Digital Humanities: Beyond the Social Contract of Humanities Computing.” *differences: A Journal of Feminist Cultural Studies* 25, no. 1: 93–106. doi: 10.1215/10407391-2420015.\
Krause, Paul. “The Squirrel Hill Massacre. The Squirrel Hill Idyll. It’s Complicated.” *Pittsburgh Post-Gazette*, November 11, 2018. https://www.post-gazette.com/opinion/Op-Ed/2018/11/11/div-class-libPageBodyLinebreak-The-Squirrel-Hill-massacre-br-The-Squirrel-Hill-idyll-br-It-s-complicated-br-div/stories/201811110009.\
Maguire, Mark. “Biopower, Racialization and New Security Technology.” *Social Identities* 18, no. 5 (2012): 593–607. doi: 10.1080/13504630.2012.692896.\
Mann, Steve. “‘Reflectionism’ and ‘Diffusionism’: New Tactics for Deconstructing the Video Surveillance Superhighway.” *Leonardo* 31, no. 2 (1998): 93–102. doi: 10.2307/1576511.\
Mantey, J. Ama. “\#MarginSci: The March for Science as a Microcosm of Liberal Racism.” *The Root*, April 20, 2017. http://www.theroot.com/marginsci-the-march-for-science-as-a-microcosm-of-lib-1794463442.\
Marciano, Avi. “Reframing Biometric Surveillance: From a Means of Inspection to a Form of Control.” *Ethics and Information Technology* 21, no. 2 (2019): 127–36. doi: 10.1007/s10676-018-9493-1.\
Matthews, Dylan. “The Alt-Right Is More Than Warmed-Over White Supremacy. It’s That, But Way Way Weirder.” *Vox*, August 25, 2016. http://www.vox.com/2016/4/18/11434098/alt-right-explained.\
McKittrick, Katherine. *Sylvia Wynter: On Being Human as Praxis*. Durham: Duke University Press, 2015.\
McPherson, Tara. “Why Are the Digital Humanities So White? or Thinking the Histories of Race and Computation.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold, 139–60. Minneapolis: University of Minnesota Press, 2012. http://www.jstor.org/stable/10.5749/j.ctttv8hq.12.\
Medrano, Manuel, and Gary Urton. “Toward the Decipherment of a Set of Mid-Colonial Khipus from the Santa Valley, Coastal Peru.” *Ethnohistory* 65, no. 1 (2018): 1–23. doi: 10.1215/00141801-4260638.\
Menabrea, L.F. “Sketch of the Analytic Engine Invented by Charles Babbage with Notes upon the Memoir by the Translator, Ada Augusta, Countess of Lovelace.” Fourmilab, May 1, 2017. https://www.fourmilab.ch/babbage/sketch.html.\
Mignolo, Walter. “Literacy and Colonization: The New World Experience.” In *1492/1993: Re/discovering Colonial Writing*, edited by René Jara and Nicholas Spadaccini, 51–96. Minneapolis: Prisma Institute, 1989.\
Mooney, Chris, and Juliet Eilperin. “EPA Website Removes Climate Science Site from Public View after Two Decades.” *Washington Post*, April 29, 2017. https://www.washingtonpost.com/news/energy-environment/wp/2017/04/28/epa-website-removes-climate-science-site-from-public-view-after-two-decades/.\
Newman, Andrew. “Early Americanist Grammatology: Definitions of Writing and Literacy.” In *Colonial Mediascapes*, edited by Matt Cohen and Jeffrey Glover, 76–98. Lincoln: University of Nebraska Press, 2014.\
“Our Pledge.” neveragain.tech. http://neveragain.tech/.\
Noble, Safiya Umoja. *Algorithms of Oppression: How Search Engines Reinforce Racism*. New York: NYU Press, 2018.\
———. “Google and the Misinformed Public.” *The Chronicle of Higher Education*, January 15, 2017. http://www.chronicle.com/article/Googlethe-Misinformed/238868.\
Omi, Michael, and Howard Winant. *Racial Formation in the United States*. 3rd edition. New York: Routledge, 2014.\
Powell, Malea. “Rhetorics of Survivance: How American Indians Use Writing.” *College Composition and Communication* 53, no. 3 (2002): 396–434. doi: 10.2307/1512132.\
Prescod-Weinstein, Chanda, Sarah Tuttle, and Joseph Osmundson. “We Are the Scientists against a Fascist Government.” *The Establishment*, February 2, 2017. https://theestablishment.co/we-are-the-scientists-against-a-fascist-government-d44043da274e.\
Pressner, Todd. “The Ethics of the Algorithm: Close and Distant Listening to the Shoah Foundation Visual History Archive.” In *Probing the Ethics of Holocaust Culture*, edited by Claudio Fogu, Wulf Kansteiner, and Todd Presner, 175–202. Cambridge: Harvard University Press, 2016.\
Purchas, Samuel. *Hakluytus posthumus, or Purchas his Pilgrimes*. Vol. I. New York: Macmillan, 1905. First published in 1642.\
Rheingold, Howard. “The First Programmer Was a Lady.” In *Tools for Thought: The History and Future of Mind-Expanding Technology*, 25–44. Cambridge: MIT Press, 2000.\
Roman, Christopher and Dorothy Kim. “Introduction: Medieval Sound.” *Sounding Out!* April 4, 2016. https://soundstudiesblog.com/2016/04/04/17060/.\
Romero, Brenda. “Work.” *Brenda Romero*, n.d. http://www.blromero.com/work-1/.\
Rosenblatt, Louise. *The Reader, the Text, the Poem: The Transactional Theory of the Literary Work*. Carbondale: Southern Illinois University Press, 1978.\
Salomon, Frank. *The Cord Keepers: Khipus and Cultural Life in a Peruvian Village*. Durham: Duke University Press, 2004.\
Schmidt, Samantha, and Peter Holley. “A ‘Dreamer’ Claims He Was Secretly Deported. The Government Claims It Never Happened.” *Washington Post*, April 19, 2017. https://www.washingtonpost.com/news/morning-mix/wp/2017/04/19/the-trump-administration-has-deported-a-dreamer-for-first-time-advocates-say/.\
Schreibman, Susan, Ray Siemens, and John Unsworth, eds. *A Companion to the Digital Humanities*. Malden: Blackwell Publishing, 2004.\
Shanks, Hershel. “The Dead Sea Scroll Monopoly.” *Washington Post*, October 8, 1991. https://www.washingtonpost.com/archive/opinions/1991/10/08/the-dead-sea-scroll-monopoly/8e1e4100-4c5f-4bcc-8c96-07c7d9a5993d/.\
Sikarskie, Amanda Grace. *Textile Collections: Preservation, Access, Curation, and Interpretation in the Digital Age*. New York: Rowan and Littlefield Publishers, 2016.\
Stone, Daniel. “Discovery May Help Decipher Ancient Inca String Code.” *National Geographic*, April 19, 2017. http://news.nationalgeographic.com/2017/04/inca-khipus-code-discovery-peru/.\
\@tanbob (Dr. Tannis Morgan). Twitter, May 21, 2019, 10:18AM. https://twitter.com/tanbob/status/1130885554462003200.\
Taparata, Evan. “President Trump, How Is Letting Internet Providers Sell Consumers’ Browsing Data in the Public Interest?” *PRI*, April 16, 2017. https://www.pri.org/stories/2017-04-16/president-trump-how-letting-internet-providers-sell-consumers-browsing-data.\
Terras, Melissa, and Julianne Nyhan. “Father Busa’s Female Punch Card Operatives.” In *Debates in the Digital Humanities*, edited by Matthew K. Gold. Minneapolis: University of Minnesota Press, 2016. https://dhdebates.gc.cuny.edu/projects/debates-in-the-digital-humanities-2016.\
Terras, Melissa, Julianne Nyhan, and Edward Vanhoutte, eds. *Defining Digital Humanities: A Reader*. London: Routledge, 2013.\
Totilo, Stephen. “How People Played a Holocaust Game.” *Kotaku*, December 14, 2010. http://kotaku.com/5713483/how-people-played-a-holocaust-game.\
The Truth in Tech Initiative. https://truthintechinitiative.org.\
Tyson, Lois. “Reader-Response Criticism.” In *Critical Theory Today: A User-Friendly Guide*, 161–95. 3rd edition. New York: Routledge, 2015.\
Ungar-Sargon, Batya. “Dead Sea Scrolls Go To Court.” *Tablet*, January 14, 2013. https://www.tabletmag.com/jewish-arts-and-culture/books/121361/dead-sea-scrolls-go-to-court.\
“University of Texas, Austin: Frat Vandals Issue Statement.” *It’s Going Down*, April 21, 2017. https://itsgoingdown.org/university-texas-statement-from-frat-vandals/.\
Upton, Brian. *The Aesthetic of Play*. Cambridge: MIT Press, 2015.\
Urton, Gary. *Signs of the Inka Khipu: Binary Coding in the Andean Knotted-String Records*. Austin: University of Texas Press, 2003.\
Warkentin, Germaine. “Dead Metaphor or Working Model? ‘The Book’ in Native America.” In *Colonial Mediascapes*, edited by Matt Cohen and Jeffrey Glover, 47–75. Lincoln: University of Nebraska Press, 2014.\
Weheliye, Alexander G. *Habeas Viscus: Racializing Assemblages, Biopolitics, and Black Feminist Theories of the Human*. Durham: Duke University Press, 2014.\
Wilcox, Pip. “Numbers into Notes — Ada Lovelace and Music.” *Bodleian Digital Library*, December 14, 2015. https://blogs.bodleian.ox.ac.uk/digital/2015/12/14/numbers-into-notes-ada-lovelace-and-music/.\
———. “Research Uncovered — The Imagination of Ada Lovelace: Creative Computing and Experimental Humanities.” *Bodleian Digital Library*, Bodleian Libraries, January 9, 2017. https://blogs.bodleian.ox.ac.uk/digital/2017/01/09/pip-willcox/.\
Wilford, John Noble. “Monopoly Over Dead Sea Scrolls Is Ended.” *New York Times*, September 22, 1991. https://www.nytimes.com/1991/09/22/us/monopoly-over-dead-sea-scrolls-is-ended.html.
]
