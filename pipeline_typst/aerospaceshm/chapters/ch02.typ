#import "@preview/cetz:0.5.3": canvas
#import "../template.typ": *
// ============================================================
//  第 2 章  航空航天中的监测任务
// ============================================================

#heading(level: 1, outlined: true, bookmarked: true)[第 2 章　航空航天中的监测任务]

#block(width: 100%, above: 0.2em, below: 1.1em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.5pt, fill: luma(50))[Shashank Pant、Zahra Sharif Khodaei、Mohamad Ghazi Droubi]
]

*摘要*　据预测，一架民用固定翼商用飞机的直接运营成本中，仅检查与维护一项就高达五分之一。以最少的人工干预管理飞机健康，并采用能够在不使飞机停飞的情况下对飞机部件进行连续或按需监测/评估的技术，可在提高可用性的同时显著降低维护成本。这些监测技术的雄心在于将飞机维护实践从计划维护（planned maintenance，PM）——即飞机为进行计划检查/维护而停飞——转变为基于状态的维护（condition-based maintenance，CBM）——即仅在需要维护时才使飞机停飞，同时保持所需的安全水平。结构健康监测（structural health monitoring，SHM）技术在迈向 CBM 实践的过程中可以发挥至关重要的作用。因此，本章旨在为读者简要概述不同的 SHM 技术及其用途，以及在飞机应用中实施这些技术所面临的挑战。

飞机结构通常采用安全寿命设计（通过严格的疲劳试验使其超过所需使用寿命）、破损安全设计（在一个部件失效时具有多条载荷路径）或损伤容限设计（假设初始制造时即存在不连续，因此需要定期检查和维护，以便在这些不连续达到临界尺寸之前发现并修复）。这些飞机结构设计与长期性能方面的实践，要求对材料在耐久性和损伤容限两方面的性能有高度理解。这些知识与先进的结构设计工具，使更新一代的飞机能够使用更新、更少的材料并以更紧的裕度进行设计和制造，从而在提高运行能力（航程和货运能力）方面获得更好的性能。

飞机运营方一直在寻求通过提高飞机可用性、降低总体成本来改进其现有机队运营的方法。让飞机飞得更久会增加检查和维护需求。如（IATA 2018）所述，民用飞机老龄相关维护成本的增加可归因于三个主要原因：（i）计划维护程序驱动的常规维护增加；（ii）非例行维护，可能在常规维护行动中或因意外故障和失效而被发现；（iii）为符合适航指令（airworthiness directives，ADs）和服务通告（service bulletins，SBs）所要求的强制性维护行动。ADs 和 SBs 可能具有一次性成本（解决方案实施后不再产生额外成本），也可能具有持续性成本（没有永久修复方案，因此需要反复进行额外检查）（IATA 2018）。在军用领域，世界各地的运营方正在通过服役寿命延长计划，让老龄飞机远远超出其标称设计寿命飞行，以满足当前和未来的需求（Maksimović et al. 2015）。服役寿命延长最好的例子之一是波音 B-52 轰炸机，它于 20 世纪 50 年代首次投入使用，并不断升级以飞行至 21 世纪 50 年代（Collins Aerospace 2020）。

延长部件的寿命通常会增加检查需求，进而增加成本并降低飞机可用性。为维持使用寿命已超出最优设计寿命的飞机而增加周期性检查，也会导致成本上升。准确估计总体维护成本颇具挑战，因为它因飞机而异（窄体、宽体、旋翼机等），也因运营方而异（民用、军用等）。如（Heisey 2002）所报告，对于商用航空业，根据飞机机龄、机型和航程的不同，维护成本可占总体直接运营成本的 10% 至 20%，后者包括拥有成本、飞行机组、燃料、维护等。

随着检查和维护次数的增加，与维护相关的潜在损伤数量也可能增加，例如意外的工具掉落、不当修理等。其中一些维护相关损伤有时可能是灾难性的，例如中华航空 611 航班：疲劳裂纹起源于一次尾擦事故造成的损伤，而该损伤未按照原始设备制造商（OEM）建议的程序进行修理。疲劳裂纹在修理后的增强片中扩展且未被发现，导致飞机在空中解体，机上人员全部遇难（IASA 2005）。类似的例子可以在日本航空 123 航班中找到：一个修理不良的后压力隔框在空中失效，引发爆炸性失压，造成 520 名乘客遇难（Aircraft Accident Investigation Report 1985）。这些由人为错误导致的灾难性失效非常罕见，但仍然可能发生。人工检查在维持飞机安全方面发挥着重要作用；然而，就当前的无损检测（non-destructive inspection，NDI）技术对复合材料结构中可检测的损伤尺寸而言，仍存在局限。特别是，肉眼几乎不可见的冲击损伤（barely visible impact damage，BVID）若未被检测到，可能导致灾难性失效，这也是复合材料结构采用保守损伤容限设计的主要原因。因此，当前基于计划的维护有两个主要缺点：（i）人工检查的成本以及飞机可用性/收入的损失；（ii）维护的可靠性取决于技术人员的技能；而实施自动化检查技术可以减轻这两方面的问题。

在民用领域，运营方只允许在其型号合格证规定的范围内使用飞机；然而，对于军用飞机，实际飞行的任务剖面往往与 OEM 最初设计的剖面不同。军用运营方实际飞行的任务剖面难以追踪，主要依赖飞行机组人员的输入以及来自运行载荷监测和飞行数据记录器（flight data recorder，FDR）系统的处理数据。因此，采用安全寿命方法设计的部件可能得不到最优利用，因为实际飞行剖面与设计剖面的差异可能导致它们过早退役。反之，如果飞机执行的飞行任务比最初设计的更为严酷，部件可能过早失效，从而危及飞行安全。这也凸显了对飞机进行运行监测的意义：可以记录载荷水平，从而告知运营方飞机层面的剩余使用寿命（remaining useful life，RUL），并在机队层面优化维护与运行。

民用和军用飞机运营方一直在寻找通过飞机健康管理（aircraft health management，AHM）方法优化飞机部件使用来降低成本和增加可用性的途径，如图 2.1 所示。以最少的人工干预管理飞机健康，并且仅在需要时才使飞机停飞维护，可以显著提高可用性并降低维护成本。这可以通过结构健康监测（SHM）技术实现，它是结构健康管理的一个要素，而结构健康管理是飞机健康管理的一个子集，如图 2.1 所示。SHM 的目标是在不牺牲安全性的前提下，将飞机维护实践从计划维护（PM）——即飞机为进行计划检查/维护而停飞——转变为基于状态的维护（CBM）。然而，这一决策会带来成本，并使维护程序更加复杂。

SHM 有多种定义。例如，在军用领域（MIL-STD-1530D 2016），美国空军（USAF）将 SHM 定义为“一种使用原位传感装置检测损伤的无损检查过程或技术”；而在民用领域（SAE ARP6461 2013），汽车工程师学会（SAE，成立于 1905 年，现涵盖包括飞机在内的所有类型运输工具）将 SHM 定义为“从机载传感器获取并分析数据以确定结构健康状态的过程”，并将 SHM 分为损伤监测（damage monitoring，DM）和运行监测（operation monitoring，OM）。相反，NASA 的研究人员将 SHM 定义为“在设计约束内持续评估结构完整性，以提高安全性和性能并满足运行要求”（Seshadri et al. 2014）。尽管定义各不相同，所有 SHM 系统的共同主题是：它们利用先进的数据/信号处理技术处理所获取的数据，无论这些数据来自永久安装的机载传感器还是诸如 FDR 之类的其他来源。

目前，尚无将 SHM 集成到民用飞机维护策略中的认证标准。现有的只是指导性文件，其中一份建议遵循 SAE–ARP6461 来在民用飞机上实施 SHM。根据检查方式的不同，SHM 系统可分为计划式 SHM（scheduled SHM，S-SHM）和自动化 SHM（automated SHM，A-SHM）。两者的区别如下：A-SHM 系统没有预定的时间间隔，它依靠系统在需要时告知运营方是否需要采取维护行动；而 S-SHM 系统则按预先确定的固定计划运行并采集数据，无论是否存在损伤（SAE ARP6461 2013）。

SHM 系统的应用可大致分为状态监测（condition monitoring，CM）、运行监测（OM）和损伤监测（DM）。

== 2.1　状态监测

飞机部件在恶劣环境下运行，并且每个部件都有非常严格的适航要求；因此，需要对其状态进行全面监测。CM 系统设计用于采集、处理、集成和传输来自机电系统的信息至航电系统。所收集的信息随后用于监测部件的状态。

例如，飞机发动机是飞机的心脏，需要在恶劣的运行条件下（例如高转速、高温和高压）可靠工作。传感器网络监测发动机内部的温度、压力和气体流量，从而能够实时评估发动机参数是否处于运行范围内。

在现有的各种方法中，一种有前景的技术是预测与健康管理（prognostics and health management，PHM），它已成功应用于航电系统和发动机。PHM 通常可分为三类：

#bulletlist(
  [*基于模型的方法*：适用于可以用数学模型表示的系统；],
  [*基于经验的方法*：建立随机模型，不适用于复杂系统；以及],
  [*数据驱动的方法*：基于传感器数据以及历史运行/测试数据。这是唯一需要传感器的一类。],
)

PHM 可应用于飞机的不同部分，例如发动机和结构。从各系统收集的数据还可以作为部件计划维护的输入。

== 2.2　运行监测（OM）

运行监测是间接方法，有助于评估结构的状况或使用情况。使用情况评估可以导致检查间隔随飞机使用情况而调整。

运行监测的一些例子包括：

#bulletlist(
  [*疲劳监测*：基于飞行小时数和应变测量等相关参数评估结构疲劳响应。],
  [*越限监测*：当使用载荷超出设计谱时进行监测。],
  [*环境监测*：温度、湿度等。当环境条件与设计准则显著偏离时，这些数据可用于增加或减少检查间隔。],
)

OM 的输出基于对所记录数据经过处理而得到的信息，用以提供飞机结构的健康评估。OM 与 CM 的主要区别在于：运行监测记录飞行期间的数据，以帮助运营方识别、量化、评估和应对运行风险，但不就飞机状态以及是否需要维护行动给出任何诊断。此外，OM 的输出可用于支持机队的一系列适航与运行安全任务，该过程是航空公司安全管理体系（safety management system，SMS）的一个子集。CM 则为运行中的飞机给出诊断（是否存在损伤以及是否需要立即采取措施）。

运行期间记录的载荷剖面可作为计算累积寿命和预测剩余使用寿命的重要参数。它们既可以使用传统应变片进行监测，也可以通过记录飞行参数（例如速度、高度和机动动作）计算得到的载荷序列来进行监测。随着 SHM 技术近期的进展，载荷监测也成为 SHM 的一个集成部分，其中永久安装的传感器可以记录飞行期间的载荷水平（Nicolas et al. 2016）。光纤传感器因其诸多优势，例如复用、轻量、抗电磁干扰和高应变灵敏度，在载荷监测中受到了广泛关注（García et al. 2015）。

OM 的另一个应用是在飞机服役寿命期间监测并记录冲击事件（易受冲击损伤的位置如图 2.2 所示）。目前设计飞机复合材料结构的做法基于可能的冲击及其能量水平。对于每种可能的冲击（例如机头的鸟撞、机身下部的碎片撞击），用于复合材料结构设计的冲击能量水平是基于金属结构的——在金属结构中，飞机服役期间的冲击事件会在结构上留下凹痕。通过测量凹痕（尺寸和深度），可以估计冲击能量。然而，这是一种用于设计复合材料结构的保守方法。SHM 在 OM 背景下的一个潜在好处是：记录每架飞机的冲击事件，以估计实际的冲击能量水平。通过对冲击能量水平有更好的估计，可以优化复合材料飞机结构的设计，从而减轻重量。

== 2.3　损伤监测（DM）

在典型的损伤监测系统中，可以使用永久附着的机载传感器连续或按所需间隔监测飞机结构。对从传感器获取的数据的处理和评估可以在机上或在地面控制站进行。评估结果可供运营方用于定位和识别损伤类型以及严重程度，以便采取适当的维护行动。其意图是降低在易受损伤且难以接近、需要拆卸某些部件的区域进行 NDI 的相关成本。可靠的 DM 系统还可以增加结构的使用寿命，或者推动结构设计的改变，从而获得更轻的结构。

#fig("2.2", [飞机内部可能发生冲击损伤的位置（Faivre and Morteau 2011）。])

DM 可按以下传感器技术进行分类：

#bulletlist(
  [压电换能器；],
  [光纤；],
  [微机电系统；],
  [涡流箔传感器；],
  [比较真空监测；],
  [混合系统。],
)

DM 也可按以下技术进行分类：

#bulletlist(
  [*基于真空或压力*：监测由于裂纹、缺陷等引起的漏气所导致的真空压力下降。],
  [*基于超声导波*：利用不同算法分析导波传播特性的变化以检测损伤，例如损伤指数方法，或基于概率方法结合延时求和等成像技术进行检测与定位。],
  [*光纤*：基于反射率偏移、光谱畸变或背向散射。],
  [*声发射*：监测由冲击、裂纹和损伤形成引起的能量释放。],
  [*基于振动*：监测由于损伤存在而引起的模态参数（如固有频率、振型和阻尼）的变化。],
  [*导电介质*：测量电阻或连续性的变化。],
  [*数据驱动方法*：离群值分析、机器学习、先进信号处理等，可应用于上述任何 DM 技术。],
)

当前的 DM 系统覆盖了广泛的技术成熟度等级（technology readiness levels，TRLs）：其中一些已获商业批准用于美国商业运输机队，例如比较真空监测（comparative vacuum monitoring，CVM）（Swindell et al. 2017）。另一个例子是使用导电介质检测尾擦，由空客开发并用于其远程飞机。该系统由两个传感器组成，每个传感器上有两种导电介质（裂纹导线），可向飞行机组指示尾擦。文中还提到，该系统“使空客设计人员能够将尾擦系统功能集成到结构设计中，从而显著减轻重量”（Wenk and Bockenheimer 2014）。这是目前已在飞机上使用的 SHM 系统的两个例子；然而，其他系统目前正由 OEM、飞机运营方、研究机构等开发和评估。表 2.1 列出了一些最常用的 DM 技术的示例，其中一些将在本书后面的章节中详细讨论。

== 2.4　挑战

在飞机上使用 SHM 系统，被设想用于最大限度地减少成本、时间与人为错误。在新型传感器、先进信号处理技术、信号传输等方面的研发已经取得了显著进展，这些技术可用于 SHM 应用。尽管取得了所有这些进展，OEM 和飞机运营方仍不愿接受 SHM 系统以广泛使用。因此，在 SHM 系统能够达到与现有方法所设定的相同损伤可检测性/可靠性水平之前，按规定的飞行小时数和/或日历日执行的维护仍是首选方法。这些挑战包括：SHM 系统制造商要最大限度地减少/消除误报，并确保这些传感器在整个使用寿命期间正常运行的能力。此外，适航认证机构可能要求 SHM 系统制造商提供与当前 NDI 技术相同水平的检测概率（probability of detection，PoD）。目前，为 NDI 建立 PoD 曲线的指南在（MIL-HDBK-1823A 2009）中给出，但可能无法整体推广到 SHM 应用。已有针对 SHM 应用开发的 PoD 曲线，但仅限于特定情形（Roach 2015）（Meeker et al. 2019）。为一般的 SHM 传感器设置建立 PoD 曲线，很可能需要一个庞大的实验计划，在代表性环境中使用多个有损伤和无损伤的参考试样，这将是成本非常高昂的工作。降低这种成本的一种方法是实施稳健的模型辅助 PoD 方法，即利用高保真数字模型来减少昂贵的实验评估次数。一个重大挑战在于提高这些 SHM 系统的 TRL，以确保长期的在役性能和可靠性。

一些 SHM 系统需要使用机载电源供电，因为在某些情况下可能不允许使用电池。这些有线系统可能增加重量，进而可能增加燃料消耗。因此，需要发展能量采集、印刷电路和无线技术，以确保使用 SHM 的收益能够最大化（Chew et al. 2016）。

#figc("2.1", [飞机健康管理（SAE ARP6461 2013）。], width: 86%)[
  #canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *
    let dark = rgb("#2c4f86")
    let mid = rgb("#6f8fc0")
    let light = rgb("#b9cbe6")
    let green = rgb("#9cc86a")
    // 外框
    rect((-5.6, 2.7), (5.6, -3.3), fill: rgb("#3d63ab"), stroke: none, radius: 8pt)
    content((0, 3.15), text(size: 9pt, weight: "bold")[飞机健康管理], stroke: none)
    // 三个子系统
    rect((-5.2, 2.35), (5.2, 1.45), fill: light, stroke: none, radius: 3pt)
    content((0, 1.9), text(size: 8pt, fill: dark)[发动机健康管理], stroke: none)
    rect((-5.2, 1.25), (5.2, 0.35), fill: light, stroke: none, radius: 3pt)
    content((0, 0.8), text(size: 8pt, fill: dark)[系统健康管理], stroke: none)
    rect((-5.2, 0.15), (5.2, -2.95), fill: rgb("#a9c0e2"), stroke: none, radius: 4pt)
    content((0, -0.35), text(size: 8.5pt, fill: dark)[结构健康管理], stroke: none)
    // 四个功能框
    let xs = ((-4.95, -2.65), (-2.5, -0.2), (-0.05, 2.25), (2.4, 4.95))
    let labs = ([机组观察], [维护记录], [机队数据分析], [结构健康监测])
    for (i, (a, b)) in xs.enumerate() {
      let fillc = if i == 3 { green } else { mid }
      rect((a, -2.65), (b, -0.85), fill: fillc, stroke: none, radius: 3pt)
      content(((a + b) / 2, -1.75), text(size: 7.6pt, fill: white)[#labs.at(i)], stroke: none)
    }
  })
]

#tabcap("2.1", [常用损伤监测（DM）技术汇总。])

#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 8.2pt)
  #table(
    columns: (16%, 22%, 21%, 20%, 21%),
    align: (left + top, left + top, left + top, left + top, left + top),
    stroke: (x, y) => (top: 0.5pt + luma(140), bottom: if y == 0 { 0.5pt + luma(140) } else { 0.25pt + luma(205) }),
    inset: (x: 4pt, y: 4.5pt),
    fill: (_, y) => if y == 0 { rgb("#eef3f8") } else { none },
    table.header(
      [*方法*], [*工作原理*], [*可检测的损伤类型*], [*优点*], [*缺点*],
    ),
    [比较真空监测（CVM）],
    [试样表面的裂纹在真空中形成泄漏，可通过监测装置追踪。],
    [裂纹、腐蚀、脱粘、分层。],
    [无需电激励；可离线进行；热点/局部区域分析。],
    [不与真空腔道相互作用的次表面裂纹无法检测。],
    [声-超声（AU）],
    [超声导波的传播特性取决于其所穿过介质的状态。],
    [裂纹、厚度变化（腐蚀）、复合材料损伤、分层/脱粘等。],
    [覆盖距离大；传感器轻量；多模态；根据激励模式对多种损伤类型敏感。],
    [需要基线（存在无基线技术，但可靠性低且不能通用）；对环境效应（载荷和温度）敏感，可能被误判为损伤。],
    [涡流箔传感器],
    [在试样中感应涡流并观察其相互作用以发现损伤。],
    [裂纹、腐蚀。],
    [可安装在结构部件之间的界面上，并可针对不同形状定制；可用于难以接近的位置。],
    [试样材料必须导电；主要用于薄材料，因为厚材料会存在穿透限制。],
    [声发射（AE）],
    [收集并分析由冲击、微动、摩擦、新表面形成等产生的波。],
    [冲击损伤、腐蚀形成、裂纹/损伤扩展。],
    [可对大范围进行原位监测；可进行源定位。],
    [需要有源信号和实时监测；易受背景噪声影响。],
    [光纤布拉格光栅（FBG）],
    [光纤纤芯上的光栅受到应变作用；应变可由温度变化或传递到光纤的局部材料应变引起。],
    [过载、冲击和分层。],
    [可在受载/飞行中（在线）监测裂纹；可在制造过程中嵌入复合材料铺层；适合组网；传感器寿命接近纤维增强聚合物复合材料；抗电磁干扰。],
    [增加制造过程的复杂度；仅提供局部损伤信息；极易损坏，安装和运行期间需要格外小心。],
  )
]

#pagebreak(weak: true)
== 参考文献

#bibitem(1)[Aircraft Accident Investigation Report (1985) Aircraft accident investigation commission ministry of transportation. Online: https://www.mlit.go.jp/jtsb/eng-air_report/JA8119.pdf. Accessed July 2020.]
#bibitem(2)[Chew ZJ, Ruan T, Zhu M (2016) Strain energy harvesting powered wireless sensor node for aircraft structural health monitoring. Procedia Eng 168:1717–1720]
#bibitem(3)[Collins Aerospace (2020) B-52 bomber preparing to fly into 2050. November 2020, Online: B-52 bomber preparing to fly into 2050 (collinsaerospace.com). Accessed January 2021]
#bibitem(4)[Faivre V, Morteau E (2011) Damage tolerant composite fuselage sizing. Airbus FAST magazine – Flight Airworthiness Support Technology (48), pp. 10–16.]
#bibitem(5)[García I, Zubia J, Durana G, Aldabaldetreku G, Illarramendi MA, Villatoro J (2015) Optical fiber sensors for aircraft structural health monitoring. Sensors 15(7):15494–15519]
#bibitem(6)[Heisey R (2002) 717-200: low maintenance costs and high dispatch reliability. AERO, No 19. July 2002.]
#bibitem(7)[IASA (2005) China Airlines Flight CI-611 crash report released. Online: http://www.iasa.com.au/folders/Safety_Issues/FAA_Inaction/CI-611finalreport.html. Accessed July 2020.]
#bibitem(8)[IATA (2018) Maintenance costs for aging aircraft, 1st ed. ISBN 978-92-9229-637-7]
#bibitem(9)[Maksimović S, Vasić Z, Došić R (2015) Service life extension program for aircraft structures. Scientific Technical Review 65(3):46–54]
#bibitem(10)[Meeker WQ, Roach D, Kessler SS (2019) Statistical methods for probability of detection in structural health monitoring. International Workshop on Structural Health Monitoring, April 2019.]
#bibitem(11)[MIL-HDBK-1823A (2009) Nondestructive evaluation system reliability assessment. Department of Defense Handbook]
#bibitem(12)[MIL-STD-1530D (2016) Department of Defense Standard Practice – Aircraft Structural Integrity Program (ASIP)]
#bibitem(13)[Nicolas MJ, Sullivan RW, Richards WL (2016) Large scale applications using FBG sensors: determination of in-flight loads and shape of a composite aircraft wing. Aerospace 3(3) mdpi.com]
#bibitem(14)[Roach D (2015) Calculating probability of detection for SHM systems using one-sided tolerance intervals – Applications & Limitations. Sandia National Labs.]
#bibitem(15)[SAE ARP6461 (2013) Guidelines for implementation of structural health monitoring on fixed wing aircraft aerospace industry steering committee on structural health. SAE International, https://doi.org/10.4271/ARP6461.]
#bibitem(16)[Seshadri B, Krishnamurthy T, Ross R (2014) Integrated structural health monitoring and management of in-flight damaged aircraft structure. In: Proceedings of the 2014 Aircraft Airworthiness and Sustainment Conference. Baltimore, MD]
#bibitem(17)[Swindell P, Doyle J, Roach D (2017) Integration of structural health monitoring solutions onto commercial aircraft via the Federal Aviation Administration structural health monitoring research program. AIP conference proceedings, 43rd annual review of progress in quantitative nondestructive evaluation, vol 36, p 1806. https://doi.org/10.1063/1.4974616.]
#bibitem(18)[Wenk L, Bockenheimer C (2014) Structural Health Monitoring – a real-time on-board ‘stethoscope’ for Condition-Based Maintenance. Airbus Technical Magazine, No. 54.]

#block(width: 100%, above: 1em, below: 0.6em)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #text(size: 8.4pt, fill: luma(60))[*开放获取* 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）分发。]
]
