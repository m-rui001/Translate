#import "../template.typ": *
#import "../figures.typ": *

#chap(9, [VR-SIMI 模型与精神科模拟中的 360° 视频教学])

#byline([西丽·豪冈（Siri Haugan）　埃温德·克韦尔讷（Eivind Kværnø）　约翰尼·桑达克（Johnny Sandaker）　约纳斯·朗塞特·胡斯塔（Jonas Langset Hustad）　贡纳尔·奥恩·索尔达松（Gunnar Orn Thordarson）])

#affil([西丽·豪冈、埃温德·克韦尔讷：挪威科技大学（NTNU）公共卫生与护理系，挪威特隆赫姆，siri.haugan\@ntnu.no；eivinkve\@ntnu.no；约翰尼·桑达克：挪威内陆医院信托 SIMInnlandet 模拟与创新中心，奥泰斯塔，johnny.sandaker\@sykehuset-innlandet.no；约纳斯·朗塞特·胡斯塔、贡纳尔·奥恩·索尔达松：NTNU 学习支持系，特隆赫姆，Jonas.l.hustad\@ntnu.no；gunnar.o.thordarson\@ntnu.no])

#sec([引言])

过去十年，新技术的发展变得更加明显，特别是随着笔记本电脑、平板电脑、手机等移动平台的发展，它们都能连接互联网。技术如何以及是否改善学习是两个大问题，也是许多争论的来源。在本章中，作者将探讨通过头戴式显示器（虚拟现实头显或 HMD）观看的 360° 视频如何以相似的教学法补充高逼真度模拟。360° 视频在教育中的角色尚未被清楚识别和理解，因为关于该主题的研究还很少 [1]。

自 18 世纪初黑板被引入教育以来，教育中使用的技术发展众多：投影仪、白板、计算机和平板电脑等。人们更普遍地面对新机会，使我们可以随时随地与世界上任何人互动；只需按一下按钮即可获取任何信息。这些变化迅速发生，并影响人们如何看待教与学。这对学习产生了什么影响？学生本人现在能够获取传统上由教师和教材提供的信息 [2]。

护理学学士学位必须随着新知识与新学习方法同步改变。未来的学生可能与上一代人对书籍的关系不同，但也许已经掌握了获取知识的其他方法。如今学生真正“指尖上”拥有知识世界，并面临筛选信息以判断哪些准确的挑战。今天的教师旨在开发新的教学方法，使学生能够专注于人际互动，尤其是在与患者的会面中练习专业关系技能 [3]。正是在与患者的接触中，关系技能变得明显。作者相信，以 360° 视频格式展示相关情境的视频将有益于准备进入临床环境的学生。精神卫生工作的实践可能给学生带来挑战，因为实践带来新的情境和未知的人际接触，这往往伴随对精神健康问题的错误假设 [4]。

在医疗培训中使用 VR 技术是创建培训与模拟项目时的重要补充 [5]。近年来，使用 360° 视频创建相关临床环境与培训已变得常见。自杀评估、处理暴力与威胁，以及在要求高的人际情境中训练机会等具有挑战性主题的医疗模拟训练仍然有限 [6]。该领域的研究表明，如果我们受到情感影响，会学得更好。借助 VR 眼镜，感官与情绪被激活，使学生能够以完全不同于阅读或听讲座的方式学习 [7]。护理需要创造力与良好的临床决策过程能力。为练习这一点，游戏性可以给学生带来动机并促进学习。360° 视频可以被视为一种从新情境中学习的有趣方式。“游戏”尤其具有将想象力与智力结合起来的能力，因为它充当学生按自己节奏、以自己的方式发现事物的工具 [8]。游戏化学习提高催产素水平，在情感上吸引学生，并给予他们创造性体验 [9]。

#sec([360° 视频在教育中的技术层面])

虚拟现实作为一个概念已获得不同的含义。其历史早在计算机与现代技术发明之前就已开始。20 世纪 30 年代，法国作家兼哲学家安托南·阿尔托（Antonin Artaud）在其著作《剧场及其复象》[10] 中首次使用“虚拟现实”一词，当时他试图构建身处其他空间的幻觉 [11]。美国发明家兼电影爱好者莫顿·海利希（Morton Heilig）也许是这些 VR 实验者中最著名的一位。他试验了一个名为多感官剧场的项目。在表演中，他使用三维影像，并结合气味、风和运动等物理设施。1962 年，他建造了自己愿景的原型——Sensorama 模拟器 [12]。在现代，海利希被称为虚拟现实（VR）技术之父。几年后的 1965 年，伊万·萨瑟兰（Ivan Sutherland）及其学生丹尼·科恩（Danny Cohen）等人建造了第一台可戴在头上的设备——头戴式显示器（HMD），具有头部追踪与立体眼镜。眼镜中的环境会更新，同时考虑头部位置与方向 [1]。

直到 2000 年代，分辨率更高、带运动检测的新手机与面板不断问世，新型头显也使通过 VR 头显参与模拟成为可能。这种完全的临场感常被描述为沉浸状态 [13]。过去 20 年，VR 技术在计算机游戏、汽车与飞行模拟器训练项目中进一步发展。2010 年代中期及以后，VR 作为教育研究环境以及工业、军事和建筑领域的技术获得了更多认可。沉浸式学习概念被引入，并随着 2013 年新型独立头显的出现而更易获得。在 VR 模拟中，如同常规医疗模拟中的操作技术技能训练一样，训练必须在身体安全环境中进行以防伤害，这非常重要 [14]。随着时间推移，已开发出用于培训医疗保健与工业企业中操作技术技能（TS）的项目。使用 HMD 的沉浸式 VR 模拟自 2000 年代初开始使用 [13]。如今，VR 技术已达到技术成熟点，使消费者市场和教育机构都更容易获得 [15]。

视频通过既定的电影语言讲述故事，使用观众会解读的特定线索 [16]。然而，360° 视频对大多数人来说是一种相对较新的体验；2020 年只有约 19% 的美国成年人尝试过 VR [15]。这意味着讲故事的语言在这种媒介中尚未确立，设计 360° 视频时必须考虑这一点。在非 360° 视频中，导演完全控制观众的注意力：他们应关注哪里，以及应如何体验所讲述的故事。360° 视频则不同，因为用户控制着每一刻所观看的内容。创作者需要设计一个引人投入的临床情境，通过视觉与听觉线索引导学生关注最相关的要素以进行学习 [17]。

学生缺乏 VR 经验的另一个方面是 HMD 带来的技术门槛。如果学生不知道如何根据自身需要调整它们（例如调整头带、音量与焦距），他们的体验会降低。随着更多学生尝试并学习如何充分利用，技术挫败感会随时间减少 [18]，但目前建议给新用户足够时间介绍和解释设备。

360° 视频的一大优势是制作内容可以集中分发。每个制作完成的模拟都可以数字方式分发到任何 HMD。使用同一 360° 视频的学生越多，每次制作体验的中位成本就越低。这使机构能够合作开发与制作，然后共享最终产品。对配备独立 HMD 的 VR 实验室进行维护，包括保持 HMD 可运行并更换故障设备。

#sec([虚拟现实与 360° 视频研究])

VR 用于教育目的已研究数十年 [12]，有许多令人信服的发现。然而，关于教育中 360° 视频的研究似乎仍处于早期探索阶段 [1]，也许是因为所需技术的成本直到最近才下降。本节将简要讨论两个主题的一些研究发现，以探讨使用 360° 视频如何有益于护理模拟。

首先说明 360° 视频与 VR 之间的技术差异。VR 将观看者置于虚拟的三维建模环境中，而 360° 视频的环境是使用向各个方向拍摄的特殊相机预先录制的。这意味着观看者可以像在其他 VR 体验中一样自由环顾，但移动受限，因为相机一次只能从一个位置录制；互动也受限，因为环境是预先录制的。即便如此，360° 视频常被称为 VR [12]，VR 的一些可能体验可以通过 360° 视频实现。

当研究者讨论 VR 的益处时，他们常强调其能够让参与者感觉自己真正置身于情境之中，即“临场感”的幻觉，而不是作为有距离的观察者观看情境 [12]。这种效应在许多不同的 VR 实验中都很明显。例如，参与者的虚拟身体受到某些刺激时会感到疼痛与不适 [19]；参与者对虚拟角色会像对真人一样产生人际距离的社会本能反应 [13]；也许最重要的是，参与者自己常报告虚拟临场感体验 [12]。

这种效应已被以不同方式利用，可能对护理模拟有用。潘（Pan）与斯莱特（Slater, 2011）使用 VR 模拟伦理困境，发现参与者在虚拟体验困境后，有时会作出与仅将其作为理论问题时不同的反应 [20]。克莱因史密斯（Kleinsmith）等人发现 VR 可用于虚拟患者共情训练 [21]；库克（Cook）等人得出结论，VR 可以“提供训练和许多不同剧本，帮助[医生]获得经验” [14]。虚拟体验也被证明可以减少真实体验带来的焦虑，例如在针对蜘蛛恐惧症患者的基于 VR 的暴露疗法中 [22]。

“临场感”体验还可以包括置身于另一个身体中，这开辟了全新的可能性。佩克（Peck）等人发现，仅用 12 分钟虚拟地置身于黑人身体中，就让白人参与者减少了种族偏见 [23]。安（Ahn）等人让正常视力的参与者虚拟体验不同形式的色盲，结果与对照组相比，他们对色盲者表现出更多帮助行为 [24]。VR 对于关注共情、体验与伦理的学习目标而言是一种有前景的工具。

一些韩国大学在新冠疫情期间专门测试了 VR 作为临床实践的安全替代方案用于护理教育。他们发现 VR 与传统模拟相结合能带来最佳学习结果，并强调在 VR 环节前后设置学习活动框架的重要性 [25]。

但这些发现能否迁移到 360° 视频的使用？如前所述，这些技术既有根本差异，也有相似之处。在一项关于 360° 视频研究的范围综述中，斯内尔森（Snelson）与许（Hsu）发现，在涉及 360° 视频的实验中，参与者的“临场感”体验很常见 [1]。虚拟暴露疗法使用 360° 视频也已被证明成功 [26]，这暗示在 360° 视频中暴露于有压力的护理相关情境，可能减少真实临床情境中的压力。总体而言，斯内尔森与许发现 360° 视频学习益处的混合结果，但指出“有一些迹象表明，使用 360° VR 视频学习可能更适合某些类型的学习，例如促进共情、反思或基于技能的知识，而不是事实性或概念性知识” [1]。这些类型的学习与护理模拟目标非常契合。

#sec([为精神科护理做准备])

准备进入精神科护理实践的学生必须能够接触正与抑郁、广泛焦虑问题、精神病、物质使用障碍以及可能无法自我照顾作斗争的患者 [27]。护理学生必须学会处理一个有时很复杂的领域，这需要动态方法。在精神卫生工作中，可以看到卫生专业人员如何在情感上卷入患者的困难。与患者的互动可能引发不良互动，例如拒绝、争吵、忽视和对抗。为维持专业关系，护理学生需要接纳、确认并运用沟通技能促进健康 [27]。护理学生学习各种沟通技术，例如积极倾听、肯定与探索技能。练习心智化（mentalization）——从内部看他人、从外部看自己——就是这样一种方法。心智化作为一种视角具有普遍性，可用于许多类型的患者咨询 [5]。然而，每次会面都具有复杂、独特和微妙的性质，涉及复杂而微妙的言语与非言语线索，因此很难为之做好准备 [28, 29]。模拟是一种已被用于让学生为患者互动做准备的教学方法，它使学生能够将已获得的技能与知识用于尽可能接近现实的情境中。这为学生提供了宝贵经验与知识，了解自己的反应如何影响其情境意识 [3, 4]。

护理学生接受基于知识实践的培训。这要求基于研究和经验作出评估，并促进共同决策，这需要无偏见的评估 [30]。学生必须能够以圆融的方式面对要求高的临床情境。如果学生为此进行过情感训练会更有优势，而 360° 视频提供了这一点。能够通过绘制当前知识图谱来识别知识缺乏之处很重要。如何应对这些挑战，以及如何展现能力与灵活性以将新知识与已有知识整合，是知识进步的关键先决条件 [31]。

#sec([为什么 360° 视频适合提升护理学生的精神科护理胜任力？])

模拟教学法旨在创造安全环境用于反思与学习，使学生能够将已获得的技能、知识与价值观应用于临床环境。传统上，模拟一直是学生能够结合技术性与非技术性技能（沟通、团队合作、决策与批判性思维）的场所 [32–34]。模拟利用教学法与技术相结合来实现预期学习成果，其他章节将对此进行讨论。

技能训练自 1910 年以来一直是护理教育的一部分 [34]，当时开发了第一个逼真模拟人供护士练习临床技能。那是一个没有其他功能的玩偶，可定义为低逼真度模拟器。自那以后，技术取得了飞跃。现代模拟人可以给出临床体征与症状，还能说话。这些模拟人价格昂贵，被视为高逼真度模拟器 [32, 34]。

躯体环境中的临床模拟具有模仿真实情境的独特能力，因为模拟人可以给出临床体征与症状。学生对临床体征与症状作出反应，并从干预中获得实时反馈。然而，精神科环境的性质——一两名护士面对微妙或易变的对话——使模拟人的使用极其困难 [3, 28]。模拟人缺乏提供复杂非言语线索的能力，例如面部表情、眼动与身体姿势，而这些在沟通中都很重要。精神科环境模拟中的学习成果可能涉及护理学生或护士如何应用特定精神卫生工具来评估自杀风险、抑郁或其他疾病症状。

护理是一个技能、知识与经验同专业态度和价值观共同发挥关键作用的职业。护理学生需要在 3 年时间内完成从新手到临床人员的历程。学生必须在精神运动、认知与情感领域发展技能。精神运动与认知领域可通过问题导向学习（PBL）和团队学习（TBL）等多种教学方法覆盖 [35, 36]。尽管上述以学生为中心的方法涉及精神运动与认知领域，但情感领域“仍是一片未被发现的国度” [37]。情感领域涉及学生的视角、情绪、感受与态度，学生需要理解行动与不行动的动机 [38]。

在临床生活的现实中，学生面临将已获得的临床技能与知识应用于真实情境的复杂性。尽管关于学生觉察自身感受的研究日益增多，挑战在于如何将其传递给学生 [3]。准备进入精神科临床实习的学生需要意识到护理这一部分的敏感、不可预测且有时易变的性质。通过体验某些情境，学生可能开始发展新的觉察，并更深入理解自己如何与患者互动 [33]。

在精神科环境的模拟中，可以使用演员模仿患者，为学生提供宝贵的互动与经验。然而，这要求给演员提供充分指导。演员的任务不是替学生表演，而是与学生一起表演，使他们能够达到学习成果。一些模拟中心聘用受过训练的演员，另一些则使用未经训练的其他演员。如果演员表演过火或无法理解预期学习成果，整个模拟体验可能受到影响。尽管使用 360° 视频缺乏高逼真度模拟具有的互动性，但其优点是可以通过 360° 视频控制录制与演员的质量，从而为学习成果提供一致性。很少有研究 [3, 29] 探讨这类环境中 360° 视频的使用，但这种方法有可能创造一个不受干扰的私密房间环境。这种方法提供了公开平等反思的机会，无需担心其他参与者，因为学生拥有共同的体验，尽管感受不同。此外，这与平面屏幕上的体验不同，因为参与者沉浸其中，但不受其他电子设备、噪声、光线和/或其他因素等环境干扰 [39]。

护士在精神科诊所需要的技能类型很复杂，不应简化为沟通技能。安德森（Anderson）及其同事操作化了一套有意义的促进性人际技能 [40]。这些技能被各种职业的助人者使用，被认为能激发有情绪或心理困难的人启动改变，走向更好的情绪与心理健康。促进性人际技能的核心可以定义为：助人者（即护士）能够捕捉、理解并向求助者传达广泛的人际信息。护士随后能够说服求助者采纳所提出的问题解决方案，并放弃更不适当的应对策略 [40]。人们如何学习这些技能往往基于实践与理论知识。使用 360° 视频可以实现大规模训练，它构建了一种体验性知识。

#sec([VR-360 度模型：“VR-SIMI 模型”])

VR-SIMI 是一个用于描述特定 VR 训练方法的模型，该方法由挪威内陆医院信托 SIMInnlandet 模拟与创新中心为卫生专业人员开发 [41]。SIMInnlandet 用于描述该方法特定阶段的术语是*简报*（Briefing）、*E-Motion（情绪体验）*和*复盘*（Debriefing），如图 1 所示。

VR-SIMI 模型将医疗模拟的教学原则与 360° VR 剧本相结合，使卫生专业人员暴露于相关情境并为其反思和学习做好准备。图 2 展示了学生可以练习以提高精神科护理胜任力的情境示例。VR-SIMI 涉及具身多模态学习，在同一次练习中提供理论知识、沉浸式 360° 视频体验与反思。

心理安全基于信任，有助于学生降低人际风险。这将促进下一阶段的确定性与改变意愿 [42]。心理安全可被视为一种帮助人们克服防御或学习焦虑的策略。舍因（Schein）认为，心理安全使人们能够聚焦集体目标与问题预防，而不是自我保护。我们可以从 360° 视频的使用中看到这一点：它作为一种工具，使学生能够免于防御和自我关注 [43]。

E-motion 描述学生的观看体验，指上一节讨论的“临场感” [7]。

#figcetz("1", [VR-SIMI 模型涉及的三个术语。], fig-vrsimi, width: 94%)

#figcetz("2", [学生可在精神卫生工作实践准备中练习的情境示例。], fig-situations, width: 66%)

#subsec([简报])

在 VR-SIMI 中，心理安全对训练体验非常重要。“安全房间”的基石在模拟前阶段奠定。除了通过“分享即关怀”的态度建立扁平的小组结构外，澄清期望、贴近对理论输入与学习成果的协作探索等因素也很重要。友好地培育多样性在 VR-SIMI 中很重要，以确保参与者的心理安全。维持心理与身体安全的学习环境对学生体验至关重要。因此，体验剧本的参与者人数不应超过十名学生。这使所有学生都能积极参与复盘，并可能减少对暴露感的恐惧。在 VR-SIMI 体验的试点阶段，一些学生出现头晕与恶心，可能导致跌倒。学生表示，坐在带有扶手且可旋转的办公椅（例如电竞椅）上时感觉更安全。简报阶段通过呈现模型、技术、学习目标以及与学习目标相关的理论，确保理论与情绪上的热身。此外，邀请参与者分享并贡献他们从教育和工作作为卫生专业人员的知识与经验。

#subsec([E-Motion 阶段：360° VR 体验])

在这一阶段，学生戴上 HMD，如照片 1 所示。引导者进行“启动仪式”，确保设备就绪。然后引导者在所有 HMD 上同时启动剧本。尽管所有学生观看同一段录像，但体验将取决于每位参与者的个人与专业价值观以及生活经历。因此，每个参与者的主观体验可能差异很大，这为反思与学习奠定了基础。小组将这种具身体验的多样性带入反思阶段。理想情况下，引导者参与 VR 体验。

#picimg("1", [一个 VR 模拟小组在 E-Motion 阶段通过头戴式显示器进行 360° VR 体验。（照片：马里乌斯·胡塞，Marius Huse）], "figures/vr_photo.png", width: 86%)

#subsec([复盘—反思阶段])

除了对参与者与虚拟剧本相关的身体体验、想法与感受保持开放外，考虑参与者之间的多样性也很重要。同一 VR 剧本之后小组内体验与视角的多样性尤其值得关注。引导者鼓励学生在整个阶段积极参与，强调反思过程而非正确或错误答案。反思过程的重要性已在本书前面讨论。

#subsec([练习])

VR-SIMI 模型被用于一个名为“VR-SIMI Acute”的项目，其中包含四个以游戏化学习为理念的练习。小组成员以如下框架观看同一 VR 体验：

练习 1 中，工作人员致力于理解精神疾病及其如何影响自己。这一练习挑战认知，旨在增加学生对自身理解与觉察的知识。练习 2 和 3 中，参与者围绕心智化理论视角展开，探讨它如何作为改善关系技能的良好情境。

#stuquote[
  心智化是依据有意的心智状态（如感受、欲望、愿望、态度与目标）理解自己与他人的能力。它是我们社会环境中的一项基本能力：没有这种能力，我们将完全迷失在一个由复杂且不断变化的人际关系所决定的世界中，而这些关系需要高度协作与相互理解 [44, p. 366]。
]

当学生努力从外部看自己、从内部看他人时，关系胜任力将会增强，尤其是通过增强对关系性同情既复杂又重要这一点的觉察。练习 4 题为“换眼镜”，挑战学生对自身与他人角色的视角，旨在增进对他人的理解以防止误解。

#glist(
  [*练习 1：*从事精神疾病工作如何影响我们？我们如何体现他人的痛苦？],
  [*练习 2：*心智化：我们如何从外部看自己？],
  [*练习 3：*心智化：我们如何从内部看患者？我们使用哪种理解模型？],
  [*练习 4：*“换眼镜”：以科室负责人、治疗师、主任医师或新员工的身份体验虚拟情境，并在反思中运用你的新体验。],
)

#subsec([潜在的临床情境：适合作为临床实践的准备])

护士致力于在创造健康促进行为时促进希望与改变 [45]，其中包含许多关系技能，本章提到了其中一些。护理学生如何在患者互动中传递并创造共情，取决于护士的专业态度与临床经验。护理学生自然缺乏临床经验以及护士需要并希望练习的某些训练。护理学生遇到具有复杂健康挑战的患者并不罕见 [30]。VR 模拟反映精神科护理中的临床情境，并提供练习可能性。

#sec([结论])

通过寻找可用于教育机构的新方法，我们可以提升学生的视角与活跃度，使学习得以形成，尤其是临床特定领域所需的学习。360° VR 视频的潜力为与学生合作创造系统化体验学习以及游戏化情绪学习提供了灵活性。本章提供了关于 360° VR 视频实际使用、技术潜力与挑战的知识。我们还讨论了为什么这种方法适合提升护理学生在精神科诊所的胜任力。本章旨在启发在专业教育中使用 360° VR 视频，重点关注护理教育。360° 视频模拟不会取代真实情境，但可以作为补充。360° 视频模拟提供的是一种工具，使护理学生能够在相关情境中拥有更多时间，从而有助于在真实临床情境中更快、更好地作出决策。本章论证，使用 360° 视频创造了一个游戏化且安全的学习环境，促进反思与学习。VR-SIMI 模型更明确地展示了 360° VR 视频如何作为护理学生在精神科模拟中的工具。临床情境的 360° VR 模拟是一种高度沉浸式体验，给参与者一种“身临其境”的感觉，一种临场感。

#refhead()
#reflist2(
  [Snelson C, Hsu Y-C. Educational 360-degree videos in virtual reality: a scoping review of the emerging research. TechTrends. 2020;64(3):404–12. https://doi.org/10.1007/s11528-019-00474-3.],
  [Krokan A. Smart learning: how it ICT (information and communications technology) and social media are changing learning. Bergen: Fagbokforl. Vigmostad og Bjørke; 2012.],
  [Donnelly F, McLiesh P, Bessell S-A. Using 360° video to enable affective learning in nursing education. J Nurs Educ. 2020;59(7):409–12. https://doi.org/10.3928/01484834-20200617-11.],
  [Gonzalez MT, Keeping D. Mental illness: professional understanding and therapeutic approach: nursing perspective and interdisciplinary perspectives. 1. utgave. ed. Oslo: Gyldendal; 2020.],
  [Blascovich J, Bailenson J. Infinite reality: avatars, eternal life, new worlds, and the dawn of the virtual revolution. New York: William Morrow & Co; 2011.],
  [Aakhus E, Utheim E, Vandli R, Sandaker J, Juell S, Opsahl E. Safety and fidelity in electroconvulsive therapy (SAFE ECT): a novel virtual reality-based training program in electroconvulsive therapy (phase 1). J ECT. 2020;36(3):158–60. https://doi.org/10.1097/YCT.0000000000000653.],
  [Riva G, Mantovani F, Capideville CS, Preziosa A, Morganti F, Villani D, et al. Affective interactions using virtual reality: the link between presence and emotions. Cyberpsychol Behav. 2007;10(1):45–56.],
  [Roussou M. Learning by doing and learning through play: an exploration of interactivity in virtual environments for children. Comput Entertain. 2004;2(1):10. https://doi.org/10.1145/973801.973818.],
  [Stewart AL, Field TA, Echterling LG. Neuroscience and the magic of play therapy. Int J Play Ther. 2016;25(1):4–13. https://doi.org/10.1037/pla0000016.],
  [Antonin A. Theatre and its double. Alma classics. London: Alma Books; 2013.],
  [Gigante MA. 1: Virtual reality: definitions, history and applications. In: Earnshaw RA, Gigante MA, Jones H, editors. Virtual reality systems. Boston: Academic Press; 1993. p. 3–14.],
  [Slater M, Sanchez-Vives MV. Enhancing our lives with immersive virtual reality. Front Robot AI. 2016;3:74. https://doi.org/10.3389/frobt.2016.00074.],
  [Bailenson JN, Blascovich J, Beall AC, Loomis JM. Interpersonal distance in immersive virtual environments. Personal Soc Psychol Bull. 2003;29(7):819–33. https://doi.org/10.1177/0146167203029007002.],
  [Cook DA, Erwin PJ, Triola MM. Computerized virtual patients in health professions education: a systematic review and meta-analysis. Acad Med. 2010;85(10):1589–602. https://doi.org/10.1097/ACM.0b013e3181edfe13.],
  [Gilbert N. 74 virtual reality statistics you must know in 2021/2022: adoption, usage & market share. 2021. https://financesonline.com/virtual-reality-statistics/. Accessed 15 Feb 2022.],
  [Furstenau M. The Film theory reader: debates and arguments. London: Routledge; 2010.],
  [Speicher M, Rosenberg C, Degraen D, Daiber F, Krúger A. Exploring visual guidance in 360-degree videos. In: Proceedings of the 2019 ACM international conference on interactive experiences for TV and online video. Salford (Manchester): Association for Computing Machinery; 2019. p. 1–12.],
  [Appel L, Appel E, Bogler O, Wiseman M, Cohen L, Ein N, et al. Older adults with cognitive and/or physical impairments can benefit from immersive virtual reality experiences: a feasibility study. Front Med (Lausanne). 2020;6:329. https://doi.org/10.3389/fmed.2019.00329.],
  [Bergström I, Kilteni K, Slater M. First-person perspective virtual body posture influences stress: a virtual reality body ownership study. PLoS One. 2016;11(2):e0148060. https://doi.org/10.1371/journal.pone.0148060.],
  [Pan X, Slater M. Confronting a moral dilemma in virtual reality: a pilot study. In: Proceedings of HCI 2011 the 25th BCS conference on human computer interaction (HCI), human computer interaction; 2011.],
  [Kleinsmith A, Rivera-Gutierrez D, Finney G, Cendan J, Lok B. Understanding empathy training with virtual patients. Comput Hum Behav. 2015;52:151–8. https://doi.org/10.1016/j.chb.2015.05.033.],
  [Garcia-Palacios A, Hoffman H, Carlin A, Furness TA, Botella C. Virtual reality in the treatment of spider phobia: a controlled study. Behav Res Ther. 2002;40(9):983–93. https://doi.org/10.1016/S0005-7967(01)00068-7.],
  [Peck TC, Seinfeld S, Aglioti SM, Slater M. Putting yourself in the skin of a black avatar reduces implicit racial bias. Conscious Cogn. 2013;22(3):779–87. https://doi.org/10.1016/j.concog.2013.04.016.],
  [Ahn SJ, Woo SJ, Kim KE, Jo DH, Ahn J, Park KH. Optical coherence tomography morphologic grading of macular Commotio retinae and its association with anatomic and visual outcomes. Am J Ophthalmol. 2013;156(5):994–1001.e1. https://doi.org/10.1016/j.ajo.2013.06.023.],
  [Kang K-A, Kim S-J, Lee M-N, Kim M, Kim S. Comparison of learning effects of virtual reality simulation on nursing students caring for children with asthma. Int J Environ Res Public Health. 2020;17(22):8417. https://doi.org/10.3390/ijerph17228417.],
  [Stupar-Rutenfrans S, Ketelaars LEH, van Gisbergen MS. Beat the fear of public speaking: mobile 360° video virtual reality exposure training in home environment reduces public speaking anxiety. Cyberpsychol Behav Soc Netw. 2017;20(10):624–33. https://doi.org/10.1089/cyber.2017.0174.],
  [Stänicke E, Stänicke LI, Strømme H, S. SK. Clinical thinking and psychoanalysis. Oslo: Gyldendal Akademisk; 2019.],
  [Piot M-A, Dechartres A, Attoe C, Romeo M, Jollant F, Billon G, et al. Effectiveness of simulation in psychiatry for nursing students, nurses and nurse practitioners: a systematic review and meta-analysis. J Adv Nurs. 2022;78:332. https://doi.org/10.1111/jan.14986.],
  [Wan WH, Lam AHY. The effectiveness of virtual reality-based simulation in health professions education relating to mental illness: a literature review. Health (Irvine, Calif). 2019;11(6):646–60. https://doi.org/10.4236/health.2019.116054.],
  [Nortvedt MW, Nortvedt MW, Graverholt B, Jamtvedt G, Gundersen MW. Evidence-based practice! A workbook 3. utgave. ed. Oslo: Cappelen Damm akademisk; 2021.],
  [De Silva M, Howells J, Meyer M. Innovation intermediaries and collaboration: knowledge-based practices and internal value creation. Res Policy. 2018;47(1):70–87. https://doi.org/10.1016/j.respol.2017.09.011.],
  [Struksnes S, Hofmann B, Ødegården T. Patient simulation in health sciences: a practical approach. Oslo: Gyldendal akademisk; 2015.],
  [Hermanns M, Lilly ML, Crawley B. Using clinical simulation to enhance psychiatric nursing training of baccalaureate students. Clin Simul Nurs. 2011;7(2):e41–6. https://doi.org/10.1016/j.ecns.2010.05.001.],
  [Hyland JR, Hawkins MC. High-fidelity human simulation in nursing education: a review of literature and guide for implementation. Teach Learn Nurs. 2009;4(1):14–21. https://doi.org/10.1016/j.teln.2008.07.004.],
  [Dolmans D, Michaelsen L, van Merriënboer J, van der Vleuten C. Should we choose between problem-based learning and team-based learning? No, combine the best of both worlds! Med Teach. 2015;37(4):354–9. https://doi.org/10.3109/0142159X.2014.948828.],
  [Bate E, Hommes J, Duvivier R, Taylor DCM. Problem-based learning (PBL): getting the most out of your students—their roles and responsibilities: AMEE Guide No. 84. Med Teach. 2014;36(1):1–12. https://doi.org/10.3109/0142159X.2014.848269.],
  [Pierre E, Oughton J. The affective domain: undiscovered country. Coll Q. 2007;10(4):1–7.],
  [Ondrejka D. Affective teaching in nursing: connecting to feelings, values, and inner awareness. New York: Springer Publishing Company; 2014.],
  [Ma S, Steger DG, Doolittle PE, Lee AH, Griffin LE, Stewart A. Persistence of multitasking distraction following the use of smartphone-based clickers. Int J Teach Learn High Educ. 2020;32(1):64–72.],
  [Anderson T, Finkelstein JD, Horvath SA. The facilitative interpersonal skills method: difficult psychotherapy moments and appropriate therapist responsiveness. Couns Psychother Res. 2020;20(3):463–9. https://doi.org/10.1002/capr.12302.],
  [Valsø ST. Child and youth psychiatry project, recruitment, competency and development work. Hamar: South Eastern Norway Regional Health Authority; 2020. p. 20–3.],
  [Edmondson AC, Lei Z. Psychological safety: the history, renaissance, and future of an interpersonal construct. Annu Rev Organ Psych Organ Behav. 2014;1(1):23–43. https://doi.org/10.1146/annurev-orgpsych-031413-091305.],
  [Schein EH. How can organizations learn faster? The challenge of entering the green room. Sloan Manag Rev. 1993;34(2):85.],
  [Luyten P, Fonagy P. The neurobiology of mentalizing. Personal Disord. 2015;6(4):366–79.],
  [Haugan G, Rannestad T. Health promotion in the municipal health services. Oslo: Cappelen Damm; 2014.],
)
