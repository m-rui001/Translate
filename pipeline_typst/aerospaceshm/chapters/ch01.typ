#import "@preview/cetz:0.5.3": canvas
#import "../template.typ": *
// ============================================================
//  第 1 章  引言
// ============================================================

#heading(level: 1, outlined: true, bookmarked: true)[第 1 章　引言]

#block(width: 100%, above: 0.2em, below: 1.1em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.5pt, fill: luma(50))[Markus G. R. Sause、Elena Jasiūnienė、Rhys Pullin]
]

航空航天工业正致力于实现更清洁的运输方式。实现这一目标的一条途径是减轻运输工具的重量，从而直接提高燃料效率并减少环境影响。该工业的另一个目标是缩短维护时间以降低运营成本，这可以降低航空运输成本，使客运和货运服务都受益。当前支持这些目标的进展包括使用先进材料——目前这一代航空航天结构中有 50% 是复合材料。这些材料在保持足够刚度的同时减轻了重量；然而，它们的损伤力学非常复杂，确定性也远不如金属。这导致整体收益下降。为了容纳未知或不可预测的失效模式，结构不得不采用额外材料制造得更厚，而这些失效模式在维护期间难以轻易检测到。克服这些问题的一条途径是采用结构健康监测（structural health monitoring，SHM）检测系统。

结构健康监测（SHM）被理解为在状态监测范畴内（依据 DIN ISO 17359）一种连续的或周期性的、自动化的方法，用于确定并监测被监测对象的状况。这是通过永久安装或集成的换能器进行测量并对测量数据进行分析来实现的。其目的是在早期阶段检测损伤（例如裂纹或变形），以便启动对策。一个常被引用的 SHM 例子是人的皮肤：其痛觉感受器能够提供关于身体应力和健康状态的、具有空间分辨力的及时信息。

SHM 系统由带有换能器的被监测对象、信号采集与传输单元、数据存储设备、数据处理系统以及（自动化的）诊断系统组成。对被监测对象状态的确定可以按不同详细程度进行：可以包括当前应力的记录（例如由作用载荷或环境影响引起的）、损伤检测和损伤类型的确定，直至对影响的评估（被监测对象的完整性、稳定性和承载能力）。被监测的对象主要是有承载特性的结构和/或经常处于静定支承状态的结构。

在航空航天应用中，这些结构是飞机的起落架、翼盒、尾翼、撑杆以及其他承载主结构。对于直升机而言，旋翼桨叶及其连接结构以及直升机的机体（life cell）是 SHM 应用的主要目标。

关于临界内部缺陷存在性的知识源于这些缺陷在航空航天结构运行期间的重要性。通常，部件测试按照飞行安全标准规定的时间间隔进行。检测间隔的选择必须确保在结构发生总体失效之前以给定的确定性检测到损伤。

与这种（经典的）方法不同，SHM 方法可在任意时刻提供特征值，从而给出损伤是否存在的信息。仅凭这种确定，航空公司就期望节省高达 40% 的维护时间。此外，除了单纯知道是否存在损伤之外，第二步是确定损伤的位置和尺寸，以便第三步能够就损伤对结构性能有何影响以及是否需要立即更换部件作出判断。

利用能量采集发电、利用无线传感器网络通信的、基于声发射（acoustic emission，AE）和声-超声（acousto-ultrasonics，AU）（10–1000 kHz）的 SHM 系统，在实验室环境下监测简单板和航空航天部件的损伤方面正被越来越多地证明是有效的。AE 是一种被动系统，在结构发生损伤时检测并定位应力波。AU 是一种主动系统，它发送波并周期性地监测接收波的变化以识别结构损伤。目前航空航天结构内部不允许使用电池，而为系统供电或传输数据而增加的电缆会增加飞机的重量，抵消任何收益。因此，如图 1.1 所示，能量采集和无线通信对任何航空航天 SHM 系统都是必不可少的。此外，所产生的大规模数据集需要可靠的分析来提供预测，以及非专业人员能够理解的方法。另外，基于振动的监测方法在土木工程应用中已发展到一定成熟度。将这些已有方法移植到航空航天结构已在实验室尺度上得到验证，对于航空航天结构中的 SHM 同样看起来很有前景。最后，应变测量系统在航空航天结构中的使用已有数十年历史。使用光纤系统的现代方法正在这一领域兴起，提供了引人注目的应用组合，其性能超越了经典的应变片监测方法，并克服了后者的缺点。

COST 行动“面向检测的优化设计”（ODIN）CA18203 汇集了无损检测/SHM、能量采集和无线传感器网络领域的专家，将这些技术集成到为实施而设计和优化的飞机结构中。该 COST 行动旨在通过在设计起点阶段就集成优化的智能结构，提升欧洲在航空航天工业中的优势地位。其目标是建立一个优化的自感知结构的集成框架，能够如图 1.2 所设想的那样诊断损伤。其思路是在设计阶段集成无损评估、能量采集和无线传感器技术，从而对关键航空航天结构进行在役连续监测。这将通过降低运营成本并同时提高安全性来提升维护效能。为了实现主要目标，必须审查 SHM 损伤检测系统的技术水平，包括传感技术、可靠性/耐久性和数据采集；需要确定改进损伤检测的方法。此外，必须评估当前信号处理技术的水平，并确定能够识别/分类损伤特征和参数的信号处理技术。

在本出版物中，该专家网络汇总了截至 2020 年 SHM 系统的现状。继本引言之后，第 2 章将概述航空航天中 SHM 应用的典型目标，并给出贯穿全书的 SHM 定义。第 3 章将介绍航空航天主结构所用材料中遇到的典型缺陷。第 4 章随后提出 SHM 系统实施、运行和可靠性方面的航空航天要求。第 5 章至第 8 章将介绍并详细阐述当前应用于航空航天领域的各种技术。第 9 章重点关注数据精简策略以及在此背景下无线传感系统的使用。全书以第 10 章的结论收尾，评述 SHM 系统的当前技术水平，为未来发展提供最新的参考。

#figc("1.1", [航空航天应用中 SHM 系统运行示意图。], width: 94%)[
  #canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *
    let purple = rgb("#8e3b8f")
    let green = rgb("#1f8a4c")
    let blue = rgb("#2f6497")
    let orange = rgb("#c97a12")
    let magenta = rgb("#b0185e")
    // 左上：结构（机翼段）
    rect((-5.4, 2.4), (-1.2, 3.4), stroke: purple + 1pt, fill: rgb("#f7eef8"), radius: 2pt)
    content((-4.6, 3.05), text(size: 7.5pt, fill: purple)[结构损伤])
    line((-4.0, 2.95), (-3.2, 3.2), (-3.8, 3.15), (-3.2, 3.2), (-3.6, 2.9), stroke: purple + 1.2pt)
    content((-2.2, 3.05), [$times$], size: 11pt, fill: purple)
    content((-1.85, 2.72), text(size: 6.8pt)[传感器], fill: purple)
    // 声波
    for k in range(4) {
      arc((-2.6, 3.05), start: -35deg, stop: 35deg, radius: 0.16 + k * 0.13, stroke: purple + 0.8pt)
    }
    // 左下：主动激励
    rect((-5.4, 1.0), (-1.2, 2.0), stroke: purple + 1pt, fill: rgb("#f7eef8"), radius: 2pt)
    line((-4.6, 1.5), (-3.2, 1.62), (-3.8, 1.65), (-3.2, 1.62), (-3.6, 1.42), stroke: purple + 1.2pt)
    for k in range(4) {
      arc((-2.4, 1.5), start: -35deg, stop: 35deg, radius: 0.12 + k * 0.13, stroke: purple + 0.8pt)
    }
    content((-4.3, 0.72), text(size: 7.2pt, fill: purple)[主动超声导波], stroke: none)
    content((-0.7, 3.25), text(size: 7.5pt, fill: purple)[被动声发射], stroke: none)
    content((-0.7, 1.42), text(size: 7.5pt, fill: purple)[主动声-超声], stroke: none)
    // 传感节点
    rect((0.1, 2.65), (1.0, 3.25), stroke: purple + 0.9pt, fill: white, radius: 2pt)
    rect((0.1, 1.15), (1.0, 1.75), stroke: purple + 0.9pt, fill: white, radius: 2pt)
    content((0.55, 2.95), text(size: 6.6pt)[节点], stroke: none)
    content((0.55, 1.45), text(size: 6.6pt)[节点], stroke: none)
    line((-1.5, 3.05), (0.1, 3.05), stroke: purple + 0.7pt)
    line((-1.5, 1.55), (0.1, 1.55), stroke: purple + 0.7pt)
    // 无线通信
    rect((2.0, 2.3), (2.75, 3.35), stroke: blue + 0.9pt, fill: rgb("#eef3f8"), radius: 1pt)
    line((2.37, 3.35), (2.37, 3.75), stroke: blue + 1pt)
    line((0.9, 2.95), (2.0, 2.95), stroke: blue + 0.7pt)
    for k in range(4) {
      arc((3.0, 3.0), start: -28deg, stop: 28deg, radius: 0.2 + k * 0.14, stroke: blue + 0.9pt)
    }
    content((3.35, 2.35), text(size: 7pt, fill: blue)[无线通信], stroke: none)
    // 基站
    rect((4.1, 2.55), (5.4, 3.05), stroke: blue + 1pt, fill: rgb("#eef3f8"), radius: 2pt)
    line((4.35, 3.05), (4.35, 3.65), stroke: blue + 1pt)
    content((4.75, 2.8), text(size: 7pt, fill: blue)[基站], stroke: none)
    // 能量采集与电源管理（左下）
    content((-4.6, -0.15), text(size: 7.2pt, fill: green)[电源管理], stroke: none)
    rect((-5.0, -1.15), (-4.55, -0.45), stroke: green + 0.9pt, fill: white, radius: 1pt)
    line((-4.9, -0.35), (-4.78, -0.22), (-4.6, -0.42), (-4.48, -0.22), (-4.35, -0.38), stroke: green + 0.9pt)
    content((-4.85, -0.8), text(size: 8pt)[电], fill: green, stroke: none)
    content((-3.85, -0.3), text(size: 7pt, fill: green)[能量采集], stroke: none)
    line((-3.1, -0.75), (-2.6, -0.75), stroke: green + 0.8pt)
    rect((-2.55, -1.15), (-2.1, -0.45), stroke: green + 0.9pt, fill: white, radius: 1pt)
    content((-2.32, -0.8), text(size: 8pt)[电], fill: green, stroke: none)
    content((-4.5, -1.5), text(size: 6.8pt, fill: green)[热能 / 振动能], stroke: none)
    line((-2.1, -0.8), (0.55, -0.8), (0.55, 1.15), stroke: green + 0.8pt)
    content((0.62, 0.25), text(size: 6.8pt, fill: green)[供电], stroke: none)
    // 中间：设计/集成/优化
    content((1.9, 1.25), text(size: 7.2pt, fill: magenta)[设计], stroke: none)
    content((1.9, 0.15), text(size: 7.2pt, fill: magenta)[集成], stroke: none)
    content((1.9, -0.95), text(size: 7.2pt, fill: magenta)[优化], stroke: none)
    line((1.0, 1.45), (1.55, 1.25), stroke: purple + 0.8pt)
    line((1.0, 0.55), (1.55, 0.15), stroke: purple + 0.8pt)
    line((1.0, -0.35), (1.55, -0.95), stroke: purple + 0.8pt)
    // 右侧：数据管理、解释/预测、资产管理
    content((4.2, 1.35), text(size: 7.2pt, fill: orange)[数据管理], stroke: none)
    content((4.2, 0.2), text(size: 7.2pt, fill: orange)[数据解释 / 预测], stroke: none)
    content((4.2, -0.95), text(size: 7.2pt, fill: orange)[资产管理], stroke: none)
    line((4.75, 2.55), (4.75, 1.6), stroke: orange + 1pt)
    line((4.75, 1.2), (4.75, 0.45), stroke: orange + 1pt)
    line((4.75, 0.05), (4.75, -0.7), stroke: orange + 1pt)
    line((2.2, 1.25), (2.2, 0.2), stroke: magenta + 0.9pt)
    line((2.2, -0.15), (2.2, -0.95), stroke: magenta + 0.9pt)
  })
]

#fig("1.2", [未来飞机解决方案中 SHM 集成的愿景。])

#block(width: 100%, above: 1em, below: 0.6em)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #text(size: 8.4pt, fill: luma(60))[*开放获取* 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）分发，允许以任何媒介或格式使用、复制、改编、分发和复制，只要适当署名原作者和来源、提供知识共享许可协议链接并说明是否作了修改。本章中的图像或其他第三方材料均包含在本书的知识共享许可协议之内，除非在材料来源说明中另有注明；如果某材料未包含在本书的知识共享许可协议之内且相应使用未获法定条例许可，使用者需获得许可持有人的许可方可复制、改编或再现该材料。]
]
