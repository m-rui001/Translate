#import "../template.typ": *
// ===================== 第 8 章 =====================

#import "@preview/cetz:0.3.4": canvas, draw

#let rotc(a, b) = rotate(a, reflow: true, b)

#h1([第 8 章　地方更好吗？地方卫生政策的演化式混合理论建构])

#align(center)[
  #set par(first-line-indent: 0pt)
  #text(size: 11pt, fill: luma(55))[埃芙琳·德·勒乌（Evelyne de Leeuw）]
]

现代公共卫生的诞生是十九世纪快速城市化的另一面。公共卫生、城市治理与政治相伴而生。晚近，自 Thomas McKeown（1976）表明下水道而非药物改善了人群健康以来，人们重新认识到健康并非由医疗照护服务系统及其相关产业所创造。自德国各公国的卫生警察（Gesundheitspolizey）（Gaißert, 1909）、Villermé（1840）在法国开展的职业健康公平分析、维尔肖关于政治是更大尺度医学的格言，当然还有英国拆除水泵柄的进展与早期形式的地理信息系统（Snow, 1855）以来，公共卫生的行家就懂得这一点。过去半个世纪，这种把网撒得更宽、甚至撒向不同方向的呼吁从未松懈。

大致自 McKeown 的分析以来，卫生领域一直呼吁让卫生政策制定成为所有部门而不仅是医疗照护系统的责任。此类呼吁包括《阿拉木图宣言》（世界卫生组织[WHO]，1978）、《渥太华健康促进宪章》（WHO、加拿大卫生部与加拿大公共卫生协会，1986）以及联合国（UN）关于慢性病控制与管理的高级别部长级声明（如 UN、WHO，参见 Glasgow & Schrecker, 2016）。有趣的是，全球治理参数决定了这些声明与公约大多针对民族国家，只有《渥太华宪章》例外——它拥抱一种“场所”（settings）进路，因为它认识到健康不是在首都创造的，而是在地方性的街道、走廊、学校与市场中创造的。整合的紧迫性也与行政学与政治学的呼吁相呼应，后者同样最早在二十世纪七十年代发声，要求把政策系统连接起来。两者都有各种名号，从健康公共政策、将健康融入所有政策，到全政府与整合治理。无论叫什么，它仍然是 Peters 所称的“公共行政的圣杯”。健全的整合是好事，WHO 一直热情地汇编围绕成功跨部门行动的大量案例研究（de Leeuw, 2021a）。

但对整合性卫生政策——以及促使它们产生的过程——的系统评估却少之又少。整合的修辞似乎很强，证据却显得薄弱。一条下水管道不在具有医学资格的专业人员的政策或业务职责范围内，这一实际现实是不可改变的，但它又如此深奥，以致其认知后果未能成功移入其他领域。诊室不运营下水道基础设施。当 Nancy Milio 详尽记录几乎每一个政府部门如何影响健康时（1981a），必须为健康把公共政策连接起来的含义同样无可辩驳。然而，此类整合政策的实际示范有限，并被认为对其情境过于独特，因而不具备可复制的全球相关性。北卡累利阿项目（Puska, 2002）、挪威农场—食物—营养进路（Milio, 1981b）与威尔士心跳项目（Nutbeam & Catford, 1987）被颂扬为健康整合进路的巨大成功。但政治学、行政学与政策研究的学者很少运用严谨的（基于理论的）透镜来解释这些自称的胜利。健康促进与公共卫生政策似乎仍漂荡在案例研究的海洋上。

在“全球”语境中考虑“地方”的位置同样具有挑战性。Barber（2013）在一个流行模因中主张，城市收集垃圾，因而市长应当统治世界。系统汇编的证据表明这有道理，尤其在健康领域，仍在不断涌现。

#h3([本章导航])

本章的性质一半是学术的，一半是个人旅程。在我对运用政治学理解健康的社会选择（即政策）的反思中，我偶尔不明智的职业生涯选择把我带到了一个地方：我确信，大多数时候，地方更好。事实上，Acuto 和 Leffel（2020）以及 Acuto 等人（2021）与我观点相同，并增添了一个强烈的概念呼吁：地方也必须走向全球。这就是我的凝视：我希望以政治学的目光审视地方卫生过程——并不奢求全面，而是力图说明这能产生更优的洞见。首先，我通过一个描述卫生政策议程设置（也称健康公共政策，或晚近的将健康融入所有政策）的案例研究，说明地方视角在卫生政策制定中的兴起。这项研究表明，地方卫生政策发展正在带来更好的过程与结果。由此，论证推进到考察欧洲 WHO 健康城市网络的政策分析，并将其一些前提与其他全球城市卫生努力相对照。关键的教训似乎是：基于价值的（即由社区启发与支持、由团结与公平驱动、以生态与可持续性为目标）地方卫生参与似乎优于更传统的新自由主义（即新公共管理）式、依赖关键绩效指标的进路。于是问题变成：一个空间情境中成功的地方卫生政策如何能够导向其他地方的 policy learning 与转移？回答这一问题的第一阶段在于对机械式“知识转化进路”的批判。第二阶段是展示政治学政策学习进路更敏锐的政治性质。在此，我基于我们在地方卫生政策中的研究论证，地方政府与社区的本质使政策灵感更容易、更透明。我主张通过绘制政策语言与政策行动者网络来开展政策发展过程，并论证这在地方层面比别处更容易。第三，存在一个规范维度。有超过 15,000 个“健康城市”（de Leeuw & Simos, 2017），可能还有数千个愿意在其治理职责中艰难处理健康本质的城市，因此确实需要以更清晰的指导来应对健康决定因素（无论社会、商业还是政治），以服务于地方与全球层面的政治领导。最后，随着读者加入我的旅程，你们也将体验我在 1986 年至 2021 年间理论选择与应用日益复杂的性质……我落脚在一个卫生政治学空间，在那里折衷混合的理论洞见完全说得通。我觉得自己有好同伴：Paul Cairney（2013）提出，增添理论能带来额外价值。

#h2([1　地方的兴起])

基于 Milio 与 Hancock 的论述，《渥太华健康促进宪章》呼吁“建设健康公共政策”（Milio, 1981a）。作为一个天生的怀疑者，1986 年我觉得这是一个耐人寻味的讯息：一个民族国家真的可能接受证据——然后制定并实施政策——相信健康与健康公平只能通过真正整合的进路来发展和提升吗？荷兰政府曾在一份讨论文件——“Nota 2000”——中公布其意图，并附有一系列详尽部门背景简报。它把《拉隆德报告》（Laframboise, 1990）推进了一步：所有部委与公共部门都被认定为在促进与维护健康中具有角色与责任。1989 年，我对 Nota 2000 的研究得出结论：在民族国家层面发展“健康公共政策”几乎不可能（de Leeuw, 1989; de Leeuw & Polman, 1995）。我基于两条核心推理路线得出这一结论。

第一，我使用了 Cobb 和 Elder 的议程设置理论（Cobb & Elder, 1971, 1983）。这两位美国政治学家本着时代精神，提出了一个相对直截了当且功能性的“强理论”（关于此类理论应当做什么，参见 Sabatier 最初的设想，1999）。我的探究得出结论：“卫生政策”（即“健康公共政策”）不会在该国国家层面得到认可与实施。然而，在区域与地方管辖层面，人们对其潜力抱有极大热情。表 1 呈现了该理论的关键命题与预测能力（左列），以及关于民族国家政策过程如何与较低管辖层面在性质上不同的若干关键推论（右列）。我在民族国家的管辖层面调查了这一问题。令人惊讶且未经提示的是，大多数受访者主动提出一种看法：健康公共政策在地方政府层面（在荷兰，当时约 700 个市镇之一）比在全国层面更有希望。

第二，我对荷兰中央政府为何未能发展、接受并实施一项全国健康公共政策的分析，取决于与权力相关的问题，尤其是诸如权力距离缩减理论之类的理论（Mulder, 1977; 另见 Harris et al., 2020）。对 Mulder 而言，在个体层面：

#nlist(
  [较有特权的个体倾向于试图保持或扩大其与下属的权力距离。],
  [权力距离越大，权力持有者越会试图增大这一距离。],
  [权力较小的个体试图缩小自己与上级之间的权力距离。],
  [权力距离越小，权力较小个体试图缩减该距离的情况越可能发生。],
)

当应用于制度行动者时，国家层面的政策制定是一个远比地方层面更稳定（或者更确切地说，更陈腐）的环境，在地方层面，政策博弈中行动者之间权力差异的感知更容易被克服。#footnote[作为旁注，组织心理学家 Geert Hofstede 曾运用这一“权力距离”概念来刻画国家—组织文化，并发现这一进路在荷兰、瑞典与哥斯达黎加等更平等主义的社会中可能运作良好，但在苏联或皮诺切特治下的智利等威权地方未必如此。]就政策过程的间断均衡型理论而言（如 True et al., 2019），地方政策过程似乎比国家层面更间断、更少均衡。因此在地方层面，我们可以发现对（卫生）政策挑战更快的响应。在政策意义上，地方确实更快，也可能确实更好。

实践知识与程序知识至少与学术知识一样富有洞见——往往更有洞见。民族国家层面“卫生政策”难以实现的“发现”，早已被《渥太华宪章》背后的愿景者预示。在宪章发展的同时，他们已为地方层面的示范项目积累了临界规模（de Leeuw, 2017; Hancock, 2017）。世界卫生组织欧洲区域办事处，随后是北美、澳大利亚与新西兰的（网络化）城市，对“健康城市”热情爆发——这一概念最初由 Duhl（1963）提出，1984 年由 Hancock 正式提出，1986 年由 Hancock 与 Duhl 加以实证支撑，并由 Kickbusch 与 Tsouros 在 1980 年代后半期推动为一场城市社会运动。这些城市要追求十一项品质（表 2）。作为个体并作为一个网络，它们积极努力从时间和实质上有限的的项目走向更大的项目与长期的健康政策（de Leeuw & Simos, 2017），即便其国家政府未能这样做。国家层面调查的附带收获揭示了一个远为令人兴奋的地方机遇。

De Leeuw 等人（2020）表明，“健康城市”是第一个追求共同目标的跨国家与全球地方政府及其社区网络（在 1980 年代中期之前，地方政府之间的国际合作通常采取更具象征性的“友好城市”安排形式，如 Jayne et al., 2011，他们也指出城市参与全球事务的背景仍在变化）。健康城市之后是可持续城市，这一网络在 1992 年里约地球峰会的筹备中形成，并于 1994 年通过《奥尔堡宪章》以及后来的《巴斯克宣言》的承诺正式确立（参见 Pinto et al., 2015）。De Leeuw 等人（2020）根据其所声称的对健康公平的影响分析了一些此类“主题城市网络”。他们在综述中列举了许多，包括正义城市、绿色城镇与城市、转型城镇与生态街区、冬季城市、韧性城市、创意城市、知识城市、安全城市与社区、节庆城市、慢城，以及幸福城市、智慧城市、儿童友好城市、老年友好城市、意识城市与包容城市……

#tab("1", [Cobb 与 Elder 议程设置参数及其在地方层面的运作], breakable: true)[
  #datatable(
    ([Cobb 与 Elder 的理论维度], [对国家层面与地方层面政策的含义]),
    (
      ([区分社会（即“系统”）议程与政治（即“制度”）议程，而“议题”（有争议的事项）需要穿透两者之间的屏障，才能到达政治话语与（议会）决策层面], [在国家层面，两个议程中的操作者可以假装彼此分离并分开行动。在地方层面，不可否认他们同时存在于两者之中：地方议员在本地肉铺里会立刻被问责。首都超市里的国家部长则很可能保持无名]),
      ([有三种模型应用这一“屏障穿透”观念：外部倡议（社会行动主义的经典浪漫民主观念）；动员模型（某些行动者把议题推上社会议程，并操控它走向并在政治议程内发展）；内部倡议模型（与政策及政治有直接联系的官僚与技术官僚塑造政治话语）], [推进这三者中任何一种的传播操作，在地方层面有时更容易被识别与揭穿，尤其是动员模型。地方层面创造了“强制透明”，同时也有有趣的讨价还价。（在全球化虚拟连接、维基解密、“另类事实”以及机器人与网络水军的今天，这或许不再成立）]),
      ([把议题从一个议程推到另一个议程，需要从小的——往往极小的——利益集团向广大公众进行“议题扩展”。这些“公众”有各种指称。直接受影响的小利益集团应当动员其包容性更大的公众——最广泛的是“一般公众”，其未必被认为受可信信息来源驱动], [在地方层面，各种公众的成员不是抽象的“行动者”或“利益相关者”，而是真实环境中的真实的人。在国家层面，他们是“无面孔者”和／或“空心人”。然而，当前社会运动洞见表明存在跨不同“公众”的同时成员身份。（再次，社交媒体、“另类事实”与对公共部门的不信任的进展可能已改变了这一点）]),
      ([在同心圆公众中实现这种“议题扩展”、确保议题进入政治议程的关键，取决于议题的呈现方式：\ 其界定与感知模糊／含混；社会相关性被感知为高；议题关乎长期；它被呈现为非技术性或非技术官僚性；且它几乎没有历史先例], [在地方层面，议题扩展的维度更“扑面而来”且可直接观察。在地方对话中，可能有更多更好的机会来测试与应用议题扩展修辞，并衡量议程事实上是否正在推进。在国家层面，公众与当局可能需要求助于更遥远的工具，如民调与焦点小组]),
      ([Cobb 与 Elder 坚决主张，在政治中“感知即现实”。], [在地方层面，议题扩展的维度更“扑面而来”且可直接观察（同上）]),
    ),
    widths: (1.45fr, 2.35fr),
    size: 8.1pt,
  )
]

#tab("2", [Hancock 与 Duhl（1986）关于健康城市价值观的循证建议], breakable: true)[
  #datatable(
    ([序], [健康城市应努力提供：]),
    (
      ([1.], [清洁、安全、高质量的物质环境（包括住房质量）]),
      ([2.], [当前稳定且长期可持续的生态系统]),
      ([3.], [强大、相互支持且非剥削性的社区；]),
      ([4.], [公众高度参与并控制影响自身生活、健康与福祉的决策]),
      ([5.], [满足城市所有人的基本需求（食物、水、住所、收入、安全、工作）]),
      ([6.], [获得广泛多样的体验与资源，并有可能进行多重接触、互动与沟通；]),
      ([7.], [多样、有活力且创新的城市经济]),
      ([8.], [鼓励与过去、文化和生物遗产以及其他群体与个人建立联系]),
      ([9.], [与上述参数和行为相容并增强它们的城市形态]),
      ([10.], [人人都可获得适当公共卫生与病患照护服务的最佳水平]),
      ([11.], [高健康状态（既高积极健康状态又低疾病状态）]),
    ),
    widths: (0.45fr, 3.3fr),
    size: 8.5pt,
  )
]

#h2([2　作为政策代码的“健康城市”与作为修辞的“健康城市”])

在（尤其是欧洲的）健康城市评估中，有一件事变得极为清楚。尽管“健康城市”采纳并建立在雄心勃勃的价值体系之上（包括追求公平、团结、可持续性、赋权等），每个地方都走自己的路。这 15,000 多条不同路径由历史、文化、地缘政治联系、空间规模、增长与服务可及性、产业与经济基础等决定。“如果你见过一个健康城市，你就见过一个健康城市”这条格言十分清楚。本质上，“健康城市”是地方化的健康抱负。最小的自我宣称“健康城市”是 l’Isle-aux-Grues（魁北克圣劳伦斯河上一座岛上的社区，约 200 名居民）。最大的是人口超过 1600 万的上海大都市区。Brenner 关于城市性的多尺度视角，在理解这数千种多样的地方健康抱负方面似乎特别相关（如 Brenner, 2019）。

特别是在存在强大而法典化的健康城市网络的地方，它们应用于自身活动的方式与范式之间存在连贯性（de Leeuw, 2015）。从 1986 年开始，WHO/EURO 网络内指定的城市必须正式承诺一套明确定义的价值观，包括上述十一项品质。对于每个（大约）五年的“阶段”，欧洲城市必须承诺一组与 WHO 全球及区域（此处为欧洲）工作计划相关联的政策优先事项。对于欧洲指定健康城市网络的当前第七阶段，这些优先事项被概括为“六个 P”（图 1）。

#fig("1", [当前 WHO/EURO 健康城市优先事项（参见 http://www.euro.who.int/en/health-topics/environment-and-health/urban-health/who-european-healthy-cities-network/healthy-cities-vision）])[
  #canvas({
    import draw: *
    // 六个扇区：以环形分段表示“六个 P”
    let cols = (rgb("#2f6fa8"), rgb("#3d8c40"), rgb("#d99a1e"), rgb("#c0392b"), rgb("#7b2d5e"), rgb("#3b5f8a"))
    let names = ("和平", "地球", "场所", "人民", "参与", "繁荣")
    let ens = ("PEACE", "PLANET", "PLACE", "PEOPLE", "PARTICIPATION", "PROSPERITY")
    let descs = (
      "包容性社会，关注场所、参与、繁荣与地球，同时把人民置于所有政策与行动的中心",
      "人民与地球的健康处于所有城市政策的核心",
      "促进并推动所有人健康与福祉的物质、社会与文化环境",
      "优先投资于人，通过增强赋权改善公平与包容",
      "为追求共同利益而开展的参与式治理过程",
      "通过基于价值的公共产品与服务治理增强社区繁荣并强化资产",
    )
    let cx = 0
    let cy = 0
    let r1 = 1.12
    let r2 = 2.78
    // 绘制六个环形扇区（CeTZ: 用弧线扇形）
    for i in range(6) {
      let a0 = 90deg - i * 60deg - 30deg
      let a1 = a0 + 60deg - 3deg
      draw.arc(
        (cx, cy), radius: r2,
        start: a0, stop: a1, mode: "PIE",
        fill: cols.at(i), stroke: none,
      )
    }
    // 中心白圆遮罩，形成圆环
    draw.circle((cx, cy), radius: r1, fill: white, stroke: 0.8pt + luma(200))
    // 环上的中文名称与英文缩略
    for i in range(6) {
      let mid = 90deg - i * 60deg
      let x = cx + (r1 + r2) / 2 * calc.cos(mid)
      let y = cy + (r1 + r2) / 2 * calc.sin(mid)
      draw.content((x, y), [
        #set par(first-line-indent: 0pt, leading: 0.65em, justify: false)
        #set text(size: 9.0pt, fill: white, font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
        #align(center)[#names.at(i) \ #text(size: 5.9pt, weight: "regular")[#ens.at(i)]]
      ], anchor: "center")
    }
    // 中心标题（中文注释）
    draw.content((0, 0), [
      #set par(first-line-indent: 0pt, leading: 0.7em, justify: false)
      #set text(size: 9.6pt, weight: "bold", fill: luma(50), font: ("Noto Sans SC", "Times New Roman"))
      #align(center)[健康城市 \ 六个 P]
    ], anchor: "center")
  })
  #v(0.25em)
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    #set text(size: 8.2pt, fill: luma(55))
    #text(weight: "bold")[六个 P 释义：]① 和平（PEACE）：包容性社会，关注场所、参与、繁荣与地球，同时把人民置于所有政策与行动的中心；② 地球（PLANET）：人民与地球的健康处于所有城市政策的核心；③ 场所（PLACE）：促进并推动所有人健康与福祉的物质、社会与文化环境；④ 人民（PEOPLE）：优先投资于人，通过增强赋权改善公平与包容；⑤ 参与（PARTICIPATION）：为追求共同利益而开展的参与式治理过程；⑥ 繁荣（PROSPERITY）：通过基于价值的公共产品与服务治理增强社区繁荣并强化资产。
  ]
]

这种使健康城市发挥作用的系统而全面的进路，并非全世界所有 15,000 个自我认同的健康城市都普遍适用。目前，WHO 东地中海区域正在实施一项聚焦地方政府在全民健康覆盖中作用的指定计划，泛美卫生组织鼓励地方政府通过系统应用 Michael Marmot 爵士的研究成果来实现健康公平（Rodríguez et al., 2019）。

显而易见，不同且相对分离的认识共同体把自己的印记打在不同的“健康城市”网络上（如 Goumans & Springett, 1997）。事实上，这已导致无成效的脱节，并往往聚焦于制定不一定被视为最佳或最适当的政策与干预。最明显的脱节之一是欧洲健康城市（及其世界各地认识上的亲属）与彭博／WHO 日内瓦赞助网络之间的脱节（参见 https://cities-spotlight.who.int/）。欧洲健康城市愿景（包括其在法语世界、非洲、大洋洲、日本、韩国与加拿大的全球衍生物）更多依赖上述十一项品质，更明显地被视为一种远端健康决定因素、社区驱动、政治精明且基于价值的努力。彭博／WHO 健康城市伙伴关系则关联一种市场导向的、定量的城市健康流行病学视角，聚焦疾病预防（尤其是非传染性疾病），而非城市化过程及其如何影响健康决定因素。后一种健康城市进路的语言支持这一点：它们追求“最佳投资”，而非前者对可持续性、公平、社区与团结的投资。Kim 等人（2020）断定，两个“健康城市”的标签相同，但驱动其行动的范式截然相反。

这些健康城市的巨大多样性创造了有趣的动态，也为政策学习提供了巨大潜在资源。对欧洲 WHO 健康城市网络的早期评估表明，城市联网产生了更多样、实施更好、并采纳与健康社会决定因素、健康正义与健康公平相关价值体系的卫生政策（Camagni & Capello, 2004）。据我所知，民族国家卫生政策的扩散尚未得到严谨记录，尽管烟草控制方面有新兴研究（如 Studlar, 2015）。在地方层面，城市自己声称从彼此以及 WHO 学到了如何把“上游公共卫生”考量整合进其政策工具箱（Farrington et al., 2015）。政治学文献把这一现象框定为政策学习或政策转移。Hawkins 等人（2020）对相关文献作了简明概述。他们把有效的政策学习与转移框定为多层级治理挑战。

在本章前提的语境下，必须指出：政策学习与转移（无论是横向的[城市到城市]还是纵向的[城市到区域、国家及更远]）取决于既定的社会文化与政治范式及相关认识共同体。我将继续探索“地方可能更好”这一前提，首先考察研究、政策与实践之间的联结，然后考虑对政策转移更社会动态的理解。

#h2([3　转化知识，还是让其穿过系统？])

在更浪漫的世界观中——许多公共卫生专业人员拥护这一世界观，因为他们相信“健康”是全人类无可置疑的抱负——存在一种假设：良好证据必然自动导向良好政策及其实施。这一底层观念借自临床研究，它导致了通常所称的“实施科学”——不要与政策实施参数混淆……（Nilsen et al., 2013）。新治疗与诊断需要扩散并渗透进医疗照护提供系统。个体与组织行为改变——往往被规程化——是这一行业的工具。它使用来自创新扩散与心理行为改变领域的语言。公共卫生也同样拥抱了这一循证政策与实践的咒语。但太多时候，扎实证据找不到从研究进入实践的无障碍通道，而实践也没有充分反映在科学努力中。这对往往务实运作于政策、研究与实践联结处的公共卫生共同体而言仍是挫折。证据有效性、政策制定与实践干预设计及保真度（实施所设计之物）之间的落差，已在例如 Cochrane 与 Campbell 协作组织的综述中获得日益系统的关注。

把系统生成的证据尊为临床实践必要条件的做法一直强大而普遍。它已导致机械化的临床问责，一些医学从业者主张，对复杂病症的个体创造性回应应超越随机对照试验的结果（Richter et al., 2020）。然而，“知识转化”（KT）的概念已成为卫生领域的一大产业，本质上受线性理性推理的核心逻辑驱动。该概念的批评者认为它是一个糟糕的隐喻（Greenhalgh & Wieringa, 2011），可能给该领域带来弊多于利。“转化”作为隐喻要么与语言学有关，要么与数学有关。要么一种语言（临床医生）被转成另一种（政策行话），要么在欧几里得几何中，几何变换把图形或空间中每一点沿给定方向移动相同距离，或移动坐标系原点。这两者都不是卫生系统实施科学的视角，其不加批判地应用于政策制定可能被认为充满问题。这种天真看法也被称为“两个共同体”假说，该观念因机械而停滞已被摒弃（Lin & Gibson, 2003）。

知识转化（KT）这一套进路（定义为“一个动态且迭代的过程，包括综合、传播、交换和合乎伦理地应用知识以改善健康”[Straus et al., 2009, p. 165]）也存在概念与实质问题。第一，它植根于一种假定的价值无涉笛卡尔世界观，其中事实就是事实，只有事实重要。我和其他人论证过，事实，尤其在政策制定与政治中，总是受框定、变形与协商影响。事实是思想，思想是感知，感知是情感，而我们往往不把情感视为事实。Cairney 和 Oliver（2020）在这首俳句基础上，提出了一些基于证据的（但无担保的）关于在学术、政策与实践交界面接触的建议。

我把这一交界面称为联结（nexus）。联结处发生什么，以及什么连接或分隔政策、研究与实践三个领域，可以而且应当被研究。理解决定重叠与落差的过程与结构，将使我们能够生成更好的方式为实践与政策生产知识。一项系统叙事综述揭示了关于这一领域的两个问题（de Leeuw et al., 2007, 2008）：（a）国际同行评议学术文献中报告了哪些经尝试与检验的、在研究—政策—实践联结处工作的理论与概念模型，以及（b）是否存在以成功在联结处行动而闻名的组织或群体，他们是否遵循在理论上与概念上识别出的过程与参数？

据报告，近三十种专门处理联结处行动的不同理论框架已被应用。为分析目的，我们把它们归为七类，进而可归为三组（图 2 与图 3）。

#fig("2", [解释研究、政策与实践之间所发生过程的七类理论与概念框架])[
  #canvas({
    import draw: *
    let rbox(x, y, w, h, fill: none, stroke: none) = draw.line(..((x, y), (x + w, y), (x + w, y + h), (x, y + h)), close: true, fill: fill, stroke: stroke)
    // 左侧三股交织的“研究—政策—实践”菱形
    draw.line(..((-3.35, 0), (-2.65, 1.05), (-2.0, 0), (-2.65, -1.05)), fill: rgb("#2f6fb0"), stroke: none)
    draw.line(..((-2.65, 1.05), (-1.95, 1.35), (-1.2, 0.2), (-2.0, 0)), fill: rgb("#c0392b"), stroke: none)
    draw.line(..((-2.65, -1.05), (-2.0, 0), (-1.2, -0.2), (-1.95, -1.35)), fill: rgb("#e1b23a"), stroke: none)
    draw.line(..((-1.2, 0.2), (-1.95, 1.35), (-0.6, 1.35), (0, 0.45), (0, -1.35), (-1.2, -0.2)), fill: rgb("#4c9a52"), stroke: none)
    draw.content((-2.65, 0), text(fill: white, size: 8pt, weight: "bold")[研究], anchor: "center")
    draw.content((-1.8, 0.72), text(fill: white, size: 8pt, weight: "bold")[政策], anchor: "center")
    draw.content((-1.75, -0.72), rotc(-90deg, text(fill: white, size: 8pt, weight: "bold")[实践]), anchor: "center")
    // 三条箭头与三类变革路径
    draw.line(..((-0.25, 1.0), (1.32, 1.0)), stroke: 1.5pt + rgb("#5a5a5a"), mark: (end: "stealth"))
    draw.content((0.55, 1.30), text(size: 7.6pt, weight: "bold", fill: luma(45))[改变规则], anchor: "center")
    draw.line(..((-0.25, 0), (1.32, 0)), stroke: 1.5pt + rgb("#5a5a5a"), mark: (end: "stealth"))
    draw.content((0.55, 0.30), text(size: 7.6pt, weight: "bold", fill: luma(45))[改变互动], anchor: "center")
    draw.line(..((-0.25, -1.25), (1.32, -1.25)), stroke: 1.5pt + rgb("#5a5a5a"), mark: (end: "stealth"))
    draw.content((0.55, -0.95), text(size: 7.6pt, weight: "bold", fill: luma(45))[改变叙事], anchor: "center")
    // 右侧：三组七类理论与概念框架（矩形以中心定位）
    let cx = 2.45
    // 第一组：制度再设计
    rbox(cx - 1.0, 0.72, 2.0, 0.56, fill: rgb("#ececec"), stroke: 0.8pt + luma(140))
    draw.content((cx, 1.0), text(size: 8.2pt, weight: "bold")[制度再设计], anchor: "center")
    // 第二组：模糊边界、功利证据、通道、替代证据
    rbox(cx - 1.0, -0.76, 2.0, 1.52, fill: none, stroke: 0.7pt + luma(120))
    let items2 = ("模糊边界", "功利证据", "通道", "替代证据")
    for (i, t) in items2.enumerate() {
      let y = 0.45 - i * 0.35
      rbox(cx - 0.91, y - 0.145, 1.82, 0.29, fill: rgb("#f0c64a"), stroke: 0.45pt + luma(160))
      draw.content((cx, y), text(size: 7.8pt)[#t], anchor: "center")
    }
    // 第三组：叙事、共鸣
    rbox(cx - 1.0, -1.71, 2.0, 0.92, fill: none, stroke: 0.7pt + luma(120))
    let items3 = ("叙事", "共鸣")
    for (i, t) in items3.enumerate() {
      let y = -1.02 - i * 0.42
      rbox(cx - 0.91, y - 0.16, 1.82, 0.32, fill: rgb("#b7d8a8"), stroke: 0.45pt + luma(160))
      draw.content((cx, y), text(size: 7.8pt)[#t], anchor: "center")
    }
  })
  #v(0.2em)
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    #set text(size: 8.2pt, fill: luma(55))
    本图据原文重绘：左侧“研究（蓝）—政策（红）—实践（黄）”菱形表示知识生产的三个领域；右侧按“改变规则、改变互动、改变叙事”三类变革路径，将七类理论与概念框架分为：制度再设计；模糊边界、功利证据、通道、替代证据；叙事、共鸣。
  ]
]

以实践确证并经检验的概念模型与基于理论的评估这两类相互建立并强化。制度再设计（Institutional Re-Design）类理论发现，要弥合研究、政策与实践之间的差距，可以设定并执行规则及其他制度安排。例如，可以设想只有当研究应用于实践时才给予资助（这需要一种根本不同的世界观，保证研究的基础资助，并奖励应用研究#footnote[有一个有趣的假设性医疗照护资助平行例子：如果卫生服务及其专业人员不是按服务收费或按病例量付费，而是获得与其实服务区域内疾病发生率成反比缩减的保证收入，会怎样？]）以确保即时性与相关性。在政策工具箱中（其工具涵盖沟通性、便利性与监管性干预领域），我们看到一条“最少强制规则”（Bemelmans-Videc et al., 2011）——政策制定者倾向于只在最后手段才求助于限制行为的规则。但两位政策网络理论家 Klijn 和 Koppenjan（2006）表明，在特定网络动态中，“规则”可以被改变。参与政策联网的行动者有时可能想改变正式或非正式适用于网络性质及进入方式的规则，从而影响政策结果。他们可能试图影响网络形态（通过改变或巩固行动者关系、增加或改变进入程序，或通过例如监管来转移行动者位置的外部决定因素）、网络结果（通过改变绩效指标）与网络互动（通过制定冲突监管或互动治理的指令）。Hill 和 Hupe（2006）主要把政策制定与实施视为网络治理挑战，他们建议转移规则在地方及其他较低管辖层面更容易实现。这一断言与街头官僚（参见更新版 Lipsky, 2010）的效力产生共鸣。

模糊边界（Blurring the Boundaries）模型声称，通过研究者之间的信任、理解与信心，以及增强研究吸收的机会，有可能以和谐而非冲突的方式走向证据使用。该模型摒弃学者、从业者与政策制定者之间存在分离的观念。理想情况下，理解“他者”促进这些共同体之间共享理解的发展。通过有意模糊组织问责与治理参数，该模型将允许真正共同拥有研究与政策过程（如 van Buuren & Edelenbos, 2004）。Nahapiet 和 Ghoshal（1998）表明，长期有意模糊组织与概念边界会创造共同的语言与词汇，促进更容易的共同政策制定与实施。

功利证据（Utilitarian Evidence）模型认为，只有被视为有用的研究产品才会被应用于政策与实践。该模型描述了研究者、从业者与政策制定者之间研究效用原则的差异。重要的是要认识到，效用是一种动态的感知品质，其框定与“事实性”有用性同样重要（参见 de Leeuw et al., 2018）。

第四是通道（Conduit）模型。“通道”向不同共同体——政策共同体、实践共同体、“一般”共同体——通报研究进展与结果。通道可以是个人、机构或结构。“通道”致力于以跨群体可及且可接受的形式传播新知识（如使用更常见、日常的术语、使用图表、避免行话）。“通道”代理人促进共同体之间为所有伙伴持续参与研究而合作（Bernier et al., 2006）。“通道”是一位倡导者，并为共同体提供表达关切的平台，尤其是那些拥有较少物质与符号（如技能与韧性）资源者。此外，在以可及方式传播新知识时，“通道”随时准备把知识送入肥沃土壤。

有时研究结果与当前政治议程或组织实践完全不一致。替代证据（Alternative Evidence）认为，如果研究发现与当前政治议程／范式相悖，其即时潜在影响将被削弱。然而，可能会到来一个时刻，反证的数量不再能被忽视——或者至少不被忽视而不造成组织与政治上的不安或愤怒（Hanney et al., 2003）。无论如何，研究者还应记住，“归根结底，政策……是不断响应变化情境而被框定与重新框定的”（Choi et al., 2005）。该模型建议，学者与政策企业家应为自己装备一套证据 repertoire／军火库，以便机会出现时插入政策过程。

研究叙事（Research Narratives）旨在通过包含个人故事为研究创造人性维度。通过个人故事，它们把“普通人”经验注入研究结果（Sutton, 1999）。叙事使研究人性化，但也能为研究主题带来一种“枯燥”结果呈现可能缺乏的即时感。鉴于政策制定者希望在“选择”证据时纳入经验与常识（而非深奥科学）（Booth, 1988），在研究总体呈现中包含叙事将是适当的。叙事支持研究，并凸显从业者经验。研究叙事进路为前四个模型提供了额外层次。

共鸣（Resonance）模型基于这样一种观念：研究者、政策企业家或证据通道应当把“手指搭在信念体系的脉搏上”。如此，他们能把研究结果与流行或新兴的信念体系（如“社会包容”“所有人的安全环境”）联系起来。当研究与人们所相信的相共鸣时，他们发现更容易接受证据。

围绕 HIV/AIDS、节育或安乐死等“道德棘手”议题的话语往往从宗教起点被框定。论证道德基础“错误”（从而使政策话语极化）并无帮助，因为它们与人们的生活世界紧密相连。然而，试图让证据与其他信念体系共鸣可以推进新知识的应用。例如，研究共鸣模型论证，把 HIV/AIDS 话语与“安全”议题相联系、把安乐死话语与“尊严”而非“道德”相联系，有助于整合研究、政策与实践。安全与尊严议题是任何个体无论其信念体系如何都能认同的议题。研究共鸣模型展示了推广研究的“包装”如何影响公众与组织对研究的兴趣水平。

在这种特定的“在联结处行动”观（而非“知识转化”观）中，地方更好吗？我们的一系列研究表明确实如此——甚至在制度再设计层面。其他六个模型极其精妙地调适于街头层面参与、研究代理人与政策行动者之间短问责与沟通线路、以及实际模糊边界跨越的特定语境。但即便在制度再设计层面（多数人会将其概念化为一种国家努力），我们通过 Hill 和 Hupe（2006）的多层级治理目光看到，地方类型的治理具有突出性与正当性（参见如 de Leeuw, 2015）。

#fig("3", [研究、政策与实践交界面行动的七类图形化表示])[
  #canvas({
    import draw: *
    // 七个小型三角模型：研究（左，红）—政策（右，蓝）—实践（底，浅灰）
    let tri(x, y, label, mark: none) = {
      // 三角形三个顶点
      draw.line(..((x, y + 0.52), (x - 0.52, y - 0.42), (x + 0.52, y - 0.42)), fill: white, stroke: 0.6pt + luma(150))
      // 左侧红区（研究）
      draw.line(..((x, y + 0.52), (x - 0.52, y - 0.42), (x - 0.12, y - 0.42), (x, y + 0.12)), fill: rgb("#d94b3a"), stroke: none)
      // 右侧蓝区（政策）
      draw.line(..((x, y + 0.52), (x + 0.52, y - 0.42), (x + 0.12, y - 0.42), (x, y + 0.12)), fill: rgb("#3a8fc4"), stroke: none)
      // 底部浅灰区（实践）
      draw.line(..((x - 0.12, y - 0.42), (x + 0.12, y - 0.42), (x, y - 0.22)), fill: rgb("#e8e2d6"), stroke: none)
      draw.content((x - 0.25, y + 0.02), rotc(60deg, text(size: 5.2pt, fill: white)[研究]), anchor: "center")
      draw.content((x + 0.25, y + 0.02), rotc(-60deg, text(size: 5.2pt, fill: white)[政策]), anchor: "center")
      draw.content((x, y - 0.35), text(size: 5.2pt, fill: luma(60))[实践], anchor: "center")
      draw.content((x + 0.63, y + 0.02), text(size: 7.1pt, weight: "bold", fill: rgb("#b04a20"))[#label], anchor: "west")
    }
    tri(0, 1.55, [制度再设计])
    tri(-2.6, 0.20, [模糊边界])
    tri(0, 0.20, [功利证据])
    tri(2.6, 0.20, [通道])
    tri(-2.6, -1.15, [替代证据])
    tri(0, -1.15, [叙事])
    tri(2.6, -1.15, [共鸣])
  })
  #v(0.2em)
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, leading: 0.72em, justify: true)
    #set text(size: 8.2pt, fill: luma(55))
    本图据原文重绘：每个三角形表示“研究（左）—政策（右）—实践（底）”三边关系，按上、中、下三行分别对应“制度再设计”，互动层面的“模糊边界、功利证据、通道”，以及“替代证据、叙事、共鸣”。原图中各三角形的插画符号已简化为统一的三色结构，以突出七类框架的对应关系。
  ]
]

#h2([4　政策转移：向上扩展与横向扩展])

早先我通过应用 Cobb 与 Elder（1971）的工作说明了政策议程设置。政策如何产生的另一种视角由政策转移视角提供。政策转移理论与概念框架这一套仍在被大量辩论与精炼。第一个综合性理论由 Dolowitz 和 Marsh（1996）提出。他们论证，政策转移作为“政府内外行动者所作战略决策的结果”而发生（1996, p. 343）。他们认为扩散理论、政策学习与适应都是一个更大的政策转移过程的一部分，后者描述政策抱负通过更大系统的旅行。他们最广为引用的政策转移定义是：

#block(width: 92%, inset: (left: 0.8em, right: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.6pt)
  ……这样一个过程：关于某一时间和／或地点的政策、行政安排、制度等的知识，被用于另一时间和／或地点的政策、行政安排与制度的发展。（Dolowitz & Marsh, 1996, p. 344）
]

这样的政策转移可能“自愿地”或“强制地”发生（术语由 Dolowitz 和 Marsh 使用——对地方政策，我们可设想稍微不同的铸造，如“内部激励”与“外部激励”）。强制模型发生在某政府或超地方机构“迫使”另一政府采纳一项符合其利益的特定政策时，明确凸显了其框架中能动性（或缺乏能动性）的重要性。

把自愿与强制转移的区分作为核心问题，Dolowitz 和 Marsh（1996）论证，自愿转移是政策制定者对现状某种不满或问题的动机性结果。感知到的政策“失败”创造激励去识别可从别处借用的新政策——在地方层面，政策失败（下水管道爆裂；特定群体中持续的健康不平等；等）总是更紧迫、更可见。强制转移虽然更罕见，却通过超国家机制发生，如国际条约、贸易与投资协定，或世界银行、国际货币基金组织（IMF）等国际组织的行动。有时，执行由公民社会通过诉讼进行，例如在荷兰。这里，气候变化倡导团体 Urgenda 成功起诉国家，要求其履行国际协定承诺（Mayer, 2019）。法学学者认为此案影响深远，并建议它最终将影响每一级政府，迫使治理遵守全球标准——后者随后成为地方规范。这也反向运作。前总统特朗普让美国退出气候协定之际，数百个州与地方政府签署了这些协定——往往具有更宏大的抱负（如 Murthy, 2019）。

Stone 等人（2020）提出，政策实质可以成为转移动态中的工具，而不仅是制度性政治操作。这一政策学习与转移维度的例子可在欧洲健康城市中识别。严格的指定与认证过程是“外部激励”政策发展的因素（de Leeuw & Skovgaard, 2005）。我们的分析表明，指定过程本身的施加显著强化了对地方卫生政策目标与过程的遵守。有趣的是，WHO 保持其作为国际协作成员组织的地位，最多可能促进强制——除非已建立强大的条约权力（例如《国际卫生条例》，以及强制性较弱的《烟草控制框架公约》[FCTC]）。间接强制转移可以通过其他外部性强加于政府，如环境损害，或通过技术进步或经济一体化，后者迫使政府合作解决超国家问题。这些承诺如何滴流到地方政策制定仍存疑，但地方政府网络在正式国际论坛中日益增多的存在表明，我们正处于全球—地方治理转变的边缘（另见 Acuto & Leffel, 2020）。

文献识别出九类转移行动者，一些直接参与转移过程，一些是外部“影响者”：民选官员；政党；官僚／公务员；压力集团；政策企业家与专家；跨国公司；智库；以及超国家政府与非政府机构及顾问。最后一类近年来似乎获得了特殊权力。网络治理与管理概念现在表明，政策制定正日益成为非国家行动者（包括公民社会与产业实体）的事业。Provan 和 Kenis（2008）展示了与这一现实相关的组织与问责机制——并论证较低层级政府与组织层面参与更适合把这做对。

回到“政策转移”——究竟什么被转移：政策；其干预包；一个观念；制度安排；还是抱负？回答这一问题的取决于我们对政策与政策过程性质的看法。Dolowitz 和 Marsh（1996）试图摆脱对政策与政策转移的狭窄概念化，纳入更广泛的宏观转移对象，如意识形态、观念与负面教训。这似乎与我们的健康城市视角特别相关。

“转移”假定有一个来源和一个目的地。尽管目的地可能被清楚识别（如具有清晰治理安排的某一政府层级），来源可能更为分散。有人论证，政策行动者可以转向不同治理层级——国际、国家与地方——汲取灵感，这为横向转移（国家、地理区域或部门之间）与纵向转移（通过不同治理层级）都提供了机会。

这种关于政策转移努力更分散的图景也提供了一系列政策转移模态，从一端的“碳复制”到另一端的“启发”，其中政策制定者不采纳政策的所有方面，也不追求完全相同的结果。

Dolowitz 和 Marsh（1996）强调，政策不是被输入真空，借用管辖区的情境、制度与政治安排以及决策者的特定动机与目标影响引入政策及其实施的成败。与此问题密切相关，已识别出对“成功”转移结果至关重要的转移过程三要素：信息赤字、“挑选樱桃”（cherry-picking）与情境因素。如果借用管辖区没有关于政策本身及其所处制度安排的充分信息，这会导致“不知情”的转移。如果一项政策及使其成功的制度方面未被完整转移，则有“不完整”转移的风险。最后，原始与借用管辖区之间的差异可能导致“不适当”转移。从我们早先在健康城市中的研究来看，欧洲城市仅仅被要求成为国家与国际 WHO 网络的积极成员，似乎就对其成功与存续产生了影响（Camagni & Capello, 2004）：它们联网越多，似乎越能实现健康城市品质。

Dolowitz 和 Marsh 模型面临批评，认为它不过是启发式工具，而非政策变革的解释性理论（Evans & Davies, 1999; James & Lodge, 2003）。Evans 和 Davies（1999）提升了这些观念，并将其合并为一个拥抱跨多尺度系统的连接与嵌套政策移动进路的视角。他们看到五个维度：

#nlist(
  [国际结构与能动性；],
  [国内结构与能动性；],
  [政策网络分析；],
  [政策转移分析；以及],
  [认识共同体进路。],
)

其中，在我领导与开展的健康城市评估工作中，我们采用了（1）、（3）与（5）。Evans 和 Davies 还聚焦于不同治理层级内部与之间政策转移的“空间”维度。他们识别出 25 条转移路径，在五个不同治理层级（跨国、区域、国际、国家与地方）之间横向与纵向运作。他们论证，必须分析“借用”与“出借”管辖区的经济、技术、意识形态与制度结构，以确定它们如何促进政策转移以及对转移过程的影响。

他们最终得出一个包含十二个阶段的模型。在其中，转移过程被分解为离散（但相连）的行动：

#blist(
  [*识别（Recognition）：*决策精英、政治家或官僚（称为“客户”）识别一个政策问题；],
  [*搜索（Search）：*在不存在明显可接受的可用政策回应时进行；],
  [*接触（Contact）：*识别一个政策转移“代理人”（如国际组织内的一个认识共同体）；],
  [*信息供给网络的出现：*向“客户”提供关于转移潜力更多数量与细节的信息；],
  [*认知、接收与转移网络的出现：*客户评估信息供给网络提供的信息，认知与接收取决于客户与网络之间是否存在共同价值体系；],
  [*精英与认知动员：*检验转移代理人的信息与网络，因为期望它们提供关于解决与客户在“识别”阶段所经历类似问题的项目或政策的稳健信息；],
  [*互动（Interaction）：*转移代理人组织论坛，供客户与拥有政策相关知识的知识精英交流观念；],
  [*评估（Evaluation）：*客户评估代理人收集的与转移对象（如政策目标、内容、工具、制度、意识形态）、转移程度（如复制、混合或启发）以及转移前提（如政治可行性与制度条件）相关的情报；],
  [*决策（Decision）：*在 Kingdon（1984）所称的“政策原始汤”中，将所选政策与借用管辖区内出现的其他竞争观念相对照检验；],
  [*实施（Implementation）：*客户国家采纳该政策，通常由与制定政策者不同的人来实施。],
)

在同行评议的以及更具叙述性的健康城市成功记述中（如 Farrington et al., 2015; Tsouros, 1991），这些行动领域清晰可辨。有趣的是，它们可能并未导致地方健康运动更持久甚至永久的制度化——它们一如既往地变形与转移。De Leeuw 等人（2020）事实上描述了其他全球—地方网络（尤其是慢城与可持续城市）的健康生成潜力如何可能比欧洲式健康城市更显著。

#h2([5　网络与系统变革的框定与企业家精神])

于是，这把我们带到下一个受政治学启发的的问题：Evans 和 Davies（1999）的十二项行动如何为地方健康创造持久且有意义的政策变革？在一篇理论与方法的“概念验证”论文中（de Leeuw et al., 2018），我们试图展示并绘制其进路的一些认知—信息与网络维度。我们写道，行动者网络与框架网络可以（或应当）相互交织，以识别边界跨越与政策转移企业家精神的机会。

政策网络图或构型并不一定表明政策过程的哪些动态会为政策发展或自愿转移创造新机会。以证据为参考（或基于证据）的政策变革不仅取决于网络结构，也取决于塑造网络维度的行动。也就是说，必须同时考察导致识别并追求解决社会问题之新抱负的协商与合作过程（参见 Leftwich, 1994）。换句话说：个体与组织做了什么来把网络构型改变得对其（政策偏好）有利？

这里不是系统综述政策变革行动相关文献之处，我必然保持简短与折衷。Laumann 和 Knoke（1987）绘制了美国两个政策领域（卫生与能源）。他们发现，部署更多人员来扫描并预期其他网络要素的组织行为与特定政策过程干预的行动者，能更好地实现其抱负——他们预期、先发制人并反击政策过程变革。John Kingdon（1984）著名地识别出“政策企业家”，他们参与“替代方案具体化”过程，把同名多源流中的行动者与事件连接起来。这些个体——他们很可能充当社会与政治企业家制度的功能——被不同地描述（如 Skok, 1995）为“议题发起者”“政策经纪人”“战略家”或“看守人”，此外还有“边界工作者”与“议题管理者”——他们围绕同一现实的不同版本连接、断开并重新连接网络中的参与者（Knight & Lyall, 2013）。我在本章涵盖的地方卫生政策研究（如另见 de Leeuw & Lin, 2017; Hoeijmakers et al., 2007）表明，这些视角与角色在地方层面比在国家或全球层面更敏锐、更可触知。

这一政策能动性维度的共同点是运用相关语言的能力。这再次并非证据—政策—实践话语中的新理论命题。Stone（1997）广泛论述词语、修辞与象征在政策过程中的力量；Khayatzadeh-Mahani 等人（2017）最近表明，词语可以充当“协作磁铁”；而世界各地涌现的、旨在助推公民采纳政府偏好行动的新行为经济学单位（Frain & Tame, 2017）把语言——而非金钱激励或其他“硬”政策工具——作为其最突出的变革工具。事实上，对（感知）现实的特定框定是个体、群体、社区与政治系统理解世界的关键技术（Entman, 1993）。掌握话语、框定与讲故事的技艺，很可能正是成功桥接被建构为“证据”之物与解决社会问题的协商努力（即“政策”）之间联结的关键，正如 Davidson（2017）敏锐展示的那样。他引用南非前公共保护官 Thuli Madonsela 律师的一条推文（2017 年 7 月 4 日）：“对于想要真相的人，足够的证据就足够了；但对于不想要真相的人，压倒性的证据也不够。”这呼应了著名经济学家 John Maynard Keynes 近乎格言式的洞见：“政府最恨的莫过于消息灵通；因为这使作出决定的过程复杂困难得多。”（Keynes & Moggridge, 1982）

用古希腊关于“知晓”的视角来说，促使政策变革的可能只是 episteme“事实”，但也有 sophia“智慧”、phronesis“政治精明”、techne“技能”，甚至 parrhesia“向权力说真话”及其组合（Sharpe, 2007）。看来有效的操作者——尤其是地方层面的——认识到两件事：

#blist(
  [我们面对的是驱动或受政策过程影响的复杂、动态、相互依赖且相互关联的行动者群体；],
  [在塑造政策过程的众多工具中，对话语的理解以及语言与象征的动员和共鸣是关键（Pearce et al., 2014）。],
)

借助符号互动论视角，我假设通过政策网络分析识别出的派系或集群也共享在语言、象征与框架中建构的世界观。例如，在描述内科特定诊断周围公共选择的政策网络中，集群可能包括放射科医生、胃肠科医生、医院管理者、实验室人员与卫生经济学家。他们各自对什么创造“证据”有自己的看法。在上面关于政策转移五个维度的讨论语境中，Haas（1992）这类理论家会称它们为一个认识共同体；Laumann 和 Knoke（1987）则干脆把它们框定为一个政策子领域。每个群体都有其特定训练、学科基础、职业归属与认证机制，以及对什么构成“真理”的看法。如果大量的语言／象征／框架在网络结构中被共享，政策发展过程产生切实政策结果的可能性将大大增强。

在我们的概念验证工作中，我们表明政策网络结构与能动性可以被分离然后交织，以展示政策网络精英中的不同位置如何为政策变革而连接。在我前面描述的联结类别中，我们遇到了边界跨越者与政策企业家。有效者既能看清结构（网络构型），又能介入一个政策发展环境的话语（与该政策网络领域相关的框架集合）：如果每个派系独特的语言表征没有任何共同性，就没有理由或机会有意义地参与任何政策话语。简言之，我们会对一个看似混乱的事业之边界与跨越参数都感兴趣（Rütten et al., 2017）。

现存关于边界跨越的文献往往聚焦于公共服务提供的复杂问题，用 Williams（2011, p. 27）的话说，涉及：

#block(width: 92%, inset: (left: 0.8em, right: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.6pt)
  “人们与组织共同合作以管理和处理共同议题，促进公共服务的更好协调与整合，减少重复，最佳利用稀缺资源，填补服务提供空白并满足未满足的需求。”在服务提供或政策参与中的边界跨越者占据相互关联的角色：联络者、企业家、解释者／沟通者与组织者。（Williams, 2002）
]

我们的概念验证分析基于单个卫生政策案例研究，证明了整合网络结构分析与一种网络能动性分析的可行性（Browne et al., 2017）。未来研究的一个重要领域是使用这些网络进路识别出的边界跨越者／政策企业家／政策经纪人的角色。基于我们的分析，我们假设框架重叠之处代表边界跨越者转变政策话语、进而重新配置网络的机会。现在我们已经证明对政策网络结构与能动性的双重分析是可行的，边界跨越者桥接政策—证据联结的潜力需要得到经验检验。此类研究对推进政策网络理论有价值，并可能帮助从事倡导的草根组织更有效地影响政策议程，把证据整合进政策制定。

把“证据”移入“政策”的地形并不是一张仅靠传统科学洞见就能导航的一维地图，如知识转化视角的核心所声称的那样。其景观是多维的，只有考虑其不断变化的性质才能被充分欣赏。我们叠加政策叙事地形学的网络结构与能动性的努力，为边界跨越者与政策企业家的工具箱增添了一个潜在重要的罗盘。

#h2([6　地方如何更好？])

地方更好。这里不只是收集垃圾的地方（Barber, 2013）。政策失败与成功更容易被识别与沟通。利益相关者的多样性可能更容易被识别并参与。研究、政策与实践之间的联结变得可见且可能更紧迫。问题需要解决，政策可以制定。网络治理与管理的组织更直截了当，政策转移可以在公交线路或地铁线上的站点之间发生，因为管辖区域更近、更紧密。民族国家受制于僵化的福利国家范式，而地方有潜力挣脱（de Leeuw, 2021b）。

当然，这是对这一问题的玫瑰色铸造。许多挑战依然存在，地方机构未能透明和／或退入密封的官僚围墙大院。社会本身也可能未能拥抱并利用其机会。随着社会资本程度不断降低（Putnam, 2000），一种令人窒息的怠惰降临到世界各地社区，向内看的利己主义取代了对共同体的感觉与信念。社区参与政策制定、参与民主制度、让自己的声音被听见以推动系统变革，似乎比以往任何时候都更遥远。互联网时代把许多人驱入点击主义与黑客行动主义的怀抱，作为社会关切的大多数个体表达（George & Leidner, 2019）。联结的研究维度已受到另类事实与假新闻框定的压力（de Leeuw, 2018）。然而，地方仍然更好。

地方政府与地方机构（如体育俱乐部、狗公园、咖啡馆与餐馆、理发店）仍然是政治组织以及社会与政治情感交换的引爆点。在那些实体与虚拟场所中每个人都有角色。它们创造并维持健康——非常符合《渥太华宪章》“场所”凝视的精神。良好的地方政府——以及良好的地方治理——仍有机会挑战、建设并利用公民社会的潜力。这甚至延伸到通常标为“公民”之外：我们往往忘记（事实上在前面的论证中一直隐含假设），“本地人”就是“公民”。但在世界许多地方，本地人没有权利，可见度也非常有限。他们作为贫民窟居民生活在隐蔽城市中（WHO & UN Habitat, 2010）。但对他们而言，在没有地方政府支持的情况下，技术通过 IT 增强的移动电话应用来救援，这些应用生成数据并创造声音（Corburn & Karanja, 2014）。

地方更好——因为更敏锐的政策议程设置、使权力差异更可见的机会、接触政策学习与转移，以及仅仅每个人都更有机会被听见这一事实。通过在开放的治理网络中相互尊重，并通过系统发展与应用政治学的理论与经验框架，我们可以为更好的地方健康而参与更好的政策。

#h2([参考文献])

#set text(size: 9.3pt)
#ref-entry[Acuto, M., & Leffel, B. (2020). Understanding the global ecosystem of city networks. *Urban Studies*, 0042098020929261.]
#ref-entry[Acuto, M., Kosovac, A., Pejic, D., & Jones, T. L. (2021). The city as actor in UN frameworks: Formalizing ‘urban agency’ in the international system? *Territory, Politics, Governance*. https://doi.org/10.1080/21622671.2020.1860810]
#ref-entry[Barber, B. R. (2013). *If mayors ruled the world: Dysfunctional nations, rising cities*. Yale University Press.]
#ref-entry[Bemelmans-Videc, M. L., Rist, R. C., & Vedung, E. O. (Eds.). (2011). *Carrots, sticks, and sermons: Policy instruments and their evaluation* (Vol. 1). Transaction Publishers.]
#ref-entry[Bernier, J., Rock, M., Roy, M., Bujold, R., & Potvin, L. (2006). Structuring an inter-sector research partnership: A negotiated zone—Reply to commentaries. *Soz Praventiv Medicine, 51*, 352–354.]
#ref-entry[Booth, T. (1988). *Developing policy research*. Gower Publishing.]
#ref-entry[Brenner, N. (2019). *New urban spaces: Urban theory and the scale question*. Oxford University Press.]
#ref-entry[Browne, J., de Leeuw, E., Gleeson, D., Adams, K., Atkinson, P., & Hayes, R. (2017). A network approach to policy framing: A case study of the National Aboriginal and Torres Strait Islander Health Plan. *Social Science & Medicine, 172*, 10–18.]
#ref-entry[Cairney, P. (2013). Standing on the shoulders of giants: How do we combine the insights of multiple theories in public policy studies? *Policy Studies Journal, 41*(1), 1–21.]
#ref-entry[Cairney, P., & Oliver, K. (2020). How should academics engage in policymaking to achieve impact? *Political Studies Review, 18*(2), 228–244.]
#ref-entry[Camagni, R., & Capello, R. (2004). The city network paradigm: Theory and empirical evidence. *Contributions to Economic Analysis, 266*, 495–529.]
#ref-entry[Choi, C. K., Pang, T., Lin, V., Puska, P., Sherman, G., Goddard, M., Ackland, M. J., Sainsbury, P., Stachenko, S., Morrison, M., & Clottey, C. (2005). Can scientists and policy-makers work together? *Journal of Epidemiology and Community Health, 59*(8), 632–637.]
#ref-entry[Cobb, R. W., & Elder, C. D. (1983). *Participation in American politics: The dynamics of agenda-building*. The Johns Hopkins University Press.]
#ref-entry[Cobb, R. W., & Elder, C. D. (1971). The politics of agenda-building: An alternative perspective for modern democratic theory. *The Journal of Politics, 33*(4), 892–915.]
#ref-entry[Corburn, J., & Karanja, I. (2014). Informal settlements and a relational view of health in Nairobi, Kenya: Sanitation, gender and dignity. *Health Promotion International, 31*(2), 258–269.]
#ref-entry[Davidson, B. (2017). Storytelling and evidence-based policy: Lessons from the grey literature. *Palgrave Communications, 3*, 17093.]
#ref-entry[Davies, W. K. D. (Ed.). (2015). *Theme cities: Solutions for urban problems*. Springer.]
#ref-entry[de Leeuw, E. (2015). Intersectoral action, policy and governance in European Healthy Cities. *Public Health Panorama, 1*(2), 175–182.]
#ref-entry[de Leeuw, E. (2017). Cities and health from the neolithic to the anthropocene. In E. De Leeuw & J. Simos (Eds.), *Healthy cities—The theory, policy, and practice of value-based urban planning* (pp. 3–30). Springer.]
#ref-entry[de Leeuw, E. (2018). The short-sighted sycophant’s selfie. *Health Promotion International, 33*(1), 1–5.]
#ref-entry[de Leeuw, E. (2021a, August 25). Intersectoral action. *Oxford Bibliographies*. https://doi.org/10.1093/OBO/9780199756797-0203]
#ref-entry[de Leeuw, E. (2021b, August 27). Inequity in health—We can’t handle the truth. *Croakey* (editor: J. Doggett).]
#ref-entry[de Leeuw, E., & Lin, V. (2017). Local health planning and governance. In E. de Leeuw & J. Simos (Eds.), *Healthy cities—The theory, policy, and practice of value-based urban planning* (pp. 395–405). Springer.]
#ref-entry[de Leeuw, E., & Polman, L. (1995). Health policy making: The Dutch experience. *Social Science & Medicine, 40*(3), 331–338.]
#ref-entry[de Leeuw, E., & Simos, J. (Eds.). (2017). *Healthy cities—The theory, policy, and practice of value-based urban planning*. Springer.]
#ref-entry[de Leeuw, E., & Skovgaard, T. (2005). Utility-driven evidence for healthy cities: Problems with evidence generation and application. *Social Science & Medicine, 61*, 1331–1341.]
#ref-entry[de Leeuw, E., Browne, J., & Gleeson, D. (2018). Overlaying structure and frames in policy networks to enable effective boundary spanning. *Evidence & Policy: A Journal of Research, Debate and Practice, 14*(3), 537–547.]
#ref-entry[de Leeuw, E., McNess, A., Crisp, A. B., & Stagnitti, K. (2008). Theoretical reflections on the nexus between research, policy and practice. *Critical Public Health, 18*(1), 5–20.]
#ref-entry[de Leeuw, E., McNess, A., Stagnitti, K., & Crisp, B. (2007). *It’s research, Jim, but not as we know it: Acting at the nexus—Integration of research, policy and practice*. Deakin University.]
#ref-entry[de Leeuw, E., Simos, J., & Forbat, J. (2020). Urban health and healthy cities today. In D. McQueen (Ed.), *Oxford research encyclopedia of global public health*. Oxford University Press.]
#ref-entry[de Leeuw, E. J. (1989). *Health policy: An exploratory inquiry into the development of policy for the new public health in the Netherlands*. Maastricht University.]
#ref-entry[Dolowitz, D., & Marsh, D. (1996). Who learns what from whom: A review of the policy transfer literature. *Political Studies, 44*(2), 343–357.]
#ref-entry[Entman, R. M. (1993). Framing: Toward clarification of a fractured paradigm. *Communication, 43*(4), 51–58.]
#ref-entry[Evans, M., & Davies, J. (1999). Understanding policy transfer: A multi-level, multi-disciplinary perspective. *Public Administration, 77*(2), 361–385.]
#ref-entry[Farrington, J. L., Faskunger, J., & Mackiewicz, K. (2015). Evaluation of risk factor reduction in a European City Network. *Health Promotion International, 30*(suppl_1), i86–i98.]
#ref-entry[Frain, A., & Tame, R. (2017, July 4). Government behavioural economics ‘nudge unit’ needs a shove in a new direction. *The Conversation Australia*.]
#ref-entry[Gaißert, E. (1909). Gesundheitspolizei. In *Leitfaden für Polizeibeamte in Frage- und Antwortform* (pp. 72–86). Springer.]
#ref-entry[George, J. J., & Leidner, D. E. (2019). From clicktivism to hacktivism: Understanding digital activism. *Information and Organization, 29*(3), 100249.]
#ref-entry[Glasgow, S., & Schrecker, T. (2016). The double burden of neoliberalism? Noncommunicable disease policies and the global political economy of risk. *Health & Place, 39*, 204–211.]
#ref-entry[Goumans, M., & Springett, J. (1997). From projects to policy: ‘Healthy Cities’ as a mechanism for policy change for health? *Health Promotion International, 12*(4), 311–322.]
#ref-entry[Greenhalgh, T., & Wieringa, S. (2011). Is it time to drop the ‘knowledge translation’ metaphor? A critical literature review. *Journal of the Royal Society of Medicine, 104*(12), 501–509.]
#ref-entry[Haas, P. M. (1992). Introduction: Epistemic communities and international policy coordination. *International Organization, 46*(1), 1–35.]
#ref-entry[Hancock, T., & Duhl, L. (1986). *Promoting health in the urban context* (WHO Healthy Cities Papers No. 1). FADL Publishers.]
#ref-entry[Hancock, T. (2017). Healthy cities emerge: Toronto–Ottawa–Copenhagen. In E. De Leeuw & J. Simos (Eds.), *Healthy cities—The theory, policy, and practice of value-based urban planning* (pp. 63–73). Springer.]
#ref-entry[Hanney, S. R., Gonzalez-Block, M. A., Buxton, M. J., & Kogan, M. (2003). The utilisation of health research in policy-making: Concepts, examples and methods of assessment. *Health Research Policy and Systems, 1*(2).]
#ref-entry[Harris, P., Baum, F., Friel, S., Mackean, T., Schram, A., & Townsend, B. (2020). A glossary of theories for understanding power and policy for health equity. *Journal of Epidemiology and Community Health, 74*(6), 548–552.]
#ref-entry[Hawkins, B., Holden, C., & Mackinder, S. (2020). Policy transfer in the context of multi-level governance. In *The battle for standardised cigarette packaging in Europe* (pp. 17–44). Palgrave Pivot.]
#ref-entry[Hill, M., & Hupe, P. (2006). Analysing policy processes as multiple governance: Accountability in social policy. *Policy & Politics, 34*(3), 557–573.]
#ref-entry[Hoeijmakers, M., de Leeuw, E., Kenis, P., & De Vries, N. K. (2007). Local health policy development processes in the Netherlands: An expanded toolbox for health promotion. *Health Promotion International, 22*(2), 112–121.]
#ref-entry[James, O., & Lodge, M. (2003). The limitations of ‘policy transfer’ and ‘lesson drawing’ for public policy research. *Political Studies Review, 1*(2), 179–193.]
#ref-entry[Jayne, M., Hubbard, P., & Bell, D. (2011). Worlding a city: Twinning and urban theory. *City, 15*(1), 25–41.]
#ref-entry[Keynes, J. M., & Moggridge, D. (1982). *The collected writings of John Maynard Keynes. Volume 21: Activities 1931–1939; world crisis and policies in Britain and America*. Macmillan and Cambridge University Press.]
#ref-entry[Khayatzadeh-Mahani, A., Labonté, R., Ruckert, A., & de Leeuw, E. (2017). Using sustainability as a collaboration magnet to encourage multi-sector collaborations for health. *Global Health Promotion*. https://doi.org/10.1177/1757975916683387]
#ref-entry[Kim, J., de Leeuw, E., Harris-Roxas, B., & Sainsbury, P. (2020). The three paradigms on urban health. *European Journal of Public Health, 30*(Suppl 5). https://doi.org/10.1093/eurpub/ckaa166.155]
#ref-entry[Kingdon, J. W. (1984). *Agendas, alternatives, and public policies*. Little, Brown.]
#ref-entry[Klijn, E.-H., & Koppenjan, J. F. M. (2006). Institutional design: Changing institutional features of networks. *Public Management Review, 8*(1), 141–160.]
#ref-entry[Knight, C., & Lyall, C. (2013). Knowledge brokers: The role of intermediaries in producing research impact. *Evidence & Policy, 9*, 309–316.]
#ref-entry[Laframboise, H. (1990). Non-participative policy development: The genesis of “A New Perspective on the Health of Canadians.” *Journal of Public Health Policy, 11*(3), 316–322.]
#ref-entry[Laumann, E. O., & Knoke, D. (1987). *The organizational state: Social choice in national policy domains*. University of Wisconsin Press.]
#ref-entry[Leftwich, A. (1994). Governance, the state and the politics of development. *Development and Change, 25*, 363–386.]
#ref-entry[Lin, V., & Gibson, B. (2003). *Evidence-based health policy: Problems and possibilities*. Oxford University Press.]
#ref-entry[Lipsky, M. (2010). *Street-level bureaucracy: Dilemmas of the individual in public service*. Russell Sage Foundation.]
#ref-entry[Mayer, B. (2019). The state of the Netherlands v. Urgenda Foundation: Ruling of the court of appeal of The Hague (9 October 2018). *Transnational Environmental Law, 8*(1), 167–192.]
#ref-entry[McKeown, T. (1976). *The role of medicine: Dream, mirage, or nemesis?* Princeton University Press.]
#ref-entry[Milio, N. (1981a). *Promoting health through public policy*. F.A. Davis.]
#ref-entry[Milio, N. (1981b). Promoting health through structural change: Analysis of the origins and implementation of Norway’s farm-food-nutrition policy. *Social Science & Medicine. Part A: Medical Psychology & Medical Sociology, 15*(5), 721–734.]
#ref-entry[Mulder, M. (1977). *The daily power game*. Martinus Nijhoff.]
#ref-entry[Murthy, S. L. (2019). States and cities as norm sustainers: A role for subnational actors in the Paris Agreement on climate change. *Virginia Environmental Law Journal, 37*, 1.]
#ref-entry[Nahapiet, J., & Ghoshal, S. (1998). Social capital, intellectual capital, and the organizational advantage. *Academy of Management Review, 23*(2), 242–266.]
#ref-entry[Nilsen, P., Ståhl, C., Roback, K., & Cairney, P. (2013). Never the twain shall meet?—A comparison of implementation science and policy implementation research. *Implementation Science, 8*(1), 63.]
#ref-entry[Nutbeam, D., & Catford, J. (1987). The Welsh Heart Programme evaluation strategy: Progress, plans and possibilities. *Health Promotion International, 2*(1), 5–18.]
#ref-entry[Pearce, W., Wesselink, A., & Colebatch, H. (2014). Evidence and meaning in policymaking. *Evidence & Policy, 10*(2), 161–165.]
#ref-entry[Pinto, M., Macedo, M., Macedo, P., Almeida, C., & Silva, M. (2015). The lifecycle of a voluntary policy innovation: The case of local Agenda 21. *Journal of Management and Sustainability, 5*, 69.]
#ref-entry[Provan, K. G., & Kenis, P. (2008). Modes of network governance: Structure, management, and effectiveness. *Journal of Public Administration Research and Theory, 18*(2), 229–252.]
#ref-entry[Puska, P. (2002). Successful prevention of non-communicable diseases: 25 year experiences with North Karelia Project in Finland. *Public Health Medicine, 4*(1), 5–7.]
#ref-entry[Putnam, R. D. (2000). *Bowling alone: The collapse and revival of American community*. Simon & Schuster.]
#ref-entry[Richter, R., Giroldi, E., Jansen, J., & van der Weijden, T. (2020). A qualitative exploration of clinicians’ strategies to communicate risks to patients in the complex reality of clinical practice. *PLoS One, 15*(8), e0236751.]
#ref-entry[Rodríguez, M. A., Marmot, M. G., de Snyder, V. N. S., Galvão, L. A., Avellaneda, X., del Rocio Saenz, M., Dubois, A. M., Tarzibachi, E., Ritterbusch, A. E., Castro, A., & Plough, A. (2019). The transformative potential of strategic partnerships to form a Health Equity Network of the Americas. *Ethnicity & Disease, 29*(Suppl 1), 153–158.]
#ref-entry[Rütten, A., Frahsa, A., Abel, T., Bergmann, M., de Leeuw, E., Hunter, D., Jansen, M., King, A., & Potvin, L. (2017). Co-producing active lifestyles as whole-system-approach: Theory, intervention and knowledge-to-action implications. *Health Promotion International*. https://doi.org/10.1093/heapro/dax053]
#ref-entry[Sabatier, P. A. (1999). Introduction: The need for better theories. In P. A. Sabatier (Ed.), *Theories of the policy process*.]
#ref-entry[Sharpe, M. (2007). A question of two truths? Remarks on parrhesia and the ‘political-philosophical’ difference. *Parrhesia, 2*, 89–108.]
#ref-entry[Skok, J. E. (1995). Policy issue networks and the public policy cycle: A structural-functional framework for public administration. *Public Administration Review, 55*, 325–332.]
#ref-entry[Snow, J. (1855). *On the mode of communication of cholera*. John Churchill.]
#ref-entry[Stone, D. A. (1997). *Policy paradox: The art of political decision making* (Vol. 13). W. W. Norton.]
#ref-entry[Stone, D., Porto de Oliveira, O., & Pal, L. A. (2020). Transnational policy transfer: The circulation of ideas, power and development models. *Policy and Society, 39*(1), 1–18. https://doi.org/10.1080/14494035.2019.1619325]
#ref-entry[Straus, S. E., Tetroe, J., & Graham, I. (2009). Defining knowledge translation. *Canadian Medical Association Journal, 181*(3–4), 165–168.]
#ref-entry[Studlar, D. T. (2015). Punching above their weight through policy learning: Tobacco control policies in Ireland. *Irish Political Studies, 30*(1), 41–78.]
#ref-entry[Sutton, R. (1999). *The policy process: An overview*. Overseas Development Institute.]
#ref-entry[True, J. L., Jones, B. D., & Baumgartner, F. R. (2019). Punctuated-equilibrium theory: Explaining stability and change in public policymaking. In *Theories of the policy process* (pp. 155–187). Routledge.]
#ref-entry[Tsouros, A. D. (1991). *World Health Organization Healthy Cities project: A project becomes a movement, review of progress 1987 to 1990*. World Health Organization Regional Office for Europe.]
#ref-entry[Van Buuren, M. W., & Edelenbos, J. (2004). Conflicting knowledge: Why is joint knowledge such a problem? *Science and Public Policy, 31*(4), 289–299.]
#ref-entry[Villermé, L.-R. (1840). *Tableau de l’état physique et moral des ouvriers employés dans les manufactures de coton, de laine et de soie*. Forgotten Books Classic Reprint.]
#ref-entry[WHO. (1978). *Alma-Ata 1978: Primary health care*. World Health Organization.]
#ref-entry[WHO & UN Habitat. (2010). *Hidden cities: Unmasking and overcoming health inequities in urban settings*. WHO & UN Habitat.]
#ref-entry[Williams, P. (2002). The competent boundary spanner. *Public Administration, 80*, 103–124.]
#ref-entry[Williams, P. (2011). The life and times of a boundary spanner. *Integrated Care, 19*(3), 26–33.]
#ref-entry[World Health Organization, Canada, H., & Association, C. P. H. (1986). Ottawa charter for health promotion. *Bulletin of the Pan American Health Organization (PAHO), 21*(2), 200–204.]
