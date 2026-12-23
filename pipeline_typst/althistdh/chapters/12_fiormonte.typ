#import "../template.typ": *

#ch([第 12 章　向过度代表征税？单语主义对数字人文的后果])

#origtitle([Taxation against Overrepresentation? The Consequences of Monolingualism for Digital Humanities])

#byline([多梅尼科·菲奥尔蒙泰（Domenico Fiormonte）])

#block(width: 100%, above: 0.3em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.0pt, fill: luma(60))
  注：感谢我的学生克劳迪娅·迪亚诺（Claudia Diano）检索并提供第 3 节的数据。此处收集与讨论的数据可追溯至 2014—15 年的研究。本章早先版本曾以西班牙语（Fiormonte, “Lenguas, Codigos, Representacion”）与意大利语（Fiormonte, “Lingue, Codici, Rappresentanza”）发表。意大利语原文的英译由德斯蒙德·施密特与作者完成。本文中非英语作者的引文大多也经翻译，可能不精确代表原文。
]

#epigraph[
“如果我们所有人都能自由周游世界[……]并在任何地方找到一种交流与理解的媒介，哪怕原始，那当然是大便利。这对许多种族、对我们建设维护和平的新结构，不也是优势吗？……这样的计划比夺取他人行省或土地、或将其碾碎于剥削之中，提供远好得多的奖赏。未来的帝国是心灵的帝国。”\
——温斯顿·丘吉尔，《共同语言的礼物》
]

#sec([单语主义与代码霸权])

本节标题暗指一组复杂问题，它正变得对数字人文（DH）至关重要，也一般地关乎数字化过程与我们对世界语言文化遗产的关系。语言偏见不仅体现在科学中的西方（尤其英语）主导，#footnote[见 A. Suresh Canagarajah, *A Geopolitics of Academic Writing* (Pittsburgh: University of Pittsburgh Press, 2002); C.P. Chandrasekhar, “Open Access vs Academic Power,” *Real-World Economics Review* 66 (January 13, 2014): 127–30; Mark Graham et al., eds., *Geographies of the World’s Knowledge* (London: Convoco Foundation and Oxford Internet Institute, 2011); Pierre Frath, “‘Une grande université italienne passe au 100% anglais.’ De la bêtise comme méthode de gouvernance,” *Association des Professeurs de Langues Vivantes: Les Langues Modernes*, June 29, 2012, https://www.aplv-languesmodernes.org/spip.php?article4593; Harrison W. Inefuku, “Globalization, Open Access, and the Democratization of Knowledge,” *EducauseReview*, July 3, 2017, https://er.educause.edu/articles/2017/7/globalization-open-access-and-the-democratization-of-knowledge; Ilya Kiriya, “Les études médiatiques dans les BRICS contre les bases de données occidentales: critique de la domination académique anglophone,” *Hermès. La Revue* 79, no. 3 (2017): 71–77; Vincent Larivière and Nadine Desrochers, “Langues et diffusion de la recherche: le cas des sciences humaines et sociales,” *Découvrir. Le magazine de l’Acfas*, November 2015. “美国及其欧洲盟友主导知识世界，这毫无疑问。这反映在学术‘产出’指标中。据美国国家科学基金会，2009 年美国占世界科学与工程（S&E）文章总数的 26%，欧盟占 32%。2010 年，美国在 S&E 文章总引用中占 36%，欧盟占 33%，而日本与中国各保持 6%”（Chandrasekhar, “Open Access vs Academic Power,” 127）。然而中国 2013 年开始发表科学论文超过除美国外任何单个国家（且差距明显：中国 18.2%，美国 18.8%，见 Reinhilde Veugelers, “The Challenge of China’s Rise as a Science and Technology Powerhouse,” *bruegel*, July 4, 2017, http://bruegel.org/reader/Chinas_rise_as_a_science_and_technology_powerhouse\#.] 也塑造我们制度的可见结构以及知识生产与技术的不可见标准。数字人文的代码、语言、方法论与技术工具的基础是英语；所有主要会议、最有声望期刊、控制学科的机构、组织与国际联盟以及知识中央当局的书面与口头语言，几乎无一例外是英美英语的某种方言。#footnote[这一现象显然是全球性的，不只关乎数字人文（Pierre Frath, “Anthropologie de l’anglicisation de l’université et de la recherche,” *Philologica Jassyensia* 1, no. 19 [2014]: 251–64）。] 二十多年前，罗伯特·菲利普森创造了一个有争议的短语来描述这种局面：“语言帝国主义”，#footnote[Robert Phillipson, *Linguistic Imperialism* (Oxford: Oxford University Press, 1992); *Linguistic Imperialism Continued* (New York: Routledge, 2009).] 把“语言主义”加入其他歧视形式：

#bq[
正如种族主义研究在 1970 年代被从黑人视角发言的黑人学者振兴，语言主义研究试图把语言与教育社会学置于一种形式中，进一步审视语言如何贡献于不平等的社会权力获取，以及语言等级如何运作并被合法化。借鉴少数群体、被主导语言使用者的视角很重要，因为主导语言（如英语和法语）使用者往往以某种方式把其语言的扩展使用视为不成问题……“语言帝国主义”是一系列活动、意识形态与结构关系的简称。语言帝国主义发生在南北不对称关系的总体结构中，其中语言与其他维度——文化的（尤其在教育、科学与媒体中）、经济的与政治的——互锁。#footnote[Robert Phillipson, “Realities and Myths of Linguistic Imperialism,” *Journal of Multilingual and Multicultural Development* 18, no. 3 (1997): 238–48.]
]

尽管很容易把这一切归因于技术决定论，仍不可否认上述三要素（语言、代码与再现）启动了互惠互动与反馈过程，在科学交流、传播并明确在知识中构成一种支配结构。#footnote[Boaventura de Sousa Santos, *Descolonizar el saber, reinventar el poder* (Montevideo: Extensión, Universidad de la República-Ediciones Trilce, 2010); Walter Mignolo, *The Darker Side of Western Modernity* (Durham: Duke University Press Books, 2011).] 当然，高估这种“知识”会落入抵抗——或自我去合法化——一切与之不一致之物的陷阱，但低估这三要素——语言、代码与再现——的效果也是错误。在讨论这个问题具体如何影响数字人文之前，首先有必要限定其范围并提供一些使用的一般说明：

1. 作为白人、男性、南欧学者，我意识到我的起始立场并非中立或无特权。因此我在此提出的东西及理由，不意在主张我自己的边缘（意大利、意大利语、一个“PIIGS”国家#footnote[贬义缩略词 PIIGS 最早于 2009 年出现在伦敦经济杂志《经济学人》，指葡萄牙、爱尔兰、意大利、希腊与西班牙经济体。关于知识地缘政治的讨论（参 Paula Clemente Vega, “Open Access, the Global South and the Politics of Knowledge Production and Circulation: An Open Insights Interview with Leslie Chan,” *Open Library of the Humanities*, December 10, 2018, https://www.openlibhums.org/news/314/）。通常忽略地中海与东欧国家如何类似全球南方，不批判地、无声地采用全球北方关于研究生产与传播的规则。知识殖民由不同层构成，但今天英语期刊（私人）与研究机构（公共，但日益受前者偏向）一起是世界知识合法化的主要来源。]），也不误现困扰世界的对立或平行帝国主义。从这个观点看，所有建立霸权的尝试都相似，地方次霸权（见金砖国家#footnote[Antonio Perri, “Al di là della tecnologia, la scrittura. Il caso Unicode,” *Annali dell’Università degli Studi Suor Orsola Benincasa* II (2009): 725–48.]）之间的联盟不是解决方案。我还要明确——我希望在论证过程中会显现——问题不是对英语的时代错置拒绝，#footnote[我指科学传播，因为拒绝在哲学思想表达或艺术文学创作中使用霸权语言，已被恩古吉·瓦·提昂戈等作家与后殖民理论家以非常坚实论证辩护：“说非洲离不开帝国主义的政治家，与说非洲离不开欧洲语言的作家，有何区别？”（*Decolonising the Mind: The Politics of Language in African Literature* [Harare: Zimbabwe Publishing House, 1994]）。] 而是需要反思语言—符号代码全球同质化过程的文化、社会、政治与经济后果。我认为也重要的是记住，这种同质化过程在许多方面类似琳达·图希瓦伊·史密斯在《去殖民方法论》中描述的原住民知识殖民与消灭。

2. 总体而言，我在此呈现的观念与瓦尔特·米尼奥洛的分析与提议一致，尤其他对“学术文化”的反思，基于“双语化”（bilanguaging）#footnote[W. Mignolo, *Local Histories/Global Designs: Coloniality, Subaltern Knowledges, and Border Thinking* (Princeton: Princeton University Press, 2012), 249–77.] 与“多语化”（plurilanguaging）观念：“爱处于语言之间，爱殖民语言与从属语言的去关节化，爱民族语言的杂质……”#footnote[同上，274 页。]

3. 在批判科学（在此案例中是数字人文）的英语单语主义时，我意识到存在各种问题，#footnote[关于欧洲情况，见 Michele Gazzola, “The Linguistic Implications of Academic Performance Indicators: General Trends and Case Study,” *International Journal of the Sociology of Language* 216 (2012): 131–56. 我们必须记住，在同一欧洲科学基金会（ESF），ERIH（欧洲人文参考索引）数据库资源纳入类别的创建，优待英语期刊：“然而必须承认，在大多数人类学科中，往往强烈偏向英语期刊，这必须在未来纠正”（Ferenc Kiefer, “ERIH’s Role in the Evaluation of Research Achievements in the Humanities,” in *New Publication Cultures in the Humanities: Exploring the Paradigm Shift*, ed. P. Dávidházi, 173–82 [Amsterdam: Amsterdam University Press, 2014], 176）。见 ESF 关于类别定义的文档：https://dbh.nsd.uib.no/publiseringskanaler/resources/pdf/ERIH_Aim_Quality_Criteria.pdf.] 包括不同程度的排斥与边缘化。据 2018 年版《民族语》，世界有 7,097 种语言，但八种语言被 40.3% 世界人口（超过 25 亿人）使用，前八十五种语言比例升至 80%。据《民族语》，有 288 种欧洲起源语言，占世界所讲语言的 4.1%，但其使用者超过 17 亿，占世界总人口 25.5%。#footnote[*Ethnologue: Languages of the World*, http://www.ethnologue.com/statistics.] 因此不仅有稀缺或极稀有语言，#footnote[瓦尔特·米尼奥洛 2012 年观察到世界 75% 人口讲十二种语言，其中六种是殖民语言。按使用者数量递减排列：英语、西班牙语、德语、葡萄牙语、法语与意大利语（Mignolo, *Local Histories/Global Designs*, 290）。但从更一般观点看，清楚的是其他霸权语言，例如中文与阿拉伯语，也以其他语言与文化为代价行使“帝国角色”。] 也有在数字化过程中完全被排斥或边缘化的语言。#footnote[David Golumbia, “Postcolonial Studies, Digital Humanities, and the Politics of Language,” *uncomputing*, May 31, 2013, http://www.uncomputing.org/?p=241; Mikami Yoshiki and Shigeaki Kodama, “Measuring Linguistic Diversity on the Web,” in *Net.Lang: Towards the Multilingual Cyberspace*, eds. Laurent Vannini and Hervé Le Crosnier (Caen: C&F Éditions, 2012), 121–39; Perri, “Al di là della tecnologia, la scrittura”; Paolo Monella, “Scritture dimenticate, scritture colonizzate: sistemi grafici e codifiche digitali,” talk given at Ricerca scientifica, monopoli della conoscenza e Digital Humanities. Prospettive critiche dall’Europa del Sud, Rome, Italy, 24–25 October 2018, Università Roma Tre.] 据研究小组 Terralingua 实现的語言多样性指数（ILD），“在短短 35 年里，1970 至 2005 年，全球语言多样性下降了 20%”；随着语言多样性侵蚀，编码在语言中的传统环境知识（TEK）也侵蚀。#footnote[Terralingua, “Linguistic Diversity,” https://terralingua.org/our-work/linguistic-diversity/.] 大卫·哈里森结论道：“全球语言加速灭绝在人类历史上没有先例。……它发生得快得多，使物种灭绝率相形见绌。”#footnote[K.D. Harrison, *When Languages Die: The Extinction of the World’s Languages and the Erosion of Human Knowledge* (Oxford: Oxford University Press, 2007), 7.] 安德拉什·科尔奈在 2013 年研究中论证，不到 5% 的语言可被认为有活力或“数字上升”，7,097 种现存语言中的大多数将无法在本世纪末进入数字领域。#footnote[András Kornai, “Digital Language Death,” *PLOS ONE* 8, no. 10 (2013): e77056.] 不深入该问题也清楚，数字人文应通过权衡技术选择的影响与责任，对语言多样性侵蚀发展更大敏感度。#footnote[Domenico Fiormonte, “Towards a Cultural Critique of Digital Humanities,” *Historical Social Research/Historische Sozialforschung* 37, no. 3 (2012): 67–69.]

4. 在标题中我使用“代表”（representation）一词，理解为机构中的“在场”，尽管它也联系于数字再现观念及其多重偏见。代表有许多层面，每个层面都涉及对原始人工制品的某种政治操纵、经济挪用或文化殖民。#footnote[Perri, “Al di là della tecnologia, la scrittura.”] 然而两个与此相关：符号学的（如界面）与代码。一方面，有某种再现日常对象方式（例如 Windows 文件夹作为“文件容器”隐喻）的影响；另一方面，以特定语言（例如 Python 或 HTML）创建程序或文档编码。#footnote[我在此搁置算法的创造—表演性问题，仅提及关于代码与软件研究的广泛文献。对数字人文尤其相关的视角见 Wendy Hui Kyong Chun, *Control and Freedom: Power and Paranoia in the Age of Fiber Optics* (Cambridge: MIT Press, 2006); Wendy Hui Kyong Chun and Lisa Marie Rhody, “Working the Digital Humanities: Uncovering Shadows between the Dark and the Light,” *differences: A Journal of Feminist Cultural Studies* 25, no. 1 (2014): 1–25; Alexander R. Galloway, *Protocol: How Control Exists after Decentralization* (Cambridge: MIT Press, 2004); Lev Manovich, *Software Takes Command: Extending the Language of New Media* (London: Bloomsbury Publishing, 2013); Safiya Umoja Noble, *Algorithms of Oppression: How Search Engines Reinforce Racism* (New York: New York University Press, 2018)。Galloway、Chun 与 Noble 更注意社会与政治维度，Manovich 主要对创意侧感兴趣。关于领域定义，见 Matthew Fuller, *Software Studies: A Lexicon* (Cambridge: MIT Press, 2008) 与 http://www.electronicbookreview.com/thread/electropoetics/codology。] 事实上容易看出两个层面的差异相当人为（且常常有害）。二者都是次级建模系统，对重叠的社会、认知与认识论领域有影响。可以说第一个案例对社会与认知领域的实践与过程有特定影响，第二个对信息结构（文化的、语言的、诠释学的与认识论的）的理论与解释有影响。

5. 尽管米尼奥洛论证“英语已成为保存并隐藏代码的语言”，他对现代性的谱系批判可被视为某种二元论。#footnote[“自文艺复兴以来，‘代码’一直被保存在安全盒中。多样知识从六种欧洲现代或帝国语言的秘密代码中生成：意大利语、西班牙语、葡萄牙语、法语、德语与英语。在认识论方面，可以 discern 现代欧洲语言中的等级”（Mignolo, *The Darker Side*, xii）。] 尤其他的分析似乎缺少一个元素，即西方现代性遗产中的“西方代码”，它体现在渗透并支持所有传播形式的语言、算法、协议与应用中。但这次我们真正面对一个 codex universalis（普遍法典），因为通过其多重扩展，从社交媒体开始，它对大众行使的权力与控制远超现代殖民帝国阶段。#footnote[“[T]数字时代可能的控制与操纵水平，超过此前可能达到的程度到几乎不可测的地步。‘预测分析’、大数据及许多其他工具暗示一种以各种方式操纵公众而他们完全不知情的手段”（David Golumbia, “Social Media as Political Control: The Facebook Study, Acxiom, & NSA,” *uncomputing*, July 1, 2014, http://www.uncomputing.org/?p=1530）。我不同意 Golumbia 把政府（如 NSA）责任与数字传播巨头（如 Google、Facebook）分开。过去几年越来越多学术表明美国军工产业与 IT 部门深度联系的证据（更不用说互联网、电信网络等的历史根源）。平衡讨论见 *Limes: Rivista Italiana di Geopolitica* 10 专刊“La rete a stelle e strisce”（July 2018）。] 我们只需引用数据门丑闻，描述于美国国家安全局及其英国孪生机构（GCHQ）2013 年 1 月发布的一份文件，其中说一个月内收集了超过 1.81 亿条记录，包括元数据与内容（文本、音频、视频）。#footnote[Barton Gellman and Ashkan Soltani, “NSA Infiltrates Links to Yahoo, Google Data Centers Worldwide, Snowden Documents Say,” *The Washington Post*, October 30, 2013, https://www.washingtonpost.com/world/national-security/nsa-infiltrates-links-to-yahoo-google-data-centers-worldwide-snowden-documents-say/2013/10/30/e51d661e-4166-11e3-8b74-d89d714ca4dd_story.html.] 这种数据收集规模前所未有，证明我们留在网络中的所有痕迹“永远”留存。这种不可磨灭的物质性#footnote[Matthew G. Kirschenbaum, *Mechanisms: New Media and the Forensic Imagination* (Cambridge: MIT Press, 2008).] 提出关于我们身份当下性质的问题。正如弗里德里希·基特勒所写：

#bq[
代码——按名称与按物质——是今天决定我们的东西，也是我们必须阐明的东西，即便只为避免完全消失于其下。它们是我们时代的语言，恰恰因为代码一词与物质古老得多。[……]今天，技术把代码放入现实实践，也就是说：它编码世界。#footnote[Friedrich Kittler, “Code (or, How You Can Write Something Differently),” in *Software Studies: A Lexicon*, ed. Matthew Fuller (Cambridge: MIT Press, 2008), 40.]
]

在这种全球控制场景中，无论通过渗透还是刻意拥抱，#footnote[Zygmunt Bauman and David Lyon, *Liquid Surveillance: A Conversation* (Cambridge: Polity Press, 2013), 17.] 认识论殖民主义及其“全球设计者”的（自觉）受害者不只是前殖民南方。而且，如果一方面盎格鲁数字普遍主义与认识论灭绝观念完美契合，#footnote[Boaventura de Sousa Santos, ed., *Another Knowledge Is Possible: Beyond Northern Epistemologies* (London: Verso, 2008).] 另一方面不能否认，正如戴夫·埃格斯小说《圆环》所演绎，在“透明”与社交媒体的神话世界中，从东到西、从北到南，我们都愉快合作于失去隐私与自由。因此，为避免认识论多样性与被遗忘权在任何纬度完全消失，需要比后殖民与去殖民理论家所愿望更广泛、更有意识深度的联盟。“边界思考”是必要但不充分条件：我们必须联合起来，为一种穿越地缘政治边界、超越“认知正义”#footnote[同上，xix–li 页。]并反对埃格斯所描述想象垄断者的自由而努力。也就是说，趁还不太晚，我们必须把自由、权利与民主概念扩展到数字痕迹，实际上把它们视作个体权利的延伸。#footnote[从全球南方视角促进数字权利的许多倡议中，见 Just Net Coalition Manifesto: https://justnetcoalition.org/digital-justice-manifesto.pdf。]

至于数字人文，我认为技术选择（编码政治）、政治代表（政治编码）与知识结构或管理（本体论与认识论代码）之间存在不可分割联系。尽管拒绝谱系解释，英语霸权与再现工具之间的联系显而易见。最终“技术始终是政治的”。#footnote[Galloway, *Protocol*, 245.]

当然，这些问题需要多学科专长。在本文中，与其提出答案，我将基于自身经验与一组关于特定问题——数字人文的单语主义——的数据，尝试分析当前局势并提出建议。

#sec([排斥的代价])

人人都知道批评“语言帝国主义”比找到真正有效且经济可持续地支持多语主义的解决方案容易得多。除了关于多语倡议或多或少有用的宣告，#footnote[欧盟层面各种决议、声明、建议等可见 Robert Phillipson 的卷（*Linguistic Imperialism*, 193–207）。我尤其注意“维也纳欧洲语言政策宣言”，由来自联盟不同国家的十一位专家为纪念 2001 欧洲语言年而准备（https://www.univie.ac.at/linguistics/Forschung/wittgenstein/events（Manifesto.pdf）。宣言试图在联盟公民相互理解要求与多语权之间调解：“一方面，不可能把外语技能作为行使民主权利的先决条件。另一方面，相互理解对共同生活至关重要”（Phillipson, *Linguistic Imperialism*, 203）。] 我们知道世界上成功模型一只手数得过来。然而，在坚持捍卫多语主义的文化、伦理与社会理由时，我们往往忽略一个决定性因素：对其经济学的评估。清楚的是英语是专有语言，其资本产生经济剩余。但在处理数字人文具体案例前，应先谈谈这种剩余。近年来经济学与社会科学学者提供证据表明，单语政权是不经济的，#footnote[Michele Gazzola, “Il falso mito dell’inglese: né democratico né redditizio,” *Corriere della Sera, La Lettura*, November 30, 2014, 5, https://lettura.corriere.it/il-falso-mito-dellinglese-ne-democratico-ne-redditizio/comment-page-5/; François Grin, *L’enseignement des langues étrangères comme politique publique: Rapport au Haut Conseil de l’évaluation de l’école*, No. 19 (Paris: Ministère de l’éducation nationale, 2005); *Language Policy Evaluation and the European Charter for Regional or Minority Languages* (Basingstoke: Palgrave Macmillan, 2003); Gergely Kovács, *Economic Aspects of Language Inequality in the European Union*, College for Modern Business Studies, Tatabánya, Hungary, 2007; Phillipe Van Parijs, *Linguistic Justice for Europe and for the World* (Oxford: Oxford University, 2011).] 并进而拆解通用语神话般好处。#footnote[“在欧盟，英语是约 13% 公民的母语。那么英语不是也不能像中世纪拉丁语那样是‘中立’语言，向相信‘地球英语’者致敬。在一个英语欧洲，母语英语者将享有无可争辩优势，这在许多方面不可接受。例子？英语在欧洲的霸权地位每年为英国赚取接近 GDP 一个百分点的收入，作为外语教学与翻译节省的结果；这一地位使英国比其他欧洲国家更容易吸引海峡之外国家的高资质学生。英语在欧洲层面的突出涉及制度传播中许多其他战略优势。上一届委员会约 40% 发言人是母语英语者，这超过联盟中母语英语者比例的三倍”（Gazzola, “Il falso mito dell’inglese”）。] 辩论主要在欧洲国家内发展，尤其因英语在欧盟传播与官方行为中日益广泛使用。但即便对英语霸权抱怨被提出，其背后往往是某些前殖民国家文化与经济破产的隐藏创伤。#footnote[Frath, “Anthropologie de l’anglicisation,” 257–61.] 但提出的问题对所有关心“多语化”理由与语言权利作为人权一部分且实际反映之人有趣。#footnote[Miklós Kontra et al., eds., *Language: A Right and a Resource: Approaching Linguistic Human Rights* (Budapest: Central European University Press, 1999).]

在瑞士研究中心 Observatoire ÉLF 发表的一项关于欧盟语言政策的研究中，米凯莱·加佐拉提出一种测量欧洲内语言排斥水平、并评估各种语言安排（二十四种语言、三种语言核心、以及作为单语代表的英语）有效性与公平性的方法。如果英语成为欧盟唯一官方语言，约一半常住人口将完全被排除于传播之外。如果把获取文件的困难也算入，语言排斥率将升至 81%。就此应注意，英语与“作为通用语的英语”（ELF）之间的概念差异，对语言政策有效性与公平性毫无相关性。#footnote[Michele Gazzola, “Partecipazione, esclusione linguistica e traduzione: Una valutazione del regime linguistico dell’Unione europea,” *Studi Italiani di Linguistica Teorica e Applicata* 43, no. 2 (2014): 227–64.] 如果考察欧盟各部门官方网站，这种潜在排斥更糟；听起来或许悖论，它们没有义务翻译所有数字文件。结果是“所有引导页面的三分之一仅以英语提供，几乎另三分之一以联盟所有官方语言提供[……]。然而，二十四官方语言的使用并非总是延伸到构成一个部门网站的所有页面，也并非总是延伸到子页面。”#footnote[同上，250 页。] 但即便采用三语制（法语、德语、英语），如在“农业与农村发展”部门，排斥率仍升至 61%—75%，而“能源部门实践的单语制排斥或不提供所有传播渠道给该行业 46%—80% 的操作者”。#footnote[同上，251–52 页。不同部门（如“商业与工业”）许多倡议仅以英语出现，这对英语使用者是进一步竞争优势。] 至于成本，匈牙利经济学家阿龙·卢卡奇 2007 年宣称，单语制仅是“不公平竞争政权”，鉴于英国享有的巨大经济优势，对比其他联盟成员国为弥补差额而承受的巨大成本。据加佐拉，单语英语政权或寡语（德语、法语、英语）政权成本将远超欧盟当前每年在语言服务上花费的 11 亿欧元的一半。#footnote[Gazzola, “Partecipazione, esclusione linguistica e traduzione,” 232.] 这位意大利经济学家与社会科学家总结研究如下：

#bq[
从本节经验结果的整体分析可得出两个结论。第一，多语系统比只基于英语或少数语言的单语系统有效得多。第二，从经验看，开放语言政策不仅在国家之间、也在不同社会经济地位居民之间产生更少不平等。限制性语言政策（单语或寡语）在社会群体之间就欧盟机构传播获取产生显著不平等，尤其不利于老人、低收入群体、中低教育水平居民、失业者、残障者及从事家务者（常与性别相关范畴）。然而，基于密集使用翻译与口译的多语语言政策，虽非零成本，但在当前情况下使更包容传播形式成为可能。在这个意义上，此处结果似乎为如下观念提供经验支持：多语语言安排可贡献欧洲社会凝聚。#footnote[同上，254–55 页。]
]

然而，对这些数据的无知与对“国际化”的迷恋（“如果我用英语写作说话，我就是国际的……”）是南欧精英中广泛存在的文化从属态度，造成自伤并回避自身语言。用自己的地方语言说、写（并出版），像殖民国家用原住民语言所做的那样，感觉不利或像拖自己后腿。这发生在 2012 年意大利最有声望大学之一米兰理工大学，当时多数票决定所有硕士与博士课程用英语授课。一群异见教师向地区行政法院（TAR）上诉，引发跨越国界的争议。#footnote[G. Gobo, “Prove (inconsapevoli) di colonizzazione linguistica. Lo strano caso del Politecnico di Milano,” 2014, https://era.ong/kadmo/prove-inconsapevoli-di-colonizzazione-linguistica-lo-strano-caso-del-politecnico-di-milano/; Nicoletta Maraschio and Domenico De Martino, eds., *Fuori l’italiano dall’università? Inglese, internazionalizzazione, politica linguistica* (Rome and Bari: Accademia della Crusca–Laterza, 2012).] 在逐点击落这一决定背后意识形态而非实际理由后，法国语言学家皮埃尔·弗拉特再次强调英语单语主义如何产生歧视：#footnote[即便主张英语作为通用语者，如菲利普·范帕里斯，也提出一系列政策改进“语言正义”。据范帕里斯，有三种“语言正义”：“合作正义”“分配正义”与“尊重平等”。我引用封底：“首先，采用一种自然语言作为通用语意味着其母语者免费搭车，无成本地从他人学习努力中受益。其次，他们因母语能力成为更有价值资产而获得更大机会。第三，系统给予一种语言的特权未能同等尊重所涉人口不同部分认同的各种语言”（Van Parijs, *Linguistic Justice for Europe and for the World*）。] 

#bq[
[把英语]用作大学入学筛选，是回归禁止那些父母缺乏远见教孩子好英语的人进入的实践，也就是工人阶级。基于英语的选择是社会选择。显然存在民主赤字，中上阶级攫取教育与好工作。#footnote[Frath, “Une grande université italienne passe au 100% anglais,” 1.]
]

这与数字人文有什么关系？数字人文中单语主义成本难以量化，但可假定它们被特定劣势加剧：难以把对非英语文化对象与资源（甚至多语的，如罗曼语文本或非欧洲传统）所作研究结果“翻译”成通用语。我在此总结的一切表明，关于单语主义负面后果存在强烈持续辩论，并且可以设计提议——如我们将见——来缓解或解决许多问题，而不对任何一方强加 prohibitive 成本。

除其他领域共享的后果（其他语言研究不可见等）外，数字人文的英语主导产生一系列特定负面效果：（1）阻止建设真正民主、支持性、多语的国际共同体（人文与社会科学标志之一）；#footnote[就此，比较维也纳宣言所说：“就人文与科学而言，必须采取措施确保除英语外作为学术通用语主导的国家语言被保存并进一步发展。至少在人文与艺术中，这是保存学术文化及其特定知识收益的关键先决条件”（Phillipson, *Linguistic Imperialism*, 206）。] （2）把制度代表（主要由英语者治理）与工具及资源选择管理联系起来，阻碍方法论与认识论多元主义；（3）如下段讨论，改变数字人文领域研究再现，并倾向于把自身单语性质投射到整个学科。马丁·格朗让在一篇关于多语主义与 DH2014 会议论文接受率关系的文章中说，“英语投稿总比例在申办阶段与验证阶段之间从 92% 升至 95.9%，非英语投稿接受率减半（29.8%”。#footnote[Martin Grandjean, “Le rêve du multilinguisme dans la science: l’exemple (malheureux) du colloque \#DH2014,” *Martin Grandjean*, June 27, 2014, http://www.martingrandjean.ch/multilinguisme-dans-la-science-DH2014/.] 结果也表明，虽然声明（征稿）以二十三种语言发表，投稿除英语外只有六种语言。但最重要的是，非英语提案接受率是英语提案的一半。#footnote[Élika Ortega, “Local and International Scalability in DH,” *Élika Ortega*, July 2, 2014, https://elikaortegadotnet.wordpress.com/2014/07/02/scalability/.] 据格朗让，这些结果不仅反映语言本身问题，也反映主要由英语使用者组成的支持共同体问题。#footnote[这些观察被更近数字人文会议收集的数据确认，并在三部不同工作中讨论：José Pino-Díaz and Domenico Fiormonte, “La geopolítica de las humanidades digitales: un caso de estudio de DH2017 Montreal,” poster presentation, DH2018. Puentes-Bridges, Mexico City, June 26–29, 2018, https://dh2018.adho.org/la-geopolitica-de-las-humanidades-digitales-un-caso-de-estudio-de-dh2017-montreal/; “Aportaciones al conocimiento de la colaboración internacional en Humanidades Digitales según Scopus. Un estudio de Science Mapping Analysis,” paper presentation, III Congreso Internacional: Humanidades Digitales. La Cultura de los Datos, Universidad de Rosario, Santa Fe, November 7–9, 2018, https://rephip.unr.edu.ar/handle/2133/13468; Scott B. Weingart and Nickoal Eichmann-Kalwara, “What’s under the Big Tent? A Study of ADHO Conference Abstracts,” *Digital Studies/Le Champ Numérique* 7, no. 1 (2017): art. 6.]

#sec([国际还是地方？数字人文期刊的案例])

如果刚勾勒的情况发生在数字人文主要会议上，其他部门如期刊又如何？正如伊莎贝尔·加利纳所说：

#bq[
普遍感知是盎格鲁—美国主导以及英语作为主要语言。这可从观察数字人文共同体主要传播渠道、出版物、会议、研究生课程与组成机构所形成的总体印象中窥见。然而目前少有已知数据可证明，许多观察是轶事与经验的。#footnote[Isabel Galina Russell, “Geographical and Linguistic Diversity in the Digital Humanities,” *Literary and Linguistic Computing* 29, no. 3 (2014): 307–16.]
]

我在此提出的研究虽仍在发展，#footnote[这是克劳迪娅·迪亚诺在罗马第三大学“信息、出版与新闻”课程上的硕士毕业论文《数字人文与语言文化多样性：学术期刊案例》。本文预告数据收集首批结果，完整结果将发表于 http://infolet.it/。克劳迪娅·迪亚诺制作了第 3 节的数据可视化、图表与表格。] 试图通过收集我们调查时（2014—15）在线可得的数字人文主要期刊使用来源的首批数据，来回应这一需要。#footnote[在西班牙语语境，见 Esteban Romero Frías and Salvador Del-Barrio-García（“Una visión de las Humanidades Digitales a través de sus centros,” *El profesional de la Información* 23, no. 5 [September–October 2014]: 485–92）关于非英语数字人文中心网络可见性稀缺的研究。] 参考文献与注释中引用的来源，是人文学者与社会科学者如何工作的关键指标。除了文章写作语言，来源揭示关于研究内容与作者学术训练（他们懂的语言、理论趋势、方法论选择等）的基本信息。这种来源使用反映在被引参考文献中，可揭示中世纪学者的权力、新媒体专家的文化背景、历史学家的地缘政治倾向等。我们实验的目标，是收集关于七种期刊发表作者所用来源语言的信息；这些期刊从语言区域与科学兴趣角度代表异质样本：《Characters》（CA）；《Digital Humanities Quarterly》（DHQ）；《Digital Medievalist》（DM）；《Digital Studies / Le champ numérique》（DSCN）；《Jahrbuch für Computerphilologie》（JCP）；《Informatica umanistica》（IU）；《Literary and Linguistic Computing》（2014 年起以《Digital Scholarship in the Humanities》出版）（LLC）。这七种期刊除 LLC 外被选择，因为所有条目在线完全可得。只有 CA、IU 与 JCP 有确定地理语言位置，但所有都频繁发表（或曾发表）英语文章。不幸大多数数字人文期刊在英语语境出版，限制了比较可能。为使样本多样化，我们加入了《Characters》（“数字领域的文化与批判研究”），在我们调查时是唯一为数字人文议题投入可观篇幅的西班牙语在线期刊。

研究时间框架最多五年，多数为 2009—2014，尽管 CA 2012 年开始出版，IU 与 JCP 2011 年停止出版。研究 CA 与 IU 时，我们考察所有可用期号；研究 JCP 时选择 2004 至 2010 的五年间隔，因为有些年份缺失。#footnote[2008—2009 年在线不可得：http://computerphilologie.digital-humanities.de/ejournal.html.] 虽然每种期刊考察来源总数不均质（LLC 超过五千，IU 少于三百），所考察已发表文章总数百分比仍产生每种期刊语言倾向的相当代表性图景。

如前所述，选定基准指标是被引来源语言，#footnote[我们把来源数理解为从参考书目或注释中收集的参考文献数，依期刊采用风格。] 而非文章本身语言。出版语言常取决于外部因素，非英语作者可能别无选择，尽管理论上他/她可自由选择主题，从而选择来源。#footnote[唯一限制可能是必须翻译正文中引用来源，且有时偏好（或需要）在参考书目中插入所引文本英译（如文学经典）。后者在某些案例（如古代研究、考古学期刊）可能使样本偏向……] 在数字人文共同体，常见作者以不同语言发表（如我们调查的许多期刊），但这不影响所考察来源总数（总计超过一万条参考文献）显著。我们计算每种语言所用来源数占每种期刊总引用来源的百分比。在表 1 中我们总结了选定期刊主要语言（英语、法语、西班牙语、德语、意大利语）的最相关数据。很快明显的是，三种以非英语出版的期刊 IU、JCP 与 CA，在期刊自身参考语言与英语之间有平衡；而其他四种英语来源百分比压倒性：LLC 94%（该组最古老、最“国际”的出版物）；DHQ 与 DSCN 97%；DM 83%。似乎也有趣的是，法语与西班牙语作为七种期刊中第二、第三常用语言，尽管与英语天文学距离，分别在 DM 达到 5% 与 2%（然而 DM 有 3% 德语来源与 5% 荷兰语，见图 1）。但总体上更令人惊讶的是，加拿大期刊 DSCN 中法语来源百分比低（法语来源实际数量是七种期刊最高，但这只反映考察条目数大得多）。

#tableblock(1, [主要常用语言的来源数量与百分比。], table(
  columns: 12,
  align: (left, right, right, right, right, right, right, right, right, right, right, right),
  stroke: 0.4pt + luma(170),
  table.header(
    [期刊], [英语], [%], [法语], [%], [西班牙语], [%], [德语], [%], [意大利语], [%], [来源总数],
  ),
  [DHQ], [4630], [97%], [17], [0.4%], [77], [2%], [13], [0.3%], [15], [0.3%], [4766],
  [JCP], [326], [39%], [11], [1%], [1], [—], [497], [59%], [—], [—], [843],
  [IU], [263], [46%], [7], [1%], [8], [—], [—], [—], [297], [51%], [577],
  [DSCN], [2213], [97%], [66], [3%], [1], [—], [—], [—], [—], [—], [2281],
  [CA], [648], [41%], [19], [1%], [875], [56%], [11], [1%], [11], [1%], [1573],
  [DM], [357], [83%], [23], [5%], [7], [2%], [13], [3%], [4], [1%], [430],
  [LLC/DSH], [5706], [94%], [76], [1%], [63], [1%], [111], [2%], [28], [0.5%], [6092],
))

#figcetz(1, [所有选定期刊来源中所用语言汇总。], {
  // 100% 堆叠横向条形图：按表 1 数据绘制各期刊语言构成
  scale(x: 135%, y: 135%, reflow: true, canvas(length: 1cm, {
    let rows = (
      ("LLC", 94, 1, 1, 2, 0.5),
      ("DM", 83, 5, 2, 3, 1),
      ("CA", 41, 1, 56, 1, 1),
      ("DSCN", 97, 3, 0, 0, 0),
      ("IU", 46, 1, 0, 0, 51),
      ("JCP", 39, 1, 0, 59, 0),
      ("DHQ", 97, 0.4, 2, 0.3, 0.3),
    )
    let cols = (rgb("#4a90d9"), rgb("#f2b84b"), rgb("#ed7d31"), rgb("#7f7f7f"), rgb("#70ad47"), rgb("#c9c9c9"))
    let names = ("英语", "法语", "西班牙语", "德语", "意大利语", "其他")
    let x0 = 1.2; let w = 8.6
    for (i, r) in rows.enumerate() {
      let y = 5.55 - i * 0.62
      draw.content((0.1, y - 0.12), text(size: 7.0pt, r.at(0)), anchor: "west")
      let total = 0.0
      for k in range(1, 6) { total += r.at(k) }
      let cur = 0.0
      for k in range(1, 6) {
        let v = r.at(k)
        if v > 0 {
          let ww = w * calc.max(v, 0.6) / calc.max(total, 100)
          draw.rect((x0 + cur, y - 0.36), (x0 + cur + ww, y + 0.1), fill: cols.at(k - 1), stroke: none)
          if v >= 3 { draw.content((x0 + cur + ww / 2, y - 0.13), text(size: 5.4pt, fill: white, str(v) + "%"), anchor: "center") }
          cur += ww
        }
      }
    }
    // 图例（两行，避免重叠）
    for (i, n) in names.enumerate() {
      let row = calc.floor(i / 3)
      let col = calc.rem(i, 3)
      let lx = 0.2 + col * 2.1
      let ly = 0.72 - row * 0.30
      draw.rect((lx, ly - 0.02), (lx + 0.26, ly + 0.20), fill: cols.at(i), stroke: none)
      draw.content((lx + 0.34, ly + 0.09), text(size: 6.2pt, n), anchor: "west")
    }
    draw.line((x0, 5.80), (x0 + w, 5.80), stroke: 0.4pt)
    draw.line((x0, 1.06), (x0 + w, 1.06), stroke: 0.4pt)
  }))
})

已是初步分析（图 1 与图 2）就显现一个事实：问题不仅在于数字人文纯粹是英语的（无一例外，被引来源最广泛语言是英语），还在于英语者很少引用英语以外语言的来源。也有趣的是各期刊作者所属机构信息（图 3 与表 2）：总体而言，英语—美国期刊似乎对研究者更有吸引力，英语机构作者很少在国家或地方期刊发表。只有 DM 反映各国之间较好平衡：25% 作者在美国机构工作，12% 在英国，37% 在法国，5% 在德国（表 2）。关于所属国家全球数据（所有期刊共 756 个机构）确认大多数研究者在英美机构工作：美国、英国、加拿大、爱尔兰与澳大利亚占所属机构的 62%（图 3）。最后，作者参考语言与其来源比较（图 4）确认走向实质单语主义的趋势。

#figcetz(2, [每种选定语言的来源占所有被引来源的百分比（16,454 条）。], {
  scale(x: 135%, y: 135%, reflow: true, canvas(length: 1cm, {
    let data = (("英语", 85.96), ("西班牙语", 6.27), ("德语", 3.92), ("意大利语", 2.16), ("法语", 1.33), ("其他", 0.36))
    let x0 = 1.65; let w = 6.3
    for (i, d) in data.enumerate() {
      let y = 4.0 - i * 0.60
      draw.content((0.1, y - 0.10), text(size: 7.0pt, d.at(0)), anchor: "west")
      let bw = w * d.at(1) / 100
      draw.rect((x0, y - 0.34), (x0 + bw, y + 0.1), fill: rgb("#4a90d9"), stroke: none)
      draw.content((x0 + bw + 0.10, y - 0.10), text(size: 6.0pt, str(d.at(1)) + "%"), anchor: "west")
    }
    draw.line((x0, 0.35), (x0, 4.2), stroke: 0.4pt)
    draw.line((x0, 0.35), (x0 + w, 0.35), stroke: 0.4pt)
    for t in range(0, 6).map(t => t * 20) {
      let x = x0 + w * t / 100
      draw.line((x, 0.35), (x, 4.2), stroke: (paint: luma(190), thickness: 0.25pt))
      draw.content((x, 0.16), text(size: 5.2pt, str(t) + "%"), anchor: "center")
    }
  }))
})

#tableblock(2, [作者机构所属。], table(
  columns: 9,
  align: (left, right, right, right, right, right, right, right, right),
  stroke: 0.4pt + luma(170),
  table.header(
    [期刊], [美国], [英国], [加拿大], [法国], [意大利], [西班牙], [德国], [机构总数],
  ),
  [DHQ], [186/69%], [17/6%], [24/9%], [2/1%], [2/1%], [1/1%], [5/2%], [270],
  [JCP], [2/2%], [4/5%], [1], [—], [2/2%], [—], [66/69%], [96],
  [IU], [5/6%], [5/6%], [1/1%], [—], [76/88%], [—], [—], [86],
  [DSCN], [59/36%], [25/15%], [78/48%], [—], [—], [—], [—], [163],
  [CA], [13/14%], [4/4%], [2（—）], [—], [—], [3/3%], [63/69%], [91],
  [DM], [14/25%], [7/12%], [2/4%], [21/37%], [1/2%], [1/2%], [2/4%], [57],
  [LLC/DSH], [91/22%], [84/20%], [34/8%], [1/0.2%], [10/2%], [14/3%], [46/11%], [421],
))

#figcetz(3, [作者机构所属百分比，按国家分布。某些国家如意大利似过度代表，因为期刊 IU 中出现机构数远高于其他。此外，英国百分比较低，但其机构在所有期刊中分布更好。], {
  canvas(length: 1cm, {
    let data = (
      ("美国", 31.08), ("英国", 12.40), ("加拿大", 11.81), ("德国", 9.79), ("意大利", 7.99),
      ("西班牙", 6.48), ("荷兰", 3.17), ("法国", 2.60), ("日本", 2.25), ("芬兰", 1.75),
      ("瑞士", 1.59), ("奥地利", 1.45), ("澳大利亚", 1.32), ("瑞典", 1.06), ("其他", 7.26),
    )
    let x0 = 1.55; let w = 6.2
    for (i, d) in data.enumerate() {
      let y = 8.0 - i * 0.50
      draw.content((0.1, y - 0.08), text(size: 6.0pt, d.at(0)), anchor: "west")
      let bw = w * d.at(1) / 35
      draw.rect((x0, y - 0.30), (x0 + bw, y + 0.08), fill: rgb("#4a90d9"), stroke: none)
      draw.content((x0 + bw + 0.08, y - 0.08), text(size: 5.4pt, str(d.at(1)) + "%"), anchor: "west")
    }
    draw.line((x0, 0.25), (x0, 8.15), stroke: 0.4pt)
    draw.line((x0, 0.25), (x0 + w, 0.25), stroke: 0.4pt)
  })
})

#figcetz(4, [作者语言来源区域（仅选定语言）与来源语言比较。作者语言区域收集自维基百科、个人页面、社交媒体等各种来源。], {
  canvas(length: 1cm, {
    let langs = ("英语", "法语", "西班牙语", "德语", "意大利语")
    let authors = (80, 4, 7, 6, 3)
    let sources = (84, 3, 6, 5, 3)
    let x0 = 1.15; let w = 8.2; let cw = w / langs.len()
    let colA = rgb("#6d6d6d"); let colS = rgb("#c9c9c9")
    for (i, l) in langs.enumerate() {
      let x = x0 + i * cw
      let ha = 3.2 * authors.at(i) / 90
      let hs = 3.2 * sources.at(i) / 90
      draw.rect((x + 0.30, 0.65), (x + 0.75, 0.65 + ha), fill: colA, stroke: none)
      draw.rect((x + 0.88, 0.65), (x + 1.33, 0.65 + hs), fill: colS, stroke: none)
      draw.content((x + 0.525, 0.65 + ha + 0.14), text(size: 5.0pt, str(authors.at(i)) + "%"), anchor: "center")
      draw.content((x + 1.105, 0.65 + hs + 0.14), text(size: 5.0pt, str(sources.at(i)) + "%"), anchor: "center")
      draw.content((x + 0.82, 0.38), text(size: 6.0pt, l), anchor: "center")
    }
    for t in (0, 20, 40, 60, 80, 90) {
      let y = 0.65 + 3.2 * t / 90
      draw.line((x0, y), (x0 + w, y), stroke: (paint: luma(195), thickness: 0.25pt))
      draw.content((x0 - 0.12, y - 0.10), text(size: 5.0pt, str(t) + "%"), anchor: "east")
    }
    // 图例
    draw.rect((2.35, 4.62), (2.60, 4.84), fill: colA, stroke: none)
    draw.content((2.68, 4.69), text(size: 6.0pt, "作者的语言区域"), anchor: "west")
    draw.rect((4.85, 4.62), (5.10, 4.84), fill: colS, stroke: none)
    draw.content((5.18, 4.69), text(size: 6.0pt, "来源语言"), anchor: "west")
  })
})

自然，此处展示的数据反映初步选择；未来希望扩展研究并使某些参数标准化（条目数、出版年份等）。例如我们知道，即便对非英语母语者，用英语发表、引用翻译经典或寻找所用来源的英译已成常见实践。这种实践（实际上最终强化单语习惯）可能边缘性偏向数据样本。然而百分比仍如此清楚，很难不使人怀疑英语语境中所做研究的开放性与范围。因此这也倾向于戳破某些期刊及其相关组织与研究中心国际主义的神话。相反，我们发现，期刊越地方，对“外面”世界的关注程度越高。这似乎支持在多样性与生物文化变异领域已观察到的观念：#footnote[Tatsuya Amano et al., “Global Distribution and Drivers of Language Extinction Risk,” *Proceedings of the Royal Society B* 281, no. 1793 (October 22, 2014); Luisa Maffi and Ellen Woodley, eds., *Biocultural Diversity Conservation: A Global Sourcebook* (Washington, DC and London: Earthscan, 2010).] 边缘比“中心”有更大多样性。也就是说，它表明由霸权代码引导的标准化、国际化与全球化过程，是可用知识贫困化的潜在因素。风险在于，除了不促进各语言文化区域之间的交流与影响，把英语用作研究语言也不保证观念流动。#footnote[Phillipson, *Linguistic Imperialism*, 176–77. 关于美国单语主义的政治文化含义与效果，见 Robert B. Kaplan 的重要研究（“Multilingualism vs. Monolingualism: The View from the USA and Its Interaction with Language Issues around the World,” *Current Issues in Language Planning* 16, nos. 1–2 [2015]: 149–62）。] 总之，正如安东尼·格拉夫顿在脚注中观察，#footnote[Anthony Grafton, *The Footnote: A Curious History* (London: Faber and Faber, 2000).] 如果参考文献代表研究者与共同体及其探究对象的“对话”，那么我们必须结论：许多英语同事似乎困于永恒的地理语言当下。

#sec([结论与提议])

尽管上述数据不令人鼓舞，必须说数字人文共同体近年来对联合科学社群的多样性更加关注与开放。相应地，已有非常显著倡议，最引人注目的是数字人文组织联盟（ADHO）治理结构变更提议。据最新讨论，#footnote[写作时在线可得的最新文件可追溯至 2018 年 4 月：http://change.adho.org/proposed-governance-scenarios/。] 新结构将允许全球团体与协会按三层模型加入伞形组织：成员组织（CO，提供资金并决策）、准成员组织（“与 ADHO 结盟”）与附属组织（“与 ADHO 目标相容”）。#footnote[ADHO, “ADHO Governance Proposals,” http://www.adho.org/administration/steering/adho-governance-proposals.] 该组织历史上首次，来自全球南方的数字人文协会墨西哥数字人文网络（Red de Humanidades Digitales）作为 CO 加入 ADHO。这当然是强烈而鼓舞的信号，但似乎过早判断这一在场将对整个数字人文领域历史文化、语言与认识论不平等产生何种影响。ADHO 拟议财务模型仍基于收入，即对《Digital Scholarship in the Humanities》（DSH）期刊订阅：“两种情景都基于如下原则：ADHO 层面活动尽可能由机构和联盟订阅期刊所得收入支持。”#footnote[同上。] 事实上，DSH 作为付费墙期刊，在南方机构（包括许多南欧机构）大多不可及且负担不起，其存在是基于关键资源获取平等原则创建真正草根联合体的主要障碍。一个把“支持并鼓励地方与全球文化及语言多样性”列为“关键战略驱动”的数字人文组织，却把自身存在联系于一种昂贵单语出版物——它使非英语研究几乎不可见——似乎悖论，且对世界许多同事不可接受。#footnote[同上。] 用莱斯利·陈的话说，这种做法是所有形式“知识生产与流通中的认识论不公正”的根源。#footnote[Chan and Vega, “Open Access.”] 因此，尽管无疑许多拟议结构变化将扩展 ADHO 地缘政治触达，它们不会自动转化为更多样、平等、民主的共同体。主要问题仍在：ADHO 结构是金字塔式的，基于成员与组织之间地位不平等（文化、认识论、语言、政治、经济等）。

开始限制数字人文中单语主义与族群中心主义损害的唯一方式，是实施行动计划，采纳一种来自边缘的“边界思考”，#footnote[Mignolo, *Local Histories/Global Designs*.] 边缘往往手段较少，但创新自由更大。因此，边缘彼此交谈、促进南南对话关于理论模型与实践共享解决方案至关重要。正如奥克塔维奥·库莱斯讨论发展中国家数字出版模式时指出：

#bq[
某些南方国家为克服内容发行问题而实施的电子解决方案，也可作为其他国家的模型，从而促进南南知识与技术转移……迟早，这些国家必须问自己需要建设何种数字出版高速公路，它们将面对两个非常不同选项：a）资助安装北方设计的平台；b）根据地方作者、读者与创业者的具体需求、期待与潜力投资。#footnote[Octavio Kulesz, *La edición digital en los países en desarrollo* (Paris: Alianza Internacional de Editores Independientes — Prince Claus Fund for Culture and Development, 2011).]
]

然而，还必须确立原则：英语单语主义成本不能完全由非英语者承担。下述建议实施成本不应太高，更重要的是，不放弃把英语作为通用语：

1. 把“多中心标准”概念应用于数字人文出版物中的英语，#footnote[Edgar W. Schneider, “Asian Englishes — Into the Future: A Bird’s Eye View,” *Asian Englishes* 16, no. 3 (2014): 249–56.] 以缓解集中政策（作者与编辑大多来自美国、英国及其前殖民地）对表达多样性与地方文化的负面影响。#footnote[正如施耐德谈论“亚洲英语”时说，英语的地方变体反映使用者的多元文化丰富性，而且无论如何今天“标准英语”的定义成问题（同上，254）。]
2. 发展若干形式“语言税”，以抵消非英语者的劣势或排斥程度。
3. 创建一个去中心化、联邦式组织，代表世界各大地缘政治与语言区域，由“一组织或一国家等于一票”规则治理。该联邦创始原则应是多语主义与文化多样性（见《世界文化多样性宣言》《欧洲语言政策维也纳宣言》等）。
4. 创建多语、免费获取期刊（可研究给文章、评论、书评等加注并翻译成其他语言的可能性）。
5. 考虑改变出版后实践的可能性。#footnote[Hilda Bastian, “A Stronger Post-Publication Culture Is Needed for Better Science,” *PLOS Medicine* (December 30, 2014), https://journals.plos.org/plosmedicine/article?id=10.1371/journal.pmed.1001772.] 这将意味着补充、或在某些案例（如年轻研究者文章）替代同行评审过程，先进行快速编辑评估，然后允许读者与评审者更详细评论和加注作品。作者随后可把这些修订纳入文本。#footnote[关于数字人文同行评审新进路，见 Roopika Risam 的分析与提议（“Rethinking Peer Review in the Age of Digital Humanities,” *Ada: A Journal of Gender, New Media, and Technology* 4 [2014]）。]
6. 把与组织或其各种倡议及出版物相关的网站、材料与资源翻译成多种语言。
7. 创建开放获取文本集，呼吁英语社群承担来自边缘或弱势地区研究的翻译与流通。
8. 把数字再现与编码问题联系到技术选择、标准，从而联系到文化与语言问题。
9. 作为迄今所提议的结果，我们必须从方法上区分地缘政治与领域会议，允许可能性（如 THATCamps 那样）在不同时间组织基础活动，没有强制格式、语言、方法论等，以维持组织作为联邦的地位。

这些提议可归入应用于科学研究阐释、写作与出版领域的“文化例外”概念。“文化例外”是 1980 年代创造的表达，描述欧盟——尤其作为法国倡议——为保护自身文化产业免受美国扩张而实施的一套政治与商业策略。#footnote[“例外主义者相信，世界文化市场是虚假竞争的，实际上它由跨国公司与美国文化保护主义主导（文化产品进口不到全球电影生产 1%。他们把电影视为艺术、文化遗产，而非简单娱乐产业”（Sergio Foà and Walter Santagata, “Eccezione culturale e diversità culturale. Il potere culturale delle organizzazioni centralizzate e decentralizzate,” *Aedon: Rivista di arti e diritto online* 2 [2004]）。关于美国对大众文化世界市场霸权的总体讨论，见 Frédéric Martel, *Mainstream. Enquête sur cette culture qui plaît à tout le monde* (Paris: Flammarion, 2010)。] 尽管文化例外数年前出现，它在概念上是 2001 年 11 月巴黎签署的联合国教科文组织《世界文化多样性宣言》的分支。第一条说：

#bq[
文化在不同时间与空间采取多样形式。这种多样性体现在构成人类的群体与社会身份的独特性与多元性中。作为交流、创新与创造力来源，文化多样性对人类之必要，正如生物多样性对自然之必要。在这个意义上，它是人类共同遗产，应为当代与后代利益被承认与确认。#footnote[UNESCO, “UNESCO Universal Declaration on Cultural Diversity,” November 2, 2001, http://portal.unesco.org/en/ev.php-URL_ID=13179&URL_DO=DO_TOPIC&URL_SECTION=201.html.]
]

另一方面，第九条说各国有责任为“通过文化产业使多样化文化产品与服务高效流通”创造必要条件。在一些法律专家看来，文化例外因此不仅保护传统上在市场运作的部门（电影、电视、音乐），也保护按定义被排除的文化遗产领域（仪式、信仰、民俗等）。#footnote[参 Foà and Santagata, “Eccezione culturale e diversità culturale,” 3.1.] 最后，有对多语主义保存的明确提及（第六条）。尽管宣言不涵盖科学与发明产品——它们落入专利与版权的法律丛林——它可为塑造更具文化与语言包容性的数字人文形式提供可行基础。此外，在上述第（1）点上，存在制度代表与语言霸权相交的案例。美国革命关键口号之一是“无代表不纳税”。如果无法避免英语领域，那么我们可以反转口号：“向过度代表征税”。对抗垄断有两种方式：要么退出垄断——就英语而言不可能——要么向竞争者让步。如果所有语言文化应处于同一水平，且我们都同意必须避免多样性灭绝，那么向规范中心与组织征收适度、象征性可变的“贡赋”，将是少数可行选项之一。

许多实际解决方案可能，且不必屈从限制任何人自由的政策。几年前我提出一个可轻松在会议实施的提议：

#bq[
你认为会议中最宝贵的东西之一是什么？我的回答是：时间。作为非母语者，我们都经历过听母语者光速演讲的挫败，而我们的演讲用两倍（或更多）时间传达一半观念。那么，如果非母语者应其请求获得固定额外时间（比如 5 分钟？），由在其前后发言的母语者承担代价，如何？我知道实施这样的规则不容易，起初也可能造成混乱。此外，许多人会认为这对母语者“不公平”，更不用说处理边界案例的问题（双语者应如何对待？）等。但所有这些障碍不应阻止我们认真反思核心问题：语言优势是一种间接歧视形式，导致机会不平等并最终文化同质化。#footnote[Domenico Fiormonte, “Dreaming of Multiculturalism at DH2014,” *Infolet*, July 7, 2014, http://infolet.it/2014/07/07/dreaming-of-multiculturalism-at-DH2014/.]
]

基于三层递减决策权的 ADHO 新三方结构，是政治学中通常所称“代表不平等”的根源。类似组织与联盟的行为令人想起在世最伟大法学家之一马尔蒂·科斯肯涅米批评国际法实践时所写：“普遍性似乎仍是进步思想必要部分——但它也暗示一种帝国主义身份逻辑：我会接受你，但只在我可以按我思考自己的方式思考你的条件下。”#footnote[M. Koskenniemi, *The Gentle Civilizer of Nations: The Rise and Fall of International Law 1870–1960* (Cambridge: Cambridge University Press, 2004), 515.] 回到代表—语言—代码三元组，大多数数字人文资源与工具仍是由英语者牢牢控制的领土：ADHO 网站、Humanist 邮件列表、或多或少赞助的专著（如 Companion 系列），以及如我们所见大多数数字人文学术期刊。更不用说软件、语言与上述“标准”（如 TEI XML），它们事实上把特定概念形式（就 TEI XML 而言是“内容对象有序等级”或 OHCO 模型）强加于我们文化遗产的编码，不管其原初认识论模型。#footnote[“然而，一个文件，无论是 TEI XML 还是任何格式，其互操作性程度取决于其编码的标准程度。但文本，尤其文学与前现代文本，是最不能标准化的”（Paolo Monella, “Forme del testo digitale,” in *Filologia Digitale. Problemi e Prospettive*, ed. Raul Mordenti [Rome: Bardi Edizioni, 2017], 145）。] 杰弗里·鲍克与苏珊·利·斯塔尔表明，标准（“信息结构”）具有强烈象征性质，甚至超过其物质性质；标准控制是经济生活中心特征。#footnote[Geoffrey Y. Bowker and Susan Leigh Star, *Sorting Things Out: Classification and Its Consequences* (Cambridge: MIT Press, 1999).] 经典例子是时间：格林尼治子午线（1884）是法国与英国政治经济战斗的结果：最终英国赢了，设法把世界中心放在自己的地方时空。#footnote[Stephen Kern, *The Culture of Time and Space, 1880–1918: With a New Preface* (Cambridge: Harvard University Press, 2003), 13–16.] 但这与美国媒体帝国行使的“代码霸权”相比不算什么。亚马逊、英特尔、脸书、奈飞、谷歌、微软、苹果、IBM、Adobe 与 IQVIA 构成 Unicode 联盟董事会，处理世界所有语言的编码。甚至没有一个反映“文化”或非商业利益的代表。如果这是其基础，那么对 Unicode 族群中心主义以及边缘或较少商业语言在互联网上充分代表与实施所遇困难的若干批评，就不足为奇。#footnote[Domenico Fiormonte et al., “The Politics of Code: How Digital Representations and Languages Shape Cultures,” paper presentation, ISIS Summit Vienna 2015 — The Information Society at the Crossroads, Vienna, June 3–7, 2015, http://sciforum.net/conference/isis-summit-vienna-2015/paper/2779; Perri, “Al di là della tecnologia, la scrittura”; Monella, “Scritture dimenticate.”]

问题在于数字传播协议与语言标准化的核心。正如乔治·斯坦纳在《通天塔之后》中写道：

#bq[
正在革命化知识生产、信息与投射几乎每个方面的电子传播元语言代码与算法，建立在一个潜文本、一个语言“前历史”之上，它根本上盎格鲁—美国式的（正如我们可以说天主教及其历史有 foundational 拉丁性）。计算机与数据库以盎格鲁—美国母语的“方言”喋喋不休。#footnote[George Steiner, *After Babel: Aspects of Language and Translation* (Oxford: Oxford University Press, 1998), xvii.]
]

正是这种“盎格鲁—美国世界语”，使数字知识帝国的重构达到历史上前所未有的程度与方式。所涉力量不平衡，急需重新平衡系统。我们能否继续忽略世界上正在发生的事，以及我们的选择激活——或不激活——的联系？从 Cambridge Analytica 丑闻到跨国出版商压倒性权力，从孟山都到 GAFAM 数字寡头，有一条红线把知识获取问题联系到政治代表、从捍卫本地种子到捍卫地方词语。什么语言、什么食物、什么记忆将在未来存活？谁来决定？因此，生物文化多样性问题与能源、食物、健康、技术利益等交织，科学共同体——尤其数字人文——被要求选边。

#refhead()
#refs-body[
ADHO. “ADHO Governance Proposals.” http://www.adho.org/administration/steering/adho-governance-proposals.\
Amano, Tatsuya, Brody Sandel, Heidi Eager, Edouard Bulteau, Jens-Christian Svenning, Bo Dalsgaard, Carsten Rahbek, Richard G. Davies, and William J. Sutherland. “Global Distribution and Drivers of Language Extinction Risk.” *Proceedings of the Royal Society B* 281, no. 1793 (October 22, 2014). doi: 10.1098/rspb.2014.1574.\
Bastian, Hilda. “A Stronger Post-Publication Culture Is Needed for Better Science.” *PLOS Medicine* (December 30, 2014). doi: 10.1371/journal.pmed.1001772.\
Bauman, Zygmunt, and David Lyon. *Liquid Surveillance: A Conversation*. Cambridge: Polity Press, 2013.\
Bowker, Geoffrey Y., and Susan Leigh Star. *Sorting Things Out: Classification and Its Consequences*. Cambridge: MIT Press, 1999.\
Canagarajah, A. Suresh. *A Geopolitics of Academic Writing*. Pittsburgh: University of Pittsburgh Press, 2002.\
Chandrasekhar, C.P. “Open Access vs Academic Power.” *Real-World Economics Review* 66 (January 13, 2014): 127–30. http://www.paecon.net/PAEReview/issue66/Chandrasekhar66.pdf.\
Chun, Wendy Hui Kyong. *Control and Freedom: Power and Paranoia in the Age of Fiber Optics*. Cambridge: MIT Press, 2006.\
Chun, Wendy Hui Kyong, and Lisa Marie Rhody. “Working the Digital Humanities: Uncovering Shadows between the Dark and the Light.” *differences: A Journal of Feminist Cultural Studies* 25, no. 1 (2014): 1–25. doi: 10.1215/10407391-2419985.\
Clemente Vega, Paula. “Open Access, the Global South and the Politics of Knowledge Production and Circulation: An Open Insights Interview with Leslie Chan.” *Open Library of the Humanities*, December 10, 2018. https://www.openlibhums.org/news/314/.\
Dacos, Marin. “La stratégie du sauna finlandais: Les frontières des Digital Humanities.” *Digital Studies/Le champ numérique* (2016). doi: 10.16995/dscn.41.\
Eggers, Dave. *The Circle*. New York: Alfred A. Knopf, 2013.\
Fiormonte, Domenico. “Dreaming of Multiculturalism at DH2014.” *Infolet*, July 7, 2014. http://infolet.it/2014/07/07/dreaming-of-multiculturalism-at-DH2014/.\
———. “Il testo digitale: traduzione, codifica, modelli culturali.” In *Italianisti in Spagna, ispanisti in Italia: la traduzione: Atti del Convegno Internazionale, Roma 30–31 ottobre 2007*, edited by Pina Rosa Piras, Arianna Alessandro, and Domenico Fiormonte, 271–84. Rome: Edizioni Q, 2008.\
———. “Lenguas, codigos, representación.” In *Humanidades Digitales 1: Recepción, Institucionalización y Crítica*, edited by Isabel Galina Russell, Miriam Peña Pimentel, and Ernesto Priani Saiso, 39–81. Ciudad de México: Bonilla Artigas Editores, 2018.\
———. “Lingue, codici, rappresentanza. Margini delle Digital Humanities.” In *Filologia digitale: problemi e prospettive*, 114–40. Rome: Bardi Edizioni, 2017.\
———. “¿Para cuándo los BRICS del conocimiento?” *Dixit*, August 11, 2014. http://historiadelartemalaga.uma.es/dixit/para-cuando-los-brics-del-conocimiento/.\
———. “Perché abbiamo bisogno dei BRICS della conoscenza.” *Megachip*, January 25, 2015. https://2011oraequi.blogspot.com/2015/01/cultura-e-geopolitica.html.\
———. “Quando os BRICS do conhecimento?” *HD.br*, August 29, 2014. http://hdbr.hypotheses.org/5179.\
———. “Towards a Cultural Critique of Digital Humanities.” *Historical Social Research/Historische Sozialforschung* 37, no. 3 (2012): 59–76. https://www.jstor.org/stable/41636597.\
Fiormonte, Domenico, Desmond Schmidt, Paolo Monella, and Paolo Sordi. “The Politics of Code. How Digital Representations and Languages Shape Cultures.” Paper presentation, ISIS Summit Vienna 2015 — The Information Society at the Crossroads, Vienna, June 3–7, 2015. http://sciforum.net/conference/isis-summit-vienna-2015/paper/2779.\
Fiormonte, Domenico, and Paolo Sordi. “Humanidades Digitales del Sur y GAFAM. Para una geopolítica del conocimiento digital.” *Liinc em Revista* 15, no. 1 (2019): 108–30. http://revista.ibict.br/liinc/article/view/4730/4137.\
Foà, Sergio, and Walter Santagata. “Eccezione culturale e diversità culturale. Il potere culturale delle organizzazioni centralizzate e decentralizzate.” *Aedon: Rivista di arti e diritto online* 2 (2004). https://www.rivisteweb.it/doi/10.7390/15097.\
Frath, Pierre. “‘Une grande université italienne passe au 100% anglais.’ De la bêtise comme méthode de gouvernance.” *Association des Professeurs de Langues Vivantes: Les Langues Modernes*, June 29, 2012. https://www.aplv-languesmodernes.org/spip.php?article4593.\
———. “Anthropologie de l’anglicisation de l’université et de la recherche.” *Philologica Jassyensia* 1, no. 19 (2014): 251–64. http://www.philologica-jassyensia.ro/upload/X_1_Frath.pdf.\
Fuller, Matthew. *Software Studies: A Lexicon*. Cambridge: MIT Press, 2008.\
Galina Russell, Isabel. “Geographical and Linguistic Diversity in the Digital Humanities.” *Literary and Linguistic Computing* 29, no. 3 (2014): 307–16. doi: 10.1093/llc/fqu005.\
Galloway, Alexander R. *Protocol: How Control Exists after Decentralization*. Cambridge: MIT Press, 2004.\
Gazzola, Michele. “The Linguistic Implications of Academic Performance Indicators: General Trends and Case Study.” *International Journal of the Sociology of Language* 216 (2012): 131–56. doi: 10.1515/ijsl-2012-0043.\
———. “Il falso mito dell’inglese: né democratico né redditizio.” *Corriere della Sera, La Lettura*, November 30, 2014, 5. https://lettura.corriere.it/il-falso-mito-dellinglese-ne-democratico-ne-redditizio/comment-page-5/.\
———. “Partecipazione, esclusione linguistica e traduzione: Una valutazione del regime linguistico dell’Unione europea.” *Studi Italiani di Linguistica Teorica e Applicata* 43, no. 2 (2014): 227–264. http://www.michelegazzola.com/attachments/File/Papers/SILTA-PUB-2.pdf.\
Gellman, Barton, and Ashkan Soltani. “NSA Infiltrates Links to Yahoo, Google Data Centers Worldwide, Snowden Documents Say.” *The Washington Post*, October 30, 2013. https://www.washingtonpost.com/world/national-security/nsa-infiltrates-links-to-yahoo-google-data-centers-worldwide-snowden-documents-say/2013/10/30/e51d661e-4166-11e3-8b74-d89d714ca4dd_story.html.\
Gobo, G. “Prove (inconsapevoli) di colonizzazione linguistica. Lo strano caso del Politecnico di Milano.” 2014. https://era.ong/kadmo/prove-inconsapevoli-di-colonizzazione-linguistica-lo-strano-caso-del-politecnico-di-milano/.\
Golumbia, David. “Postcolonial Studies, Digital Humanities, and the Politics of Language.” *uncomputing*, May 31, 2013. http://www.uncomputing.org/?p=241.\
———. “Social Media as Political Control: The Facebook Study, Acxiom, & NSA.” *uncomputing*, July 1, 2014. http://www.uncomputing.org/?p=1530.\
Graham, Mark, Monica Stephens, Scott A. Hale, and Kunika Kono, eds. *Geographies of the World’s Knowledge*. London: Convoco Foundation and Oxford Internet Institute, 2011. http://www.oii.ox.ac.uk/publications/convoco_geographies_en.pdf.\
Grandjean, Martin. “Le rêve du multilinguisme dans la science: l’exemple (malheureux) du colloque \#DH2014.” *Martin Grandjean*, June 27, 2014. http://www.martingrandjean.ch/multilinguisme-dans-la-science-DH2014/.\
Grafton, Anthony. *The Footnote: A Curious History*. London: Faber and Faber, 2000.\
Grin, François. *L’enseignement des langues étrangères comme politique publique: Rapport au Haut Conseil de l’évaluation de l’école*, No. 19. Paris: Ministère de l’éducation nationale, 2005.\
———. *Language Policy Evaluation and the European Charter for Regional or Minority Languages*. Basingstoke: Palgrave Macmillan, 2003.\
Harrison, K.D. *When Languages Die: The Extinction of the World’s Languages and the Erosion of Human Knowledge*. Oxford: Oxford University Press, 2007.\
Inefuku, Harrison W. “Globalization, Open Access, and the Democratization of Knowledge.” *EducauseReview*, July 3, 2017. http://er.educause.edu/articles/2017/7/globalization-open-access-and-the-democratization-of-knowledge.\
Ivanov, Vjačeslav V., Jurij M. Lotman, Aleksandr M. Piatigorskij, Vladimir N. Toporov, and Boris A. Uspenskij. “Tesi per un’analisi semiotica della cultura.” In *Tesi per una semiotica delle culture*, edited and translated by J.M. Lotman, 105–47. Rome: Meltemi, 2006.\
Kaplan, Robert B. “Multilingualism vs. Monolingualism: The View from the USA and Its Interaction with Language Issues around the World.” *Current Issues in Language Planning* 16, nos. 1–2 (2015): 149–62. doi: 10.1080/14664208.2014.947016.\
Kern, Stephen. *The Culture of Time and Space, 1880–1918: With a New Preface*. Cambridge: Harvard University Press, 2003.\
Kiefer, Ferenc. “ERIH’s Role in the Evaluation of Research Achievements in the Humanities.” In *New Publication Cultures in the Humanities: Exploring the Paradigm Shift*, edited by P. Dávidházi, 173–82. Amsterdam: Amsterdam University Press, 2014.\
Kiriya, Ilya. “Les études médiatiques dans les BRICS contre les bases de données occidentales: critique de la domination académique anglophone.” *Hermès. La Revue* 79, no. 3 (2017): 71–77. https://www.cairn.info/revue-hermes-la-revue-2017-3-page-71.htm.\
Kirschenbaum, Matthew G. *Mechanisms: New Media and the Forensic Imagination*. Cambridge: MIT Press, 2008.\
Kittler, Friedrich. “Code (or, How You Can Write Something Differently).” In *Software Studies: A Lexicon*, edited by Matthew Fuller, 40–47. Cambridge: MIT Press, 2008.\
Kontra, Miklós, Robert Phillipson, Tove Skutnabb-Kangas, and Tibor Várady, eds. *Language: A Right and a Resource: Approaching Linguistic Human Rights*. Budapest: Central European University Press, 1999.\
Kornai, András. “Digital Language Death.” *PLOS ONE* 8, no. 10 (2013): e77056. doi: 10.1371/journal.pone.0077056.\
Koskenniemi, M. *The Gentle Civilizer of Nations: The Rise and Fall of International Law 1870–1960*. Cambridge: Cambridge University Press, 2004.\
Kulesz, Octavio. *La edición digital en los países en desarrollo*. Paris: Alianza Internacional de Editores Independientes — Prince Claus Fund for Culture and Development, 2011.\
Larivière, Vincent, and Nadine Desrochers. “Langues et diffusion de la recherche: le cas des sciences humaines et sociales.” *Découvrir. Le magazine de l’Acfas*, November 2015. http://www.acfas.ca/publications/decouvrir/2015/11/langues-diffusion-recherche-cas-sciences-humaines-sociales.\
*Limes: Rivista Italiana di Geopolitica* 10: “La rete a stelle e strisce” (July 2018).\
Kovács, Gergely. *Economic Aspects of Language Inequality in the European Union*. College for Modern Business Studies, Tatabánya, Hungary, 2007. http://www.ekolingvo.com/Eco_languages.pdf.\
Maffi, Luisa, ed. *On Biocultural Diversity: Linking Language, Knowledge, and the Environment*. Washington, DC: Smithsonian Institution Press, 2001.\
Maffi, Luisa, and Ellen Woodley, eds. *Biocultural Diversity Conservation: A Global Sourcebook*. Washington, DC and London: Earthscan, 2010.\
Manovich, Lev. *Software Takes Command: Extending the Language of New Media*. London: Bloomsbury Publishing, 2013.\
Maraschio, Nicoletta, and Domenico De Martino, eds. *Fuori l’italiano dall’università? Inglese, internazionalizzazione, politica linguistica*. Rome and Bari: Accademia della Crusca–Laterza, 2012.\
Martel, Frédéric. *Mainstream. Enquête sur cette culture qui plaît à tout le monde*. Paris: Flammarion, 2010.\
Mignolo, Walter. *The Darker Side of Western Modernity*. Durham: Duke University Press Books, 2011.\
———. *Local Histories/Global Designs: Coloniality, Subaltern Knowledges, and Border Thinking*. Princeton: Princeton University Press, 2012.\
Monella, Paolo. “Scritture dimenticate, scritture colonizzate: sistemi grafici e codifiche digitali.” Paper presentation, Ricerca scientifica, monopoli della conoscenza e Digital Humanities. Prospettive critiche dall’Europa del Sud, Rome, Italy, 24–25 October 2018. Università Roma Tre. http://www1.unipa.it/paolo.monella/scritture2018/.\
———. “Forme del testo digitale.” In *Filologia Digitale. Problemi e Prospettive*, edited by Raul Mordenti, 143–61. Rome: Bardi Edizioni, 2017.\
Ngũgĩ wa Thiong’o. *Decolonising the Mind: The Politics of Language in African Literature*. Harare: Zimbabwe Publishing House, 1994.\
Noble, Safiya Umoja. *Algorithms of Oppression: How Search Engines Reinforce Racism*. New York: New York University Press, 2018.\
Ortega, Élika. “Local and International Scalability in DH.” *Élika Ortega*, July 2, 2014. https://elikaortegadotnet.wordpress.com/2014/07/02/scalability/.\
Perri, Antonio. “Al di là della tecnologia, la scrittura. Il caso Unicode.” *Annali dell’Università degli Studi Suor Orsola Benincasa* II (2009): 725–48.\
Phillipson, Robert. *English-only Europe? Language Policy Challenges*. London: Routledge, 2003.\
———. *Linguistic Imperialism*. Oxford: Oxford University Press, 1992.\
———. *Linguistic Imperialism Continued*. New York and London: Routledge, 2009.\
———. “Realities and Myths of Linguistic Imperialism.” *Journal of Multilingual and Multicultural Development* 18, no. 3 (1997): 238–48. doi: 10.1080/01434639708666317.\
Pino-Díaz, José, and Domenico Fiormonte. “La geopolítica de las humanidades digitales: un caso de estudio de DH2017 Montreal.” Poster presentation, DH2018. Puentes-Bridges, Mexico City, June 26–29, 2018. https://dh2018.adho.org/la-geopolitica-de-las-humanidades-digitales-un-caso-de-estudio-de-dh2017-montreal/.\
———. “Aportaciones al conocimiento de la colaboración internacional en Humanidades Digitales según Scopus. Un estudio de Science Mapping Analysis.” Paper presentation, III Congreso Internacional: Humanidades Digitales. La Cultura de los Datos, Universidad de Rosario, Santa Fe, November 7–9, 2018. https://rephip.unr.edu.ar/handle/2133/13468.\
Risam, Roopika. “Rethinking Peer Review in the Age of Digital Humanities.” *Ada: A Journal of Gender, New Media, and Technology* 4 (2014). https://adanewmedia.org/2014/04/issue4-risam/.\
Rodotà, Stefano. *Il mondo nella rete. Quali i diritti, quali i vincoli*. Rome and Bari: Laterza, 2014.\
Romero Frías, Esteban, and Salvador Del-Barrio-García. “Una visión de las Humanidades Digitales a través de sus centros.” *El profesional de la Información* 23, no. 5 (September–October 2014): 485–92. http://www.elprofesionaldelainformacion.com/contenidos/2014/sept/05.html.\
Santos, Boaventura de Sousa, ed. *Another Knowledge Is Possible: Beyond Northern Epistemologies*. London: Verso, 2008.\
———. *Descolonizar el saber, reinventar el poder*. Montevideo: Extensión, Universidad de la República-Ediciones Trilce, 2010.\
Santos, Boaventura de Sousa, João Arriscado Nunes, and Maria Paula Meneses. “Introduction: Opening up the Canon of Knowledge and Recognition of Difference.” In *Another Knowledge Is Possible: Beyond Northern Epistemologies*, edited by Boaventura de Sousa Santos, xix–xv. London: Verso, 2008.\
Schneider, Edgar W. “Asian Englishes — Into the Future: A Bird’s Eye View.” *Asian Englishes* 16, no. 3 (2014): 249–56. doi: 10.1080/21639159.2014.949439.\
Smith, Linda Tuhiwai. *Decolonizing Methodologies: Research and Indigenous Peoples*. London: Zed Books, 2013.\
Steiner, George. *After Babel: Aspects of Language and Translation*. Oxford: Oxford University Press, 1998.\
Terralingua. “Linguistic Diversity.” https://terralingua.org/our-work/linguistic-diversity/.\
UNESCO. “UNESCO Universal Declaration on Cultural Diversity.” November 2, 2001. http://portal.unesco.org/en/ev.php-URL_ID=13179&URL_DO=DO_TOPIC&URL_SECTION=201.html.\
Van Parijs, Philippe. *Linguistic Justice for Europe and for the World*. Oxford: Oxford University, 2011.\
Veugelers, Reinhilde. “The Challenge of China’s Rise as a Science and Technology Powerhouse.” *bruegel*, July 4, 2017. http://bruegel.org/reader/Chinas_rise_as_a_science_and_technology_powerhouse\#.\
Weingart, Scott B., and Nickoal Eichmann-Kalwara. “What’s under the Big Tent? A Study of ADHO Conference Abstracts.” *Digital Studies/Le Champ Numérique* 7, no. 1 (2017): art. 6. doi: 10.16995/dscn.284.\
Yoshiki, Mikami, and Shigeaki Kodama. “Measuring Linguistic Diversity on the Web.” In *Net.Lang: Towards the Multilingual Cyberspace*, edited by Laurent Vannini and Hervé Le Crosnier, 121–39. Caen: C&F Éditions, 2012.
]
