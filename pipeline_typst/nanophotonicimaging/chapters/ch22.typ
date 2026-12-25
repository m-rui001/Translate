#import "../template.typ": *
#chapter(22, "用于硬 X 射线成像的多层波带片")[
#chap-author[Markus Osterhoff、Hans-Ulrich Krebs]
#chap-affil[德国格廷根大学 X 射线物理研究所及材料物理研究所，Friedrich-Hund-Platz 1,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章综述用于聚焦 X 射线的多层波带片光学器件制造进展以及使用这些光学器件的成像实验进展。基于脉冲激光沉积的制造伴随对 X 射线传播的解析和数值处理，以控制体衍射效应。成像方面介绍不同方案，包括用聚焦 X 射线扫描散射、全息术以及透镜增强相位重建的最新进展。
]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[22.1 从聚焦到成像]]
本章综述使用多层波带片(MZP)光学器件的硬 X 射线成像方法进展。首先发展了多层 Laue 透镜(MLL)，作为一维聚焦台式激光驱动等离子体源产生软 X 射线的手段(另见第21章)。使用由 Ti/ZrO₂ 层组成深度渐变 MLL 的聚焦实验在 $lambda = 2.88$ nm 用台式软 X 射线源进行，达到 280 nm 焦斑尺寸[1,2]。

随后首次使用 MLL 和 MZP 的聚焦实验证明，在第三代同步辐射源可二维聚焦硬 X 射线(7.9 和 13.8 keV)。因技术原因，格廷根只制造孔径相当小的光学器件。为补偿，使用预聚焦光学(Kirkpatrick-Baez 镜，KB，或复合折射透镜，CRL)增加波带片上通量密度。首次实验中，高 401 nm 的 MLL 由预聚焦 KB 镜束照明，从远场测量重建 13.8 keV 光子能量下 6.8 nm(FWHM)焦斑[3]。

后来实现二维硬 X 射线斑。虽然两个 MLL 光学器件成功交叉，圆形 MZP 光学器件制造也成功：把深度渐变圆形 W/Si 多层膜沉积到旋转 W 丝上。与光刻制造相比，最外层波带宽度(此处低至 5 nm)和光学厚度(此处直段长度，通常数百微米)的纵横比几乎无限。在首次实验中——同样把纳米聚焦光学器件放在 KB 束中——重建前所未有的 $4.3 " nm" times 4.7 " nm"$ 焦斑(见图22.1)[4]。

#figfile("22.1", [重建的 MZP 焦斑强度分布：a 线性色标二维渲染；b 带 Gaussian 拟合的一维强度切线。半高全宽确定 $4.3 " nm" times 4.7 " nm"$。改编自[4]], width: 78%)

在这些成就支持下，圆形 MZP 制造显著改进。下面聚焦进一步优化透镜并应用于新硬 X 射线成像方案的研究[5]。首先介绍先进设计和改进制造；然后综述同步辐射装置不同实验，并展示成像实验取得的结果。

可进行初步成像实验：图22.2a 为 Siemens 星扫描 SAXS 测量[5]。图22.2b,c 显示半导体纳米线多级图像。无阶数选择孔径的扫描实验同时从全息 −1 级和聚焦 +1 级获得信息。图22.2b 显示纳米线概览全息图；因束挡中心信息缺失。但图22.2c 显示电接触上纳米线差分相位对比模式高分辨扫描 SAXS 测量。两幅图都从同一数据集提取。

关于 Fresnel 波带片和多层波带片的详细描述，见第3章。

#figfile("22.2", [a 首次基于 MZP 的 Siemens 星测试图 STXM 明场扫描，改编自[5]。最早实验装置振动使 50 nm 最小特征无法分辨。b 发散 −1 级所得全息图，经叠加位移样品位置。样品由半导体纳米线[6]和电接触组成。因束挡此图中心不可见；c 但扫描 SAXS 模式(此处差分相位对比)中从与全息图相同测量用"软件 OSA"提取的图像，显示位于电接触上单根纳米线。纳米线顶端为 Au 球], width: 88%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[22.2 理想世界]]
本节展示"完美"波带片模拟结果，以评估最佳情形并设计新测量技术。

光学薄 Fresnel 波带片(FZP)由波带片定律构造(参见第3.5节)。为建模薄 FZP，入射波场可逐像素乘以复透射函数。然而对厚多层波带片，该近似不成立。若
#eqn("22.1")[$ F := ((Delta r_N)^2)/(lambda t) lt.eq 1, $]
#noind[其中 $Delta r_N$ 最外层波带厚度，$lambda$ 波长，$t$ 光学厚度，通常需用波光学传播建模通过结构。对 $Delta r_N = 5$ nm 和 $lambda = 1$ Å，几何近似在 $t gt.eq 250$ nm 失效。]

无限薄波带片对入射波场 $psi(x, y)$ 的"印记"通常由复透射函数 $tau(x, y)$ 描述；出射场可用 Fresnel-Kirchhoff 积分传播到例如焦面。对纵向延展物体，使用不同传播子的多片方法；这些在数值自由空间传播与"短"传播距离的透射函数间交替($F > 1$ 而不是(22.1))。一般情形 $tau(x, y, z)$ 也可沿光轴变化，因此可描述带锥形的体波带片。这里主要使用第2章所述近轴波动方程。

这种锥形在更高 X 射线能量(即长器件)和更小波带(即更小焦点)变得重要。图22.3模拟比较 MZP 三种布局。三列显示平 MZP(左)、倾斜 MZP(中)和楔形 MZP(右)的强度(上)和相位(下)。虚线显示尺度 5 nm 的纳米聚焦波带，光学厚度约 9.8 µm。

#figfile("22.3", [平(左)、倾斜(中)和楔形(右)MZP 最外层波带内模拟强度(上)和相位(下)；灰色箭头显示 Poynting 矢量场方向，即强度"流"。平几何中仅 1 µm 后就出现波导阵列已知的"拍模结构",Poynting 矢量方向几乎不变，相位面也几乎垂直入射束方向，因此聚焦效率很有限。倾斜情形入射场耦合进通道约 2 µm，出射强度图样可见聚焦效应。但只有楔形情形 Poynting 矢量也排列向所需焦斑方向], width: 92%)

平与倾斜情形相位面几乎平坦并垂直光轴。强度图样中也可见波导阵列已知"模拍"效应。平情形拍频从约 1 µm 开始，而倾斜情形入射波耦合进"通道"约 2 µm。平情形出射波场重现"棋盘"图样；倾斜几何则显示指向焦点的条纹，预示更高效率。

灰色箭头显示 Poynting 矢量场局部方向。两种情形该场几乎平行光轴。由于 Poynting 矢量局部测量能量流，这表明进入 +1 级聚焦效率相当小。相反楔形情形 Poynting 矢量弯向焦点。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[22.3 回到现实：制造挑战]]
现在离开整洁模拟"进入现实世界"。本节简要综述多层波带片特定制造技术。首先通过脉冲激光沉积(PLD)在旋转玻璃纤维上涂覆交替层；其次用聚焦离子束(FIB)装置切出最终 MZP。

首先按波带片定律用 PLD 在丝上生长深度渐变多层膜。然后通过 FIB 从多层膜切出所需光学厚度切片制造 MZP。MZP 放到 W 尖上，可在硬 X 射线聚焦期间作样品架。首次聚焦实验让 MZP 由 PETRA III 同步辐射 P10 相干束线预聚焦 X 射线束照明。后来把样品放入 MZP 焦点(扫描 SAXS/扫描 WAXS)或 MZP 离焦(全息)进行成像实验。

#text(size: 10.8pt, weight: "bold")[22.3.1 脉冲激光沉积]
作为薄膜溅射技术，PLD 允许沉积层厚可靠的多层结构，正处于适合硬 X 射线聚焦光学的范围。相比其它溅射技术的一个优势源于高能轰击：新粒子进入结构并增加迁移率。最终这种"自修复"性质降低粗糙度，即使略椭圆丝也趋向柱面层。

薄膜沉积由计算机控制 KrF 准分子激光(波长 248 nm，脉宽 30 ns，重复率 10 Hz)实现。激光束在约 $10^(-8)$ mbar 超高真空中聚焦到不同靶。靶按算法持续移动，允许从不同方向均匀烧蚀。膜在室温以 65 mm 靶-衬底距离生长。通过改变聚焦透镜到靶距离和激光能量，激光通量控制在 1–5 J/cm²[7]。

在该合作研究中心中测试不同材料组合。下面介绍 W/Si、W/ZrO₂ 及最终组合 Ta₂O₅/ZrO₂ 结果[8–10]。

#text(size: 10.8pt, weight: "bold")[22.3.2 FIB 加工]
在 FIB 设施(Nova NanoLab600,FEI)中，为进一步保护通过电子束沉积在多层层上额外沉积一层 Pt。然后样品用 30 kV Ga⁺ 离子束(电流约 1 nA)在靠近丝具有所需直径区域切割。涂覆丝片段用电子和离子束沉积 Pt 粘到薄 W 微操作器并转移到最终透镜架，例如预先制备的 W 尖。然后切掉微操作器并撤回，留下涂覆丝在尖上。最后用较低能 Ga⁺ 离子(5 kV，约 30 pA)把透镜成形抛光到所需光学厚度，通常约 6 µm；高能实验制备了 30 µm 光学厚度 MZP。

#text(size: 10.8pt, weight: "bold")[22.3.3 从 MLL 到 MZP]
对项目 C04 发展的台式软 X 射线显微镜，制造一维多层 Laue 透镜(MLL)。与圆形 MZP 不同，这些由平面衬底上平行膜组成。发现 PLD 也适用于弯曲衬底，因此可制造二维聚焦器件。为此把旋转电机装入 PLD 真空室；然后在细丝绕轴旋转时把交替层沉积到其上。

几何上相同脉冲数层厚减少因子 π。然而实验发现转移因子 $T_F approx 3.8$(Ta₂O₅)和 $T_F approx 3.3$(ZrO₂)。偏离几何 $T_F^"geo" = pi$ 可由倾斜衬底沉积期间再溅射和反射解释。由实验数据发现沉积速率对衬底角度 $phi$ 依赖比预期 $cos phi$ 更强。该行为可用 SDTrimSP 模拟重现[8]。

注意由于靶材料老化，沉积速率也随时间变化。这可相应改变脉冲数补偿。

MZP 玻璃丝用标准玻璃纤维经热拉工艺制备[9,11]。Ta₂O₅/ZrO₂ MZP 芯丝用 Sutter Instruments 火焰/棕色微吸管拉制系统 P1000 制备。用该技术可制备直径 1–2 µm 合适圆形玻璃纤维。在本文参数内，这对应波带片定律前约十个波带缺失。此外可拉制开口角几度的锥形纤维，见图22.4a。

#text(size: 10.8pt, weight: "bold")[22.3.4 材料和参数研究]
在该合作研究中心期间测试不同材料组合(W/Si、Ta₂O₅/Si 和 Ta₂O₅/ZrO₂)，并优化 PLD 参数(主要是激光能量或通量密度)。

#figfile("22.4", [a 涂覆前锥形玻璃纤维 SEM 图像：锥角(此处约 0.9°)和直径(此处约 2 µm)都可在拉制过程调节。b Ta₂O₅ 靶老化期间原位沉积速率测量。激光通量 1.6 J/cm²(黑)在靶表面形成片状结构，导致较高脉冲数时沉积速率强烈下降。相反 2.6 J/cm²(蓝)沉积速率格外稳定。SEM 图显示 $10^5$ 脉冲后相应靶形貌。来自[8]], width: 88%)

计算满足波带片定律所需脉冲数时，必须知道沉积速率。速率依赖材料和激光能量；还发现在沉积过程速率因靶老化在短和长时间尺度变化。沉积速率从涂覆平面衬底反射率测量获得。时间依赖速率随后由控制软件用于计算各层脉冲数。

特别是 W/Si 系统受沉积速率强烈变化影响。随激光脉冲数增加，两种情形沉积速率首先强烈上升然后单调下降。靶老化很早阶段依赖初始表面形貌。较长时间尺度沉积速率随脉冲数指数下降；这归因于进一步表面粗糙化(W)和锥形成(Si)。W/Si 系统也受 Si 烧蚀期间液滴形成限制。激光通量调至 1.7 J/cm² 减少液滴数；10 nm 层上仍发现约每 mm² 400 个液滴。

为避免液滴形成，用 ZrO₂ 替换 Si，与 W 结合时也为 X 射线提供大相移。与 Si 相反，ZrO₂ 靶表面在 1.8 J/cm² 激光通量保持相对光滑，几乎完全避免液滴形成。此外 ZrO₂ 沉积速率约比 Si 高五倍(约每 $10^3$ 脉冲 45 nm)且稳定得多。与 W/Si 相反，原位速率测量即使在 ZrO₂ 靶增加激光通量时，平面 W/ZrO₂ 多层膜界面也未观察到增强再溅射。

为提高沉积速率，用 Ta₂O₅ 替换 W；发现激光通量 2.6 J/cm² 时沉积速率格外稳定，给出薄厚膜沉积理想条件。两种通量 Ta₂O₅ 沉积速率发展见图22.4b。

#figfile("22.5", ["D13"的 SEM 图(上)和 TEM 图(下)，最外层波带宽度 5 nm，直径 16 µm。光学厚度(左上)7 µm 设计用于 14 keV X 射线能量。改编自[9]], width: 80%)

由于两种材料沉积速率足够高且随时间无显著变化，可在玻璃丝上沉积层厚精确、总厚度更大 1.2 µm 的多层膜，同时几乎无液滴形成。

最近已建造直径 16 µm、最外层波带低至 5 nm、光学厚度高达 7 µm 的 MZP，并成功用于 X 射线实验；SEM 和 TEM 图见图22.5。

#text(size: 10.8pt, weight: "bold")[22.3.5 小结]
由于高且几乎恒定沉积速率、再溅射最小化、锐利多层界面和低转移因子，Ta₂O₅/ZrO₂ 是结合 PLD 和 FIB 制造高质量硬 X 射线透镜很有前景的多层系统。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[22.4 同步辐射仪器世界]]
这里简要描述同步辐射设施用于后面成像实验的基本装置。大多数测量在 PETRA III 同步辐射(DESY，汉堡)P10 束线 GINIX 终端进行。60 keV 到 100 keV 以上高能实验在欧洲同步辐射设施(ESRF，法国格勒诺布尔)ID31 束线进行；最近在 PETRA III P06 束线 PtyNAMi 装置成功进行层叠成像测量。

#text(size: 10.8pt, weight: "bold")[22.4.1 14 keV 附近硬 X 射线]
大多数实验使用 PETRA III P10 相干束线通用格廷根 X 射线纳米成像仪器(GINIX)[12]。从波荡器辐射，约 8.0 或 13.8 keV 单色束由双晶 Si(111)单色器或更稳定沟槽切割单色器滤波。然后用复合折射透镜(CRL)把 X 射线束预成形到 MZP 和样品。

波带片首次对准期间 CRL 移出束。由约 200 µm 直径大束照明时 MZP tip/tilt 角对准更容易。基于 MZP 的测量通常把 CRL 束设为约 30 µm 束尺寸，使直径 16 µm MZP 均匀照明。扫描 SAXS/WAXS 测量期间发现，把 MZP 超小焦斑与 2 µm CRL 束和 30 nm 波带宽度光刻 FZP 结合可实现有利缩放能力。由于三种光学同轴(无横向位移)，样品特征可在不同序列分辨率水平测量。

为使这些实验成功，与 DESY 汉堡 P10 束线负责人 Michael Sprung 和项目 C01 负责人 Tim Salditt 的紧密合作至关重要；感谢 Michael、Tim 及其团队的杰出支持。

#text(size: 10.8pt, weight: "bold")[22.4.2 高能：从 60 到 101 keV]
与通常用光刻制造因而只达到小纵横比的 Fresnel 波带片相反，多层波带片是聚焦更高 X 射线能量很有前景的光学器件。30 keV 以上通常归因于复合折射透镜；这里表明 MZP 也可聚焦 60 到 100 keV 光子能量。原理验证实验在欧洲同步辐射设施(ESRF，法国格勒诺布尔)高能束线 ID31 进行。

MZP 装置(下小节详述)集成到 HEMD 装置(高能微衍射仪器)。该 X 射线衍射仪用于研究埋藏界面；高能微聚焦 X 射线束甚至可穿透金属样品。来自埋藏界面的散射(反射率)、隐藏纳米尺度粒子(SAXS)或封装微晶都可研究。探测器使用 Pilatus 2M 单光子计数像素化混合探测器，CdTe 传感器材料。

实验中用 PLD 制造直径 8 µm、最小波带 10 nm 的 MZP；用 FIB 切出 30 µm 厚切片。该长度提供 60 keV 优化相移。下面成像节报道实验[10]。

#text(size: 10.8pt, weight: "bold")[22.4.3 样品扫描器]
项目早期阶段了解到 GINIX 装置通用方案在目标 10 nm 区域时分辨率严重受限。为最小化振动和漂移，设计并调试新样品塔。只包括成像实验最必要自由度。

对 MZP，用 SmarAct GmbH(德国奥尔登堡)基于压电 stick-slip 原理的三个平移台横向对准；竖直 $z$ 运动由倾斜线性定位器和额外自由移动导轨完成以提高稳定性。顶部水平运动由一个定位器加一个导轨(横向 $y$)和一个更高稳定性定位器(纵向 $x$)实现。行程范围 $z$(竖直)10 mm,$x$、$y$(水平)>40 mm。$x$ 电机有可调安装位置用于 FZP 光学器件，并保持 MZP 光学器件 tip/tilt 电机。该 tip/tilt 改编自开环模式 stick-slip 电机电动光学架。最大角度 ±5°。正在调试基于二维位置敏感探测器(SEEPOS PSD Signal Process System with 2L45_MH02 sensor;SiTek Electro Optics,Partille，瑞典)的自制编码器以改进角度电机化。

对样品，用 Physik Instrumente(PI GmbH，德国卡尔斯鲁厄)三个平移进行粗对准。对 $x$ 和 $y$，以大面积 PILine 压电超声驱动(型号 M-686)为基础；顶部安装高负载能力 25 N 的竖直 NEXACT 压电步进驱动(型号 N-765)。行程范围 $x$、$y$ 25 mm,$z$ 6.5 mm。对准电机顶部是垂直安装高刚度压电扫描器，净孔径 50 mm 边长(型号 P-733)。内置电容传感器显示均方根噪声优于 0.2 nm。最大行程 30 µm；减小行程时可实现 100 Hz 及以上线扫描速度。

所有平移台采用纳米分辨率光学编码器。tip/tilt 台非线性但可重复运动已表征并用四阶多项式软件调整(图22.6)。

#figfile("22.6", [多层波带片样品扫描器照片(左)及快速二维扫描期间记录编码器值(右)。MZP 装在带 SmarAct 大平移台的 tip-tilt 台上；样品由三个平移粗对准，可用 PI Physik Instrumente 二维压电台光栅扫描。按编码器值，连续扫描位置精度优于 2 Å], width: 90%)

该台设计用于快速扫描透射 X 射线显微(STXM)，采用新型混合像素化光子计数探测器如 EigerX 4M(Dectris Inc.，瑞士巴登-达特维尔)。该探测器能以 750 Hz 帧率成像；四百万像素每个都有完整模拟-数字处理链计数单光子事件。配置为"飞行扫描模式"(连续 STXM)时压电体移动二维轨迹并通过硬件触发启动一系列探测器采集；典型扫描包括 255 线，每线 255 探测器帧。最快模式 1.3 ms 曝光时间可在不到三分钟完成。双向扫描模式可进一步缩短[13,14]。

快速扫描期间压电台和样品架惯性力必须由机械系统补偿；否则 MZP 自身显著移动使系统不可用。我们测量从样品部分到装置光学部分的机械反馈。为此用干涉法测量 MZP 架运动，研究当前使用和极限扫描参数诱导振动。获得机械反馈通常小于 0.1%；这意味着 1000 点 STXM 扫描期间 MZP 移动少于一个"像素"。因此该机械反馈不会向系统引入新非线性。

对大型 STXM 扫描数据分析，专用"Heinzelmännchen"集群能每秒分析多达 3000 帧[15,16]。

#text(size: 10.8pt, weight: "bold")[22.4.4 GINIX 装置改进]
PETRA III P10 束线 GINIX 仪器设计用于约 100 nm 分辨率尺度波导全息。随着光学制造进展(波导和波带片)，这成为成像限制因素。与项目 C01 一起实施多项措施改进稳定性。但首先必须可靠量化振动。为此应用两种技术。(i)激光干涉能测量两个物体间相对距离；这允许量化绝对平移振幅，但只是发射器和反射器间相对值。另一方面，(ii)加速度传感器(accelerometer 731-207 by Wilcoxon Research Inc.,Meggitt PLC,Dorset,UK；包括 Dataq DI-155 数据记录器/Red Pitaya STEMlab)能测量空间绝对运动，但只是二阶时间导数。数值积分提取距离信号不能重现缓慢长期漂移运动。注意两种方法都产生一维数据。

实施振动测量后，评估改进情况不同策略。简要讨论几种方法并分享经验教训。

使用例如 Nano Series(Accurion GmbH，格廷根)的主动隔振是便携即插系统，测量并主动阻尼六自由度振动。发现 50 nm 及以下振幅已"太好"，系统不能正常工作；相反高频移到亚秒尺度漂移。在 C01 和 C12 需求内，系统未达预期。

基于有限元振动模拟实现使用机械质量阻尼器的被动隔振。原理是惰性质量被振动加速，随后通过推橡胶吸收器耗散运动。调共振频率期间几乎看不到可测效应；但振动从夜到日显著变化。假设橡胶吸收器对非常小振幅耗散能量不足。

进一步尝试包括额外空气弹簧、橡胶座和泡沫。也尝试用面包板上额外质量移动共振频率。未能实现振动可测改善。

基于额外花岗岩台和集成光学安装座组合样品塔的高分辨率平台。保持 GINIX 总体灵活仪器，同时通过额外装置实现高分辨率实验。项目 C12 样品塔详情见上小节。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[22.5 成像]]
本节报道几个成像实验。项目 C12 进展期间实现并测试许多不同成像模式对不同几何不同样品的适用性。这里只展示部分结果。

#text(size: 10.8pt, weight: "bold")[22.5.1 层叠成像]
在 CRC 第二资助期及第三期初，曾多次尝试 MZP 焦斑层叠成像重建——未成功。层叠成像是扫描技术，使用重叠测量支持相位恢复和把波场分离为照明和样品散射。然而 MZP 亚 10 nm 量级超小束尺寸引入几个问题，已识别并随后解决。

约 50 nm 振动是 GINIX 装置灵活性缺点。前节已详述。首次实验深受其害；也因项目早期不能在线重建，缺少控制实验的视觉反馈。

发散 −1 级衍射导致采样问题使重建不可能。为使层叠成像正确工作，最大束尺寸受 $lambda R slash Delta$ 限制，其中 $R$ 是样品-探测器距离，$Delta$ 探测器像素尺寸。对 Pilatus 探测器，距离 $R = 5$ m 时 $Delta = 172$ µm，照明面积直径必须小于约 1 µm。然而 MZP 负级照明直径超过 30 µm 圆。

#text(size: 10.5pt, weight: "bold")[22.5.1.1 PtyNAMi 仪器结果]
为克服负级采样问题，在 PETRA III(DESY 汉堡)P06 束线 PtyNAMi 仪器束流时间中，成功在焦斑附近引入 OSA。因焦距 $f approx 1$ mm 短，OSA 需位于焦点上游约 200 µm。然后把 Siemens 星测试图从下游侧移近焦区；仔细接近后可进行层叠扫描。重建结果见图22.7。图22.7a 显示 Siemens 星重建相位；50 nm 最小特征清晰分辨。早期实验中心损伤区也可见。图22.7b 显示数值传播后最佳焦面强度分布；带 Gaussian 拟合的水平竖直切线见图22.7c。焦斑 FWHM 估计约 10 nm。

注意所用 MZP 不是从丝上"设计切割"，且在分配时隙层叠实验期间对准不能完美。尽管如此，这是首次成功 MZP 焦斑层叠重建，表明单数字纳米尺度分辨率触手可及。

#figfile("22.7", [a Siemens 星测试图层叠相位重建；b 最佳焦面 X 射线纳米焦斑强度线性色标；c 水平竖直切线，带约 $10 " nm" times 11 " nm"$ 的 Gaussian 拟合], width: 90%)

#text(size: 10.8pt, weight: "bold")[22.5.2 全息与扫描 SAXS]
全息是全场成像方法，对比基于样品内局部电子密度及其在近场强度分布的印记。扫描 SAXS 相反是扫描样品或聚焦 X 射线束的成像模式，对比从远场衍射图提取并携带照明区内有序结构信息[17–22]。对波带片等衍射光学器件，通常在样品和 FZP 间放阶数选择孔径(OSA)。此处 MZP 焦距短约 1 mm,OSA 对准不实用；因此用"软件 OSA"从组合扫描全息数据集提取多级全息图。每级方案类似第2章所述传播成像。

为简单起见使用第一衍射级 +1 和 −1；样品放在离焦面 $Delta x != 0$，传播距离
$ x_(+1) = Delta x, quad x_(-1) = 2 f + Delta x; $
#noind[探测器放在距 MZP 位置 $x_2$，有效距离为]
$ tilde(x)_(+1) = (Delta x times x_2)/(Delta x + x_2) approx 0.1 "mm", quad tilde(x)_(-1) = ((2 f + Delta x) times x_2)/(2 f Delta x + x_2) approx 2.1 "mm". $
#noind[数值假设焦距 $f = 1$ mm，离焦 $Delta x = 0.1$ mm，探测器距离 $x_2 = 5$ m,X 射线波长 $lambda = 1$ Å，探测器像素 $p = 75$ µm。]

相应 Fresnel 数和放大率为
$ F_(+1) = (p slash M_(+1))^2/(lambda times x_2) approx 4.5 times 10^(-9), quad F_(-1) = (p slash M_(-1))^2/(lambda times x_2) approx 2.0 times 10^(-6); $
$ M_(+1) = (Delta x + x_2)/(Delta x) = 50,001 times, quad M_(-1) = (2 f + Delta x + x_2)/(2 f + Delta x) approx 2382 times. $
#noind[在离焦面 $Delta x$ 横向扫描样品时，两幅全息图在探测器平面以不同速度"移动"；按放大率 $M_(plus.minus 1)$ 简单重排像素强度值可获得两幅缩放全息图。也可从测量提取"平均平场"。]

$Delta x -> 0 => F_(+1) -> infinity$,+1 信号接近传统扫描 X 射线透射显微(STXM)对比；一阶可从跟踪强度分布中心矩推导差分相位对比图：
$ phi'(y) = k sin theta = (2 pi)/lambda sin(tan^(-1) ((integral I(y) y dif y)/(integral I(y) dif y))). $
#noind[把 5 nm MZP 与"传统"最外层波带宽度 30 nm 光刻 FZP 及焦尺寸约 2 µm 复合折射透镜(CRL)结合使用，探索带缩放能力的多尺度成像。不同光学和视场见表22.1。]

对半导体纳米线 −1 级全息图(原始全息图见图22.2)用松弛平均交替反射(RAAR)算法进行相位重建。总览见图22.8a，图22.8b 为单根纳米线放大。这些重建来自图22.2b 全息数据集；图22.2 显示位于电接触上(此处不可见)纳米线在(竖直)差分相位对比模式的特写。

#tableblock("22.1", [多尺度成像中不同光学照明与测量方案组合，视场递减，(理想情形)分辨率递增。复合折射透镜(CRL)来自 P10 束线，DESY 汉堡；Fresnel 波带片(FZP)由 Christian David,PSI(瑞士)慷慨提供；多层波带片(MZP)为 C12 项目"D13"],[
 table(columns: (auto, auto, auto, auto), inset: 3.5pt, align: left, stroke: 0.4pt + luma(160),
  table.header([光学装置], [测量方案], [视场], [分辨率极限]),
  [平行束], [全息、SAXS、WAXS], [$gt.eq 200$ µm], [探测器像素尺寸],
  [MZP,−1 级], [全息], [30 µm], [缩小像素尺寸],
  [CRL 预聚焦], [对准扫描], [概览扫描], [20 µm],
  [CRL 焦点], [扫描 SAXS/WAXS], [扫描尺寸], [2 µm],
  [FZP], [全息、扫描], [扫描尺寸], [30 nm],
  [MZP], [全息、扫描], [扫描尺寸], [5 nm])])

#figfile("22.8", [半导体纳米线全息测量相位重建(见图22.2)。用松弛平均交替反射(RAAR)算法可提取纳米线和电接触定量相位信息], width: 88%)

#text(size: 10.8pt, weight: "bold")[22.5.3 扫描 WAXS]
30 keV 以上高 X 射线能量提供深入体材料长穿透长度，即使隐藏埋藏粒子也可研究。许多复合材料是晶体，粒子尺寸亚 µm；数百纳米较大化合物内晶畴也常见。迄今小结构可在原位外研究，即孤立或自支撑物体。但器件由单个组件组装时化学物理性质常变化[10]。

为证明 MZP 光学可用于扫描纳米 WAXS 装置，为硬 X 射线能量制造具前所未有纵横比的聚焦光学器件。最终 MZP SEM 图见图22.9a,b。透镜直径 8 µm，最外层波带 10 nm，光学厚度 30 µm。该长度对 60 keV X 射线能量相移波带片优化。

测试样品为 Ag 液滴(失谐参数 PLD 过程形成纳米微晶)，埋在平面 Si 衬底上 1.5 µm 厚 ZrO₂ 层内。典型液滴尺寸单一 µm 尺度。图22.9c 显示样品顶部 SEM 图。虽然液滴埋藏，其形状和位置可见为表面印记。插图显示束流时间后用 FIB 暴露 Ag 液滴 SEM 图[10]。

实验在 ESRF(法国格勒诺布尔)ID31 高能站进行。首次使用新 Laue-Laue 弯晶单色器用户实验中，X 射线能量 60 keV(带宽 0.44%)和 101 keV(带宽 0.57%)分别从周期 14.5 mm 真空内低温冷却波荡器第 5 或第 9 谐波选择。X 射线束由多达 288 个 Be 透镜预聚焦以照明 MZP。Bragg 衍射图用 Pilatus3 CdTe 2M 探测器记录(Dectris Inc.，瑞士巴登-达特维尔)。

#figfile("22.9", [a 高能 MZP 正面 SEM，显示 8 µm 孔径。b 高能 MZP 侧面 SEM，显示 30 µm 光学厚度。c 夹在两层 ZrO₂ 间 Ag 液滴/纳米晶印记(俯视 SEM)。插图显示 FIB 暴露后一液滴 SEM。d $E = 60$ keV 空间分辨 Bragg 峰强度。e 同一液滴一维线扫描(为清晰平移)，扫描 46(紫)显示子结构。扫描 50(浅蓝)液滴起刃边作用，陡度优于 50 nm。注意液滴实际不在 MZP 最佳焦面。f $E = 101$ keV 空间分辨 Bragg 峰强度], width: 92%)

MZP 未衍射级基本照明稀释液滴粉末和非晶 Ag 薄膜。这导致探测器上 101 keV 时 $0.4$ Å⁻¹ 的 Debye-Scherrer 环或 Bragg 角 1.5°。样品光栅扫描通过 MZP 焦点时，单 Bragg 峰在背景水平上强烈激发。图22.9d 显示单 Bragg 峰强度实空间映射，显示一个液滴内特定晶粒轮廓。晶粒横向尺寸约 500 nm，与 FIB 所见一致。

图22.9e 显示 60 keV 测量穿过强度分布线扫描，以及 101 keV 另一液滴(图22.9f)。60 keV 分辨率确定优于 50 nm,101 keV 甚至优于 40 nm。MZP 焦斑全部潜力当然取决于样品正确对准焦面，所展示实验未达到。尽管如此，结果表明三位数能量纳米聚焦可行性，能穿透深埋体材料内纳米粒子[10]。

#text(size: 10.8pt, weight: "bold")[22.5.4 关联扫描]
最近把基于波带片的全息与 SAXS 和 WAXS 区扫描结合。为此项目 C12 与项目 B03、B10(Simone Techert)合作。由氨基酸微晶(D-和 L-色氨酸)制成样品依次用大型 WAXS 探测器(EigerX"前位"约 0.3 m)和较小 SAXS 探测器(Pilatus"后位"约 5.1 m)光栅扫描。此外采集全息数据集。因对准困难，多数扫描用 Fresnel 波带片(最外层波带宽度 30 nm)和复合折射透镜(焦斑 µm 尺度)。设想系统测量研究此类微晶生长过程；为空间分辨实空间亚结构，将使用多层波带片。

该装置结合不同模式某些优势。全息原则上全场技术；这里与小样品扫描结合实现"软件 OSA"。用 FZP 可获中等分辨率大视野图像。换用 MZP 光学器件，可实现略大于微晶视场、几纳米空间分辨率缩放能力。基本对比机制是样品电子密度相移。

扫描 SAXS 相反对表面特别形貌敏感；因可探测高达 100 nm 长度尺度，使用 CRL 束有利。扫描 WAXS 则可区分样品内晶粒。

#figfile("22.10", [主导微晶取向映射到实空间：纯 Cu(a),CuCl(b),D-色氨酸(200)(c)和 D-色氨酸(010)(d)晶格], width: 90%)

从初步扫描 WAXS 测量，主导微晶取向可映射到实空间图像。图22.10 显示 CuCl(b)、D-色氨酸(200)(c)和 D-色氨酸(010)(d)这些主导取向。研究倒易和实空间相关的详细分析仍在进行。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[22.6 总结]]
第二资助期，项目 C01 与 C04 合作展示首个二维 5 nm X 射线焦点。在此基础上，项目 C12 在不同领域进一步发展硬 X 射线成像。与 C01 一起，P10 束线(DESY 汉堡)GINIX 装置在电机化、减少振动/漂移、自动数据处理及最终图像分辨率方面优化。在 ESRF(法国格勒诺布尔)束流时间，可用 101 keV 高能 X 射线定位埋藏纳米微晶，空间分辨率优于 50 nm。与项目 B03/B10 联合工作，成功探索有机物质成像和微晶映射可能性。但对色氨酸样品复杂结构的完整分析超出项目 C12 范围。

随着一位主要研究者(H.U.K.)退休，沉积过程及优化暂停；然而已成功从现有涂覆丝切出新 MZP 用于新实验。

由于扫描实验数据量快速增长，处理和分析曾停滞；用 Heinzelmännchen 系统调试了扫描 SAXS 数据专用分析平台，并服务于该合作研究中心内不同项目。

#refhead()
#refs-list(
 [1. Reese, M.: Fabrication of Soft X-ray Optics and their Characterisation with Laboratory and Synchrotron Sources. Universitätsverlag Göttingen (2011)],
 [2. Reese, M., Schäfer, B., Großmann, P., Bayer, A., Mann, K., Liese, T., Krebs, H.: Submicron focusing of XUV radiation from a laser plasma source using a multilayer Laue lens. Appl. Phys. A Mater. Process. *102*, 85–90 (2010)],
 [3. Ruhlandt, A., Liese, T., Radisch, V., Krüger, S.P., Osterhoff, M., Giewekemeyer, K., Krebs, H.U., Salditt, T.: A combined Kirkpatrick-Baez mirror and multilayer lens for sub-10 nm X-ray focusing. AIP Adv. *2*, 012175 (2012). https://doi.org/10.1063/1.3698119],
 [4. Döring, F., Robisch, A.L., Eberl, C., Osterhoff, M., Ruhlandt, A., Liese, T., Schlenkrich, F., Hoffmann, S., Bartels, M., Salditt, T., Krebs, H.U.: Sub-5 nm hard X-ray point focusing by a combined Kirkpatrick-Baez mirror and multilayer zone plate. Opt. Express *21*, 19311–19323 (2013). https://doi.org/10.1364/OE.21.019311],
 [5. Osterhoff, M., Eberl, C., Döring, F., Wilke, R., Wallentin, J., Krebs, H., Sprung, M., Salditt, T.: Towards multi-order hard x-ray imaging with multilayer zone plates. J. Appl. Crystallogr. *48*, 116–124 (2015). https://doi.org/10.1107/S1600576714026016],
 [6. Wallentin, J., Anttu, N., Asoli, D., Huffman, M., Åberg, I., Magnusson, M.H., Siefer, G., Fuss-Kailuweit, P., Dimroth, F., Witzigmann, B., Xu, H.Q., Samuelson, L., Deppert, K., Borgström, M.T.: InP nanowire array solar cells achieving 13.8% efficiency by exceeding the ray optics limit. Science *339*, 1057–1060 (2013). https://doi.org/10.1126/science.1230969],
 [7. Eberl, C., Döring, F., Liese, T., Schlenkrich, F., Roos, B., Hahn, M., Hoinkes, T., Rauschenbeutel, A., Osterhoff, M., Salditt, T., Krebs, H.U.: Fabrication of laser deposited high-quality multilayer zone plates for hard x-ray nanofocusing. Appl. Surf. Sci. *307*, 638–644 (2014). https://doi.org/10.1016/j.apsusc.2014.04.089],
 [8. Eberl, C., Liese, T., Schlenkrich, F., Döring, F., Hofsäss, H., Krebs, H.U.: Enhanced resputtering and asymmetric interface mixing in W/Si multilayers. Appl. Phys. A *111*, 431 (2013)],
 [9. Eberl, C., Osterhoff, M., Döring, F., Krebs, H.U.: MZP design and fabrication for efficient hard x-ray nano-focusing and imaging. In: Proceedings of SPIE Advances in X-Ray/EUV Optics and Components X 958, 808 (2015). https://doi.org/10.1117/12.2187788],
 [10. Osterhoff, M., Soltau, J., Eberl, C., Krebs, H.U.: Ultra-high-aspect multilayer zone plates for even higher x-ray energies. In: Proceedings of SPIE Advances in X-Ray/EUV Optics and Components XII, vol. 10386, 1038608 (2017). https://doi.org/10.1117/12.2271139],
 [11. Warken, F., Rauschenbeutel, A., Bartholomäus, T.: Fiber pulling profits from precise positioning. Photonics Spectra *42*, 73–75 (2008)],
 [12. Salditt, T., Osterhoff, M., Krenkel, M., Wilke, R., Priebe, M., Bartels, M., Kalbfleisch, S., Sprung, M.: Compound focusing mirror and x-ray waveguide optics for coherent imaging and nano-diffraction. J. Synchr. Radiat. *22*, 867–878 (2015). https://doi.org/10.1107/S1600577515007742],
 [13. Osterhoff, M., Eberl, C., Soltau, J., Krebs, H.: Preparing for hard x-ray microscopy with multilayer zone plates. J Phys Conf Ser *849*, 012049 (2016). https://doi.org/10.1088/1742-6596/849/1/012049],
 [14. Osterhoff, M., Soltau, J., Eberl, C., Krebs, H.U.: Faster scanning and higher resolution: new setup for multilayer zone plate imaging. In: Proceedings of SPIE X-ray Nanoimaging: Instruments and Methods III, vol. 10389, 103890T (2017). https://doi.org/10.1117/12.2271141],
 [15. Dectris Award Winner Heinzelmännchen. https://www.dectris.com/company/news/newsroom/news-details/dectris-award-winner-heinzelmaennchen-analyse-x-ray-images, 27 Mar (2018)],
 [16. Osterhoff, M., Goeman, J., Salditt, T., Köster, S.: STXM analysis: preparing to go live @ 750 Hz. In: AIP Conference Proceedings, vol. 2054, 060075 (2019). https://doi.org/10.1063/1.5084706],
 [17. Bernhardt, M., Nicolas, J.D., Eckermann, M., Eltzner, B., Rehfeldt, F., Salditt, T.: Anisotropic x-ray scattering and orientation fields in cardiac tissue cells. New J. Phys. *19*, 013012 (2016). https://doi.org/10.1088/1367-2630/19/1/013012],
 [18. Feigin, L., Svergun, D.: Structure Analysis by Small-Angle X-Ray and Neutron Scattering. Springer (1987)],
 [19. Hémmonot, C., Köster, S.: Imaging of biological materials and cells by x-ray scattering and diffraction. ACS Nano *11*, 8542–8559 (2017). https://doi.org/10.1021/acsnano.7b03447],
 [20. Nicolas, J.D., Bernhardt, M., Schlick, S.F., Tiburcy, M., Zimmermann, W.H., Khan, A., Markus, A., Alves, F., Toischer, K., Salditt, T.: X-ray diffraction imaging of cardiac cells and tissue. Progress Biophys. Mol. Biol. (In press 2019). https://doi.org/10.1016/j.pbiomolbio.2018.05.012],
 [21. Priebe, M., Bernhardt, M., Blum, C., Tarantola, M., Bodenschatz, E., Salditt, T.: Scanning x-ray nanodiffraction on dictyostelium discoideum. Biophys J. *107*, 2662–2673 (2014). https://doi.org/10.1016/j.bpj.2014.10.027],
 [22. Weinhausen, B., Nolting, J.F., Olendrowitz, C., Langfahl-Klabes, J., Reynolds, M., Salditt, T., Köster, S.: X-ray nano-diffraction on cytoskeletal networks. New J. Phys. *14*, 085013 (2012). https://doi.org/10.1088/1367-2630/14/8/085013],
)
]
