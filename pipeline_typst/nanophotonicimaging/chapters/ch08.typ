#import "../template.typ": *
#chapter(8, "金属诱导能量转移成像")[
#chap-author[Alexey I. Chizhik、Jörg Enderlein]
#chap-affil[德国格廷根大学第三物理研究所——生物物理，Friedrich-Hund-Platz 1，37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.8pt)
  *摘要*　过去二十年，超分辨显微术取得巨大发展，为荧光显微术在生命科学中的应用开辟了新前景。突破光衍射极限的空间分辨率使人们能观察许多常规荧光显微镜无法分辨的生物结构。然而，尽管近期超分辨荧光显微技术已把横向分辨率压到几十纳米，低得多的轴向分辨率仍是需要 $z$ 切片样品应用的关键限制因素。本章介绍新近发展的荧光成像方法——金属诱导能量转移（MIET），它把前所未有的纳米分辨率与技术简单性结合，使生命科学研究人员能用标准显微镜使用。我们讨论该方法基本原理、理论背景及其在各种亚细胞结构成像中的应用。\
  *PACS 主题分类*：87.64.M- · 73.20.Mf
]

= 引言

荧光成像是研究生物系统最常用技术之一，其主要优点包括：(i) 可实时观察活样品；(ii) 技术简单，广大生命科学研究者可用；(iii) 特异性标记可直接可视化亚细胞结构。但光的波动性限制常规荧光显微镜的空间分辨率，即无法分辨小于衍射极限的结构。在可见光谱范围，这对应沿光轴（$z$ 轴）约半微米、$x y$ 平面约四分之一微米的空间分辨率。过去二十年超分辨显微术领域发展迅猛，为荧光显微术在生物成像中的应用带来新进展。但现有方法要么技术具挑战、需要接近活细胞成像耐受极限的高激发光强，要么较慢、需要专用标记与环境条件，不总兼容活细胞显微术。此外，多数方法有共同问题：轴向分辨率比横向分辨率差约一个数量级。

本章介绍一种基于荧光的新方法，称为金属诱导能量转移（MIET），它基于光激发供体分子向薄金属膜的能量转移，可实现低至 1 nm 精度的荧光团轴向定位，远超光学显微衍射极限，并超过所有已知光基轴向分辨率增强技术的精度。其关键优点之一是不需对常规荧光寿命成像显微镜（FLIM）作任何硬件修改，从而保持完整横向分辨率；技术简单且兼容活细胞成像，使其适用于广泛研究。

本章部分内容与近期讨论 MIET 成像各方面的综述 [1, 2] 重叠。但与聚焦具体点（如用 MIET 作单分子成像或与其他高分辨轴向定位方法比较）的文献不同，本章为读者提供 MIET 基本原理及其生物成像潜力的一般概述。

= 基本原理与理论

Edward Purcell 于 1946 年预测 [3]：把荧光分子放在金属附近会猝灭其荧光发射并缩短激发态寿命。从物理角度看，该现象机制类似 FRET [4]：激发分子能量通过电磁耦合转移为金属等离激元，能量在其中耗散或再辐射为光。这种荧光团—金属相互作用在 1970–1980 年代被广泛研究 [5]，并基于半经典量子光学发展出定量理论 [6, 7]。实验测量与理论预测达到极好的定量一致（图 8.1）。

由于能量转移速率取决于分子到金属层的距离，荧光寿命可直接转换为距离值（图 8.2）。转换成功的理论基础是对 MIET 的完美定量理解 [8]。须强调，分子向金属的能量转移由分子近场与金属相互作用主导，因而是彻底的近场效应，类似 FRET。但由于作为受体的金属膜是平面几何，能量转移效率的距离依赖远弱于距离六次方，从而在表面上方 0 至约 250 nm 尺寸范围内给出寿命与距离的单调关系。

MIET 测量评估可通过建模金属表面上方发射体的发射性质完成。所建模情形几何如图 8.2。

#figfile("8.1", [计算所得荧光团寿命对其在金属膜上方高度的依赖。曲线按发射波长 650 nm、沉积在玻璃衬底上的 20 nm 厚金膜计算。], width: 82%)

#figfile("8.2", [MIET 样品几何：荧光团置于玻璃上沉积的薄金属膜上方。从玻璃侧用高数值孔径物镜探测荧光；荧光激发也由同一透镜完成。图中电偶极发射体距金属膜 $z$，其取向由偶极轴与光轴（竖直轴）间夹角 $beta$ 描述；辐射进入玻璃的角分布绘为红线，是角度 $theta$ 的函数；图中还标出玻璃与水之间全内反射临界角 $theta_"cr"$。], width: 82%)

考虑取向角为 $(alpha, beta)$ 的单分子发射，其中 $beta$ 为相对竖直轴的倾角，$alpha$ 为绕该轴的角。假设分子为电偶极发射体，则其向方向 $(theta, phi)$ 发射的电场振幅由一般公式给出：

#eqn("8.1")[$ bold(E)_"em" = hat(bold(e))_p [A_perp^c cos beta + A_parallel^c sin beta cos(phi - alpha)] + hat(bold(e))_s A_parallel^s sin beta sin(phi - alpha), $]

#noind[其中各 $A$ 是发射角 $theta$ 的函数，而非 $alpha$、$beta$ 或 $phi$ 的函数。将偶极发射电场展开为平面波叠加，并用菲涅耳关系追踪各平面波分量穿过平面结构，可标准地得到显式表达式，详见 [9–12]。注意这些函数也依赖波长。知道向给定方向 $(theta, phi)$ 的发射电场振幅后，可导出总发射功率：]

#eqn("8.2")[$ S_"total" (beta, alpha) prop B_perp cos^2 beta + B_parallel sin^2 beta, $]

#noind[权重因子 $B_(perp,parallel)$ 也计入金属层内发射能量的吸收，计算详见 [9]。知道总发射功率 $S_"total"$ 后，可计算分子寿命：]

#eqn("8.3")[$ tau/tau_0 = S_0/(Phi S_"total" + 1 - Phi), $]

#noind[其中 $S_0$ 为发射体在自由空间（样品空间）的总发射功率，$Phi$ 为量子产额，$tau_0$ 为发射体自由空间激发态寿命。计算寿命—距离曲线时，须对所有可能分子取向取平均（假设样品中无优先分子取向），并对发射体发射谱取平均（以自由空间发射谱为权重函数）。]

实验上需要一台能作荧光寿命成像的标准扫描共聚焦显微镜（图 8.3），即配备脉冲激发激光与单光子雪崩二极管。MIET 成像唯一额外要求是在衬底上镀半透明金属膜，通常 10–15 nm。金作为镀层材料兼具对活细胞无毒、不氧化以及相对其他金属高透明等关键性质。

#figfile("8.3", [MIET 成像实验装置示意。], width: 80%)

= MIET-GUI 软件

我们开发了基于 Matlab 的 MIET-GUI 用于分析测量数据。MIET-GUI 是图形用户界面，设计用于各类数据评估，例如把原始 FLIM 数据转换为 MIET 图像。软件可从 www.joerg-enderlein.de/MIET/MIETGUI.zip 下载。MIET-GUI 接受 PicoQuant GmbH（柏林）FLIM 硬件 HydraHarp 生成的 .ht3 与 .ptu 文件，由此计算每像素寿命与强度、椭圆感兴趣区（ROI），或扫描激发光在单个偶极发射体上产生的图样。这些寿命通过 MIET 寿命—高度校准曲线转换为高度信息（图 8.4）。

第一步用户须选择一般评估类型：逐像素，或更精细的 ROI/图样技术。逐像素模式中，对光子数超过 25 的每个像素组装时间相关单光子计数（TCSPC）直方图。直方图形状可描述为陡峭上升、峰值后指数衰变。通过设截止点使曲线之后纯指数，并计算该截止后光子平均到达时间，得到该像素寿命。ROI 模式中，用户指定认为属于相同寿命分子的椭圆感兴趣区；ROI 内所有像素光子汇入单个直方图，比单像素直方图更不易受噪声问题影响，因此可用单或多指数衰变曲线拟合，求 ROI 中分子寿命。最精细模式是图样匹配模式：用户指定激发光参数，如波长、激光偏振模式、物镜数值孔径及物镜离焦；由这些参数可计算扫描激发光束在不同角取向分子上产生的图样。随后把对 TCSPC 数据时间积分得到的强度图像与模拟图样拟合，以确定每个单偶极发射体的位置与取向。分配给某分子图样的所有像素光子归入单个直方图，按 ROI 模式拟合。

第二步把寿命信息转换为高度信息。用户须指定发射波长、发射体量子产额与激发态寿命，以及样品中所有材料的厚度和复折射率（如镀金属玻璃盖玻片、缓冲液等）。如上所述，这些数据可用于计算观测寿命随偶极子在界面上方高度及其与光轴夹角的变化。逐像素评估模式中粒子取向未知，故假设随机取向并据此计算校准曲线；图样匹配模式中粒子取向已知，用正确曲线评估。若荧光探针发射谱已知，可计算能通过滤光片的所有波长对应校准曲线，并按谱平均。复杂之处在于寿命—高度曲线会振荡，即某些寿命值不能唯一对应高度值。解决该问题第一种可能是把校准曲线截到最大唯一值，并把所有更长寿命在高度图中标为“非数”；若先验知道样品状态不存在大于校准曲线第一峰对应值的高度，则可把曲线截到该峰。由此获得的高度信息可可视化或用于进一步分析。

#figfile("8.4", [用于分析原始数据的 Matlab 版 MIET-GUI 软件界面。], width: 86%)

= 用于生物成像的金属诱导能量转移

MIET 用于活细胞成像的适用性首先通过以纳米精度绘制活细胞基底膜得到展示 [13]。以空前分辨率知道精确的细胞—衬底距离随时间与位置的变化，为量化细胞黏附与动力学提供新手段，这对深入理解细胞分化、肿瘤转移与细胞迁移等基本生物过程十分必要。

作为生物模型系统，选择三种贴壁细胞系：MDA-MB-231 人乳腺腺癌细胞与 A549 人肺癌细胞（能在体内模型形成转移），以及来自犬肾组织的 MDCK-II 良性上皮细胞系。有趣的是，观察到正常上皮细胞与癌细胞系之间细胞—界面距离显著不同。

图 8.5a、b 显示用于获得基底细胞膜三维重建的测量强度与寿命图像。由于荧光强度变化不仅取决于金属诱导猝灭，还取决于标记均匀性，故只用寿命信息重建基底膜三维图；另一方面，用强度分布区分膜荧光与背景。仅有寿命图像难以识别无细胞区域，因为低信噪比下寿命值会极度分散。图 8.5c 给出把寿命图重算为三维高度剖面的结果。

#figfile("8.5", [用标准共聚焦显微镜同时采集的生长在镀金玻璃衬底上的活 MDA-MB-231 细胞基底膜荧光强度（a）与寿命（b）图像；c：基底细胞膜三维重建，三维剖面由荧光寿命图像（b）计算。], width: 86%)

MIET 成像所用共聚焦显微镜相对较快的扫描速度可监测动态过程。图 8.6 显示 MDCK-II 细胞的铺展行为。一般贴壁细胞铺展过程分三个不同时间阶段：第一阶段以黏附分子与细胞外基质分子间初始键形成为特征；该系链过程之后是第二阶段，包括初始细胞铺展，由肌动蛋白聚合驱动，后者通过从折叠区域储库拉出膜迫使细胞表面积增加；第三阶段包括从内部储存膜缓冲池招募额外质膜并延伸片状伪足以占据更大面积。

#figfile("8.6", [以 5 min 时间间隔记录的延时 MIET 图像，显示细胞（MDCK-II）在金上铺展的后期阶段。细胞远离中心形成紧密附着的突起/片状伪足；随时间占据更大面积并更贴近表面。颜色越深表示细胞—衬底距离越小。后期（k–n）首次形成具有低细胞—衬底距离的片状伪足。], width: 88%)

记录图像的轴向分辨率可通过计算细胞—衬底距离标准差确定。分辨率取决于光子率，对典型测量荧光强度在 2–4 nm 间变化，并可通过增加探测光子数进一步提高到 1 nm。

MIET 空前的轴向分辨率使我们能监测上皮 NMuMG 细胞在上皮—间充质转化生物过程中的细胞—衬底距离（图 8.7）[14]。EMT 使上皮细胞增强迁移与侵袭行为，在胚胎发生、纤维化、伤口愈合和转移中起关键作用。在上皮向间充质表型转化的多种生化变化中，细胞间及细胞—衬底接触处细胞动力学的改变至关重要。研究表明，在转化最初几小时，细胞—衬底距离平均增加几十纳米，但过程后期达到间充质状态后，该距离又回落到未处理细胞水平。

#figfile("8.7", [未处理（蓝）与 TGF-$beta$1 处理（红）NMuMG 细胞平均细胞膜—衬底距离随时间变化。响应 TGF-$beta$1 给药，NMuMG 细胞平均脱离表面超过 20 nm；20 h 后初始细胞—衬底距离恢复。数据点周围彩色区域表示均值标准误。], width: 82%)

双色 MIET 可重建 HeLa 细胞整个基底区域核被膜的三维剖面 [15]。轮廓测量通过测量作为核被膜与核孔复合体组分的 Lap2$beta$ 与 Nup358 蛋白间轴向距离完成，二者分别定位于内核膜与蛋白复合体胞质侧（图 8.8）。所得核被膜厚度 30–35 nm 与电子显微术值非常吻合。该研究表明光学显微术不仅能测量内核膜与外核膜间距，还能重建整个基底区域的三维剖面。

#figfile("8.8", [Lap2$beta$ 与 Nup358 分别在内核膜与核孔复合体中的位置示意。HeLa 细胞固定后用山羊抗 Nup358 间接免疫荧光；下图给出典型 HeLa 细胞核经 MIET 成像确定的内核膜（上）与外核膜（下）三维高度剖面，外核膜大致跟随内核膜轮廓。], width: 86%)

最近，双色 MIET 与福斯特共振能量转移（FRET）结合，用于研究人间充质干细胞中细胞骨架元件与黏附 [16]。除用 MIET 分辨沿 $z$ 轴的纳米结构细节外，还用 FRET 测量局灶黏附处肌动蛋白与黏着斑蛋白（vinculin）间距。肌动蛋白高度时间演化分析表明，细胞铺展和牢固黏附时肌动蛋白丝更靠近表面（图 8.9）。虽然早期（1–6 h）纤维分布在较宽高度范围，但其距表面距离在约 12 h 及以后降到 40 nm；另一方面，局灶黏附复合体成熟期间，黏着斑蛋白聚集体随高度增加而变大，而表面上方肌动蛋白束平均高度降低。沿纤维与黏着斑蛋白簇的纳米精确高度信息（图 8.9）给出应力纤维锚定在局灶黏附处并以低于 $1^degree$ 轻微倾角跨越细胞的详细图景。

#figfile("8.9", [局灶黏附处应力纤维三维结构在 12 至 24 h 间变化。沿肌动蛋白丝与黏着斑蛋白复合体的高度剖面（12 h 与 24 h）。a、b 分别对应接种后 12 h 固定细胞的肌动蛋白与黏着斑蛋白强度加权系综高度；d、e 对应接种后 24 h。强度加权高度图上的白点 (1)、(2)、(3) 表示 (c)、(f) 中高度剖面起点，显示同一局灶黏附处肌动蛋白丝（圆）与黏着斑蛋白簇（三角）高度；阴影区为高度值 $1 sigma$ 区域。标尺 10 µm。], width: 88%)

将单光子计数探测器用于 MIET 测量，不仅能实现高标记密度亚细胞结构的纳米分辨率，还能对单分子作纳米轴向定位。Karedla 等完成原理验证研究，测定沉积在已知厚度介电间隔层上的染料分子高度 [17]。通过改变间隔层厚度，作者证明分子轴向位置确定精度优于 2.5 nm；已知厚度与 MIET 所得高度值极好吻合，表明其适用于常规显微技术无法达到精度的单分子研究。

Isbaner 等用 MIET 把两个单荧光发射体沿光轴以纳米精度共定位 [18]。为此，作者用逐步光漂白找到同一 DNA 折纸柱上每个发射体的荧光寿命值，从而由表面确定各自高度及相互轴向距离；测得距离 $32 plus.minus 11$ nm，与设计值 32 nm 极好吻合。

= 结论

MIET 应用综述显示其多功能性及在活细胞成像与单分子定位中的众多应用潜力。技术简单性与纳米轴向分辨率的独特结合，使其广泛适用于生命科学或纳米技术的众多研究。MIET 覆盖的距离范围很好地桥接（并补充）了常规 FRET 与所有新近超分辨成像技术的领域，为细胞局灶黏附复合体中亚细胞结构纳米定位开辟新视角。由于 MIET 保留常规荧光显微术所有关键优点，它可同时多色成像各种亚细胞结构。MIET 成像用作光电探测器的单光子雪崩二极管极高光敏性，使单分子定位精度达到常规光学显微术难以想象的水平。我们预计其应用数量将进一步快速增长，技术发展将不断提高时间与空间分辨率。

#block(width: 100%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.1pt, fill: luma(55))
  *致谢*　感谢德国科学基金会（DFG）通过 SFB755 项目 A05、SFB937 项目 A14，以及卓越集群与 DFG 研究中心“纳米尺度显微术与大脑分子生理学”提供资助。
]

#refhead()
#refs-list(
  [1. Chizhik, A.I.: Super-Resolution Depth Measurements: variable Angle TIRF, Super-Critical Angle Fluorescence, MIET, pp. 175–184. Elsevier (2018)],
  [2. Karedla, N., Ruhlandt, D., Chizhik, A.M., Enderlein, J., Chizhik, A.I.: Metal-Induced Energy Transfer, pp. 265–281. Springer International Publishing (2015)],
  [3. Purcell, E.M.: Spontaneous emission probabilities at radio frequencies. Phys. Rev. *69*, 681 (1946)],
  [4. Ha, T., Enderle, T., Ogletree, D., Chemla, D.S., Selvin, P.R., Weiss, S.: Probing the interaction between two single molecules: fluorescence resonance energy transfer between a single donor and a single acceptor. Proc. Natl. Acad. Sci. *93*(13), 6264–6268 (1996)],
  [5. Drexhage, K.H.: IV Interaction of Light with Monomolecular Dye Layers, pp. 163–232. Elsevier (1974)],
  [6. Chance, R.R., Prock, A., Silbey, R.: Molecular Fluorescence and Energy Transfer Near Interfaces, pp. 1–65. Wiley-Blackwell (2007)],
  [7. Lukosz, W., Kunz, R.E.: Light emission by magnetic and electric dipoles close to a plane interface. I. Total radiated power. J. Opt. Soc. Am. *67*(12), 1607–1615 (1977)],
  [8. Enderlein, J.: Theoretical study of single molecule fluorescence in a metallic nanocavity. Appl. Phys. Lett. *80*(2), 315–317 (2002)],
  [9. Enderlein, J.: Single-molecule fluorescence near a metal layer. Chem. Phys. *247*(1), 1–9 (1999)],
  [10. Enderlein, J.: A theoretical investigation of single-molecule fluorescence detection on thin metallic layers. Biophys. J. *78*(4), 2151–2158 (2000)],
  [11. Enderlein, J., Ruckstuhl, T.: The efficiency of surface-plasmon coupled emission for sensitive fluorescence detection. Opt. Express *13*(22), 8855–8865 (2005)],
  [12. Enderlein, J., Ruckstuhl, T., Seeger, S.: Highly efficient optical detection of surface-generated fluorescence. Appl. Opt. *38*(4), 724–732 (1999)],
  [13. Chizhik, A.I., Rother, J., Gregor, I., Janshoff, A., Enderlein, J.: Metal-induced energy transfer for live cell nanoscopy. Nat. Photonics *8*(2), 124 (2014)],
  [14. Baronsky, T., Ruhlandt, D., Brückner, B.R., Schäfer, J., Karedla, N., Isbaner, S., Hühnel, D., Gregor, I., Enderlein, J., Janshoff, A., Chizhik, A.I.: Cell-substrate dynamics of the epithelial-to-mesenchymal transition. Nano Lett. *17*(5), 3320–3326 (2017)],
  [15. Chizhik, A.M., Ruhlandt, D., Pfaff, J., Karedla, N., Chizhik, A.I., Gregor, I., Kehlenbach, R.H., Enderlein, J.: Three-dimensional reconstruction of nuclear envelope architecture using dual-color metal-induced energy transfer imaging. ACS Nano *11*(12), 11839–11846 (2017)],
  [16. Chizhik, A.M., Wollnik, C., Ruhlandt, D., Karedla, N., Chizhik, A.I., Hauke, L., Hähnel, D., Gregor, I., Enderlein, J., Rehfeldt, F.: Dual-color metal-induced and förster resonance energy transfer for cell nanoscopy. Mol. Biol. Cell *29*(7), 846–851 (2018)],
  [17. Karedla, N., Chizhik, A.M., Stein, S.C., Ruhlandt, D., Gregor, I., Chizhik, A.I., Enderlein, J.: Three-dimensional single-molecule localization with nanometer accuracy using metal-induced energy transfer (miet) imaging. J. Chem. Phys. *148*(20), 204201 (2018)],
  [18. Isbaner, S., Karedla, N., Kaminska, I., Ruhlandt, D., Raab, M., Bohlen, J., Chizhik, A., Gregor, I., Tinnefeld, P., Enderlein, J., et al.: Axial colocalization of single molecules with nanometer accuracy using metal-induced energy transfer. Nano Lett. *18*(4), 2616–2622 (2018)],
)
]
