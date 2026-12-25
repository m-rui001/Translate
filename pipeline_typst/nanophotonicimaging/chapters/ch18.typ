#import "../template.typ": *
#chapter(18, "利用高次谐波的偏振敏感相干衍射成像")[
#chap-author[Sergey Zayko、Ofer Kfir、Claus Ropers]
#chap-affil[德国格廷根大学第四物理研究所--固体与纳米结构，Friedrich-Hund-Platz 1,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 激光高次谐波产生(HHG)具有在纳米尺度探测超快动力学的吸引人性质。极紫外和软 X 射线的高次谐波光谱范围($lambda tilde 100$ nm–1 nm,$ℏ omega tilde 10$ eV–1 keV)实现元素特异性，短波长结合高空间相干性允许纳米空间分辨率成像，极短脉冲持续时间可访问快于飞秒($1 "fs" = 10^(-15)$ s)的动力学，所有这一切都在紧凑系统上。本章聚焦高次谐波成像的实验方面。首先展示实验系统和图像重建程序。其次展示本项目所用各种配置的实验结果。最后讨论在此成像努力中起重要作用并有助于纳米尺度成像进步的机制。
]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.1 实验装置]]
高次谐波产生实验装置示意如图18.1。激光系统在 1 kHz 重复率下每脉冲提供高达 8 mJ(脉冲持续时间 40 fs)，中心波长 800 nm。最初只使用激光系统输出功率的一小部分(0.4 到 1 mJ)在氩气中产生高次谐波。用焦距相对较短(20 cm)的透镜聚焦激光束确保场强足以驱动该非线性过程。高效谐波上转换所需典型 Ar 气压超过 30 mbar。然而已在此气压下，大多数谐波产率在仅几毫米内被重新吸收。为减轻产生辐射的再吸收，相互作用区限制在金属毛细管(直径 5–10 mm)内，其非常小的入口和出口孔由激光自钻。只有小孔有利，因为它降低产生室总气压。通常极紫外辐射短吸收长度要求所有实验在高真空条件下进行。HHG 束通过铝滤片后，环形光栅空间色散不同谐波阶并把选定阶重新聚焦到样品。当样品移出束路，所有谐波阶入射到电荷耦合器件(CCD)相机，可通过递归微调以下参数找到最优相位匹配条件以提高 HHG 通量：气压、激光束直径、毛细管相对于激光焦点的位置和激光脉冲啁啾。

实验装置所用铝滤片是 150 nm 厚自支撑箔，分隔产生室和成像系统。它防止产生室粗真空泵油污染，并通过反射阻挡任何可见辐射包括基频激光束进入成像室。根据氧化铝层厚度，滤片在约 30 nm 光谱范围透射率可高达 50%。环形衍射光栅(550 线/mm，焦距 16 cm)空间色散谐波并在其焦平面重新聚焦。所用配置中选择并隔离来自氩气的最亮谐波阶(23 阶，波长 $lambda = 34.8$ nm，位于 HHG 光谱平台区)，由狭缝隔离。样品前狭缝用于减少成像室不必要杂散光。

样品置于谐波束焦点，样品散射光形成衍射图样，在下游距离 15 mm 到 60 mm 用冷却背照 CCD 相机(20 µm 像素，1340 × 1300 阵列)记录。当 CCD 更靠近样品时，散射光以更高数值孔径(NA)采集，可能产生更高空间分辨率。另一方面，为使重建程序收敛，衍射图样必须充分过采样[1]，这要求 CCD 放得足够远。实践中，距离在这两个要求间折中选择。

准二值掩模样品的实验结果总结于图18.2。样品通过聚焦离子束(FIB)蚀刻涂有不同厚度金层的氮化硅膜制备：150 nm(图18.2c, f)、200 nm(图18.2b, e)和 460 nm(图18.2a, d)。左列显示对数尺度的测量衍射图样及插图中相应 SEM 显微图。在短距离记录时，衍射图样中央斑点仅曝光几秒即可过曝光。因此为以足够信噪比(SNR)记录高散射角(携带高空间分辨率信息)并增加数据动态范围，对同一样品捕获并平均若干(5–100)相同衍射图样。衍射图样非中心对称，指示出射波非平凡相位结构。为从相应远场衍射图样获得(重建)样品实空间图像，实现相干衍射成像(CDI)方法。该方法从测量衍射强度恢复散射相位。相位恢复更多一般信息见第6章。CDI 重建的幅度即样品出射面光场分布幅度如图18.2右列(反灰度色图)。

为研究高次谐波源无透镜成像能力，我们设计具有不同空间特征的各种样品。范围从高度稀疏物体(图18.2b, e)到具有大开放区域的结构(图18.2c, f)。后者衍射图样需要极高动态范围，因为中央斑点(主要直接未散射束)相比高散射角分量非常强。这增加数据采集程序复杂性，通常需要物理束流挡块阻挡强中心，并拼接有和没有束流挡块捕获的衍射图样。此外，非稀疏物体情形相位恢复过程变得相当挑战，如下讨论。

#figfile("18.1", [高次谐波辐射无透镜成像实验装置。飞秒激光脉冲聚焦在填充 Ar 或 He 的气室中。产生谐波由环形衍射光栅空间色散并重新聚焦到样品。所得衍射图样用 CCD 相机记录。左侧和右侧分别显示来自 Ar 和 He 的测量光谱], width: 92%)
#figfile("18.2", [使用 35 nm 照明波长对不同样品的相干衍射成像结果。左列 a–c 测量衍射数据。右列 d–f 相应衍射图样的 CDI 重建。重建比例尺为 1 µm，相应 SEM 图像作为插图], width: 94%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.2 实验数据的相位恢复]]
现有探测器只能记录远场强度，相位信息丢失。如第5章讨论，没有该信息可用例如 Kirchhoff 衍射公式把测量远场数据从倒易空间反向传播到实空间。一旦记录远场强度被定相，在远场衍射情形近场信息由傅里叶变换联系。缺失相位问题(见第5章)可用第6章和[2,3]描述的多种成熟迭代相位恢复算法解决。然而现实实验条件下，衍射图像必须首先进行后处理。此外必须定义实空间支撑，这是必要先验知识。我们的方案对每个样品不论形状使用相同程序后处理衍射数据。过程有几步：第一，通过记录并减去无 HHG 束图像即暗图像去除暗计数(来自相机本身不依赖照明的信号)。必要时从测量数据减去暗图像加额外常数偏移。第二，用每个数据集质心居中衍射图样。最后，图像映射到等距离散傅里叶平面即 Ewald 球，以考虑使用平面探测器造成的畸变[4,5]。该修正在高数值孔径时重要。

为确定近场支撑，我们从物体散射信号的自相关即测量远场强度的傅里叶变换开始。更精确支撑可通过自相关函数反卷积获得[6]。根据样品形状，该反卷积支撑可足够紧并准确定义物体透射部分。具有良定义支撑极大简化相位恢复过程。通常随后支撑精化可用"收缩包裹"[7]或用最终重建简单设幅度阈值实现。

为检查相位恢复性能并为实验数据找到最合适重建算法，我们应用并测试多种算法：ER、DM、HIO 和 RAAR，并针对抗噪性作修改[8,9]。对具有固定松弛参数 $beta$ 的 HIO 和 RAAR，我们添加额外约束和平均程序，因为这些方法不易停滞[10]。重建过程从远场相位随机猜测开始进行 2000 步。我们注意到 HIO 和 RAAR 表现显著优于其它算法，而 ER 对多数实验数据不收敛。为在 2000 次迭代运行中找到成功重建，对 RAAR 和 HIO 每步实空间误差(支撑外计数和)与前两步误差比较。或者可比较重建远场幅度与测量数据计算远场误差。若发现误差局部极小，保存相应重建，目的只保留误差最小的十个重建。所有迭代完成后，对应误差最低十个极小值的十个重建平均作为最终重建[10]。注意平均程序只在相对低 SNR 录制数据集必要[11]。

对扩展(基于自相关的)支撑，为一致收敛需实空间施加正性约束并限制相位变化小于 $pi$。我们发现多次重建图像有用，如上所述，成功重建为下一次重建提供更紧支撑。新支撑由高于某阈值的重建幅度确定。更紧支撑加速并改善收敛，从而正性约束可放松或完全移除。或者，在收缩包裹方法[7]中，基于自相关的支撑在首次重建运行期间每隔给定步数把支撑收缩到只包含高于某阈值的区域，反复重新定义。然而该技术需要更多微调参数，特别是非稀疏物体。

如果支撑良定义，我们发现 RAAR(见第6章 6.25)是所测试算法中最佳重建方法。从接近 1 的松弛参数 $beta$ 开始，前几十步后逐渐降到 0.5。此情形算法每次一致收敛到非常相似或相同解，使多图像平均冗余(见第18.6节图18.11 PRTF)[10]。

注意上述程序在线性过采样 4 甚至更低衍射数据执行，无需更过采样比处理噪声[12]。通过更大距离记录和/或使用更小像素 CCD 和/或成像更小样品增加过采样比，给衍射数据添加信息冗余，因而 CDI 变得更耐噪。对给定分辨率(逆数值孔径)更小结构相位恢复成像还有两个优势：降低源相干性要求[13,14]以及散射信号动态范围。动态范围降低是因为更小部分束保持未散射，因而衍射图中央斑点饱和效应较轻。因此，来自更小样品的衍射图相位恢复过程即使衍射数据低 SNR 或带宽不足，也可能对给定波长、CCD 像素尺寸和 NA 收敛到合理解。这方面，叠层成像[15]在许多情形可成为高效方法。叠层成像中记录同一物体多幅衍射图——受限照明每次移位一幅。每次采集中照明区域间大实空间重叠给数据提供额外冗余，相比 CDI 单幅衍射图缓解相位恢复。显然这种额外冗余以增加曝光时间、稳定性和样品相对束定位要求为代价。

过采样比是 CDI 先决条件，但样品形状也可能极大影响相位恢复收敛。首先，稀疏物体具有较少未知值数据点，即实空间支撑内待确定值的像素数较少。此外，良定义稀疏物体提供准确自相关支撑——成功重建关键步骤。这由于更紧支撑进一步减少未知数，并"禁止"重建在支撑内移动。支撑内重建位置不确定性导致重建图像模糊，特别是使用非停滞算法并结合多重建平均时。这方面，自相关中具有 delta 函数(单像素或接近)交叉相关项的物体(测量远场强度的逆傅里叶变换)对相位恢复有显著改善。第18.5节用钻在研究样品附近的小全息参考孔演示该特征。

上述参数还影响相位恢复所需步数。例如在类似实验条件下，基于 RAAR 的重建仅 50 多步就准确(图18.2b, e 数据在第18.5节)，或需要数百到数千次迭代(图18.2a, c, d, f)。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.3 实验结果]]
图18.2中重建与 SEM 显微图良好一致。然而进一步检查实验结果揭示场和相位调制，初看可能不是二值不透明透射掩模所预期。有趣的是，即使非常类似实验条件，文献中未识别或报道此类调制。这可能是因为所达到空间分辨率不足以准确分辨如此小特征。此情形，实验结果解释以及所达到空间分辨率估计可能误导。下面展示这些调制起源与光传播及物体(此情形不透明二值掩模)内多重散射相关。

重建场——样品出射面场分布——与入射场分布和物体非标量透射函数乘积相关。虽然 Si₃N₄ 和金在极紫外波长都是光学厚介质，通过样品去除区域传播的光可表示为离散传播本征模之和，等价于电磁波在波导中传播。这些模式通过样品传播到出射面，在那里散射并自由传播到探测器。显然出射面波是这些传播模式的叠加，重建图像中观察到的调制来自多模干涉。下面用有限元建模和半解析解进行二维和三维数值模拟证实实验发现。

图18.3a 显示光通过不同宽度平板波导的二维数值模拟，几何类似实验条件(图18.2d 中三条实线 L1–L3 标记)。材料性质和波长也与实验相同。图18.3a 右列用红色虚线绘出数值模拟的波导出射面场分布。蓝色实线描绘从 CDI 重建中 L1–L3 线剖面得到的实验场值。类似地，图18.2f 中红虚线矩形标记结构可近似为不同宽度二维平板波导，并可模拟预期出射面场分布。图18.3c 底部蓝色实线和红色虚线是 C1、C2、C3 标记区域实验和模拟线剖面。图18.3b, e 所示结构单个特征(波导)纵横比不如图18.2d, f 所示结构高。因此这里用二维平板波导模型近似结构不准确，需要三维模拟。图18.3b 比较两个不同波导预期出射面场(左，用三维有限元建模模拟)与实验测量(右，来自图18.2e 重建)。再次如其它样品，重建场分布与模拟数据高度一致。

关于极紫外频率波导以及 CDI 重建出射面模式拍频根本原因的进一步认识，来自使用本征模展开对结构内模式传播的半解析解。图18.4a 展示金包层平板波导前三个本征模场分布(场剖面)。图18.4b 显示这些模式通过 700 nm 长波导的计算透射随波导宽度函数。这里 TE 和 TM 模分别对应平行和垂直于包层的偏振。我们注意对称波导只支持偶数阶模。如预期，高阶模在窄波导中经历更强阻尼。因此这些模式在出射面的相对强度由波导尺寸支配，由此叠加产生的波导出口强度分布对非常类似几何例如微小宽度差可强烈不同。

类似地，照明波长影响出口平面模式分布。图18.5 说明同一物体用 30 nm(a, c)和 47 nm(b, d)波长成像的实验结果。放大区域(插图)强调重建场差异。较长波长获得图像主要含基模，而 30 nm 波长图像显示复杂模式拍频剖面。值得注意的是该特征已从相应衍射图样明显看出，因为 47 nm 波长从样品散射的最大空间频率(具有足够 SNR 的空间频率)远低于图18.5a 用 30 nm 照明所得。较长波长高阶波导模由于物体内多重散射强烈阻尼，不能通过结构到出射面，因此在远场图像和重建中缺失(严重抑制)。显然对如此高纵横比结构或与照明波长可比结构，CDI 重建锐度限于透射的最高本征模。因此使用不考虑此类结构中波传播效应的刀口技术可能导致强高估。然而注意当高空间频率未在远场完全记录，即超出 CCD 边缘时，也可观察类似模式拍频剖面。远场强度此类截断确定重建图像空间分辨率上限。

为获得高空间分辨率需在高 NA 收集数据。然而多数情形高散射角信噪比可能很弱，这将限制可被相位恢复算法准确重建的最大空间频率，从而限制所达到空间分辨率。图18.6 演示这一点，同一结构两幅衍射图样在相同波长(35 nm)和相同 NA(0.5)记录。上行显示 5 s 记录的单幅衍射图样及相应重建。下行是 200 次单独曝光平均(HDR 数据)，高散射角 SNR 提高(见插图)。更高 SNR 效应也印在相应 CDI 重建，显示更锐利图像。虽然两个重建都与 SEM 显微图良好一致，来自 HDR 数据的第二个 CDI 重建包含第一个重建无法分辨的更精细特征。这是因为来自较小特征的衍射信号在更高角度散射，那里 SNR 明显更低。通过多曝光平均增加动态范围在高散射角获得更好 SNR 并改善空间分辨率，尽管两幅图像相同 NA 记录。显然，无论 NA 多高，衍射图样质量差和/或相位恢复不准确都阻碍高分辨成像。

#figfile("18.3", [实验结果解释：极紫外波导。a 对实验所用波长和材料光在平板波导中传播的数值模拟。波导尺寸对应(a)中 L1、L2、L3 和(c)中 C1、C2、C3 标记样品区域。蓝色实线——测量数据，红色虚线——模拟数据。b 实验条件下不同尺寸矩形波导光传播三维模拟。c 同(a)], width: 92%)
#figfile("18.4", [用于解释图18.3实验结果的波导解析解。a 对称平板波导前三个允许本征模场剖面。b 700 nm 长金波导对垂直(TM)和平行(TE)入射偏振的模式透射], width: 82%)
#figfile("18.5", [使用照明波长 30 nm(a, c)和 47 nm(b, d)的相干衍射成像。高阶模阻尼已从远场衍射图样明显看出，并在 CDI 重建中准确重现], width: 92%)
#figfile("18.6", [高动态范围数据相干衍射成像证明高散射角 SNR 对重建质量的影响。注意来自非 HDR(上)低 SNR 衍射数据无法分辨波导模式拍频图样的精细特征。改编自[10]], width: 86%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.4 偏振依赖性]]
图18.4b 显示金包层波导内波传播模拟。如第18.3节讨论，对相对窄波导(小于 70 nm)，高阶模可完全阻尼，而基模仍可以相对低损耗透射。狭缝越窄，偏振各向异性越强，即平行(TE 模)和垂直(TM 模)于波导壁的偏振透射差越大。TM 偏振更强抑制可解释为垂直场更深穿透到金包层，在那里经历指数衰减。有趣的是这种偏振依赖透射效应与垂直偏振透射的线栅偏振器相反。

为研究该现象及极紫外辐射纳米成像效应，我们设计并制备具有相同 50 nm 宽狭缝角排列的结构，蚀刻在涂金 Si₃N₄ 膜中。结构 SEM 图像见图18.7a。图18.7b 所示衍射图样用 S 偏振照明在 35 nm 波长记录。相应 CDI 重建(出射场强度)见图18.7c。重建揭示平行于场偏振的狭缝明显比垂直于电场的狭缝亮。图18.7d 绘出通过每个狭缝的场强度作为狭缝取向与偏振间角函数，与 imperfect polarizer 的 Malus 定律比较。重建场(红圈)和测量角度远场(蓝三角)准确遵循预测图样。对多个线偏振态测量以验证偏振依赖仅来自样品且狭缝确实相同。与远场图样无法分离平行狭缝贡献相反，重建图像强度信息提供每个狭缝单独信息。基于 CDI 重建定量信息和此类结构模拟偏振依赖，我们估计狭缝宽度为 52 nm。

该实验给高次谐波源无透镜成像带来三点认识：
1. 极紫外和软 X 射线区标量投影近似无效。相反，CDI 可用于准确定量映射纳米尺度偏振各向异性和波导效应。
2. 具有纳米狭缝排列的结构在单次采集测量中提供入射极紫外光偏振态信息，相比传统反射基偏振计只能从各种角度系列测量估计入射偏振[16]。图18.7a 所示偏振分析器在未来需要优化极紫外光偏振态的实验中证明非常有用。
3. 仅具有平行纳米狭缝阵列的结构可作为极紫外辐射有效偏振器，如图18.8 演示。这里衍射图样只含来自平行于狭缝偏振分量的可检测散射信号。通过旋转样品和旋转入射偏振验证偏振各向异性。

#figfile("18.7", [极紫外观测偏振。a 具有纳米狭缝结构的 SEM 图像。狭缝宽度相同。b 对数尺度衍射图样。c 从(b)由 CDI 获得样品出射面重建强度。d 实验数据分析显示通过纳米狭缝偏振依赖透射。实验数据来自 CDI 重建和衍射图样(红圈和蓝三角)。线为 imperfect polarizer 的 Malus 定律], width: 90%)
#figfile("18.8", [极紫外辐射偏振器。a 具有典型宽度 40 nm 纳米狭缝结构的 SEM 图像。结构展示高消光比 TE/TM 模偏振依赖透射], width: 78%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.5 使用高次谐波辐射的磁光成像]]
任意偏振高次谐波产生近期发展[17,18]允许访问 X 射线磁圆二色性(XMCD)。重要 3d 铁磁体 Fe(52 eV)、Co(60 eV)和 Ni(75 eV)的 M 边吸收线位于典型基于 Ti:Sapphire 放大激光的 HHG 源光谱范围内[19,20]，使用软 X 射线 HHG 源可访问额外材料(例如 Gd,145 eV)[21]。圆偏振 HHG 由气体(通常 He)中双色激光场产生。激光场结合基频激光及其二次谐波 $lambda = 800$ nm 和 $lambda = 400$ nm。驱动场圆偏振且旋向相反，因此高次谐波选择定则要求每第三阶谐波被抑制，而允许谐波为圆偏振[17,22]。本项目实现两种圆偏振高次谐波产生方案，如[17,18]所述。我们发现后一方案即在线 MAZEL-TOV(MAch-ZEhnder-Less for Threefold Optical Virginia spiderwort)装置稳健可靠，因为其固有透射几何。该装置相比涉及 Mach-Zehnder 干涉仪的方案大幅简化对准过程。使用单个四分之一波延迟器设置双色场偏振可直接控制气体中激光偏振，因而控制 HHG 偏振。例如倾斜表面反射可导致入射 TE 或 TM 偏振幅度或相位不等，恶化激光圆偏振度。对 XMCD 对比检测，直接偏振控制至关重要——把四分之一波片(QWP)延迟器翻到 45°或 −45°即可把圆偏振 HHG 旋向从左旋翻到右旋。此外，MAZEL-TOV 装置可直截了当微调再碰撞过程，允许访问任何圆偏振谐波阶，甚至包括通常抑制的谐波阶(例如 36, 39, ...)[23]。

高次谐波磁成像实验方案如图18.9。HHG 源基于第18.3节所述装置并作修改[20,24]。第一，Ar 气替换为 He,He 具有更高电离势因此产生更高谐波阶[25]。特别是可访问 He 和 Ne 中第 38 谐波阶，提供钴 M 边最佳 XMCD 对比[26]。优选 He 而非 Ne，因为价格显著更低，更小吸收系数可能产生更亮谐波和更好束质量。然而在 He 驱动 HHG 所需脉冲能量(2–3.5 mJ)高于 Ar，因为更高电离势和更高相位匹配气压。第二，圆偏振 HHG 需使用 MAZEL-TOV 装置。该装置插在聚焦透镜后，把线偏振驱动激光场转换为双色反向旋转场。最后，相互作用区即基频束焦点定位在离衍射光栅更远处。这允许照明光栅上更多狭缝，改善环形光栅光谱色散。增加色散改善样品区束时间相干性，从而允许更高空间分辨率[1]。我们注意此前第18.3节实验估计单色性 $lambda/(Delta lambda)$ 大于 500，对应空间分辨率低至约 30 nm[1,12]。磁光成像实验中单色性增加以实现改善分辨率——超过 20 nm。更近期发展中，样品用基频束复制品($lambda = 800$ nm)照明，相对于 HHG 束受控时间延迟。该泵浦-探测添加允许把成像实验与飞秒时间分辨率结合，实现纳米尺度超快磁动力学电影。

为从非磁背景分离磁信号，记录两个相反旋向衍射图样(比较图18.9和18.10 中 L 和 R，分别对应左旋和右旋圆偏振第 38 谐波照明)。HHG 旋向(L vs. R)通过把 MAZEL-TOV 装置四分之一波片从 45°旋转到 −45°容易完成。每个旋向，结合两个曝光时间增加衍射图样动态范围。长曝光——每旋向最多 10 分钟——提供中高散射角衍射图样足够 SNR。短曝光(通常几幅各几秒图像)捕获低散射角无饱和效应。例如图18.10a 所示衍射图样由 10 分钟曝光散射数据与 24 帧 5 s 曝光平均组成。衍射图样适当缩放并拼接形成高动态范围单幅衍射图样。最后按第18.1节所述准备重建。

磁光图像所用相位恢复过程类似第18.2节。作为实空间支撑，使用衍射图样单次交叉相关。由于磁光实验使用参考孔，交叉相关包含结构准确副本，从而极大改善相位恢复算法收敛。带参考孔样品所需 RAAR 步数可减到约 100。FTH 与 CDI 结合允许单步傅里叶变换直接低分辨但耐噪重建，以及高分辨 CDI 重建。磁结构实验结果总结于图18.10。第一，记录左旋和右旋圆偏振照明两个衍射图样(比较(a)中 L 和 R，对数尺度显示)。第二，测量远场强度单次傅里叶变换提供全息重建(傅里叶变换全息——FTH)。最后从 FTH 导出实空间支撑，协助迭代相位恢复恢复高分辨图像。图18.10b 显示全息重建磁光幅度。由于样品有四个参考孔，FTH 重建样品八个副本——每个参考孔一个重建及其复共轭。源自最小参考孔(直径约 200 nm)的磁光幅度(上)和相位(下)对比见图18.10c。磁相位对比是左右旋 HHG 旋向记录重建间相位差。相应磁光对比 CDI 重建基于 RAAR 算法如图18.10d。FTH 和 CDI 重建都显示相同磁畴图样。CDI 重建分辨率明显更高(低于 50 nm)，因为它受记录远场高 NA 限制，而 FTH 重建分辨率由预钻参考孔设定。值得注意的是，此情形 CDI 重建在上下磁化间具有多个类二值转变，图像广大区域畴转变区低于单像素。由于此 Co/Pd 多层结构畴壁宽度预期为 10 nm 到 15 nm，它可作为更高分辨成像测试样品，甚至低于照明波长($lambda_"38th" = 21$ nm)，以研究 HHG 磁成像能力。

原则上可减小参考孔尺寸以提高傅里叶变换全息空间分辨率。然而通过小参考孔透射光强度因窄通道传播效应显著更低(见第18.3节)。结果需要更长曝光时间。此外制造窄参考孔是技术挑战，限制实验重复性。FTH 中方便方法是使用尺寸略变化的参考孔。这样在分析散射数据时可确定可达到空间分辨率(孔尺寸)和图像对比(孔透射)。后面节展示向样品添加大且强散射参考孔以几种方式协助 CDI 重建[20]。第一，从交叉相关确定支撑容易得多，引入参考孔时相位恢复算法收敛更快。第二，弱散射信号与强参考场干涉增强弱信号，使其可在仪器噪声水平之上检测[27,28]。与 FTH 相反，参考孔尺寸在 CDI 实验分辨率确定中起次要作用。为证明，我们设计类似结构，参考孔大于待观察特征尺寸。

图18.11 显示直径 4 µm 视场中 Co/Pd 多层堆叠蠕虫状畴成像，掩模中参考孔直径 500–600 nm。这些直径是磁畴典型尺寸两倍，比 CDI 重建图像最终分辨率大一个数量级。图18.11a 显示左旋圆偏振记录衍射图样，图18.11b 显示相应 CDI 重建场幅度。注意图像以真实像素分辨率呈现并含单像素量级特征。图18.11c 表示相位对比二色图像，即两个相反旋向记录重建比值角。尽管参考孔太大无法通过 FTH 分辨单个磁畴，CDI 通过在高 NA 找远场相位成功恢复高分辨信息。为估计所达到空间分辨率，使用相位恢复传递函数(PRTF)[29]。这里 PRTF 计算为从随机初始猜测相位开始的 20 个重建平均远场相位。图18.11d 描绘相位恢复过程在整个远场一致。重建相位达到超过 15 逆 µm，对应空间分辨率优于 33 nm。然而由于衍射图样在 CCD 物理边缘截断从刚超过 10 µm 开始，可声称空间分辨率由该值定义为 50 nm(单像素分辨率)。

#figfile("18.9", [使用高次谐波辐射的纳米尺度磁成像实验装置。a 实验方案。b 用 MAZEL-TOV 装置定制的圆偏振双色场产生测量光谱。每第三阶谐波(例如 ..., 30, 33, 36, ...)抑制表明谐波圆偏振。环形光栅把谐波聚焦到样品平面，狭缝选择第 38 谐波(59 eV)，它提供 Co 最佳 XMCD 对比。为隔离磁光信号记录两个衍射图样——一个左旋一个右旋圆偏振 HHG 束。样品包括感兴趣区域(中央孔径)，四个全钴参考孔提供强参考场，在远场与磁性样品散射干涉], width: 96%)
#figfile("18.10", [使用高次谐波辐射纳米尺度磁畴无透镜成像。a 左旋(L)和右旋(R)圆偏振第 38 谐波记录全息衍射图样。b 全场傅里叶变换全息(FTH)重建。c FTH 恢复的磁光吸收(上)和相位对比(下)重建。空间分辨率估计在 150 nm 到 200 nm 间。d 通过 CDI 重建的磁光吸收和相位对比。使用 CDI，空间分辨率达到低于 50 nm], width: 94%)
#figfile("18.11", [使用大参考孔磁成像。a 左旋圆偏振记录全息衍射图样。插图强调高散射角非常好的散斑可见度。b 单旋向照明(a)的 CDI 重建。图像含磁和非磁贡献。c 磁相位对比 CDI 重建，即隔离 XMCD 信号。d 从随机初始猜测开始的 20 个重建 PRTF，表明所有记录空间频率一致收敛。e 参考孔出射场(插值)显示波导和傅里叶截断效应强强度调制], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.6 二色成像]]
在参考孔中传播的极紫外光经历与第18.3节所述相同波导效应(参见图18.11e)。中央孔径边缘附近也注意类似效应(参见图18.11d)。通常照明场中波效应降低图像质量并添加仅与成像方案(所用波长和样品几何的菲涅耳数)相关伪影[11]。相反，二色成像提供独特显微类型，可在重建图像中消除这些效应。当磁化图由两个相反旋向(L 和 R 旋向)重建图像比值获得时，伪影消失。二色对比把磁(二色)信号从非磁背景隔离。

图18.12 显示中央孔径一部分(左下四分之一)对左旋和右旋圆偏振照明标记 L 和 R。每个旋向图像表现单像素量级精细强度调制，主要在孔径边缘附近。这些精细调制是真实的但在二色图像中相互抵消(图18.12右图 L/R 比值)，前提是相反旋向重建准确叠加。为以亚像素精度一致定位两个重建，方便匹配其远场相位低阶矩(即全局相位和相位梯度)。为此我们完全重建一个旋向记录数据，并用其远场相位作为相反旋向衍射图样相位恢复初始猜测。由于二色分量只是远场小分量，从相反旋向远场相位开始只需少数迭代即可完全相位恢复。这提供磁性样品稳健可靠成像，而没有重建位移和波导效应拖影伪影。

#figfile("18.12", [二色成像消除波导和边缘衍射伪影。左和中图像是左(L)和右(R)旋圆偏振照明吸收对比重建。观察到来自边缘衍射效应的波调制，无法与磁信号分离。右图——二色图像——L/R 比值把磁信号从非磁贡献隔离], width: 80%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[18.7 信号增强机制]]
视场附近强参考或辅助波对记录衍射数据有利。特别是来自多个参考孔的强散射场在 CCD 探测器上与弱磁光散射信号干涉。因此携带磁信息的光子可在仪器噪声之上检测，曝光时间可大幅减少。图18.13 比较来自同一结构但参考场强度不同的两幅衍射图样。参考孔小时(左)，信号主要含来自中央孔径低角散射，高分辨信息被埋没在噪声中丢失。参考孔大时(右)，有意义部分光通过它们并散射到更高角度，使信号高于相机仪器噪声水平。因此该辅助场通过干涉把弱磁光散射提升到噪声之上。此例中参考孔大时波导散射高两个数量级，意味着通过干涉磁光信号增强近一个数量级。

#figfile("18.13", [通过与强参考波干涉的信号增强效应。(左)具有非常窄参考孔(亚 100 nm)样品衍射图样。(右)具有大参考孔(500–600 nm)同一样品衍射图样。较大参考孔在高散射角产生高信噪比。弱磁光信号按强参考强度平方根缩放，因为它是干涉效应。由于参考孔允许辅助场覆盖整个 CCD，弱信号在记录衍射图样全程被放大到噪声之上，可重建高分辨图像], width: 90%)

#text(weight: "bold")[致谢] 感谢 Eike Mönnich 对第18.2节所用相位恢复算法发展、实现和推进的支持。感谢 Felix Schulze 对第18.3节解释实验结果所用三维模拟的支持。

#refhead()
#refs-list(
 [1. Miao, J., Ishikawa, T., Anderson, E.H., Hodgson, K.O.: Phase retrieval of diffraction patterns from noncrystalline samples using the oversampling method. Phys. Rev. B *67*(17), 174104 (2003)],
 [2. Fienup, J.R.: Phase retrieval algorithms: a comparison. Appl. Opt. *21*(15), 2758–2769 (1982)],
 [3. Luke, R.: Relaxed averaged alternating reflections for diffraction imaging. Inverse Probl. *21*(1), 37–50 (2005)],
 [4. Raines, K.S., Salha, S., Sandberg, R.L., Jiang, H., Rodríguez, J.A., Fahimian, B.P., Kapteyn, H.C., Du, J., Miao, J.: Three-dimensional structure determination from a single view. Nature *463*(7278), 214–217 (2010)],
 [5. Sandberg, R.L., Raymondson, D.A., La-o-vorakiat, C., Paul, A., Raines, K.S., Miao, J., Murnane, M.M., Kapteyn, H.C., Schlotter, W.F.: Tabletop soft-x-ray Fourier transform holography with 50 nm resolution. Opt. Lett. *34*(11), 1618 (2009)],
 [6. Fienup, J.R., Crimmins, T.R., Holsztynski, W.: Reconstruction of the support of an object from the support of its autocorrelation. J. Opt. Soc. Am. *72*(5), 610 (1982)],
 [7. Marchesini, S., He, H., Chapman, H.N., Hau-Riege, S.P., Noy, A., Howells, M.R., Weierstall, U., Spence, J.C.H.: X-ray image reconstruction from a diffraction pattern alone. Phys. Rev. B *68*(14), 140101 (2003)],
 [8. Giewekemeyer, K., Thibault, P., Kalbfleisch, S., Beerlink, A., Kewish, C.M., Dierolf, M., Pfeiffer, F., Salditt, T.: Quantitative biological imaging by ptychographic X-ray diffraction microscopy. Proc. Natl. Acad. Sci. USA *107*(2), 529–534 (2010)],
 [9. Martin, A.V., Wang, F., Loh, N.D., Ekeberg, T., Maia, F.R.N.C., Hantke, M., van der Schot, G., Hampton, C.Y., Sierra, R.G., Aquila, A., Bajt, S., Barthelmess, M., Bostedt, C., Bozek, J.D., Coppola, N., Epp, S.W., Erk, B., Fleckenstein, H., Foucar, L., Frank, M., Graafsma, H., Gumprecht, L., Hartmann, A., Hartmann, R., Hauser, G., Hirsemann, H., Holl, P., Kassemeyer, S., Kimmel, N., Liang, M., Lomb, L., Marchesini, S., Nass, K., Pedersoli, E., Reich, C., Rolles, D., Rudek, B., Rudenko, A., Schulz, J., Shoeman, R.L., Soltau, H., Starodub, D., Steinbrener, J., Stellato, F., Strüder, L., Ullrich, J., Weidenspointner, G., White, T., Wunderer, C.B., Barty, A., Schlichting, I., Bogan, M.J., Chapman, H.N.: Noise-robust coherent diffractive imaging with a single diffraction pattern. Opt. Express *20*(15), 16650 (2012)],
 [10. Zayko, S., Mönnich, E., Sivis, M., Mai, D.D., Salditt, T., Schäfer, S., Ropers, C.: Coherent diffractive imaging beyond the projection approximation: waveguiding at extreme ultraviolet wavelengths. Opt. Express *23*(15), 19911 (2015)],
 [11. Zayko, S.: Nanoscale waveguiding studied by lensless coherent diffractive imaging using EUV high-harmonic generation source. PhD Thesis, Georg-August-Universität Göttingen (2016)],
 [12. Sandberg, R.L., Paul, A., Raymondson, D.A., Hädrich, S., Gaudiosi, D.M., Holtsnider, J., Tobey, R.I., Cohen, O., Murnane, M.M., Kapteyn, H.C., Song, C., Miao, J., Liu, Y., Salmassi, F.: Lensless diffractive imaging using tabletop coherent high-harmonic soft-X-ray beams. Phys. Rev. Lett. *99*(9), 098103 (2007)],
 [13. Chen, B., Abbey, B., Dilanian, R., Balaur, E., Van Riessen, G., Junker, M., Tran, C.Q., Jones, M.W.M., Peele, A.G., McNulty, I., Vine, D.J., Putkunz, C.T., Quiney, H.M., Nugent, K.A.: Diffraction imaging: the limits of partial coherence. Phys. Rev. B *86*(23) (2012)],
 [14. Spence, J., Weierstall, U., Howells, M.: Coherence and sampling requirements for diffractive imaging. Ultramicroscopy *101*(2-4), 149–152 (2004)],
 [15. Rodenburg, J.M., Hurst, A.C., Cullis, A.G., Dobson, B.R., Pfeiffer, F., Bunk, O., David, C., Jefimovs, K., Johnson, I.: Hard-X-ray lensless imaging of extended objects. Phys. Rev. Lett. *98*(3), 034801 (2007)],
 [16. Zayko, S., Sivis, M., Schäfer, S., Ropers, C.: Polarization contrast of nanoscale waveguides in high harmonic imaging. Optica *3*(3), 239–242 (2016)],
 [17. Fleischer, A., Kfir, O., Diskin, T., Sidorenko, P., Cohen, O.: Spin angular momentum and tunable polarization in high-harmonic generation. Nat. Photonics *8*(7), 543–549 (2014)],
 [18. Kfir, O., Bordo, E., Ilan Haham, G., Lahav, O., Fleischer, A., Cohen, O.: In-line production of a bi-circular field for generation of helically polarized high-order harmonics. Appl. Phys. Lett. *108*(21) (2016)],
 [19. Kfir, O., Grychtol, P., Turgut, E., Knut, R., Zusin, D., Popmintchev, D., Popmintchev, T., Nembach, H., Shaw, J.M., Fleischer, A., Kapteyn, H., Murnane, M., Cohen, O.: Generation of bright phase-matched circularly-polarized extreme ultraviolet high harmonics. Nat. Photonics *9*(2), 99–105 (2014)],
 [20. Kfir, O., Zayko, S., Nolte, C., Sivis, M., Möller, M., Hebler, B., Sai, S., Kanth, P., Steil, D., Schäfer, S., Albrecht, M., Cohen, O., Mathias, S., Ropers, C.: Nanoscale magnetic imaging using circularly polarized high-harmonic radiation (2017)],
 [21. Fan, T., Grychtol, P., Knut, R., Hernandez-Garcia, C., Hickstein, D.D., Zusin, D., Gentry, C., Dollar, F.J., Mancuso, C.A., Hogle, C.W., Kfir, O., Legut, D., Carva, K., Ellis, J.L., Dorney, K.M., Chen, C., Shpyrko, O.G., Fullerton, E.E., Cohen, O., Oppeneer, P.M., Milosevic, D.B., Becker, A., Jaron-Becker, A.A., Popmintchev, T., Murnane, M.M., Kapteyn, H.C.: Bright circularly polarized soft X-ray high harmonics for X-ray magnetic circular dichroism. Proc. Natl. Acad. Sci. *112*(46), 14206–14211 (2015)],
 [22. Alon, O.E., Averbukh, V., Moiseyev, N.: Selection rules for the high harmonic generation spectra (1998)],
 [23. Kfir, O., Zayko, S., Nolte, C., Mathias, S., Cohen, O., Ropers, C.: Attosecond-precision coherent control of electron recombination in the polarization plane. In: CLEO, p. FM3D.2. Optical Society of America (2017)],
 [24. Zayko, S., Kfir, O., Nolte, C., Sivis, M., Möller, M., Ganss, F., Hebler, B., Steil, D., Schäfer, S., Albrecht, M., Cohen, O., Mathias, S., Ropers, C.: Nanoscale imaging of magnetic domains using a high-harmonic source. In: CLEO, p. FW1H.8. Optical Society of America (2017)],
 [25. Popmintchev, T., Chen, M.C., Bahabad, A., Gerrity, M., Sidorenko, P., Cohen, O., Christov, I.P., Murnane, M.M., Kapteyn, H.C.: Phase matching of high harmonic generation in the soft and hard X-ray regions of the spectrum. Proc. Natl. Acad. Sci. USA *106*(26), 10516–10521 (2009)],
 [26. Valencia, S., Gaupp, A., Gudat, W., Mertins, H.C., Oppeneer, P.M., Abramsohn, D., Schneider, C.M.: Faraday rotation spectra at shallow core levels: 3p edges of Fe, Co, and Ni. New J. Phys. *8* (2006)],
 [27. Noh, D.Y., Kim, C., Kim, Y., Song, C.: Enhancing resolution in coherent X-ray diffraction imaging. J. Phys.: Condens. Matter *28*(49), 493001 (2016)],
 [28. Shintake, T.: Possibility of single biomolecule imaging with coherent amplification of weak scattering X-ray photons. Phys. Rev. E *78*(4), 041906 (2008)],
 [29. Chapman, H.N., Barty, A., Marchesini, S., Noy, A., Hau-Riege, S.P., Cui, C., Howells, M.R., Rosen, R., He, H., Spence, J.C., et al.: High-resolution ab initio three-dimensional X-ray diffraction microscopy. JOSA A *23*(5), 1179–1200 (2006)],
)
]
