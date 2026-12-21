#import "../template.typ": *

// ==================== 贡献者 ====================
#pagebreak()
#fmhead[贡献者]

#let contrib(name, affs) = block(width: 100%, above: 0.45em, below: 0.55em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.35em)
  #text(size: 9.7pt)[#text(weight: "bold", fill: c-main-d)[#name]　#affs]
]

#contrib[Marcus Vinicius C. Alves][北里奥格兰德联邦大学特拉伊里健康科学学院，巴西圣克鲁斯]
#contrib[Edson Amaro Jr.][圣保罗大学医学院附属医院放射科 LIM-44，巴西圣保罗]
#contrib[Paulo Rodrigo Bazán][圣保罗大学医学院附属医院放射科 LIM-44，巴西圣保罗；以色列阿尔伯特·爱因斯坦医院，巴西圣保罗]
#contrib[Claudinei E. Biazoli Jr.][ABC 联邦大学数学、计算与认知中心，巴西圣贝尔纳多-杜坎普]
#contrib[Paulo Sérgio Boggio][麦肯齐长老会大学健康与生物科学中心发育障碍项目社会与认知神经科学实验室，巴西圣保罗]
#contrib[Dimitris Bolis][马克斯·普朗克精神病学研究所独立马克斯·普朗克社会神经科学研究组，德国慕尼黑-施瓦宾；国际马克斯·普朗克转化精神病学研究院（IMPRS-TP），德国慕尼黑；慕尼黑医学研究学院（MMRS），路德维希-马克西米利安大学医学院，德国慕尼黑]
#contrib[Patrícia Cabral][麦肯齐长老会大学健康与生物科学中心发育障碍项目社会与认知神经科学实验室，巴西圣保罗]
#contrib[Leonardo Christov-Moore][南加州大学脑与创造力研究所，美国加利福尼亚州洛杉矶]
#contrib[William Edgar Comfort][麦肯齐长老会大学健康与生物科学中心发育障碍项目社会与认知神经科学实验室，巴西圣保罗]
#contrib[Thiago da Silva Gusmão Cardoso][圣保罗基督复临安息日会大学中心，巴西圣保罗]
#contrib[Claudia Berlim de Mello][圣保罗联邦大学心理生物学系，巴西圣保罗]
#contrib[Mariana Rachel Dias da Silva][蒂尔堡大学认知科学与人工智能系，荷兰蒂尔堡]
#contrib[Ana Luísa Freitas][麦肯齐长老会大学健康与生物科学中心发育障碍项目社会与认知神经科学实验室，巴西圣保罗]
#contrib[Óscar F. Gonçalves][科英布拉大学心理学与教育科学学院 Proaction Lab、CINEICC，葡萄牙科英布拉]
#contrib[Marco Iacoboni][加州大学洛杉矶分校大卫·格芬医学院精神病学与生物行为科学系、Ahmanson-Lovelace 脑图谱中心、脑研究所，美国加利福尼亚州洛杉矶]
#contrib[Jonas Kaplan][南加州大学脑与创造力研究所，美国加利福尼亚州洛杉矶]
#contrib[Juha M. Lahnakoski][于利希研究中心神经科学与医学研究所（INM），德国于利希]
#contrib[Paulo Guirro Laurence][麦肯齐长老会大学健康与生物科学中心社会与认知神经科学实验室及发育障碍项目，巴西圣保罗]
#contrib[Katerina Lukasova][ABC 联邦大学神经科学与认知研究生项目（PPGNC），巴西圣贝尔纳多]
#contrib[Elizeu Coutinho de Macedo][麦肯齐长老会大学健康与生物科学中心社会与认知神经科学实验室及发育障碍项目，巴西圣保罗]
#contrib[Lucas Murrins Marques][圣保罗大学医学院附属医院物理医学与康复研究所，巴西圣保罗]
#contrib[Lauri Nummenmaa][图尔库 PET 中心与图尔库大学医院，芬兰图尔库；图尔库大学心理学系，芬兰图尔库]
#contrib[Alice Mado Proverbio][米兰比可卡大学心理学系，意大利米兰]
#contrib[Vesa Putkinen][图尔库 PET 中心与图尔库大学医院，芬兰图尔库]
#contrib[Gabriel Rego][麦肯齐长老会大学健康与生物科学中心发育障碍项目社会与认知神经科学实验室，巴西圣保罗]
#contrib[João R. Sato][ABC 联邦大学数学、计算与认知中心，巴西圣贝尔纳多-杜坎普]
#contrib[Wataru Sato][理化学研究所守护机器人项目心理过程研究团队，日本京都]
#contrib[Leonhard Schilbach][马克斯·普朗克精神病学研究所独立马克斯·普朗克社会神经科学研究组，德国慕尼黑-施瓦宾；杜塞尔多夫 LVR 诊所／海因里希·海涅大学杜塞尔多夫医院，德国杜塞尔多夫；路德维希-马克西米利安大学医学院，德国慕尼黑]
#contrib[Kerttu Seppälä][图尔库 PET 中心与图尔库大学医院，芬兰图尔库]
#contrib[Marilia Lira da Silveira Coelho][麦肯齐长老会大学健康与生物科学中心发育障碍项目社会与认知神经科学实验室，巴西圣保罗]
#contrib[Lucas R. Trambaiolli][麦克莱恩医院—哈佛医学院基础神经科学部，美国马萨诸塞州贝尔蒙特]
#contrib[Tanja S. H. Wingenbach][格林尼治大学教育、健康与人类科学学院人类科学系，英国伦敦格林尼治]
#contrib[Alberto Zani][圣拉斐尔生命健康大学心理学学院，意大利米兰]

// ==================== 编者简介 ====================
#pagebreak()
#fmhead[编者简介]

#let edbio(name, body) = block(width: 100%, above: 0.65em, below: 0.75em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.84em, spacing: 0.5em)
  #set text(size: 10pt)
  #text(weight: "bold", fill: c-main-d, size: 10.4pt)[#name]　#body
]

#edbio[Paulo Sérgio Boggio][拥有圣保罗大学心理学学士学位（1998 年）、圣保罗大学医学院神经病学单元神经心理学专业进修证书、圣保罗大学实验心理学硕士学位（2004 年）以及圣保罗大学心理学（神经科学与行为）博士学位（2007 年）。他领导麦肯齐长老会大学健康与生物科学中心的认知与社会神经科学实验室，并在该校担任发育障碍与心理学教授。2011 年，他当选为巴西科学院通讯院士。他是巴西国家科学技术发展委员会（CNPq）一级 C 类科研生产力研究员。他在心理学领域经验丰富，尤其专长于神经心理学以及认知、社会与情感神经科学，并在无创脑刺激技术、高密度 EEG、眼动追踪等技术的应用方面积累了丰富经验。]

#edbio[Tanja S. H. Wingenbach][拥有卢森堡大学心理学理学学士学位、巴塞尔大学临床心理学理学硕士学位以及巴斯大学心理学博士学位。2017—2019 年，她在巴西圣保罗麦肯齐长老会大学社会与认知神经科学实验室从事博士后研究；2019—2022 年任苏黎世大学／苏黎世大学医院博士后高级研究员，之后加入格林尼治大学任心理学讲师。她的研究属于情绪科学领域，涵盖典型人群与非典型人群。]

#edbio[Marília Lira da Silveira Coêlho][2007 年获得巴伊亚大学中心物理治疗学士学位，2010 年获得巴伊亚联邦大学健康与医学硕士学位，2017 年获得麦肯齐长老会大学发育障碍博士学位。她是麦肯齐长老会大学物理治疗系教授，并在该校健康与生物科学中心社会与认知神经科学实验室担任研究员。她的主要研究兴趣包括多感官整合、具身性与身体归属感体验，以及无创脑刺激技术。]

#edbio[William Edgar Comfort][2007 年获得班戈大学心理学理学学士学位，2012 年获得布里斯托大学神经心理学理学硕士学位，并在布里斯托 Frenchay 医院头部损伤治疗单元（HITU）完成临床实习，2015 年获得 ABC 联邦大学神经科学与认知博士学位。他曾任奥萨斯科大学（UNIFIEO）教育心理学副教授，目前是麦肯齐长老会大学社会与认知神经科学实验室由 FAPESP 资助的博士后研究员，并在麦肯齐长老会大学讲授神经科学与应用心理学。他的研究兴趣包括心理物理学、计算建模、眼动追踪、肌电、面孔识别、面部表情的神经加工以及精神分裂症中的视觉知觉障碍。]

#edbio[Lucas Murrins Marques][2014 年获得麦肯齐长老会大学心理学学士学位，2013 年获得米尼奥大学基础心理学硕士学位，2016 年获得麦肯齐长老会大学发育障碍硕士学位，2020 年获得麦肯齐长老会大学发育障碍博士学位。他目前是圣保罗大学医学院 IMREA 的博士后研究员（圣保罗研究基金会 FAPESP 资助号 2021/05897-5）。他的主要研究兴趣包括脑刺激、道德判断、心理生理学、机器学习、情绪调节与幸福感。]

#edbio[Marcus Vinicius C. Alves][北里奥格兰德联邦大学（UFRN）教授，拥有圣保罗联邦大学生物心理学博士学位，曾作为访问研究员在加拿大纽芬兰纪念大学工作，并在卢森堡大学担任研发专家。他于 2011 年获得巴伊亚联邦大学心理学学士学位，2013 年获得圣保罗联邦大学生物心理学硕士学位。Alves 的研究兴趣包括学习、记忆、无意遗忘与动机性遗忘、心理负荷（加工系统、注意负荷、认知负荷理论与执行控制）以及社会认知，主要使用眼动追踪与瞳孔测量技术。]

// ==================== 缩略语 ====================
#pagebreak()
#fmhead[缩略语]

#let abbrrows = (
  ("Aus", "动作单元（Action Units）"),
  ("ADT", "急性色氨酸耗竭（Acute Tryptophan Depletion）"),
  ("ACEs", "不良童年经历（Adverse Childhood Experiences）"),
  ("ANOVA", "方差分析（Analysis of Variance）"),
  ("ACC", "前扣带皮层（Anterior Cingulate Cortex）"),
  ("aIPS", "前顶内沟（Anterior Intraparietal Sulcus）"),
  ("pre-SMA", "前辅助运动区（Anterior Supplementary Motor Area）"),
  ("AUC", "曲线下面积（Area Under the Curve）"),
  ("ANN", "人工神经网络（Artificial Neural Networks）"),
  ("ADHD", "注意缺陷多动障碍（Attention Deficit Hyperactivity Disorder）"),
  ("ASD", "孤独症谱系障碍（Autistic Spectrum Disorder）"),
  ("BOLD", "血氧水平依赖（Blood Oxygenation Level Dependent）"),
  ("BCI", "脑机接口（Brain-Computer Interfaces）"),
  ("CNS", "中枢神经系统（Central Nervous System）"),
  ("CT", "计算机断层扫描（Computed Tomography）"),
  ("DMN", "默认模式网络（Default-Mode Network）"),
  ("DSM", "精神障碍诊断与统计手册（Diagnostic and Statistical Manual of Mental Disorders）"),
  ("DA", "多巴胺（Dopamine）"),
  ("DRN", "中缝背核（Dorsal Raphe Nucleus）"),
  ("DLPFC", "背外侧前额叶皮层（Dorsolateral Prefrontal Cortex）"),
  ("DEBQ", "荷兰饮食行为问卷（Dutch Eating Behavior Questionnaire）"),
  ("EPI", "回波平面成像（Echo Planar Imaging）"),
  ("EEG", "脑电图（Electroencephalography）"),
  ("EMG", "肌电图（Electromyography）"),
  ("ERD", "事件相关 beta 与 mu 去同步化（Event-Related beta and mu Desynchronization）"),
  ("ERF", "事件相关场（Event-Related Fields）"),
  ("ERPs", "事件相关电位（Event-Related Potentials）"),
  ("EBA", "纹外身体区（Extrastriate Body Area）"),
  ("EMDR", "眼动脱敏与再加工（Eye Movement Desensitization and Reprocessing）"),
  ("FACS", "面部动作编码系统（Facial Action Coding System）"),
  ("fEMG", "面部肌电图（Facial Electromyography）"),
  ("fMRI", "功能磁共振成像（Functional Magnetic Resonance Imaging）"),
  ("fNIRS", "功能性近红外光谱（Functional Near-Infrared Spectroscopy）"),
  ("FFA", "梭状回面孔区（Fusiform Face Area）"),
  ("FG", "梭状回（Fusiform Gyrus）"),
  ("IATs", "内隐联想测验（Implicit Association Tests）"),
  ("racial IAT", "内隐种族态度任务（Implicit Racial Attitude task）"),
  ("IFG", "额下回（Inferior Frontal Gyrus）"),
  ("IPC", "顶下皮层（Inferior Parietal Cortex）"),
  ("IAPS", "国际情绪图片系统（International Affective Picture System）"),
  ("ICD", "国际疾病分类（International Classification of Diseases）"),
  ("LPC", "晚期正成分（Late Positive Component）"),
  ("LVF", "左视野（Left Visual Field）"),
  ("LPN", "词汇加工负波（Lexical Processing Negativity）"),
  ("LDA", "线性判别分析（Linear Discriminant Analysis）"),
  ("LORETA", "低分辨率脑电磁断层成像（LOw-REsolution brain electromagnetic TomogrAphy）"),
  ("ML", "机器学习（Machine Learning）"),
  ("MR", "磁共振（Magnetic Resonance）"),
  ("MRI", "磁共振成像（Magnetic Resonance Imaging）"),
  ("MEG", "脑磁图（Magnetoencephalography）"),
  ("mdFC", "内侧额叶皮层（Medial Frontal Cortex）"),
  ("mOFC", "内侧眶额皮层（Medial Orbitofrontal Cortex）"),
  ("MPFC", "内侧前额叶皮层（Medial Prefrontal Cortex）"),
  ("μV", "微伏（Microvolt）"),
  ("mdFG", "额中回（Middle Frontal Gyri）"),
  ("MOG", "枕中回（Middle Occipital Gyrus）"),
  ("MTG", "颞中回（Middle Temporal Gyri）"),
  ("mV", "毫伏（Millivolt）"),
  ("MNS", "镜像神经元系统（Mirror Neuron System）"),
  ("MNs", "镜像神经元（Mirror Neurons）"),
  ("MFT", "道德基础理论（Moral Foundations Theory）"),
  ("MFVs", "道德基础情境（Moral Foundations Vignettes）"),
  ("MEPs", "运动诱发电位（Motor Evoked Potentials）"),
  ("VIN−", "负电极（Negative electrode）"),
  ("NAcc", "伏隔核（Nucleus Accumbens）"),
  ("OFCA", "枕叶面孔区（Occipital Face Area）"),
  ("OFC", "眶额皮层（Orbitofrontal cortex）"),
  ("ORE", "异族效应（Other-Race Effect）"),
  ("ORB", "本族偏向（Own-Race Bias）"),
  ("OXTR", "催产素受体（Oxytocin Receptor）"),
  ("PPA", "海马旁区（Parahippocampal Area）"),
  ("APTD", "苯丙氨酸／酪氨酸耗竭（Phenylalanine/Tyrosine Depletion）"),
  ("VIN+", "正电极（Positive electrode）"),
  ("PET", "正电子发射断层成像（Positron Emission Tomography）"),
  ("pCC", "后扣带皮层（Posterior Cingulate Cortex）"),
  ("PPC", "后顶叶皮层（Posterior Parietal Cortex）"),
  ("PMd", "背侧运动前区（Premotor Dorsal Areas）"),
  ("M1", "初级运动皮层（Primary Motor Cortex）"),
  ("P1", "浦肯野像（Purkinje Image）"),
  ("REM", "快速眼动（Rapid Eye Movement）"),
  ("RSVP", "快速序列视觉呈现（Rapid Serial Visual Presentation）"),
  ("RT", "反应时（Reaction Time）"),
  ("ROC", "受试者工作特征（Receiver Operating Characteristic）"),
  ("RDoC", "研究领域标准（Research Domain Criteria）"),
  ("SSRIs", "五羟色胺再摄取抑制剂（Serotonin Reuptake Inhibitors）"),
  ("SERT", "五羟色胺转运体（Serotonin Transporter）"),
  ("SWS", "慢波睡眠（Slow Wave Sleep）"),
  ("SEL", "社会与情绪学习（Social and Emotional Learning）"),
  ("SC", "躯体感觉皮层（Somatosensory Cortex）"),
  ("swLORETA", "标准化加权低分辨率电磁断层成像（Standardized Weighted LOw-Resolution Electromagnetic Tomography）"),
  ("SFG", "额上回（Superior Frontal Gyrus）"),
  ("STC", "颞上皮层（Superior Temporal Cortex）"),
  ("STG", "颞上回（Superior Temporal Gyri）"),
  ("STS", "颞上沟（Superior Temporal Sulcus）"),
  ("SMA", "辅助运动区（Supplementary Motor Area）"),
  ("SVM", "支持向量机（Support Vector Machines）"),
  ("TPJ", "颞顶联合区（Temporal/Parietal Junction）"),
  ("TDM", "二元道德理论（Theory of Dyadic Morality）"),
  ("TOM", "心理理论（Theory of Mind）"),
  ("TBS", "经颅脑刺激（Transcranial Brain Stimulation）"),
  ("tDCS", "经颅直流电刺激（Transcranial Direct Current Stimulation）"),
  ("TMS", "经颅磁刺激（Transcranial Magnetic Stimulation）"),
  ("D2R", "2 型多巴胺受体（Type 2 Dopamine Receptors）"),
  ("VIP", "腹侧顶内区（Ventral Intraparietal Areas）"),
  ("PMv cortex", "腹侧运动前皮层（Ventral Premotor Cortex）"),
  ("VTA", "腹侧被盖区（Ventral Tegmental Area）"),
  ("VMPFC", "腹内侧前额叶皮层（Ventromedial Prefrontal Cortex）"),
  ("VPP", "顶正电位（Vertex Positive Potential）"),
  ("VR", "虚拟现实（Virtual Reality）"),
  ("VVS", "视觉腹侧通路（Visual Ventral Stream）"),
  ("MOR", "μ-阿片受体（μ-Opioid Receptor）"),
)

#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (4.2em, 1fr),
    column-gutter: 0.6em,
    row-gutter: 0.26em,
    align: (left + top, left + top),
    ..abbrrows.map(((a, b)) => (
      text(size: 8.9pt, weight: "bold", fill: c-main-d, font: "Times New Roman")[#a],
      text(size: 8.9pt)[#b],
    )).flatten()
  )
]
