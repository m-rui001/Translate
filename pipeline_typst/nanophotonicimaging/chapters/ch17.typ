#import "../template.typ": *
#chapter(17, "（生物）化学研究中超快 X 射线自由电子激光工具的发展")[
#chap-author[Simone Techert、Sreevidya Thekku Veedu、Sadia Bari]
#chap-affil[德国汉堡 DESY 德国电子同步加速器（生物）化学系统结构动力学研究所,Notkestraße 85,22607 Hamburg,德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章聚焦 X 射线自由电子激光研究的基本方面与方法学挑战,以及超快 X 射线科学相关领域的近期发展。介绍证明自由电子激光辐射"分子电影能力"的选定例子,研究气相化学、液体化学和固态转变。它们将在复杂生物化学研究的超快 X 射线研究背景下讨论,以及储能材料和能量仿生学的时分辨 X 射线表征。
]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.1 引言]]
经过近二十年的准备阶段——从欧洲同步辐射共同研究努力的第一个愿景(1975)到 1992 年第一束电子束进入第一个高亮度第三代 X 射线同步辐射环(欧洲同步辐射装置)——同步辐射已证明其在亮度、相干性、脉冲特性和高重复频率方面独特的 X 射线光子特性,允许发展各种同步辐射典型实验,如高分辨 X 射线晶体学和反常 X 射线散射、各种 X 射线光谱技术、X 射线时间分辨方法以及相干和非相干 X 射线衍射技术(仅举几例)。这些技术已被适配并应用于材料研究、化学、固态和生物物理、地球与行星研究、天体物理等。

在第二个千年之初,同步辐射研究人员面临与 1980 年代初类似的情况——同样从 2000 年起有 20 年议程——通过把所谓自由电子激光(FEL)原理[1–6]从短水冷磁铁排列扩展到非常长的水冷(现在甚至超导)磁铁排列[1–6],进入下一个研究"量子跃迁"。由于在自由电子激光中高速电子在磁场中自由运动[1,2],在磁场中加速和减速从而产生辐射,改变磁场性质如所述允许从微波 FEL 产生[2,4]走向 X 射线辐射[4–6]。自由电子激光因此完全可调,具有任何激光类型中最宽的频率范围。

通过把 FEL 原理发展到硬 X 射线区[4–7],"传统"同步辐射世界与 FEL 辐射世界之间的空白被弥合——这是 FEL 辐射有时也被称为"第四代同步辐射"的原因之一(至少从同步辐射研究者视角)。结果,新 FEL 源的性质和所产生的 X 射线辐射性质相比当前第三代同步辐射源被放大许多数量级。

FEL 发展议程的里程碑是第一个运行的软 X 射线自由电子激光——2005 年 DESY(汉堡)的 Free-Electron LASer FLASH;第一个运行的硬 X 射线自由电子激光——2009 年斯坦福 SLAC 的直线相干光源 LCLS(基于低重复频率方法的所谓第一代 FEL);以及第一个运行的高重复频率硬 X 射线 FEL——2017 年 DESY 和 Schenefeld 的欧洲 X 射线自由电子激光 European XFEL。这些 X 射线性质的"量子跳跃"如何用于化学研究新方法将是本章主题。

为反映 2006 年以来的里程碑发展,本章反映近期研究总结[8–10]以及新颖发展。

如果阅读化学反应和化学反应实时响应测量,很快会遇到超快时间尺度测量分辨率的概念,这是分子中原子运动的特征,即飞秒。一飞秒定义为十亿分之一秒的百万分之一。然而与生命相关的运动可慢至秒甚至分钟或小时时间尺度。这些时间尺度差异的根源在于进行中反应配位空间的复杂性[8–14]。

在经典动力学方案中,遵循解释性方法,势能超曲面上的梯度定义分子动力学。统计布居加权后,它们组成化学反应的动力学。描述化学反应动力学和动力学的坐标是反应坐标和能量。反应坐标定义为反应物和产物正则坐标的一维投影,这些正则坐标张成反应物和产物的势能超曲面及其过渡态势能超曲面(图17.1)。沿反应坐标的能量梯度定义为反应动力学,沿正则坐标的能量梯度为分子动力学。

通常,势能作为图中的特征曲线或超曲面呈现,纵轴表示参与化学反应的核的势能与动能之和(图17.2)。分子势能和动能可通过把势能投影到总能量轴分离。活化络合物和过渡态(按 Eyring)包括一个虚振动模[11–14,16]。

从化学物理学家角度,希望理解哪些基本化学过程发生在哪些时间尺度,以及这些时间尺度如何相互联系。结构基序在多大程度上在时间中"冻结"化学反应动力学信息?需要建造哪类装置、发展哪类方法来研究复杂物质结构在化学或生化反应期间产生的飞秒"时间戳"?

超快 X 射线方法有潜力确定化学反应的复杂性——在反应期间特别是体相中,利用 X 射线/物质相互作用特性的技术:在良有序系统中,X 射线晶体学作为 Thomson 散射过程允许元素特异性确定如电子密度(氧化还原态)以及晶格中原子高精度空间分辨率确定,从中可导出氢键、化学键或 van der Waals 堆叠。在较无序和无序系统中,X 射线利用例如 X 射线光谱、X 射线吸收、光诱导电子级联或 X 射线和电子发射性质,提供所研究分子的元素特异性信息。位点特异性信息由弹性和非弹性散射过程获得,如多维 X 射线光谱、X 射线衍射或 X 射线散射。导致碎裂的 X 射线/物质相互作用化学后果可由 X 射线质谱表征。

同步辐射和自由电子激光中产生的 X 射线光子的特征是:
1. 能量可调(允许能量敏感方法如 X 射线光谱或先进 X 射线衍射方法)
2. 脉冲结构(允许原位和时间分辨 X 射线方法)
3. 确定偏振(允许 X 射线光谱进展)
4. 相干性(允许 X 射线成像或相关光谱方法)
5. 高通量(允许所有实验领域高分辨 X 射线实验)

第四代加速器基光源(FEL)在 VUV 或 X 射线区以极短脉冲(10^12 到 10^13 光子/束团/10–100 fs)提供超亮相干辐射。为充分利用其独特光子能力,需要基于单 shot(采集)方案的新仪器。此外,当单个闪光以高达(XFEL 预测)10^22 W cm^-2 的强度撞击物质时,可出现数百到数万亿碎片颗粒、离子、电子或散射光子。为应对这些挑战,在 FLASH(汉堡自由电子激光[16a])和 LCLS(直线相干光源[16b])启动时设计了各种实验腔和终端站。进一步建设特别是与本章相关的已在 European XFEL 发展并正在建设[16e],下面简要说明。

从这一引言作为基本原理的全面总结开始,下面总结迄今发展的各种 FEL 方法,包括利用超快高通量 X 射线源实时拍摄化学反应的概念[11–16],用于凝聚态化学研究的 X 射线衍射和晶体学——超高时间和超高空间分辨率晶体学[14,17–52]及在有机电子和能源研究中的应用[14,53–59];从局部到全局:超快多维软 X 射线光谱与超快 X 射线衍射携手[60–76]及其在双分子反应研究和光催化中的应用[77–80],到单分子液相反应动力学应用[81–89]、生物电子学/水溶液和益生元反应动力学应用[90–108]、生物物理和气相生物分子应用[109–121];从气相反应超快成像[122–127]及纳米科学和多光子电离应用[128–150],到单分子气相动力学应用[122,151–163]和展望。

#figfile("17.1", [[11–16]化学反应势能超曲面。化学反应的反应坐标(横轴)定义为张成反应物势能超曲面的正则坐标与张成产物势能超曲面的正则坐标及其相应跃迁的一维投影[11,14]。改编自[8–10]及其中文献], width: 82%)
#figfile("17.2", [[11–16]化学系统总能量作为分子势能(V)与动能(T)之和(纵轴)。图内只绘出势能贡献;其向纵轴投影允许确定动能[12,16]。改编自[8–10]及其中文献], width: 82%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.2 概念:利用超快高通量 X 射线源实时拍摄化学反应]]
在 2001 年 ESRF(欧洲同步辐射装置)白光束线的原理验证实验中,已证明高通量脉冲 X 射线(如第三代同步辐射产生)可作为研究小化学系统在其复杂反应景观上动力学和动力学的"首选光子"[1]。这些研究被用于定义自由电子激光时间分辨实验的各种期望值,并为这些源上的超快 X 射线实验奠定基础。自那以后,记录分子电影的说法诞生(图17.3)[2–6b]。

图17.3总结这种"分子电影"方法的原理:在用短激光脉冲初始化化学反应后,超快 X 射线 FEL 快照拍摄 X 射线光谱或 X 射线衍射信号的照片。通过改变激光泵浦与 X 射线探测脉冲间时间延迟,收集结构变化随时间函数的信息。

在时间上,当泵浦和探测源的时间分辨率满足所研究结构动力学时间尺度时,就达到"记录分子电影"的判据。化学中结构动力学研究的分辨率判据在精修结构允许确定移动原子周围电子密度或电荷密度(氧化还原态中相等)时满足。高分辨 X 射线晶体学研究包含这种精度[2,8–16,21,23,25,35,44,46,51]。

#figfile("17.3", [[11–16]"分子电影"原理。在用脉冲触发激光初始化化学反应后,随时间收集超快 X 射线快照和 X 射线脉冲照片(由 DESY、MPIbpC 和 European XFEL 提供)], width: 86%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.3 凝聚态化学研究的 X 射线衍射与晶体学——超高时间和超高空间分辨率晶体学]]
超高时间和空间分辨率晶体学允许研究超越常规量子化学方法的光化学反应。远超任何现有实验室技术,时间分辨同步辐射(皮秒时间分辨率)和 FEL(飞秒时间分辨率)实验强调脉冲、超快、高亮和相干 X 射线方法与计量的独特性。对化学键断裂和键形成,空间分辨率判据在周期系统(晶体学)中当 0.01–0.001 Å 分辨率衍射图给出高精度结构信息时满足[8–16,21–23,25,35,44,46,51]。

图17.4反映从第二代同步辐射向硬 X 射线自由电子激光演化时 X 射线同步辐射束特性的变化。衍射图在相同物种、相同晶体质量和相同取向的分子晶体上收集。利用第二代同步辐射(F1/DORIS)宽带摆动器辐射收集 Laue 衍射图。第三代同步辐射的锥形波荡器辐射产生准 Pink-Laue 衍射图(ID09/ESRF)。

与 XPP 和 LCLS CXI 束线的 Pink Laue 白光相比,FEL 辐射带宽约小一到两个数量级,当小分子晶体旋转时只允许研究统计数量的 Bragg 反射。

自由电子激光小分子晶体学可通过结合传统 Laue 晶体学和 FEL 特异性串行晶体学技术,基于快速样品交换和单 shot 数据采集策略,类似第三代同步辐射时间分辨 Laue 衍射发展,定量用于结构测定。与常规 Laue 晶体学相反,在 FEL 实验中为归一化目的,每幅衍射图需与在线收集的 X 射线光谱关联。利用远高于 15 keV 的高 X 射线能量(使用三次谐波和更小 X 射线/原子截面)且 Pink Laue 模式无单色化,可减少辐射损伤,使单调运行的纺锤和随机变化且光谱特性已知的 X 射线波长能收集定义 X 射线条件下的各种取向。它们足以确定小分子取向矩阵,从而跟踪所收集衍射图的指标化。

#figfile("17.4", [[17–52]从第二代同步辐射(DORIS)经 ESRF 到 LCLS 自由电子激光的同步辐射光平均亮度演化——以相同晶体质量同一分子晶体系统的高分辨衍射图样表征(由 DESY、ESRF 和 LCLS 提供)。改编自[8–10]及其中文献], width: 88%)
#figfile("17.5", [[17–52]LCLS XPP 和 CXI 束线超快时间分辨小分子晶体学(LCLS 首次内部测试阶段安装的临时装置)。左上:所用三圆衍射仪。右上:暴露于 9 keV X 射线辐射(单 shot)诱导严重辐射损伤的有机晶体,以及 18 keV 辐射允许在不同取向下用 Laue Pink FEL 束收集各种准 Laue 衍射图。下:排列用于三 shot 串行类型晶体学实验的小分子晶体。改编自[8–10]及其中文献], width: 92%)

由于所研究材料通常少量化合物,所提方法中最高质量晶体堆叠在毛细管(或其它样品靶架)中,利用高能 X 射线辐射收集高分辨衍射图并最小化累积辐射损伤。由于 FEL X 射线束即使在其 Pink Laue 模式也单色,不同取向记录准 Pink Laue 衍射图——允许精确确定小分子晶体取向矩阵。此外,在单 shot 基础上,Bragg 峰强度经波长和 X 射线强度归一化(图17.5)。

当前例子中,阐明电子转移诱导结构变化(ET)机制以及复杂分子系统中电荷转移(CT)与结构重排相互作用,在化学和生物过程中极为重要,几十年来重要性不断增加。ET/CT 及相关结构变化无处不在,通向自然界中必然多样的过程,包括光合作用等光捕获系统到太阳能转换器和光学器件等技术创新。捕获短暂激发态或瞬态物种并深入了解超快时间尺度(as 到 ps 范围)发生的前所未有动力学具有挑战性。许多同步辐射和 FEL 中高亮度和极高光子通量的新兴科学创新开辟了研究许多超快过程的新领域。关于反应触发后立即发生什么的信息令人满意,但评估接下来发生什么至关重要。为回答这些问题,必须知道过程发生多快以及我们感兴趣各过程的时间尺度。

通过时间分辨 X 射线衍射(TR-XRD)技术,CT/ET 态或光诱导后续结构变化利用 X 射线束脉冲结构,通过改变光学激光泵浦与 X 射线探测脉冲间时间延迟(泵浦/X 射线探测方案)监测,如图17.6。

下面例子展示利用高亮度 Pink Laue 时间分辨 X 射线衍射捕获电荷转移态研究有机和金属有机系统的结构动力学。光诱导动力学通过从简单有机给体-受体分子(图17.7)到复杂无机单晶系统研究。前者结构变化由有机给体向有机受体部分的 ET/CT 诱导,后者由金属到配体电荷转移(MLCT)诱导(见下节)。由于高光转换效率和寿命,前者非常适合太阳能电池发展,后者非常适合光催化剂。

实验结合使用实验室源(Bruker Apex II)和 DESY PETRA III P11 束线的高分辨静态单晶 XRD 研究。为映射势能景观细节,纯有机系统和金属配合物的超快光诱导 Laue 衍射研究在 BioCARS 14-ID 束线/Argonne(皮秒 Pink-Laue)、ID09/ESRF(皮秒 Pink-Laue)、XPP/CXI/LCLS(飞秒 Pink-Laue)和 P11/PETRA-III(皮秒单色)进行。纯有机系统中几百皮秒内发生电子密度迁移,结构变化从光差图清晰可见,电子给体和受体系统电子密度图有明显差异(图17.7)。金属配合物中观察到光激发后电子迁移或电荷迁移主要发生在有机配体靠近金属中心的原子(未显示)。

图17.7描绘这种实验的精修结果——仅由轻元素(碳、氮)组成的分子晶体的飞秒结构动力学或"分子电影"。该专利系统具有最高效光/电子转移率(100%),利用电子和结构动力学路径等无法用常规 Born-Oppenheimer 近似描述的量子效应。

#figfile("17.6", [[17–52]用于超快 X 射线晶体学的光学激光泵浦/X 射线探测装置。通过为不同晶体取向改变光学激光泵浦与 X 射线探测束间时间延迟,收集随时间的 X 射线衍射快照。把一个时间延迟的衍射信号加到一个 Ewald 球允许分析结构随时间演化], width: 88%)
#figfile("17.7", [[17–52]常规分子二极管的分子电影,它不能用 Born-Oppenheimer 近似描述。光学光吸收后飞秒内几乎立即电子重排向导电态,同时结构敲入倾斜构型。改编自[8–10]及其中文献], width: 88%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.4 能源研究中的应用]]
理解这种"超越 Born-Oppenheimer"行为并把这类系统性质与智能半导体塑料类型化合物结合,可构建具有很高效率的柔性固态塑料型太阳能电池和有机发光二极管(图17.8)。

作为连续技术发展和各种方法开发过程中导出的化学规则和时间定律的结果,优化太阳能电池有机材料和器件的功能性能已成为可能(图17.8)。

通过把基础方法发展移入应用领域(也作为方法发展的证明),承诺循环闭合:第三代和第四代 X 射线源可帮助优化现代材料性能策略。为测试"分子电影"方法导出的结构动力学定律是否对分子系统应用有直接后果,已构建有机太阳能电池和有机发光二极管等电子器件,图17.8展示这些努力。

如电流-电压(I–V)曲线所见,与半导体塑料材料(本身不具光活性)结合,可设计高效、高机械柔性和廉价生产的有机太阳能电池。由于时间分辨 X 射线方法可分离"局部到全局"和"全局到局部"结构响应,器件如储能的期望功能作用可与基于非期望加热和能量猝灭过程的"耗能"过程区分。图17.7展示优化整体有机太阳能电池的结构机制。光吸收发色团单元上微小原子变化导致其功能动力学完全切换——从吸光太阳能电池器件[53–59]到发光有机二极管[54]。另一例子中,从时间分辨 X 射线衍射(TR-XRD)研究理解有机材料结晶过程,影响了熔融 PET 瓶回收为超硬聚乙烯的回收工艺优化[56]。这种超硬塑料目前用于全球生产的每第二台风力机。

#figfile("17.8", [[53–59]一旦理解结构弛豫过程,导出的结构和动力学性质可用于改善功能动力学性能,允许发展新型有机太阳能电池(OSC)(见电流-电压(I–V)曲线)或基于塑料的有机发光二极管(OLED)(见插图)。改编自[8–10]及其中文献], width: 88%)

然而当前例子强调,现实世界功能材料、药物、催化剂或能量转换材料并不总是结晶的,也远非进行模型型研究时看起来那样周期理想排列。如果系统固有多少分辨率不允许如此详细研究,超快 X 射线光谱与超快 X 射线衍射或散射组合作为"局部到全局方法"提供所研究分子的构型和电荷信息[17–52,60–76]。该方法将在下章描述。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.5 从局部到全局:超快多维软 X 射线光谱与超快 X 射线衍射携手]]
由于超快 X 射线光谱和 X 射线衍射在 X 射线自由电子激光科学中可"携手",它们开辟研究复杂化学反应的新方式。

X 射线衍射[17–59]和 X 射线光谱[60–76]是互补技术。X 射线光谱允许以元素、轨道和位点特异性方式探测电子性质,例如成键或氧化态变化[63]。由于获得所研究系统的局部信息,该方法称为局部方法。X 射线衍射探测整个体相的结构变化,称为全局方法。这些方法可获得目标系统的整体结构性质。此外同时应用两种方法可获得更完整信息。然而为跟踪反应起点与终点间整个反应路径或反应中间体,实验方法必须扩展到时分辨方法,即泵浦-探测方案,如上一节所述并在图17.9显示。

随着第一个 X 射线 FEL——德国汉堡 DESY 的 FLASH 出现,实现用于研究超快化学反应过程的 X 射线光谱和衍射成为可能。下面展示在 FEL 装置 FLASH 和 LCLS 进行的两项开创性软 X 射线实验。

第一个例子是银山嵛酸盐时间分辨 X 射线衍射测量[60–76],并展望液体射流与 X 射线光谱组合;第二个例子是铁五羰基(Fe(CO)₅)飞秒时间分辨 X 射线光谱实验[78–81]。图17.10a 显示为 FEL 此类实验发展的装置。研究了嵌入超分子有机结构中的含银氧化还原系统的超快 X 射线衍射(图17.10b)。该实验是原理验证,利用 FEL 辐射实时研究化学系统超快 X 射线衍射。通过研究 Bragg 反射时间演化(图17.10c),发现部分光化学诱导和热传播影响反应动力学的复杂光诱导转变动力学。

衰减曲线描绘超快转变在整个材料中的传播。黑区表示未转变材料,白区表示转变材料岛。

#figfile("17.9", [[60–76]应用于光学区的各种泵浦-探测实验原理(左)及 X 射线区相应类型实验(右)。光学激光泵浦初始化化学反应,光学(左)或 X 射线激光脉冲(右)探测进行中的反应路径。右:可记录 X 射线光谱和 X 射线衍射信号,产生互补信息。改编自[8–10]及其中文献], width: 88%)
#figfile("17.10", [[60–76]a FEL 装置 FLASH 上的 X 射线光子终端站;模块化搭建的终端站用于(b)和(c)所示实验。b 单 shot FEL 脉冲研究的银山嵛酸盐 Bragg 衍射峰(110)。c 光激发后 Bragg 峰的时间依赖行为。改编自[8–10]及其中文献], width: 88%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.6 双分子反应研究与光催化中的应用]]
软 X 射线光谱领域另一实验最近为研究光催化而发展。为开创性时间分辨 X 射线光谱测量,图17.10中 FLASH 终端站通过添加 Rowland 圆几何软 X 射线光谱仪改造[63,66,77–80]。这种所谓液体射流(LJ)终端站随后成功用于美国斯坦福 SLAC LCLS-FEL 上 Fe(CO)₅ 共振非弹性 X 射线散射(RIXS)实验。类似终端站已在 DESY/汉堡[15]和 HZB/柏林高通量 X 射线装置建造,用于软 X 射线光谱实验。

上述实验[77–80]中,实时研究乙醇中 Fe(CO)₅ 解离。266 nm 光子光激发后(图17.11a),Fe(CO)₅ 在溶剂辅助下解离为四羰基铁(Fe(CO)₄)和一氧化碳(CO)。每个时间延迟,入射单色 FEL 光子能量扫描过 Fe 2p 边,记录 X 射线发射光谱。

时间演化由泵浦(正时间延迟)和未泵浦(负时间延迟)Fe(CO)₅ 发射光谱之差导出。图17.11总结乙醇辅助 Fe(CO)₅ 光解离路径,模拟与实验比较。反应复杂性由于三重态形成和衰减增加,图17.11b–e 总结飞秒自旋交叉和配合物形成时乙醇中 Fe(CO)₄ 价电子结构演化。

涉及轨道按 Fe 2p 和 3d 或配体 2p 特征以及沿 Fe–CO 键对称性指认。图17.11b 中星号(*)标记 Fe(CO)₅ 基态电子构型的反键轨道和激光泵浦—X 射线探测过程的单电子跃迁。(Fe(CO)₅ → Fe(CO)₄ + CO)解离由光学 dπ → 2π* 激发引发。Fe L3 吸收边到最终价激发态的 RIXS 测量涉及探测 dπ → dσ* 跃迁。图17.11(c 上)说明泵浦和未泵浦样品总和的差 RIXS 光谱(入射光子能量的 RIXS 强度对能量转移 eV)。图17.11(c 下)显示区域(1–4)的时间结构与激发(E)、三重态(T)和配体配合物(L)的模拟布居比较。图17.11d 显示 Fe(CO)₅ 在负时间延迟的测量 RIXS 光谱,以及 0–700 fs 和 0.7–3.5 ps 延迟区间后的差(颜色编码)。通过减去权重 0.9 的负时间延迟分离泵浦贡献。实验数据与图17.11e 显示 RIXS 计算比较。描绘 Fe(CO)₅ 基态和热态以及 Fe(CO)₄ 各种价激发态的模拟 Fe L3-RIXS 强度和分子轨道图。2p → LUMO 共振位置和 dπ → dσ* RIXS 跃迁由箭头标记。早期时间演化的 RIXS 图样只有考虑 Fe(CO)₄ 与溶剂间配合物才能重现。

#figfile("17.11", [[77–80]a Fe(CO)₅ 光解离。b–e 飞秒自旋交叉和配合物形成时 Fe(CO)₄/EtOH 价电子结构演化。激光泵浦—X 射线探测实验项图(b)、测量(c,d)和模拟(e)RIXS 散射光谱(含/不含激发态(E)、三重态(T)和配体配合物(L) Fe(CO)₄ 动力学模型)。d:实验 Fe L3-RIXS 强度(颜色编码)对能量转移和入射光子能量。(d 上)Fe(CO)₅ 基态(负延迟,探测在泵浦前,散射到 dπ^7 dσ*^1 和 dπ^7 2π*^1 由圆圈标记)。(d 中下)0–700 fs 和 0.7–3.5 ps 时间延迟的差强度。e 计算的 Fe L3-RIXS 强度(颜色编码同 d)和 Fe(CO)₅(基态和热态)、激发、三重态、单重态 Fe(CO)₄(均非络合)和溶剂络合单重态 Fe(CO)₄–EtOH 的分子轨道图。改编自[8–10]及其中文献], width: 94%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.7 单分子液相反应动力学应用]]
在硬 X 射线区[81–89],"局部到全局"方法也通过结合 X 射线光谱与 X 射线散射技术建立。应用这些技术研究各种金属有机系统的超快结构动力学[84,88,89]。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.8 生物电子学、水溶液和益生元反应动力学应用]]
在生物电子学、水溶液和益生元反应动力学及生物物理中,利用高通量 X 射线源的超快光子入/光子出发展允许研究生物相关溶剂和蛋白质在其结构反应期间的性质[90–108,115,116,118,121]。文献引用例子包括用超短高通量 X 射线源 X 射线辐射研究的各种小到高分子模型系统——准周期系统 X 射线散射(图17.12)[90,94–103]、大分子 X 射线散射(图17.13和17.14)[90,115,116,118,121]和 X 射线光谱(图17.15)[91–93,104–108]。

给出高通量时间分辨 X 射线散射软凝聚态动力学研究的两个例子[90–108,115,116,118,121]:第一,液晶到微乳液系统相变动力学研究(图17.12)[95],第二,复杂蛋白质动力学实时研究(图17.13/17.14)[115,116]。

液晶类型软凝聚态系统中(图17.12),发生与化学和生物系统相关的多种相序转变,从液体到自组装软固体(如膜或液晶)。本例研究液晶到微乳液相变驱动力(活化能和熵)的动力学(图17.12左)。工作目的是澄清两亲分子浓度效应对这些自组装过程性质的影响。

通过用激光染料光敏化模型系统(聚烷基二醇醚(C10E4)、水、癸烷和环己烷),相变可有效光诱导并通过吸收光学光子控制(作为光诱导相变,PIPT)。光转变条件选择使系统起始处于热平衡。应用时间分辨光小角 X 射线散射发现,转化过程依赖表面活性剂浓度和活化能,可通过诱导时间长度观察(图17.12右)。相变虽由光触发,但决速步骤仍扩散控制。

#figfile("17.12", [[90–95,95–108,115,116,118,121](左)水与油等体积分数的 C10E4、水、正癸烷和环己烷系统相图。青色表示两相共存区,深灰为 ME 相,白为 LC 相。点表示相边界点。箭头指示 PIPT 实验浓度。插图:相应相示意及特征长度尺度如相关长度 ξ(ME)和层间距离 d(LC)。(右)TR-SAXS 研究光诱导 ME-LC 相变。ME 减少和层状相增加类似所发现 Bragg 峰同时增加。单指数成核和生长期之前有浓度依赖诱导时间。插图:LC 散射曲线。改编自[8–10]及其中文献], width: 92%)

第二个例子中,X 射线散射技术包括小角/广角 X 射线散射(SAXS/WAXS)越来越多用于表征生物大分子及其复合物在溶液中的结构和相互作用(图17.13和17.14)[90,94–103,115,116,118,121]。它是表征柔性、部分折叠和去折叠蛋白质系统的首选方法。X 射线散射是不能用晶体学或 NMR 研究蛋白质的最后手段,并作为与不同生物物理技术互补的技术回答挑战性科学问题。X 射线散射技术与第四维"时间"结合产生蛋白质运动从皮秒到天的层级时间尺度的结构动力学和动力学信息(图17.13)。

在 X 射线散射技术的"第四维——时间"中(图17.13),即使研究非光活性蛋白质动力学,可访问时间尺度从小时到飞秒,使用不同时间分辨 X 射线散射技术。列出的各种时间分辨和原位 X 射线散射技术与光子触发时间分辨 X 射线散射技术互补,可适配普遍非光活性蛋白质的结构动力学研究。

根据所研究系统时间尺度,已证明还可把 X 射线散射技术如漫散射 X 射线与压力跳跃、温度跳跃、电场调制和结构冻结方法结合,或在化学调制方面与快速混合或光开关方法结合。

#figfile("17.13", [[90–108,115,116,118,121]X 射线散射技术的"第四维——时间"。使用不同时间分辨 X 射线散射技术研究非光活性蛋白质动力学的可访问时间尺度及典型信号变化,附代表性已发表文献。a 固有,b 压力跳跃,c 电场调制,d 电磁场调制,e 结构冻结。f SAXS 耦合尺寸排阻色谱(SEC)技术,g 借助微流控器件的快速混合。改编自[8–10]及其中文献], width: 94%)
#figfile("17.14", [[91–93,104–108]研究泛素去折叠过程的快速混合 TR-SAXS 实验。a 20 微通道连续流微流控器件。b 动力学泛素去折叠研究 TR-SAXS 装置(A:泛素溶液,B:8 M 盐酸胍溶液,C:水,D:20 微通道微流控器件,E:外部玻璃毛细管(X 射线探测区),F:毛细管架,G:X 射线束,H:探测器)。c 瑞士 PSI cSAXS 束线集成快速混合 SAXS 实验装置。改编自[8–10]及其中文献], width: 92%)

第三个例子([91–93,104–108])集中于使用多维 X 射线光谱研究软凝聚态动力学,这里水溶液中离子动力学(图17.15)。离子周围水化壳对许多基本生物和化学过程至关重要。其局部物理化学性质与体相水很不同,难以实验探测。

通过把使用液体射流技术的核洞时钟光谱法(图17.15左)高分辨软 X 射线光谱与分子动力学模拟和从头电子结构计算结合,在分子水平阐明 MgCl₂ 溶液中水-离子相互作用。结果揭示盐离子主要影响紧邻水分子电子性质。此外第一溶剂化壳中水分子氧 K 边 X 射线发射光谱与体相水显著不同。离子特异性效应由水 X 射线发射光谱中指纹特征识别。Mg²⁺ 离子引起水孤对电子轨道红移,而 Cl⁻ 离子 3p 轨道在约 528 eV 引起水发射光谱额外峰(图17.15右)。

#figfile("17.15", [[90–108,115,116,118,121](左)研究软凝聚态反应动力学的核洞时钟光谱/共振非弹性 X 射线散射原理。(右)4 M MgCl₂ 与纯水差谱。差值代表氧核洞时钟时间尺度(5 fs)内 Mg²⁺ 周围水分子第一水化壳。改编自[8–10]及其中文献], width: 88%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.9 生物物理与气相生物分子应用]]
除已述把 X 射线散射技术(如漫散射 X 射线与压力跳跃、温度跳跃、电场调制和结构冻结方法,或化学调制方面快速混合或光开关方法)结合并成功应用于生物物理问题[90,94–103,115,116,118,121],或把核洞时钟和多维 X 射线光谱技术应用于水溶液和益生元问题[91–93,104–108],或生物物理研究新液体射流发展[120],在 X 射线光谱中各种其它耦合技术也成功证明。

同步辐射或自由电子激光辐射与电喷雾电离质谱等技术结合,允许导出研究大分子的全新实验技术[109–121]。例如在 FLASH 对气相泛素的质谱研究揭示快速局部结构响应,导致小碎片,产率随光子强度线性增加[109,119]。

研究光与生物相关分子相互作用已引起包括光化学过程如光捕获以及前沿癌症治疗技术相关蛋白质和 DNA 辐射损伤等众多研究领域兴趣。然而在凝聚相中,分离直接和间接辐射效应常困难[109–121]。

起初,气相孤立多原子分子研究限于对热分解稳定的小分子。为推进到更复杂生物分子系统,设计了新装置。这种移动式装置结合电喷雾电离源、射频(RF)质量过滤器、RF 阱和质谱仪,作为整体可与不同光子源接口(见图17.16)。电喷雾电离把生物分子离子从溶液引入气相,允许研究处于良定义状态的分子系统[109,111–114,119]。

电喷雾电离源与同步辐射[109,111–114]和自由电子激光[119]耦合,为研究生物分子系统电子结构及 VUV 和软 X 射线能量范围弛豫机制精细描述开辟道路。同步辐射可用宽范围光子能量使系统研究电离和解离随光子能量变化。内壳层激发提供局域能量沉积位点。

自由电子激光提供的极高光子通量和 fs 脉冲持续时间允许研究强场中分子性质。此外,利用自由电子激光优势于泵浦-探测方案,可研究气相生物分子内电荷迁移和电荷转移动力学。

#figfile("17.16", [[109,111–114,119]移动式 SMIS 装置结合电喷雾电离源、射频(RF)质量过滤器、RF 阱和质谱仪,作为整体可与不同光子源接口。改编自[8–10,114]及其中文献], width: 82%)

在 VUV 到软 X 射线区,已发现强迹象表明小肽内光吸收通过排斥态诱导芳香氨基酸侧链快速损失,发生在内能重新分配之前。侧链极快损失有效冷却剩余肽,可能使早期功能性肽子结构在光子辐照下存活。这种解离主要由肽骨架光吸收引起,似乎触发超快电荷迁移到侧链,而不导致骨架本身碎裂[111–114,119]。

下面研究 X 射线/肽或 X 射线/蛋白质相互作用随肽大小的函数。小肽如亮氨酸脑啡肽[109,112](五个氨基酸残基)解离成小亚胺碎片,而较大蛋白质如细胞色素 c(106 个氨基酸残基)只发生多重电离而无碎裂。大小依赖性解释为考虑肽中平均剩余过量能在分子转振模式上重新分配并在各自由度上平均。因此较大蛋白质由于更多重新分配能量自由度可处理更多能量。

在汉堡自由电子激光 FLASH 对气相蛋白质(泛素,76 个残基)的首次研究揭示两种不同光吸收区:少光子区(脉冲能量 0.1 µJ)非解离电离,对比多光子区(脉冲能量 2.3 µJ)侧链损失[119]。这些侧链碎片产率随脉冲中光子数线性增加。未发现骨架断裂导致中间碎片占优的区域。这些效应表明在 XUV 多光子区,蛋白质似乎作为小肽集合反应,在快速局部分裂过程中损失侧链。

近边 X 射线吸收精细结构光谱(NEXAFS)探测原子核心能级与分子内邻近分子键合态轨道间跃迁。因此 NEXAFS 是提供电子结构信息的强大结构工具。对气相寡核苷酸[114]、肽[109,112]和蛋白质[114c,118,119]取近边 X 射线吸收质谱(NEXAMS)数据显示类似薄膜和液体常规 NEXAFS 光谱的 (π*, σ*) 跃迁和 Rydberg 态。从不同单个电离和解离产物的 NEXAMS 信息可提取分子内额外结构和解离动力学。此外,气相 NEXAMS 方法可对蛋白质二级结构敏感,如蜂毒肽研究[113]所示。

蜂毒肽光激发情形,分子在电子激发和单 Auger 发射后最终单电离。蜂毒肽不同初始电荷态单电离母峰产率对碳 1s 边附近光子能量如图17.17(上)。光电离情形,分子在电子电离到连续态和单 Auger 电子发射后最终双电离。双电离母峰产率如图17.17(下)。

#figfile("17.17", [[109,111–114,119]蜂毒肽不同初始电荷态产率/NEXAMS 对光子能量。(上)碳 1s 边附近单电离母峰 NEXAMS 光谱。(下)电子电离到连续态和单 Auger 电子发射后双电离蜂毒肽 NEXAMS 光谱], width: 82%)

观察到共振 $(1s - pi*"_CO")$随电荷态增加而减少,与光激发情形趋势相反。NEXAMS 性质和光电离行为解释为二次电子对分子的额外电离以及分子被这些电子击中的概率取决于其几何。因此,电荷态 2+ 的螺旋且更紧致结构相比四电荷线性结构,分子被逃逸电子再次击中的概率更高。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.10 单分子气相反应超快成像]]
X 射线自由电子激光的出现不仅使凝聚相新研究成为可能(如本章前几节所述),也带来研究气相动力学过程的前所未有可能。极短极强 X 射线脉冲首次使通过电子或离子动量谱学,在多重元素特异性内壳层吸收后探测超快光诱导分子动力学成为可能。

这些新第四代光源也要求新颖专用仪器(图17.18)。为此发展了不同终端站,最初特别是用于原子、分子和光学物理(AMO)束线,这是 2009 年 LCLS 首先运行的束线[122,122–163]。2009 至 2012 年若干早期开创性实验在 AMO 束线 CFEL-ASG MultiPurpose(CAMP)终端站进行[125,127],见图17.18,它在汉堡自由电子激光科学中心(CFEL)马克斯·普朗克高级研究组(ASG)内发展。该仪器实验范围从生物分子、纳米晶体和团簇 X 射线成像[122,125,127–150]到原子和小气相分子(时间分辨)离子和电子光谱[122,122–127,151–163]。自 2014 年,CAMP 是 DESY(汉堡)FLASH/BL1 永久用户终端站[124],其后继 LAMP 已在 LCLS AMO 束线运行[16b]。

#figfile("17.18", [[122,122–127,127–163]2012 年 LCLS AMO 束线 FLASH/CFEL-ASG MultiPurpose(CAMP)终端站。自 2014 年,CAMP 是 DESY(汉堡)FLASH/BL1 永久终端站。该仪器可采用各种实验技术,包括气相化学反应新颖时间分辨 X 射线研究。右侧显示 CAMP 双面速度映射成像谱仪。改编自[8–10]及其中文献], width: 90%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.11 纳米科学与多光子电离应用]]
此外,在 LCLS 发展了高场物理(HFP)仪器[128–150],容纳离子动量谱仪和几个安装在不同角度的电子飞行时间谱仪。它还提供脉冲超声分子束,把气相分子输送到相互作用区。下面例子以及其它多个开创性气相研究已在 HFP 仪器进行[122–150]。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.12 单分子气相动力学应用]]
气相 FEL 实验允许质疑化学基本定义,例如研究超越 Born-Oppenheimer 近似的过程。作为例子,这里展示两种具有不同光化学的互补卤甲烷分子紫外泵浦、X 射线探测研究[122,122–124,126,151–163]。

图17.19显示碘甲烷(CH₃I)和氟甲烷(CH₃F)示意势能曲线(PEC),说明不同卤素物种产生定性不同 PEC [122,152–155,161,163]。原因之一是碘和氟电负性显著不同,使 C–F 键相比 C–I 键稳定。吸收一个 267 nm 紫外光子后,CH₃I 解离为两个中性碎片 CH₃ + I,而 CH₃F 中 4.6 eV 无 PEC 共振可达。后一情形,同一分子吸收至少三个紫外光子布居几个更高离子 PEC,也导致分子解离。

可调时间延迟后,强 X 射线脉冲(727 eV,1 mJ)通过主要电离碘(3d)或氟(1s)能级探测解离系统,因为它们大吸收截面(I 为 3.3 Mb,F 为 0.4 Mb,CH₃ 为 0.1 Mb),导致卤素上局域正电荷[122,152–155,161,163]。

在如此高 X 射线强度下,单分子可吸收许多光子,产生高达 I21+/F4+ 和 C4+ 的极高度带电离子。

由于电荷最初局域在卤素原子,检测到高度带电碳离子已表明电荷在碎裂前或期间在分子内重排。

图17.20显示 I6+ + CH₃ 的计算静电势,对两碎片间三个不同核间距以及最高占据轨道结合能。完整分子(a)中电子离域,但随着碎片分开势垒上升,直到某临界距离(b)达到电子结合能。

因此对较大距离(c),经典上电子可视为局域在两碎片之一。正是从束缚分子到孤立原子的转变由时间分辨离子谱学探测[122,152–155,161,163]。

碘甲烷和氟甲烷选定离子的延迟依赖飞行时间峰见图17.21。显然两分子碎裂图样定性不同。对碘电荷态 ≥I4+,正延迟处低能离子出现清晰可见(图17.21a 通道 3)。

CH₃I 和 CH₃F 都观察到长距离分子内电子转移特征,重建的临界距离(对 I21+ 高达 15 Å)与经典越垒模型良好一致。

这些离子来自图17.21 对碘甲烷所示泵浦-探测过程,可用于提取临界核间距,对给定电荷态经典允许电子从甲基转移到碘的最大距离[122,152–155,161,163]。

图17.21 还可见另两个通道,对应仅由 FEL 使完整分子 Coulomb 爆炸(1)和由多光子紫外吸收诱导离子解离(2),如图17.21 对氟甲烷所示,在 CH₃I 中也以较低概率发生。氟离子中低能通道缺失。

#figfile("17.19", [[122,122–127,151–163]碘甲烷(左)和氟甲烷(右)示意势能曲线。CH₃I 吸收一个 267 nm 光子共振布居排斥中性态,而 CH₃F 多光子紫外吸收布居几个更高离子态。给定时间延迟后,这些态由相应卤素原子被一个或几个 X 射线光子内壳层电离后的 Coulomb 爆炸探测,探测从分子到孤立原子的转变。改编自[8–10]及其中文献], width: 92%)
#figfile("17.20", [[122,122–127,151–163]计算 I6+ 原子与中性甲基自由基的 Coulomb 势,a 平衡距离,b 临界距离(见正文),c 孤立原子(经典图像)。蓝色虚线表示最高占据轨道电子能量。改编自[8–10]及其中文献], width: 86%)
#figfile("17.21", [[122,122–127,151–163]a–b 碘甲烷和氟甲烷选定碎片飞行时间谱随泵浦-探测延迟的函数。不同碎裂通道由 1、2、3 表示(见正文)。此外(c)和(d)中计算延迟依赖飞行时间曲线叠加数据,对应渐近动能 0.4 eV。正延迟对应紫外脉冲先于 X 射线脉冲到达。改编自[8–10]及其中文献], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.13 展望与结论:欧洲 X 射线自由电子激光上首批高重复频率超快硬/软 X 射线化学反应研究]]
本章试图全面总结利用软硬 X 射线自由电子激光辐射的首批开创性化学研究工具发展。结构动力学和"分子电影"概念已在各种物质状态和不同化学反应类型中引入并确认:气相(单分子)、液相(单分子和双分子)和固态。

已引入需要为不同化学系统和反应类别发展的新实验 FEL 概念,并演示其在 FEL 化学研究各领域从分子反应研究、光催化到能源研究和生物物理的开创性应用。所有报道实验就其类型而言都是开创性的。已成功证明用 FEL 辐射在气相、液相和固相中实时跟踪化学反应是可能的。已与自由电子激光源发展的其它令人兴奋技术比较。

由于软硬 X 射线 FEL 首次运行时间(2005–2018)与协作研究中心 SFB755"纳米尺度光子成像"启动和运行时间(2007–2019)重合,化学研究的 FEL 里程碑直接在 SFB755 内及时报道。因此从我们方面,SFB 覆盖迄今实验努力最宝贵的"生命周期",使其作为智力交流和科学支持平台以及格廷根校园共同努力对我们最重要、必需和特殊。上一段描绘的每项进一步发展都可建立在 SFB 支持的科学建设平台上。

自 2017 年底,欧洲 X 射线自由电子激光作为第一个第二代 FEL 可运行。它统一 MHz 重复频率能力与最高亮度、稳定时间同步(允许飞秒时间分辨实验)、最高相干度、可调性等,允许实验从第一代 FEL 开创性实验演化,也走向采用多维 X 射线光谱或超快非弹性散射技术的新实验策略。在"分子电影"领域,首批可行性和演示实验已进行,并在现有 X 射线 FEL 化学研究背景下讨论。未来 10 年新超导直线加速器技术将运行(即 LCLS-II),允许扩展现有技术,并实现实验范式从概念验证研究转向样品好奇心驱动 X 射线实验。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[17.14 致谢]]
感谢 Helmholtz 联合会持续财务支持和 DESY 优先使用 X 射线仪器。感谢 DESY 工作人员在大规模设施技术和计算机支持方面的干练帮助。2017 年前,感谢马克斯·普朗克联合会持续财务支持。感谢马克斯·普朗克生物物理化学研究所车间和化学设施在化学合成、分析以及微型装置技术设计和计算机支持方面的干练帮助。

当 SFB755"纳米尺度光子成像"于 2006 年启动时,同步辐射研究者面临发展和证明 X 射线自由电子激光科学的下一个挑战。过去 12 年,本章展示的利用 X 射线自由电子激光和同步辐射研究的方法发展工作全程得到德国研究基金会协作研究中心 SFB755"纳米尺度光子成像"(项目 B03 和 B10)财务支持。本章也展示的系统与样品相关研究工作由协作研究中心 SFB1073"能量转换的原子尺度控制"(项目 B06 和 C02)资助。此外感谢德国学术交流中心 DAAD、Alexander von Humboldt 基金会 AvH、化学工业基金会 FCI、Aventis 基金会、"Niedersachsen Vorab"、大众基金会 Peter-Paul-Ewald 奖学金项目(No 87008)财务支持。

Daniel Rolles("观察化学行动"(VH-NG-904,2012–2017),现堪萨斯州立大学)和 Sadia Bari("气相生物分子结构与动力学"(VH-NG-1104,2016 至今))的独立青年研究组还得到 SFB755 项目 B03 额外财务支持(见"参考文献")。

感谢马克斯·普朗克联合会高级研究组 2006–2011 年财务支持,2012 年起感谢 Helmholtz 联合会倡议与网络基金(项目:VH-NG-1104、NV-NG-904、HG-recruitment、HG-Innovation "ECRAPS"、HG-Innovation "HESEB/SESAME"、DSF、DASHH、DGP、CMWS)。

感谢德国-以色列科学研究与发展基金会(GIF)和 Technion Society/BMBF 对教育和研究的支持。过去十年,感谢 Helmholtz 柏林中心(HZB——A. Foehlisch 教授及其团队)束线工作人员的富有成果合作、实验支持和热情接待。感谢欧洲同步辐射装置束线负责人……(以下略)

#refhead()
\#refs-list(
 [1. Madey, J.M.J.: Stimulated emission of bremsstrahlung in a periodic magnetic ﬁeld. J. Appl. Phys. 42(5), 1906–1913 (1971). https://doi.org/10.1063/1.1660466],
 [2. Benson, S., Deacon, D.A.G., Eckstein, J.N., Madey, J.M.J., Robinson, K., Smith, T.I., Taber, R.: Review of recent experimental results from the stanford 3 µ m free-electron laser. Le J. de Physique Colloques 44(C1), C1–353–C1–362 (1983). https://doi.org/10.1051/jphyscol:],
 [3. Halbach, K.: Permanent magnet undulators. Le J. de Physique Colloques 44(C1), C1–211– C1–216 (1983). https://doi.org/10.1051/jphyscol:1983120],
 [4. Kondratenko, A.M., Saldin, E.L.: Linear theory of free-electron lasers with fabry-perot res- onators. Sov. Phys.-Tech. Phys.(Engl. Transl.);(United States) 27(2) (1982)],
 [5. Luccio, A., Pellegrini, C.: One dimensional numerical simulation of a free-electron laser– storage ring system. Le J. de Physique Colloques 44(C1), C1–373–C1–374 (1983). https:// doi.org/10.1051/jphyscol:1983133],
 [6. Madey, J.M.J.: Application of transverse gradient wigglers in high efﬁciency storage ring fel’s. Le J. de Physique Colloques 44(C1), C1–169–C1–178 (1983). https://doi.org/10.1051/ jphyscol:1983116],
 [7. Sprangle, P., Smith, R.A.: Theory of free-electron lasers. Phys. Rev. A 21(1), 293–301 (1980). https://doi.org/10.1103/physreva.21.293],
 [8. Bari, S., Boll, R., Idzik, K., Kubicek, K., Raiser, D., Veedu, S.T., Yin, Z., Techert, S.: Ultrafast time structure imprints in complex chemical and biochemical reactions. R. Soc. Chem. (2017). https://doi.org/10.1039/9781782624097],
 [9. Techert, S.: Handbook for using free-electron lasers in chemical research. Struct. Dyn. (2019). In press],
 [10. Techert, S.: Tutorial lecture, iff spring school (2019). https://www.fz-juelich.de/SharedDocs/ Termine/PGI/EN/2019/2019-03-11-IFFSpringSchool-50th.html],
 [11. Schmatz, S.: Four-mode calculations of resonance states of intermediate complexes in the SN2 reaction Cl−+ CH3Cl to ClCH3 + Cl−. J. Chem. Phys. 118(1–3), 4499–4516 (2003). https://doi.org/10.1063/1.1541626],
 [12. Techert, S.: First-, second- and third-order correlation function in time-resolved X-ray diffraction experiments. J. Appl. Crystallogr. 37(3), 445–450 (2004). https://doi.org/10.1107/ s0021889804007381],
 [13. Techert, S., Schmatz, S.: Time-resolved X-ray scattering and the observation of intramolec- ular reaction dynamics in liquids. Zeitschrift für Physikalische Chem. 216(10–12), 575–583 (2002). https://doi.org/10.1515/zpch-2015-0610 Development of Ultrafast X-ray Free Electron Laser Tools …],
 [14. Techert, S., Schotte, F., Wulff, M.: Picosecond X-ray diffraction probed transient structural changes in organic solids. Phys. Rev. Lett. 86(10), 2030–2033 (2001). https://doi.org/10.1103/ physrevlett.86.2030],
 [15. (a) ﬂash; (b) lcls, (c) sacla, (d) swissfel, (e) european xfel],
 [16. Debnarova, A., Techert, S., Schmatz, S.: Ab initio treatment of time-resolved X-ray scattering: application to the photoisomerization of stilbene. J. Chem. Phys. 125(22), 224,101–224,108 (2006). https://doi.org/10.1063/1.2400231],
 [17. See Ref. [28] pp. 335–337],
 [18. Altarelli, M., Brinkmann, R., Chergui, M., Decking, W., Dobson, B., Düsterer, S., Grübel, G., Graeff, W., Graafsma, H., Hajdu, J., Marangos, J., Pﬂüger, J., Redlin, H., Riley, D., Robinson, I., Rossbach, J., Schwarz, A., Tiedtke, K., Tschentscher, T., Vartaniants, I., Wabnitz, H., Weise, R.W., Witte, H.K., Wolf, A., Wulff, M., Yurkov, M.: The european X-ray free-electron laser (2007)],
 [19. Blome, C., Tschentscher, T., Davaasambuu, J., Durand, P., Techert, S.: Femtosecond time- resolved powder diffraction experiments using hard X-ray free-electron lasers. J. Synchrotron Radiat. 12(6), 812–819 (2005). https://doi.org/10.1107/s0909049505026464],
 [20. Blome, C., Tschentscher, T., Davaasambuu, J., Durand, P., Techert, S.: Ultrafast time-resolved powder diffraction using free-electron laser radiation. In: AIP Conference Proceedings. AIP (2007). https://doi.org/10.1063/1.2436292],
 [21. Busse, G., Tschentscher, T., Plech, A., Wulff, M., Frederichs, B., Techert, S.: First inves- tigations of the kinetics of the topochemical reaction of p-formyl-trans-cinnamic acid by time-resolved X-ray diffraction. Faraday Discuss. 122, 105–117 (2002). https://doi.org/10. 1039/b202831j],
 [22. Cavalieri, A.L., Fritz, D.M., Lee, S.H., Bucksbaum, P.H., Reis, D.A., Rudati, J., Mills, D.M., Fuoss, P.H., Stephenson, G.B., Kao, C.C., Siddons, D.P., Lowney, D.P., MacPhee, A.G., Weinstein, D., Falcone, R.W., Pahl, R., Als-Nielsen, J., Blome, C., Düsterer, S., Ischebeck, R., Schlarb, H., Schulte-Schrepping, H., Tschentscher, T., Schneider, J., Hignette, O., Sette, F., Sokolowski-Tinten, K., Chapman, H.N., Lee, R.W., Hansen, T.N., Synnergren, O., Larsson, J., Techert, S., Sheppard, J., Wark, J.S., Bergh, M., Caleman, C., Huldt, G., van der Spoel, D., Timneanu, N., Hajdu, J., Akre, R.A., Bong, E., Emma, P., Krejcik, P., Arthur, J., Brennan, S., Gaffney, K.J., Lindenberg, A.M., Luening, K., Hastings, J.B.: Clocking femtosecond X-rays. Phys. Rev. Lett. 94, 11 (2005). https://doi.org/10.1103/PhysRevLett.94.114801],
 [23. Collet,E.,Lemee-Cailleau,M.H.,Cointe,M.B.L.,Cailleau,H.,Wulff,M.,Luty,T.,Koshihara, S.Y., Meyer, M., Toupet, L., Rabiller, P., Techert, S.: Laser-induced ferroelectric structural order in an organic charge-transfer crystal. Science 300(5619), 612–615 (2003). https://doi. org/10.1126/science.1082001],
 [24. Davaasambuu, J., Busse, G., Techert, S.: Aspects of the photodimerization mechanism of 2, 4-dichlorocinnamic acid studied by kinetic photocrystallography? J. Phys. Chem. A 110(9), 3261–3265 (2006). https://doi.org/10.1021/jp054723m],
 [25. Davaasambuu, J., Durand, P., Techert, S.: Experimental requirements for light-induced reac- tions in powders investigated by time-resolved x-ray diffraction. J. Synchrotron Radiat. 11(6), 483–489 (2004). https://doi.org/10.1107/s090904950402463x],
 [26. Davaasambuu, J., Wright, J., Soerensen, H.O., Schmidt, S., Poulsen, H.F., Techert, S.: An application of multigrain approaches to the structural solution of grains from polycrystalline samples. Solid State Phenom. 288, 119–123 (2019). https://doi.org/10.4028/www.scientiﬁc. net/SSP.288.119],
 [27. Debnarova, A., Techert, S., Schmatz, S.: Contribution of coulomb explosion to form factors and mosaicity spread in single particle X-ray scattering. Phys. Chem. Chem. Phys. 16(2), 792–798 (2014). https://doi.org/10.1039/c3cp54011a],
 [28. Fuest, H.: Built-up of a time correlated single photon counting apparatus for optical control in photo crystallography (2012)],
 [29. Hallmann, J.: Photoinduced solid-state reactions—spectroscopy and X-ray diffraction analy- sis (2010)],
 [30. Hallmann, J., More, R., Morgenroth, W., Paulmann, C., Kong, Q., Wulff, M., Techert, S.: Evidence for point transformations in photoactive molecular crystals by the photoinduced creation of diffuse diffraction patterns. J. Phys. Chem. B 116(36), 10996–11003 (2012). https://doi.org/10.1021/jp3020832],
 [31. Hallmann, J., Morgenroth, W., Paulmann, C., Davaasambuu, J., Kong, Q., Wulff, M., Techert, S.: Time-resolved X-ray diffraction of the photochromic α-styrylpyrylium triﬂuoromethane- sulfonate crystal ﬁlms reveals ultrafast structural switching. J. Am. Chem. Soc. 131(41), 15018–15025 (2009). https://doi.org/10.1021/ja905484u],
 [32. Hallmann, J., Techert, S.: Photoluminescence properties of a molecular organic switching system. J. Phys. Chem. Lett. 1(6), 959–961 (2010). https://doi.org/10.1021/jz100115k],
 [33. Krasniqi, F., Zhong, Y.P., Reis, D.A., Scholz, M., Hartmann, R., Hartmann, A., Rolles, D., Rudenko, A., Epp, S.W., Foucar, L., Trigo, M., Fuchs, M., Fritz, D.M., Cammarata, M., Zhu, D., Lemke, H., Braune, M., Ilchen, M., Larsson, J., Techert, S., Strüder, L., Schlichting, I., Ullrich, J.: Resonant X-ray emission spectroscopy with free- electron lasers: nonequilibrium electron dynamics in highly excited polar semiconductors. In: Research in Optical Sciences. OSA (2012). https://doi.org/10.1364/icusd.2012.iw1d.2],
 [34. Kubiˇcek, K., Veedu, S.T., Storozhuk, D., Kia, R., Techert, S.: Geometric and electronic prop- erties in a series of phosphorescent heteroleptic cu(i) complexes: crystallographic and com- putational studies. Polyhedron 124, 166–176 (2017). https://doi.org/10.1016/j.poly.2016.12.],
 [35. Lindenberg, A.M., Larsson, J., Sokolowski-Tinten, K., Gaffney, K., Blome, C., Synnergren, O., Sheppard, J., Caleman, C., MacPhee, A.G., Weinstein, D., Lowney, D.P., Allison, T., Matthews, T., Falcone, R.W., Cavalieri, A.L., Fritz, D.M., Lee, S.H., Bucksbaum, P.H., Reis, D.A.,Rudati,J.,Mills,D.M.,Fuoss,P.H.,Stephenson,G.B.,Kao,C.C.,Siddons,D.P.,Pahl,R., Als-Nielsen, J., Dusterer, S., Ischebeck, R., Schlarb, H., Shulte-Schrepping, H., Tschentscher, T., Schneider, J., Hignette, O., Sette, F., Chapman, H.N., Lee, R.W., Hansen, T.N., Techert, S., Wark, J.S., Bergh, M., Huldt, G., van der Spoel, D., Timneanu, M., Hajdu, J., von der Linde, D., Akre, R.A., Bong, E., Emma, P., Krejcik, P., Arthur, J., Brennan, S., Luening, K., Hastings, J.B.: Atomic-scale visualization of inertial dynamics. Science 308(5720), 392–395 (2005). https://doi.org/10.1126/science.1107996],
 [36. Messerschmidt, M., Tschentscher, T., Cammarata, M., Meents, A., Sager, C., Davaasambuu, J., Busse, G., Techert, S.: Ultrafast potential energy surface softening of one-dimensional organic conductors revealed by picosecond time-resolved laue crystallography. J. Phys. Chem. A 114(29), 7677–7681 (2010). https://doi.org/10.1021/jp104081b],
 [37. More, R.: Untersuchung zur strukturdynamik organischer molekularer halbleiter: Photo- chemische festkörperreaktionen—protonentransfer in carbonsäuredimeren (2012)],
 [38. Moré, R., Busse, G., Hallmann, J., Paulmann, C., Scholz, M., Techert, S.: Photodimerization of crystalline 9-anthracenecarboxylic acid: a nontopotactic autocatalytic transformation. he J. Phys. Chem. C 114(9), 4142–4148 (2010). https://doi.org/10.1021/jp909513v],
 [39. Moré, R., Scholz, M., Busse, G., Busse, L., Paulmann, C., Tolkiehn, M., Techert, S.: Hydrogen bond dynamics in crystalline β-9-anthracene carboxylic acid—a combined crystallographic and spectroscopic study. Phys. Chem. Chem. Phys. 14(29), 10,187 (2012). https://doi.org/10. 1039/c2cp40216e],
 [40. Neutze, R., Techert, S.: Watching ultrafast chemistry with FEL radiation. TESLA Tech. Des. Rep.—Part I, (2001)],
 [41. Quevedo, W., Busse, G., Hallmann, J., Moré, R., Petri, M., Krasniqi, F., Rudenko, A., Tschentscher, T., Stojanovic, N., Düsterer, S., Treusch, R., Tolkiehn, M., Techert, S., Rajkovic, I.: Ultrafast time dynamics studies of periodic lattices with free electron laser radiation. J. Appl. Phys. 112(9), 093,519 (2012). https://doi.org/10.1063/1.4764918],
 [42. Rajkovic, I., Busse, G., Hallmann, J., Moré, R., Petri, M., Quevedo, W., Krasniqi, F., Rudenko, A., Tschentscher, T., Stojanovic, N., Düsterer, S., Treusch, R., Tolkiehn, M., Techert, S.: Diffraction properties of periodic lattices under free electron laser radiation. Phys. Rev. Lett. 104(12) (2010). https://doi.org/10.1103/physrevlett.104.125503],
 [43. Scholz, M.: Ultrafast X-ray diffraction of metalloorganic compounds (2010) Development of Ultrafast X-ray Free Electron Laser Tools …],
 [44. Schotte, F., Techert, S., Anﬁnrud, P., Srajer, V., Moffat, K., Wulff, M.: Recent advantages in the generation of pulsed synchrotron radiation suitable for picosecond time-resolved X-ray studies. Wiley-Interscience (2002)],
 [45. Sørensen, H.O., Schmidt, S., Wright, J.P., Vaughan, G.B.M., Techert, S., Garman, E.F., Odd- ershede, J., Davaasambuu, J., Paithankar, K.S., Gundlach, C., Poulsen, H.F.: Multigrain crys- tallography. Zeitschrift für Kristallographie 227(1), 63–78 (2012). https://doi.org/10.1524/ zkri.2012.1438],
 [46. Techert, S.: Current developments in time-resolved X-ray diffraction. Crystallogr. Rev. 12(1), 25–45 (2006). https://doi.org/10.1080/08893110600688873],
 [47. Techert, S.: Watching chemistry with femtosecond X-rays, scientiﬁc case of an energy recov- ery linac (2006)],
 [48. Techert, S.: Structural changes during the photoswitching of matter. MPIbpC News 10, 1–8 (2007)],
 [49. Techert, S.: Ultrafast photochemistry. In: Tschentscher, T., Rousse, A. (eds.) Conference Proceedings on X-ray Investigations of Ultrafast Processes, pp. 410–445. Hasylab at DESY, Hamburg (2007)],
 [50. Techert, S.: Concepts of structural dynamics investigations in chemical research, pp. 129–139. Springer Netherlands (2014)],
 [51. Techert, S., Zachariasse, K.A.: Structure determination of the intramolecular charge transfer state in crystalline 4-(diisopropylamino)benzonitrile from picosecond X-ray diffraction. J. Am. Chem. Soc. 126(17), 5593–5600 (2004). https://doi.org/10.1021/ja0379518],
 [52. Veedu, S.T., Cao, D., Lavy, T., Botoshansky, M., Kaftory, M.: Unexpected molecular ﬂip in solid-state photodimerization. Cryst. Growth & Des. 13(2), 936–941 (2013). https://doi.org/ 10.1021/cg3016707],
 [53. Grossmann, P., Rajkovic, I., Moré, R., Norpoth, J., Techert, S., Jooss, C., Mann, K.: Time- resolved near-edge X-ray absorption ﬁne structure spectroscopy on photo-induced phase tran- sitions using a tabletop soft-X-ray spectrometer. Rev. Sci. Instrum. 83(5), 053,110 (2012). https://doi.org/10.1063/1.4718936],
 [54. Idzik, K.R., Cywi´nski, P.J., Kuznik, W., Frydel, J., Licha, T., Ratajczyk, T.: The optical properties and quantum chemical calculations of thienyl and furyl derivatives of pyrene. Phys. Chem. Chem. Phys. 17(35), 22758–22769 (2015). https://doi.org/10.1039/c5cp03013g],
 [55. Mildner, S., Hoffmann, J., Blöchl, P.E., Techert, S., Jooss, C.: Temperature- and doping- dependent optical absorption in the small-polaron systemPr1-xCaxMnO3. Phys. Rev. B 92(3) (2015). https://doi.org/10.1103/physrevb.92.035145],
 [56. Petri, M.: Private communication (2016)],
 [57. Raiser, D.: Development of ultrafast optical methods for the study of the structural dynamics of complex solids (2017)],
 [58. Raiser, D., Mildner, S., Iﬂand, B., Sotoudeh, M., Blöchl, P., Techert, S., Jooss, C.: Evolution of hot polaron states with a nanosecond lifetime in a manganite perovskite. Adv. Energy Mater. 7(12), 1602,174 (2017). https://doi.org/10.1002/aenm.201602174],
 [59. Veedu, S.T., Raiser, D., Kia, R., Scholz, M., Techert, S.: Ultrafast dynamical study of pyrene- n, n-dimethylaniline (PyDMA) as an organic molecular diode in solid state. J. Phys. Chem. B 118(12), 3291–3297 (2014). https://doi.org/10.1021/jp4121222],
 [60. David, C., Rösner, B., Döring, F., Guzenko, V., Koch, F., Lebugle, M., Marschall, F., Seniuti- nas, G., Raabe, J., Watts, B., Grolimund, D., Yin, Z., Beye, M., Techert, S., Viefhaus, J., Falkenberg, G., Schroer, C.: Diffractive X-ray optics for synchrotrons and free-electron lasers. Microsc. Microanal. 24(S2), 268–269 (2018). https://doi.org/10.1017/s1431927618013673],
 [61. Döring, F., Marschall, F., Yin, Z., Rosner, B., Beye, M., Miedema, P., Kubicek, K., Glaser, L., Raiser, D., Soltau, J., Guzenko, V.A., Viefhaus, J., Buck, J., Risch, M., Techert, S., David, C.: ID-full ﬁeld microscopy of elastic and inelastic scattering with transmission off-axis fresnel zone plates. Microsc. Microanal. 24(S2), 184–185 (2018). https://doi.org/10.1017/ s1431927618013260],
 [62. Hallmann, J., Grübel, S., Rajkovic, I., Quevedo, W., Busse, G., Scholz, M., More, R., Petri, M., Techert, S.: First steps towards probing chemical systems and dynamics with free-electron laser radiation—case studies at the FLASH facility. J. Phys. B: At. Mol. Opt. Phys. 43(19), 194,009 (2010). https://doi.org/10.1088/0953-4075/43/19/194009],
 [63. Kunnus, K., Rajkovic, I., Schreck, S., Quevedo, W., Eckert, S., Beye, M., Suljoti, E., Weniger, C., Kalus, C., Grübel, S., Scholz, M., Nordlund, D., Zhang, W., Hartsock, R.W., Gaffney, K.J., Schlotter, W.F., Turner, J.J., Kennedy, B., Hennies, F., Techert, S., Wernet, P., Föhlisch, A.: A setup for resonant inelastic soft X-ray scattering on liquids at free electron laser light sources. Rev. Sci. Instrum. 83(12), 123,109 (2012). https://doi.org/10.1063/1.4772685],
 [64. Marschall, F., Yin, Z., Rehanek, J., Beye, M., Döring, F., Kubiˇcek, K., Raiser, D., Veedu, S.T., Buck, J., Rothkirch, A., Rösner, B., Guzenko, V.A., Viefhaus, J., David, C., Techert, S.: Transmission zone plates as analyzers for efﬁcient parallel 2d RIXS-mapping. Sci. Rep. 7(1) (2017). https://doi.org/10.1038/s41598-017-09052-0],
 [65. Rajkovic, I., Grübel, S., Quevedo, W., Techert, S.: Ultrafast pump/probe diffraction and spec- troscopy experiments with FEL radiation: setup development from the soft to the hard X-rays with the aim of studying chemical processes. In: Tschentscher, T., Cocco, D. (eds.) Advances in X-ray Free-electron Lasers: Radiation Schemes, X-ray Optics, and Instrumentation. SPIE (2011). https://doi.org/10.1117/12.886763],
 [66. Rajkovic, I., Hallmann, J., Grübel, S., More, R., Quevedo, W., Petri, M., Techert, S.: Devel- opment of a multipurpose vacuum chamber for serial optical and diffraction experiments with free-electron laser radiation. Rev. Sci. Instrum. 81(4), 045,105 (2010). https://doi.org/ 10.1063/1.3327816],
 [67. Rajkovic, I., Hallmann, J., Grübel, S., More, R., Quevedo, W., Petri, M., Techert, S.: Devel- opment of a multipurpose vacuum chamber for serial optical and diffraction experiments with free- electron laser radiation. Virtual J. Ultrafast X-ray Sci. 9(1), 5 (2010). https://doi.org/10. 1063/1.3327816],
 [68. Techert, S.: Choreograﬁe der moleküle—röntgenblitze “ﬁlmen” molekulare schalter. MPIbpC News 5, 1–3 (2010)],
 [69. Techert, S.: Capturing the structural dynamics of biomolecules with X-ray photon-in/photon- out techniques. MPIbpC News 1, 1–4 (2011)],
 [70. Wernet, P., Kunnus, K., Schreck, S., Quevedo, W., Kurian, R., Techert, S., de Groot, F.M.F., Odelius, M., Föhlisch, A.: Dissecting local atomic and intermolecular interactions of transition-metal ions in solution with selective X-ray spectroscopy. J. Phys. Chem. Lett. 3(23), 3448–3453 (2012). https://doi.org/10.1021/jz301486u],
 [71. Yin, Z.: X–ray spectroscopy of complex chemical systems in liquid phase (2016)],
 [72. Yin, Z., Löchel, H., Rehanek, J., Goy, C., Kalinin, A., Schottelius, A., Trinter, F., Miedema, P., Jain, A., Valerio, J., Busse, P., Lehmkühler, F., Möller, J., Grübel, G., Madsen, A., Viefhaus, J., Grisenti, R.E., Beye, M., Erko, A., Techert, S.: X-ray spectroscopy with variable line spacing based on reﬂection zone plate optics. Opt. Lett. 43(18), 4390 (2018). https://doi.org/10.1364/ ol.43.004390],
 [73. Yin, Z., Peters, H.B., Hahn, U., Agåker, M., Hage, A., Reininger, R., Siewert, F., Nordgren, J., Viefhaus, J., Techert, S.: A new compact soft X-ray spectrometer for resonant inelastic X-ray scattering studies at PETRA III. Rev. Sci. Instrum. 86(9), 093,109 (2015). https://doi. org/10.1063/1.4930968],
 [74. Yin, Z., Peters, H.B., Hahn, U., Gonschior, J., Mierwaldt, D., Rajkovic, I., Viefhaus, J., Jooss, C., Techert, S.: An endstation for resonant inelastic X-ray scattering studies of solid and liquid samples. J. Synchrotron Radiat. 24(1), 302–306 (2017). https://doi.org/10.1107/ s1600577516016611],
 [75. Yin, Z., Rajkovi´c, I., Raiser, D., Scholz, M., Techert, S.: Experimental setup for high resolution X-ray spectroscopy of solids and liquid samples. In: Klisnick, A., Menoni, C.S. (eds.) X-Ray Lasers and Coherent X-Ray Sources: Development and Applications X. SPIE (2013). https:// doi.org/10.1117/12.2023992],
 [76. Yin, Z., Rehanek, J., Löchel, H., Braig, C., Buck, J., Firsov, A., Viefhaus, J., Erko, A., Techert, S.: Highly efﬁcient soft X-ray spectrometer based on a reﬂection zone plate for resonant inelastic X-ray scattering measurements. Opt. Express 25(10), 10,984 (2017). https://doi.org/ 10.1364/oe.25.010984 Development of Ultrafast X-ray Free Electron Laser Tools …],
 [77. Kunnus, K., Josefsson, I., Rajkovic, I., Schreck, S., Quevedo, W., Beye, M., Grübel, S., Scholz, M., Nordlund, D., Zhang, W., Hartsock, R., Gaffney, K.J., Schlotter, W.F., Turner, J.J., Kennedy, B., Hennies, F., Techert, S., Wernet, P., Odelius, M., Föhlisch, A.: Anti-stokes resonant X-ray raman scattering for atom speciﬁc and excited state selective dynamics. New J. Phys. 18(10), 103,011 (2016). https://doi.org/10.1088/1367-2630/18/10/103011],
 [78. Kunnus, K., Josefsson, I., Rajkovic, I., Schreck, S., Quevedo, W., Beye, M., Weniger, C., Grübel, S., Scholz, M., Nordlund, D., Zhang, W., Hartsock, R.W., Gaffney, K.J., Schlotter, W.F., Turner, J.J., Kennedy, B., Hennies, F., de Groot, F.M.F., Techert, S., Odelius, M., Wernet, P., Föhlisch, A.: Identiﬁcation of the dominant photochemical pathways and mechanistic insights to the ultrafast ligand exchange of fe(CO)5 to fe(CO)4etoh. Struct. Dyn. 3(4), 043,204 (2016). https://doi.org/10.1063/1.4941602],
 [79. Wernet, P., Kunnus, K., Josefsson, I., Rajkovic, I., Quevedo, W., Beye, M., Schreck, S., Grübel, S., Scholz, M., Nordlund, D., Zhang, W., Hartsock, R.W., Schlotter, W.F., Turner, J.J., Kennedy, B., Hennies, F., de Groot, F.M.F., Gaffney, K.J., Techert, S., Odelius, M., Föhlisch, A.: Orbital-speciﬁc mapping of the ligand exchange dynamics of fe(CO)5 in solution. Nature 520(7545), 78–81 (2015). https://doi.org/10.1038/nature14296],
 [80. Yin, Z., Quevedo, W., Rajkovic, I., Wernet, P., Föhlisch, A., Pietsch, A., Techert, S.: Ionic solutions probed by resonant inelastic X-ray scattering. Zeitschrift für Physikalische Chem. 1(1), 100–120 (2015). https://doi.org/10.1515/zpch-2015-0610],
 [81. Debnarova, A.: Ab-initio studies of chemical reactions under intense X-ray radiation (2009)],
 [82. Debnarova, A., Techert, S., Schmatz, S.: Ab initio studies of ultrafast X-ray scattering of the photodissociation of iodine. J. Chem. Phys. 133(12), 124,309 (2010). https://doi.org/10.1063/ 1.3475567],
 [83. Debnarova, A., Techert, S., Schmatz, S.: Computational studies of the X-ray scattering prop- erties of laser aligned stilbene. J. Chem. Phys. 134(5), 054,302 (2011). https://doi.org/10. 1063/1.3523569],
 [84. Kjaer, K.S., Zhang, W., Alonso-Mori, R., Bergmann, U., Chollet, M., Hadt, R.G., Hartsock, R.W., Harlang, T., Kroll, T., Kubicek, K., Lemke, H.T., Liang, H.W., Liu, Y., Nielsen, M.M., Robinson, J.S., Solomon, E.I., Sokaras, D., van Driel, T.B., Weng, T.C., Zhu, D., Persson, P., Warnmark, K., Sundström, V., Gaffney, K.J.: Ligand manipulation of charge transfer excited state relaxation and spin crossover in [fe(2,2′-bipyridine)2(CN)2]. Struct. Dyn. 4(4), 044,030 (2017). https://doi.org/10.1063/1.4985017],
 [85. Neutze, R., Wouts, R., Techert, S., Kirrander, A., Davidson, J., Kocsis, M., Schotte, F., Wulff, M.: Visualising photo-chemical dynamics in solution through picosecond X-ray scattering. Phys. Rev. Lett. 87(4), 195,508–195,512 (2001). https://doi.org/10.1103/PhysRevLett.86.],
 [86. Petrov, N.K., Gulakov, M.N., Alﬁmov, M.V., Busse, G., Techert, S.: Solvation-shell effect on the cyanine-dye ﬂuorescence in binary liquid mixtures. Zeitschrift für Physikalische Chem. 221(4), 537–547 (2007). https://doi.org/10.1524/zpch.2007.221.4.537],
 [87. Techert, S., Neutze, R.: Ultrafast photochemistry, pp. 133–139. TESLA Technical Design Report (2001)],
 [88. Zhang, W., Kjær, K.S., Alonso-Mori, R., Bergmann, U., Chollet, M., Fredin, L.A., Hadt, R.G., Hartsock, R.W., Harlang, T., Kroll, T., Kubicek, K., Lemke, H.T., Liang, H.W., Liu, Y., Nielsen, M.M., Persson, P., Robinson, J.S., Solomon, E.I., Sun, Z., Sokaras, D., van Driel, T.B., Weng, T.C., Zhu, D., Warnmark, K., Sundstrom, V., Gaffney, K.J.: Tracking excited- state charge and spin dynamics in iron coordination complexes. Nature 509(7500), 345–348 (2014). https://doi.org/10.1038/nature13252],
 [89. Zhang, W., Kjær, K.S., Alonso-Mori, R., Bergmann, U., Chollet, M., Fredin, L.A., Hadt, R.G., Hartsock, R.W., Harlang, T., Kroll, T., Kubicek, K., Lemke, H.T., Liang, H.W., Liu, Y., Nielsen, M.M., Persson, P., Robinson, J.S., Solomon, E.I., Sun, Z., Sokaras, D., van Driel, T.B., Weng, T.C., Zhu, D., Warnmark, K., Sundstrom, V., Gaffney, K.J.: Manipulating charge transfer excited state relaxation and spin crossover in iron coordination complexes with ligand substitution. Chem. Sci. 8(1), 515–523 (2017). https://doi.org/10.1039/c6sc03070j],
 [90. Debnarova, A., Techert, S., Schmatz, S.: Limitations of high-intensity soft x-ray laser ﬁelds for the characterisation of water chemistry: Coulomb explosion of the octamer water cluster. Phys. Chem. Chem. Phys. 14(27), 9606 (2012). https://doi.org/10.1039/c2cp40598a],
 [91. Jay, R.M., Norell, J., Eckert, S., Hantschmann, M., Beye, M., Kennedy, B., Quevedo, W., Schlotter, W.F., Dakovski, G.L., Minitti, M.P., Hoffmann, M.C., Mitra, A., Moeller, S.P., Nordlund, D., Zhang, W.W.W.L., Kunnus, K., Kubicek, K., Techert, S.A., Lundberg, M., Wernet, P., Gaffney, K., Odelius, M., Föhlisch, A.: Disentangling transient charge density and metal–ligand covalency in photoexcited ferricyanide with femtosecond resonant inelastic soft X-ray scattering. J. Phys. Chem. Lett. 9(12), 3538–3543 (2018). https://doi.org/10.1021/acs. jpclett.8b01429],
 [92. Kunnus, K., Josefsson, I., Schreck, S., Quevedo, W., Miedema, P.S., Techert, S., de Groot, F.M.F., Föhlisch, A., Odelius, M., Wernet, P.: Quantifying covalent interactions with resonant inelastic soft x-ray scattering: case study of Ni2 aqua complex. Chem. Phys. Lett. 669, 196– 201 (2017). https://doi.org/10.1016/j.cplett.2016.12.046],
 [93. Mitzner, R., Rehanek, J., Kern, J., Gul, S., Hattne, J., Taguchi, T., Alonso-Mori, R., Tran, R., Weniger, C., Schröder, H., Quevedo, W.H.L., Sierra, R.G., Han, G., Lassalle-Kaiser, B., Koroidov, S., Kubicek, K., Schreck, S., Kunnus, K., Brzhezinskaya, M., Firsov, A., Minitti, M.P., Turner, J.J., Moeller, S., Sauter, N.K., Bogan, M.J., Nordlund, D.W.F.S., Messinger, J., Borovik, A., Techert, S., de Groot, F.M.F., Föhlisch, A., Erko, A.U.B., Yachandra, V.K., Wernet, P., Yano, J.: L-edge x-ray absorption spectroscopy of dilute systems relevant to met- alloproteins using an x-ray free-electron laser. J. Phys. Chem. Lett. 4(21), 3641–3647 (2013). https://doi.org/10.1021/jz401837f],
 [94. Petri, M.: Time-resolved structure determination in low-periodic systems (2011)],
 [95. Petri, M., Busse, G., Quevedo, W., Techert, S.: Photo-induced phase transitions to liquid crystal phases: inﬂuence of the chain length from c8e4 to c14e4. Materials 2(3), 1305–1322 (2009). https://doi.org/10.3390/ma2031305],
 [96. Petri, M., Menzel, A., Bunk, O., Busse, G., Techert, S.: Concentration effects on the dynamics of liquid crystalline self-assembly: time-resolved x-ray scattering studies. J. Phys. Chem. A 115(11), 2176–2183 (2011). https://doi.org/10.1021/jp1108224],
 [97. Quevedo, W.: Time-resolved investigations in liquid crystals and periodic nanostructures (2010)],
 [98. Quevedo, W., Peth, C., Busse, G., Mann, K., Techert, S.: Nanosecond dynamics of photoex- cited lyotropic liquid crystal structures. J. Phys. Chem. B 114(26), 8593–8599 (2010). https:// doi.org/10.1021/jp101609q],
 [99. Quevedo, W., Peth, C., Busse, G., Scholz, M., Mann, K., Techert, S.: Time-resolved soft x-ray diffraction reveals transient structural distortions of ternary liquid crystals. Int. J. Mol. Sci. 10(11), 4754–4771 (2009). https://doi.org/10.3390/ijms10114754],
 [100. Quevedo, W., Petri, M., Busse, G., Techert, S.: On the mechanism of photoinduced phase transitions in ternary liquid crystal systems near thermal equilibrium. J. Chem. Phys. 129(2), 024,502 (2008). https://doi.org/10.1063/1.2943200],
 [101. Quevedo, W., Petri, M., Techert, S.: Home-based time-resolved photo small angle x-ray diffraction and its applications. Zeitschrift für Kristallographie 223(4-5/2008) (2008). https:// doi.org/10.1524/zkri.2008.0031],
 [102. Ramos, A.S.F., Techert, S.: Inﬂuence of the water structure on the acetylcholinesterase efﬁ- ciency. Biophys. J. 89(3), 1990–2003 (2005). https://doi.org/10.1529/biophysj.104.055798],
 [103. Ramos, A.S.F., Techert, S.: Determination of the relative permittivity of acetylcholinesterase. J. Phys. Chem. Lett. 1(1), 417–419 (2009). https://doi.org/10.1021/jz900261z],
 [104. Schreck, S., Beye, M., Sellberg, J.A., McQueen, T., Laksmono, H., Kennedy, B., Eckert, S., Schlesinger, D., Nordlund, D., Ogasawara, H., Sierra, R.G., Segtnan, V., Kubicek, K., Schlotter, W.F., Dakovski, G.L., Moeller, S., Bergmann, U., Techert, S., Pettersson, L., Wernet, P., Bogan, M.J., Harada, Y., Nilsson, A., Föhlisch, A.: Reabsorption of soft X-ray emission at high X-ray free-electron laser ﬂuences. Phys. Rev. Lett. 113(15) (2014). https://doi.org/10. 1103/physrevlett.113.153002 Development of Ultrafast X-ray Free Electron Laser Tools …],
 [105. Schreck, S., Pietzsch, A., Kennedy, B., Såthe, C., Miedema, P.S., Techert, S., Strocov, V.N., Schmitt, T., Hennies, F., Rubensson, J.E., Föhlisch, A.: Ground state potential energy surfaces around selected atoms from resonant inelastic X-ray scattering. Sci. Rep. 7, 20,054 (2016). https://doi.org/10.1038/srep20054],
 [106. Sellberg, J.A., McQueen, T.A., Laksmono, H., Schreck, S., Beye, M., DePonte, D.P., Kennedy, B., Nordlund, D., Sierra, R.G., Schlesinger, D., Tokushima, T., Zhovtobriukh, I., Eckert, S., Segtnan, V.H., Ogasawara, H., Kubicek, K., Techert, S., Bergmann, U., Dakovski, G.L., Schlotter, W.F., Harada, Y., Bogan, M.J., Wernet, P., Föhlisch, A., Pettersson, L.G.M., Nilsson, A.: X-ray emission spectroscopy of bulk liquid water in “no-man’s land”. J. Chem. Phys. 142(4), 044,505 (2015). https://doi.org/10.1063/1.4905603],
 [107. Yin, Z., Inhester, L., Veedu, S.T., Quevedo, W., Pietzsch, A., Wernet, P., Groenhof, G., Föh- lisch, A., Grubmüller, H., Techert, S.: Cationic and anionic impact on the electronic structure of liquid water. J. Phys. Chem. Lett. 8(16), 3759–3764 (2017). https://doi.org/10.1021/acs. jpclett.7b01392],
 [108. Yin, Z., Rajkovic, I., Kubicek, K., Quevedo, W., Pietzsch, A., Wernet, P., Föhlisch, A., Techert, S.: Probing the hofmeister effect with ultrafast core-hole spectroscopy. J. Phys. Chem. B 118(31), 9398–9403 (2014). https://doi.org/10.1021/jp504577a],
 [109. (a) Fenn, J.B.: Angew. Chem. Int. Ed. Engl. 42, 3871 (2003). (b) Bari, S., Gonzalez-Magaña, O., Reitsma, G., Werner, J., Schippers, S., Hoekstra, R., Schlathölter, T.: J. Chem. Phys. 134, 024314 (2011). (c) Milosavljevi´c, A.R., Nicolas, C., Lemaire, J., Dehon, C., Thissen, R., Bizau, J.-M., Réfrégiers, M., Nahon, L., Giuliani, A.: Phys. Chem. Chem. Phys. 13, 15432 (2011). (d) Schwob, L., Lalande, M., Egorov, D., Rangama, J., Hoekstra, R., Vizcaino, V., Schlathölter, T., Poully, J.-C.: Phys. Chem. Chem. Phys. 22895 (2017)],
 [110. Arnlund, D., Johansson, L.C., Wickstrand, C., Barty, A., Williams, G.J., Malmerberg, E., Davidsson, J., Milathianaki, D., DePonte, D.P., Shoeman, R.L., Wang, D., James, D., Katona, G., Westenhoff, S., White, T.A., Aquila, A., Bari, S., Berntsen, P., Bogan, M., van Driel, T.B., Doak, R.B., Kjær, K.S., Frank, M., Fromme, R.I.G., Henning, R., Hunter, M.S., Kirian, R.A., Kosheleva, I., Kupitz, C., Liang, M., Martin, A.V., Nielsen, M.M., Messerschmidt, M., Seibert, M.M.J.S., Stellato, F., Weierstall, U., Zatsepin, N.A., Spence, J.C.H., Fromme, P., Schlichting, I., Boutet, S., Groenhof, G., Chapman, H.N., Neutze, R.: Visualizing a protein quake with time-resolved X-ray scattering at a free-electron laser. Nat. Methods 11(9), 923–926 (2014). https://doi.org/10.1038/nmeth.3067],
 [111. Bari, S., Egorov, D., Jansen, T.L.C., Boll, R., Hoekstra, R., Techert, S., Zamudio-Bayer, V., Bülow, C., Lindblad, R., Leistner, G., Lawicki, A., Hirsch, K., Miedema, P.S., von Issendorff, B., Lau, T., Schlathölter, T.: Soft X-ray spectroscopy as a probe for gas-phase protein structure: electron impact ionization from within. Chem.—A Eur. J. 24(30), 7631–7636 (2018). https:// doi.org/10.1002/chem.201801440],
 [112. Bari, S., González-Magaña, O., Reitsma, G., Werner, J., Schippers, S., Hoekstra, R., Schlathöl- ter, T.: Photodissociation of protonated leucine-enkephalin in the VUV range of 8–40 eV. J. Chem. Phys. 134(2), 024,314 (2011). https://doi.org/10.1063/1.3515301],
 [113. Egorov, D., Bari, S., Boll, R., Dörner, S., Deinert, S., Techert, S., Hoekstra, R., Zamudio- Bayer, V., Lindblad, R., Bülow, C., Timm, M., von Issendorff, B., Lau, T., Schlathölter, T.: Near-edge soft X-ray absorption mass spectrometry of protonated melittin. J. Am. Soc. Mass Spectrom. 29(11), 2138–2151 (2018). https://doi.org/10.1007/s13361-018-2035-6],
 [114. González-Magaña, O., Tiemens, M., Reitsma, G., Boschman, L., Door, M., Bari, S., Lahaie, P.O., Wagner, J.R., Huels, M.A., Hoekstra, R., Schlathölter, T.: Fragmentation of protonated oligonucleotides by energetic photons and cq+ions. Phys. Rev. A 87(3) (2013). https://doi. org/10.1103/physreva.87.032702],
 [115. Jain, R., Petri, M., Kirschbaum, S., Feindt, H., Steltenkamp, S., Sonnenkalb, S., Becker, S., Griesinger, C., Menzel, A., Burg, T.P., Techert, S.: X-ray scattering experiments with high- ﬂux X-ray source coupled rapid mixing microchannel device and their potential for high-ﬂux neutron scattering investigations. Eur. Phys. J. E 36(9) (2013). https://doi.org/10.1140/epje/ i2013-13109-9],
 [116. Jain, R., Techert, S.: Time-resolved and in-situ X-ray scattering methods beyond photoactivation: utilizing high-ﬂux X-ray sources for the study of ubiquitous non- photoactive proteins. Protein & Pept. Lett. 23(3), 242–254 (2016). https://doi.org/10.2174/],
 [117. Kupitz, C., Basu, S., Grotjohann, I., Fromme, R., Zatsepin, A.N., Rendek, K.N., Hunter, M.S., Shoeman, R.L., White, T.A., Wang, D., James, D., Yang, J.H., Cobb, D.E., Reeder, B., Sierra, R.G., Liu, H., Barty, A., Aquila, A.L., Deponte, D., Kirian, R.A., Bari, S., Bergkamp, J.J., Bey- erlein, K.R., Bogan, M.J., Caleman, C., Chao, T.C., Conrad, C.E., Davis, K.M., Fleckenstein, H., Galli, L., Hau-Riege, S.P., Kassemeyer, S., Laksmono, H.M.L., Lomb, L.S.M., Martin, A.V., Messerschmidt, M., Milathianaki, D., Nass, K., Ros, A., Roy-Chowdhury, S., Schmidt, K., Seibert, M., Steinbrener, J., Stellato, F., Yan, L., Yoon, C., Moore, T.A., Moore, A.L., Pushkar, Y., Williams, G.J., Boutet, S., Doak, R.B., Weierstall, U., Frank, M.H.N.C., Spence, J.C.H., Fromme, P.: Serial time-resolved crystallography of photosystem II using a femtosec- ond X-ray laser. Nature 513(7517), 261–265 (2014). https://doi.org/10.1038/nature13453],
 [118. Petri, M., Frey, S., Menzel, A., Görlich, D., Techert, S.: Structural characterization of nanoscale meshworks within a nucleoporin FG hydrogel. Biomacromolecules 13(6), 1882– 1889 (2012). https://doi.org/10.1021/bm300412q],
 [119. Schlathölter, T., Reitsma, G., Egorov, D., González-Magaña, O., Bari, S., Boschman, L., Bodewits, E., Schnorr, K., Schmid, G., Schröter, C.D., Moshammer, R., Hoekstra, R.: Mul- tiple ionization of free ubiquitin molecular ions in extreme ultraviolet free-electron laser pulses. Angew. Chem. Int. Edition 55(36), 10741–10745 (2016). https://doi.org/10.1002/ anie.201605335],
 [120. Schulz, J., Bari, S., Buck, J., Uetrecht, C.: Sample refreshment schemes for high repetition rate FEL experiments. In: Tschentscher, T. Tiedtke, K. (eds.) Advances in X-ray Free-Electron Lasers II: Instrumentation. SPIE (2013). https://doi.org/10.1117/12.2019754],
 [121. Techert, F., Techert, S., Woo, L., Beck, W., Lebsanft, H., Wizemann, V.: High blood ﬂow rates with adjustment of needle diameter do not increase hemolysis during hemodialysis treatment. J. Vasc. Access 8(4), 252–257 (2007). https://doi.org/10.1177/112972980700800406],
 [122. Boll, R., Anielski, D., Bostedt, C., Bozek, J.D., Christensen, L., Coffee, R., De, S., Decleva, P., Epp, S.W., Erk, B., Foucar, L., Krasniqi, F., Küpper, J., Rouzée, A., Rudek, B., Rudenko, A., Schorb, S., Stapelfeldt, H., Stener, M., Stern, S., Techert, S., Trippel, S., Vrakking, M.J.J., Ullrich, J., Rolles, D.: Femtosecond photoelectron diffraction on laser-aligned molecules: towards time-resolved imaging of molecular structure. Phys. Rev. A 88(6) (2013). https://doi. org/10.1103/physreva.88.061402],
 [123. Bomme, C., Anielski, D., Savelyev, E., Boll, R., Erk, B., Bari, S., Viefhaus, J., Stener, M., Decleva, P., Rolles, D.: Diffraction effects in the recoil-frame photoelectron angular distribu- tions of halomethanes. J. Phys.: Conf. Ser. 635(11), 112,020 (2015). https://doi.org/10.1088/ 1742-6596/635/11/112020],
 [124. Erk, B., Müller, J.P., Bomme, C., Boll, R., Brenner, G., Chapman, H.N., Correa, J., Düsterer, S., Dziarzhytski, S., Eisebitt, S., Graafsma, H., Grunewald, S., Gumprecht, L., Hartmann, R., Hauser, G., Keitel, B., von Korff Schmising, C., Kuhlmann, M., Manschwetus, B., Mercadier, L., Müller, E., Passow, C., Plönjes, E., Ramm, D., Rompotis, D., Rudenko, A., Rupp, D., Sauppe, M., Siewert, F., Schlosser, D., Strüder, L., Swiderski, A., Techert, S., Tiedtke, K., Tilp, T., Treusch, R., Schlichting, I., Ullrich, J., Moshammer, R., Möller, T., Rolles, D.: CAMP\@FLASH: an end-station for imaging, electron- and ion-spectroscopy, and pump- probe experiments at the FLASH free-electron laser. J. Synchrotron Radiat. 25(5), 1529–1540 (2018). https://doi.org/10.1107/s1600577518008585],
 [125. Foucar,L.,Barty,A.,Coppola,N.,Hartmann,R.,Holl,P.,Hoppe,U.,Kassemeyer,S.,Kimmel, N., Küpper, J., Scholz, M., Techert, S., White, T.A., Strüder, L., Ullrich, J.: CASS-CFEL- ASG software suite. Comput. Phys. Commun. 183(10), 2207–2213 (2012). https://doi.org/ 10.1016/j.cpc.2012.04.023],
 [126. Savelyev, E., Boll, R., Bomme, C., Schirmel, N., Redlin, H., Erk, B., Düsterer, S., Müller, E., Höppner, H., Toleikis, S., Müller, J., Czwalinna, M.K., Treusch, R., Kierspel, T., Mullins, T., Trippel, S., Wiese, J., Küpper, J., Brauße, F., Krecinic, F., Rouzee, A., Rudawski, P., Johnsson, Development of Ultrafast X-ray Free Electron Laser Tools … P., Amini, K., Lauer, A., Burt, M., Brouard, M., Christensen, L., Thørgersen, J., Stapelfeldt, H., Berrah, N., Müller, M., Ulmer, A., Techert, S., Rudenko, A., Rolles, D.: Jitter-correction for IR/UV-XUV pump-probe experiments at the FLASH free-electron laser. New J. Phys. 19(4), 043,009 (2017). https://doi.org/10.1088/1367-2630/aa652d],
 [127. Strueder, L., Epp, S., Rolles, D., Hartmann, R., Holl, P., Lutz, G., Soltau, H., Eckart, R., Reich, C., Heinzinger, K., Thamm, C., Rudenko, A., Krasniqi, F., Techert, S., Mosshammer, R.,Kühnel,K.U.,Bauer,C.,Schröter,C.D.,Miessner,D.,Porro,M.,Hälker,O.,Meidinger,N., Ziegler, N., Hermann, S., Pietsch, U., Walenta, A., Leitenberger, W., Boestedt, C., Möller, T., Rupp, D.M.A., Graafsma, H., Hirsemann, H., Gärtner, K., Richter, R., Foucar, L., Shoeman, R.L., Schlichting, I., Ullrich, J.: Large-format, high-speed, X-ray pnCCDs combined with electron and ion imaging spectrometers in a multipurpose chamber for experiments at 4th generation light sources. Nucl. Instrum. Methods Phys. Res. Sect. A: Accel. Spectrom. Detect. Assoc. Equip. 614(3), 483–496 (2010). https://doi.org/10.1016/j.nima.2009.12.053],
 [128. Ablikim, U., Bomme, C., Xiong, H., Savelyev, E., Obaid, R., Kaderiya, B., Augustin, S., Schnorr, K., Dumitriu, I., Osipov, T., Bilodeau, R., Kilcoyne, D., Kumarappan, V., Rudenko, A., Berrah, N., Rolles, D.: Identiﬁcation of absolute geometries of cis and trans molecular isomers by coulomb rxplosion imaging. Sci. Rep. 6(1), 433 (2016). https://doi.org/10.1038/ srep38202],
 [129. Anielski, D., Boll, R., Rolles, D.: Time-resolved photoelectron diffraction on laser-aligned molecules. In: Research in Optical Sciences. OSA (2012). https://doi.org/10.1364/hilas.2012. jt2a.38],
 [130. Gomez, L.F., Ferguson, K.R., Cryan, J.P., Bacellar, C., Tanyag, R.M.P., Jones, C., Schorb, S., Anielski, D., Belkacem, A., Bernando, C., Boll, R., Bozek, J., Carron, S., Chen, G., Delmas, T., Englert, L., Epp, S.W., Erk, B., Foucar, L., Hartmann, R., Hexemer, A., Huth, M., Kwok, J., Leone, S.R., Ma, J.H.S., Maia, F.R.N.C., Malmerberg, E., Marchesini, S., Neumark, D.M., Poon, B., Prell, J., Rolles, D., Rudek, B., Rudenko, A., Seifrid, M., Siefermann, K.R., Sturm, F.P., Swiggers, M., Ullrich, J., Weise, F., Zwart, P., Bostedt, C., Gessner, O., Vilesov, A.F.: Shapes and vorticities of superﬂuid helium nanodroplets. Science 345(6199), 906–909 (2014). https://doi.org/10.1126/science.1252395],
 [131. Gorkhover, T., Schorb, S., Coffee, R., Adolph, M., Foucar, L., Rupp, D., Aquila, A., Bozek, J.D., Epp, S.W., Erk, B., Gumprecht, L., Holmegaard, L., Hartmann, A., Hartmann, R.G.H., Holl, P., Hömke, A., Johnsson, P., Kimmel, N., Kühnel, K.U., Messerschmidt, M., Reich, C., Rouzée, A., Rudek, B., Schmidt, C., Schulz, J., Soltau, H., Stern, S., Weidenspointner, G., White, B., Küpper, J., Strüder, L., Schlichting, I., Ullrich, J., Rolles, D., Rudenko, A., Möller, T., Bostedt, C.: Femtosecond and nanometre visualization of structural dynamics in superheated nanoparticles. Nat. Photonics 10(2), 93–97 (2016). https://doi.org/10.1038/ nphoton.2015.264],
 [132. Hädrich, S., Rothhardt, J., Klas, R., Tschernajew, M., Hoffmann, A., Tadesse, G.K., Klenke, A., Gottschall, T., Eidam, T., Limpert, J., Tünnermann, A., Boll, R., Bomme, C., Dachraoui, H., Erk, B., Fraia, M.D., Horke, D., Kierspel, T., Mullins, T., A. Przystawik, E.S., Wiese, J., Laarmann, T.J.K., Rolles, D., Barkowski, M., Sadashivaiah, S., Urbancic, J., Aeschlimann, M., Mathias, S.: High photon ﬂux 70 eV HHG source for applications in molecular and solid state physics. In: High-brightness Sources and Light-Driven Interactions. OSA (2016). https:// doi.org/10.1364/hilas.2016.ht1b.2],
 [133. Hau-Riege, S.P., Graf, A., Döppner, T., London, R.A., Krzywinski, J., Fortmann, C., Glenzer, S.H., Frank, M., Sokolowski-Tinten, K., Messerschmidt, M., Bostedt, C., Schorb, S., Bradley, J.A., Lutman, A., Rolles, D., Rudenko, A., Rudek, B.: Ultrafast transitions from solid to liquid and plasma states of graphite induced by X-ray free-electron laser pulses. Phys. Rev. Lett. 108(21) (2012). https://doi.org/10.1103/physrevlett.108.217402],
 [134. Jones, C.F., Bernando, C., Tanyag, R.M.P., Bacellar, C., Ferguson, K.R., Gomez, F., Anielski, D., Belkacem, A., Boll, R., Bozek, J., Carron, S., Cryan, J., Englert, L., Epp, W., Erk, B., Foucar, L., Hartmann, R.D.M.N., Rolles, D., Rudenko, A., Siefermann, K.R., Weise, F., Rudek, B., Sturm, F.P., Ullrich, J., Bostedt, C., Gessner, O., Vilesov, A.F.: Coupled motion of xe clusters and quantum vortices in he nanodroplets. Phys. Rev. B 93(18), 180,510 (2016). https://doi.org/10.1103/physrevb.93.180510],
 [135. Kierspel, T., Wiese, J., Mullins, T., Robinson, J., Aquila, A., Barty, A., Bean, R., Boll, R., Boutet, S., Bucksbaum, P.H., Chapman, H.N., Christensen, L.A.F., Hunter, M., Koglin, J.E., Liang, M., Mariani, V., Morgan, A.A.N., Petrovic, V., Rolles, D.A.R., Schnorr, K., Stapelfeldt, H., Stern, S., Thogersen, J., Yoon, C.H., Wang, F., Trippel, S., Küpper, J.: Strongly aligned gas-phase molecules at free-electron lasers. J. Phys. B: Atom. Mol. Opt. Phys. 48(20), 204,002 (2015). https://doi.org/10.1088/0953-4075/48/20/204002],
 [136. Liekhus-Schmaltz, C., Tenney, I., Osipov, T., Bucksbaum, P.H., Petrovic, V.S., Belkacem, A., Berrah, N., Boll, R., Bomme, C., Bostedt, C., Bozek, J.D., Carron, S., Coffee, R.N., Devin, J., Erk, B., Fang, L., Field, R.W., Ferguson, K., Foucar, L., Frasinski, L.J., Glownia, J.M., Guehr, M., Kamalov, A., Krzywinski, J., Li, H., Marangos, J.P., Martinez, T., McFarland, B.K., Miyabe, S., Murphy, B.F., Natan, A.A., Rolles, D., Rudenko, A., Sanchez, A., Siano, M., Simpson, E., Spector, L.S., Swiggers, M.L., Walke, D.J., Wang, S., Weber, T.: Mapping the fragmentation of acetylene with femtosecond resolution pump probe at LCLS using 2, 3, and 4 particle coincidences. In: CLEO: 2014. OSA (2014). https://doi.org/10.1364/cleo_at. 2014.jth2a.88],
 [137. Liekhus-Schmaltz, C., Tenney, I., Osipov, T., Sanchez-Gonzalez, A., Berrah, N., Boll, R., Bomme, C., Bostedt, C., Bozek, J.D., Carron, S., Coffee, R.N., Devin, J., Erk, B., Ferguson, K.R., Field, R.W.L.F., Frasinski, L.J., Glownia, J.M., Guehr, M., Kamalov, A., Krzywinski, J., Li, H., Marangos, J.P., Martinez, T., McFarland, B.K., Miyabe, S., Murphy, B.F., Natan, A.A., Rolles, D., Rudenko, A., Siano, M., Simpson, E.R., Spector, L., Swiggersa, M., Walke, D.S., Weber, T., Bucksbaum, P.H., Petrovic, V.S.: Ultrafast isomerization initiated by X-ray core ionization. Nat. Commun. 6(1) (2015). https://doi.org/10.1038/ncomms9199],
 [138. Rolles, D., Boll, R., Erk, B., Rompotis, D., Manschwetus, B.: An experimental proto- col for femtosecond nir/uv–xuv pump–probe experiments with free-electron lasers. JoVE 140(e57055) (2018). https://doi.org/10.3791/57055],
 [139. Rolles, D., Boll, R., Tamrakar, S.R., Anielski, D., Bomme, C.: Femtosecond photoelectron diffraction: a new approach to image molecular structure during photochemical reactions. In: Liu, Z. (ed.) Ultrafast Nonlinear Imaging and Spectroscopy II. SPIE (2014). https://doi.org/ 10.1117/12.2061783],
 [140. Rothhardt, J., Hädrich, S., Shamir, Y., Tschnernajew, M.R.K., Hoffmann, A., Tadesse, G.K., Klenke, A., Gottschall, T., Eidam, T., Limpert, J., Tünnermann, A., Boll, R., Bomme, C., Dachraoui, H., Erk, B., Fraia, M.D., Horke, D.A., Kierspel, T., Mullins, T.A.P., Savelyev, E., Wiese, J.T.L., Küpper, J., Rolles, D.: High-repetition-rate and high-photon-ﬂux 70 eV high- harmonic source for coincidence ion imaging of gas-phase molecules. Opt. Express 24(16), 18,133 (2016). https://doi.org/10.1364/oe.24.018133],
 [141. Rudek, B., Son, S.K., Foucar, L., Epp, S.W., Erk, B., Hartmann, R., Adolph, M., Andritschke, R., Aquila, A., Berrah, N., Bostedt, C., Bozek, J., Coppola, N., Filsinger, F., Gorke, H., Gorkhover, T., Graafsma, H., Gumprecht, L., Hartmann, A., Hauser, G., Herrmann, S., Hirse- mann, H., Holl, P., Hömke, A., Journel, L., Kaiser, C., Kimmel, N., Krasniqi, F., Kühnel, K.U., Matysek, M., Messerschmidt, M., Miesner, D., Möller, T., Moshammer, R., Nagaya, K., Nilsson, B., Potdevin, G., Pietschner, D., Reich, C., Rupp, D., Schaller, G., Schlichting, I., Schmidt, C.F.S., Schorb, S., Schröter, C., Schulz, J., Simon, M., Soltau, H., Strüder, L., Ueda, K., Weidenspointner, G., Santra, R., Ullrich, J., Rudenko, A., Rolles, D.: Ultra-efﬁcient ionization of heavy atoms by intense X-ray free-electron laser pulses. Nat. Photonics 6(12), 858–865 (2012). https://doi.org/10.1038/nphoton.2012.261],
 [142. Rudenko, A., Rolles, D.: Time-resolved studies with fels. J. Electron Spectrosc. Relat. Phe- nom. 204, 228 (2015). https://doi.org/10.1016/j.elspec.2015.07.010],
 [143. Sauppe, M., Rompotis, D., Erk, B., Bari, S., Bischoff, T., Boll, R., Bomme, C., Bostedt, C., Dörner, S., Düsterer, S., Feigl, T., Flückiger, L., Gorkhover, T., Kolatzki, K., Langbehn, B., Monserud, N., Mueller, E., Müller, J.P., Passow, C., Ramm, D., Rolles, D., Schubert, K., Schwob, L., Senfftleben, B., Treusch, R., Ulmer, A., Weigelt, H., Zimbalsko, J., Zimmermann, J., Moeller, T., Rupp, D.: XUV double-pulses with femtosecond to 650 ps separation from a Development of Ultrafast X-ray Free Electron Laser Tools … multilayer-mirror-based split-and-delay unit at FLASH. J. Synchrotron Radiat. 25(5), 1517– 1528 (2018). https://doi.org/10.1107/s1600577518006094],
 [144. Schippers, S., Buhr, T., Mueller, A., Perry-Sassmannshausen, A., Ricz, S., Klumpp, S., Mertens, K., Reinwardt, S., Martins, M., Schubert, K., Bari, S., Waitz, F.M., Jahnke, T., Schöfﬂer, M., Dörner, R.: Pipe: The photon-ion-endstation at petra iii for experimental stud- ies of xuv-photoprocesses in small quantum systems. In: Deutsche Tagung für Forschung mit Synchrotronstrahlung, Neutronen und Ionenstrahlen an Großgeräten (2018)],
 [145. Schippers, S., Martins, M., Beerwerth, R., Bari, S., Holste, K., Schubert, K., Viefhaus, J., Savin, D.W., Fritzsche, S., Mueller, A.: Near l-edge single and multiple photoionization of singly charged iron ions. Astrophys. J. 849(1), 5 (2017). https://doi.org/10.3847/1538-4357/ aa8fcc],
 [146. Schnorr, K., Senftleben, A., Kurka, M., Rudenko, A., Foucar, L., Schmid, G., Broska, A., Pfeifer, T., Meyer, K., Anielski, D., Boll, R., Rolles, D., Kübel, M., Kling, M.F., Jiang, Y.H., Mondal, S., Tachibana, T., Ueda, K., Marchenko, T., Simon, M., Brenner, G., Treusch, R., Scheit, S., Averbukh, V., Ullrich, J., Schröter, C.D., Moshammer, R.: Time-resolved measure- ment of interatomic coulombic decay in Ne2. Phys. Rev. Lett. 111(9) (2013). https://doi.org/ 10.1103/physrevlett.111.093402],
 [147. Schnorr, K., Senftleben, A., Schmid, G., Augustin, S., Kurka, M., Rudenko, A., Foucar, L., Broska, A., Meyer, K., Anielski, D., Boll, R., Rolles, D., Kübel, M., Kling, M.F., Jiang, Y.H., Mondal, S., Tachibana, T., Ueda, K., Marchenko, T., Simon, M., Brenner, G., Treusch, R., Scheit, S., Averbukh, V., Ullrich, J., Pfeifer, T., Schröter, C.D., Moshammer, R.: Time-resolved study of ICD in ne dimers using FEL radiation. J. Electron Spectros. Relat. Phenom. 204, 245–256 (2015). https://doi.org/10.1016/j.elspec.2015.07.009],
 [148. Schorb,S.,Gorkhover,T.,Cryan,J.P.,Glownia,J.M.,Bionta,M.R.,Coffee,R.N.,Erk,B.,Boll, R., Schmidt, C., Rolles, D., Rudenko, A., Rouzee, A., Swiggers, M., Carron, S., Castagna, J.C., Bozek, J.D., Messerschmidt, M., Schlotter, W.F., Bostedt, C.: X-ray-optical cross-correlator for gas-phase experiments at the linac coherent light source free-electron laser. Appl. Phys. Lett. 100(12), 121,107 (2012). https://doi.org/10.1063/1.3695163],
 [149. Tanyag, R., Bernando, C., Jones, C.F., Bacellar, C., Ferguson, K.R., Anielski, D., Boll, R., Carron, S.J.P.C., Englert, L., Epp, S.W., Erk, B., Foucar, L., Gomez, L.F.R.H., Neumark, D.M., Rolles, D.B.R., Rudenko, A., Siefermann, K.R., Ullrich, J., Weise, F., Bostedt, C., Gessner, O., Vilesov, A.F.: Communication: X-ray coherent diffractive imaging by immersion in nanodroplets. Struct. Dyn. 2(5), 051,102 (2015). https://doi.org/10.1063/1.4933297],
 [150. Ziaee, F., Rudenko, A., Rolles, D., Savelyev, E., Boll, R., Manschwetus, B., Erk, N., Trippel, S., Wiese, J., Kuepper, J., Amini, K., Lee, J., Brouard, M., Brauße, F., Rouzee, A., Olshin, P., Mereshchenko, A., Lahl, J., Johnsson, P., Simon, M., Marchenko, T., Holland, D., Underwood, J.: Probing ultrafast nuclear dynamics in halomethanes by time-resolved electron and ion imaging. In: APS Division of Atomic and Molecular Physics Meeting (2016)],
 [151. Ablikim, U., Bomme, C., Savelyev, E., Xiong, H., Kushawaha, R., Boll, R., Amini, K., Osipov, T., Kilcoyne, D., Rudenko, A., Berrah, N., Rolles, D.: Isomer-dependent fragmen- tation dynamics of inner-shell photoionized diﬂuoroiodobenzene. Phys. Chem. Chem. Phys. 19(21), 13419–13431 (2017). https://doi.org/10.1039/c7cp01379e],
 [152. Allum, F., Burt, M., Amini, K., Boll, R., Köckert, H., Olshin, P.K., Bari, S., Bomme, C., Brauße, F., de Miranda, B.C., Düsterer, S., Erk, B., Géléoc, M., Geneaux, R., Gentleman, A.S., Goldsztejn, G., Guillemin, R., Holland, D.M.P., Ismail, I., Johnsson, P., Journel, L., Küpper, J., Lahl, J., Lee, J.W.L., Maclot, S., Mackenzie, S.R., Manschwetus, B., Mereshchenko, A.S., Mason,R.,Palaudoux,J.,Piancastelli,M.N.,Penent,F.,Rompotis,D.,Rouzée,A.,Ruchon,T., Rudenko, A., Savelyev, E., Simon, M., Schirmel, N., Stapelfeldt, H., Techert, S., Travnikova, O., Trippel, S., Underwood, J.G., Vallance, C., Wiese, J., Ziaee, F., Brouard, M., Marchenko, T., Rolles, D.: Coulomb explosion imaging of CH3i and CH2cli photodissociation dynamics. J. Chem. Phys. 149(20), 204,313 (2018). https://doi.org/10.1063/1.5041381],
 [153. Amini, K., Boll, R., Lauer, A., Burt, M., Lee, J., Christensen, L., Brauße, F., Mullins, T., Savelyev, E., Ablikim, U., Berrah, N., Bomme, C., Düsterer, S., Erk, B., Höppner, H., Johns- son, P., Kierspel, T., Krecinic, F., Küpper, J., Müller, M., Müller, E., Redlin, H., Rouzée, A., Schirmel, N., Thøgersen, J., Techert, S., Toleikis, S., Treusch, R., Trippel, S., Ulmer, A., Wiese, J., Vallance, C., Rudenko, A., Stapelfeldt, H., Brouard, M., Rolles, D.: Alignment, orientation, and coulomb explosion of diﬂuoroiodobenzene studied with the pixel imaging mass spectrometry (PImMS) camera. J. Chem. Phys 147(1), 013,933 (2017). https://doi.org/ 10.1063/1.4982220],
 [154. Amini, K., Savelyev, E., Brauße, F., Berrah, N., Bomme, C., Brouard, M., Burt, M., Chris- tensen, L., Düsterer, S., Erk, B., Höppner, H., Kierspel, T., Krecinic, F., Lauer, A., Lee, J.W.L., Müller, M., Müller, E., Mullins, T., Redlin, H., Schirmel, N., Thøgersen, J., Techert, S., Toleikis, S., Treusch, R., Trippel, S., Ulmer, A., Vallance, C., Wiese, J., Johnsson, P., Küp- per, J., Rudenko, A., Rouzée, A., Stapelfeldt, H., Rolles, D., Boll, R.: Photodissociation of aligned CH3i and c6h3f2i molecules probed with time-resolved coulomb explosion imaging by site-selective extreme ultraviolet ionization. Struct. Dyn. 5(1), 014,301 (2018). https://doi. org/10.1063/1.4998648],
 [155. Boll, R., Erk, B., Coffee, R., Trippel, S., Kierspel, T., Bomme, C., Bozek, J.D., Burkett, M., Carron, S., Ferguson, K.R., Foucar, L., Küpper, J., Marchenko, T., Miron, C., Patanen, M., Osipov, T., Schorb, S., Simon, M., Swiggers, M., Techert, S., Ueda, K., Bostedt, C., Rolles, D., Rudenko, A.: Charge transfer in dissociating iodomethane and ﬂuoromethane molecules ionized by intense femtosecond X-ray pulses. Struct. Dyn. 3(4), 043,207 (2016). https://doi. org/10.1063/1.4944344],
 [156. Boll, R., Rouzée, A., Adolph, M., Anielski, D., Aquila, A., Bari, S., Bomme, C., Bostedt, C., Bozek, J.D., Chapman, H.N., Christensen, L., Coffee, R., Coppola, N., De, S., Decleva, P., Epp, S.W., Erk, B., Filsinger, F., Foucar, L., Gorkhover, T., Gumprecht, L., Hömke, A., Holmegaard, L., Johnsson, P., Kienitz, J.S., Kierspel, T., Krasniqi, F., Kühnel, K.U., Maurer, J., Messerschmidt, M., Moshammer, R., Müller, N.L.M., Rudek, B., Savelyev, E., Schlichting, I., Schmidt, C., Scholz, F., Schorb, S., Schulz, J., Seltmann, J., Stener, M., Stern, S., Techert, S., Thøgersen, J., Trippel, S., Viefhaus, J., Vrakking, M., Stapelfeldt, H., Küpper, J., Ullrich, J., Rudenko, A., Rolles, D.: Imaging molecular structure through femtosecond photoelectron diffraction on aligned and oriented gas-phase molecules. Faraday Discuss. 171, 57–80 (2014). https://doi.org/10.1039/c4fd00037d],
 [157. Brauße, F., Goldsztejn, G., Amini, K., Boll, R., Bari, S., Bomme, C., Brouard, M., Burt, M., de Miranda, B.C., Düsterer, S., Erk, B., Géléoc, M., Geneaux, R., Gentleman, A.S., Guillemin,R.,Ismail,I.,Johnsson,P.,Journel,L.,Kierspel,T.,Köckert,H.,Küpper,J.,Lablan- quie, P., Lahl, J., Lee, J.W.L., Mackenzie, S.R., Maclot, S., Manschwetus, B., Mereshchenko, A.S., Mullins, T., Olshin, P.K., Palaudoux, J., Patchkovskii, S., Penent, F., Piancastelli, M.N., Rompotis, D., Ruchon, T., Rudenko, A., Savelyev, E., Schirmel, N., Techert, S., Travnikova, O., Trippel, S., Underwood, J.G., Vallance, C., Wiese, J., Simon, M., Holland, D.M.P., Marchenko, T., Rouzée, A., Rolles, D.: Time-resolved inner-shell photoelectron spectroscopy: From a bound molecule to an isolated atom. Phys. Rev. A 97(4) (2018). https://doi.org/10. 1103/physreva.97.043429],
 [158. Burt, M., Boll, R., Lee, J.W.L., Amini, K., Gentleman, A.S., Klöckert, H., Mackenzie, S.R., Vallance, C., Bari, S., Bomme, C., Dachraoui, H., Düsterer, S., Erk, B., Manschwetus, B., Müller, E., Rompotis, D., Savelyev, E., Schirmel, N., Techert, S., Treusch, R., Küpper, J., Trippel, S., Wiese, J., Stapelfeldt, H., de Miranda, B.C., Guillemin, R., Ismail, I., Journel, L., Marchenko, T., Palaudoux, J., Penent, F., Piancastelli, M.N., Simon, M., Travnikova, O., Brauße, F., Goldsztejn, G., Rouzee, A., Geleoc, M., Geneaux, R., Ruchon, T., Underwood, J., Holland, D.M.P., Mereshchenko, A.S., Olshin, P.K., Johnsson, P., Maclot, S., Lahl, J., Rudenko, A., Ziaee, F., Brouard, M., Rolles, D.: Coulomb-explosion imaging of concur- rent CH2bri photodissociation dynamics. Phys. Rev. A 96(4) (2017). https://doi.org/10.1103/ physreva.96.043415],
 [159. Erk, B., Boll, R., Trippel, S., Anielski, D., Foucar, L., Rudek, B., Epp, S.W., Coffee, R., Carron, S., Schorb, S., Ferguson, K.R., Swiggers, M., Bozek, J.D., Simon, M., Marchenko, T., Kupper, J., Schlichting, I., Ullrich, J., Bostedt, C., Rolles, D., Rudenko, A.: Imaging charge transfer in iodomethane upon X-ray photoabsorption. Science 345(6194), 288–291 (2014). https://doi.org/10.1126/science.1253607 Development of Ultrafast X-ray Free Electron Laser Tools …],
 [160. Erk, B., Rolles, D., Foucar, L., Rudek, B., Epp, S.W., Cryle, M., Bostedt, C., Schorb, S., Bozek, J., Rouzee, A., Hundertmark, A., Marchenko, T., Simon, M., Filsinger, F., Christensen, L., De, S., Trippel, S., Küpper, J., Stapelfeldt, H., Wada, S., Ueda, K., Swiggers, M., Messerschmidt, M., Schröter, C.D., Moshammer, R., Schlichting, I., Ullrich, J., Rudenko, A.: Ultrafast charge rearrangement and nuclear dynamics upon inner-shell multiple ionization of small polyatomic molecules. Phys. Rev. Lett. 110(5) (2013). https://doi.org/10.1103/physrevlett.110.053003],
 [161. Müller, A., Borovik, A., Bari, S., Buhr, T., Holste, K., Martins, M., Perry-Saßmannshausen, A., Phaneuf, R., Reinwardt, S., Ricz, S., Schubert, K., Schippers, S.: Near-k-edge double and triple detachment of the f-negative ion: Observation of direct two-electron ejection by a single photon. Phys. Rev. Lett. 120(13) (2018). https://doi.org/10.1103/physrevlett.120.133202],
 [162. Rolles, D., Boll, R., Adolph, M., Aquila, A., Bostedt, C., Bozek, J.D., Chapman, H.N., Cof- fee, R., Coppola, N., Decleva, P., Delmas, T., Epp, S.W., Erk, B., Filsinger, F., Foucar, L., Gumprecht, L., Hömke, A., Gorkhover, T., Holmegaard, L., Johnsson, P., Kaiser, C., Krasniqi, F., Kühnel, K.U., Maurer, J., Messerschmidt, M., Moshammer, R., Quevedo, W., Rajkovic, I., Rouzée, A., Rudek, B., Schlichting, I., Schmidt, C., Schorb, S., Schröter, C.D., Schulz, J., Stapelfeldt, H., Stener, M., Stern, S., Techert, S., Thøgersen, J., Vrakking, M.J.J., Rudenko, A., Küpper, J., Ullrich, J.: Femtosecond X-ray photoelectron diffraction on gas-phase dibro- mobenzene molecules. J. Phys. B: Atom. Mol. Opt. Phys. 47(12), 124,035 (2014). https:// doi.org/10.1088/0953-4075/47/12/124035],
 [163. Rudenko, A., Inhester, L., Hanasaki, K., Li, X., Robatjazi, S.J., Erk, B., Boll, R., Toyota, K., Hao, Y., Vendrell, O., Bomme, C., Savelyev, E., Rudek, B., Foucar, L., Southworth, S.H., Lehmann, C.S., Kraessig, B., Marchenko, T., Simon, M., Ueda, K., Ferguson, K.R., Bucher, M., Gorkhover, T., Carron, S., Alonso-Mori, R., Koglin, J.E., Correa, J., Williams, G.J., Boutet, S., Young, L., Bostedt, C., Son, S.K., Santra, R., Rolles, D.: Femtosecond response of polyatomic molecules to ultra-intense hard X-ray. Nature 546(7656), 129–132 (2017). https:// doi.org/10.1038/nature22373],
)
]
