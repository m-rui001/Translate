#import "../template.typ": *
#import "../figures.typ": *
#h1([第 9 章　低资源环境下的离线互联网远程学习])

#byline([保罗·因吉奥纳·阿迪（Paul Ingiona Adie）#footnote[保罗·因吉奥纳·阿迪：尼日利亚卡拉巴尔大学教育基础研究学院；pauladie\@unical.edu.ng。]　安东尼·埃塔·比松（Anthony Etta Bisong）#footnote[安东尼·埃塔·比松（博士）：尼日利亚卡拉巴尔大学教育基础研究学院课程与教学系教育技术组。]　奥图·迈克尔·奥布奥普（Otu Michael Obuop）#footnote[奥图·迈克尔·奥布奥普（博士）：尼日利亚乌约大学教育学院。]])

#affil([卡拉巴尔大学（University of Calabar）；乌约大学（University of Uyo）])

#abstract[
  *摘要*　离线互联网是一种专门设计的计算机系统，用于在低资源地区存储海量信息以供学习：它可以直接从存储设备检索信息，也可以通过支持 Wi-Fi 的播种设备（seeder）与接收计算机（leech-computers）共享资源，或者通过一种在联网时定期更新本地信息内容的设备来实现。离线人群面临四大类互联网采用障碍：激励、低收入与可负担性、用户能力和基础设施。离线互联网在功能上分为三大类别：完全离线系统、混合离线系统和离线服务器。离线互联网的问题包括：学习分析方面的挑战、应衡量何种学习指标、设备鸿沟、性别鸿沟、机构技术恐惧症，以及需要更强的本地技术能力。研究提出的建议包括：使离线互联网干预措施能够提供用户学习活动数据以服务于教育数据挖掘目标；内置学习分析组件以模拟用户的学业表现、记忆保持、学习者参与和自我调节学习；使用目标人群大多数已拥有的现有技术设备。妇女必须被纳入远程学习的技术干预之中，并确保她们从这类项目中获得有意义的益处；因此，学校与教育者应鼓励“自带设备”和“使用自有设备”（UYOD）倡议，作为弥合数字鸿沟的切实步骤以及利用数字素养技能的明智方式，并应努力让一些有动力的学生接触这些技术，以便在没有技术人员的情况下仍能实现有意义的解决方案。
]

#keywords[*关键词：*离线互联网；远程学习；可持续发展目标 4；低资源环境；紧急情况。]

#sec([引言])

离线互联网是一种专门设计的计算机系统，用于在低资源地区和/或紧急情况下存储海量信息以供学习：它可以直接从存储设备检索信息，也可以通过支持 Wi-Fi 的播种设备与接收计算机共享资源，或者通过一种在联网时定期更新本地信息内容的设备来实现。我们正处于“设备存储宽度”而非互联网带宽的时代；因此，非人类设备可以离线存储的相关信息量，比全球南方大部分地区和紧急情况下无法获得的互联网速度更为重要。

据斯普拉格（Sprague）等人（2014）所言，离线人群面临四大类互联网采用障碍：激励、低收入与可负担性、用户能力和基础设施。在激励方面，这一类别的障碍包括：对互联网或能为离线用户创造价值的使用场景缺乏认识；缺乏相关的（本地或本地化的）内容与服务；缺乏文化或社会接受度。这些消费者障碍的根本原因包括：内容与服务提供者在开发和本地化相关内容与服务时面临的高成本及其相关商业模式限制、某些受众的认知或兴趣较低、互联网自由有限以及信息安全问题（Sprague et al., 2014）。

第二类障碍是低收入与可负担性。在这一领域，主要障碍是离线人群中个人的低收入。为不成比例的农村人口提供互联网接入所伴随的高成本加剧了这一障碍。低收入反映了大部分离线人群的贫困经济状况，往往包括失业以及在其所在地区获得经济发展、就业和收入增长机会的需要。同时，往往缺乏相邻的基础设施（如道路和电力），从而增加了网络运营商扩展覆盖范围所面临的成本。还有其他若干因素会导致设备制造商和网络运营商的服务成本高昂，包括税费，以及在一些国家中不利的市场结构（Sprague et al., 2014）。

第三类障碍是用户能力。这一类别包括缺乏数字素养（不熟悉或不愿使用数字技术获取和使用信息）以及缺乏语言素养（读写能力不足）等障碍。此类素养障碍的根本原因往往是资源不足的教育系统（Sprague et al., 2014）。

基础设施是该类别中的第四类障碍。这一领域的障碍包括缺乏移动互联网覆盖或网络接入，以及缺乏电网电力等相邻基础设施。这些消费者障碍的根本原因包括：国际带宽接入有限；国家核心网络、回传和接入基础设施欠发达；频谱资源有限；未能有效解决宽带接入问题的国家信息通信技术（ICT）战略；以及基础设施发展资源不足（Sprague et al., 2014）。

伊巴涅斯（Ibáñez）（2020）认为，远程教育旨在将面授课程转移到远程、虚拟、远程或在线课堂。这种方法将教育视为紧急事项，并关注学生的福祉。

低资源环境是指尤其是全球南方那些被大规模贫困和大多数公民缺乏财务资源所困扰的地方。由于该地区普遍贫困，连教育系统也资金不足、资源匮乏——从合格教师不足到教材和学校基础设施缺乏，再到实验室设备简陋和图书馆寥寥无几。

紧急情况是指武装冲突或自然灾害等不可预见的情况。紧急情况会造成教育系统的重大中断。学校和学院在武装冲突中往往遭到破坏，或被用于临时安置因战争或地震、流行病、洪水或飓风等灾害而无家可归或流离失所的人；学生、教师及其家人可能作为难民到其他国家寻求安全。在长期冲突的情况下，如果政府因安全问题无法发放教师工资和/或缺乏资金，学校教育质量可能会恶化（Sinclair, 2001）。所有紧急情况的共同特征是正规教育的中断；因此，政府和非政府组织（NGOs）必须提供替代性的远程学习方式。

因此，离线互联网为成本节约且具有成本效益的远程学习挑战提供了灵丹妙药——它不需要互联网数据费用或互联网连接，并可与低资源环境和紧急情况下的现有数字设备配合使用。

#subsec([问题陈述])

世界上有 78 亿人，而全球仍有 36 亿人缺乏在线接入（Endless OS Foundation, 2022）。此外，平价互联网联盟（A4AI）的分析发现，未来十年需要额外投入 4,280 亿美元资金，才能在 2030 年前让每个人都接入高质量宽带。但是：

#glist(
  [未联网人口是否应等到 2030 年才能从数字化远程学习中受益？],
  [应如何以最佳方式向未联网人口提供相关的数字化远程学习，而不产生互联网数据费用？],
  [未联网人群如何以成本节约且具有成本效益的方式同时进行远程和数字化学习？],
  marker: "♦",
)

联合国可持续发展目标（SDG）4 是确保包容和公平的优质教育并促进所有人的终身学习机会；因此，数字鸿沟问题是违背这一人文主义目标理想的遗憾现实。此外，2019 年冠状病毒病（COVID-19）疫情加剧了全球数字鸿沟，导致超过 16 亿学生的学业中断，192 个以上国家和地区范围内的学校关闭，造成学习中断、数字学习门户获取不平等以及辍学率上升。

因此，离线互联网为成本节约且具有成本效益的远程学习挑战提供了灵丹妙药——它不需要互联网数据费用，不需要互联网连接，并可与现有数字设备配合使用。研究者意在审视这一敏感技术，并对新兴的离线互联网领域进行分类。

#subsec([研究目的])

本研究旨在透视低资源环境和紧急情况下用于数字化远程学习的离线互联网。具体而言，本章旨在：

#glist-enum(
  [考察数字鸿沟的相关因素。],
  [界定离线互联网。],
  [对离线互联网进行分类。],
  [列举离线互联网各子类别的范例。],
  [陈述离线互联网的问题。],
  [针对离线互联网使用所面临的问题提出解决方案。],
)

#sec([离线互联网的分类])

完全离线系统或“ sneaker net（鞋运网络）”是专门设计的计算机系统，通过直接从存储设备检索信息，在低资源地区和/或紧急情况下存储海量信息以供学习，例如通用串行总线（USB）闪存盘、用户识别模块（SIM）卡、安全数字（SD）卡、移动应用程序（app）、移动设备甚至计算机系统。这些主要用于个性化数字远程学习。

混合离线系统是专门设计的计算机系统，通过直接从设备或移动应用程序检索信息，在低资源地区和/或紧急情况下存储海量信息以供学习，该设备或应用在联网时定期更新本地信息内容，或为进行用户身份验证而联网。这一类别也用于个性化数字远程学习。

离线服务器、播种网络或纳米服务器是指专门设计的计算机系统，通过从存储设备直接广播或播种信息，或通过支持 Wi-Fi 的播种设备与接收计算机、智能手机或设备共享资源，在低资源地区和/或紧急情况下存储海量信息以供学习。这些主要用于学校、社区、难民营和惩教机构，以支持协作学习，同时继续收集个人用户学习活动的数据。

#subsec([完全离线系统])

#glist(
  [*Smart TxtBks* 通过将旧 SIM 卡转换为学生可用手机离线访问的“教科书”，使内容获取民主化。借助模拟技术，学生可以获取电子书，参与度更高，并摆脱携带沉重课本的负担。Smart TxtBks 非常适合传递可存储在手机 SIM 卡中并作为消息检索的“小份”（160 字符）学习内容（Smart Communications, 2022）。],
  [*Kiwix* 是一款免费软件，通过使知识可离线获取，将知识带给全世界数百万人。无论在地球何处，学习者都可以浏览维基百科、阅读古腾堡图书馆的书籍，或观看技术、娱乐与设计（TED）演讲等，即使没有互联网连接也可以（Kiwix Association, 2022）。],
  [*Two Rabbits* 是一款基于喀麦隆官方课程的互动音频节目，通过手摇 MPEG-1 音频层 3（MP3）播放器录制，包含以巴卡风格和语言表演的歌曲、故事和游戏。当最初的两年试点显示出显著成效后，他们根据经验教训加强模式，并在两年内将其扩展到二十个村庄（Two Rabbits, 2022）。],
  [*Rumie 平板电脑* 预装了根据学生年龄和课程定制的高质量教育教材、视频和游戏。Rumie 平板电脑是互动数字图书馆，成本低于普通教科书。所有学习内容均可离线使用，使每台平板电脑成为学生随时随地使用的便携式图书馆（Edshelf, 2022）。],
  [*Mavis 点读笔与点读书*：Mavis 点读书由一支数字笔（Mavis Pen）和一本专门印刷的书（Mavis Book）组成。当笔接触书中的文字或图片时，它会读出相应的音频，包括互动游戏、测验、多语言翻译等。它们是用于识字、算术、健康及其他科目（如英语自然拼读、数学、童谣和语言）的点读书（HundrED, 2022b）。],
  [*VPpendrive* 包含完整的课程视频讲座，无需互联网连接。V-Pendrive 终身有效，提供按主题、按章节的讲解、视频、练习单、测验等。V-Pendrive 展示全部内容，可在电视、笔记本电脑、平板电脑、投影仪或智能手机上观看。],
  [*Tap Tap Read* 让低识字水平的青年和成人通过简短、互动、有趣且吸引人的课程自学基本阅读技能。关于字母、自然拼读、词汇、流利度和理解力的课程帮助学生成为扎实的阅读者。下载应用后课程即可离线使用，大多数课程只需不到五分钟即可完成。友好、简洁的设计帮助学生专注于课程。它基于阅读科学课程体系。],
  [*NENA 离线电子阅读器* 已出版约 3,000 本涵盖非洲作者所涉各领域的电子书，一半为英语，一半为法语。大多数采用电子出版（ePub）和超文本标记语言（HTML）格式，可离线或在线阅读，并可在任何介质（计算机、平板电脑、智能手机、电子书阅读器）上使用。较复杂的作品采用互动便携式文档格式（PDF）。它们都提供丰富的超文本导航功能（African Union, 2020）。],
  [*Sayans 计算机* 配备教育软件，包含一系列即使在无互联网情况下也能增强研究的资源，改善信息获取和学习成果。其次，Sayans 计算机功耗低，并安装有长效电池组。它们在购买和持续使用方面都更便宜，因为耗电极少，使任何人都能获得一台计算机。这些计算机非常适合 ICT 编程，已预装编程软件和教程，因此能更好地促进科学、技术、工程和数学（STEM）学习成果（African Union, 2020）。],
  marker: "♦",
)

#subsec([混合离线系统])

#glist(
  [*Jara 应急单元* 赋能资源不足社区的儿童随时随地进行优质学习。Jara 应急单元是一种个人教育设备，使儿童无需电力、优质教室或互联网，即可学习任何语言的本地化教育内容。Jara 应急单元专为耐用性和低基础设施或无基础设施环境而设计，与电子学习平台合作提供本地定制内容，使技术可远程更新，面向数据收集（物联网，IoT）设计，并与社区共同设计（Jara, 2022）。],
  [*uLesson SD 卡* 包含应用内容，包括视频课程和测验，以及一个加密狗（一种即插即用的设备，插入智能手机或平板电脑的充电端口，使学习者能够从 SD 卡读取内容）。这两样东西使用户能够离线观看预录视频课程，而不必担心昂贵的数据流费用。然而，该套件要求保持互联网数据开启以进行身份验证过程，该过程仅消耗 0.1 兆字节（MB）的移动数据，确保 SD 卡用于其预期账户且内容未被盗版。可用科目包括高中英语、数学、物理、化学和生物，以及初中英语、数学、基础科学、商业研究和基础技术（uLesson, 2022）。],
  [*Ustad Mobile* 提供一款免费、开源的移动学习应用，使受冲突影响和边缘化的青年能够离线获取和分享教育内容。该应用专为网络连接有限而设计，几乎可在任何 Android 手机上运行，且不需要迷你服务器或 Wi-Fi 接入点（NGL Education Technology Solutions, 2022）。],
  [*Kytabu* 是一款教科书租赁移动应用，面向肯尼亚教育系统中 1180 万学生使用的课程教科书。Kytabu 旨在以低成本获取所有肯尼亚教科书的数字化版本，使教师和学生能够按页、按章或整本租用教科书，期限从一天到一周、一个月和一学期不等（African Union, 2020）。],
  marker: "♦",
)

#subsec([离线服务器])

#glist(
  [*Kolibri* 的独特之处在于，它提供可按照标准或本地需求策划的离线教育内容，同时为教育者提供教学支持。它擅长在可以创建迷你学习中心的环境中复现某些具有在线学习管理系统（LMS）功能但无互联网的工具的体验。数字内容首先从网络抓取并托管在运行于本地服务器的图书馆中。之后，课程开发者或任何其他教育者可以将内容组织进频道或策划内容列表，然后同步到安装在本地设备上的应用实例。内容随后可在无需进一步互联网连接的情况下运行，教师可以通过特殊的教师视图与学习者互动，管理班级、查看学生进度、创建练习等。通过点对点或存储设备同步内容和数据是无缝的（HundrED, 2022a）。],
  [*i-Pathways Oasis* 是一种创新解决方案，将全部 i-Pathways 课程、功能和特性通过一台独特的单一设备传递到计算机实验室环境。学生可以无线连接到该设备并访问 i-Pathways 系统和课程。学生可以完成评估，参与所有即时反馈活动，并为高中同等学力考试做准备。教师可以跟踪学生进度并提供反馈（i-Pathways, 2022）。],
  [*Internet-in-a-Box* 将世界最佳免费知识（维基百科、可汗学院、Open Street Map、电子书等）带给离线工作者，例如附近任何拥有旧智能手机、平板电脑或笔记本电脑的人。Internet-in-a-Box“学习热点”可以在世界任何地方建立，甚至可以使用太阳能供电，并使用非常多样的硬件（Internet-in-a-Box, 2022）。],
  [*Ideas Cube* 创建一个 Wi-Fi 热点，用户可以使用智能手机、平板电脑或计算机连接，以访问数千种教育、文化或培训资源。在农村地区的图书馆、学校或医务室中，Ideas Cube 以文本、视频或在线课程的形式提供内容，并允许约四十个同时连接。Ideas Cube 可在连接互联网时更新以广播新内容。随后收集数据和用户使用频率，以最好地满足他们在现场的需求。Ideas Cube 发射的 Wi-Fi 信号范围最远可达 30 米（取决于环境）。最多可有 40 名用户使用智能手机、平板电脑或计算机同时登录。电池可提供长达五小时的自主运行时间，并可使用太阳能电池板充电（LWB, 2022）。],
  [*KA Lite 离线服务器* 是一款轻量级网络应用软件，使没有互联网接入的用户能够在完全离线环境中使用可汗学院视频和练习。它将翻转课堂模式带入世界一些最偏远的地区。用户可以跟踪自己在视频和练习中的进度，教练可以登录查看学生进度，识别学生最需要帮助的领域。如果 KA Lite 能够连接互联网，它可以将使用数据同步到 KA Lite Hub——一个在线数据仓库，使项目管理员能够远程查看数据并管理离线部署的账户。KA Lite 已不再处于积极开发中（KA Lite, 2022）。],
  [*Scolaryx* 是一款教育盒子，是一个微型服务器，包含相当于 10 000 节课的离线内容。其管理相对简单，可由校长、学习者或家长完成。Scolaryx 盒子包含一张 Wi-Fi 卡，用于连接计算机并在无互联网的情况下访问教育内容。Scolaryx 迷你盒子还具有高清晰度多媒体接口（HDMI），用于课堂放映。Scolaryx 也可与手机或平板电脑配合使用，从而利用移动技术的直观性，使学习者感受到进入课堂的真实感。多样的教育资源（视频、动画、声音、测验、游戏等）为学习者提供令人振奋的学习体验（African Union, 2022）。],
  [*EDBox* 是一个纳米服务器，使学生、教师和家长无需访问互联网即可访问数万种教育内容。教师可以在课堂上使用这些数字资源。配合迷你投影仪，EDBox 可用于模拟需要呈现的困难概念，并展示或演示数学、生物、物理和化学过程的操作。该盒子还是一个可下载资源库，使学生能够获得来自发达国家的各种学科和格式的文献资源。这使学生拥有平等的知识获取机会。该设备的教学用途众多：自我培训或教师培训、课程准备、课前预习，以及为教师、家长和学生提供可通过 Wi-Fi 智能手机下载的免费教育内容（African Union, 2022）。],
  [*Kekelitheque* 是一个可通过网络平台或移动应用访问的虚拟图书馆，不一定需要互联网连接。虚拟图书馆是文本、图像和声音等数字文献的集合，经过数字化或原生数字，可远程（尤其是通过互联网）访问，提供不同的公共信息获取方式。Kekelitheque 具有若干优势：#glist([“离线”获取教育资源非常容易（无需互联网接入）；], [Kekelitheque 机柜安装简便；], [适合农村地区的图书馆；], [有效保存和分类教育资源；], [降低 Kekelitheque 的安装与维护预算（African Union, 2022）。])],
  [*RACHEL Pi* 是“偏远地区社区教育与学习热点”的缩写。RACHEL Pi 是一款便携式即插即用服务器，只需点击一次即可将整间计算机教室连接到丰富的教育内容世界。它存储开放教育网站（如维基百科、可汗学院和物理教育技术（PhET）模拟）的副本，并通过本地无线连接提供这些内容（HundrED, 2022c）。],
  [*惩教离线教育平台（COEP）* 是一个离线数字图书馆，为拘留、治疗和其他缺乏互联网接入的机构中的用户提供完整的类似互联网体验。它拥有数百万普通教育发展（GED）考试、高中、中学和高等教育资源，已在全美数十所惩教机构中使用（Amini, DiVittorio & Clarke, 2022）。],
  marker: "♦",
)

#sec([离线互联网的问题])

#glist-enum(
  [*学习分析挑战：*离线互联网使用在提供用户学习成果数据方面构成挑战，因为它们没有学习分析组件，也没有将学习者数据反馈到服务器以服务于教育数据挖掘目标的连接性。离线互联网系统无法捕捉学习者活动，只会导致项目背后的组织作出不知情的决策，因为如果离线互联网干预无法按学习者的标准进行评估，其影响就无法量化和定性。必须收集数据以全面审查教育技术干预的影响，因为研究中存在只关注教育技术积极影响的偏差。这往往意味着“无意后果被忽视或根本不予考察”。只有提供更平衡的研究结果，教育利益相关者才能更好地理解教育技术干预对边缘化学习者的实际影响（Zubairi, Kreimeia, Jefferies & Nicolai, 2021）。],
  [*衡量何种学习指标：*大多数离线互联网干预只对衡量下载数量或打开所包含文件感兴趣。很少有离线互联网干预具有学习分析组件来报告或模拟学业表现、自我调节学习、学习者参与度、所学内容保持等（Zoom, 2020; Dele-Ajayi, 2020）。],
  [*设备鸿沟：*使用并非所有目标用户拥有或大多数离线互联网干预用户负担不起的设备，只会进一步固化获取不平等，而不是减少不平等（Zoom, 2020）。如果大多数目标学习者拥有智能手机，那么使用笔记本电脑作为离线互联网干预将是浪费的，因为大多数目标用户将被排除在教育项目受益之外。],
  [*性别鸿沟：*世界各地大多数妇女没有参与技术学习（Zoom, 2020）。克朗普顿（Crompton）、奇戈纳（Chigona）、乔丹（Jordan）与迈尔斯（Myers）（2021）观察到影响获取和受益于教育技术的性别差异的多重障碍，包括社会不平等或规范以及技术限制（Cullen, Mallett & Murphy, 2019）。女孩的数字素养水平往往低于男孩（Crompton et al., 2021; Zubairi et al., 2021）。马拉拉基金会开展的一项研究发现，在 COVID-19 期间，父亲支持并协助儿子使用教育技术学习的可能性比协助女儿高 36%（Crompton et al., 2021）。],
  [*机构技术恐惧症：*在大多数中学，机构和教师抵制学生在学校使用自己的设备（Onyema, 2019）。iCampusgh 平台最初由加纳国家远程与开放学习中心（CENDLOS）于 2016 年设计，作为 iBox 上的内联网使用；iBox 是加纳开发的本地服务器，安装在学校 ICT 实验室中，其内容作为大规模 ICT 发展项目的一部分提供，资金由世界银行提供。iCampusgh/iBox 上的内容最初计划在资源较不充足的高中提供基于 ICT 的学习与教学（Cullen et al., 2019）。然而，iBox 在加纳学校采用率低的原因之一——这对高中选修科学（生物、化学和物理）的教学尤其相关——是政府、学校和家长对使用手机进行基于 ICT 的教学与学习的担忧（Addae-Kyeremeh, Cullen, Mallet & Owusu-Agyemfra, 2021）。],
  [*需要更强的本地技术能力：*尤其是对于离线服务器或纳米服务器，这一类别需要更强的本地技术能力来支持和维护服务，甚于使用基于互联网的服务时（Kukulska-Hulme et al., 2020）。],
)

#sec([结论])

本章表明，离线互联网是成本节约且具有成本效益的远程学习挑战的灵丹妙药——它不需要互联网数据费用，不需要互联网连接，并可在低资源环境和紧急情况下与现有数字设备配合使用。本章还考察了数字鸿沟的相关因素，界定了离线互联网，对离线互联网进行了分类，列举了离线互联网各子类别的一些范例，陈述了离线互联网的问题，并针对离线互联网用户所面临的问题提出了解决方案。建议旨在确保优化利用离线互联网，以实现可持续发展目标 4——包容和公平的优质教育以及所有人的终身学习，尤其是在低资源环境和紧急情况下。

#sec([建议])

#glist(
  [离线互联网提供者可以利用短消息服务（SMS）技术或物联网（IoT）技术，使离线互联网干预措施能够将用户学习活动数据提供给计算机服务器，以服务于教育数据挖掘目标。],
  [离线互联网提供者应内置学习分析组件，而不只是记录下载量。它们还应被设计用于模拟用户的学业表现、记忆保持、学习者参与和自我调节学习。],
  [政府、非政府组织和离线互联网干预提供者应使用目标人群大多数已经拥有且流行的现有技术设备，因为这样便于让大多数人（如果不是全部）加入。],
  [妇女必须被纳入技术学习干预之中，并应作出额外努力确保她们从这类项目中获得有意义的益处。],
  [学校与教育者应鼓励“自带设备”和 UYOD 倡议，作为克服数字鸿沟、机构与教学不足的切实步骤，以及利用数字素养技能的明智方式。],
  [大多数完全离线的干预不需要待命技术人员；然而，对于离线服务器，应努力让一些有动力的学生接触这些技术，以便在没有技术人员的情况下仍能实现有意义的解决方案。],
  marker: "♦",
)

#h1([参考文献])

#refs-list(
  [Addae-Kyeremeh E, Cullen J, Mallet J & Owusu-Agyemfra A. (2021). ICT-based teaching and learning in Ghana: OpenSTEM Africa. Paper presented at the Building Back Better in Education and Training Conference, Education and Development Forum (UKFIET), August 13-16.],
  [African Union. (2020). _Africa Education Innovations Handbook_. Addis Ababa, Ethiopia: African Union Commission, Department of Human Resources, Science and Technology.],
  [Amini A, DiVittorio K & Clarke W. (2022). _Corrections Offline Education Platform (COEP)_. Durham, North Carolina: WiderNet Project. https://widernet-egranary.org/?page_id=1014 [Accessed 27 April 2022].],
  [Crompton H, Chigona A, Jordan K & Myers C. (2021). _Inequalities in girls’ learning opportunities via EdTech: addressing the challenge of COVID-19_. EdTech Hub: Report 31, June 9. https://docs.edtechhub.org/lib/D6PWMC4I],
  [Cullen J, Mallet J & Murphy K. (2019). The opportunities and challenges for developing ICT-based science learning and teaching in Ghana. _Pan-Commonwealth Forum_, Edinburgh, Scotland, September 9-12.],
  [Dele-Ajayi O. (2020). _Development of a novel learning analytics dashboard to monitor and evaluate remote learning_ (Doctoral thesis, Northumbria University: Faculty of Engineering and Environment).],
  [Edshelf. (2022). _Rumie Tablet_. San Mateo, California: Edshelf. https://edshelf.com/tool/rumie-tablet [Accessed 27 April 2022].],
  [Endless OS Foundation. (2022). _The Whole World, Empowered: People + Technology for Good_. https://www.endlessos.org [Accessed 27 April 2022].],
  [HundrED. (2022a). _Kolibri_. https://hundred.org/en/innovations/kolibri#d12047a8 [Accessed 27 April 2022].],
  [HundrED. (2022b). _Mavis Talking Books_. https://hundred.org/en/innovations/mavis-talking-books#d12047a8 [Accessed 27 April 2022].],
  [HundrED. (2022c). _RACHEL (Remote Area Community Hotspot for Education and Learning)_. https://hundred.org/en/innovations/rachel-remote-area-community-hotspot-for-education-learning [Accessed 27 April 2022].],
  [Ibáñez F. (2020). _Online Education, Virtual Education, Distance Education: Differences and Characteristics_. Nuevo León, México: Institute for the Future of Education. https://observatory.tec.mx/edu-news/types-of-remote-learning [Accessed 27 April 2022].],
  [i-Pathways. (2022). _i-Pathways Oasis: Offline Education_. Illinois: Western Illinois University. https://www.i-pathways.org/public/offline.jsp [Accessed 27 April 2022].],
  [Internet-in-a-Box. (2022). _How to put the Internet in a box_. http://internet-in-a-box.org/ [Accessed 27 April 2022].],
  [Jara. (2022). _Providing quality education anytime, anywhere. The Jara Unit: an emergency education solution_. http://www.joinjara.com/ [Accessed 27 April 2022].],
  [KA Lite. (2022). _KA Lite User Manual: Introduction_. Mountain View, California: Khan Academy. https://kalite.readthedocs.io/en/latest/usermanual/intro.html [Accessed 27 April 2022].],
  [Kiwix Association. (2022). _Kiwix: The whole of human knowledge, within your reach_. https://www.kiwix.org/en/ [Accessed 27 April 2022].],
  [Kukulska-Hulme A, Beirne E, Conole G, Costello E, Coughlan T, Ferguson R, FitzGerald E, Gaved M, Herodotou C, Holmes W, Mac Lochlainn C, NicGiollamhichil M, Rienties B, Sargent J, Scanlon E, Sharples M & Whitelock D. (2020). _Innovating Pedagogy 2020: Open University Innovation Report 8_. Milton Keynes: The Open University.],
  [Libraries Without Borders (LWB). (2022). _Ideas Cube_. San Francisco, California: LWB. https://www.librarieswithoutborders.org/ideas-cube/ [Accessed 27 April 2022].],
  [NENA Society for Nature, Environment and Culture. (2022). _New African Digital Editions (NENA)_. http://nena-sen.com/en/ [Accessed 27 April 2022].],
  [NGL Education Technology Solutions. (2022). _Ustad Mobile_. https://www.ustadmobile.com/ [Accessed 27 April 2022].],
  [Onyema EM. (2019). Opportunities and challenges of the use of mobile phone technology in teaching and learning in Nigeria – a review. _International Journal of Research in Engineering and Innovation_, 3(6):352-358. https://doi.org/10.36037/IJREI.2019.3601],
  [Sinclair M. (2001). Education in emergencies. In: J Crisp, C Talbot, DB Cipollone (eds). _Learning for a future: Refugee education in developing countries_. Geneva, Switzerland: United Nations High Commissioner for Refugees. 1-84.],
  [Smart Communications, Inc. (2022). _Tools & Resources: Smart TXTBKS_. Makati, Philippines: Smart Communications. https://smart.com.ph/About/learnsmart/tools-resources/smart-txtbks [Accessed 27 April 2022].],
  [Sprague K, Grijpink F, Manyika J, Moodley L, Chappuis B, Pattabiraman K & Bughin J. (2014). _Offline and falling behind: barriers to Internet adoption_. McKinsey & Company: Our insights, September 1. http://www.mckinsey.com/industries/high-tech/our-insights/offline-and-falling-behind-barriers-to-internet-adoption [Accessed 27 April 2022].],
  [Two Rabbits. (2022). _Our Story_. Washington: Chasing Two Rabbits. https://www.chasingtworabbits.org/our-story [Accessed 27 April 2022].],
  [uLesson. (2022). _uLesson_. https://www.ulesson.com [Accessed 27 April 2022].],
  [United Nations Educational, Scientific and Cultural Organisation (Unesco). (2022). _Education: from school closure to recovery_. Paris, France: Unesco. https://en.unesco.org/covid19/educationresponse/consequences [Accessed 27 April 2022].],
  [Zoom. (2020). _Non-internet-based technological solutions to learning_ [webinar]. https://Collaborators_on_air_Non-Internet_Tech-Based_Solutions [Accessed 27 April].],
  [Zubairi A, Kreimeia A, Jefferies K & Nicolai S. (2021). _EdTech to reach the most marginalised: a call to action_. EdTech Hub: FP-ETH Position Paper, August 8. https://docs.edtechhub.org/lib/W8DB96IE [Accessed 27 April 2022].],
)
