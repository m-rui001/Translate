#import "../template.typ": *

// ============================================================
//  第 7 章  官方统计中应用机器学习的法律含义
// ============================================================

#chapter-head(7, [官方统计中应用机器学习的法律含义], [Legal Implications for the Use of Machine Learning in Official Statistics])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *莱昂·克勒格*（Leon Krög）\
    曼海姆大学，德国曼海姆 \
    电子邮箱：leon.kroeg\@uni-mannheim.de
  ]
]

== 7.1　德国官方统计的相关性与目的

统计构成任何现代而高效社会所必需的基础设施。从法律#footnote[BT-Drs. 10/5345, 第 13 页。]角度看统计，就绕不开德国联邦宪法法院（Bundesverfassungsgericht, BVerfG）1983 年关于普查的裁决，该裁决处理了统计调查对基本权利的侵害（Kühling 2023, 导论, 边码 122m）。在该裁决中，法院指出，基于社会国家原则的国家政策不得简单地把经济、社会与生态变化当作不可改变的天命来接受。#footnote[BVerfGE 65, 1 (47)。] 作为信息工具与来源，官方统计为政治决策提供必要的信息基础。它们既为政府行动、也为形成个人意见提供信息基础，因为它们“原则上使每个人都能观察和评估社会、经济与生态现象”（Radermacher 2017）。

然而，统计受如下原则约束：统计调查必须以结构化、匿名化的形式再现数据。#footnote[BT-Drs. 10/5345, 第 13 页；BVerfGE 65, 1 (53, 54)。] 官方统计提供关于群体现象的结果，并不用于呈现直接与个人或机构相关的信息。因此，基于这些表征所作的决策并非针对个案，而是观察并处理影响整个社会的问题（Kühling and Schmid 2023, § 1 BStatG, 边码 7, 11）。同时，统计应当与方法论讨论的当前状况保持一致，即使用现代数据处理方法并开发新的知识来源。#footnote[BVerfGE 65, 1 (55, 56)；BVerfGE 150, 1 (110)。]

在裁决中，联邦宪法法院还处理了公共机构进行数据收集的原则。例如，裁决认为，为统计目的收集数据时，对目的限定适用特殊规则，因为统计的本质就在于数据经处理后用于不同目的。#footnote[BVerfGE 65, 1 (47)。] 法院在最近关于 2011 年普查的判例法中确认了这种对目的限定的放宽。#footnote[BVerfGE 150, 1 (108)。] 1983 年普查裁决被视为德国数据保护法领域的里程碑式裁决。

联邦宪法法院把统计定义为为国家目的对数据与事实进行的有条理的收集、汇编、呈现与评估。#footnote[BVerfGE 150, 1 (79)。] 对内部事实与事件的引用以及政治评价与意见，只要具有纯功能性，也可以构成统计的一部分。#footnote[BVerfGE 8, 104 (111)。] 官方统计的目的是收集事实材料，而不是促成政治行动或活动。#footnote[BVerfGE 8, 104 (111)。] 它们局限于对一般发展与现象的抽象呈现（Kühling and Schmid 2023, § 1 BStatG, 边码 7）。

根据《联邦统计法》（Bundesstatistikgesetz, BStatG）第 1 条，德国官方统计在履行任务时受中立性、客观性与专业独立性原则约束。#footnote[这些原则与（EC）第 223/2009 号条例（关于欧洲统计的条例）的原则一致。该条例还把这些原则扩展到可靠性、保密性与成本效益。] 中立性要求不得偏袒个别第三方利益。客观性要求以系统、可靠且无偏的方式编制与传播联邦统计。专业独立性尤其适用于程序、定义、方法与来源，以及一切形式传播的时机与内容（Kühling and Schmid 2023, § 1 BStatG, 边码 19 及以下）。

== 7.2　数据保护在官方统计中的重要性

普查裁决背后的基本思想之一是，人口统计应当尽可能少地给公民个人造成负担。法院从德国《基本法》（Grundgesetz, GG）第 2 条第 1 款与第 1 条第 1 款推导出的信息自决基本权利，保护个人免受官方机构的信息处理（Schantz and Wolff 2017, 边码 153）。它让个人自行决定披露关于自己的什么信息。#footnote[BVerfGE 65, 1 (43)。] 然而，该基本权利并不提供不受限制的免受干预保护，因为个体现实也部分是社会的一个映照，从而服务于公众。#footnote[德国宪法第一部分保护公民免受公共机构干涉这些权利的行为。] 应当采取适当措施，确保干预程度尽可能低。#footnote[BVerfGE 65, 1 (43, 44)。]

不过，根据联邦宪法法院的观点，官方统计被禁止建立个人的全面人格画像。#footnote[BVerfGE 65, 1 (53)。] 如果这成为可能，就可能产生威吓效应，因为公民将不再知道“谁知道自己什么信息、何时以及因何场合知道”，#footnote[BVerfGE 65, 1 (42, 43)；BVerfGE 115, 166 (188)。] 这可能限制他们行使个人基本权利。因此，统计保密可以被描述为“官方统计的基础”（Dorer et al. 1988, § 16 BStatG, 边码 1）。官方统计的任务是描绘并从统计上表征不再与个人相关的群体现象。抽象—一般的呈现不得服务于行政执行目的，因为后者旨在针对个人（Kühling and Schmid 2023, § 1 BStatG, 边码 11）。

作为上述信息自决基本权利的表达，BStatG 第 16 条要求对联邦官方统计的个人统计数据进行保密（Kühling and Sauerborn 2023, § 16 BStatG, 边码 1）。它构成了对受访者提供信息义务以及统计调查的确切目的无法事先精确界定这一事实的平衡（Kühling 2023, 导论, 边码 43）。#footnote[BVerfGE 65, 1 (48)。]

个人统计数据的保密也是《欧洲统计行为准则》的一部分。#footnote[Publications Office of the European Union (2018)：European Statistics Code of Practice for National Statistical Institutes and Eurostat (EU statistical authority)，由欧洲统计系统委员会于 2017 年 11 月 16 日通过；见 https://ec.europa.eu/eurostat/documents/4031688/8971242/KS-02-18-142-EN-N.pdf，截至 2025 年 1 月 24 日。] 该准则第 5 条要求通过统计机构一方的措施、法律义务以及统计机构员工的自愿承诺来保护数据与个人数据的保密。尽管该准则不是有约束力的法律行为，但它在（EC）第 223/2009 号条例第 1 条、第 2 条第 1 款与第 11 条中被提及，该条例也被称为“统计框架条例”（Kingreen 2022, Art. 338 TFEU, 边码 3；Kühling 2023, 导论 BStatG, 边码 77）。

=== 7.2.1　《通用数据保护条例》

由于统计生产需要收集和存储——因而需要处理——个人数据（例如在普查中），《通用数据保护条例》#footnote[欧洲议会和理事会 2016 年 4 月 27 日关于自然人个人数据处理及此类数据自由流动的第（EU）2016/679 号条例，并废止第 95/46/EC 号指令（《通用数据保护条例》），OJ L 119/1, 4.5.2016。]（GDPR）适用。该条例在欧盟成员国建立了统一的法律框架，旨在通过数据主体的权利和数据处理者的义务来保障《欧盟运行条约》第 16 条下的欧洲数据保护基本权利。#footnote[TFEU 指《欧盟运行条约》，是欧盟初级法渊源之一。] GDPR 既适用于自动化处理，也适用于个人数据的手动处理。

然而，对官方统计领域，只要数据主体的利益得到保护，GDPR 规定了特定的优待。这些优待的实施部分通过开放条款留给成员国。该条例意义上的统计应理解为对经验数据的有条理处理（Buchner and Tinnefeld 2024, Art. 89, 边码 15）。

GDPR 第 89 条第 1 款要求在为统计目的处理个人数据时采取适当保障措施，以保护数据主体的权利与自由。这些保障措施#footnote[关于这些保障的范围与程度，另见 Weichert (2020)。]包括对个人数据的广泛匿名化#footnote[GDPR 序言第 26 条把匿名数据定义为“不涉及已识别或可识别自然人的信息，或经匿名化处理以致数据主体无法或不再可识别的个人数据”。]以及作为替代的假名化#footnote[GDPR 第 4 条第 5 项对此定义如下：“‘假名化’指以如下方式处理个人数据：不使用附加信息即无法再把个人数据归属于特定数据主体，前提是此类附加信息单独保存，并受技术与组织措施约束，以确保个人数据不被归属于已识别或可识别的自然人。”]（Pauly 2021, Art. 89 GDPR, 边码 13）。特别是，GDPR 第 89 条第 2 款允许限制数据主体的权利，只要这些权利的行使会显著损害统计目的或使统计目的无法实现。当这些权利被过度行使，导致相关数据控制者承担高额行政负担或使其失去数据基础时，尤其可以想见这一点（Pauly 2021, Art. 89 GDPR, 边码 14）。特定目的是否实际上受到限制甚至无法实现，取决于对个案的预测（Pauly 2021, Art. 89 GDPR, 边码 14）。

另一项例外涉及数据处理的目的限定。原则上，GDPR 第 5 条第 1 款 b 项要求为使用个人数据规定特定、明确且合法的目的。如果打算进一步处理，通常需要依照 GDPR 第 6 条第 4 款进行兼容性检验。不过，为统计目的的进一步处理被视为兼容——受 GDPR 第 89 条保障措施的约束——除非该目的也可以用匿名数据实现（Buchner and Tinnefeld 2024, Art. 89 GDPR, 边码 21）。

当 GDPR 提及用于统计目的的数据时，它假定这些数据在发布时不再属于个人数据（见序言第 162 条第 3–5 句）。因此，该优待仅在此情形下适用。收集与处理期间可能仍然存在的个人关联，通过将辅助信息#footnote[辅助数据用于统计的技术实施，并使识别个人成为可能，主要用于最初核实所收集的数据并允许查询。辅助特征例如姓名、姓氏或地址。见 Dorer et al. (1988, § 10 BStatG, 边码 4)。]分离用于内部目的而消除——在德国层面，这是 BStatG 第 12 条的要求（Buchner and Tinnefeld 2024, Art. 89 GDPR, 边码 15；Weichert 2020, 第 22, 23 页）。如果聚合统计结果中仍然存在辅助信息，它们就不再享有统计目的的优待（Buchner and Tinnefeld 2024, Art. 89 GDPR, 边码 15, 15a）。

因此，统计中的数据保护服务于维持这种相对于 GDPR 条款的优待，以确保统计高效、正常运转。此外，如果保密程度低，统计的功能也将受到限制：受访者的参与将不再同样准确，并且可以预期出现虚假信息（Couper et al. 2008）。如果没有严格的保密，这可能导致受访公民的合作意愿下降。#footnote[参见 BVerfGE 65, 1 (50)；另见关于《联邦统计法》（BStatG）草案第 16 条的 BT-Drs. 10/534, 第 20 页；Dorer et al. (1988, § 16 BStatG, 边码 4)。]

=== 7.2.2　机器学习对官方统计的优势

技术记者托马斯·拉姆格（Thomas Ramge）把机器学习的精髓总结如下：#footnote[由德文翻译。]

#qblock[
  “在机器学习中，计算机系统在示例中识别模式，并能把其‘发现’迁移到其他示例。通过这种方式，它们学会从数据中得出越来越精确的结论并推导决策”（Ramge 2018, 第 16 页）。
]

在官方统计中使用机器学习是可以设想的，例如用于原本难以或无法人工执行的分类程序。#footnote[#link("https://www.destatis.de/DE/Service/Hauptstadtkommunikation/Zukunft/maschinelles-lernen.html")[https://www.destatis.de/DE/Service/Hauptstadtkommunikation/Zukunft/maschinelles-lernen.html]，截至 2025 年 1 月 24 日。] 这包括对所收集微观数据的编码，#footnote[微观数据也称个体数据，是关于个人及事实情况的信息，例如关于特定个人（其职业、健康状况、成绩等）的信息。在官方统计中，个体数据可见于个人、住户或企业等。个体数据包含一项统计的最大信息量，这使其成为统计学家的原材料（#link("https://www.destatis.de/DE/Service/Statistik-Campus/ESC/mikrodaten.html")[https://www.destatis.de/DE/Service/Statistik-Campus/ESC/mikrodaten.html]，截至 2025 年 1 月 24 日）。] 即把数据分配给官方的系统化数字编码。这通过识别调查数据的文本，然后用算法进行分配来完成。被分类的调查变量可以是不同特征，例如年龄、薪金、职位描述或损伤描述。#footnote[UNECE ML C&C Theme Report, 第 3 页（#link("https://statswiki.unece.org/display/ML/WP1+-+Theme+1+Coding+and+Classification+Report")[https://statswiki.unece.org/display/ML/WP1+-+Theme+1+Coding+and+Classification+Report]，截至 2025 年 1 月 24 日）。] 一个例子是根据职业分类系统分配职业。#footnote[UNECE ML C&C Theme Report, 第 2 页。这是一个关于人员职业归属的分类系统。]

合理性检查提供了另一种可能的应用。这一过程也被称为数据编辑，旨在识别并标记数据中的异常值。#footnote[UNECE HLG-MOS Machine Learning Project Theme report of the editing and imputation group（#link("https://statswiki.unece.org/display/ML/WP1+-+Theme+2+Edit+and+Imputation+Report")[https://statswiki.unece.org/display/ML/WP1+-+Theme+2+Edit+and+Imputation+Report]，截至 2025 年 1 月 24 日）。] 此外，它可以帮助识别以往基于负责员工直觉的合理性检查规则；也可以发现数据中的隐藏结构。#footnote[同前。] 这一过程可以通过使用机器学习来加速。#footnote[UNECE ML WP1 Executive Summary（#link("https://statswiki.unece.org/spaces/ML/pages/293536330/WP1+-+Executive+Summary")[https://statswiki.unece.org/spaces/ML/pages/293536330/WP1+-+Executive+Summary]，截至 2025 年 1 月 24 日）。] 与此密切相关的是插补，即添加或替换（先前识别出的）缺失值或错误值（Preising et al. 2021）。

在考虑官方统计中应用机器学习的法律含义时，必须考虑该技术提供的潜在用途与优势。官方统计需要扩展方法的一个初步迹象是，联邦宪法法院在普查裁决中呼吁持续讨论方法。#footnote[BVerfGE 65, 1 (55)；另见 BT-Drs. 10/5345, 第 13 页。] 其目的是评估技术进步是否正在产生或已经产生能够降低对信息自决基本权利干预深度的调查方法。#footnote[BVerfGE 150, 1 (110, 113, 114)。]

联邦宪法法院警告说，未来方法的发展应当“受到监测，看它们是否能够实现更尊重基本权利的程序”。#footnote[BVerfGE 150, 1 (133)；另见 BVerfGE 65, 1 (55, 56)。] 官方统计的质量手册也包含如下原则：统计过程的方法论必须与科学研究的最新水平相一致（Statistische Ämter des Bundes und der Länder 2021; Dumpert 2021）。全面调查可能导致披露不属于实际调查内容的数据。#footnote[BVerfGE 150, 1 (134)。在有现场访问员的调查中，这可能是可能的，因为访问员可能收到不属于实际调查的信息。] 如有必要，可以使用机器学习以如下方式检查合理性：需要向受访者提出的查询更少，这也会降低对其权利干预的严重程度。

另一个论点是，如果统计机构的员工得到机器学习支持，可以预期人力资源得到更有效的利用（Dumpert 2021）。这将顾及对成本高效行政的普遍利益。它还可能带来更高水平的数据保护，因为更少的人会接触所收集的数据。一方面，在收集频率提高的情况下，这具有优势——由于一项新的统计条例，欧洲层面的社会统计预期会出现这种提高（Söllner and Körner 2022; COM(2023) 31 final）。另一方面，过去几年给政治与社会带来了艰巨任务，仅以新冠大流行、能源危机以及德国城市日益严重的住房短缺来列举并不穷尽。通过使用机器学习缩短统计生产所需时间，可以带来更大的灵活性与适应性（Dumpert and Beck 2017）。这加强了统计作为就关键政策问题作出明智而有依据决策之基础的作用。

=== 7.2.3　使用机器学习带来的数据保护风险

然而，使用机器学习也带来风险。过去已多次表明，仅凭少数几个特征就有可能识别个人。例如，拉塔尼亚·斯威尼（Latanya Sweeney）在攻读博士期间证明，仅基于三个特征就可以清楚识别大部分美国人口。她通过把一家保险公司的健康数据与廉价可得的选民登记名单数据相比较，令人印象深刻地证明了这一点。数据的匹配使得能够无歧义地分类个人，包括马萨诸塞州州长（Sweeney 2002）。

另一个案例涉及 Netflix 发布电影评分，目的是根据用户的历史与评分确定其偏好。得克萨斯大学的阿尔温德·纳拉亚南（Arvind Narayanan）与维塔利·什马季科夫（Vitaly Shmatikov）表明，只要把这些数据与关于人们已经观看过的电影的其他数据相链接，这些数据就足以唯一识别至少部分用户（Narayanan and Shmatikov 2008）。

诸如此类的例子清楚表明，基于少量据称信息价值不大的数据，就可以建立特定的个人关联。如上所述，机器学习能够链接大量数据并在其中识别模式。然而，这种更好地链接数据的能力可能对数据安全构成风险，并使统计数据在个人层面可被归属。因此，值得追问的是，在官方统计中以机器学习形式进行的现代数据处理是否也可能出现此类情况。

上述对调查数据进行编码、合理性检查和插补的过程用于数据准备，即它们大部分发生在辅助特征分离与删除之前，因此数据无论如何仍是个人数据。#footnote[参见 Isfort et al. (2023, § 12 BStatG, 边码 15)；BT-Drs. 10/5348, 18。] 在这方面，这些方法与它们的模拟对应物并无不同。这里同样，只有在检查了值的合理性之后，辅助特征才被分离并在必要时删除。为使任何查询成为可能而快速把数据归属于辅助特征的可能性，必须在合理性检查执行之前一直可用（Dorer et al. 1988, § 12 BStatG, 边码 3）。因此，在这方面，现代机器学习支持的数据处理并不显得不利。

然而，可以设想，用于检查数据的机器学习模型可能存储数据，使得在以后某个时间点重新建立个人关联成为可能（Song et al. 2017）。为防止已删除的辅助特征在删除后通过机器学习算法被恢复，宜使算法只接触调查特征而不接触个人辅助信息。为确保高水平的数据保护，也可以考虑使用已经匿名或合成的数据进行训练（Raji 2021）。

模型也可能要求在训练或应用期间使用辅助特征。在这种情况下，如果为了在成功的合理性检查或编码之后防止通过模型重建而分离并删除辅助特征，就需要随后删除模型数据。这仅仅是因为 BStatG 第 12 条要求不可逆地删除数据（Isfort et al. 2023, § 12 BStatG, 边码 11）。此外，BStatG 第 21 条禁止再识别，也会排除个人关联的恢复。

尽管如此，仍可以设想，使用机器学习算法进行分析可能揭示某种模式，使数据能够再次被归属于单个人。特别是，多个数据集的链接可能导致独特的特征组合。如果模型提供了在以后某个时间点重新建立个人关联的技术可能性，那么由于上述再识别禁令，这将是不被允许的。这就提出了一个问题：仅仅一项禁令是否足以作为保障。

为确定是否可以建立个人关联、从而是否可假定为个人数据而应考虑的手段存在争议（Karg 2025, Art. 4, No. 1, 边码 58；Klar and Kühling 2024, Art. 4 GDPR, 边码 25）。在某些情况下，人们采取绝对理解，即如果控制者或任何第三方拥有建立个人关联的知识，该信息就被视为个人数据（Karg 2025, Art. 4, No. 1, 边码 59；Klar and Kühling 2024, Art. 4 GDPR, 边码 25）。相反，按照个人关联的相对理解，在判断能否建立个人关联时，只应考虑可能被使用（考虑成本和时间等因素）且在具体个案中实际可得的信息（Karg 2025, Art. 4, No. 1, 边码 60）。欧洲法院（ECJ）#footnote[ECJ, 2016 年 10 月 19 日——C-582/14, ECLI:EU:C:2016:779（边码 31–49）。]以及更近判例法中的欧洲普通法院（EGC）#footnote[EGC, 2023 年 4 月 26 日——T-557/20, ECLI:EU:T:2023:219（边码 94–105）。]也认同这一（相对）观点。因此，即便存在技术可能性，也不能假定存在个人关联，因为在理论上可以建立个人关联的情形中，重要的是相对标准。#footnote[ECJ, 2016 年 10 月 19 日——C-582/14, ECLI:EU:C:2016:779（边码 46–49）。] 按照欧洲法院的判例法，必须排除使用非法手段（Karg 2025, Art. 4, No. 1, 边码 66；Klar and Kühling 2024, Art. 4 GDPR, 边码 29）。至少对官方统计而言可以这样假定，因为 BStatG 第 21 条规定了再识别禁令。

总而言之：尽管智能数据处理的使用对匿名性构成抽象威胁，但进一步考察后这一威胁就显得没那么严重。机器学习的使用局限于官方统计领域内部，因此当数据发布时，它不影响对外界的统计保密。使用现代数据技术时再识别也被禁止。因此，在训练模型时必须注意确保使用尽可能少的个人数据。对官方统计员工保密的严格法律要求也排除了他们进行再识别的可能。总体而言，在应用机器学习时可以确保适当的保障。

== 7.3　《人工智能法案》

另一项影响机器学习的监管路径是欧盟的《人工智能（AI）法案》。#footnote[欧洲议会和理事会 2024 年 6 月 13 日规定人工智能统一规则并修改第（EC）第 300/2008 号、第（EU）第 167/2013 号、第（EU）第 168/2013 号、第（EU）2018/858 号、第（EU）2018/1139 号与第（EU）2019/2144 号条例以及第 2014/90/EU 号、第（EU）2016/797 号与第（EU）2020/1828 号指令的第（EU）2024/1689 号条例（《人工智能法案》），OJ L, 2024/1689, 12.7.2024。] 欧盟委员会最初的提案#footnote[COM(2021) 206 final。该提案于 2021 年 4 月 21 日通过。]经过理事会#footnote[见 https://www.consilium.europa.eu/en/press/press-releases/2022/12/06/artificial-intelligence-act-council-calls-for-promoting-safe-ai-that-respects-fundamental-rights/，截至 2025 年 1 月 24 日。]与欧洲议会#footnote[P9_TA(2023)0236；见 https://www.europarl.europa.eu/RegData/seance_pleniere/textes_adoptes/definitif/2023/06-14/0236/P9_TA(2023)0236_EN.pdf，截至 2025 年 1 月 24 日。]的意见而经历了各种修改。该条例于 2024 年 6 月 12 日公布，根据其第 113 条，按惯例在公布后 20 天——即 2024 年 8 月 1 日——生效，并一般从 2026 年 8 月 2 日起适用。作为次级立法的典型特征，该条例分为有助于解释和理解立法行为文本的叙文，以及具有法律约束力的条款。作为一项条例，《人工智能法案》在各个成员国直接适用，不必先由成员国转化为国内法（Chalmers et al. 2024, 第 107 页）。

该条例的目的是按照欧盟价值观为人工智能的开发、使用与营销建立统一规则。#footnote[叙文第 1 条。] 同时，它旨在提供针对人工智能可能造成的风险——无论是有形还是无形——的保护。#footnote[叙文第 4 与第 5 条。] 一方面，《人工智能法案》被视为一项必要的监管措施，旨在遏制一个增长（过）快的技术领域的风险。另一方面，它被视为创新的障碍，并有人担心可能的过度监管会导致科技公司迁移（Bomhard and Siglmüller 2024; Hacker 2023）。

=== 7.3.1　《人工智能法案》的范围与结构

属人适用范围由第 2 条界定，不仅包括人工智能系统的提供者，也包括运营者和进口商。基于机器学习模型在内部开发并用于自身目的这一假设，联邦统计局将被视为人工智能系统的提供者（第 3 条第 3 项），并在地域上也属于该条例的范围，因为计划中的人工智能系统将在欧盟内使用（第 1 条第 1 款 a 项）。

第 3 条随后给出了条例所用术语的定义，并在其第 1 项中首先界定了“人工智能系统”一词。委员会的草案仍通过引用附件一运作，而最终的立法行为则对人工智能系统作了终局性定义：该定义旨在把它与传统软件特别是算法区分开来。#footnote[叙文第 12 条。] 决定性因素在于，人工智能系统是基于机器的，能够以一定程度自主行动，并具有基于其输入值推断#footnote[Steen (2024) 解释了推断如何运作，以及为什么它把人工智能系统与单纯的算法区分开来。]如何生成能够影响环境的输出的能力。机器学习是人工智能的一个子领域（Baum 2021, 第 9.1 部分, 边码 8）。因此，官方统计中使用的机器学习模型一般将受《人工智能法案》约束。

用于统计目的的人工智能系统可能属于第 2 条规定的例外之一。第 2 条第 6 款豁免用于科学研究的人工智能系统。尽管“科学研究”一词应作宽泛理解（Wendehorst 2024, Art. 2 AI Act, 边码 84），但欧洲立法在其他立法行为（如 GDPR）中明确纳入了统计目的。因此可以得出结论：统计目的被有意遗漏，第 2 条第 6 款不适用。

第 2 条第 8 款豁免在人工智能系统投放市场或投入使用之前、针对这些系统的研究、测试或开发活动期间的人工智能系统，仅推迟了条例的适用。因此，在人工智能系统尚未由统计组织投入使用期间，《人工智能法案》将不适用。除此之外，其他例外对用于统计目的的人工智能并不相关。

该条例采取基于风险的方法#footnote[叙文第 14 条。]，人工智能系统对基本权利的潜在威胁越大，施加的限制就越严格。#footnote[叙文第 6 与第 48 条。] 相应地，它区分了四个风险等级：不可接受风险、高风险、有限风险和低风险。#footnote[COM(2021) 206 final, 第 15 页；最终条例叙文第 26 条。尽管欧盟委员会在其提案中使用了四个风险类别，但条例并未使用“有限风险”一词。另见 Ebert and Spiecker gen. Döhmann (2021)。有限风险指人工智能的特殊用途，如聊天机器人与深度伪造，其提供者/部署者须依照第 50 条遵守透明度义务。见 https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai，截至 2025 年 1 月 24 日。] 使用人工智能系统时风险等级越高，条例的约束就越深远。用于统计目的的机器学习应归入哪个风险等级，将在下文基于上述编码、合理性检查和插补方法加以解释。

这些方法无疑不属于第 5 条下的被禁止人工智能实践。此类实践特别是认知行为控制、社会评分、生物识别与分类，或生物特征实时远程识别等方法（von Welser 2024）。然而，这些应用领域都不对应用于统计目的的机器学习用例。

第二风险等级（高风险）包括对基本权利构成高潜在威胁的系统。#footnote[叙文第 48 条。] 作为条例的主要对象，高风险人工智能的提供者须依照第 6 条及以下条款遵守众多限制。第 6 条第 1 款把用于属于欧盟产品安全法规管辖产品（如航空、车辆、医疗器械和玩具）中的人工智能系统归类为高风险（Bomhard and Siglmüller 2024）。第 6 条第 2 款以条例附件三所列特定领域扩展了被视为高风险的系统的数量。最终版《人工智能法案》第 6 条第 3 款随后对此分类规定了例外，适用于列于附件三但符合以下要求之一（Bomhard and Siglmüller 2024）的系统：

#bullet-list(
  [在一个流程中任务范围非常狭窄的人工智能系统],
  [旨在改进此前纯由人类取得的结果的系统],
  [旨在识别决策模式或对其偏离、但不旨在影响或取代人类决策的系统，或],
  [人工智能系统旨在执行为附件三所列用例目的相关评估的准备任务。]
)

机器学习在统计中的用例是辅助人类评估统计调查数据的方法。目前尚不清楚它们在多大程度上可以归入所列高风险人工智能类别之一。此外，可以认为，用于数据处理的分类或合理性检查本来只代表狭窄的应用领域，或者用于改进此前纯由人类执行的程序，从而有理由作为例外。因此，在既非不可接受风险也非高风险的情况下，机器学习在官方统计中的应用将不得不被视为低风险。

欧洲议会曾建议对人工智能系统开发者强制适用伦理原则；然而这并未被纳入最终版本（Bomhard and Siglmüller 2024）。相反，它被纳入不具有法律约束力的叙文。#footnote[叙文第 8、25 与 27 条。] 对伦理指南的考虑也包含在第 95 条的自愿承诺中。本条例意义上的伦理原则指 2019 年人工智能高级别专家组（HLEG）确立的原则。#footnote[叙文第 7、27 条。Ethics Guidelines for Trustworthy AI，见 https://digital-strategy.ec.europa.eu/en/library/ethics-guidelines-trustworthy-ai，截至 2025 年 1 月 24 日。] 这些原则包括人道行为与监督、技术稳健性与安全性、数据保护与数据治理、透明性、多样性、非歧视与公平、社会与环境福祉以及问责。其中一些原则已经与《欧洲统计行为准则》的原则重叠，例如在数据保护与透明性方面。这些原则与统计机器学习质量框架（Saidani et al. 2023; Saidani and Dumpert 2025）的原则之间也存在平行之处，尤其是可解释性与透明性之间。#footnote[叙文第 27 条。]

=== 7.3.2　对国家统计组织的义务

自议会提案以来纳入条例的一个新方面是对人工智能素养的要求（第 4 条），适用于与人工智能系统打交道或用于操作该系统的员工与第三方。人工智能素养指关于使用人工智能所带来的机会、风险与可能损害的知识，以便在与人工智能系统打交道时能够作出知情决策。#footnote[第 3 条第 56 项。]

根据第 113 条，由于它属于第一章，自 2025 年 2 月 2 日起适用，无论人工智能系统属于哪个风险类别（Wendehorst 2024, Art. 113 AI Act）。

该条例还旨在激励组织实施自愿承诺。因此，第 95 条要求使行为准则作为一项可选措施对组织具有吸引力。这些准则将由人工智能办公室#footnote[人工智能办公室是欧盟委员会的一项职能，致力于人工智能系统和通用人工智能模型的实施、监测与监督，以及人工智能治理（第 3 条第 47 项）。]与成员国推动，并包括同样适用于高风险人工智能的规则。尽管这些是自愿承诺，一项激励可能是使用其数据的人工智能系统所涉及人群的信任增强。根据第 95 条第 2 款，通过行为准则作出的自愿承诺应当具有明确可衡量的目标，例如：

#bullet-list(
  [提供欧盟可信人工智能伦理指南中规定的适用要素],
  [人工智能系统在其开发、训练和使用期间能耗方面的可持续性],
  [促进人工智能素养],
  [人工智能系统的包容性和多样化设计],
  [在使用人工智能系统时预防风险，特别是人工智能系统的非歧视性设计]
)

总体而言，可以说官方统计中的机器学习受《人工智能法案》约束。然而，现有及计划中的应用都是低风险人工智能方法。因此，它们未被该条例禁止，条例对高风险人工智能规定的义务也不适用于它们。因此，对于作为人工智能系统提供者的联邦统计局而言，要求主要是在人工智能素养方面培训负责的员工。这需要从 2025 年 2 月 2 日起遵守，因为它是一般条款的一部分。此外，应当考虑依据 HLEG 伦理指南建立行为准则，作为第 95 条下的自愿承诺。然而这并非强制性的，而且与官方统计中的其他质量标准已经存在一些重叠。

#refs((
  [L. Baum, Teil 9 – Künstliche Intelligenz, in _IT-Recht_, ed. by A. Leupold, A. Wiebe, S. Glossner, 4th edn. (C.H. Beck, Munich, 2021)],
  [D. Bomhard, J. Siglmüller, AI Act – Das Trilogergebnis, in _Recht Digital (RDi)_ (2024), pp. 45–96],
  [B. Buchner, M.-T. Tinnefeld, Art. 89 GDPR, in _Datenschutzgrundverordnung/BDSG – Kommentar_, ed. by J. Kühling, B. Buchner, 4th edn. (C.H. Beck, Munich, 2024)],
  [D. Chalmers, G. Davies, G. Monti, V. Heyvaert, _European Union Law: Text and Materials_ (Cambridge University Press, Cambridge, 2024)],
  [M.P. Couper, E. Singer, F.G. Conrad, R.M. Groves, Risk of disclosure, perceptions of risk, and concerns about privacy and confidentiality as factors in survey participation. J. Official Stat. 24(2), 255–275 (2008)],
  [P. Dorer, H. Mainusch, H. Tubies, _Bundesstatistikgesetz – Kommentar_ (C.H. Beck, Munich, 1988)],
  [F. Dumpert, Machine Learning in der amtlichen Statistik – Ergebnisse und Bewertung eines internationalen Projekts. WISTA Wirtschaft und Statistik 73(4), 53–63 (2021)],
  [F. Dumpert, M. Beck, Einsatz von Machine-Learning-Verfahren in amtlichen Unternehmensstatistiken. AStA Wirtschafts- und Sozialstatistisches Archiv 2(11), 83–106 (2017)],
  [A. Ebert, I. Spiecker gen. Döhmann, Der Kommissionsentwurf für eine KI-Verordnung der EU. NVwZ Neue Zeitschrift für Verwaltungsrecht (2021), pp. 1188–1193],
  [P. Hacker, Die Regulierung von ChatGPT et al. – ein europäisches Trauerspiel, in _GRUR-Gewerblicher Rechtsschutz und Urheberrecht_ (2023), pp. 289–290],
  [C. Isfort, J. Kühling, C. Schmid, Introduction, in _Bundesstatistikgesetz – Kommentar_, ed. by J. Kühling (C.H. Beck, Munich, 2023)],
  [M. Karg, Art. 4 No. 1 GDPR, in _Datenschutzrecht – Kommentar_, ed. by S. Simitis, G. Hornung, and I. Spiecker gen. Döhmann, 2nd edn. (Nomos, Glashütte, 2025)],
  [T. Kingreen, Art. 338 TFEU, in _EUV/AEUV – Kommentar_, ed. by C. Callies, M. Ruffert, 6th edn. (C.H. Beck, Munich, 2022)],
  [M. Klar, J. Kühling, Art. 4 GDPR, in _Datenschutzgrundverordnung/BDSG – Kommentar_, ed. by J. Kühling, B. Buchner, 4th edn. (C.H. Beck, Munich, 2024)],
  [J. Kühling, Introduction, in _Bundesstatistikgesetz – Kommentar_, ed. by J. Kühling (C.H. Beck, Munich, 2023)],
  [J. Kühling, C. Sauerborn, §16 BStatG, in _Bundesstatistikgesetz – Kommentar_, ed. by J. Kühling (C.H. Beck, Munich, 2023)],
  [J. Kühling, C. Schmid, §1 BStatG, in _Bundesstatistikgesetz – Kommentar_, ed. by J. Kühling (C.H. Beck, Munich, 2023)],
  [A. Narayanan, V. Shmatikov, Robust de-anonymization of large sparse datasets, in _2008 IEEE Symposium on Security and Privacy (sp 2008)_ (IEEE, 2008), pp. 111–125],
  [D. Pauly, Art. 89 GDPR, in _Datenschutz-Grundverordnung, Bundesdatenschutzgesetz – Kommentar_, ed. by B. Paal, D. Pauly, 3rd edn. (C.H. Beck, Munich, 2021)],
  [M. Preising, K. Lange, F. Dumpert, Imputation zur maschinellen Behandlung fehlender und unplausibler Werte in der amtlichen Statistik. WISTA Wirtschaft und Statistik 73(5), 40–52 (2021)],
  [W.J. Radermacher, Governance in der amtlichen Statistik. AStA Wirtschafts- und Sozialstatistisches Archiv 11(2), 65–81 (2017)],
  [B. Raji, Rechtliche Bewertung synthetischer Daten für KI-Systeme. DuD Datenschutz und Datensicherheit 45(5), 303–309 (2021)],
  [T. Ramge, Mensch fragt, Maschine antwortet. APuZ Aus Politik und Zeitgeschichte 5, 15–21 (2018)],
  [Y. Saidani, F. Dumpert, Quality dimensions and quality guidelines for machine learning in official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 4 (Springer, Berlin, 2025)],
  [Y. Saidani, F. Dumpert, C. Borgs, A. Brand, A. Nickl, A. Rittmann, J. Rohde, C. Salwiczek, N. Storfinger, S. Straub, Qualitätsdimensionen maschinellen Lernens in der amtlichen Statistik. AStA Wirtschafts- und Sozialstatistisches Archiv 17(3), 253–303 (2023)],
  [P. Schantz, H.A. Wolff, _Das neue Datenschutzrecht – Datenschutz-Grundverordnung und Bundesdatenschutzgesetz in der Praxis_ (C.H. Beck, Munich, 2017)],
  [R. Söllner, T. Körner, Der Registerzensus: Ziele, Anforderungen und Umsetzungsansätze. WISTA Wirtschaft und Statistik 74(4), 13–24 (2022)],
  [C. Song, T. Ristenpart, V. Shmatikov, Machine learning models that remember too much, in _Proceedings of the 2017 ACM SIGSAC Conference on Computer and Communications Security_ (2017), pp. 587–601],
  [Statistische Ämter des Bundes und der Länder, _Qualitätshandbuch der Statistischen Ämter des Bundes und der Länder_ (Statistische Ämter des Bundes und der Länder, 2021)],
  [A. Steen, Ableitungen als wesentliche Fähigkeit von KI-Systemen nach der KI-VO – Begriffsbestimmung und Darstellung der verschiedenen Ableitungsprinzipien. KIR Künstliche Intelligenz und Recht (2024), pp. 7–11],
  [L. Sweeney, k-anonymity: a model for protecting privacy. Int. J. Uncertain. Fuzziness Knowl.-Based Syst. 10, 557–570 (2002)],
  [M. von Welser, Die KI-Verordnung – ein Überblick über das weltweit erste Regelwerk für künstliche Intelligenz. GRUR-Prax Gewerblicher Rechtsschutz und Urheberrecht in der Praxis (2024), pp. 485–489],
  [T. Weichert, Die Forschungsprivilegierung in der DS-GVO. Gesetzlicher Änderungsbedarf bei der Verarbeitung personenbezogener Daten für Forschungszwecke. ZD Zeitschrift für Datenschutz 10(1), 18–23 (2020)],
  [C. Wendehorst, Art. 113, in _KI-VO: Verordnung über Künstliche Intelligenz – Kommentar_, ed. by C. Wendehorst, M. Martini (C.H. Beck, Munich, 2024)],
  [C. Wendehorst, Art. 2, in _KI-VO: Verordnung über Künstliche Intelligenz – Kommentar_, ed. by C. Wendehorst, M. Martini (C.H. Beck, Munich, 2024)],
))
