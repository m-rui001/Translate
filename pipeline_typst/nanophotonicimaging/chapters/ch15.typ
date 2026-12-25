#import "../template.typ": *
#chapter(15, "细胞的扫描小角 X 射线散射与相干 X 射线成像")[
#chap-author[Tim Salditt、Sarah Köster]
#chap-affil[德国格廷根大学 X 射线物理研究所，Friedrich-Hund-Platz 1,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章综述使用同步辐射(SR)和自由电子激光(FEL)辐射对水化和活态未染色生物细胞进行高分辨成像的近期工作。特别讨论细胞的扫描小角 X 射线散射(扫描 SAXS)和相干衍射 X 射线成像(CDI)方法。
]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.1 生物细胞的 X 射线结构分析：简要概述]]
在高分辨和水化条件下探测生物细胞与组织三维(3D)结构的愿望，推动了发展合适高分辨显微技术的持续努力。荧光光学显微术为标记特定生物分子和细胞器提供优秀工具。如过去三十年所示，越来越多的成像问题可通过这种特异性标记方法解决。然而，这种显微技术的优势和局限都与选择性地成像细胞内少数组分有关。首先，当用荧光蛋白转染不可能或侵入性太强时，活细胞荧光显微术通常不能应用。其次，生物学和生物物理学中有些问题不能通过映射选定大分子组分回答，而需要可视化细胞中整个质量密度分布。这些情形需要具有定量质量或电子密度对比的高分辨图像，而非选定标记的分布。多 keV 光子能量的硬 X 射线正好可提供与生物物质中天然电子密度分布相关的这种对比机制。

除这一方面外，X 射线的其它特殊优势是：(i) 分辨率可缩放至 X 射线波长(Å 到 nm),(ii) 散射过程的运动学性质使定量图像分析不受多重散射影响，(iii) 利用吸收边异常效应的元素特异性对比变化，(iv) 由于大穿透深度，与未切片(三维扩展)、未染色和水化样品相容。本章综述硬 X 射线生物细胞近期研究。我们聚焦微聚焦和纳米聚焦 X 射线束的概念验证实验，这些实验把经典小角 X 射线散射(SAXS)扩展到细胞成像，结合实空间与倒易空间。经典 SAXS 被称为软物质和生物物质、生物材料和蛋白质的结构技术，不提供任何实空间信息，很难用于像生物细胞这样异质的系统。我们还包括相干衍射 X 射线成像(CDI)技术作为 X 射线成像模式，可补充扫描 SAXS。然而不包括已相当成熟的细胞 X 射线荧光显微术，见[1]。

X 射线显微与成像技术的发展一直与高亮度辐射的可用性密切相关，这些辐射由同步辐射源提供，最近也由 X 射线自由电子激光(FEL)提供。超短高亮度 FEL 脉冲可能提供甚至活细胞的清晰静态结构图像，因为信号在辐射损伤引起结构变化之前记录。然而这些非常近期的机会不应使我们相信 X 射线细胞成像完全是新研究课题。事实上，它已始于八十年代 G. Schmahl 的格廷根组[2]和 Kirz 领导的 Brookhaven 组[3]的开创性工作。在所谓水窗光谱范围使用 Fresnel 波带片的生物显微术现已成熟[4,5]。本章限于硬 X 射线显微术(即光子能量高于 5 keV)的较新进展。

在扫描 SAXS 中，实空间和倒易空间分辨率以混合方式结合。这不同于其它方法：要么在倒易空间达到高分辨——基于像 SAXS 那样对大系综的衍射平均——要么在实空间通过反演衍射图样(例如 CDI)达到高分辨。事实上，用纳米或微束的扫描 SAXS 结合了倒易空间高分辨(通过分析衍射图样并考虑可用 $q$ 范围)与数量级为束斑尺寸的实空间分辨率。因此该方法可探测小于束斑尺寸直到信噪比截止给定长度尺度的局部结构(倒易空间)。该截止取决于样品有序度，通常介于细胞器和分子组分长度尺度之间。同时，实空间分辨率受焦斑尺寸限制。扫描 SAXS 首先在木材和骨等生物材料样品演示[6,7]，然后也用于各种组织样品[8]，典型实空间分辨率值在几微米范围。更近期，纳米聚焦技术(见第3章)使焦斑尺寸远低于 100 nm 成为可能，基于反射(镜、波导)、折射(复合折射透镜)或衍射光学(Fresnel 波带片、多层波带片)。X 射线纳米聚焦综述见[9]，也在高级教材中讨论[10]，而通过衍射和散射成像的生物材料与细胞此前综述于[11]。

实空间中分辨率低于 X 射线焦斑的直接成像由(远场)CDI 或(近场)全息技术实现，见第2章。对扩展非紧物体如细胞，叠层 CDI 或多平面全息记录很适合解决相位问题，因为不能使用支撑约束。如扫描 SAXS，对比基于水化生物细胞中的天然电子密度分布。然而与扫描 SAXS 相反，样品直接在实空间成像。这可无需任何标记、固定或染色。在一定剂量限制内和短时间跨度，CDI 也适用于活细胞[12]。然而观察同一细胞时间序列的剂量值高得难以承受。对静态图像，同步辐射源可实现低于 100 nm 分辨率，而使用 FEL 辐射的单次超短 X 射线脉冲可能达到低于 10 nm 范围。事实上，首次细胞叠层成像已在注量 $10^7$ 光子/µm² 下对低对比(未染色)细菌细胞达到 85 nm 分辨率[13,14]。从这些结果外推并假设散射强度 FEL 脉冲服从 $I prop q^(-4)$ 幂律衰减，在低于 50 fs 时间跨度输送 $10^13$ 光子/µm²，得出优于 3 nm 分辨率。然而实际实验仍比此估计高约十倍，见例如[15]，他们报道对活细菌细胞投影电子密度二维重建 37 nm(半周期)分辨率。

如本章综述，近期工作已把生物细胞扫描 SAXS 和 CDI 提升到可补充光学荧光和电子显微术的水平。特别是，它们可通过提供基于电子密度的对比，把"X 射线之光"照到细胞中未标记结构上。因此生物分子组装体可在不切片和染色下研究，包括固定细胞以及(有限制地)活细胞[16–18]。这种新"对比机制"可能对非常多样的问题有用。这里仅举几个可能只是更接近我们视角的例子：
• 蛋白质网络结构及其对细胞力学的影响
• 通过交联的蛋白纤维成束
• 细胞运动和肌肉收缩中的力产生
• 细胞核中的 DNA 压实
• 淀粉样聚集。

下一节讨论束流制备和样品环境要求后，我们先综述扫描 SAXS，随后一节讨论通过叠层成像和全息的直接成像。然后讨论 FEL 细胞成像主题，最后讨论从细胞到组织水平的多尺度成像。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.2 方法：X 射线光学与样品环境]]
#text(size: 10.8pt, weight: "bold")[15.2.1 聚焦光学与成像模式]
硬 X 射线细胞成像只有通过 X 射线光学和聚焦的近期进展才成为可能，需要把光子集中到单个细胞或细胞内特定区域。由于涉及低 Z 元素，生物物质散射通常弱，束流制备、通过孔径清洁束路、高效探测和背景扣除是主要问题。最后，需要原位光学显微术选择扫描区域、对准并监测细胞辐射损伤。这里综述的工作在结合这些功能的同步辐射束线完成，特别是格勒诺布尔欧洲同步辐射装置(ESRF)的 ID13、瑞士光源 cSAXS 束线，以及安装在汉堡 DESY PETRA III 储存环 P10 相干束线的格廷根 X 射线纳米成像仪器(GINIX)。GINIX 专为全息和扫描 SAXS 细胞与组织成像设计[19]。此外，它完全兼容层析以及关联光学显微术[20]。作为例子，图15.1说明 GINIX 模块化复合纳米聚焦光学系统提供的不同束流配置和成像模式。类似模式也在其它束线实现。光学系统由高增益固定曲率 Kirkpatrick-Baez(KB)镜和基于清洁孔径和/或 X 射线波导的探针滤波模块组成。示意三种不同成像模式：

(a) 扫描 SAXS，或更一般根据探测器位置在小角或广角区的纳米衍射。对无矿化或结晶组分的细胞，只观察 SAXS 信号。每个扫描点记录衍射数据，形成两个倒易空间维与两个实空间维的张量积。如常规衍射，需要束流挡块，实空间和倒易空间采样不受很大约束，相干性可以很低。分析很大程度上基于倒易空间衍射图样的模型和拟合。

(b) 叠层成像，即带叠层相位恢复的远场 CDI。KB 前狭缝关闭以达到全相干，(a)的抗散射孔径替换为针孔以压缩探针，即吸收 KB 在焦空间尾部[21]。样品随后在针孔后横向扫描，曝光间部分重叠。需要探测器平面过采样，束流挡块必须足够小或半透明[22,23]以恢复低空间频率。

(c) 全息，即从 X 射线波导出口发出的发散球面波中的近场相位对比成像。由于波导引导通道中限制更小，出口束发散比 KB 束增加，导致更高数值孔径。波导也导致波场和相干滤波[24]。全息图样由高分辨探测器记录，并在光学近场进行相位恢复，如第2和13章讨论。(c)相对(b)和(a)的一个优势是它是全场技术，图像可不扫描记录。两种模式(b, c)都给出物体的投影电子密度。

#figfile("15.1", [生物细胞不同成像模式示意，以 P10 束线(PETRAIII 储存环，DESY)GINIX 终端站为例。a 扫描 SAXS 中，束流由 Kikpatrick-Baez(KB)镜聚焦并由两个连续软边孔径(A1,A2)清洁以截断 KB 尾部，衍射由 SAXS(D1)和 WAXS(D2)探测器记录，各有相应束流挡块(BS)。b 叠层成像中，通过关闭入口狭缝(SL)使 KB 束完全相干，必要时可用针孔(P)压缩探针以满足采样。c 全息成像中，样品移到散焦位置，与像素探测器(D1)对准后，用高分辨探测器(D4)记录全息图。为增加数值孔径从而提高分辨率并滤波波前，把 X 射线波导(WG)置于 KB 焦平面。这样可避免与 KB 束典型波前畸变相关的伪影。改编自[19]], width: 98%)

#text(size: 10.8pt, weight: "bold")[15.2.2 细胞用 X 射线兼容微流控样品环境]
固定水化和活细胞 X 射线实验需要合适样品环境， closely 模拟生理条件且不进一步恶化本已低的信噪比。对活细胞， indispensable 提供营养并通过连续交换介质或缓冲液控制代谢物。根据实验，可在 X 射线室内直接培养细胞或选择合适转移策略。最后，悬浮细胞的高通量或扫描大量贴壁细胞的能力对获得统计相关数据集很重要。研究生物物质特别是活细胞时面临的另一个挑战是辐射损伤。剂量定义为
#eqn("15.1")[$ D = (mu I_0 T)/(h nu rho sigma), $]
#noind[其中 $I_0$ 是初级束强度(光子/时间),$T$ 曝光时间，$rho$ 样品质量密度，$sigma$ 每扫描点曝光面积。快速扫描例如有助于降低剂量并保护样品免于退化。]

为此，软光刻制造的微流控器件的出现是该研究领域的使能事件。甚至在细胞 X 射线实验成为兴趣 topic 之前，悬浮生物分子组装体的溶液 SAXS 和结构分析已通过利用微流控器件中流体动力学聚焦原位观察结构动力学而增强，综述见[27,28]。这为调整制造工艺和发展 X 射线兼容细胞培养室铺平道路[18,25]。同时兼容 X 射线研究和细胞培养的流动室最重要要求是：辐射稳定性、低吸收、低背景散射、对细胞与材料黏附程度的控制、生物相容性和易制造性。图15.2a 逐步展示从未固化胶黏剂作为通道定义材料、Kapton® 膜作为耐辐射窗口材料以及可选富硅氮化物(SiRN)窗口作为细胞生长衬底定制流动室的方法，所得流动室照片见图15.2b[25]。这些器件中，实验期间细胞持续获得营养，细胞废物被冲走。连续液流的另一优势是辐射产生的自由基被冲走，样品永久冷却且气泡减少。器件设计非常灵活，因为制造基于光刻。因此几乎任何通道几何都可实现和测试。

除自制流动室外，也可使用商业微流控细胞室(例如德国 ibidi®)，如光学显微常使用。对 X 射线显微，优选带适配窗口材料(涂层和未涂层 SiRN)的修改版本，见图15.2c。最后，对固定水化细胞，若可容忍不超过 200 µm 玻璃吸收 X 射线光子，简单自制带盖玻片窗口的腔室也可用。原则上大量窗口材料可用于 X 射线测量。约束因成像模式而异，因为 SAXS 与全息的"低背景"关联不同材料性质。例如，穿过几毫米 Zeonor-® 诱导的残余相移被发现足够小，仍允许通过全息全场成像对通道中贴壁细胞进行相位对比成像[12]。另一方面，对使用纳米束的扫描 SAXS，过量聚合物材料导致背景水平升高，通过插入 SiRN 窗口降低。如许多近期专著所汇编[29–33]，现在相当清楚哪些窗口材料(以及何种厚度)与给定成像模式兼容。不同窗口材料(玻璃、环烯烃共聚物[34]、聚丙烯)现在可用于细胞生长。

FEL 单脉冲实验的样品环境是完全不同挑战。由于必须把新样品输送到"相互作用区"进行下一次"击中"，需要定制微流控平台。微流控的优势是高度可控性。流动通常层流，可精确控制重要实验参数如缓冲液/介质条件、温度、试剂对细胞的诱导期等。然而与同步辐射实验相反，需要无窗口流动室，因为单脉冲已会破坏窗口材料。自由射流或带孔的微流控通道提供最小背景散射，并与在超高真空中传播的 X 射线束完全兼容。

图15.3a 显示层流自由微流控射流例子，喷嘴出口 13 µm，曾用于微聚焦同步辐射对生物分子悬浮液的衍射[35]，也完全兼容真空注入因而很适合 FEL 实验，另见[38]。然而射流的大速度导致拉伸剪切应力，肯定会伤害多数真核细胞，而细菌确实可由这些射流输送并承受流体动力学应力[35]。同时，射流技术已巨大进步，包括静电控制、气体限制和聚焦层[39]。此外，为 FEL 样品输送设计了专用气溶胶注射器[40]。然而虽然其中一些器件已证明适合病毒和较小颗粒，细胞样品输送仍处于 infancy。如[15]提出，保存在微液体 enclosure 阵列中、每个元件只用一次的活细胞是一种可能选择。从微流控器件耦合出的中等流体动力学应力射流可能提供更多灵活性和控制参数。最后，在封装材料中钻微尺寸孔的微流控通道可能是进一步发展的第三种有吸引力路线。

在束流中操纵细胞并在受控施力下探测是样品环境的完全不同挑战。图15.3d 展示光学拉伸器例子，最近用于捕获巨噬细胞并在束流中旋转以进行层析扫描[37]。拉伸器中，两束相反发散激光用于捕获和拉伸细胞。拉伸器由 Guck 等[41]发展，作为基于细胞变形形状函数视频显微研究生物细胞弹性性质的工具，因为可对细胞等生物对象施加高变形力。这方面，拉伸器提供补充光镊的额外功能，光镊常用于微操纵微米和亚微米颗粒。[37]探索光学拉伸器作为 X 射线衍射和成像研究潜在样品输送系统的实验能力。即使在基于商业光学拉伸器系统的非优化配置中，也可从生物细胞不同视图记录 X 射线全息图并重建细胞三维相位。通过高通量筛选，光学拉伸器可能成为 SR 和 FEL 研究的有用工具。

#figfile("15.2", [a 制造用于细胞成像的 X 射线兼容微流控器件的逐步草图。SiRN 窗口插入可选。b 如(a)所述流动室照片(后/前)。1:PDMS(聚二甲基硅氧烷)支撑；2:SiRN 窗口；3：流动通道；4：入口/出口。c 基于商业显微载玻片并进一步插入 SiRN 窗口的流动室。d 带盖玻片窗口的简单腔室。a, b 经英国皇家化学会许可转载自[25],c, d 来自[26]], width: 92%)
#figfile("15.3", [a 用于样品输送的微流控射流。射流提供无窗口访问水化生物分子样品、病毒和细菌，并连续高速补充样品。所示衍射实验中，射流(3)对准 KB 光学(1)焦平面，位于清洁孔径(2)后，远场衍射由二维探测器(5)记录，小型化束流挡块(4)直接在射流后阻挡初级束。b 直径 13 µm、断裂长度几毫米射流的流场有限元模拟。高流速可用于生物分子组装体的取向对准，例如膜悬浮液[35]，但输送细胞时必须减少拉伸和剪切应变。c 喷嘴和射流照片。d 光学拉伸器。草图显示激光系统在微流控芯片上的集成，以及 X 射线束光轴。毛细管半切以给出内部视图。插图显示系统中央 x-y 截面。当细胞进入陷阱，细胞轮廓上高度各向异性应力分布导致其捕获和拉伸[36]。a–c 改编自[35],d 来自[37]], width: 94%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.3 细胞的扫描小角 X 射线散射]]
过去我们成像细胞组分的努力主要集中在：第一，细胞骨架，因为其结构特别有序(见例如图15.4a 和15.7a, b)。第二，我们研究了真核细胞核中和细菌拟核中 DNA 的包装和(去)压实(见图15.6a 和15.9d)。细胞骨架决定真核细胞形状、运动性、黏弹性和产生的力，也是迷人的活性软物质系统。它主要由三种不同纤维系统以及相关结合蛋白和分子马达组成。肌动蛋白丝通过片状伪足和丝状伪足中的聚合与解聚在定向细胞运动中起重要作用，形成稳定的肌动蛋白皮层，并与肌球蛋白马达一起形成应力纤维，作为使肌肉细胞可收缩的基本构建块。微管在细胞内贡献"轨道"系统，马达蛋白沿其运输货物。它们在细胞分裂中也起作用，把染色体拉入子细胞。中间丝如波形蛋白或角蛋白最终对细胞被动力学性质贡献很大，并保护细胞免受重击破坏。

含生物体遗传信息的 DNA 密集包装在核或拟核中，需要以高度受控方式解包以进行蛋白质生产。这一明显矛盾由自然界用严格层级包装方式解决。为研究生物分子组装体结构和相互作用，生物物理学家长期使用 SAXS。然而随着模型系统越来越复杂，SAXS 数据解释常受阻，特别是存在大异质性和缺乏可用分子特异性信息时。扫描 SAXS，特别是与可见光显微结合时，通过提供额外实空间约束应对这一挑战。由于扫描 SAXS 图样只在小体积局部平均，不再获得完整粉末平均。因此可测量 SAXS 图样的各向异性，提供进一步线索。当然，若相干衍射图样直接反演可行，衍射信号的间接建模可能完全过时。然而迄今这不能在 SAXS 典型达到的分辨率实现。除必须满足的相干和采样问题外，在较高动量转移和低信噪比水平反演数据比仅拟合衰减困难得多。最重要的是，基于模型的 SAXS 数据解释有意义，尽管只有一个二维投影可用。相反，单投影角获得的实空间二维投影电子密度信息，在没有三维层析(技术上常不可行)时在小尺度变得无用。

因此，我们认为扫描 SAXS 是生物细胞 X 射线显微术中不可或缺的工具，即使单个细胞(不考虑组织和生物材料)的首次 SAXS 研究直到 2012 年才发表[17,42]。两篇论文之一仅把 SAXS 作为叠层实验的补充以绕过严格过采样条件，寻找细菌拟核中 DNA 凝聚的结构线索[42]。选择耐辐射奇球菌作为有争议辐射损伤修复机制的模型系统[14,42,43]。细胞通过快速玻璃化随后冻干制备，发现 SAXS 信号服从 $q^(-nu)$ 幂律衰减， $nu approx 3.2$–3.7，取决于扫描。幂律衰减到噪声底的交叉可作为分辨率判据，观察于 $q = 0.188 "Å"^(-1)$。

同时，通过专门发展细胞扫描 SAXS 的实验研究了首批真核细胞。为此选择具有明显角蛋白 K8/K18 网络的 SW13 上皮细胞，以突出细胞骨架三个组分之一，见图15.4a–e。细胞在 SiRN 窗口上生长(这是细胞生长的优秀衬底且对 X 射线几乎透明)，随后化学固定、投入冷冻和冻干。这确保细胞材料与周围空气间高电子密度对比，促进起始阶段记录。然后用小束($140 times 110 "nm"^2$ 和 $200 times 125 "nm"^2$)和小步长(50–2000 nm)扫描 SAXS 成像细胞。为说明，X 射线暗场图像(每个位置所有散射积分并绘在 color scale)如图15.4b，细节图15.4d。示例衍射图样见图15.4c，更大放大见图15.4e。然后对信号方位积分得出一维 $I(q)$ 曲线，尽管探测样品体积小(束斑尺寸乘以样品厚度)，仍观察到明显衍射峰[17]。

盘基网柄菌衍射图中明显条纹基于把 SAXS 扫描中这些特征的环状出现与荧光显微观察到的典型收缩环比较，被解释为肌动-肌球蛋白收缩环中纤维束形成[16]。条纹调制基于简单纤维散射模型建模[16,32]。比较初始人间充质干细胞与分化干细胞的衍射图样强度和各向异性，表明干细胞细胞骨架有序度在分化过程中增加[26]。方位积分 SAXS 数据中的调制甚至可通过把定性模型变成拟合程序量化。因此可确定完整细胞中角蛋白束的堆积几何、纤维直径、中心距和束直径。结果与扫描电子显微术所得完全对应，但无需切片细胞[44]。

另一种高度有序的肌动蛋白状态，即内耳毛细胞静纤毛，在[45]中研究。这些细胞突起充当力传感器，通过把机械弯曲转化为神经元信号实现听觉。它们充满许多平行密集堆积的肌动蛋白丝。静纤毛被"盖章"到涂层 SiRN 窗口上，化学固定、肌动蛋白染色并冻干。扫描 SAXS 实验揭示静纤毛内极高有序性，但也有平移和取向结构的相当空间异质性。

这些早期研究在解释和信号水平证明成功后，下一步研究水化态化学固定和活细胞。有趣的是，观察到活细胞与化学固定细胞功率谱明显差异(见图15.5)，指出化学固定后既出现又破坏纳米结构[18]。该研究非常清楚说明 X 射线纳米成像相对其它成像方法的优势。迄今 X 射线成像是直接比较固定(或标记、染色)与未处理完整细胞的唯一方式，因为成像不需广泛样品制备。现在荧光显微术(化学固定是常规方法)已达到受影响长度尺度(见图15.4e 顶部轴)，结果因而特别重要。进一步研究中，对低温保存(即玻璃化)细胞进行扫描 SAXS[16]，在观察到损伤前提供更大剂量范围。衰减一维 SAXS 曲线幂律指数的直接比较表明，低温保存样品结果可在室温重现，但初级束需要衰减且曝光时间减少[46]。

在生物细胞扫描 SAXS 首次概念验证后，优化成像和分析能力变得重要。为此处理了光学、仪器和分析若干问题：(i) 焦点选择和焦斑大小对 SAXS 数据质量的影响；(ii) 使用连续运动和同步探测器读出的快速扫描；(iii) 基于原位光学显微术的对准程序和工具的改进；(iv) 优化像素探测器读出和控制软件[47];(v) 优化束流制备和抑制尾部散射，例如 KB 镜系统；(vi) 专门制造的半透明束流挡块[22]；以及(vii) 完成公开可用的通用扫描 SAXS 工具箱[48,49]。这样现在可基于经验数据描述符以快速自动方式计算结构可观测量。衍射图样半自动量化算法包括通过自动椭圆拟合分析各向异性参数[17]、分解为主成分[26]、自动幂律拟合[18,44,50,51]以及计算累积量[50]来描述细胞内不同感兴趣区域的方位平均结构因子。这样经验分析也可用于极大 数据集。同时，基于带自由拟合参数的纤维模型[16,44]或肌肉细胞肌节模型[49]的衍射图样模型分析也被使用。更系统研究不同样品制备方法(包括冻干、化学固定、冷冻水化和活态)对检测结构因子的影响。也研究辐射剂量效应，并通过包括探测束的叠层重建精确量化剂量[42]。若干研究中，在同一细胞上结合扫描 SAXS 和 CDI，包括 SAXS 与全息[51]以及 SAXS 与叠层成像[42,44,45]组合。

(尚)不能用扫描 SAXS 记录活细胞"电影"。因此为获得时间分辨信息，必须采用记录细胞"快照"的间接方法。图15.6例子中，通过可见光明场显微确定细胞分裂周期阶段，并用扫描 SAXS 记录这些细胞的核。因此可把 SAXS 信号及所导出的指数与细胞周期时间点联系(图15.6b)，导出 DNA 压实和去压实信息。

扫描 SAXS 中实空间和倒易空间分辨率的最佳选择值得特别考虑，必须针对手头特定应用找到折中。例如紧纳米焦点导致更高发散，也常产生明显束尾或条纹，容易损害 SAXS 图样低 $q$ 信号。若要防止这一点，束斑不能太小，通常在几微米范围而非几百纳米范围。图15.7和15.8显示心脏组织细胞微 SAXS 例子，干净记录低 $q$ 肌节衍射图样需要把实空间分辨率放松到微米范围。图15.7显示新生大鼠心脏组织细胞相应实空间图像仍可识别并与荧光显微照片关联，同时 SAXS 信号质量改善，使散射图样自动分解为主成分成为可能[26]。使用微 SAXS 方法和水化成年心肌细胞，确实可从单个细胞内选定区域观察到反映粗丝(肌球蛋白)和细丝(肌动蛋白)间丝间距的肌原纤维衍射信号，见图15.8。

#figfile("15.4", [纳米聚焦束扫描 SAXS。a 带角蛋白 K8/K18 的 SW13 细胞反灰度荧光显微图；红箭头指向特别密集的角蛋白束结构。b 相应 X 射线暗场概览图。c 与 b 中红框区域对应单幅 SAXS 图样合成图。d ROI(b 中红框)以更小步长记录的详细 X 射线暗场图。e 单幅二维衍射图样，通过信号各向异性清晰显示角蛋白束取向(左)和积分一维强度曲线(右)。段 1 和 5 与各向异性对齐并显示明显信号调制。f 肌肉诱导人间充质干细胞(hMSC)X 射线暗场扫描，以及 g 相应衍射图样各向异性分析，揭示细胞骨架组分网络的局部取向等。h(g)中标记区域单幅衍射图样。a–e 改编自[17],f–h 来自[26]], width: 96%)
#figfile("15.5", [a 化学固定水化细胞和 b 活细胞暗场图像。注意(b)中跳过若干扫描线以考虑此情形严重辐射损伤效应。c 一维径向强度对 $q$ 值绘图；注意活细胞数据(蓝)缩放 10 倍以更好可见。d 化学固定(黑)和活(蓝)细胞幂律指数。后者一致更大，指示纳米尺度变化。e 差信号；从活细胞数据减去固定细胞数据。因此小于 0 的值显示固定时出现的结构，大于 0 的值暗示被固定过程破坏的结构。经许可转载自[18]，美国物理学会版权所有(2014)], width: 90%)
#figfile("15.6", [a 真核细胞细胞和核分裂周期示意。b 从细胞分裂周期不同阶段细胞数据得到的 Porod 指数。指数向 3.8 增加与细胞生长时 DNA 去压实一致。随后下降与 DNA 复制时压实相关。DNA 压实状态的空间表示：c 暗场图像，d Porod 指数，e Porod 常数。有趣的是，Porod 指数在核和细胞质中相当均匀，指示结构异质性程度相似。相反，Porod 常数突出核中密集区域，推测为核仁。经许可转载自[46]，美国化学会版权所有(2016)], width: 90%)
#figfile("15.7", [微聚焦束扫描 SAXS。a, b 带标记肌动蛋白细胞骨架的冻干新生大鼠心脏组织细胞可见光荧光显微图。通过纤维传感器算法[52]识别最重要纤维，见(a)(黄线)，并对所有分割块计算平均取向角，块大小等于 SAXS 扫描步长，见(b)(红线)。c SAXS 扫描 X 射线暗场。d 每幅衍射图样 PCA 结果，黑线显示纤维取向。各向异性程度由无量纲序参量 $omega_"PA"$ 量化，详见[26,50]。e 按相对记录位置显示衍射图样的合成图。黑灰箭头显示主、次主成分轴方向。衍射图样可方位积分，见(e 插图)，指示局部结构因子，随后可用不同拟合模型(粉线)数学描述。比例尺：40 µm。来自[50]], width: 96%)
#figfile("15.8", [成年小鼠心肌细胞(CM)微 SAXS 结果。a 大鼠分离成年 CM(光学明场图像)。b 每扫描点记录衍射信号反映肌原纤维肌动-肌球蛋白结构。c 提取的肌动-肌球蛋白晶格 d 间距，d 通过自动拟合确定纤维取向。e 心脏不同生理条件和固定剂产生不同丝间周期。结构参数分布函数(直方图)由小提琴图反映。改编自[53]], width: 88%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.4 细胞的相干 X 射线成像]]
#text(size: 10.8pt, weight: "bold")[15.4.1 叠层成像]
扫描 SAXS 中，实空间分辨率由焦斑尺寸决定。相反，CDI 可通过反演过采样远场衍射图样解决相位问题达到低于焦斑的超分辨。这最初只在紧物体具有已知支撑、完全相干平面波照明的限制假设下实现[54,55]。对"紧物体"的限制由叠层 CDI(pCDI)解除，它使用紧探针和相邻扫描点照明间部分重叠来定相衍射图样[56–58]。利用可分离性约束定相，未知物体 $o$ 和未知探针 $p$ 都可重建[58]，使 pCDI 不仅适用于扩展样品，也适用于非理想化照明函数(探针)，包括部分相干[59]。叠层成像在生物细胞的首次应用在[14]对革兰氏阳性细菌耐辐射奇球菌展示[14]。冻干制备中投影质量密度图像重建相位分辨率低于 0.01 rad，半周期分辨率到 85 nm，在相对低注量 $6.6 times 10^7$ 光子/µm²。对同一细菌的后续研究用大幅改进光学和相位恢复扩展到三维层析成像[42,43]，见图15.9，以及低温固定细胞[32]。通过提供质量密度值，结果有助于长期关于细菌拟核 DNA 压实的争论[43]。[60]中用叠层层析成像疟疾感染红细胞。[61]中定量相位和振幅 pCDI 重建用于分割特征并定位小鼠胚胎成纤维细胞线粒体收缩位点。耐受比室温样品更高剂量因而提供更高分辨率的冷冻水化细胞在[62,63]中二维成像，并在[64]中由 X 射线纳米层析三维成像。与功能化 Fe 纳米颗粒的关联细胞叠层成像在[65]展示。

#figfile("15.9", [同时重建探针和物体的叠层重建。a 50 nm 线和间隔 Siemens 星测试图案相位图像，b 样品位置探针(聚焦束)复值场。c 沿传播探针光轴切割，指示 X 射线光学(Fresnel 波带片带上游聚焦)显著像散。结果表明即使像散探针，叠层成像也能产生忠实物体重建。d 耐辐射奇球菌层析重建。密集区域归因于富 DNA 细菌拟核，用相同装置在 6.2 keV 光子能量获得(cSAXS 束线，瑞士光源)。来自[42]], width: 90%)

#text(size: 10.8pt, weight: "bold")[15.4.2 全息]
原始 CDI 和叠层成像的缺点是：(i) 严格过采样和相干条件，(ii) 重建收敛相对慢，(iii) 大视场数据采集相当长(无缩小),(iv) 高辐射剂量。对生物细胞应用 CDI 和 pCDI 的主要问题实际上是水化态低对比，以及相应高辐射剂量和相关辐射损伤[66]。事实上，CDI 典型辐射剂量在 $10^7$–$10^9$ Gy 范围，需要低温条件以保证结构保存。理论剂量-分辨率曲线特征是已经很陡的代数增加，指数 $3 <= gamma <= 4$，如 Fraunhofer 远场衍射情形导出[66]。作为例子，CDI 应用于水化细菌细胞("湿"CDI)，证明约 30 nm 分辨率(本工作全称半周期)，但"代价"是 $10^8$ Gy [67]。

这些缺点可能通过全息 X 射线成像解决，采用高度相干发散锥照明和几何可调放大率，并提供更定向的相位信息编码。如[12]所示，X 射线波导可提供高分辨内联全息所需干净波前。虽然该方法尚未达到 pCDI 或 CDI 分辨率，但实验证明非常剂量高效。数值模拟也发现相对 CDI 的剂量优势[68]。此外，通过改变物体位置，容易放大和缩小，从而记录样品多个放大率。全息和叠层成像与扫描 SAXS 的组合研究分别发表于[51]和[42,44,45]。特别是全息允许在识别扫描 SAXS 感兴趣区域之前记录低剂量概览。图15.10说明细胞全息层析最新水平[69]。

到目前为止，最初相当 exotic 的细胞 CDI 领域已越来越成熟。然而即使已比全息更常见的叠层成像，也尚未传播到生物界(那里有许多显微形式可用)。相反，对生物材料和组织层析，它找到了令人信服的用途，为此全息方法已比叠层成像更广泛，见[70]对人神经元组织的最新应用。X 射线细胞成像一个非常有前景的应用是与其它显微方法结合，如下节所述。

#figfile("15.10", [用硫酸钡和四氧化锇标记的巨噬细胞全息层析重建。a 垂直于层析轴平面的虚拟切片。细胞及其内部对比颗粒、培养皿和包埋树脂可根据与电子密度成正比的灰度区分。b 与投影方向共面的虚拟切片。c 数据集三维渲染，显示钡颗粒(绿)和细胞体积(半透明蓝)。相位恢复基于 4 距离 CTF 方法。比例尺 5 µm。来自[69]], width: 90%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.5 关联显微术]]
关联 X 射线和光学显微术可能有助于克服扫描 SAXS X 射线数据分析中一些持续挑战，同时提供仅使用其中一种方法无法获得的信息。特别是关联光学荧光显微术可通过提供特异性标记生物分子的额外信息，帮助建立模型和约束参数。缺乏此类信息时，此前扫描 SAXS 生物细胞研究大多按经验、无模型数据分析，只有少数例外[16,44]。如第15.3节所示，即使没有散射模型，也可自动从衍射图样提取大量参数，例如总衍射强度(暗场)、微分相位对比、散射分布二阶矩、幂律指数或基于二维散射图样拟合或主成分分析(PCA)的各向异性参数[17,50]。通过检查衍射图样和实空间图，似乎可把某些位置衍射信号归因于细胞骨架丝状蛋白或核中 DNA 的存在。然而此类结论需要最高可能分辨率的光学荧光显微确认。有了这些信息，局部衍射图样可解释和分析，最终提供的 信息远比单独光学图像或 X 射线数据多。

[20]提出生物细胞和组织关联显微方法，结合全息 X 射线成像、X 射线扫描衍射和受激辐射损耗(STED)显微术作为超分辨光学荧光技术。三种成像模式都集成到 P10 束线(PETRAIII 储存环，DESY，汉堡)同一专用同步辐射纳米聚焦终端站 GINIX。用该装置，可在准同时方案中对细胞中标记和未标记生物分子组分成像，利用 X 射线显微和光学荧光的互补对比机制。这已对带荧光标记肌动蛋白细胞骨架的心脏组织细胞演示。三种模式显微图已被配准。发现各向异性衍射图样主方向在一定程度上与肌动蛋白纤维方向一致。此外，从全息记录重建的相位图中也可识别肌动蛋白丝束。我们预期此类关联显微方法提供的共定位约束将对先进衍射模型建立有工具性作用，以充分利用正在可获得的数据(图15.11)。

#figfile("15.11", [关联显微术。带标记肌动蛋白的新生心脏组织细胞，以三种不同模式成像。a STED 显微图。比例尺：5 µm。b X 射线相位重建。c 通过扫描 SAXS 获得细胞 X 射线暗场图。来自[20]], width: 82%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.6 从细胞到组织]]
对许多生物功能，重要的是整合从单细胞到整个器官尺度的结构方面。心脏收缩性作为最重要生理功能之一，是功能如何依赖复杂分子和细胞架构的完美例子。处理细胞形成功能组织方式的经典研究领域是组织学，结合精细切片与光学或电子显微术。虽然细胞构筑可二维成像，常规组织学缺乏全面探测三维组织结构的能力。此外，电子显微揭示的高分辨分子结构只能在非常小体积进行，且组织内结构变化。重要功能相关结构性质，例如心脏中肌原纤维取向的三维矢量场，不能由常规组织学适当评估。此外，心脏内不同区域显示内在肌节结构变化。例如心室壁附近肌动-肌球蛋白晶格间距可能与心脏外周边不同，如小鼠心脏观察[49]，见图15.12。使用扫描 SAXS 方法可探测心脏组织分子取向，通过衍射结合所需实空间分辨率与分子敏感性[49]。把它扩展到一系列切片，或作为替代扩展到 X 射线暗场层析[71]，可能探测肌原纤维整个三维组装。这样，在整个心脏长度尺度上映射分子结构和取向的多尺度挑战未来可能实现。

微聚焦同步辐射扫描小角和广角 X 射线散射(SAXS/WAXS)以及 X 射线荧光(XRF)也被用于[72]研究人脑组织组织学切片，特别是中脑和黑质。XRF 和扫描 SAXS/WAXS 都被证明可视化常规显微和组织学无法访问的组织性质。扫描 SAXS 提供髓鞘结构局部取向和有序性，WAXS 提供胆固醇微晶分布，XRF 提供过渡金属图谱。所有可观测量本质配准(对准)，因为在同一次扫描采集。过渡金属更一般元素分布已成为神经退行性疾病相关主题，例如帕金森病(PD)中铁分布和形态。 [72]中观察到 PD 与 CTR 患者间过渡金属浓度变化。XRF 分析显示 PD 组织相比对照铁量增加、铜量减少。PD 组织扫描也显示结晶胆固醇量增加。然而由于只有一个 PD 患者和一个对照的组织可用，[72]只能作为可行性证明。

#figfile("15.12", [小鼠心肌扫描 SAXS。a 组织学切片光学显微图。b X 射线暗场图像，即积分散射强度。c 从扫描衍射图样以全自动方式提取的多个散射参数：(左)来自肌动-肌球蛋白晶格(1, 1)反射的散射各向异性，(中)相应肌原纤维取向，(右)反射沿 $q_r$ 的平均位置，由结构因子 $I(q_r)$ 带背景模型的高斯拟合得到。比例尺：1 mm。来自[49]], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[15.7 展望：细胞的 FEL 研究]]
来自自由电子激光(FEL)的高度明亮脉冲 X 射线辐射的出现，开辟了在辐射损伤发生前用短飞秒(fs)脉冲高分辨成像的新路线[73–75]。超短脉冲不仅例如为泵浦-探测实验实现最高时间分辨率，也实现不受任何(布朗)运动影响的静态单脉冲成像。若结构在多重电离引起变化前由超快弹性散射记录，有望记录极高分辨的清晰静态图像，不受辐射损伤结构退化影响。这种所谓"衍射并摧毁"原理最初为 FEL 设想的单分子 CDI 创造，但也适用于胶体、病毒或(小)整个细胞。为此，[76]基于 FEL 脉冲(10–100 fs)与生物分子物质相互作用数值模拟，讨论超快 CDI 活细胞成像可行性。结论是 micron 尺寸细胞在注量 $10^11$–$10^12$ 光子/µm² 可达到亚纳米分辨率。对 mimivirus[77]和乳酸微杆菌小细菌[15]，单脉冲 CDI 迄今确已演示。然而分辨率低得多，细菌细胞为 37 nm(半周期)。

此外，对真核生物等大扩展物体的单 shot CDI 实践上受过采样限制、束流挡块诱导数据缺失问题[22]和缺乏先验信息(支撑)阻碍。下面图15.13 冻干细胞 FEL 实验很好说明。值得注意的是，当前像素探测器技术把硬 X 射线视场限制在约 $d approx 1$ µm，这对真核细胞过于严格。同时，FEL 细胞成像限于二维。通过随机采样投影序列 shot 的三维成像对相同颗粒可能，但多数细胞类型不行。细胞成像的序列实现并具有细胞高通量，仍会为给定细胞类型和状态提供有用二维视图分布。

由支撑/过采样约束得到的最大支撑截面 $d$ 如何增加?由于 $d = lambda z/(2p)$，其中 $p$ 探测器像素尺寸，$z$ 距离，$lambda$ 波长，对真核细胞增加波长似乎合理，这也增加散射强度。为此，冻干细胞单脉冲 CDI 实验也在水窗光谱范围进行，使用 FLASH 设施(DESY，汉堡)$lambda = 8$ nm 的 FEL 辐射。虽然信号和击中率足够(见图15.13)，若干限制条件阻碍重建：(1) 相干度不足：三次谐波全局相干度测定仅约 0.4 [78]。(2) 低 $q$ 数据不足：过大束流挡块和挡块支架造成缺失数据导致低频无约束。(3) 采样不足：贴壁细胞所需大视场仍与过采样条件不相容。从这次尝试和其它例子可学到，收集和分析 FEL 真核细胞数据的策略必须修订。

这一挑战的解决方案可能是基于结合两个独立结构分析范式的混合方法：成像和衍射。低中分辨投影电子密度应在实空间基于近场(全息)相位恢复评估，而高分辨(分子)傅里叶分量应通过衍射数据基于模型分析评估，放松反演限制条件。重要的是，通过全息(近场)成像——样品处于纳米聚焦 FEL 散焦位置——即使扩展物体(无支撑约束)也可从单 shot 数据重建。为此，使用温和约束的迭代算法可容易用于近场区，如相位非负性、单位振幅(纯相位物体)或稀疏性及其组合。这种混合方法可例如在 XFEL 的 MID 仪器实现，使用聚焦到 50 nm 的复合折射透镜系统。同时，除该成像模式所需高分辨 CCD 或 CMOS 探测器外，广角像素探测器可用于记录中央发散辐射锥外的远场散射强度，即覆盖对应低于 50 nm 尺度的傅里叶分量。图15.14 显示 FEL 全息实验草图。样品放在 CRL 焦平面后受控散焦位置 $z_1$。直接束穿过带孔像素探测器，到达大距离处高分辨探测器记录内联全息图。

#figfile("15.13", [细胞单脉冲 CDI 实验，使用 BL2/FLASH,DESY 的软 X 射线 FEL 辐射($lambda = 8$ nm)，实验参数如[78–80]报道。a 附着在多窗口 SiRN 阵列($576 times 100 times 100$ µm² 方形窗口)上冻干细胞示意，膜厚 100 nm。系统设计使给定微室单 shot 后其它带细胞微室保持完整。b 耐辐射奇球菌(上)和 SK8K18(人上皮)细胞(下)光学显微。c 聚焦束、多窗口样品架以及用于抑制三次谐波($lambda_"3rd" = 2.66$ nm)的薄箔装置，由 200 nm 自支撑 Pd 滤片实现，直接安装在 CCD 探测器前。为避免 CCD 探测器辐射损伤，束流挡块阻挡中央像素。d 耐辐射奇球菌和人上皮细胞 SK8K18 单脉冲衍射图样。放大显示此波长满足过采样准则。功率谱密度显示超过三个数量级动态范围，因而信号足够。然而束流挡块存在和缺乏紧支撑阻碍物体重建。来自 D.-D. Mai 等，未发表], width: 94%)
#figfile("15.14", [a 发散 FEL 束示意，以自然单位(瑞利长度 $z_R$、束腰 $w_0$)对 8 keV 光子能量计算，以及由 50 个铍复合折射透镜(CRL)聚焦($R = 50$ µm,$f = 94.6$ mm,$w_0 = 45.9$ nm)；参数适配 XFEL 的 MID 仪器。数据可两种方式记录：(i) 由像素探测器(AGIPD)在 10 m 距离记录单 shot 远场衍射图样，(ii) 样品在散焦位置由高分辨 sCMOS 探测器进行全息记录。b CRL 焦点后 $z_1 = 5$ mm 处束强度模拟，叠加细胞幻影。比例尺 2.5 µm。c 10 m 距离模拟全息图。比例尺 1 mm], width: 94%)

#refhead()
#refs-list(
 [1. de Jonge, M.D., Vogt, S.: Hard X-ray fluorescence tomography—an emerging tool for structural visualization. Curr. Opin. Struct. Biol. *20*(5), 606–614 (2010)],
 [2. Schmahl, G., Rudolph, D., Niemann, B., Christ, O.: X-ray microscopy of biological specimens with a zone plate microscope. Ann. NY Acad. Sci. *342*(1), 368–386 (1980)],
 [3. Jacobsen, C., Kenney, J., Kirz, J., Rosser, R., Cinotti, F., Rarback, H., Pine, J.: Quantitative imaging and microanalysis with a scanning soft X-ray microscope. Phys. Med. Biol *32*(4), 431 (1987)],
 [4. Larabell, C.A., Nugent, K.A.: Imaging cellular architecture with X-rays. Curr. Opin. Struct. Biol. *20*(5), 623–631 (2010)],
 [5. Schneider, G., Guttmann, P., Heim, S., Rehbein, S., Mueller, F., Nagashima, K., Heymann, J.B., Müller, W.G., McNally, J.G.: Three-dimensional cellular ultrastructure resolved by X-ray microscopy. Nat. Meth. *7*(12), 985 (2010)],
 [6. Lichtenegger, H., Müller, M., Paris, O., Riekel, C., Fratzl, P.: Imaging of the helical arrangement of cellulose fibrils in wood by synchrotron X-ray microdiffraction. J. Appl. Cryst. *32*(6), 1127–1133 (1999)],
 [7. Rinnerthaler, S., Roschger, P., Jakob, H., Nader, A., Klaushofer, K., Fratzl, P.: Scanning small angle X-ray scattering analysis of human bone sections. Calcified Tissue Int. *64*(5), 422–429 (1999)],
 [8. Bunk, O., Bech, M., Jensen, T., Feidenhans, R., Binderup, T., Menzel, A., Pfeiffer, F.: Multimodal X-ray scatter imaging. New. J. Phys. *11*(12), 123016 (2009)],
 [9. Attwood, D., Sakdinawat, A.: X-rays and Extreme Ultraviolet Radiation: Principles and Applications. Cambridge University Press (2017)],
 [10. Stangl, J., Mocuta, C., Chamard, V., Carbone, D.: Nanobeam X-ray Scattering: Probing Matter at the Nanoscale. Wiley (2013)],
 [11. Hémonnot, C.Y.J., Köster, S.: Imaging of biological materials and cells by X-ray scattering and diffraction. ACS Nano *11*(9), 8542–8559 (2017)],
 [12. Bartels, M., Krenkel, M., Haber, J., Wilke, R., Salditt, T.: X-ray holographic imaging of hydrated biological cells in solution. Phys. Rev. Lett. *114*(4), 048103 (2015)],
 [13. Giewekemeyer, K., Neubauer, H., Kalbfleisch, S., Krüger, S.P., Salditt, T.: Holographic and diffractive X-ray imaging using waveguides as quasi-point sources. New J. Phys. *12*(3), 035008 (2010)],
 [14. Giewekemeyer, K., Thibault, P., Kalbfleisch, S., Beerlink, A., Kewish, C., Dierolf, M., Pfeiffer, F., Salditt, T.: Quantitative biological imaging by ptychographic X-ray diffraction microscopy. Proc. Natl. Acad. Sci. U.S.A. *107*, 529 (2010)],
 [15. Kimura, T., Joti, Y., Shibuya, A., Song, C., Kim, S., Tono, K., Yabashi, M., Tamakoshi, M., Moriya, T., Oshima, T., et al.: Imaging live cell in micro-liquid enclosure by X-ray laser diffraction. Nat. Commun. *5*, 3052 (2014)],
 [16. Priebe, M., Bernhardt, M., Blum, C., Tarantola, M., Bodenschatz, E., Salditt, T.: Scanning X-ray nanodiffraction on dictyostelium discoideum. Biophys. J. *107*(11), 2662–2673 (2014)],
 [17. Weinhausen, B., Nolting, J.F., Olendrowitz, C., Langfahl-Klabes, J., Reynolds, M., Salditt, T., Köster, S.: X-ray nano-diffraction on cytoskeletal networks. New J. Phys. *14*(8), 085013 (2012)],
 [18. Weinhausen, B., Saldanha, O., Wilke, R.N., Dammann, C., Priebe, M., Burghammer, M., Sprung, M., Köster, S.: Scanning X-ray nanodiffraction on living eukaryotic cells in microfluidic environments. Phys. Rev. Lett. *112*(8), 088102 (2014)],
 [19. Salditt, T., Osterhoff, M., Krenkel, M., Wilke, R.N., Priebe, M., Bartels, M., Kalbfleisch, S., Sprung, M.: Compound focusing mirror and X-ray waveguide optics for coherent imaging and nano-diffraction. J. Synchrotron Radiat. *22*(4), 867–878 (2015)],
 [20. Bernhardt, M., Nicolas, J.D., Osterhoff, M., Mittelstädt, H., Reuss, M., Harke, B., Wittmeier, A., Sprung, M., Köster, S., Salditt, T.: Correlative microscopy approach for biology using X-ray holography, X-ray scanning diffraction and STED microscopy. Nat. Commun. 3641 (2018)],
 [21. Giewekemeyer, K., Wilke, R.N., Osterhoff, M., Bartels, M., Kalbfleisch, S., Salditt, T.: Versatility of a hard X-ray Kirkpatrick-Baez focus characterized by ptychography. J. Synchr. Radiat. *20*(3), 490–497 (2013)],
 [22. Wilke, R., Vassholz, M., Salditt, T.: Semi-transparent central stop in high-resolution X-ray ptychography using Kirkpatrick-Baez focusing. Acta Cryst. A *69*(5), 490–497 (2013)],
 [23. Wilke, R., Wallentin, J., Osterhoff, M., Pennicard, D., Zozulya, A., Sprung, M., Salditt, T.: High-flux ptychographic imaging using the new 55 µm-pixel detector lambda based on the Medipix3 readout chip. Acta Cryst. A *70*(6), 552–562 (2014)],
 [24. Osterhoff, M., Salditt, T.: Coherence filtering of x-ray waveguides: analytical and numerical approach. New J. Phys. *13*(10), 103026 (2011)],
 [25. Weinhausen, B., Köster, S.: Microfluidic devices for x-ray studies on hydrated cells. Lab Chip (2013)],
 [26. Bernhardt, M., Priebe, M., Osterhoff, M., Wollnik, C., Diaz, A., Salditt, T., Rehfeldt, F.: X-ray micro- and nanodiffraction imaging on human mesenchymal stem cells and differentiated cells. Biophys. J. *110*(3), 680–690 (2016)],
 [27. Ghazal, A., Lafleur, J.P., Mortensen, K., Kutter, J.P., Arleth, L., Jensen, G.V.: Recent advances in x-ray compatible microfluidics for applications in soft materials and life sciences. Lab Chip *16*(22), 4263–4295 (2016)],
 [28. Köster, S., Pfohl, T.: X-ray studies of biological matter in microfluidic environments. Mod. Phys. Lett B *26*(26), 1230018 (2012)],
 [29. Bernhardt, M.: X-ray micro- and nano-diffraction imaging on human mesenchymal stem cells and differentiated cells. Ph.D. thesis, Georg-August-Universität Göttingen (2017)],
 [30. Hemonnot, C.: Investigating cellular nanoscale with x-rays. Ph.D. thesis, Georg-August-Universität Göttingen (2016)],
 [31. Nicolas, J.D.: Multiscale x-ray analysis of biological cells and tissues by scanning diffraction and coherent imaging. Ph.D. thesis, Georg-August-Universität Göttingen (2018)],
 [32. Priebe, M.: Scanning x-ray nanodiffraction on dictyostelium discoideum. Ph.D. thesis, Georg-August-Universität Göttingen (2015)],
 [33. Weinhausen, B.: Scanning x-ray nano-diffraction on eukaryotic cells: from freeze-dried to living cells. Ph.D. thesis, Georg-August-Universität Göttingen (2013)],
 [34. Denz, M., Brehm, G., Hémonnot, C.Y.J., Spears, H., Wittmeier, A., Cassini, C., Saldanha, O., Perego, E., Diaz, A., Burghammer, M., Köster, S.: Cyclic olefin copolymer as an x-ray compatible material for microfluidic devices. Lab Chip *18*(1), 171–178 (2018)],
 [35. Priebe, M., Kalbfleisch, S., Tolkiehn, M., Köster, S., Abel, B., Davies, R., Salditt, T.: Orientation of biomolecular assemblies in a microfluidic jet. New J. Phys. *12*(4), 043056 (2010)],
 [36. Lincoln, B., Wottawah, F., Schinkinger, S., Ebert, S., Guck, J.: High-throughput rheological measurements with an optical stretcher. Meth. Cell Biol. *83*, 397–423 (2007)],
 [37. Nicolas, J.D., Hagemann, J., Sprung, M., Salditt, T.: The optical stretcher as a tool for single-particle x-ray imaging and diffraction. J. Synchrotron Radiat. *25*(4) (2018)],
 [38. DePonte, D., Weierstall, U., Schmidt, K., Warner, J., Starodub, D., Spence, J., Doak, R.: Gas dynamic virtual nozzle for generation of microscopic droplet streams. J. Phys. D: Appl. Phys. *41*(19), 195505 (2008)],
 [39. Chavas, L., Gumprecht, L., Chapman, H.: Possibilities for serial femtosecond crystallography sample delivery at future light sources. Struct. Dynam. *2*(4), 041709 (2015)],
 [40. Kirian, R., Awel, S., Eckerskorn, N., Fleckenstein, H., Wiedorn, M., Adriano, L., Bajt, S., Barthelmess, M., Bean, R., Beyerlein, K., et al.: Simple convergent-nozzle aerosol injector for single-particle diffractive imaging with x-ray free-electron lasers. Struct. Dynam. *2*(4), 041717 (2015)],
 [41. Guck, J., Ananthakrishnan, R., Mahmood, H., Moon, T.J., Cunningham, C.C., Käs, J.: The optical stretcher: a novel laser tool to micromanipulate cells. Biophys. J. *81*(2), 767–784 (2001)],
 [42. Wilke, R., Priebe, M., Bartels, M., Giewekemeyer, K., Diaz, A., Karvinen, P., Salditt, T.: Hard x-ray imaging of bacterial cells: nano-diffraction and ptychographic reconstruction. Opt. Express *20*(17), 19232–19254 (2012)],
 [43. Wilke, R.: Coherent x-ray diffractive imaging on the single-cell-level of microbial samples: ptychography, tomography, nano-diffraction and waveguide-imaging. Ph.D. thesis, Georg-August-Universität Göttingen (2014)],
 [44. Hemonnot, C.Y., Reinhardt, J., Saldanha, O., Patommel, J., Graceffa, R., Weinhausen, B., Burghammer, M., Schroer, C.G., Köster, S.: X-rays reveal the internal structure of keratin bundles in whole cells. ACS Nano *10*(3), 3553–3561 (2016)],
 [45. Piazza, V., Weinhausen, B., Diaz, A., Dammann, C., Maurer, C., Reynolds, M., Burghammer, M., Köster, S.: Revealing the structure of stereociliary actin by x-ray nanoimaging. ACS Nano *8*(12), 12228–12237 (2014)],
 [46. Hémonnot, C.Y.J., Ranke, C., Saldanha, O., Graceffa, R., Hagemann, J., Köster, S.: Following DNA compaction during the cell cycle by x-ray nanodiffraction. ACS Nano *10*(12), 10661–10670 (2016)],
 [47. Osterhoff, M.: DADA—a web-based 2D detector analysis tool. J. Phys. Conf. Ser. *849*, 012059 (2017) (IOP Publishing)],
 [48. https://irpgoe.github.io/nanodiffraction/],
 [49. Nicolas, J.D., Bernhardt, M., Markus, A., Alves, F., Burghammer, M., Salditt, T.: Scanning x-ray diffraction on cardiac tissue: automatized data analysis and processing. J. Synchrotron Rad. *24*(6), 1163–1172 (2017)],
 [50. Bernhardt, M., Nicolas, J.D., Eckermann, M., Eltzner, B., Rehfeldt, F., Salditt, T.: Anisotropic x-ray scattering and orientation fields in cardiac tissue cells. New J. Phys. *19*(1), 013012 (2017)],
 [51. Nicolas, J.D., Bernhardt, M., Krenkel, M., Richter, C., Luther, S., Salditt, T.: Combined scanning x-ray diffraction and holographic imaging of cardiomyocytes. J. Appl. Cryst. *50*(2), 612–620 (2017)],
 [52. Eltzner, B., Wollnik, C., Gottschlich, C., Huckemann, S., Rehfeldt, F.: The filament sensor for near real-time detection of cytoskeletal fiber structures. PLoS ONE *10*(5), e0126346 (2015)],
 [53. Nicolas, J.D., Bernhardt, M., Schlick, S.F., Tiburcy, M., Zimmermann, W.H., Khan, A., Markus, A., Alves, F., Toischer, K., Salditt, T.: X-ray diffraction imaging of cardiac cells and tissue. Prog. Biophys. Mol. Biol. (2018)],
 [54. Chapman, H.N., Barty, A., Marchesini, S., Noy, A., Hau-Riege, S.P., Cui, C., Howells, M.R., Rosen, R., He, H., Spence, J.C., et al.: High-resolution ab initio three-dimensional x-ray diffraction microscopy. JOSA A *23*(5), 1179–1200 (2006)],
 [55. Miao, J., Charalambous, P., Kirz, J., Sayre, D.: Extending the methodology of x-ray crystallography to allow imaging of micrometre-sized non-crystalline specimens. Nature *400*(6742), 342 (1999)],
 [56. Rodenburg, J., Hurst, A., Cullis, A., Dobson, B., Pfeiffer, F., Bunk, O., David, C., Jefimovs, K., Johnson, I.: Hard-x-ray lensless imaging of extended objects. Phys. Rev. Lett. *98*(3), 034801 (2007)],
 [57. Rodenburg, J.M.: Ptychography and related diffractive imaging methods. Adv. Imag. Electr. Phys. *150*, 87–184 (2008)],
 [58. Thibault, P., Dierolf, M., Menzel, A., Bunk, O., David, C., Pfeiffer, F.: High-resolution scanning x-ray diffraction microscopy. Science *321*(5887), 379–382 (2008)],
 [59. Thibault, P., Menzel, A.: Reconstructing state mixtures from diffraction measurements. Nature *494*(7435), 68 (2013)],
 [60. Jones, M.W., Van Riessen, G.A., Abbey, B., Putkunz, C.T., Junker, M.D., Balaur, E., Vine, D.J., McNulty, I., Chen, B., Arhatari, B.D., et al.: Whole-cell phase contrast imaging at the nanoscale using Fresnel coherent diffractive imaging tomography. Sci. Rep. *3*, 2288 (2013)],
 [61. Jones, M.W., Elgass, K., Junker, M.D., Luu, M.B., Ryan, M.T., Peele, A.G., Van Riessen, G.A.: Mapping biological composition through quantitative phase and absorption x-ray ptychography. Sci. Rep. *4*, 6796 (2014)],
 [62. Deng, J., Vine, D.J., Chen, S., Nashed, Y.S., Jin, Q., Phillips, N.W., Peterka, T., Ross, R., Vogt, S., Jacobsen, C.J.: Simultaneous cryo x-ray ptychographic and fluorescence microscopy of green algae. Proc. Natl. Acad. Sci. U.S.A. 201413003 (2015)],
 [63. Lima, E., Diaz, A., Guizar-Sicairos, M., Gorelick, S., Pernot, P., Schleier, T., Menzel, A.: Cryo-scanning x-ray diffraction microscopy of frozen-hydrated yeast. J. Microsc. *249*(1), 1–7 (2013)],
 [64. Diaz, A., Malkova, B., Holler, M., Guizar-Sicairos, M., Lima, E., Panneels, V., Pigino, G., Bittermann, A.G., Wettstein, L., Tomizaki, T., et al.: Three-dimensional mass density mapping of cellular ultrastructure by ptychographic x-ray nanotomography. J. Struct. Biol. *192*(3), 461–469 (2015)],
 [65. Gallagher-Jones, M., Dias, C.S.B., Pryor, A., Bouchmella, K., Zhao, L., Lo, Y.H., Cardoso, M.B., Shapiro, D., Rodriguez, J., Miao, J.: Correlative cellular ptychography with functionalized nanoparticles at the Fe L-edge. Sci. Rep. *7*(1), 4757 (2017)],
 [66. Howells, M.R., Beetz, T., Chapman, H.N., Cui, C., Holton, J., Jacobsen, C., Kirz, J., Lima, E., Marchesini, S., Miao, H., et al.: An assessment of the resolution limitation due to radiation-damage in x-ray diffraction microscopy. J. Electron Spectrosc. *170*(1–3), 4–12 (2009)],
 [67. Nam, D., Park, J., Gallagher-Jones, M., Kim, S., Kim, S., Kohmura, Y., Naitow, H., Kunishima, N., Yoshida, T., Ishikawa, T., et al.: Imaging fully hydrated whole cells by coherent x-ray diffraction microscopy. Phys. Rev. Lett. *110*(9), 098103 (2013)],
 [68. Hagemann, J., Salditt, T.: The fluence-resolution relationship in holographic and coherent diffractive imaging. J. Appl. Cryst. *50*(2), 531–538 (2017)],
 [69. Krenkel, M., Toepperwien, M., Alves, F., Salditt, T.: Three-dimensional single-cell imaging with x-ray waveguides in the holographic regime. Acta Cryst. A *73*(4), 282–292 (2017)],
 [70. Töpperwien, M., van der Meer, F., Stadelmann, C., Salditt, T.: Three-dimensional virtual histology of human cerebellum by x-ray phase-contrast tomography. Proc. Natl. Acad. Sci. U.S.A. 201801678 (2018)],
 [71. Liebi, M., Georgiadis, M., Menzel, A., Schneider, P., Kohlbrecher, J., Bunk, O., Guizar-Sicairos, M.: Nanostructure surveys of macroscopic specimens by small-angle scattering tensor tomography. Nature *527*(7578), 349–352 (2015)],
 [72. Carboni, E., Nicolas, J.D., Töpperwien, M., Stadelmann-Nessler, C., Lingor, P., Salditt, T.: Imaging of neuronal tissues by x-ray diffraction and x-ray fluorescence microscopy: evaluation of contrast and biomarkers for neurodegenerative diseases. Biomed. Opt. Express *8*(10), 4331 (2017)],
 [73. Chapman, H.N., Fromme, P., Barty, A., White, T.A., Kirian, R.A., Aquila, A., Hunter, M.S., Schulz, J., DePonte, D.P., Weierstall, U., et al.: Femtosecond x-ray protein nanocrystallography. Nature *470*(7332), 73 (2011)],
 [74. Gaffney, K., Chapman, H.: Imaging atomic structure and dynamics with ultrafast x-ray scattering. Science *316*(5830), 1444–1448 (2007)],
 [75. Neutze, R., Wouts, R., van der Spoel, D., Weckert, E., Hajdu, J.: Potential for biomolecular imaging with femtosecond x-ray pulses. Nature *406*(6797), 752 (2000)],
 [76. Bergh, M., Huldt, G., Timneanu, N., Maia, F.R., Hajdu, J.: Feasibility of imaging living cells at subnanometer resolutions by ultrafast x-ray diffraction. Q. Rev. Biophys. *41*(3–4), 181–204 (2008)],
 [77. Seibert, M.M., Ekeberg, T., Maia, F.R., Svenda, M., Andreasson, J., Jönsson, O., Odić, D., Iwan, B., Rocker, A., Westphal, D., et al.: Single mimivirus particles intercepted and imaged with an x-ray laser. Nature *470*(7332), 78 (2011)],
 [78. Mai, D., Hallmann, J., Reusch, T., Osterhoff, M., Düsterer, S., Treusch, R., Singer, A., Beckers, M., Gorniak, T., Senkbeil, T., et al.: Single pulse coherence measurements in the water window at the free-electron laser FLASH. Opt. Express *21*(11), 13005–13017 (2013)],
 [79. Dronyak, R., Gulden, J., Yefanov, O., Singer, A., Gorniak, T., Senkbeil, T., Meijer, J.M., Al-Shemmary, A., Hallmann, J., Mai, D., et al.: Dynamics of colloidal crystals studied by pump-probe experiments at FLASH. Phys. Rev. B *86*(6), 064303 (2012)],
 [80. Singer, A., Sorgenfrei, F., Mancuso, A., Gerasimova, N., Yefanov, O., Gulden, J., Gorniak, T., Senkbeil, T., Sakdinawat, A., Liu, Y., et al.: Spatial and temporal coherence properties of single free-electron laser pulses. Opt. Express *20*(16), 17480–17495 (2012)],
)
]
