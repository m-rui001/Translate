#import "../template.typ": *
#chapter(20, "极紫外与软 X 射线源的波前和相干特性")[
#chap-author[Bernd Schäfer、Bernhard Flöter、Tobias Mey、Klaus Mann]
#chap-affil[德国格廷根激光实验室 eV.,Hans-Adolf-Krebs-Weg 1,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章第一部分包括用自支撑 Hartmann 传感器确定不同 EUV 源(自由电子激光、HHG 源、同步辐射)波前和束流参数的装置与结果。这里包括一种用于对准 FLASH 束线 2 椭球镜的传感器，使均方根波前像差降低超过 3 倍。第二部分通过定量确定 Wigner 分布函数报道 DESY 自由电子激光 FLASH 的表征。该装置包括椭球镜和可移动极紫外敏感 CCD 探测器，允许映射对应水平和垂直坐标轴的二维相空间。此外，已完成使用环形镜进行完整 4D-Wigner 重建的扩展装置，并用多模 Nd:YO₄ 激光辐射测试。
]
#text(size: 9pt)[PACS 主题分类：42.15.Dp · 42.25.Kb · 42.55.Vc]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[20.1 引言]]
极紫外和软 X 射线光谱范围的电磁辐射在基础研究和工业应用中重要性稳步增加。例如，蛋白质和病毒的分子结构已可由相干衍射成像技术访问；当前微芯片生产的光刻工艺正在适配 13.5 nm 极紫外波长。对两个例子，全面束表征是理想使用可用光子的必要条件，只有准确知道照明辐射场才能进一步改善纳米尺度成像和结构化的空间分辨率和可靠性。为此，极紫外(EUV)辐射大规模和台式光源的开创性发展必然由实施先进束表征技术补充。格廷根激光实验室发展了计量工具和分析程序，以恰当表征短波长辐射传播行为。本章讨论极紫外和软 X 射线范围发射的自由电子激光(FEL)和高次谐波(HHG)源波前测量。基于 Hartmann 传感的诊断方案一方面完成全面束分析包括焦分布预测，另一方面也微调束线光学以优化峰值强度。此外，通过测量 Wigner 分布函数分析激光束相干性。该方法应用于自由电子激光 FLASH 光子束，得到其传播性质完整表征，包括全局和局部空间相干度。

#figfile("20.1", [左：辐射场波前定义；右：Hartmann 型波前传感器测量原理(参见正文)], width: 86%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[20.2 用 Hartmann 传感器的波前计量与束表征]]
#text(size: 10.8pt, weight: "bold")[20.2.1 Hartmann 波前传感]
辐射场波前或相位分布携带其方向分布的定量信息，因此对束传输光学设计极其重要。在线记录波前也可通过精密对准光学元件优化束可聚焦性。其它相关领域包括监测和可能减少热透镜效应、在线谐振器调节或光学"波长处"测试包括 Zernike 分析。辐射源波前定义为电磁场中垂直于局部能量传播方向的表面 $w(x, y)$[1]，即测量平面处垂直于 Poynting 矢量(参见图20.1左)。高相干辐射情形，$w(x, y)$ 是等相位面。相位分布 $Phi(x, y)$ 然后与波前关系为
#eqn("20.1")[$ Phi(x, y) = (2 pi)/lambda dot w(x, y), $]
#noind[其中 $lambda$ 是光平均波长。]

已发展多种不同波前传感技术。干涉装置如 Twyman-Green、共路、横向剪切、Mach-Zehnder 或 Sagnac 干涉仪，可在探测器和光学材料可用的全波长范围应用，前提是相干性足以产生可检测干涉水平。或者，相位梯度测量技术特别是 Hartmann 或 Hartmann-Shack 可用于相干和非相干束。这些仪器测量波前或相位梯度，从中可重建二维相位分布。Hartmann 原理[1]基于把束细分为若干子束(见图20.1右)。这可由放在规则网格上的带针孔不透明屏(Hartmann 传感器)或微透镜阵列(Hartmann-Shack 传感器)完成。后者实现更好辐射收集效率和更宽动态范围。因此 Hartmann-Shack 传感器已广泛用于可见、近红外和紫外辐射。然而由于极紫外和软 X 射线波长没有制造微透镜阵列的透射光学材料，该光谱区只适合使用针孔阵列的 Hartmann 方法。分割阵列产生的斑点分布在距离 $l$ 由位置敏感探测器(最常见 CCD 相机)记录。对被测束和参考波前，在每个子孔径内确定子束质心位置。参考波前优选由良准直激光束(平面波)或良定义球面波提供，例如使用单模光纤输出或衍射针孔后产生的 Airy 图样。斑点质心位移 $Delta x$ 除以距离 $l$ 给出一个子孔径内相对于参考波前的局部波前梯度 $beta_x$(见图20.1右)。通过直接积分或使用 Zernike 或 Legendre 多项式的模态拟合技术，从这些局部梯度重建波前 $w(x, y)$[2,3]，随后校正 tip/tilt 和离焦[1]。波前重建方法详细描述见参考文献。Hartmann 技术相比干涉装置的主要优势是：
• 适用于完全和部分相干束，
• 不要求光谱纯度，
• 相位角 $2 pi$ 增量无模糊，
• 紧凑稳健设计。

Hartmann-Shack 和 Hartmann 波前传感器可成功用于实时激光束表征，因为它们同时(即单脉冲中)记录辐射场波前(方向分布)$w(x, y)$ 和束分布或强度分布 $I(x, y)$[4,5]。后者通过每个子孔径内像素数据求和获得，空间分辨率降低到由分割阵列间距给定。如可见激光辐射所证明，相干源情形知道束分布 $I(x, y)$ 和波前 $w(x, y)$ 允许计算相关束参数[5–7]。为此应用[5,7,8]所述矩方法：从强度分布和局部波前斜率 $beta_(x,y)$ 计算中心二阶空间 $(x, y)$ 和角 $(u, v)$ 矩：
#eqn("20.2")[$ chevron.l x^2 chevron.r = (sum_(i, j)(x_(i j) - chevron.l x chevron.r)^2 I_(i j))/(sum_(i, j) I_(i j)) $]
#eqn("20.3")[$ chevron.l x u chevron.r = (sum_(i, j)(beta_(x i j) - chevron.l beta_x chevron.r)(x_(i j) - chevron.l x chevron.r) I_(i j))/(sum_(i, j) I_(i j)) $]
#eqn("20.4")[$ chevron.l u^2 chevron.r = (sum_(i, j)(beta_(x i j) - chevron.l beta_x chevron.r)^2 I_(i j))/(sum_(i, j) I_(i j)) + (lambda/(2 pi))^2 (sum_(i, j)((partial_x I)^2/I)_(i j))/(4 sum_(i, j) I_(i j)), $]
#noind[其中 $chevron.l x chevron.r$ 和 $chevron.l beta_x chevron.r$ 分别是 $x$ 和 $beta_x$ 的一阶矩[7]；下标 $(i j)$ 表示子孔径。从二阶矩按以下方程计算束宽 $d$、发散角 $theta$、束传播因子 $M^2$、束腰直径 $d_theta$、腰位置 $z_theta$ 和 Rayleigh 长度 $z_R$[7]:]
#eqn("20.5")[$ d = 4 sqrt(chevron.l x^2 chevron.r), quad theta = 4 sqrt(chevron.l u^2 chevron.r) $]
#eqn("20.6")[$ M^2 = (4 pi)/lambda sqrt(chevron.l x^2 chevron.r chevron.l u^2 chevron.r - chevron.l x u chevron.r^2), quad d_theta = (4 M^2 lambda)/(pi theta) $]
#eqn("20.7")[$ z_theta = z_R (chevron.l x u chevron.r)/|chevron.l x u chevron.r| sqrt((d/d_theta)^2 - 1), quad z_R = d_theta/theta. $]
#noind[此外，一旦从 Hartmann 测量知道强度和相位分布，求解 Fresnel-Kirchhoff 积分允许数值传播束，即计算不同传播距离 $z$ 的强度分布[9]:]
$ I(x, y, z) = |(i k)/(2 pi z) integral_(-infinity)^infinity I(x', y') e^(i k w(x', y')) e^(i k[(x - x')^2 + (y - y')^2]/(2z)) dif x' dif y'|. $
#noind[这里 $x, y$ 和 $x', y'$ 是被 $z$ 分隔的两个共面平面中笛卡尔坐标。因此特别可预测束腰位置分布，这对高功率激光多数情形几乎不可直接访问，既由于高强度也由于焦斑尺寸小。]

#figfile("20.2", [左：带集成 tip/tilt 和横向调节的 EUV Hartmann 传感器；插图显示 Hartmann 针孔板特写。右：参考波前($lambda = 13.5$ nm)斑点图样。中央针孔在 tip/tilt 对准时省略], width: 84%)

#text(size: 10.8pt, weight: "bold")[20.2.2 用于 FEL 表征的 EUV 波前传感器]
由于当前运行的(软)X 射线 FEL 基于自放大自发辐射(SASE)过程从噪声建立激光发射，其束特性可逐脉冲显著不同。因此强烈需要单脉冲光子诊断和 FEL 束传播参数在线表征[10,11]。为此与 DESY Photon Science/汉堡合作发展极紫外光谱范围 Hartmann 波前传感器，并应用于 FLASH 自由电子激光光子诊断、束传播和光学对准[12]。该装置设计在 4 到 40 nm 运行，位于 FLASH 可访问波长范围内。它由 20 µm 厚镍箔制成的针孔阵列(Hartmann 板)，带正交排列电铸孔(直径 75 µm，间距 250 µm)，位于 CCD 相机前阵列后 200 mm 距离(见图20.2)。该距离以及 Hartmann 板尺寸代表短波长可达到波前灵敏度与长波长空间分辨率间折中。为把软 X 射线转换为可见光，CCD 芯片涂有荧光涂层(Gd₂O₂S:Tb，发射波长 545 nm)。Hartmann 传感器可横向和 tip/tilt 调节。装置自支撑紧凑(240 mm × 240 mm × 300 mm)，可附在用户实验后。

为 Hartmann 传感器绝对波长处校准，需要独立于上述逐脉冲涨落的合适参考波前。为此通过空间滤波准备球面波前，把衍射针孔(直径几 µm)放在 FEL 束焦点附近。Hartmann 传感器放在该针孔后一定距离，确保其全视场被中央 Airy 盘照明。此后记录参考斑点分布(参见图20.2右)。上述时间稳定球面波也可用于评估 Hartmann 传感器灵敏度。在 FLASH 束线 BL2，记录发射波长 13.8 nm 时 5 µm 针孔后 100 个单 FEL 脉冲系列，确定单脉冲波前重复性。评估均方根偏差 $Delta w_"rms" = 0.12$ nm($lambda/116$)，定义波前传感器可达到测量精度上限。

这些资格测试后，Hartmann 传感器用于分析 FLASH FEL 束，首先无聚焦镜[13]。图20.3显示 BL2 记录波长 7 nm 单脉冲束分布和波前，显示如 SASE 过程典型的相对强逐脉冲涨落。波前鞍状形状指示束像散。然而在减去 tip/tilt 和离焦后计算峰谷($w_"pv"$)和均方根($w_"rms"$)波前像差相对低($w_"rms" approx lambda/10$)。

忽略部分相干影响(参见第20.3节)，可根据上述矩方法(20.8)–(20.11)从测量强度和波前分布计算束传播参数。相应束特性列于表20.1，取 20 个单脉冲平均。尽管观察到像散(腰分离 $x - y = 10$ m)，评估的 $M^2$ 值 1.15 显著低，可解释为小高阶波前展开系数和光滑强度分布。

与这些数据相反，在束线光学后执行波前测量可能产生远不令人满意的结果，由光学不够微调造成。图20.4(左)显示 FLASH BL3 椭球聚焦镜例子：对这个 2 m 焦距镀碳掠入射镜，记录波前的 $w_"pv"$ 和 $w_"rms"$ 值比无聚焦光学高一个数量级以上。然而通过在线波前诊断，EUV Hartmann 传感器允许微调镜对准。如图20.4，光学元件引入的主导强像散可通过实时优化椭球镜俯仰和偏航角完全移除。对准后达到 $w_"pv"$ 12 nm 和 $w_"rms"$ 1.1 nm($< lambda/10$)。

优化聚焦元件微调后，Hartmann 数据的 Fresnel-Kirchhoff 积分允许传播束，如第20.2.1节所述。图20.5显示最近在 FLASH II 对靠近束腰三个 $z$ 位置所得结果[14]。传播分布目前正与 J. Chalupský 等(捷克科学院)在相应位置取的 PMMA 印痕比较。

#figfile("20.3", [FLASH BL2 无聚焦镜单脉冲强度分布和波前($lambda = 7$ nm)], width: 82%)

#tableblock("20.1", [由 Hartmann 数据计算的 FLASH 束参数(BL2,$lambda = 7$ nm)],
 table(columns: (auto, auto, auto), inset: 3pt, align: center, stroke: 0.4pt + luma(160),
  table.header([束参数], [], []),
  [ $w_"pv"$ [nm]], [5.3 ± 0.69], [],
  [ $w_"rms"$ [nm]], [0.67 ± 0.09], [],
  [束传播参数 $M^2$], [1.15 ± 0.08], [],
  [束传播参数 $M_i^2$], [1.23 ± 0.1], [1.1 ± 0.1],
  [束宽 $d$ [mm]], [6 ± 0.2], [4.4 ± 0.1],
  [腰位置 $z_(0,i)$ [m]], [−109.2 ± 0.9], [−99.2 ± 1.4],
  [Rayleigh 长度 $z_R$ [mm]], [3760 ± 484], [5090 ± 731],
  [腰直径 $d_(0,i)$ [µm] 二阶矩], [200 ± 20], [223 ± 25],
  [发散角 $theta$ [µrad]], [55 ± 2], [44 ± 2]))

#figfile("20.4", [在 FLASH 束线 BL3 椭球聚焦镜对准程序不同步骤测量的波前($lambda = 13.3$ nm)。注意起始位置 $w(x, y)$ 尺度放大十倍以考虑非常大初始像散], width: 86%)
#figfile("20.5", [左：FLASH 2(FL24,$lambda = 13.5$ nm)在 KB 光学后约 2 m 用 EUV Hartmann 传感器记录的波前和强度分布；右：把 Hartmann 数据经 Fresnel-Kirchhoff 反向传播到束腰所得分布], width: 90%)

#text(size: 10.8pt, weight: "bold")[20.2.3 高次谐波源束表征]
成功用于 FEL 束表征的 EUV Hartmann 波前传感器也用于研究高次谐波(HHG)源产生的 EUV 辐射。特别是其在 CDI 实验中的应用，恰当对准至关重要，因为只有探测束相位畸变可忽略时才能成功重建相位物体。与 Claus Ropers 组合作，研究 Ti:Saphire 激光第 25 谐波($lambda = 32$ nm)通过结合光谱滤波和聚焦的环形光栅后的传播。Hartmann 传感器放在焦点后，在谐波在光栅上入射角变化时捕获 EUV 波前。如 FEL 束线镜，记录波前初始显示强像散(参见图20.6左)，可通过实时对准最小化。用矩阵方法[15]描述相应束传播与实验数据良好一致，特别是像散腰差(参见图20.6右蓝线)。从理论计算估计可达到束强度作为入射角函数。如预期，最高光子通量在像散像差消失的入射角获得。显然，仅 0.5°轻微失准就导致可达到强度相比最优下降 50%。因此为在随后的 CDI 实验获得短曝光时间并防止重建误差，该对准程序起关键作用。用相应优化 HHG 源，已可能在衍射极限成像测试样品[16]。

#figfile("20.6", [左：HHG 束(第 25 谐波)波前(3D)和强度分布(下)。右：像散腰差 $Delta z$ 和可达到辐照度 $I_"max"$ 作为环形光栅入射角函数。理论曲线 $Delta z(alpha)$(蓝色实线)略高于实验值(蓝点)[15]], width: 88%)

#text(size: 10.8pt, weight: "bold")[20.2.4 X 射线光学热透镜]
除由面形误差或失准给出的光学元件静态像差外，束传播还可由束自身因局部加热和表面变形引入的瞬态波前畸变(热透镜)恶化。为研究该效应对 X 射线光学性能特别是用于 European XFEL/汉堡高功率镜的影响，我们在 ESRF/格勒诺布尔泵浦-探测实验中进行时间分辨波前测量[9]。该研究中 Si 镜样品暴露于强 15 keV 束，其热诱导表面变形通过用 Hartmann-Shack 波前传感器测量反射光学激光探测束波前监测(参见图20.7)。通过重建和反向传播波前，可对每个时间步恢复变形表面。因此产生热凸起的动力学特别是其建立、最大幅度和弛豫，以纳米范围表面高度分辨率分析。对研究 Si 样品，X 射线脉冲串诱导变形为几十纳米量级(峰谷)；获得约 30 µs 弛豫时间常数。数据解释考虑有限元方法模拟结果。由于其稳健性和简单性，该方法可在新 X 射线光源(FEL)找到进一步应用，或更深入理解非平衡条件下高激发材料热力学行为。

#figfile("20.7", [左：在 ESRF 确定高功率 X 射线光学热波前畸变的泵浦-探测装置示意。右：不同 X 射线泵浦与红外探测脉冲延迟下从波前测量重建的 Si 镜表面拓扑。镜上热凸起衰减发生在几十微秒时间尺度], width: 88%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[20.3 用于空间相干诊断的 Wigner 分布]]
除束分布和波前形状外，束横向相干度对最小可达到焦斑尺寸有重要影响。波前和辐照度分布都可从单 shot 实验发现，后者对空间相干度 $gamma$ 不成立，它像互强度 $J$[17]定义在横向位置 $x$ 和相互距离 $s$ 的四维空间。FEL 空间相干测量早期方法利用 Young 双针孔实验[18]，从相应干涉图样条纹可见度导出后者。然而任何实质映射 $(x, s)$ 对需要评估大量针孔布置和图像记录，实验努力效率很低。因此这些测量只对束分布内少数选定点 $x$ 和一个或两个垂直针孔分离向量 $s$ 方向进行。替代方法基于研究束分布中局部强度涨落的横向相关[19]。虽然该方法比 Young 实验更高效，只能指定 $gamma$ 的模。

为确定完整复相干度，采用替代策略恢复互强度 $J(x, s)$，即通过测量 Wigner 分布函数(WDF)$h(x, u)$，表示互相干函数二维傅里叶变换[20]。在展示实验装置和结果前，简要总结所用形式体系的理论背景。

#text(size: 10.8pt, weight: "bold")[20.3.1 理论]
准单色近轴束的 Wigner 分布 $h(x, u)$ 由互强度 $J(x, s)$ 的二维傅里叶变换定义[21]
$ h(x, u) = (k/(2 pi))^2 integral J(x - s/2, x + s/2) e^(i k u dot s) dif s_x dif s_y, $
#noind[其中 $x = (x, y)$ 和 $s = (s_x, s_y)$ 表示垂直于束传播方向平面中空间和 $u = (u, v)$ 角坐标，$k$ 是光平均波数。Wigner 分布 $h$ 及其 4D 傅里叶变换 $hat(h)$ 通过静态无损近轴系统从输入(下标 i)到输出(下标 o)平面的传播，由 $4 times 4$ 光学射线传播 $A B C D$ 矩阵 $S$ 表示[22,23]:]
#eqn("20.8")[$ h_i(D x - B u, -C x + A u) = h_o(x, u) $]
#eqn("20.9")[$ hat(h)_i(A^T w + C^T t, B^T w + D^T t) = hat(h)_o(w, t), $]
#noind[其中 $(w, t)$ 是对应 $(x, u)$ 的傅里叶空间坐标。考虑用于产生相空间投影的光学系统定义参数集 ${p}$，以及在通过相应射线变换矩阵 $S_(p)$ 与任意参考平面连接的位置记录的一组辐照度分布 $I_(p)$，得到：]
#eqn("20.10")[$ integral h_(p)(x, u) dif u dif v = I_(p)(x) quad ("FT" <==> hat(h)_(p)(w, t = 0) = hat(I)_(p)(w)) $]
#noind[由(20.9)和(20.10)[24]:]
#eqn("20.11")[$ hat(h)_"ref"(A_(p)^T w, B_(p)^T w) = hat(I)_(p)(w). $]
#noind[沿束方向($z$ 轴)通过自由空间传播由 $A B C D$ 矩阵]
#eqn("20.12")[$ S_z = mat(1, z; 0, 1) $]
#noind[描述，对应下述实验装置中探测器位置。因此(20.10)变为]
#eqn("20.13")[$ hat(h)_"ref"(w, z dot w) = hat(I)_z(w), $]
#noind[表示傅里叶变换强度分布与束 Wigner 分布间四维映射关系(投影切片定理)。遵循该方程，$hat(h)$ 的相空间由若干 $z$ 位置测量强度分布填充，例如从束焦散扫描获得。随后 $hat(h)$ 的四维逆傅里叶变换给出 Wigner 分布函数。]

全局相干度 $K$ 由
#eqn("20.14")[$ K = lambda^2/P^2 integral h(x, u)^2 dif x dif y dif u dif v $]
#noind[计算($P$ = 束总功率)，互相干函数由二维傅里叶反变换导出]
#eqn("20.15")[$ J(x, s) = integral h(x, u) e^(-i k u dot s) dif u dif v. $]
#noind[相干长度 $l_x$ 和 $l_y$ 分别由 $J(0, 0, s_x, 0)$ 和 $J(0, 0, 0, s_y)$ 半高半宽导出。]

#text(size: 10.8pt, weight: "bold")[20.3.2 实验结果]
如上所述，Wigner 分布可从沿束传播方向强度分布导出。图20.8显示用于 FEL FLASH 焦散测量的相应实验装置。这里聚焦由 2 m 焦距镀碳椭球镜实现。EUV 传感器由通过 10 倍放大显微镜成像到 CCD 芯片的荧光屏组成。电动平移台允许探测器在 $z$ 方向 250 mm 范围移动，覆盖束腰两侧各最多十个 Rayleigh 长度 $z_R$。焦散测量期间，FLASH 在单束团模式波长 $lambda = 25$ nm 运行。通常束腰附近超过 100 个不同 $z$ 位置采集分布。

图20.8显示椭球镜后焦区三个位置 FEL 束分布，指示明显竖直条纹，可归因于镜面残余波纹状起伏[25]，而 $y$ 方向分布平滑得多。焦位置结构消失在均匀分布中。从按上节计算的 Wigner 分布函数，我们按以下方式重建任意位置 $z$ 束分布：$h(x, u)$ 通过(20.8)应用(20.12)传播矩阵 $S_(p)$ 传播，随后由积分 $I_z(x) = integral h_z(x, u) dif u dif v$ 产生束近场。所得平均腰位置重建强度分布如图20.8(右)及相应实验分布。显然测量与重建强度分布良好一致，证实所得 Wigner 分布有效性。从束互相干函数 $J$，应用(20.15)在平均腰位置重建，可计算水平 $l_x$ 和竖直 $l_y$ 相干长度作为一维切片 $J(0, 0, s_x, 0)$ 和 $J(0, 0, 0, s_y)$ 的 HWHM 值。图20.8虚线显示相应椭圆 $s_x^2/l_x^2 + s_y^2/l_y^2 = 1$ 和 $x^2/d_x^2 + y^2/d_y^2 = 1$，分别指示相干面积和总束面积。显然相干长度只对应束直径很小部分。精确值见表20.2。竖直束方向相干性显著大于水平方向。此外全局相干度计算为 $K = 0.032$，揭示 FLASH 束明显低相干。

与现有基于 Young 双缝相干测量比较，相干长度良好一致，但全局相干度低一个数量级。该差异至少部分可解释为 Wigner 评估使用束分布系综，产生平均意义束性质。相反 Young 实验分析单个脉冲，产生相应最大值[18]。另一个导致全局相干低估的问题是用仅标准焦散测量分布的不完整 3D 映射(参见下节)。

#tableblock("20.2", [由 Wigner 测量评估的 FLASH 束传播参数(束腰直径 $d_0$、Rayleigh 长度 $z_R$、束质量因子 $M^2$、相干长度 $l$ 和全局相干度 $K$)],
 table(columns: (auto, auto, auto, auto, auto, auto), inset: 3pt, align: center, stroke: 0.4pt + luma(160),
  table.header([], [$d_0$ [µm]], [$z_R$ [mm]], [$M^2$], [$l$ [µm]], [$K$]),
  [$x$ 方向], [67], [12.2], [8.6], [9.0], [0.032],
  [$y$ 方向], [53], [4.3], [4.6], [11.6], [0.032]))

#figfile("20.8", [左：FLASH Wigner 分布测量实验装置及 $lambda = 25$ nm 束腰附近选定分布。右：平均腰位置束分布测量及由所得 Wigner 分布重建。椭圆指示束面积相干部分], width: 92%)

#text(size: 10.8pt, weight: "bold")[20.3.3 4D Wigner 测量]
上述基于自由空间传播获得束分布(20.13)的 Wigner 分布重建只覆盖相空间 3D 子集，因为 $z$ 是射线传播矩阵(20.12)唯一自由参数。虽然这种降维映射对某些特殊情形足够，例如可分离或准均匀束和零扭曲相干束，但这些条件的有效性并非先验已知。因此建立扩展方法，除探测器 $z$ 位置外，使用像散光学元件取向角 $phi$ 作为映射参数。相应射线矩阵 $S_(z, phi)$ [24,26]根据(20.11)允许完整 4D 相空间映射。包含非旋转对称元件的扩展装置如图20.9。它应用可旋转环形镜，向系统引入第四自由度。因此适当选择测量参数(旋转角、相机位置)，可重建整个 4D Wigner 分布，也对非可分离束。

为测试和验证 4D 方法，使用二极管泵浦 Nd:YVO₄ 激光器在基频波长 $lambda = 1064$ nm(连续波)运行，通过在激光晶体不同横向位置泵浦实现 Hermite-Gaussian 模选择性激发("模发生器")。TEM00、TEM10、TEM02、TEM03 以及 TEM10 和 TEM01 非相干叠加在类似图20.9装置中研究，使用抛光铝环形镜(半径 200 和 300 mm)和标准 CCD 相机作探测器。镜旋转和相机移动由伺服电机实现。每个激光模自动测量总共 410 个束分布，对应 10 个旋转角和 41 个 $z$ 位置。图20.10描绘从所述测量重建的 TEM02 和 TEM03 模 Wigner 分布函数及所分析束预期理论 WDF。显然实验结果与理论良好对应。定量上，预期全局相干度 $K = 1$ 以优于 10% 精度重现。如图20.3所见，其它所研究模也如此。

成功验证后，4D Wigner 方法通过使用环形 MoSi 多层镜(曲率半径 4145 和 4050 mm，参见图20.9)适配 13.5 nm 极紫外波长，用于进一步表征 FEL 束。最近在 FLASH 2 FL24 束线进行首批 WDF 4D 测量。数据对未聚焦束采集，环形镜倾斜角 8°。在电动线性台 250 mm 范围共记录 50 个 $z$ 位置和 10 个旋转角下 500 个分布。此外使用放在 Wigner 装置上游的各种孔径修改束尺寸和空间相干性质。4D Wigner 重建给出初步评估结果：全局相干度 $K$ 在 5 mm 孔径时 $K = 0.1$,3 mm 孔径时 $K = 0.25$，比 3D 方法高一个数量级。为更好与 Young 测量比较，$K$ 的平方根更合适，得出 5 mm 和 3 mm 孔径直径分别 $sqrt(K) = 0.3$ 和 $sqrt(K) = 0.5$。这些值与 Young 双针孔实验干涉条纹对比所得结果定性相当好一致。观察到的更高相干度至少部分可归因于 FLASH II 聚焦光学(高质量 Kirkpatrick-Baez 镜而非 FLASH I 略波纹椭球镜)。进一步澄清工作正在进行。

#figfile("20.9", [Wigner 分布 4D 测量装置], width: 86%)

#figfile("20.10", [使用近红外模发生器对不同 Hermite-Gaussian 束验证 4D Wigner 形式：TEM02 和 TEM03 模理论和实验 Wigner 分布对比], width: 90%)

#tableblock("20.3", [不同 Hermite–Gaussian 束全局相干度 $K$ 理论与实验],
 table(columns: (auto, auto, auto, auto, auto, auto), inset: 3pt, align: center, stroke: 0.4pt + luma(160),
  table.header([], [TEM00], [TEM10], [TEM02], [TEM03], [TEM10 + TEM01]),
  [理论], [1], [1], [1], [1], [0.5],
  [实验], [0.95], [1.06], [0.98], [0.90], [0.46]))

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[20.4 结论与展望]]
已证明紧凑 Hartmann 波前传感器用于 EUV 光谱区发射 FEL 和 HHG 源束表征的可行性。该装置同时记录波前和强度分布，允许通过微调聚焦光学优化束传输。对 FEL 和 HHG 源我们都证明 Hartmann 波前传感器辅助对准可显著减少掠入射镜和光栅诱导的像散焦差。所得波前误差减少导致更高焦斑亮度，从而增强 CDI 性能。FEL FLASH 情形残余波前像差可减少到 $w_"rms" approx lambda/10$。记录单 FLASH 脉冲波前和强度分布，完成 SASE FEL 束涨落分析。从这些数据应用矩方法计算 FLASH 束特征传播参数。Fresnel-Kirchhoff 积分允许数值束传播，特别是分析难以直接测量的腰区分布。未来活动包括与 European XFEL/汉堡合作把 Hartmann 方法扩展到更硬 X 射线，以及通过使用更高动态范围和空间分辨率传感器改善传播特性预测。

此外已证明部分相干辐射传播可由 Wigner 分布函数形式成功描述。与现有研究比较，这无需对束作简化假设。预期所得全面束表征导致 CDI 及相关技术领域进一步改善。把相干信息纳入传播形式将允许成功预测即使相干性较差源的焦强度分布和焦斑尺寸。

#text(weight: "bold")[致谢] 作者感谢 Barbara Keitel 和 Elke Plönjes(DESY Photon Science)在 FLASH 测量期间的支持以及富有启发的讨论。

#refhead()
#refs-list(
 [1. ISO 15367: Lasers and laser-related equipment—test methods for determination of the shape of a laser beam wavefront (2003)],
 [2. Cubalchini, R.: Modal wave-front estimation from phase derivative measurements. JOSA *69*(7), 972–977 (1979)],
 [3. Noll, R.J.: Phase estimates from slope-type wave-front sensors. JOSA *68*(1), 139–140 (1978)],
 [4. Mercère, P., Zeitoun, P., Idir, M., Le Pape, S., Douillet, D., Levecq, X., Dovillaire, G., Bucourt, S., Goldberg, K.A., Naulleau, P.P., et al.: Hartmann wave-front measurement at 13.4 nm with $lambda_"euv"/120$ accuracy. Opt. Lett. *28*(17), 1534–1536 (2003)],
 [5. Schäfer, B., Lübbecke, M., Mann, K.: Hartmann-Shack wave front measurements for real time determination of laser beam propagation parameters. Rev. Sci. Instrum. *77*(5), 053103 (2006)],
 [6. Neal, D.R., Alford, W.J., Gruetzner, J.K., Warren, M.E.: Amplitude and phase beam characterization using a two-dimensional wavefront sensor. In: Third International Workshop on Laser Beam and Optics Characterization, vol. 2870, pp. 72–83. SPIE (1996)],
 [7. Schäfer, B., Mann, K.: Determination of beam parameters and coherence properties of laser radiation by use of an extended Hartmann-Shack wave-front sensor. Appl. Opt. *41*(15), 2809–2817 (2002)],
 [8. ISO 11146: Lasers and laser-related equipment—test methods for laser beam parameters—beam widths, divergence angle and beam propagation factor (1999)],
 [9. Gaudin, J., Keitel, B., Jurgilaitis, A., Nüske, R., Guérin, L., Larsson, J., Mann, K., Schäfer, B., Tiedtke, K., Trapp, A., et al.: Time-resolved investigation of nanometer scale deformations induced by a high flux x-ray beam. Opt. Express *19*(16), 15516–15524 (2011)],
 [10. Kuhlmann, M., Plönjes, E., Tiedtke, K., Toleikis, S., Zeitoun, P., Gautier, J., Lefrou, T., Douillet, D., Mercère, P., Dovillaire, S.B.G., et al.: Wave-front observations at FLASH. Proc. FEL 2006 (2006)],
 [11. Tiedtke, K., Azima, A., Von Bargen, N., Bittner, L., Bonfigt, S., Düsterer, S., Faatz, B., Frühling, U., Gensch, M., Gerth, C., et al.: The soft x-ray free-electron laser FLASH at DESY: beamlines, diagnostics and end-stations. New J. Phys. *11*(2), 023029 (2009)],
 [12. Flöter, B., Juranić, P., Kapitzki, S., Keitel, B., Mann, K., Plönjes, E., Schäfer, B., Tiedtke, K.: EUV Hartmann sensor for wavefront measurements at the free-electron laser in Hamburg. New J. Phys. *12*(8), 083015 (2010)],
 [13. Flöter, B., Juranić, P., Großmann, P., Kapitzki, S., Keitel, B., Mann, K., Plönjes, E., Schäfer, B., Tiedtke, K.: Beam parameters of FLASH beamline BL1 from Hartmann wavefront measurements. Nucl. Instrum. Methods Phys. Res. A *635*(1), S108–S112 (2011)],
 [14. Private communication Barbara Keitel and Elke Plönjes (DESY), to be published in detail elsewhere],
 [15. Mey, T., Zayko, S., Ropers, C., Schäfer, B., Mann, K.: Toroidal grating astigmatism of high-harmonics characterized by EUV Hartmann sensor. Opt. Express *23*(12), 15310–15315 (2015)],
 [16. Zayko, S., Mönnich, E., Sivis, M., Mai, D.D., Salditt, T., Schäfer, S., Ropers, C.: Coherent diffractive imaging beyond the projection approximation: waveguiding at extreme ultraviolet wavelengths. Opt. Express *23*(15), 19911–19921 (2015)],
 [17. Born, M., Wolf, E.: Principles of Optics: Electromagnetic Theory of Propagation, Interference and Diffraction of Light. Cambridge University Press (2000)],
 [18. Singer, A., Vartanyants, I., Kuhlmann, M., Duesterer, S., Treusch, R., Feldhaus, J.: Transverse-coherence properties of the free-electron-laser FLASH at DESY. Phys. Rev. Lett. *101*(25), 254801 (2008)],
 [19. Singer, A., Lorenz, U., Sorgenfrei, F., Gerasimova, N., Gulden, J., Yefanov, O., Kurta, R., Shabalin, A., Dronyak, R., Treusch, R., et al.: Hanbury Brown–Twiss interferometry at a free-electron laser. Phys. Rev. Lett. *111*(3), 034802 (2013)],
 [20. Bastiaans, M.J.: The Wigner distribution function of partially coherent light. Opt. Acta: Int. J. Opt. *28*(9), 1215–1224 (1981)],
 [21. Bastiaans, M.J.: Application of the Wigner distribution function to partially coherent light. JOSA A *3*(8), 1227–1238 (1986)],
 [22. Eppich, B., Mann, G., Weber, H.: Measurement of the four-dimensional Wigner distribution of paraxial light sources. In: Optical Design and Engineering II, vol. 5962, p. 59622D. SPIE (2005)],
 [23. Tran, C., Williams, G., Roberts, A., Flewett, S., Peele, A., Paterson, D., de Jonge, M., Nugent, K.: Experimental measurement of the four-dimensional coherence function for an undulator x-ray source. Phys. Rev. Lett. *98*(22), 224801 (2007)],
 [24. Schäfer, B., Mann, K.: Characterization of an ArF excimer laser beam from measurements of the Wigner distribution function. New J. Phys. *13*(4), 043013 (2011)],
 [25. Mey, T., Schäfer, B., Mann, K., Keitel, B., Kuhlmann, M., Plönjes, E.: Wigner distribution measurements of the spatial coherence properties of the free-electron laser FLASH. Opt. Express *22*(13), 16571–16584 (2014)],
 [26. Mey, T., Schäfer, B., Mann, K.: Measurement of the Wigner distribution function of non-separable laser beams employing a toroidal mirror. New J. Phys. *16*(12), 123042 (2014)],
)
]
