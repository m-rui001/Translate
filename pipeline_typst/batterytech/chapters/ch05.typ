#import "../template.typ": *

= 第 5 章　电池：在能源转型中的优势与重要性
#chapmeta([Cristian Giovanni Colombo, Michela Longo, Dario Zaninelli], [米兰理工大学能源系，米兰，意大利], [电池并网；电动汽车；车网互动（V2G）；梯次利用电池])


== 5.1 电池储能系统的构成

风电和光伏发电系统有望成为实现脱碳目标的主要驱动技术之一 \[1–3\]。全球运行的电网系统难以应对此类波动性能源的大规模相互作用，这可能导致各种扰动，影响供电连续性。电力储能系统有助于减少系统中的一些低效环节和缺口，提高系统可靠性，促进可再生能源的并网，并有效管理能源生产。此外，通过合理使用电能储能系统，可以将电力生产与负荷或用户解耦，从而促进电能供需之间的调节。最后，储能系统的使用使得日益普及的微电网能够实现分布式蓄能，显著提高电力供应的确定性 \[4\]。

因此，储能系统有多种类型，可分为机械式、电气式、热式和电化学式。在各类储能系统中，近年来与电化学系统（即电池 \[5\]）相关的类别越来越受到关注。电池的用途通常按其在电力供应链中的位置分为两类——表前（FTM）和表后（BTM）。FTM电池分布于配电和输电网络、公用事业公司、变电站和发电厂。一般而言，FTM储能系统的容量规模在MWh量级。而BTM储能系统通常是指位于供应链末端（用户侧）的电池。这类电池的容量通常较小，用于住宅、工业（作为备用发电机）、商业和交通运输领域 \[6–8\]。在各类电池中，锂离子电池的使用日益广泛；不过，根据应用不同，所采用的化学组成也各不相同。锂离子电池凭借其高比能量值（3.86 Ah/g），是当今最常见的电池之一，被用于电动汽车，也用作支撑电网的储能系统，且规模可大可小。采用这种化学体系，还很容易避免电池的记忆效应；其自放电率低，而且在环境方面也是安全的。除了高比能量和高负载能力外，功率型电池还具有长循环寿命和长使用寿命，很少需要更换。其特点是高比能量密度、低内阻和相对较短的充电时间。然而，其缺点在于高温和高荷电状态会加速容量衰减，而且需要保护电路以防止过载时的热量散失。这意味着必须避免高C倍率，以防止不希望的温度升高，因为温度升高可能引发热失控现象，使储能系统面临火灾风险。另一种电池是铅酸电池，比前述电池便宜，但充电效率较低、寿命较短，与其他技术相比比能量和比功率有限 \[9, 10\]。尽管铅酸电池的废弃处理比锂离子电池（目前正在研究创新的材料回收方法）更容易，但铅酸电池的处置仍需要专门的操作，否则可能对环境造成危害。镍系电池的循环寿命比铅酸电池长，比能量也更高，但价格比铅酸电池贵 \[11–13\]。开放式电池通常称为液流电池，其独特之处在于凭借自身架构可以实现功率与能量的解耦，因而具有可扩展性和模块化特点，且维护成本适中。它们用作能量备份，可覆盖长达1至2周的长时储能，也用于输配电中的负荷平移和削峰应用。这类电池的比能量明显低于锂离子电池（后者一般用于较短的时间尺度，最长8小时），但液流电池易于升级和集成；不过，它们仍是一项创新技术，目前仍在研究和改进之中。目前有新型液流电池正在开发中，也有较为成熟的技术，如全钒氧化还原液流电池（VRFB）。在高容量功率比的情况下，其单位储能成本（每kWh）低于锂离子电池 \[14\]。电池随后与其他系统集成，构成更复杂的架构，称为电池储能系统（BESS），可采用集中式或分布式架构运行。传统的集中式架构由以下部分组成：

此外，应当记住，每种类型的BESS都有特定的技术规格，这些规格决定了系统的效率 \[15\]。显然，第一个特征参数是储能容量，即电池能够积累、且BESS能够提供的电荷量。另一个至关重要的参数是额定功率，它规定了BESS能够传输的功率大小。往返效率表示放电阶段输出的能量与电池充电阶段输入的能量之比。放电深度（DoD）表示放电能量相对于最大容量的百分比。电池寿命也是选择储能系统时的一个相关参数，通过电池充放电循环次数来计算；也可以表示为电池在其寿命期间能够提供的总能量。最后，安全性参数对于确定电池是否适用于特定用途非常重要。

== 5.2 BESS在电网集成中的应用

因此，考虑到电力生产领域的脱碳趋势，显然这些储能系统的发展能够促进能源转型。事实上，随着各行业脱碳进程的推进，全国电力需求只会不断增加，从而推高电力负荷。典型的电力需求曲线在一天中的特定时段会出现峰值，一个在早晨，一个在傍晚。这一需求由多种能源以与国家能源生产结构相兼容的方式加以补偿。无论是可再生能源还是非可再生能源，都有明确的启动时间；实际上，一天中的不同时段会使用特定的能源。例如，燃煤电厂需要很长的启动时间，因此电力需求的基础部分正是通过使用这类电厂来满足的。相反，启动速度快得多的系统，例如燃气循环机组，则可以补偿白天出现的瞬时峰值。从定性上看，一周内各天的需求曲线形状相似，因此这些峰值的存在几乎是恒定的。最终，发电曲线必须能够精准地跟随需求曲线。然而，启动这些燃气电厂既昂贵又有污染。因此，在电网中集成储能系统有助于削减这些峰值，从而避免启动燃气电厂。这种削减峰值负荷的做法也被称为削峰（peak shaving）。通过储能系统实施削峰技术，还有助于避免为满足高峰时段需求而必须进行的电网过度扩容。此外，还必须考虑到，需求的突然变化会在电压和频率方面造成电网不稳定 \[16\]。这种波动会有损供电服务的质量。因此，采用削峰技术可以在需求较低时吸收电能，并在需求较高时释放电能。然而，应当注意的是，各种可再生能源并入电网只会进一步增加发电曲线的波动性。基于上述原理，另一种正在兴起的、有助于促进可再生能源并网的技术是填谷。如果说削峰技术旨在消除发电峰值，那么填谷（load leveling）则是一种用于平滑负荷曲线的技术 \[17, 18\]。其运行原理与削峰类似：在需求较低时从电网吸收功率，在需求达到当日最大值时再将其返还电网。因此，若辅以审慎的电价政策——将功率价格与所供电能价格相结合，使用户购置此类储能系统变得划算——峰值功率需求的削减便可得到促进。因此，这两种技术最终完美结合，因为用户的削峰操作对供电方而言就是填谷。于是，用户通过自动化的 BMS 实施每日削峰，优化电力管理，从而为自身节省开支。事实上，这样做可以与配电公司按较低的峰值功率签订合同，因为超出既定最大水平的负荷峰值将由储能系统填补。而对供电方而言，这一流程意味着需求得到平滑（填谷），可提高发电和输电环节的效率，并避免与基础设施升级相关的建设成本。

此外，如前所述，电网可能遭受不稳定的影响。这些不稳定现象之一是电压暂降。电压暂降定义为电压暂时降至标称电压的 90% 以下，持续时间大于等于 10 毫秒且不超过 1 分钟，且不存在中断条件的情况（定义取自标准 CEI EN 50160）；单相电压暂降是仅影响一相的电压暂降 \[19\]。这些不稳定现象通常源于公共电网或网络系统中的故障，有时与大电机启动瞬态引起的过载或大负荷的投入有关。这些电压凹陷是不可预测的，其年发生频率是变化的，且不能归咎于电网运营商或当地配电公司。此外，数据处理和控制设备在发生显著电压暂降时可能出现数据丢失，并需要耗时的维护。除此之外，电压暂降还会造成经济损失。以前曾使用柴油发电机或 UPS（不间断电源）来补偿电压暂降的存在，如今，借助 BMS 系统，电化学储能系统的使用将有助于电压暂降的管理 \[4\]。类似地，已有研究表明，当电网频率出现波动时（例如由同步发电机转速变化引起），使用电池可显著促进频率调节 \[20–22\]。因此，为归纳电网中的各类应用，可以列出 BESS 应当应用于的表前（FTM）应用：

== 5.3 BESS 在交通领域的集成

如果说在电力系统一侧，电化学储能系统代表着一个巨大的机遇，那么在交通领域，它们则代表着一种必需品。事实上，电池在出行领域的使用已成为该行业脱碳的引擎。尽管电动交通工具早已存在，但近年来通过搭载电池的车辆实现的电气化取得了显著发展。此外，不同类型车辆的不同需求也推动了对与使用它们的各类车辆相关的新型储能化学体系的研究。NMC（镍锰钴）、LFP（磷酸铁锂）和 NCA（镍钴铝）电池是道路车辆上最常用的电池之一。与此同时，对功率需求更高的其他电动汽车研究则采用其他类型的化学体系，例如 LTO（钛酸锂）\[24\]。无论如何，电池是电动汽车电气化的根本前提，正如电池对于建设能够支撑出行系统电气化的充电基础设施一样不可或缺。随着市场上和使用中的电动汽车数量增加，本地配电网面临过载风险。这是因为某些用户（例如正行驶在高速公路上的用户）突然需要高功率，以便通过快充为其电量耗尽的车辆快速补电。通过在电力负荷附近部署 BESS，分布式储能系统的使用有助于降低输电和配电基础设施必须承受的最大负荷。将 BESS 系统集成到电网中可带来多种优势，例如为配电系统运营商（DSO）和输电系统运营商（TSO）提供辅助服务。基于这些考虑，随着电动汽车使用量的增加，人们对在充电站中集成基于锂离子电池的 BESS 的关注度不断提高。相关关注既涉及这些电池在家庭中的使用——即与太阳能家庭系统（SHS）集成以服务车辆，也涉及公共充电基础设施。

事实上，显而易见的是，尽管交通工具电气化带来了诸多好处，但为其供电所需的电力需求也随之增加，并对电网产生了相当大的影响。实际上，多个需要极高功率的充电基础设施系统很容易造成电压骤降和电压不稳定，这是停电的主要原因之一，因为如前所述，供电系统在功率需求极高的情况下运行状态非常接近稳定极限。与车辆电池快速充电相关的电气负荷不仅需要从电网获取大量功率，而且还是高度非线性的。非线性负荷的特性对电网有着不可忽视的影响，因此应当对其加以认识。例如，这类非线性会影响电压稳定性，因此在这方面开展深入研究至关重要。已有研究表明，对充电基础设施的使用进行精心规划可以平抑电压波动 \[25\]。同时，对电动汽车充电阶段的精心规划可以避免需求曲线中出现不希望的峰值 \[26\]。其他可能遇到的关键问题还包括电能质量（PQ）问题，其源于充电高峰拥挤时出现的谐波和电压不平衡。除了电压骤降、需求中的不希望峰值和 PQ 问题之外，电动汽车渗透率的提高还会增加电网功率损耗，该损耗与配电系统中的馈线数量成正比，并因充电过程中固有的附加损耗而进一步增大 \[27, 28\]。最后要提出的关键问题是配电变压器的过载和过热，在要求高功率时变压器承受的压力尤其大。变压器在高于额定值的温度下运行会导致过早老化，缩短变压器的使用寿命 \[29\]。然而，尽管存在上述问题，电动出行若能与智能电网妥善集成，仍可助力削峰的动态过程。事实上，众所周知，私人用户的汽车在一天中的大部分时间都处于停放状态，因而未被使用，或仅用于短途出行。基于这一考虑，以及智能电网在分布式发电兴起之后已向双向方向发展的最新进展，人们开始思考如何优化汽车停放阶段的时间。车网互动（V2G）技术正是源于这一构想。

== 5.4 电动汽车与基础设施的互动

随着出行领域技术可用性和传感器的增加，可以说整个行业通过模仿调度中的分布式发电，已经从单向演变为双向发展。如果说以前车辆与基础设施之间只有单向互动，那么现在情况已不再如此。事实上，此前一直考虑的是四种充电方式，它们在功率和保护措施上有所不同，将电能从充电基础设施传输到停放在专用车位上的车辆。这种传统的单向充电程序后来被重新命名为 V1G，即智能充电。通过智能充电，车辆能够动态调整充电时机，因为除了功率之外，车辆与基础设施之间还交换信息，从而可以调节充电过程，有助于将其成本降至最低。V1G 的优点除了充电监控和时机优化之外，还包括基础设施选址工具，以及可以在一天中的特定时段为车辆充电，从而获得更绿色且同时更便宜的电能 \[30\]。如果说传感技术和人工智能（AI）对智能充电的发展起到了根本性作用，那么连接车载电池与电网的双向功率逆变器集成则构成了 V2G 技术的核心。V2G 相对于 V1G 的改进在于，车辆不仅能够从电网取电为电池充电，还能在电网负荷最重的时段向电网回馈电能。这些能量流显然由控制单元管理，该单元会确认电网管理者和用户双方的需求。鉴于前文所述的电力需求增长、削峰需求、负荷平抑需求，以及电化学储能系统在满足电网所有需求方面将发挥的价值，V2G 技术利用了大部分时间处于停放且未使用状态的车辆所能提供的功率，与电网的需求完美契合。这样一来，从电气角度看，电网将车辆视为众多分布式储能系统，可以从中取电以平抑负荷曲线 \[31, 32\]。虽然这项技术多从大型配电网的角度加以研究，但在各类文献研究中，其在局部层面的适用性也未被忽视。当 V2G 技术在局部应用，即应用于一栋建筑或家庭时，分别称为车辆到建筑（V2B）或车辆到家庭（V2H）。V2B 和 V2H 的工作原理相同，与 V2G 非常相似，但仅限于单一建筑：随着可再生能源的接入及其波动性，发电功率变得起伏不定，有时会造成功率过剩或失衡；因此，车辆被用作真正的电池，根据需求曲线接收或输出电能。在这种情况下，车辆输出的功率可用于在局部防止供电中断和停电 \[33\]。最后，为完整描述车辆与周围世界的互动，还应提及车联万物（V2X）。V2X 基于车辆与其周围任何物体——车辆、基础设施、行人和交通——的互动，以改善驾驶体验。这项技术同样高度依赖于高水平的感知能力。促使私营企业投资 V2X 技术的因素是道路和交通的更好管理，这由 AI 通过各种算法和预测模型提供支持，同时，由于与周围车辆和基础设施的持续数据通信，它还能促进更安全的驾驶并节约能源。如今，V2X 指的是车辆与其周围任何物体进行双向互动的可能性 \[34\]。显然，随着可再生能源的推广和交通部门的电气化，以分布式方式拥有可用的储能系统代表着向脱碳迈进的重要推动力，因为它们有助于应对发电与需求双方的波动性。然而，目前对于决定加入向电网共享能源的用户，尚未明确界定相应的报酬政策。对订阅 V2G 服务的用户给予报酬十分重要，这不仅是因为用户在主动向电网供电而非充电，还因为在此过程中用户的车辆要经历持续的充放电循环，可能加剧电池老化 \[35\]。

== 5.5 BESS 的寿命

尽管如今我们对电化学储能系统已有深入的认识，但 BESS 仍存在若干局限，其中最关键的问题正是可充电电池的使用寿命——电池会随老化而退化。这对电动汽车等应用而言是一个难题，因为电池退化意味着容量下降，进而限制了车辆的行驶里程。因此，电动汽车制造商倾向于将电池做得过大，以使续航里程在电池整个寿命期内看起来保持恒定。然而，这种做法只会增加电池的成本和重量。更复杂的是，锂离子电池的退化过程是非线性的，需要了解电池的组成材料、内部反应以及老化过程。通常，电池的使用寿命以其可承受的预定充放电循环次数来表征，该次数会因寿命周期中的一些因素而变化，导致效率下降。对于电池，有一个专门表征电池状态的参数，称为健康状态（SOH）。SOH 基于电压、自放电和内阻来指示储能系统的性能水平。该参数取值范围为 0–1，SOH 等于 1 表示电池处于使用寿命的起始阶段，此时以 kWh 计的容量最大。在影响电池使用寿命的因素中，首先是材料的老化与退化。其次，工作环境也是影响电池使用寿命的因素之一。具体而言，如果电池在温度过高或过低、超出其工作范围的环境中运行，电极活性最终会衰减。因此，将工作温度范围维持在接近标称范围，对电池寿命有积极影响。此外，也不应忽视有助于部件正常运行的维护和清洁因素。另一个影响电池寿命的因素是充放电循环。充放电循环的反复进行会导致容量下降，这也是材料内部退化所致。对电池使用寿命影响最显著的因素是放电深度（DoD）。DoD 越高，电池使用寿命越短；因此，采用受控且最优的 DoD 进行充放电循环，有助于显著延长电池的使用寿命。不同化学体系的储能系统将具有不同的工作范围和 DoD \[36–38\]。例如，锂离子电池因在功率型和能量型应用中均表现出色而用途广泛，其最优荷电状态（SoC）工作范围为 20%–80%。在此范围内，锂离子电池的使用寿命得以最大化。此外，遵守该范围还能在充电时间方面优化电池中储存的能量 \[39\]。电流对电芯的寿命进而对电池及其可承受的循环次数也有重大影响。承受较高放电电流的电池寿命更短。

== 5.6 BESS 的退役与二次利用

在了解了电池使用寿命的机理及其解读方式之后，有必要描述这些储能系统是如何退役的。在谈及通过电气化实现脱碳和减少环境影响时，人们经常提到电池的处置是一个复杂且并非总是绿色的过程。此外，尽管电池的单位容量成本有所下降，电池仍然成本高昂，例如对电动汽车而言，电池可占总成本的 50%。因此，为应对这两方面需求，各利益相关方开展了多项关于电池二次利用（second life）的研究。二次利用旨在确保电池在寿命周期结束时功能得以回收，将其改造为固定式储能系统。例如，应用于电动汽车的锂离子电池，其充放电循环寿命相当于 8–10 年。此后，即使电池仍有一定剩余容量，也会从车辆上拆除，因为该容量已不足以满足电动汽车的标准。然而，电池仍可用于其他储能目的，例如将储能系统纳入电动汽车充电基础设施，以帮助支撑电网。电池在首次使用寿命结束后被再利用，可为智能电网带来以下三大主要效益：

通常，当实际容量达到额定容量的 80% 时，即认为电池达到寿命终点（EOL）。类似地，当实际容量达到标称容量的 30% 时，即认为二次寿命结束。因此，对于电池在二次寿命期间使用的固定式应用，通常取标称有效容量的一半，因为它被视为 80% 最大标称容量与 30% 最小额定容量之间的折中。出于实用考虑，取标称容量的理论值 50%，因为这样大约只需两倍于首次寿命电池数量的二次寿命电池，即可获得相同的所需容量 \[40\]。

在对电池二次利用最感兴趣的 BTM 应用领域中，包括可缩短充电时间的快充系统（DC 快充站）。利用处于二次寿命的电池辅助充电站，可以保证高峰值电流、加快充电时间，并避免电网过度扩容。这一解决方案对汽车制造商而言也是节约或创收的机会，其电池可按投放市场的车辆续航里程比例进行转售。而最适合二次利用的 FTM 应用则是与输电服务和能量转移相关的应用，后者是一种旨在将能量生产分布到全天的做法。这些应用的安装空间问题较小；事实上，应当记住，二次寿命电池所占空间是首次寿命电池的两倍。

基于上述考虑，可以推断某些 BESS 特别适合在二次寿命期间用作储能系统，例如基于锂离子的系统。这些储能系统在二次寿命期间可执行的应用包括：

尽管电池在二次寿命期间存在多种应用，但某些应用需要高功率密度和以高 C 倍率提供的瞬时服务，这使得二次寿命电池不适合承担此类任务。在高性能应用中，包括用于提高电能质量的备用或电网支撑应用。因此，即使是无功功率补偿等操作，对二次寿命电池而言，其性能要求也过高、应力水平也过大 \[41–43\]。

== 参考文献

#refitem(1, [Pérez Henríquez BL (2020) Energy sources for sustainable transportation and urban development. Transportation, land use, and environmental planning. Elsevier, pp 281–298. https://doi.org/10.1016/B978-0-12-815167-9.00015-3])
#refitem(2, [Necibi MC, Brouziyne Y, Chehbouni A (2022) Decarbonization. In: Emerging carbon capture technologies. Elsevier, pp 401–426. https://doi.org/10.1016/B978-0-323-89782-2.00009-0])
#refitem(3, [Perissi I, Jones A (2022) Investigating European Union decarbonization strategies: evaluating the pathway to carbon neutrality by 2050. Sustainability 14:4728. https://doi.org/10.3390/su14084728])
#refitem(4, [Sagara M, Sediqi MM, Senjyu T, Danish MSS, Funabashi T (2016) Voltage stability improvement by optimal active power and reactive power output control of storage battery system. In: 2016 IEEE Region 10 Conference (TENCON). IEEE, pp 2671–2674. https://doi.org/10.1109/TENCON.2016.7848523])
#refitem(5, [Salkuti SR (2021) Electrochemical batteries for smart grid applications. IJECE 11(3):1849. https://doi.org/10.11591/ijece.v11i3.pp1849-1856])
#refitem(6, [Zurfi A, Albayati G, Zhang J (2017) Economic feasibility of residential behind-the-meter battery energy storage under energy time-of-use and demand charge rates. In: 2017 IEEE 6th International Conference on Renewable Energy Research and Applications (ICRERA). IEEE, pp 842–849. https://doi.org/10.1109/ICRERA.2017.8191179])
#refitem(7, [Eller A (2017) Energy storage news. Understanding the energy storage world leaders, anticipating the next big markets \[ https://www.energy-storage.news/understanding-the-energy-storage-world-leaders-anticipating-the-next-big-markets/ \]. Energy Storage News])
#refitem(8, [Karandeh R, Lawanson T, Cecchi V (2021) A multi-application energy management of behind-the-meter battery energy storage system. In: 2020 52nd North American Power Symposium (NAPS). IEEE, pp 1–6. https://doi.org/10.1109/NAPS50074.2021.9449803])
#refitem(9, [Chemali E, Preindl M, Malysz P, Emadi A (2016) Electrochemical and electrostatic energy storage and management systems for electric drive vehicles: state-of-the-art review and future trends. IEEE J Emerg Sel Top Power Electron 4(3):1117–1134. https://doi.org/10.1109/JESTPE.2016.2566583])
#refitem(10, [May GJ, Davidson A, Monahov B (2018) Lead batteries for utility energy storage: a review. J Energy Storage 15:145–157. https://doi.org/10.1016/j.est.2017.11.008])
#refitem(11, [Yao L, Yang B, Cui H, Zhuang J, Ye J, Xue J (2016) Challenges and progresses of energy storage technology and its application in power systems. J Mod Power Syst Clean Energy 4(4):519–528. https://doi.org/10.1007/s40565-016-0248-x])
#refitem(12, [Surender RS (2018) Control and communication of renewable energy based smart grid: an overview. Int J Eng Technol 7(3):1276. https://doi.org/10.14419/ijet.v7i3.13104])
#refitem(13, [Kocer MC, Cengiz C, Gezer M, Gunes D, Cinar MA, Alboyaci B et al (2019) Assessment of battery storage technologies for a turkish power network. Sustainability 11(13):3669. https://doi.org/10.3390/su11133669])
#refitem(14, [Sánchez-Díez E, Ventosa E, Guarnieri M, Trovò A, Flox C, Marcilla R et al (2021) Redox flow batteries: status and perspective towards sustainable stationary energy storage. J Power Sources 481:228804. https://doi.org/10.1016/j.jpowsour.2020.228804])
#refitem(15, [Abdi H, Mohammadi-ivatloo B, Javadi S, Khodaei AR, Dehnavi E (2017) Energy storage systems. In: Distributed generation systems. Elsevier, pp 333–368. https://doi.org/10.1016/B978-0-12-804208-3.00007-8])
#refitem(16, [Serban E, Ordonez M, Pondiche C (2017) Voltage and frequency grid support strategies beyond standards. IEEE Trans Power Electron 32(1):298–309. https://doi.org/10.1109/TPEL.2016.2539343])
#refitem(17, [Komasatid K, Jiriwibhakorn S (2018) Load leveling application of energy storage system for generation expansion planning. In: TENCON 2018–2018 IEEE Region 10 Conference. IEEE, pp 122–127. https://doi.org/10.1109/TENCON.2018.8650357])
#refitem(18, [Harasawa J, Ikegami T (2017) Load leveling effects by massively introduced residential battery storage systems. In: 2017 IEEE Innovative Smart Grid Technologies – Asia (ISGT-Asia). IEEE, pp 1–6. https://doi.org/10.1109/ISGT-Asia.2017.8378386])
#refitem(19, [CEI EN 50160 e Delibera AEEGSI 646/2015/R/eel del 22/12/2015. Italy; 2015])
#refitem(20, [Kim YJ (2016) Experimental study of battery energy storage systems participating in grid frequency regulation. In: 2016 IEEE/PES Transmission and Distribution Conference and Exposition (T&D). IEEE, pp 1–5. https://doi.org/10.1109/TDC.2016.7520058])
#refitem(21, [Dvorsky E, Rakova L (2017) Voltage and frequency regulation in microgrids with photovoltaic power station. In: In: 2017 18th International Scientific Conference on Electric Power Engineering (EPE). IEEE, pp 1–6. https://doi.org/10.1109/EPE.2017.7967245])
#refitem(22, [Xu B, Shi Y, Kirschen DS, Zhang B (2018) Optimal battery participation in frequency regulation markets. IEEE Trans Power Syst 33(6):6715–6725. https://doi.org/10.1109/TPWRS.2018.2846774])
#refitem(23, [Faisal M, Hannan MA, Ker PJ, Hussain A, Mansor M, bin, Blaabjerg F (2018) Review of energy storage system technologies in microgrid applications: issues and challenges, vol 6. IEEE Access, pp 35143–35164. https://doi.org/10.1109/ACCESS.2018.2841407])
#refitem(24, [Borghetti F, Colombo CG, Longo M, Mazzoncini R, Somaschini C (2021) Development of a new urban line with innovative trams. In: WIT Transactions on the Built Environment. WITPress, pp 167–178. https://doi.org/10.2495/UT210141])
#refitem(25, [Nemeth T, Kollmeyer PJ, Emadi A, Sauer DU (2019) Optimized operation of a hybrid energy storage system with LTO batteries for high power electrified vehicles. In: 2019 IEEE Transportation Electrification Conference and Expo (ITEC). IEEE, pp 1–6. https://doi.org/10.1109/ITEC.2019.8790613])
#refitem(26, [Rajakaruna S, Shahnia F, Ghosh A (eds) (2015) Plug in electric vehicles in Smart grids. Springer Singapore, Singapore. https://doi.org/10.1007/978-981-287-302-6])
#refitem(27, [Ding Z, Teng F, Sarikprueck P, Hu Z (2020) Technical review on advanced approaches for electric vehicle charging demand management, part II: applications in transportation system coordination and infrastructure planning. IEEE Trans Ind Appl 56(5):5695–5703. https://doi.org/10.1109/TIA.2020.2993760])
#refitem(28, [Schey S, Scoffield D, Smart J (2012) A first look at the impact of electric vehicle charging on the electric grid in the EV project. World Electr Veh J 5(3):667–678. https://doi.org/10.3390/wevj5030667])
#refitem(29, [Sun W, Yang L, Feng D, Zhao X, Li J (2016) A new accelerated thermal aging test for over-loading condition transformer. In: 2016 IEEE Electrical Insulation Conference (EIC). IEEE, pp 354–357. https://doi.org/10.1109/EIC.2016.7548612])
#refitem(30, [Tran VT, Sutanto D, Muttaqi KM (2017) The state of the art of battery charging infrastructure for electrical vehicles: Topologies, power control strategies, and future trend. In: 2017 Australasian Universities Power Engineering Conference (AUPEC). IEEE, pp 1–6. https://doi.org/10.1109/AUPEC.2017.8282421])
#refitem(31, [Shekari M, Arasteh H, Vahidinasab V (2022) Recognition of electric vehicles charging patterns with machine learning techniques, pp 49–83. https://doi.org/10.1007/978-3-031-05909-4\_3])
#refitem(32, [Logavani K, Ambikapathy A, Arun Prasad G, Faraz A, Singh H (2021) Smart grid, V2G and renewable integration, pp 175–186. https://doi.org/10.1007/978-981-15-9251-5\_10])
#refitem(33, [Antunes CH, Soares A, Gomes Á (2017) An integrated building energy management system. In: Mediterranean green buildings & renewable energy. Springer International Publishing, Cham, pp 191–199. https://doi.org/10.1007/978-3-319-30746-6\_13])
#refitem(34, [Mahmood Z (2020) Connected vehicles in the IoV: concepts, technologies and architectures. In: Connected vehicles in the internet of things. Springer International Publishing, Cham, pp 3–18. https://doi.org/10.1007/978-3-030-36167-9\_1])
#refitem(35, [Adnan N, Md Nordin S, Althawadi OM (2018) Barriers towards widespread adoption of V2G technology in smart grid environment: from laboratories to commercialization, pp 121–134. https://doi.org/10.1007/978-3-319-74412-4\_8])
#refitem(36, [Jiang J, Shi W, Zheng J, Zuo P, Xiao J, Chen X et al (2014) Optimized operating range for large-format LiFePO 4 /graphite batteries. J Electrochem Soc 161(3):A336–A341. https://doi.org/10.1149/2.052403jes])
#refitem(37, [Lacey G, Jiang T, Putrus G, Kotter R (2013) The effect of cycling on the state of health of the electric vehicle battery. In: 2013 48th International Universities’ Power Engineering Conference (UPEC). IEEE, pp 1–7. https://doi.org/10.1109/UPEC.2013.6715031])
#refitem(38, [Mastoi MS, Zhuang S, Munir HM, Haris M, Hassan M, Alqarni M et al (2023) A study of charging-dispatch strategies and vehicle-to-grid technologies for electric vehicles in distribution networks. Energy Rep 9:1777–1806. https://doi.org/10.1016/j.egyr.2022.12.139])
#refitem(39, [Chang Y, Fang H, Li S, Yan Y (2018) Prognostics for lithium-ion battery operating under different depth of discharge using hybrid method. In: 2018 Chinese Control And Decision Conference (CCDC). IEEE, pp 6239–6244. https://doi.org/10.1109/CCDC.2018.8408225])
#refitem(40, [Li D, Danilov DL, Bergveld HJ, Eichel RA, Notten PHL (2019) Understanding battery aging mechanisms. In: Future lithium-ion batteries. The Royal Society of Chemistry, pp 220–250. https://doi.org/10.1039/9781788016124-00220])
#refitem(41, [Pasquali M, Vellucci F (2016) Second life, definition of the criteria for withdrawing cells from the first application])
#refitem(42, [Sathre R, Scown CD, Kavvada O, Hendrickson TP (2015) Energy and climate effects of second-life use of electric vehicle batteries in California through 2050. J Power Sources 288:82–91. https://doi.org/10.1016/j.jpowsour.2015.04.097])
#refitem(43, [Wei J, Dong G, Chen Z (2018) Remaining useful life prediction and state of health diagnosis for lithium-ion batteries using particle filter and support vector regression. IEEE Trans Ind Electron 65(7):5634–5643. https://doi.org/10.1109/TIE.2017.2782224])
