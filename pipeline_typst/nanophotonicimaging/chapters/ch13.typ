#import "../template.typ": *
#chapter(13, "生物细胞与组织的全息成像与层析")[
#chap-author[Tim Salditt、Mareike Töpperwien]
#chap-affil[德国格廷根大学 X 射线物理研究所，Friedrich-Hund-Platz 1,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章综述生物物质基于传播的相位对比成像与层析的近期进展。我们既包括在传播成像直接对比区(大菲涅耳数 $F$)记录的院内微 CT 结果，也包括用同步辐射在全息区获得的纳米尺度相位对比。我们组近期例子说明从细胞层次一直到小动物成像的当前成像能力，重点在三维组织学。
]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[13.1 基于传播的相位对比层析]]
对于穿透块体样品所需的硬 X 射线高光子能量 $E$，吸收对比变得可忽略，相位对比占主导。这很简单是 X 射线折射率 $n(E, r) = 1 - delta(E, r) + i beta(E, r)$ 能量依赖的结果，只要连续近似成立(即散射角小)，它很适合描述 X 射线在物质中的传播。硬 X 射线成像的优势之一是折射率实部的空间分布与相应电子密度 $rho(r)$ 成正比。相位相互作用相对于吸收的主导性由比值 $delta/beta >> 1$ 量化，对软(未矿化)生物组织的低 Z 元素特别大。束流穿过一个分辨率元(边长 $a$ 的体素)所得的相移和振幅衰减分别是 $Delta phi = -k delta a$ 和 $Delta A = exp(-k beta a)$。即使对大长度尺度吸收对比仍足够的材料，如果体素边长 $a$ 减小，也将无法区分结构细节。因此，硬 X 射线高分辨成像总是需要相位对比。因此毫不奇怪，在具有足够部分相干性的 X 射线源出现后，过去二十年中相位对比射线照相与层析的合适实现一直是主要研究目标。

所有相位对比方法都依赖波光学变换，把样品在(部分)相干波前中诱导的相移通过干涉转换为可测量强度图案，综述见[1,2]。使波发生干涉的具体几何与机制可能相当不同。方法可按相位对比阶数分类。零阶方法如 Bonse-Hart 干涉术[3]能测量物体与空参考束间的绝对相移 $Delta phi$。一阶方法如晶体[4]或光栅(Talbot)干涉仪[5,6]对物平面中相位的一阶空间导数 $nabla phi$ 敏感。最后，二阶方法基于与 $nabla^2 phi$ 成正比的对比形成。基于传播的相位对比就是这种情形，物体后衍射束的自干涉与未衰减或弱衰减初级束干涉形成散焦"图像"。作为二阶相位对比方法，传播成像特别适合高空间分辨率。此外，它不需要任何充当"分析器"的光学元件。一阶技术利用数据采集期间被扫描或旋转的光学元件，如晶体干涉仪(衍射增强成像)[4]或光栅(Talbot)干涉仪[5,6]。Talbot 干涉术的一个特殊优势是它除相位信息外还产生额外且完全分离的暗场图像[5]。此外，相位灵敏度非常高。相关的一阶相位对比技术使用边缘照明或编码孔径[7,8]。如 Talbot 干涉术，束流在物平面由周期阵列结构化，产生许多子束。与相位光栅相反，这些子束在空间上分离，物体诱导的其方向微小角变化由具有锐利吸收边缘的探测器在下游记录，不同子束间无干涉。因此，该技术也适用于非相干源情形。最后，在较新变体中，Talbot 光栅被随机散斑产生图案替代[9]。

所有一阶技术的主要缺点是分辨率受限，例如受光栅周期、孔径尺寸或散斑颗粒限制。同时，要采集的图像数相当高，在采集时间和剂量方面可能构成严重挑战。注意层析已需要采集数百甚至数千幅投影图像。因此重要的是使每个投影角的采集数最少，并并行记录足够数量的分辨率元，即使用具有大量像素的探测器，以及分辨率和放大率匹配的光学装置。对于生物样品的高分辨层析，自由空间传播的相位对比因此仍是首选方法。

基于传播成像的一个核心挑战是表述准确高效的相位恢复方案[1,10,11]。这在全息区(小菲涅耳数 $F$)特别困难，此时从物体中任何点衍射的波到达全部或大部分探测器像素。然而高几何放大导致小 $F$，因此由于物平面有效像素尺寸以平方进入[12]，最终总是在全息区。同时，该全息区对小微移具有最高灵敏度。如本章综述，定量相位恢复可通过每个投影一组四次测量完成。Peter Cloetens 及其同事引入的关键概念是在四个不同 $F_i$ 记录图像[10]，例如通过改变样品/探测器位置或光子能量。同时，最初对相位弱变化物体的限制可由迭代算法克服[13,14]。特殊情形中，额外约束如紧支撑[15]、稀疏性[16]或值域和维数约束[17]可把该组减少到单次采集。

简要比较基于传播的相位对比与相干衍射成像(CDI，通常在光学远场进行)也有启发。严格说，远场衍射也可算作"相位对比"技术，因为它由 $delta(r)$ 的傅里叶变换主导，但"相位对比"一词大多只用于全场射线照相，而非衍射成像。那么 CDI 与传播成像如何比较，特别是两者都在小 $F$ 记录衍射图样时?重要的是，全息成像利用散射波 $psi_s$ 与参考波 $psi_0$(放大的初级波)间的干涉项 $2 dot "Re"[psi_s psi_0^*]$，而 CDI 使用远场衍射图样 $psi_s psi_s^*$[18–23]，不与参考波额外混合。这一重要差异改变相位信息在强度图像中的编码方式，包括相位问题的数学性质[24]。此外，在近场成像中，弱散射信号可被放大到远高于残余散射背景信号。这些差异原则上也可能影响剂量-分辨率关系，我们稍后进一步讨论。本章展示基于传播的相位对比成像现已成熟为生物物质三维成像的强大工具。我们既包括院内微 CT 结果(其中部分相干性已足以在传播成像直接对比区(大菲涅耳数 $F$)观察边缘增强)，也包括用同步辐射在全息区的高分辨相位对比。我们组近期对生物细胞和组织的研究作为相位对比成像与层析当前能力的例子。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[13.2 同步辐射纳米 CT：光学、仪器与相位恢复]]
#text(size: 10.8pt, weight: "bold")[13.2.1 锥束全息]
纳米尺度分辨率的 X 射线传播成像需要相应小的 X 射线束焦点，目前只有同步辐射能做到。然后利用焦点后发散锥束照明并在全息区记录。因此我们用"全息"或"全息 X 射线成像"同义指这种高分辨传播成像。束流在相干 X 射线成像领域也称探针，因而其性质对全息成像至关重要。高分辨率和定量相位对比只能由高效纳米聚焦光学、足够相干性和光滑波前实现[25–28]。这些性质对所有相干 X 射线技术都有利，但程度不同。例如远场相干衍射成像(CDI)对波前误差较不敏感，但需要更高相干性[29]。

在全息中，无像差成像依赖波前的准球面性质，因为数据处理中 tacitly 假设球面波前以应用菲涅耳缩放定理[2]。相干探针中的小焦点也保证照明波前的大数值孔径。这直接影响空间分辨率，并在探测器距离有限情形下促进高几何放大 $M$，因而小有效像素尺寸。高分辨全息中焦点到样品距离的典型值在几毫米到几厘米之间。遗憾的是，X 射线纳米聚焦伴随显著波前畸变，不同 X 射线聚焦光学概述见[30]。这些波前伪影违反图像重建过程中对探针的理想化假设，如点源发射或无畸变波前。这些假设的有效性最近已有研究，表明它们导致分辨率和图像质量降低[31,32]。为避免这一点，可使用额外光学滤波和波前清理。或者，相位恢复方案必须推广到非理想照明条件。简言之，需要硬件或软件方案，或两者结合。

对后一种情形，同时探针和物体重建的叠层成像概念最近被推广到近场(传播)成像[26,33–36]。叠层成像算法最初只限于受限探针(但扩展物体)，这是远场相干衍射成像的典型设置[23,37–41]。对扩展照明波前的推广见[36,42]，但需要波前扩散器以增加探针多样性。因此，只能恢复人工修改的波前而非"自然"探针。 [34]引入物体纵向扫描以及[33]结合横向和纵向扫描以在数据中产生多样性，解除了这一限制。由一组 Kirkpatrick-Baez(KB)镜在成像平面产生的照明重建在[35]中为格勒诺布尔欧洲同步辐射装置(ESRF)升级束线 ID16a 给出[43]，在[26]中为 PETRAIII(DESY，汉堡)P10 束线的全息终端站 GINIX(格廷根 X 射线纳米成像仪器，参见图13.1a)[44]给出。作为移动样品的替代，也通过在束流中无任何物体时平移探测器实现探针重建[26]，使用改进的多幅度投影(MMP)方案[31,45,46]。这些方法的缺点是每个层析投影必须记录具有不同样品平移的多幅图像。此外，它们只在空束保持时间稳定时有效。

#figfile("13.1", [安装于 PETRAIII(DESY，汉堡)P10 束线的 GINIX 装置全息成像的实验实现。a X 射线在波荡器中产生并由双晶 Si(111) 沟槽单色器单色化。随后由一组 Kirkpatrick-Baez(KB)镜聚焦。X 射线波导放在 KB 焦平面作为相干滤波器并增加全息成像数值孔径。样品安装在波导后距离 $z_"01"$ 的全电动样品塔上，演化强度分布在样品后距离 $z_"12"$ 的探测平面记录。b 波导可通过组合两个一维器件实现，由碳为引导层的多层结构组成，或在硅片中蚀刻通道并在顶部键合第二片晶圆，得到空气为引导层的闭合通道。c 通过把这些波导引入装置，由 KB 镜表面亚纳米小不规则引起的受扰照明(左)被空间滤波，产生高频变化被抑制的光滑照明(右)。比例尺：0.5 mrad。改编自[47]], width: 98%)

#text(size: 10.8pt, weight: "bold")[13.2.2 波导光学与成像]
避免非理想照明伪影的硬件方案是增加用于相干和波前滤波的光学元件。这可由 X 射线波导完成[48–52]，置于聚焦光学焦平面。由于波导出口处 X 射线焦点比前方小，这也提供增加数值孔径的重要优势。制造具有合适质量的二维限制 X 射线波导的重要挑战由交叉两个平面一维波导[53,54]，或先进光刻技术和晶圆键合[55,56]解决，参见图13.1b，包括带锥形[57]或弯曲波导[58]的先进方案。如[12,14,15,25]所示，X 射线波导为纳米尺度 X 射线成像提供高度相干、良好控制、光滑且准点状照明。波导与一组 KB 镜在成像平面提供照明的比较如图13.1c所示。这种滤波波前对生物组织的二维成像能力在图13.2中以冻干耐辐射奇球菌细胞为例展示。首个使用波导的层析应用在[59]中对细菌细胞演示。此后，由于从波导光学、对准与图像处理程序、记录与探测方案直到相位恢复的不同层面改进，三维图像质量显著提高[14]。生物细胞层析的当前最新水平见[14]，生物组织见[60,61]。

#text(size: 10.8pt, weight: "bold")[13.2.3 剂量-分辨率关系]
基于波导的全息所得分辨率值已达到 50 nm 范围(半周期分辨率)。对光刻测试图案线剖面的拟合给出低至 25 nm 的 FWHM 值，但基于有限数值孔径，两倍该值似乎是更现实的分辨率估计。这仍显著低于叠层成像的典型值，例如同一测试图案在[62,63]中成像为 10–15 nm。注意近场全息成像的分辨率确定值得仔细考虑[64]，并显示远场成像未知的特殊性，如最大理论分辨率对物体在场中位置的依赖。[64]分析也指出数值孔径在全息成像中的重要性。从实验角度，需要现实生物样品上的基准实验，超越针对专门设计测试图表的典型演示，因为这些图表高度对比且高分辨更容易达到。

因此，对同一对象即耐辐射奇球菌细胞，已比较叠层成像与全息重建。该细菌早期曾作为首个演示硬 X 射线叠层成像可用于低对比生物样品的例子[66]。叠层-层析三维重建见[62]，全息成像见[25]，早期全息层析结果见[59]。这些研究指出 X 射线成像产生定量电子密度对比。因此长期争论的细菌拟核中(质量)密度可用定量术语讨论[25,62,66,67]。

这些研究也为剂量-分辨率关系考虑提供起点。令人惊讶的是，它们指出全息在剂量方面相对于(远场)叠层成像的优势。由于实验从不是完全没有不受控参数，该问题也由解析和数值工作研究。从随机二值位图图案开始，比较近场和远场衍射图样的信息含量，以及基于最大似然方法的可重建性随注量变化(可重建性的精确定义见[68])。早期工作已使用随机位图图案和互信息理论的一维模型[69]。更现实的幻影和重建算法在[65]中用于近场和远场相干衍射成像剂量-分辨率关系的数值模拟(参见图13.3)。该研究发现近场相位恢复相对 CDI 有剂量优势。然而这一结论只能针对所使用的特定重建算法。其他比较全息与叠层重建的作者未发现显著差异[70]。数值模拟也考虑了有限部分相干性、多模态波场重建[71]以及相干性-分辨率关系[29]。剂量-分辨率曲线的解析标度以及辐射损伤导致生物对象分辨率极限的实验结果见[72,73]。

#figfile("13.3", [全息与相干衍射成像中的剂量-分辨率关系。a 每像素 200 光子经 RAAR($beta_0 = 0.99$,$beta_max = 0.75$,$beta_s = 150$ 次迭代)200 次迭代后的重建示例，用于近场全息(NFH)和使用支撑与纯相位物体约束的相干衍射成像(CDI)。b 重建的傅里叶环相关。与 1/2-bit 阈值曲线的交点确定可分辨的最大频率。c 分辨率随剂量的函数。比例尺：50 像素。改编自[65]], width: 90%)

#text(size: 10.8pt, weight: "bold")[13.2.4 相位恢复算法]
许多情形中，相位对比实验在直接对比区进行，相位对比效应显现为边缘增强，相位重建可通过沿传播方向 $z$ 对强度输运方程(TIE)线性化完成[74,75]。然而在全息区，相位对比传递因而相位灵敏度最高，这些重建算法失效。Cloetens 及其同事 20 年前提出一种基于对比传递函数(CTF)反演该区相位对比效应的方法[10]。它依赖若干不同菲涅耳数的测量平面，适用于弱吸收或相位缓变的纯相位物体。下一节将详述所谓 CTF 方法及其局限，并介绍一种特别适合以更广适用范围替代 CTF 的迭代方法[13]。在此之前，我们更广泛综述迭代算法近期工作，包括为单距离采集设计或基于不同约束集的方法(另见第6章)。为此我们已假设对迭代投影算法如何工作有一般理解，例如参见基础 X 射线传播与成像教程章。

首先提到所谓 Holo-TIE 算法[12]，它是作用于距源两个略微不同(散焦)距离 $z$ 记录图像的一步直接重建方案。Holo-TIE 把 TIE 方法[75,76]扩展到任意散焦距离 $z$，包括这里讨论的全息区。这很重要，因为 TIE 相位恢复在直接对比区取得很大成功，因此至少有两次记录时可无缝扩展。重要的是，Holo-TIE 不依赖材料组成假设，也不依赖样品光学常数的线性化，而后者是常规非迭代重建方案的典型。 [14]提出初始 Holo-TIE 重建的扩展，作用于在四个不同且精心选择的距离(或菲涅耳数)记录的测量。如有必要进一步提高重建质量，Holo-TIE 重建也可用于初始化迭代算法。

接下来考虑单距离采集的迭代算法。此情形提出所谓改进混合输入输出(mHIO)算法[15]，作为(单距离)X 射线全息图的迭代重建。"改进"指 HIO 在 CDI 中已成熟，并被修改到近场情形。mHIO 使用来自全息重建的支撑估计，慢慢把支撑外相位推向零。重要的是已证明该算法可填补由于振荡 CTF 零点造成的信息损失。因此，任意组成样品都可定相，克服复杂折射率 $n(r) = 1 - delta(r) + i beta(r)$ 的 $delta(r)$ 和 $beta(r)$ 分量耦合的常见假设，严格说这仅对单材料样品成立。mHIO 中支撑估计在[59]中为层析以全自动方式演示。 [77]再次使用相同单距离全息数据和约束，比较 mHIO 方案与 RAAR。迭代正则化 Gauss-Newton(IRGN)方法提供显著改进，对噪声数据达到比 mHIO 更高的分辨率和图像质量[78,79]。 [14]比较全息区不同迭代相位恢复技术，使用数值模拟和生物细胞实验数据。

最后应提到叠层成像算法，它为物体与探针分离困难(例如照明波前出现强度极小值)或约束集不足的情形提供解决方案。例如无支撑约束可用(物体覆盖整个视场)且稀疏性等进一步物体约束也无法应用时就是如此。此情形需要额外数据，例如相对于探针平移物体。对这种扫描序列，叠层成像算法可利用可分离性约束，通常为物体和探针提供高质量重建。然而这以显著增加采集数(约 10 倍或更多)为代价。这对层析不实用，特别是大视场，因为为满足采样准则也需要大量投影角。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[13.3 基于 CTF 的重建及其局限]]
虽然 CTF 相位恢复中相位弱变化假设对未染色生物组织是合理近似[47]，但电子密度方差更大的样品会导致重建相位分布出现伪影。替代相位恢复方法是迭代算法，其中通过物体与测量平面交替传播并应用相应约束(如紧支撑[80])重建相位分布。然而许多样品并非紧支撑，不存在合适相位恢复算法。

[13]引入一种简单迭代交替投影方法填补这一空白，对不满足相位缓变假设的扩展样品提供更优图像质量。输入数据对应 CTF 相位恢复通常使用的同一组测量，图像在 $N = 4$ 个测量平面采集。由于装置锥束几何，这些投影图像在变化放大率因而不同视场记录，必须在相位恢复步骤前相互对准。这可按图13.4所示方案实现。第一步，不同投影缩放到最高放大率记录投影的有效像素尺寸。随后，通过在傅里叶空间中相应投影与其前驱的互相关确定匹配视场[81]。由于源到样品距离变化也导致几何放大率变化，图像在不同菲涅耳数采集，因此出现的干涉条纹在所有投影中变化。由于这会影响图像对准质量，用单步 CTF 重建而非原始投影进行对准可能有利。最后，所有图像裁剪到相同视场，得到有效像素尺寸相同但菲涅耳数不同的投影图像，很适合多距离相位恢复方法应用。

图13.5显示 CTF 方法对均匀物体[82]和有 15 µm 直径聚苯乙烯球二维投影以及 epon 包埋 Golgi-Cox 染色野生型小鼠海马脑切片三维重建[60]的迭代相位恢复结果。两个例子中，CTF 方法由于违反潜在假设导致严重伪影，而迭代方法在重建相位分布上产生更优质量，特别是聚苯乙烯球二维情形。

到目前为止，迭代算法计算时间阻碍其应用于大数据集。然而随着新计算硬件特别是 GPU 的出现，这一限制不再适用，使迭代重建对大量违反 CTF 方法假设的测量可行。

#figfile("13.4", [多距离锥束相位对比成像中使用蝴蝶作为测试对象对准投影图像的程序。a 通过在保持源到探测器距离 $z_"02"$ 不变时在不同源到物体距离 $z_"01"$ 采集图像，可在所得投影达到不同菲涅耳数。然而同时变化的放大率也改变单幅图像的有效像素尺寸和视场。b 为考虑放大率变化，所有图像缩放到最高放大率投影的有效像素尺寸。随后在傅里叶空间相互对准以识别重叠区域。通过相应裁剪所有投影，可得到视场和有效像素尺寸相同但菲涅耳数不同的投影图像，很适合多距离相位恢复方法应用], width: 94%)

#figfile("13.5", [二维和三维中基于 CTF 与迭代相位恢复的比较。a, b 由 CTF 方法得到的 15 µm 直径聚苯乙烯球层相位分布。(a)中红框区域在(b)中更高放大显示。c, d 同一数据集的迭代重建。(d)中放大部分显示由 Matlab unwrap 函数得到的解包裹相位。e, f 通过 CTF(e)以及迭代方法(f)重建投影得到的 Golgi-Cox 染色小鼠海马密度虚拟切片。插图显示矩形标记区域的更高放大。比例尺：100 µm(a, c, d, f)和 15 µm(b, e)。改编自[13]], width: 96%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[13.4 实验室微 CT：仪器与相位恢复]]
基于物体与探测器间自由空间传播的相位对比成像需要高度空间相干性。因此长期被认为仅在大型同步辐射装置可用的成像技术。然而随着微焦点 X 射线源的发展，空间相干性程度可显著提高，因为横向相干长度 $L_perp = lambda z_"01"/s$ 与源到样品距离 $z_"01"$ 成正比，与源尺寸 $s$ 成反比。为观察空间长度尺度 $d$ 物体特征的相位对比效应，源平面必须满足 $L_perp >= d$。样品上注量密度 $I prop s/z_"01"^2$ 直接与源尺寸成正比，因为靶的功率负载与源的线性尺寸 $s$ 成正比(而非其面积!)。因此，若相干条件刚好满足，即物体移动到仍满足相干约束的最小距离 $z_"01" = s d/lambda$，强度最大。把该距离代入注量密度表达式得 $I prop lambda^2/(s d^2)$，表明应减小源尺寸以最大化横向相干性(即使这降低功率)，且波长应增加到与物体透射相容的最大值。

然而相干长度并非唯一需考虑因素。[83]证明物体后衍射效应必须限制在足够小角度，使大小为 $d$ 的物体特征散射的相干波不会散射"出"相干辐射锥。这为散射角 $alpha$ 或等价"剪切长度" $L_"shear" = z_"12" alpha$ 设限。最终得到条件 $L_"shear"/L_perp = (M - 1)s/(M d) < 1$(几何放大率 $M = z_"02"/z_"01"$)。连同 $L_perp/d >= 1$，这必须满足才能使相关相位对比效应可测量。此外，可见度朝更小 $L_"shear"/L_perp$ 和更大 $L_perp/d$ 增加。图13.6a 中，对恒定源尺寸 $"FWHM"_"src" = 10$ µm，绘制比值 $L_"shear"/L_perp$ 随几何放大率 $M$ 和物体特征尺寸 $d$ 的函数。对小于 10 µm 的特征尺寸，横向相干长度因而不够，即使物体被相干照明，因为衍射角会太大，信号不会与初级波在探测平面相干干涉。只有使用低 $M$ 的"逆"几何时，剪切条件 $L_"shear"/L_perp < 1$ 才能对小于 10 µm 特征尺寸满足。

虽然小源尺寸 $s$ 保证实现基于传播相位对比的足够部分相干性，它也损害注量，因为阳极功率负载不能增加而不熔化靶材。为克服这一限制，需要更精细阳极方案，如旋转阳极(参见图13.7a)[84]或由室温液体的 Galinstan 合金组成的液态金属射流(参见图13.7c)[85]。第一种情形，由于电子焦点与阳极材料间相互作用点不断变化，静止热发展减少，从而实现更高光子注量。然而最小焦斑尺寸在约 70 µm 范围。第二种情形，热传递优势与已处于液态的阳极结合，因此电子功率不再受阳极材料熔化限制，且阳极连续再生，允许可蒸发阳极材料的电子功率密度。此外，电子焦斑尺寸可远低于 10 µm。

从准点源发出的发散束及关联几何放大率 $M$ 导致物平面有效像素尺寸 $p_"eff" = p/M$，以及有效传播距离 $z_"eff" = (z_"02" - z_"01")/M$ 和基于菲涅耳缩放定理[2]的有效菲涅耳数 $F_"eff" = p_"eff"^2/(z_"eff" lambda)$。有趣的是，最大有效传播距离为 $0.25 z_"02"$，在放大率 $M = 2$ 达到，而放大率更大或更小时有效传播距离对称减小，见图13.6b。由于有效菲涅耳数也依赖有效像素尺寸，它偏离有效传播距离的对称行为，因此可通过改变几何放大率自由调整。

实验室装置常按对应两种极限情形之一的几何实现(参见图13.7c)。在"锥束几何"中，源到样品距离 $z_"01"$ 相对于样品到探测器距离 $z_"12"$ 小，导致大放大率 $M > 1$；而在"逆几何"中，样品移近探测器，导致小放大率 $M approx 1$。成像系统作为源标准差 $sigma_"src"$(对应高斯源分布)和探测器标准差 $sigma_"det"$ 的函数的分辨率由[86]给出：
#eqn("13.1")[$ sigma_"sys" = sqrt((M - 1)^2 M^(-2) sigma_"src"^2 + M^(-2) sigma_"det"^2). $]
#noind[因此，锥束几何中分辨率受源尺寸限制，而逆几何中探测器分辨率是限制因素。图13.6c 显示系统分辨率作为几何放大率和探测器标准差的函数，对液态金属射流源典型源尺寸($"FWHM"_"src" = 4$ µm 和 $"FWHM"_"src" = 10$ µm)以及旋转阳极源($"FWHM"_"src" = 70$ µm)。显然对较小源尺寸，两种几何都可达到远低于 5 µm 的分辨率，而对较大源尺寸，只有逆几何提供足以分辨小于 10 µm 特征的分辨率。只要有点扩散函数(PSF)标准差约 1 µm 范围的探测器可用，两种 X 射线源的最高分辨率都可在逆几何达到，与探测器分辨率同数量级。这可通过用 XSight Micron(Rigaku，捷克共和国)[47,87](一种透镜耦合高分辨探测器)对吸收测试图案成像实验验证，表明远低于 1 µm 的半周期分辨率可行(参见图13.7b, d)。注意剪切长度和系统分辨率约束产生最大放大率的类似表达式。]

为使实验室层析成像可行，装置应包含全电动样品塔，含一个用于层析扫描的旋转轴、三个位于旋转轴上方的平移用于样品在场中对准，以及一个垂直于光轴的平移用于旋转轴对准。此外，沿光轴的进一步平移可用于改变源到样品距离 $z_"01"$。通过也使探测器垂直于光轴运动，给出旋转轴适当对准的所有相关自由度[47,90,91]。

数据分析从单个投影相位恢复开始，随后层析重建三维体，其中必须考虑装置锥束几何，例如使用 ASTRA 层析工具箱[93,94]提供的 Feldkamp、Davis 和 Kress(FDK)算法实现[92]。如[89]所示，合适相位重建策略遵循 Bronnikov 辅助修正(BAC)[88]，因为该方法对紧凑 X 射线源的非理想束流条件(如低空间相干性和大带通)稳健，提供样品三维密度分布的锐利定量重建(参见图13.8)。实验室可在锥束和逆几何获得的结果更多例子见第13.6节。

#figfile("13.6", [微焦点装置中部分空间相干性与分辨率的考虑。a 相干性对相位对比的影响。由[83]定义的比值 $L_"shear"/L_perp$ 是相位对比效应可见度的指标，更小值对应增强可见度。当 $L_"shear"/L_perp >= 1$，部分相干性不足以使相位对比效应可测量。该比值依赖源尺寸(此处 10 µm)、几何放大率 $M$ 以及感兴趣特征尺寸。注意探测器分辨率等其它重要因素未考虑。b 有效传播距离随逆放大率 $1/M$ 的函数。对给定源到探测器距离 $z_"02"$，最大有效传播距离 $z_"eff,max" = 0.25 z_"02"$，在几何放大率 $M = 2$ 达到。虽然随逆放大率更大或更小对称减小，菲涅耳数根据 $F_"eff" lambda z_"02"/p^2 = 1/(M - 1)$ 单调增加。c 由(13.1)给出的系统分辨率随探测器标准差和几何放大率的函数，对典型源尺寸], width: 96%)

#figfile("13.7", [实验室装置示意。a X 射线由旋转铜阳极微焦点源产生。在源后距离 $z_"01"$，样品放在全电动样品台上，强度分布在样品后 $z_"12" = z_"02" - z_"01"$ 记录。由于源直径相对大，该装置只在逆几何运行。b 此几何中 700 nm 线和间隔在两方向都可分辨，右侧平均线剖面所示。注意水平方向由于源焦斑较小也可识别 600 nm 线和间隔(未显示)。c 不同装置中，X 射线由 Galinstan 为阳极材料的液态金属射流源产生。根据所需分辨率和视场，装置可在锥束($z_"01" << z_"12"$)或逆几何($z_"01" >> z_"12"$)运行。c 逆几何中测试图案 600 nm 线和间隔可二维分辨], width: 96%)

#figfile("13.8", [不同相位恢复方法的比较。a 原始投影结果。上：碘染色球蛛触肢重建虚拟切片。下：其胸部的体渲染，显示单个肌纤维由于物体与探测器间自由空间传播引起的边缘增强效应而呈中空。应用 b MBA [74]、c SMO [75]和 d BAC [88]方法后，可在高信噪比重建定量灰度值，代价是 MBA 和 SMO 情形分辨率下降。只有 BAC 提供与原始数据可比分辨率的重建。比例尺：100 µm。改编自[89]], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[13.5 新颖层析方法]]
#text(size: 10.8pt, weight: "bold")[13.5.1 联合相位恢复与层析重建]
经典相位对比层析中，数据重建顺序进行，即先对单个投影相位恢复，随后层析重建。该重建方案的主要挑战是相位恢复步骤，已发展许多方法，依赖例如强度输运方程线性化[74,75]或自由空间对比传递函数解析形式[10,82]。然而多数情形相位恢复技术需要额外假设，如可忽略吸收、缓变相位或已知紧支撑，以及来自若干测量平面的测量。 [17]引入相位恢复与层析重建的组合，称为"迭代重投影相位恢复(IRP)"，可克服这些限制，从单个重建平面采集的投影重建物体，而不对物体或其支撑的相移与吸收性质作进一步假设。它依赖 Helgason-Ludwig 一致性，即层析投影彼此不独立，因为物体有限尺寸施加系统相关。这有助于特别是低空间频率的定相，而低空间频率在单距离相位恢复中构成重大挑战。IRP 算法一般方案如图13.9a所示。

重建从折射率减量 $delta(r)$ 以及 $beta(r)$ 的三维分布初始猜测开始。通过前向投影，对每个层析角 $alpha$ 获得出射波相位和振幅分布 $Phi_alpha(x, y) prop exp(-k integral z[i delta_alpha(r) + beta_alpha(r)] dif z)$ 的首次迭代，即直接位于物体后的波场。随后每个角的出射波传播到探测平面(菲涅耳传播子 $cal(D)_z$)并强制幅度约束。反向传播然后得到修改的出射波 $Phi'_alpha$。最后一步，从这些修改出射波以类似代数重建技术(ART)的方式重建 $delta(r)$ 和 $beta(r)$ 的三维分布。通过同时强制电子密度为正(对应 $delta(r) > 0$)以及 $beta(r)$ 为正(不产生 X 射线)，可为物体实施额外非限制性约束。这个传播子和投影子的基本序列迭代 $M$ 次，导致一致的层析重建。IRP 算法对钡染色巨噬细胞例子的结果如图13.9b所示[14]。相比标准顺序方案(对所有投影基于 CTF 重建随后滤波反投影)见图(c)，可达到更高信噪比并减少孪生像伪影。

#figfile("13.9", [联合相位恢复与层析重建。a 称为"迭代重投影相位恢复(IRP)"[17]的联合迭代重建算法示意。$P$ 表示层析投影，$D$ 表示菲涅耳传播。b 由 IRP 方案重建的虚拟切片。c 应用 CTF 方法相位恢复和随后滤波反投影(FBP)得到的重建虚拟切片。相比 IRP 方法，可观察到更低信噪比，且由于不完美相位恢复出现孪生像伪影。比例尺：5 µm。改编自[14,17]], width: 92%)

#text(size: 10.8pt, weight: "bold")[13.5.2 基于三维 Radon 变换(3DRT)的层析重建]
如第13.4节讨论，实验室相位对比层析的重大挑战是用实验室源达到足够亮度。为此需要小源尺寸，这常意味着光子注量不足。 [95]引入一种基于三维 Radon 变换(3DRT)而非经典层析中二维 Radon 变换(2DRT)的新颖层析重建方法。3DRT 可帮助解决强度/相干性困境，因为它允许放松两个源维度之一的源尺寸，同时利用较小维度实现分辨率和相干性。

为此已证明，通过适当扩展数据记录方案，特别是绕两个而非一个层析轴旋转，需要 3DRT 的面积积分实验实现成为可能。此方案中，记录投影沿源斑拉长的"低分辨方向"积分。同时，整个三维物体重建的分辨率和对比由垂直的"高分辨方向"决定。3DRT 滤波反投影与二维情形类似通过滤波一维吸收剖面并随后反投影或"涂抹"到三维空间完成。然而注意傅里叶空间中滤波函数为 $k^2$，而二维情形为 $|k|$。图13.10展示 3DRT 重建应用于用各向异性源条件记录的长耳大鼠耳蜗实验数据[96]的例子。(a)中记录投影，水平方向模糊清晰可见。3DRT 重建后，同一角度数值重投影(b)以及虚拟切片(c)显示耳蜗各向同性锐利表示。注意采样方案选择使完整三维傅里叶空间等距采样。然而实际实现中，从各向异性模糊投影在高分辨方向周围 $plus.minus Delta theta$ 扇区提取额外一维剖面产生更好结果。由于这导致单位球非均匀采样，半球划分为 Voronoi 区域用于 3DRT 重建步骤归一化。

3DRT 也可用于相位对比成像，基于例如光栅干涉术、边缘照明或自由空间传播。这在[95]中为传播成像以普通火柴为例演示。在层析重建前按 BAC 算法[88]进行相位恢复。该相位恢复步骤在正弦图上进行，因而在沿低分辨方向积分后采集的一维投影上进行。注意只有各向异性源的高分辨方向提供所需空间相干性。

发展基于 3DRT 重建的一个特殊动机与局部或感兴趣区域层析有关。数学上可证明重建仅依赖 Radon 变换物体函数的局部值，因此重建体之外物体组件引入的伪影(在标准 2DRT 局部层析中常影响图像质量)原则上应被抑制。然而这尚未被数值模拟证实。

#figfile("13.10", [基于三维 Radon 变换的扩展源层析。a 层析重建前经空束修正的长耳大鼠耳蜗投影。顶部条表示源有效宽度。b 重建体数值重投影，显示投影耳蜗锐利图像。c 使用三维 Radon 变换重建体的切片。比例尺：1 mm。改编自[96]], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[13.6 生物组织层析：应用与基准]]
如经典组织学熟知，生理功能由潜在组织结构实现，反过来改变导致不同病理状态，如神经退行性疾病。从整个器官到细胞尺度解读三维组织结构使这些关系及潜在机制定量化。常规方法如组织学切片或电子显微术(EM)伴随连续切片、染色及随后光镜或电镜研究。它们在单个二维切片上提供优秀结果，但三维解剖只能在单个切片对准后确定，导致组织内非各向同性分辨率。除切片或染色程序的伪影外，它们是劳动密集且耗时的技术，阻碍大视场例如整个器官即使中等分辨率的可视化。

为此，基于自由传播的相位对比层析为跨数毫米截面的软组织高分辨成像提供独特能力，并具有几何变焦能力以将选定感兴趣区域可视化到 20–50 nm 体素。变焦层析由改变焦点到样品距离实现，产生可选放大率、分辨率和视场(FOV)的三维重建。若具有低波前畸变的高发散和高相干束可用，变焦能力和剂量效率特别显著。此类波前由优化的 X 射线波导光学提供，如第13.2节所述。结合合适相位恢复算法，挑战性的辐射敏感低对比样品可以最少伪影重建。

本节综述生物组织相位对比 X 射线层析，给出两个不同情形的例子和基准研究。第一，使用(院内)实验室源的相位对比微 CT；第二，使用同步辐射(SR)的纳米 CT。第一种情形以层析在小动物器官尺度阐明，特别是耳蜗[97,98]，以及小动物尺度层析[99]。第二种情形，我们展示小鼠神经(视神经、坐骨神经)层析，显示神经中每个轴突细节如郎飞结和 Schmidt-Lantermann 切迹[100]，哮喘和对照小鼠肺组织[27]，最后人小脑高分辨重建，给出分子层和颗粒层神经元精确位置[61]。最后例子包括同步辐射纳米 CT 和实验室微 CT。

#text(size: 10.8pt, weight: "bold")[13.6.1 耳蜗的三维结构]
小动物模型耳蜗精细复杂解剖成像是理解遗传缺陷引起畸形、指导新治疗和发展人工耳蜗所必需[101,102]，包括新颖光遗传学方法[103]。耳蜗成像非常适合说明相位对比 X 射线成像的特殊优势，因为必须在围绕骨骼的同时可视化软组织和膜。使用同步辐射的耳蜗相位对比层析可克服经典组织学或磁共振成像等成像方法的限制[102,104,105]。然而在实验室源达到足够对比和分辨率构成更大挑战。 [97]中使用精心选择的液态金属射流阳极(参见第13.4节)、高分辨探测器、优化几何和重建算法组合，达到足够对比和分辨率低至 2 µm，使被骨包围的薄膜和神经纤维可视化。重要的是高数据质量允许基于直方图的骨与软组织自动分割。图13.11说明耳蜗内薄膜和神经纤维可视化的对比、数据质量和分辨率。

所展示结果表明实验室 X 射线源的多色照明本身不阻碍高数据质量。然而重建灰度值绝不可视为定量正确。 [88]的相位恢复方法也未正确分离相位与振幅，且宽带通情形下相位或振幅未良定义。束硬效应使甚至(平均)光子能量的有效值也非常可疑。此类问题在物体中存在强吸收材料如金属时往往特别明显。在软组织附近有导线和电子元件的人工耳蜗属于 δ/β 比值差异很大的多材料物体类别。为为此类应用寻找解决方案，[98]基于加速电子与激光光子相互作用(逆 Compton 效应)[106]评估了一类新的窄带紧凑辐射源。作为此类源原型，慕尼黑紧凑光源(MuCLS)在连续可调能谱内产生窄带 X 射线光子[107–109]，为相位对比成像提供非常有用源，缩小传统实验室仪器与同步辐射装置间的性能差距。MuCLS 数据使豚鼠和狨猴耳蜗内功能软组织高质量重建，即使存在具金属元件的电子人工耳蜗。图13.12说明豚鼠耳蜗成像，分辨率约 10 µm[98]。MuCLS 更高且可调的光子能量特别是窄带通原则上允许比传统实验室微焦点 X 射线源更定量的重建值(灰度)。

#figfile("13.11", [耳蜗院内相位对比层析结果。a 小鼠耳蜗三维可视化，骨(棕色，半透明)、基底膜(绿色)、Reissner 膜(黄色)、Rosenthal 管(蓝色)和光纤(灰色)。b 放大视图显示神经组织(橙色)。螺旋神经节神经纤维从骨螺旋板两层间穿出(底层显示品红)。c, d 通过耳蜗内感兴趣区域的切片，显示 c 锥束和 d 逆几何的鼓阶(ST)、基底膜(BM)、前庭阶和蜗管(SVM)及螺旋神经节(SG)。逆几何中更细神经纤维可分辨(见插图)。比例尺：200 µm 和 20 µm(插图)。改编自[97]], width: 94%)

#figfile("13.12", [在 MuCLS 测量的豚鼠耳蜗重建结果。a 通过重建三维体的虚拟切片，高细节显示耳蜗典型解剖特征而无束硬等伪影。特别是 Rosenthal 管(RC)、骨螺旋板(OSL)和血管纹(STV)可识别。插图中对软组织成分优化对比，也可见基底膜(BM)、Reissner 膜(RM)以及由这些膜分隔的相应腔室：鼓阶(ST)、中阶(SM)和前庭阶(SV)。b 部分体的三维渲染，剖面揭示耳蜗内部高细节结构。c, d 耳蜗典型解剖特征分割及半透明显示体渲染以提供背景。注意由于破裂，膜的理论形状由体中典型地标位置导出。分割包括听小骨(锤骨、砧骨和镫骨)、圆窗膜(RWM)以及 OSL、RC、RM 和 BM。比例尺：1 mm。改编自[98]], width: 94%)

#text(size: 10.8pt, weight: "bold")[13.6.2 小动物成像]
下一个例子展示不仅切除器官而且整个小动物都适合基于传播的相位对比层析，即使在紧凑实验室源。这很重要，因为同步辐射源很少直接邻近小动物和生物医学研究设施，束线时间安排限制容易干扰小动物研究需求。相反，把相位对比层析转化到实验室尺度后可处理更广泛的预医学研究应用。

所选例子涉及小动物原位三维肺成像。此前已通过光栅相位对比为该应用演示相位对比[110,111]，但无法达到分辨组织中细小特征的分辨率。随着源、仪器和分析改进，二维[112]和三维[99]基于传播的相位对比成像现在也在小动物层面可行。 [99]展示的合适策略如下：首先以吸收对比记录大范围概览扫描。随后通过改变几何参数并增加装置放大率，以局部层析模式采集相位对比数据集。如[99]所示并在图13.13说明，尽管周围组织相当厚且吸收，肺的细小终末气道和数千小肺泡可在约 5 µm 分辨率分辨。

这些结果需要预硬化优化能谱。因此未来实验在液态射流合金中富集铟或用合适银合金替代将有用。进一步改进使采集时间减少十倍，活体动物相位对比成像将成为可能。实验室源的高可用性因而将支持纵向研究以及必要统计功效。

#figfile("13.13", [a 覆盖整个小鼠胸部的大视场数据集投影(上)，主要显示吸收对比，以及通过放大矩形标记区域得到的相位对比投影(下)。b 大视场测量虚拟切片。插图显示对矩形标记肺区域调整对比后的放大。c 在变焦配置设置得到的虚拟切片，样品-探测器距离增加以获得相位对比。d 应用 Paganin 等[75]提出的相位恢复方法后的同一切片。信噪比提高同时灰度值更定量。e 沿(c)和(d)中所示 6 像素宽线的剖面。相位恢复的正面效应清晰可见。f 大视场测量三维渲染(左)，包含自动分割的骨(灰)、心脏(红)和肺组织(粉)。右为放大重建体三维渲染，带通过体的正交切片和软组织结构渲染。比例尺：2 mm(a 上部和 b)、400 µm(a 下部)和 500 µm(c, d)。改编自[99]], width: 96%)

#text(size: 10.8pt, weight: "bold")[13.6.3 神经的三维虚拟组织学]
周围或中枢神经系统(PNS/CNS)特定神经中动作电位的快速传导由髓鞘实现，髓鞘包围神经内相应平行排列的轴突，导致与周围流体的电绝缘。这些髓鞘包含 CNS 中 150–200 µm、PNS 中长达 1 mm 的髓鞘段[113,114]，随后是无髓鞘间隙称为郎飞结(RN)。这种节段结构导致跳跃传导，动作电位从一个郎飞结传播到下一个，大量钠内流导致信号再生[115]。PNS 髓鞘段内以或多或少规则距离，其致密结构被裂隙中断，即 Schmidt-Lanterman(SL)切迹。

相位对比层析三维虚拟组织学提供探测神经内轴突束空间组织的独特途径，并回答轴突组织和尺寸分布以及不同轴突间 RN 和 SL 相关性问题。 [100]中，整个(未切)视神经、隐神经和坐骨神经从小鼠用高压冷冻制备，使用 ESRF 传统束线 ID22NI 的纳米聚焦 KB 光学扫描。后续工作使用近期 ESRF 升级束线 ID16A [43]以及 PETRAIII 束线 P10 升级 GINIX 终端站[44]展示这些新颖装置对神经层析的适用性[116]。

发现无额外标记或染色的内在电子密度足以识别轴突结构。然而为特异性成像包围轴突的髓鞘，需要四氧化锇染色标记。通过把神经置于发散波导中不同散焦位置，记录整个坐骨神经概览扫描以及相关子结构如郎飞结和 Schmidt-Lanterman 切迹的变焦层析(参见图13.14)。重建与组织学切片和 EM 显微照片非常一致，但提供探测大得多体积并各向同性三维分辨率可视化的明显优势。

#figfile("13.14", [神经相位对比层析。a 四氧化锇染色并琼脂糖包埋小鼠隐神经三维可视化(体素 430 nm)。神经渲染为蓝色，相邻血管为红色。此外显示纵向虚拟切片，由于四氧化锇染色髓鞘高电子密度揭示神经内单个轴突。b EPON 包埋四氧化锇染色小鼠坐骨神经虚拟切片，体素 430 nm。c 同一神经变焦层析虚拟切片(50 nm 体素)，记录于(b)标记区域。d 同一神经 100 nm 体素三维渲染。显示 20 个轴突(青绿)以及通过重建体的虚拟切片。郎飞结染黄色，Schmidt-Lanterman 切迹红色。额外 13 个轴突渲染(黑框)提示这些结与邻近轴突切迹位置间相关。比例尺 50 µm(a)、100 µm(b)和 10 µm(c)。改编自[100]], width: 96%)

#text(size: 10.8pt, weight: "bold")[13.6.4 肺组织中的巨噬细胞]
肺是空气呼吸脊椎动物呼吸系统的主要器官。它使吸入富氧空气与身体心血管系统血液间氧交换成为可能。空气通过气管运输，气管分支为许多支气管和细支气管，最终终止于肺泡。这种解剖结构导致连续表面扩大，使肺泡与周围血管间氧快速交换。与肺相关的主要疾病之一是哮喘，典型症状如咳嗽或气短，其病因和进展仍未完全理解[117]。它导致呼吸道慢性炎症，特别是支气管和细支气管。巨噬细胞是免疫系统一部分，是特殊吞噬细胞，通过摄入有害病原体和其它外来物质保护机体。已知参与过敏性炎症过程[118]，但其在哮喘中的精确作用和潜在机制仍有争议[119]，特别是其迁移性质[120]。

高分辨 X 射线相位对比层析是原位可视化巨噬细胞三维分布的有前途工具。 [27]中，小鼠肺组织切片在 ESRF 传统束线 ID22NI 以及 GINIX 装置成像，体素尺寸 50–430 nm 范围。该研究可视化肺组织复杂三维结构，包括支气管树、肺泡和血管系统(见图13.15)。此外通过高分辨高对比三维可视化研究巨噬细胞分布及其在肺内迁移性质。钡标记使肺泡巨噬细胞相对于解剖结构的精确跟踪成为可能[27,121]。已证明气管内应用的巨噬细胞(MH-S 细胞系[122])主要定位在肺泡上，并能穿透气道腔与实质间的上皮层。

#figfile("13.15", [肺组织相位对比层析。a 在 ID22NI(ESRF)获得哮喘肺组织重建虚拟切片，体素 $p = 430$ nm。硫酸钡颗粒(黑)和脂肪(白)显示与软组织的强密度对比。血管(BV)和支气管(BT)可根据不同壁形态识别。b, c 健康对照肺组织重建虚拟切片，在 GINIX 装置(DESY)以概览扫描(b, 体素 245 nm)和变焦配置(c, 体素 52 nm)测量。变焦扫描位置由(b)中矩形指示。d ID22NI 数据集三维渲染及钡簇(绿)、小 ROI 中肺泡壁(黄)和部分血管(紫)。e, f GINIX 装置层析结果三维可视化。三维渲染显示巨噬细胞中钡聚集体(绿)、部分血管(紫)、支气管壁(黄)和单个巨噬细胞轮廓(蓝)。该细胞在(f 下)更高放大显示。比例尺：100 µm(a)、50 µm(b)和 10 µm(c)。改编自[27]], width: 96%)

#text(size: 10.8pt, weight: "bold")[13.6.5 人小脑神经元位置]
小脑除其它功能外对维持直立姿势和运动协同重要[123]，位于哺乳动物脑后部。与脑最大部分大脑皮层相比，它有显著更高的细胞密度，包含人脑总神经元数的 80%，尽管其重量仅约总脑质量 10%[124]。小脑一般由紧密折叠的小脑皮层组成，包含三层不同层：富细胞颗粒层、低细胞分子层和中间单细胞 Purkinje 细胞层，位于有大量轴突束的白质上方。

通过基于传播的相位对比层析研究小脑细胞构筑需要额外对比增强，因为水化未染色组织不能明确识别密集颗粒层中所有细胞[47]。与在样品特定特征(如小鼠神经髓鞘或小鼠肺巨噬细胞)特异性增加对比的放射对比剂相反，全局对比增强可通过把周围介质替换为较低电子密度介质实现。这使检查常规神经病理样品如常规尸检获得的人脑成为可能，因为固定后它们通常包埋于石蜡中。

[61]中对石蜡包埋人小脑在 GINIX 终端站和实验室逆几何装置进行基于传播的相位对比层析，提供亚细胞水平三维细胞构筑认识(参见图13.16)。为充分利用这种三维虚拟组织学潜力，发展了工作流程以自动定位分子层和颗粒层中小细胞，导致数万(GINIX)到约 180 万细胞(实验室)的分割。这使分析颗粒层神经元空间组织成为可能，例如基于局部密度估计或对相关函数，指出这些细胞强短程有序，表现为局部聚集(参见图13.17)。此外，三维精确细胞位置的可用性允许精确量化细胞分布，揭示颗粒层内最近邻排列的各向异性，受 Purkinje 细胞层主方向支配，这是常规二维组织学无法获得的结果。

#figfile("13.16", [人小脑组织相位对比层析，显示 GINIX 终端站和实验室装置重建。a 同步辐射数据集重建体虚拟切片揭示低细胞分子层(ML)与富细胞颗粒层(GL)界面，包括单细胞 Purkinje 细胞层(PCL)一个细胞。b 实验室数据集相应切片，显示实验室装置可访问更大体，同时保持单细胞识别所需分辨率。右侧显示矩形标记区域放大，对应(a)中同步辐射数据集视场。c 颗粒层细胞(暗红)、分子层(浅红)和 Purkinje 细胞层(灰阶)分割，两个示例 Purkinje 细胞分别从前视和侧视显示。颗粒层和分子层分割自动进行，而 Purkinje 细胞层使用半自动方法。d 实验室数据集相同分割。注意单个 Purkinje 细胞与同步辐射数据集相同，且树突树粗分支已可用实验室装置分辨。比例尺：50 µm(a 和 b 右)和 200 µm(b 左)。改编自(a)[47]和(b–d)[61]], width: 96%)

#figfile("13.17", [人小脑颗粒层细胞分布分析，分别由同步辐射(左列)和实验室装置(右列)获得。a 小脑颗粒层内局部细胞密度分布。通过考虑小体积计算局部密度，细胞内聚集可清晰识别为密度分布热点。随体积增加，细胞密度差异消失，导致颗粒层内几乎均匀密度分布。b 颗粒层细胞角平均对相关函数，揭示约细胞直径一倍和两倍处两个明显峰，表明细胞局部聚集。c 颗粒层最近邻角分布。注意数据集相对于 Purkinje 细胞层对准，使树突树大致位于 xy 平面因而 $theta approx 90 degree$。大多数最近邻明显平行于 Purkinje 细胞树突树分布，角分布在 $theta approx 90 degree$ 出现热点。改编自[61]], width: 96%)

#text(size: 10.8pt, weight: "bold")[13.6.6 展望：时间分辨相位对比层析]
连同探测器技术进步，当前同步辐射源升级到多弯铁消色散晶格及相应亮度增加将为时间分辨(动态)层析提供独特机会。换句话说，数据采集率 $f$ 可能高到足以观察生物物质微观尺度甚至某些情形亚微观尺度的动态过程。本章展示的相位对比成像能力因而可(至少部分)从三维扩展到四维(时间与空间)成像。

要问的第一个问题涉及探测物体动态过程所需时间采样。例如[125]中对非洲爪蟾胚胎进行体内相位对比层析，揭示其原肠胚形成随时间的新方面。该发育时间尺度足够长，使单次层析扫描可视为静态，从而按经典方法通过简单滤波反投影重建数据，并通过以约 10 分钟时间间隔记录若干层析图监测原肠胚形成。

对更快过程，必须发展更精细和广义的记录或分析方案以应对动态层析挑战。在心脏跳动等周期过程特殊情形，采集可门控或触发(硬件或后验软件)以覆盖所考虑运动的不同相位。通过组合在运动相同状态但在不同旋转角记录的投影，可为一个周期内不同时间点生成静态解，例如揭示昆虫飞行中的复杂肌肉运动[126]。然而此类方法对非周期过程失效。

[127]引入一种基于沿动态弯曲路径滤波反投影重建时间分辨过程的方法。只要运动模型可估计，它可考虑短于整个层析图所需时间的非仿射非周期运动。工作流程如图13.18以燃烧火柴为例所示。为监测燃烧过程，在 TOMCAT 束线(SLS, Villigen，瑞士)记录 47 个单层析图，每个 401 个投影，同时火柴以 1.25 Hz 速率连续旋转。 (a)顶部示例正弦图中可观察结构收缩以及燃烧过程引起信号强度下降。通过从正弦图选择 401 个投影区间并执行标准滤波反投影，该过程可近似三维描述，得到下行重建。木质结构形状和特征及燃烧阶段可清晰识别。然而重建显示运动伪影如"条纹"或未闭合形状。这些可通过光流分析[128]估计时间序列中每对相邻切片间垂直于旋转轴的运动来减少。然后该运动模型用于沿动态弯曲路径滤波反投影，如(b)所示，考虑相应层析图时间跨度内样品某些部分的运动。(c)中该方法重建切片与标准滤波反投影比较显示伪影可显著减少，使在微米范围高时间空间分辨率研究燃烧过程动力学成为可能。(d)说明数据四维性质，显示火柴木质部分在 5 个不同时间点的渲染三维结构。

如燃烧火柴简单例子所示，基于先进重建方案的时间分辨相位对比层析使我们观察生物材料和生物物质内部动态过程。进一步改进后，可预期此类过程在多细胞集合体和组织内部直到整个器官和小动物水平的四维重建。

#refhead()
#refs-list(
 [1. Nugent, K.A.: Coherent methods in the X-ray sciences. Adv. Phys. *59*(1), 1–99 (2010)],
 [2. Paganin, D.M.: Coherent X-ray Optics. Oxford University, New York (2006)],
 [3. Bonse, U., Hart, M.: An X-ray interferometer. Appl. Phys. Lett. *6*(8), 155–156 (1965)],
 [4. Chapman, D., Thomlinson, W., Johnston, R.E., Washburn, D., Pisano, E., Gmür, N., Zhong, Z., Menk, R., Arfelli, F., Sayers, D.: Diffraction enhanced X-ray imaging. Phys. Med. Biol. *42*(11), 2015 (1997)],
 [5. Pfeiffer, F., Bech, M., Bunk, O., Kraft, P., Eikenberry, E.F., Brönnimann, C., Grünzweig, C., David, C.: Hard-X-ray dark-field imaging using a grating interferometer. Nat. Mater. *7*, 134–137 (2008)],
 [6. Weitkamp, T., Diaz, A., David, C., Pfeiffer, F., Stampanoni, M., Cloetens, P., Ziegler, E.: X-ray phase imaging with a grating interferometer. Opt. Express *13*(16), 6296–6304 (2005)],
 [7. Munro, P.R.T., Ignatyev, K., Speller, R.D., Olivo, A.: Phase and absorption retrieval using incoherent x-ray sources. PNAS *109*(35), 13922–13927 (2012)],
 [8. Olivo, A., Speller, R.: A coded-aperture technique allowing X-ray phase contrast imaging with conventional sources. Appl. Phys. Lett. *91*(7), 074106 (2007)],
 [9. Zanette, I., Zhou, T., Burvall, A., Lundström, U., Larsson, D.H., Zdora, M., Thibault, P., Pfeiffer, F., Hertz, H.M.: Speckle-based X-ray phase-contrast and dark-field imaging with a laboratory source. Phys. Rev. Lett. *112*(25), 253903 (2014)],
 [10. Cloetens, P., Ludwig, W., Baruchel, J., Van Dyck, D., Van Landuyt, J., Guigay, J.P., Schlenker, M.: Holotomography: quantitative phase tomography with micrometer resolution using hard synchrotron radiation X-rays. Appl. Phys. Lett. *75*(19), 2912–2914 (1999)],
 [11. Gureyev, T.E., Davis, T.J., Pogany, A., Mayo, S.C., Wilkins, S.W.: Optical phase retrieval by use of first Born- and Rytov-type approximations. Appl. Opt. *43*(12), 2418–2430 (2004)],
 [12. Krenkel, M., Bartels, M., Salditt, T.: Transport of intensity phase reconstruction to solve the twin image problem in holographic X-ray imaging. Opt. Express *21*(2), 2220–2235 (2013)],
 [13. Hagemann, J., Töpperwien, M., Salditt, T.: Phase retrieval for near-field X-ray imaging beyond linearisation or compact support. Appl. Phys. Lett. *113*(4), 041109 (2018)],
 [14. Krenkel, M., Toepperwien, M., Alves, F., Salditt, T.: Three-dimensional single-cell imaging with X-ray waveguides in the holographic regime. Acta Crystallogr. A *73*(4), 282–292 (2017)],
 [15. Giewekemeyer, K., Krüger, S.P., Kalbfleisch, S., Bartels, M., Beta, C., Salditt, T.: X-ray propagation microscopy of biological cells using waveguides as a quasipoint source. Phys. Rev. A *83*(2), 023804 (2011)],
 [16. Pein, A., Loock, S., Plonka, G., Salditt, T.: Using sparsity information for iterative phase retrieval in X-ray propagation imaging. Opt. Express *24*(8), 8332–8343 (2016)],
 [17. Ruhlandt, A., Krenkel, M., Bartels, M., Salditt, T.: Three-dimensional phase retrieval in propagation-based phase-contrast imaging. Phys. Rev. A *89*, 033847 (2014)],
 [18. Chapman, H.N., Nugent, K.A.: Coherent lensless X-ray imaging. Nat. Photon. *4*(12), 833–839 (2010)],
 [19. Fienup, J.R.: Reconstruction of a complex-valued object from the modulus of its Fourier transform using a support constraint. J. Opt. Soc. Am. A *4*(1), 118–123 (1987)],
 [20. Marchesini, S.: Invited article: a unified evaluation of iterative projection algorithms for phase retrieval. Rev. Sci. Instrum. *78*(1), 011301 (2007)],
 [21. Miao, J., Charalambous, P., Kirz, J., Sayre, D.: Extending the methodology of X-ray crystallography to allow imaging of micrometre-sized non-crystalline specimens. Nature *400*(6742), 342–344 (1999)],
 [22. Schroer, C.G., Boye, P., Feldkamp, J.M., Patommel, J., Schropp, A., Schwab, A., Stephan, S., Burghammer, M., Schoder, S., Riekel, C.: Coherent X-ray diffraction imaging with nanofocused illumination. Phys. Rev. Lett. *101*(9), 090801 (2008)],
 [23. Thibault, P., Dierolf, M., Bunk, O., Menzel, A., Pfeiffer, F.: Probe retrieval in ptychographic coherent diffractive imaging. Ultramicroscopy *109*(4), 338–343 (2009)],
 [24. Maretzke, S.: A uniqueness result for propagation-based phase contrast imaging from a single measurement. Inverse Probl. *31*(6), 065003 (2015)],
 [25. Bartels, M., Krenkel, M., Haber, J., Wilke, R.N., Salditt, T.: X-Ray holographic imaging of hydrated biological cells in solution. Phys. Rev. Lett. *114*, 048103 (2015)],
 [26. Hagemann, J., Robisch, A.L., Osterhoff, M., Salditt, T.: Probe reconstruction for holographic X-ray imaging. J. Synchrotron Rad. *24*(2), 498–505 (2017)],
 [27. Krenkel, M., Markus, A., Bartels, M., Dullin, C., Alves, F., Salditt, T.: Phase-contrast zoom tomography reveals precise locations of macrophages in mouse lungs. Sci. Rep. *5*, 09973 (2015)],
 [28. Mokso, R., Cloetens, P., Maire, E., Ludwig, W., Buffiere, J.: Nanoscale zoom tomography with hard X-rays using Kirkpatrick-Baez optics. Appl. Phys. Lett. *90*, 144104 (2007)],
 [29. Hagemann, J., Salditt, T.: Coherence-resolution relationship in holographic and coherent diffractive imaging. Opt. Express *26*(1), 242 (2018)],
 [30. Stangl, J., Mocuta, C., Chamard, V., Carbone, D.: Nanobeam X-ray Scattering: Probing Matter at the Nanoscale. Wiley (2013)],
 [31. Hagemann, J., Robisch, A.L., Luke, D.R., Homann, C., Hohage, T., Cloetens, P., Suhonen, H., Salditt, T.: Reconstruction of wave front and object for inline holography from a set of detection planes. Opt. Express *22*(10), 11552–11569 (2014)],
 [32. Homann, C., Hohage, T., Hagemann, J., Robisch, A.L., Salditt, T.: Validity of the empty-beam correction in near-field imaging. Phys. Rev. A *91*, 013821 (2015)],
 [33. Robisch, A.L., Kröger, K., Rack, A., Salditt, T.: Near-field ptychography using lateral and longitudinal shifts. New J. Phys. *17*(7), 073033 (2015)],
 [34. Robisch, A.L., Salditt, T.: Phase retrieval for object and probe using a series of defocus near-field images. Opt. Express *21*(20), 23345–23357 (2013)],
 [35. Robisch, A.L., Wallentin, J., Pacureanu, A., Cloetens, P., Salditt, T.: Holographic imaging with a hard X-ray nanoprobe: ptychographic versus conventional phase retrieval. Opt. Lett. *41*(23), 5519–5522 (2016)],
 [36. Stockmar, M., Cloetens, P., Zanette, I., Enders, B., Dierolf, M., Pfeiffer, F., Thibault, P.: Near-field ptychography: phase retrieval for inline holography using a structured illumination. Sci. Rep. *3*, 1927 (2013)],
 [37. Kewish, C.M., Guizar-Sicairos, M., Liu, C., Qian, J., Shi, B., Benson, C., Khounsary, A.M., Vila-Comamala, J., Bunk, O., Fienup, J.R., Macrander, A.T., Assoufid, L.: Reconstruction of an astigmatic hard X-ray beam and alignment of K-B mirrors from ptychographic coherent diffraction data. Opt. Express *18*(22), 23420–23427 (2010)],
 [38. Maiden, A.M., Rodenburg, J.M.: An improved ptychographical phase retrieval algorithm for diffractive imaging. Ultramicroscopy *109*(10), 1256–1262 (2009)],
 [39. Marchesini, S., Krishnan, H., Shapiro, D.A., Perciano, T., Sethian, J.A., Daurer, B.J., Maia, F.R.N.C.: SHARP: a distributed, GPU-based ptychographic solver. arXiv 1602.01448 (2016)],
 [40. Schropp, A., Boye, P., Feldkamp, J.M., Hoppe, R., Patommel, J., Samberg, D., Stephan, S., Giewekemeyer, K., Wilke, R.N., Salditt, T., Gulden, J., Mancuso, A.P., Vartanyants, I.A., Weckert, E., Schoder, S., Burghammer, M., Schroer, C.G.: Hard X-ray nanobeam characterization by coherent diffraction microscopy. Appl. Phys. Lett. *96*(9), 091102 (2010)],
 [41. Vine, D.J., Williams, G.J., Abbey, B., Pfeifer, M.A., Clark, J.N., de Jonge, M.D., McNulty, I., Peele, A.G., Nugent, K.A.: Ptychographic Fresnel coherent diffractive imaging. Phys. Rev. A *80*(6), 063823 (2009)],
 [42. Stockmar, M., Zanette, I., Dierolf, M., Enders, B., Clare, R., Pfeiffer, F., Cloetens, P., Bonnin, A., Thibault, P.: X-ray near-field ptychography for optically thick specimens. Phys. Rev. Appl. *3*, 014005 (2015)],
 [43. Morawe, C., Barrett, R., Cloetens, P., Lantelme, B., Peffen, J.C., Vivo, A.: Graded multilayers for figured Kirkpatrick-Baez mirrors on the new ESRF end station ID16A. Proc. SPIE *9588*, 958803 (2015)],
 [44. Salditt, T., Osterhoff, M., Krenkel, M., Wilke, R.N., Priebe, M., Bartels, M., Kalbfleisch, S., Sprung, M.: Compound focusing mirror and X-ray waveguide optics for coherent imaging and nano-diffraction. J. Synchrotron Rad. *22*(4), 867–878 (2015)],
 [45. Allen, L.J., Oxley, M.P.: Phase retrieval from series of images obtained by defocus variation. Opt. Commun. *199*, 65–75 (2001)],
 [46. Loetgering, L., Hammoud, R., Juschkin, L., Wilhein, T.: A phase retrieval algorithm based on three-dimensionally translated diffraction patterns. Europhys. Lett. *111*(6), 64002 (2015)],
 [47. Töpperwien, M.: 3D virtual histology of neuronal tissue by propagation-based X-ray phase-contrast tomography. Ph.D. thesis, Universität Göttingen (2018)],
 [48. Fuhse, C., Ollinger, C., Salditt, T.: Waveguide-based off-axis holography with hard X-rays. Phys. Rev. Lett. *97*(25), 254801 (2006)],
 [49. Jarre, A., Fuhse, C., Ollinger, C., Seeger, J., Tucoulou, R., Salditt, T.: Two-dimensional hard X-ray beam compression by combined focusing and waveguide optics. Phys. Rev. Lett. *94*(7), 074801 (2005)],
 [50. Osterhoff, M., Salditt, T.: Coherence filtering of X-ray waveguides: analytical and numerical approach. New J. Phys. *13*(10), 103026 (2011)],
 [51. Pfeiffer, F., David, C., Burghammer, M., Riekel, C., Salditt, T.: Two-dimensional X-ray waveguides and point sources. Science *297*(6), 230 (2002)],
 [52. Salditt, T., Kruger, S.P., Fuhse, C., Bahtz, C.: High-transmission planar X-ray waveguides. Phys. Rev. Lett. *100*(18), 184801–184804 (2008)],
 [53. Krüger, S.P., Giewekemeyer, K., Kalbfleisch, S., Bartels, M., Neubauer, H., Salditt, T.: Sub-15 nm beam confinement by two crossed X-ray waveguides. Opt. Express *18*(13), 13492–13501 (2010)],
 [54. Krüger, S.P., Neubauer, H., Bartels, M., Kalbfleisch, S., Giewekemeyer, K., Wilbrandt, P.J., Sprung, M., Salditt, T.: Sub-10 nm beam confinement by X-ray waveguides: design, fabrication and characterization of optical properties. J. Synchrotron Rad. *19*(2), 227–236 (2012)],
 [55. Hoffmann-Urlaub, S., Höhne, P., Kanbach, M., Salditt, T.: Advances in fabrication of X-ray waveguides. Microelectron. Eng. *164*, 135–138 (2016)],
 [56. Neubauer, H., Hoffmann, S., Kanbach, M., Haber, J., Kalbfleisch, S., Krüger, S.P., Salditt, T.: High aspect ratio X-ray waveguide channels fabricated by e-beam lithography and wafer bonding. J. Appl. Phys. *115*(21), 214305 (2014)],
 [57. Chen, H.Y., Hoffmann, S., Salditt, T.: X-ray beam compression by tapered waveguides. Appl. Phys. Lett. *106*(19), 194105 (2015)],
 [58. Salditt, T., Hoffmann, S., Vassholz, M., Haber, J., Osterhoff, M., Hilhorst, J.: X-ray optics on a chip: guiding X-rays in curved channels. Phys. Rev. Lett. *115*, 203902 (2015)],
 [59. Bartels, M., Priebe, M., Wilke, R.N., Krüger, S., Giewekemeyer, K., Kalbfleisch, S., Olendrowitz, C., Sprung, M., Salditt, T.: Low-dose three-dimensional hard X-ray imaging of bacterial cells. Opt. Nanoscopy *1*(1), 10 (2012)],
 [60. Töpperwien, M., Krenkel, M., Müller, K., Salditt, T.: Phase-contrast tomography of neuronal tissues: from laboratory- to high resolution synchrotron CT. Proc. SPIE *9967*, 99670T (2016)],
 [61. Töpperwien, M., van der Meer, F., Stadelmann, C., Salditt, T.: Three-dimensional virtual histology of human cerebellum by X-ray phase-contrast tomography. PNAS *115*(27), 6940–6945 (2018)],
 [62. Wilke, R.N., Priebe, M., Bartels, M., Giewekemeyer, K., Diaz, A., Karvinen, P., Salditt, T.: Hard X-ray imaging of bacterial cells: nano-diffraction and ptychographic reconstruction. Opt. Express *20*(17), 19232–19254 (2012)],
 [63. Wilke, R.N., Vassholz, M., Salditt, T.: Semi-transparent central stop in high-resolution X-ray ptychography using Kirkpatrick-Baez focusing. Acta Crystallogr. A *69*(5), 490–497 (2013)],
 [64. Maretzke, S.: Locality estimates for Fresnel-wave-propagation and stability of near-field X-ray propagation imaging with finite detectors. arXiv preprint arXiv:1805.06185 (2018)],
 [65. Hagemann, J., Salditt, T.: The fluence-resolution relationship in holographic and coherent diffractive imaging. J. Appl. Crystallogr. *50*(2), 531–538 (2017)],
 [66. Giewekemeyer, K., Thibault, P., Kalbfleisch, S., Beerlink, A., Kewish, C.M., Dierolf, M., Pfeiffer, F., Salditt, T.: Quantitative biological imaging by ptychographic X-ray diffraction microscopy. PNAS *107*(2), 529–534 (2010)],
 [67. Wilke, R.N.: Coherent X-ray diffractive imaging on the single-cell-level of microbial samples: ptychography, tomography, nano-diffraction and waveguide-imaging. Ph.D. thesis, Universität Göttingen (2014)],
 [68. Jahn, T., Wilke, R.N., Chushkin, Y., Salditt, T.: How many photons are needed to reconstruct random objects in coherent X-ray diffractive imaging? Acta Crystallogr. A *73*(1) (2017)],
 [69. Elser, V., Eisebitt, S.: Uniqueness transition in noisy phase retrieval. New J. Phys. *13*(2), 023001 (2011)],
 [70. Du, M., Gursoy, D., Jacobsen, C.: Near, far, wherever you are: simulations on the dose efficiency of holographic and ptychographic coherent imaging. arXiv preprint arXiv:1908.06770 (2019)],
 [71. Hagemann, J., Salditt, T.: Reconstructing mode mixtures in the optical near-field. Opt. Express *25*(13), 13969–13973 (2017)],
 [72. Howells, M.R., Beetz, T., Chapman, H.N., Cui, C., Holton, J.M., Jacobsen, C.J., Kirz, J., Lima, E., Marchesini, S., Miao, H., Sayre, D., Shapiro, D.A., Spence, J.C.H., Starodub, D.: An assessment of the resolution limitation due to radiation-damage in X-ray diffraction microscopy. J. Electron Spectros. Relat. Phenomena *170*(1–3), 4–12 (2009)],
 [73. Huang, X., Miao, H., Steinbrener, J., Nelson, J., Shapiro, D., Stewart, A., Turner, J., Jacobsen, C.: Signal-to-noise and radiation exposure considerations in conventional and diffraction X-ray microscopy. Opt. Express *17*(16), 13541–13553 (2009)],
 [74. Groso, A., Stampanoni, M., Abela, R., Schneider, P., Linga, S., Müller, R.: Phase contrast tomography: an alternative approach. Appl. Phys. Lett. *88*, 214104 (2006)],
 [75. Paganin, D., Mayo, S.C., Gureyev, T.E., Miller, P.R., Wilkins, S.W.: Simultaneous phase and amplitude extraction from a single defocused image of a homogeneous object. J. Microsc. *206*(Pt 1), 33–40 (2002)],
 [76. Nugent, K.A., Gureyev, T.E., Cookson, D.F., Paganin, D., Barnea, Z.: Quantitative phase imaging using hard X-rays. Phys. Rev. Lett. *77*(14), 2961–2964 (1996)],
 [77. Hagemann, J.: X-ray near-field holography: beyond idealized assumptions of the probe. Ph.D. thesis, Universität Göttingen (2017)],
 [78. Maretzke, S.: Regularized Newton methods for simultaneous Radon inversion and phase retrieval in phase contrast tomography. arXiv preprint arXiv:1502.05073 (2015)],
 [79. Maretzke, S., Bartels, M., Krenkel, M., Salditt, T., Hohage, T.: Regularized Newton methods for X-ray phase contrast and general imaging problems. Opt. Express *24*(6), 6490–6506 (2016)],
 [80. Fienup, J.R.: Phase retrieval algorithms: a comparison. Appl. Opt. *21*(15), 2758–2769 (1982)],
 [81. Guizar-Sicairos, M., Thurman, S.T., Fienup, J.R.: Efficient subpixel image registration algorithms. Opt. Lett. *33*(2), 156–158 (2008)],
 [82. Turner, L., Dhal, B., Hayes, J., Mancuso, A., Nugent, K., Paterson, D., Scholten, R., Tran, C., Peele, A.: X-ray phase imaging: demonstration of extended conditions for homogeneous objects. Opt. Express *12*(13), 2960–2965 (2004)],
 [83. Wu, X., Liu, H.: Clarification of aspects in in-line phase-sensitive X-ray imaging. Med. Phys. *34*(2), 737–743 (2007)],
 [84. Rigaku: Microfocus rotating anode X-ray generator (2018). https://www.rigaku.com/en/products/protein/micromax007],
 [85. Hemberg, O., Otendal, M., Hertz, H.M.: Liquid-metal-jet anode electron-impact X-ray source. Appl. Phys. Lett. *83*(7), 1483–1485 (2003)],
 [86. Gureyev, T.E., Nesterets, Y.I., Stevenson, A.W., Miller, P.R., Pogany, A., Wilkins, S.W.: Some simple rules for contrast, signal-to-noise and resolution in in-line X-ray phase-contrast imaging. Opt. Express *16*(5), 3223–3241 (2008)],
 [87. Reichardt, M., Frohn, J., Töpperwien, M., Nicolas, J.D., Markus, A., Alves, F., Salditt, T.: Nanoscale holographic tomography of heart tissue with X-ray waveguide optics. Proc. SPIE *10391*, 1039105 (2017)],
 [88. Witte, Y.D., Boone, M., Vlassenbroeck, J., Dierick, M., Hoorebeke, L.V.: Bronnikov-aided correction for x-ray computed tomography. J. Opt. Soc. Am. A *26*(4), 890–894 (2009)],
 [89. Töpperwien, M., Krenkel, M., Quade, F., Salditt, T.: Laboratory-based X-ray phase-contrast tomography enables 3D virtual histology. Proc. SPIE *9964*, 99640I (2016)],
 [90. Bartels, M.: Cone-beam X-ray phase contrast tomography of biological samples: optimization of contrast, resolution and field of view. Ph.D. thesis, Universität Göttingen (2013)],
 [91. Krenkel, M.: Cone-beam x-ray phase-contrast tomography for the observation of single cells in whole organs. Ph.D. thesis, Universität Göttingen (2015)],
 [92. Feldkamp, L.A., Davis, L.C., Kress, J.W.: Practical cone-beam algorithm. J. Opt. Soc. Am. A *1*(6), 612–619 (1984)],
 [93. van Aarle, W., Palenstijn, W.J., Cant, J., Janssens, E., Bleichrodt, F., Dabravolski, A., De Beenhouwer, J., Batenburg, K.J., Sijbers, J.: Fast and flexible X-ray tomography using the ASTRA toolbox. Opt. Express *24*(22), 25129–25147 (2016)],
 [94. van Aarle, W., Palenstijn, W.J., De Beenhouwer, J., Altantzis, T., Bals, S., Batenburg, K.J., Sijbers, J.: The ASTRA Toolbox: a platform for advanced algorithm development in electron tomography. Ultramicroscopy *157*, 35–47 (2015)],
 [95. Vassholz, M., Koberstein-Schwarz, B., Ruhlandt, A., Krenkel, M., Salditt, T.: New X-ray tomography method based on the 3D radon transform compatible with anisotropic sources. Phys. Rev. Lett. *116*, 088101 (2016)],
 [96. Lohse, L.M., Vassholz, M., Salditt, T.: Tomography with extended sources: theory, error estimates, and a reconstruction algorithm. Phys. Rev. A *96*(6), 063804 (2017)],
 [97. Bartels, M., Hernandez, V.H., Krenkel, M., Moser, T., Salditt, T.: Phase contrast tomography of the mouse cochlea at microfocus X-ray sources. Appl. Phys. Lett. *103*(8), 083703 (2013)],
 [98. Töpperwien, M., Gradl, R., Keppeler, D., Vassholz, M., Meyer, A., Hessler, R., Achterhold, K., Gleich, B., Dierolf, M., Pfeiffer, F., Moser, T., Salditt, T.: Propagation-based phase-contrast X-ray tomography of cochlea using a compact synchrotron source. Sci. Rep. *8*, 4922 (2018)],
 [99. Krenkel, M., Töpperwien, M., Dullin, C., Alves, F., Salditt, T.: Propagation-based phase-contrast tomography for high-resolution lung imaging with laboratory sources. AIP Adv. *6*(3), 035007 (2016)],
 [100. Bartels, M., Krenkel, M., Cloetens, P., Möbius, W., Salditt, T.: Myelinated mouse nerves studied by X-ray phase contrast zoom tomography. J. Struct. Biol., 561–568 (2015)],
 [101. Lareida, A., Beckmann, F., Schrott-Fischer, A., Glueckert, R., Freysinger, W., Müller, B.: High-resolution X-ray tomography of the human inner ear: synchrotron radiation-based study of nerve fibre bundles, membranes and ganglion cells. J. Microsc. *234*(1), 95–102 (2009)],
 [102. Rau, C., Robinson, I.K., Richter, C.P.: Visualizing soft tissue in the mammalian cochlea with coherent hard X-rays. Microsc. Res. Tech. *69*(8), 660–665 (2006)],
 [103. Hernandez, V.H., Gehrt, A., Reuter, K., Jing, Z., Jeschke, M., Schulz, A.M., Hoch, G., Bartels, M., Vogt, G., Garnham, C.W., et al.: Optogenetic stimulation of the auditory pathway. J. Clin. Investig. *124*(3), 1114–1129 (2014)],
 [104. Rau, C., Hwang, M., Lee, W.K., Richter, C.P.: Quantitative X-ray tomography of the mouse cochlea. PLoS ONE *7*(4), e33568 (2012)],
 [105. Richter, C.P., Shintani-Smith, S., Fishman, A., David, C., Robinson, I., Rau, C.: Imaging of cochlear tissue with a grating interferometer and hard X-rays. Microsc. Res. Tech. *72*(12), 902–907 (2009)],
 [106. Huang, Z., Ruth, R.D.: Laser-electron storage ring. Phys. Rev. Lett. *80*, 976–979 (1998)],
 [107. Achterhold, K., Bech, M., Schleede, S., Potdevin, G., Ruth, R., Loewen, R., Pfeiffer, F.: Monochromatic computed tomography with a compact laser-driven X-ray source. Sci. Rep. *3*, 1313 (2013)],
 [108. Eggl, E., Schleede, S., Bech, M., Achterhold, K., Loewen, R., Ruth, R.D., Pfeiffer, F.: X-ray phase-contrast tomography with a compact laser-driven synchrotron source. PNAS *112*(18), 5567–5572 (2015)],
 [109. Gradl, R., Dierolf, M., Hehn, L., Günther, B., Yildirim, A.Ö., Gleich, B., Achterhold, K., Pfeiffer, F., Morgan, K.S.: Propagation-based phase-contrast X-ray imaging at a compact light source. Sci. Rep. *7*, 4908 (2017)],
 [110. Schleede, S., Meinel, F.G., Bech, M., Herzen, J., Achterhold, K., Potdevin, G., Malecki, A., Adam-Neumair, S., Thieme, S.F., Bamberg, F., Nikolaou, K., Bohla, A., Yildirim, A.Ö., Loewen, R., Gifford, M., Ruth, R., Eickelberg, O., Reiser, M., Pfeiffer, F.: Emphysema diagnosis using X-ray dark-field imaging at a laser-driven compact synchrotron light source. PNAS *109*(44), 17880–17885 (2012)],
 [111. Yaroshenko, A., Meinel, F.G., Bech, M., Tapfer, A., Velroyen, A., Schleede, S., Auweter, S., Bohla, A., Yildirim, A.Ö., Nikolaou, K., Bamberg, F., Eickelberg, O., Reiser, M.F., Pfeiffer, F.: Pulmonary emphysema diagnosis with a preclinical small-animal X-ray dark-field scatter-contrast scanner. Radiology *269*(2), 427–433 (2013)],
 [112. Larsson, D.H., Lundström, U., Westermark, U.K., Arsenian Henriksson, M., Burvall, A., Hertz, H.M.: First application of liquid-metal-jet sources for small-animal imaging: high-resolution CT and phase-contrast tumor demarcation. Med. Phys. *40*(2), 021909 (2013)],
 [113. Kirschner, D.A., Blaurock, A.E.: Organization, Phylogenetic Variations, and Dynamic Transitions of Myelin. CRC Press (1992)],
 [114. Siegel, G.J.: Basic Neurochemistry: Molecular, Cellular and Medical Aspects. Elsevier Academic Press (2006)],
 [115. Baumann, N., Pham-Dinh, D.: Biology of oligodendrocyte and myelin in the mammalian central nervous system. Physiol. Rev. *81*, 871–927 (2001)],
 [116. Töpperwien, M., Krenkel, M., Ruhwedel, T., Möbius, W., Pacureanu, A., Cloetens, P., Salditt, T.: Phase-contrast tomography of sciatic nerves: image quality and experimental parameters. J. Phys: Conf. Ser. *849*(1), 012001 (2017)],
 [117. Martinez, F.D.: Genes, environments, development and asthma: a reappraisal. Eur. Respir. J. *29*(1), 179–184 (2007)],
 [118. Moreira, A.P., Hogaboam, C.M.: Macrophages in allergic asthma: fine-tuning their pro- and anti-inflammatory actions for disease resolution. J. Interf. Cytok. Res. *31*(6), 485–491 (2011)],
 [119. Balhara, J., Gounni, A.S.: The alveolar macrophages in asthma: a double-edged sword. Mucosal Immunol. *5*(6), 605 (2012)],
 [120. Mizue, Y., Ghani, S., Leng, L., McDonald, C., Kong, P., Baugh, J., Lane, S.J., Craft, J., Nishihira, J., Donnelly, S.C., et al.: Role for macrophage migration inhibitory factor in asthma. PNAS *102*(40), 14410–14415 (2005)],
 [121. Dullin, C., dal Monego, S., Larsson, E., Mohammadi, S., Krenkel, M., Garrovo, C., Biffi, S., Lorenzon, A., Markus, A., Napp, J., Salditt, T., Accardo, A., Alves, F., Tromba, G.: Functionalized synchrotron in-line phase-contrast computed tomography: a novel approach for simultaneous quantification of structural alterations and localization of barium-labelled alveolar macrophages within mouse lung samples. J. Synchrotron Rad. *22*(1), 143–155 (2015)],
 [122. Mbawuike, I.N., Herscowitz, H.B.: MH-S, a murine alveolar macrophage cell line: morphological, cytochemical, and functional characteristics. J. Leukoc. Biol. *46*(2), 119–127 (1989)],
 [123. Siegel, A., Sapru, H.N.: Essential Neuroscience. Point (Lippincott Williams & Wilkins). Wolters Kluwer Health/Lippincott Williams & Wilkins (2011)],
 [124. Azevedo, F.A.C., Carvalho, L.R.B., Grinberg, L.T., Farfel, J.M., Ferretti, R.E.L., Leite, R.E.P., Lent, R., Herculano-Houzel, S., et al.: Equal numbers of neuronal and nonneuronal cells make the human brain an isometrically scaled-up primate brain. J. Comp. Neurol. *513*(5), 532–541 (2009)],
 [125. Moosmann, J., Ershov, A., Altapova, V., Baumbach, T., Prasad, M.S., LaBonne, C., Xiao, X., Kashef, J., Hofmann, R.: X-ray phase-contrast in vivo microtomography probes new aspects of Xenopus gastrulation. Nature *497*(497), 374–377 (2013)],
 [126. Walker, S.M., Schwyn, D.A., Mokso, R., Wicklein, M., Müller, T., Doube, M., Stampanoni, M., Krapp, H.G., Taylor, G.K.: In vivo time-resolved microtomography reveals the mechanics of the blowfly flight motor. PLoS Biol. *12*(3), e1001823 (2014)],
 [127. Ruhlandt, A., Töpperwien, M., Krenkel, M., Mokso, R., Salditt, T.: Four dimensional material movies: high speed phase-contrast tomography by backprojection along dynamically curved paths. Sci. Rep. *7*(1), 6487 (2017)],
 [128. Liu, C., et al.: Beyond pixels: exploring new representations and applications for motion analysis. Ph.D. thesis, Massachusetts Institute of Technology (2009)],
)
]
