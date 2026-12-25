#import "../template.typ": *

#h1([第 5 章　忆阻器件非原位与原位 TEM 测量的批判性讨论])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Ole Gronenberg、Georg Haberfehlner、Finn Zahari、Richard Marquardt、Christian Kübel、Gerald Kothleitner、Lorenz Kienle]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　忆阻器是新存储技术的有希望的候选者，并且能够模拟人工神经网络中的突触。忆阻器件中的切换通常发生在几纳米薄介电层中。直接观察开关机制对于更好地理解和改进忆阻器至关重要。因此，原位实验是在透射电子显微镜（TEM）中进行的。然而，样品制备过程和电子束照射可能会导致活性层发生化学和结构改性。此外，由于处理参数的细节，设备可能会表现出显着的设备间差异。因此，在微观结构分析之前对同一器件进行电气表征至关重要。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　透射电子显微镜 · 原位表征 · 非原位表征 · 忆阻器件 · 样品制备
]

#blist(([扫描透射电子显微镜],
  [电子显微镜],
  [透射电子显微镜],
  [电子材料],
  [扫描隧道显微镜],
  [扫描电子显微镜],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

摩尔定律结束了吗？ Memrisitve 设备可以帮助扩展当今最先进的数字计算机的功能，同时降低新型内存和仿生计算架构中数据密集型和关联任务的能耗 \[1, 2\]。通常的两端器件结构可以进一步帮助减小集成电路和存储器阵列的尺寸。

简单的两端忆阻器件有助于进一步减小集成电路的特征尺寸，同时降低能耗。然而，随着特征尺寸的减小，每一个结构和电子缺陷都变得更加重要，分析技术成为忆阻器件知识驱动工程的限制因素。本章批判性地讨论了 TEM 的局限性。 TEM 作为合适的分析方法之一，提供足够的分辨率以及多种不同的技术来从实空间、倒易空间和光谱中获取信息。 Strobel 等人的出版物回顾了忆阻器件 TEM 分析的最新进展。 \[3\]，杨等人。 \[4\]，孙等人。 \[5\]，徐等人。 \[6\] 和杨等人。 \[7\]。

大多数忆阻器件 TEM 研究的最终目标是通过直接观察忆阻材料内部的结构或化学变化或不均匀性来确定切换机制。然而，忆阻切换的指纹识别并不简单，如下所述。

研究最多的开关机制是导电丝的生长和断裂，这被认为对于电化学金属化机制（ECM）和价态变化存储器（VCM）至关重要\[8\]。在基于 ECM 的忆阻器件中，由于有源电极（通常为银或铜）在高电场中部分溶解到介电层中，因此形成金属丝。正如 Yang 等人的评论中所总结的那样，这种金属丝经常在 TEM 实验中原位观察到。 \[4\]。然而，电子束导致样品中的辐射分解和电场的形成使此类实验变得复杂，并且可能导致明确的解释。特别是对于薄的 TEM 样品，应防止表面迁移和表面氧化，以减少辐射分解和电场的影响。

VCM 领域中电阻开关讨论的主要缺陷之一是氧空位，据报道，氧空位是导致介电基体内部形成一根或多根导电丝的原因 \[9\]。然而，这些空缺通常很难被发现。对于 TiO$""_2$ 忆阻器，这种细丝可以通过所谓的 Magnéli 相中氧含量降低的小结晶区域来识别 \[10\]。这些可以通过 TEM 中的衍射和成像技术直接识别。然而，在其他氧化物中，这种细丝的直接指纹正在争论中，因此使用指示来识别细丝，例如通过光谱手段。李等人。 \[11\]和Jang等人。 \[12\]在低损耗电子能量损失谱（EELS）中观察到HfO$""_2$的这样一个指示：原位偏压下的等离子体峰变化被解释为氧空位浓度和分布的变化，然后可以将其映射到能量过滤（EF）TEM图像中（见图1b）。

#figimg("1", [a 偏置电压为 0 至 10 V 的低损耗 EEL 光谱。b 中能量过滤 (EF)TEM 图像的狭缝能量窗口由橙色虚线表示。颜色代码表示较高的氧空位浓度。], "/figures/ch05_fig01.png", width: 95.3%)

另一个困难是，导电丝可以在忆阻器件的任何地方形成，而 TEM 只能分析有限的感兴趣区域。杨等人。通过使用导电 AFM 电探测 HfO$""_2$ 薄膜并从探测区域制造 FIB 薄片来规避这个问题 \[4\]。随后通过扫描 TEM (STEM) 能量色散 X 射线光谱 (EDX) 元素图观察到这种细丝，因为它表现出氧信号减少。杜等人。在循环后对设备的顶部电极进行分层，并从检测到缺陷的区域制备 FIB 薄片 \[9\]。观察到的 Ti$""^(3 +)$ 离子表明 SrTiO$""_3$ 中存在氧空位，可以通过 X 射线吸收光谱和 X 射线光电子显微镜来识别。因此，研究人员能够证明多个细丝可以同时形成，但速度不同（见图 2）\[9\]。据此，观察到的灯丝可以处于任何电阻状态，因为不同的灯丝可能主导电阻切换。然而，观察和表征灯丝提供了很好的机会，可以对开关机制有基本的了解，并对忆阻器件进行基于知识的改进。

#figimg("2", [Au/Fe:SrTiO$""_3$/Nb:SrTiO$""_3$ 存储器件在 Au 顶部电极电铸和分层后的环形明场 STEM 图像。], "/figures/ch05_fig02.png", width: 95.3%)

然而，此类实验结果存在较高的误差范围，因为 TEM 样品制备和测量过程中的光束损伤可能会引入伪影。因此，应该付出很大的努力来排除或最小化伪影。因此，下一章介绍获得适当纯度样品的方法以及最佳实践的各个方面。其中包括 TEM 样品制备和可能的伪影感应、在不损坏光束的情况下执行 TEM 测量，并最终致力于操作方法。

#h2([2　TEM 样品制备])

TEM 测量要求样品厚度低于 100 nm，为了获得可靠的（电子能量损失）光谱信息，厚度应低于 50 nm。这一要求使得准备工作与实验和分析本身同等重要，因为要避免对材料或设备进行不必要的改变。在分析忆阻器件时，制备前的电气表征以及通过 TEM 进行的结构表征至关重要，并且应在要测量的同一器件上进行。忆阻器件通常表现出器件与器件之间的高变异性，这使后续分析变得复杂。即使同一晶圆上的器件也可能存在很大差异，具体取决于它们在晶圆上的位置。这些差异可能归因于溅射沉积过程中等离子体条件的局部变化，从而导致晶圆上金属氧化物成分的氧化态不同，这一点通过氧化铌薄膜中 O-K 边缘的 EELS 指纹识别得到了证明 \[13\]。下面总结了特定器件制备的挑战。

在光刻结构晶圆上制备单个器件的横截面依赖于使用 Ga 离子的聚焦离子束 (FIB) 铣削结合扫描电子显微镜来选择特定的感兴趣区域。 FIB 方法能够制备尺寸为几个 $mu$m 的横截面薄片，其厚度均匀，可实现高质量测量。在 Ga 离子铣削之前，使用气体注入源 (GIS) 沉积保护性 Pt 层，以减少器件中的充电和 Ga 注入。对于绝缘样品，该 Pt 层可能不足，因为强充电会阻碍 Pt 沉积本身。对于蓝宝石基板，电子和 Ga 离子轰击会导致表面非晶化（见图 3）。另一种制备方法是使用精密离子抛光系统 (PIPS)，这将在下面进一步描述。然而，由于该方法需要机械研磨和减薄步骤，因此制备被证明是不可能的，因为蓝宝石是最硬的材料之一。对于忆阻器件，顶部电极可以保护底层并减少 FIB 制备过程中的充电效应。

#figimg("3", [生长在蓝宝石衬底上的氧化铪锆 (HZO) 的 HRTEM 显微照片，制备为 FIB 横截面。基材表面可见高缺陷密度。橙色矩形表示b中的放大区域], "/figures/ch05_fig03.png", width: 95.3%)

独立于 FIB 中的充电效应（例如，通过溅射的顶部电极），专用 TEM 测量需要对 FIB 薄片进行最后的减薄步骤。这可以在 FIB 中完成，Ga 离子从横截面顶部以较低电压加速。然而，该过程容易发生Ga注入和表面非晶化。

另一种方法是使用低电压的 Ar 离子进行最终减薄，以从 FIB 薄片上轻轻溅射材料。然而，对于蓝宝石衬底，需要低能量铣削，因为已经观察到蓝宝石对能量高于 3 keV 的氩离子铣削敏感\[14\]。蓝宝石在 TEM 中容易受到电子束损伤，而使用 2.5 keV 或更低加速电压的 Ar 离子铣削样品时可以避免这种情况的发生 \[14\]。这可以通过掺入的 Ar 点缺陷来解释，Ar 点缺陷充当电子束中 Al$""_2$O$""_3$ 还原的成核中心 \[15\]。因此，氧化物，尤其是具有高缺陷浓度的氧化物，只有在必要时才应进行Ar研磨，并使用低加速电压（例如500 eV），以防止在制备过程中产生缺陷。

如果最顶层不均匀或由不同材料（例如，具有顶部电极或电介质）构成，则 FIB 中的薄片可能会出现不同的研磨速率。在这些情况下，将薄片翻转 180$""^compose$ 并从背面（即基板的侧面）执行 FIB 减薄可能会有所帮助 \[16\]。特别是对于许多领域中最常见的基板（晶体硅晶片），此过程增强了 FIB 薄片的均匀性。尽管如此，轻微取向错误的 Si 衬底仍可能因不同晶体取向的不同蚀刻速率而导致强烈的各向异性蚀刻，如图 4a 所示，而在图 4b 中实现了均匀铣削。在图 4a 中，FIB 薄片被提起并连接到旋转尖端以进行 180$""^compose$ 旋转。在此转移过程中，薄片因应力而轻微倾斜，由于晶体硅基板的各向异性蚀刻，导致锯齿结构。

#figimg("4", [两个 FIB 薄片采用内部开发的背面减薄程序制备，使用旋转尖端。在a中，由于转移到旋转支架进行180°$""^compose$旋转期间的应力，薄片稍微倾斜。结果，由于晶体硅基板中的各向异性蚀刻而形成锯齿结构。相比之下，b 中的薄片完全对齐，以实现背面减薄，从而形成光滑的硅表面], "/figures/ch05_fig04.png", width: 95.3%)

如果怀疑制备过程中产生了伪影，则必须使用完善且更灵敏的制备方法来制备参考样品。这种方法可以在低电压下使用 PIPS，通过倾斜角的 Ar 离子冲击在样品内铣出一个孔。使用 PIPS，虽然可以生产高质量的样品，但不能选择特定的设备作为 TEM 样品。通过对低温超导约瑟夫森结作为参考系统的分析，对 FIB 和 PIPS 制备进行了比较，作为可靠性检查\[17\]。图 5a 举例说明了这些过程的略有不同的结果：使用 FIB 制备的样品显示出比通过 PIPS 制备的样品更低的对比度和分辨率，因为厚度较高并且一些 FIB 引起表面层的非晶化 \[18\]。但重要的是，两种情况下各层的 STEM-EDX 扫描（图 5b）在质量上产生了相同的结果，显示面向表面一侧的 Al 层部分氧化。由于结果显示出这种一致性，因此 FIB 的准备（这对于实际设备是必要的）被认为是合适的 \[19\]。

#figimg("5", [通过 FIB（左）和 PIPS（右）制备的约瑟夫森结的比较。在 a 中，HRTEM 显示了 Nb 顶部和底部电极以及其间的部分非晶 Al/AlO$""_x$ 层的多晶性质。 b 中的 EDX 扫描沿着 a 中的黄色箭头进行，显示 Al 在面向表面的一侧部分被氧化。], "/figures/ch05_fig05.png", width: 95.3%)

#blist(([准备前保护最顶层，以防止 Ga 注入和相关伪影],
  [使用低加速电压的敏感制备方法],
  [在开始复杂且耗时的测量之前，从一开始就检查准备工件],
  [如果可能存在制备假象，请比较使用更灵敏的方法（例如 PIPS）制备的相同或具有良好可比性的样品],
  [最佳实践：如果可能，在兼容 TEM 的网格上制造（原型）设备，以在测量之前、之后甚至测量期间检查功能。],))

#h2([3　光谱方法])

现代 TEM 标配 EDX 光谱仪，因为当电子束穿过样品时很容易形成特征 X 射线。这些 X 射线可用于确定甚至量化样品中元素的浓度。不仅主光束产生 X 射线，二次电子也会在显微镜镜筒内相互作用并产生虚假 X 射线信号。这些虚假 X 射线以及其他伪影和陷阱将在下一章中讨论。

杂散 X 射线是所使用的相应显微镜和 TEM 栅格的特征。样品旁边的参考光谱可以清楚地指示哪个信号是杂散信号还是固有信号。当 TEM 栅格包含实际样本中也存在的元素时，此过程会失败。因此，需要事先选择正确的 TEM 网格。进一步限制这种选择的是 TEM 网格和样品中预期元素之间的重叠 EDX 峰。例如，Si 和 Mo 或 Ti 和 Ba 的峰重叠，无法用普通 EDX 探测器的能量分辨率区分。

当在信号处理时间内检测到两个特征 X 射线时，也可能出现人工峰，并以和峰的形式产生。这些和峰通常可以被忽略，但当错误检测到具有相同能量的元素时，这些和峰就变得至关重要。一个突出的例子是 Al 的和峰，它与 Ar \[20\] 位于同一位置，可能导致 Al 中 Ar 的错误排除。在对包括大约 7 nm 薄 Al$""_2$O$""_3$ 层的双势垒忆阻器件 (DBMD) 的研究中（比较第 4 节处理该器件的情况），Ar EDX 信号恰好在该层的中间测量，如图 6b 所示。在这种情况下，可以通过补充技术 EELS 排除 Al 和峰值。 12 eV 处的 Ar M$""_23$ 边缘（见图 6c 中的插图）和 320 eV 处的 L$""_23$ 边缘证明了 Al$""_2$O$""_3$ 薄膜中存在 Ar，这也由 EDX 信号指示。与 EDX 图相比，EEL 光谱图像在相同采集时间下表现出明显更好的信噪比。图 6d 中 Al（EDX 信号）和 Ar（EELS 信号）的化合物图显示出明显的反相关性，表明 Ar 偏析在 Al$""_2$O$""_3$ 内部密度较低的区域。图 6c 中 STEM-HAADF 图像的暗对比度支持了这一假设。

#figimg("6", [STEM 高角度环形暗场 (HAADF) 图像，显示从底部到顶部由 Nb、Al$""_2$O$""_3$、HfO$""_2$ 和 Au 形成的 DBMD 薄膜堆叠。 b 中的光谱图像是根据 Ar EDX 信号创建的，c 中的光谱图像是根据 Ar M$""_23$ EELS 信号创建的。 c 中的插图显示了具有 Al$""_2$O$""_3$ 等离子体激元和 Ar 的尖锐 M$""_23$ 阈值峰（12 eV）的 EEL 光谱。 d 中的叠加图像显示橙色的 Al EDX 信号和 c 的 Ar EELS 图], "/figures/ch05_fig06.png", width: 95.3%)

补充技术的使用不仅可以支持测量，还可以为进一步的结论指明方向。例如，结合使用 EDX、X 射线光电子能谱 (XPS) 以及紫外可见光谱来研究双金属纳米颗粒系统。这些纳米颗粒是通过哈伯兰型气体聚集簇源 (GAS) 中的定制多组分（例如 AgAu）靶材制造的，并随后进行了研究。由于 XPS 和样品的光学行为强烈依赖于表面特性，因此与 EDX 的比较可以揭示体积和表面成分的差异，即使颗粒直径为 10 nm。 XPS 定量显示，与 EDX 相比，Ag 含量系统较高，这导致人们推测 AgAu 纳米颗粒表面发生了 Ag 富集，尽管 Ag-Au 系统完全混溶。这一假设得到了紫外-可见光谱中等离子体峰位置随成分变化的定量近似的支持（见图 7），这可以通过气体内部的压力来控制 \[21\]。

#figimg("7", [在不同 Ar 压力下用 Haberland 型气体沉积的 AgAu 双金属纳米粒子中 Au 的摩尔分数。摩尔分数通过 XPS（蓝色方块）、TEM-EDX（红色圆圈）、SEM-EDX（青色三角形）确定，并根据紫外可见光谱（绿色星形）进行近似。], "/figures/ch05_fig07.svg", width: 95.3%)

#h2([4　双势垒忆阻器件的示例表征])

在本节中，对双势垒忆阻器件（DBMD）进行了广泛的研究，从中可以得出基于知识的改进。这些 DBMD 设计有一个有源层（即 NbO$""_x$ 或 HfO$""_x$），沉积在约瑟夫森结 (Nb/Al/Al$""_2$O$""_3$) \[17\] 的底部，并与 Au 顶部电极形成肖特基型接触。该装置被认为表现出界面电阻切换，据报道这是由于氧离子运动影响界面特性而导致的\[22\]。因此，目前还没有已知的电阻开关指纹（例如可以用 TEM 直接观察的灯丝）来表征这些器件。

#figimg("8", [第一代 DBMD 的 STEM 和光谱研究。 a 中 EDX 信号的化合物图说明了器件的布局。 NbO$""_(y \/ z)$ 的 O-K 边缘 b 中的拟合优度图显示了 Nb 底部电极的表面氧化及其粗糙度。 c 中 AlO$""_x$ 的 O-K 边缘包含用高斯函数拟合的前峰特征，而主边缘则用 Pearson I(V) 拟合。], "/figures/ch05_fig08.png", width: 95.3%)

这些设备通过空间分辨 STEM-EELS 和 -EDX 进行分析，以同时绘制轻元素和重元素图。利用 ELNES（近边缘结构能量损失）指纹识别来确定 Nb 原子的氧化态。在这种方法中，边缘的形状与已知的参考光谱进行比较。在第一代 DBMD 中，氧化铝的 ELNES 类似于非晶 Al$""_2$O$""_3$。与目标 (Nb/Al/Al$""_2$O$""_3$)-约瑟夫森结不同，整个 Al 层甚至 Nb 底部电极的表面都被氧化。这种氧化铌 (NbO$""_z$) 可以分配给 Nb(II) 氧化物，从而为器件功能提供足够的导电性。 Nb 底部电极和 Al 层被溅射为金属薄膜，随后在顶部忆阻层（即 NbO$""_x$）的反应溅射过程中氧化。然而，该 NbO$""_x$ 的 ELNES 无法明确归属于某种 Nb 氧化物。 Nb(IV) 和 Nb(V) 很可能是混合物。此外，用 EELS 测量的 AlO$""_x$ 层的电子结构在 O-K 边缘处包含一个额外的前峰特征，该特征位于主边缘之前大约 6 eV（见图 8c）。文献中报道了由于氧化物中的束损伤而产生的类似特征 - 其起源将在稍后\[23, 24\]中更详细地讨论。然而，在这种情况下，束损伤似乎不太可能，因为随着时间的推移，该预峰没有演变，即使在延长电子照射后也没有观察到形态变化。正如 Nigo 等人所建议的，这种峰前特征的另一种解释可能是 Al2O$""_x$ 中的氧空位。 \[25\]。该特征可能是由 AlO$""_x$ 带隙中的局域 Al(3s) 态引起的。通过比较前峰和主边缘的面积比，可以估计这些空位的浓度相对于总氧含量在1.7%至3.2%范围内\[19\]。对于这一特征的第三种可能的解释是氧化铝和邻近的氧化铌的 O-K 边缘的叠加，这是 Bruley 等人观察到的。 \[26\]。铌的 O-K 边的起点比氧化铝低几个电子伏。这个解释似乎很有说服力，因为 Nb-M$""_3$ 和 Nb-M$""_2$ 边缘出现在相同位置，并且前峰的形状和位置类似于两个相邻 niobia O-K 边缘的起始点。相互扩散以及相对于电子束不完美对准的 FIB 薄片都可以解释这种情况。

除了光谱学之外，同时形态学分析还可以产生更多有价值的信息。底部电极的粗糙度导致 NbO$""_x$ 和 NbO$""_z$ 之间跨过 AlO$""_x$ 的最小距离约为 1 nm（见图 8，黄线），这可能会实现穿过该氧化物的隧道效应。与目标 Nb/Al/Al$""_2$O$""_3$ 相比，没有金属 Al 使电介质 AlO$""_x$ \[27\] 的界面变得光滑，这会导致电极之间产生不均匀的电场。

根据\[19\]，这些器件在目标设计和层顺序的变化方面表现出高度的鲁棒性。在 NbO$""_x$ 随后被 HfO$""_x$ 取代后，这些 DBMD 仍然有效。

然而，只有 100 mm 晶圆中心区域内的器件才起作用（图 9a 中的内部红色区域）。为了了解其原因，进行了等离子体和 TEM 表征并揭示了明显的差异。特别是，使用 Ar / O$""_x$ 气体气氛用金属靶沉积 NbO$""_2$ 层的反应等离子体工艺导致整个晶圆上 Nb 原子的氧化态发生变化 \[13\]。随后图案化的器件在晶圆中心表现出独特的忆阻功能，而晶圆边缘的器件则没有表现出忆阻 I(V) 特性。这些发现表明局部等离子体参数与器件性能之间存在很强的相关性，并可能为未来等离子体工程忆阻元件铺平道路。对于 NbO$""_x$，O-K 边缘的 ELNES 在不同的晶圆位置之间变化。在从晶圆中心开始工作的器件中，ELNES 可以分配给 Nb(IV) 或 Nb(V) 氧化物，两者略有偏差。两种氧化物很可能是混合物。然而，从晶圆边缘的非功能器件（参见图 9d 中的 I(V) 特性）来看，O-K 边缘无法分配给特定的氧化态。然而，与具有相同采集参数的其他氧化物相比，较低的信噪比表明 Leerschritt O-K 边缘信号较低，因此 Nb 原子的氧化态较低。此外，从 I(V) 特性观察到，低价态的氧化铌是一种导体，不能用于构建肖特基型势垒 \[13\]。总之，可以证明氧化铌 O-K 边缘的 EEL 光谱可以解释晶圆上特定位置的差异。

#figimg("9", [a 顶部沉积有忆阻器件的整个晶圆的电阻图，在 1.6 V 电压下测量。 b 和 c 分别与 a 中所示位置的 2 和 3 相当的位置的 HRTEM 显微照片。 Nb-M45 边缘的 STEM-EELS 图显示了 Nb 分布。 d 说明了氧化铌中不同位置的 O-K EEL 光谱与参考光谱的重叠。插图中显示了这些器件在各自位置的 I(V) 特性。], "/figures/ch05_fig09.png", width: 95.3%)

独立于最上面的氧化物（即 NbO$""_x$ 或 HfO$""_x$），下面的 AlO$""_x$ 层可以通过 O-K 边缘分配给非晶态 Al$""_2$O$""_3$。然而，恰好在 Al2O$""_x$ 薄膜的中间出现了一个预峰特征，如图 10a 所示，这与之前研究的预峰明显不同，如图 8c 所示。 O-K边缘的前峰长期以来一直困扰着研究人员，但其起源和意义仍然存在争议。如 Winkler 等人所示，前峰可以是某些矿物中主 O-K 边缘的一部分，而不是附加的缺陷特征。使用 DFT 计算，例如，对于菱镁矿 (Be$""_2$BO$""_3$(OH))。他们进一步证明，“前”峰不仅源自 OH-，还源自所有 BO$""_3$-基团 \[28\]。因此可以排除\[29\]中的一个较旧的假设，该假设声称矿物的氢含量可以根据峰前特征确定。 Garvie 也得出了相同的结论，他将 OH 和 H$""_2$O 含矿物中 O-K 边缘的前峰归因于束损伤，然而，低剂量率可以防止束损伤 \[30\]。由于束流损伤而出现的预峰源自核心电子向分子氧的未占据 pi$""^(*)$ 轨道的跃迁 \[23, 31, 32, 33\]，这种跃迁是由于氢氧化物 \[24\] 的分解或氧化物本身 \[34, 35\] 的还原而产生的。光束损伤的指标随着时间的推移而发展，损伤过程逐渐发生，产生的 O$""_2$ 气体被排放到真空中。下一章将更详细地介绍梁引起的损坏。 5. Ayoola 等人最近的一项研究。提出在电子辐照损伤区域的 $gamma$-Al$""_2$O$""_3$ 表面形成过氧 O-O 键。然而，这些 O-O 键可以通过采用低温 EELS 来防止，尽管钻孔形式的光束损伤仍然发生 \[36\]。通过随机淬火模拟，在非晶态 Al$""_2$O$""_3$ 中也发现了过氧基，这最好地解释了通过近边缘 X 射线吸收精细结构测量的 O-K 边缘的类似前峰 \[37\]。此外，中子辐照后通过电子顺磁共振在蓝宝石中检测到单个超氧离子（$O_2^(-)$），证明它们可能存在于Al$""_2$O$""_3$中\[38\]。不过，Al$""_2$O$""_3$ 中的过氧基似乎在电子束中不稳定并直接分解成分子氧。弗里茨等人。报道了多晶 Al$""_2$O$""_3$ 晶界处的电子束稳定预峰，并将其解释为化学吸附的分子氧 \[39\]。

#figimg("10", [a Al$""_2$O$""_3$ 中扣除背景的 O-K 边缘的时间序列，在开始时具有前峰特征（绿色），在前峰消失后（红色）。在主 O-K 边缘的起始点对齐后，这些光谱的差异（黑色虚线）类似于氧气的 O-K 边缘。 b 与 a 同时记录的 Al-L$""_23$ 边缘没有显示出显着差异，表明 Al$""_2$O$""_3$ 没有价态变化，也没有金属分数。 c 中的 STEM-HAADF 图像提供了 d 和 e 中 O-K 边缘前峰的顺序光谱图像的概述。首先记录 d，曝光时间为 9.8 ms，然后记录 e，曝光时间为 100 ms。在快速测量中，预峰值似乎遍布整个 Al$""_2$O$""_3$，而在慢速测量中，预峰值集中在扫描开始的左角。黄色虚线表示与 Nb 底部电极的界面，橙色虚线表示预峰所在的 Al$""_2$O$""_3$ 中心。氧化的铌底部电极在 e 中的氧预峰光谱图像中显示出强度，因为氧化铌的主 O-K 边缘的起始点位于相同的能量处。在化合物图 f 中，O-K 前峰（与 e 类似，但位置不同）和 Ar EDX 信号是反相关的。在 O-K 前峰集中的地方没有检测到 Ar，但在其他地方 Ar 没有消失], "/figures/ch05_fig10.png", width: 95.3%)

在我们自己的测量中，DBMD 中非晶态 Al$""_2$O$""_3$ 中的预峰（图 10a）不会随着时间的推移出现或增加，而是随着电子束照射而消失（见图 10a），这可能是释放到真空中的吸附氧分子的指示。图 10a 中电子辐照前后的差异光谱支持了这一假设，该差异光谱类似于分子氧气体的 O-K 边。预峰不仅在电子束附近消失，而且在距离超过50 nm时也消失，这可以从图10e中曝光时间为100 ms的预峰光谱图像中看到。在这里，氧预峰集中在扫描开始的左角，而事先的快速测量（图 10d）证明预峰分布在整个 Al$""_2$O$""_3$ 上。这种长期影响可以用两种情况来解释。第一种情况下，二次电子从聚焦电子束向各个方向扩散，导致预峰在 EELS 中测量之前消失。这些二次电子具有较低的能量和较短的平均自由程，并且可能通过辐射分解产生更强的束流损伤（更多详细信息，请参阅第 5 节有关束流损伤的内容）。在第二种情况下，聚焦电子束使 \[35\] Al$""_2$O$""_3$ 带有正电荷，这可以吸引带负电荷的化学吸附的 \[40, 41\] 氧气分子。

第二种情况的一个论点是，当将第二次较慢的扫描与初始快速扫描进行比较时，集中前峰的强度显得更高。这可以通过带负电的化学吸附氧的吸引力来解释，不仅来自 Al$""_2$O$""_3$ 扫描窗口的右侧，而且还来自左侧。在时间序列中（参见图10a），没有观察到预峰的进一步增加，而仅观察到下降，这与随时间的推移而发展的观点相反，因此反对由光束损坏产生的预峰。在图 10e 的峰前图中，可以在黄色虚线下方观察到强度，大致指示 Nb 底部电极的界面。然而，这种强度是由氧化铌的主 O-K 边缘产生的，它位于相同的能量，因此也被映射。在图 10d 的快速测量中，噪声水平太高，无法检测 Nb O-K 边缘。

Al$""_2$O$""_3$ 内部 Ar 气体的存在进一步证明了气体夹杂物的可能性，从而证明了掺入氧气的可能性。通过EDX和EELS在Al$""_2$O$""_3$中间与分子氧相同的位置检测到Ar气（比较图6）。然而，Ar 信号在 O-K 预峰集中的地方消失，即使在 O-K 预峰因长程效应而消失的地方存在 Ar 气体（见图 10f）。这可能表明 Ar 原子与氧分子的物理位移，因为 Ar 信号在电子束中是稳定的。然而，分子氧也可能是由于制备过程而形成的，其中 Ar 原子可能会破坏 Al$""_2$O$""_3$ 的稳定性，如 Nufer \[15\] 所提出的。在这种情况下，分子氧应该是 Al$""_2$O$""_3$ 还原为金属 Al 的产物，但在图 10b 中 Al-L$""_23$ 边缘的 EELS 时间序列中，没有观察到 Al-L$""_23$ 边缘的时间变化，表明存在金属 Al \[34\]。由于 TEM 样品制备是在没有 Ar 离子的情况下完成的，因此掺入的 Ar 的来源可归因于沉积过程的溅射气体。我们假设，Ar 原子是在反应性 HfO$""_2$ 溅射过程中注入的，其中 Al 和最顶部的 Nb 背电极被氧化，因为在金属 Al 薄膜中找不到 Ar 的痕迹。

对忆阻器件的广泛分析检查了各个方面。其中包括 Nb 底部电极的氧化和粗糙度以及 NbO$""_y$ 的不同氧化态（取决于器件在晶圆上的位置），从而导致故障。然而，由于 TEM 具有非常小的尺寸和非晶结构的界面特征，因此无法用 TEM 解析切换机制。最后但并非最不重要的一点是，由 Ar 和最有可能的分子 O$""_2$ 组成的 7 nm Al$""_3$O$""_2$ 内部的气体夹杂物由 EDX 和 EELS 表明，这些对于电阻开关是否重要将在未来进行研究。

#h2([5　侵入式 TEM 测量])

TEM 利用加速电子与固体物质的相互作用来促进亚 Å 空间分辨率的成像。由于高能冲击，敏感材料可能因长时间照射而受到严重损坏。特别是在高剂量率下，感应束损伤会限制 TEM 分析的分辨率和可用时间。下一章概述了不同的光束损坏机制，然后是忆阻器件的实际示例，以及需要特别小心的原因。

电子束损伤通常描述了 TEM 分析过程中所研究样品的不可逆变化。可能会发生多种现象，例如表面溅射、相变、（重）结晶或非晶化、价态变化和气泡形成。一般来说，光束损伤可以通过两种不同的机制发生，这两种机制可能同时发生并且通常无法清楚地区分。第一种机制是所谓的连锁损伤，其中电子碰撞导致原子弹性位移。第二种机制是由于束流电子与核心电子的非弹性相互作用而发生的，导致激发态的形成。这种效应称为辐射分解。 Egerton \[42\] 和 Jiang \[43\] 对 TEM 中的电子束损伤进行了综述。本章讨论与忆阻器件中使用的材料有关的光束损坏的重要方面以及如何防止这种损坏。

由于表面原子的结合能较低，连锁损伤优先发生在表面，并且在具有较低结合能的元素的化合物中预计会优先溅射\[42\]。根据“经验法则”，连锁损伤会随着光束能量的增加而增加，而辐射分解的影响则会减少。辐射分解损伤主要发生在低电导率的电介质中，因为与导电材料相比，激发态产生点缺陷的寿命更长。在电子束附近，激发态累积并形成带电区域 - 由于二次和俄歇电子发射，在 TEM 中通常带正电。这种正电荷可以导致阳离子迁移离开照射区域，例如产生分子氧\[23, 34\]。

不同的参数会影响梁的损伤。如前所述，加速电压决定两种损坏机制中哪一种占主导地位。随着加速电压的增加，在与原子核相互作用期间可以转移的最大能量增加，导致位移并从而导致连锁损坏。另一方面，非弹性散射减少，这减少了电介质中的充电和处于激发态的原子数量。电介质通常在 TEM \[44\] 中带正电，因为大多数快速电子会穿过样品并产生二次 (SE) 和俄歇电子。在较厚的样品中，特别是在 SEM 中，该正电荷可以通过从主束吸收的电子来补偿，从而导致负电荷 \[45\]。 SE 发射的横截面在几个 keV 处达到最大值，并随着加速电压的增加而减小，因为电子的平均自由程增加 \[46\]。因此，可以通过更高的加速电压来减少充电并由此减少辐射分解，并且特别薄的样本提供了进一步的缓解手段。电子束损伤进一步受到剂量（每单位面积累积的电子）以及剂量率（每单位面积和单位时间累积的电子或也称为电子束的电流密度）的影响。激发态需要足够的能量来进行原子位移，而寿命和局域化需要足够高，以便原子在能量转化为动量后可以移动\[44\]。因此，辐射分解主要影响绝缘体，因为导体中的寿命（和局部化）太短，其中激发态迅速弛豫。然而，在绝缘体中，受激原子可能会改变其价态或开始移动。对于可逆过程（在损伤和恢复的意义上），剂量率决定损伤。仅当激活速度快于恢复速度时才会发生重大损坏。在这种情况下，尽管长时间测量后的累积剂量可能很高，但降低剂量率足以防止光束损坏\[32\]。然而，恢复后的状态与原始状态并不一定相同。降低剂量率的最简单方法是以低放大倍数分析样品。如果需要高分辨率，则需要减小束流（光斑尺寸），直到不发生损坏。下一章介绍了用于忆阻器件的不同材料类别中发生的光束损坏的示例。

金属主要遭受连锁损坏，通过采用低加速电压可以轻松减少这种损坏。然而，大多数金属通常覆盖有薄薄的氧化层，对于银甚至覆盖有硫化物层。这些化合物可以被电子束分解，在表面留下可移动的银纳米颗粒。 TEM 实验在完整的原子力显微镜 (AFM) 尖端进行。顶端涂有金薄膜作为电极，银薄膜作为活性金属，SiN$""_x$-基体作为绝缘层。这种所谓的 Memtip 方法可以研究具有不同反电极的同一导电丝 \[47\]。 TEM 实验揭示了电子束的侵入特性，使得传导 AFM (c-AFM) 前后的异位测量不可行。在 200 kV 加速电压的电子束照射 15 分钟后，SiN$""_x$ 基质中出现了银突起和形态以及化学变化（见图 11a、b）。基质变得更致密、更薄，并且在 EDX 中，无法检测到氮。相反，发现了氧气，这表明原始基质是多孔的，并不能完全保护银免受大气影响。大气中的硫可能在基质下形成了一些Ag$""_2$S，已知由于Ag$""^(+)$S内部的移动Ag$""_2$离子和注入的电子，在电子束照射下会形成Ag突起\[48, 49, 50\]。因此，在分析前应特别小心地转移和储存含银样品，例如使用真空转移支架。另一种方法是用无孔基质原位密封表面，以防止氧化和表面迁移，如\[51\]中报道的。否则，这种形态变化可能会导致对非原位或原位偏置 TEM 实验的误解，因为这些形态变化可能已经通过与大气接触或电子束形成。因此，异位或原位 TEM 实验应在没有电刺激的情况下进行重复。

#figimg("11", [AFM 顶点在 TEM 和 EDX 测量之前和之后。在b中，右侧的箭头表示不断演化的Ag突起，左侧的箭头表示SiN$""_x$矩阵的形态和化学变化\[47\]], "/figures/ch05_fig11.png", width: 95.3%)

众多垂直忆阻器的关键部件是介电薄膜\[52\]。因此，在 TEM 中分析这些电介质时应特别小心，当然在 SEM 中成像和制备期间也应特别小心。以下部分描述了电子束中氧化物可能发生的各种现象，特别是当它们以高缺陷浓度产生时。

忆阻器中的活性氧化物非晶态可能是有益的，因为与多晶薄膜的粒状微观结构相比，非晶态是各向同性的。此外，由于非晶膜的沉积温度较低，因此可以降低加工成本。选择非晶二氧化铪作为要分析的模型系统，它代表了许多领域中研究最多的高 k 氧化物之一，包括电阻器件 \[53, 54\] 以及铁电应用 \[55\]。

米特曼等人。观察到射频（RF）溅射二氧化铪会产生亚化学计量的非晶二氧化铪薄膜，该薄膜在快速热退火（RTA）后可以在铁电正交（Pca2$""_1$）相中结晶。然而，当在沉积过程中添加足够的氧气时，获得单斜平衡相\[55\]。我们在 TEM 测量过程中观察到原始非晶二氧化铪薄膜的结晶，在更高的放大倍率下（即，具有更高的剂量和剂量率）显得更加明显。图 12a 显示了在高分辨率模式下成像 15 分钟后的结晶区域。然而，结晶从电子束照射的一开始就开始了。选区衍射 (SAED) 插图表明氧化铪的多晶相混合物。经过 10 分钟的调节时间后，使用来自二氧化铪靶的 Ar 对该薄膜进行射频溅射，以在靶表面上达到稳定状态。然而，当用混合氧-氩-等离子体对靶材进行预处理以增加氧含量时，薄膜在原始状态下表现出很少的纳米晶，可以作为结晶的成核中心。然而，没有观察到由电子束引起的结晶（见图12b）。我们假设化学成分对所研究的二氧化铪的束诱导结晶有显着影响。 RTA后的晶相也是如此。足够的氧气混合会形成单斜相，而亚化学计量的二氧化铪可以在斜方相中结晶\[55\]。

对不同底物进行研究以评估它们对结晶的影响，例如充电和吸氧的影响。这些基底包括非晶碳、非晶 Si$""_3$N$""_4$ 和多晶 TiN，后者也用作金属-绝缘体-金属 (MIM) 结构中的背电极。在标准 TEM 网格的无定形碳层上，存在大量沉积时的纳米微晶，而电子束仍然诱发薄膜的强烈结晶（见图 12c）。多晶 TiN 薄膜上的二氧化铪也是如此（见图 12d）。这些发现强调纳米微晶不是电子束结晶的先决条件。更重要的是薄膜的化学计量。

#figimg("12", [经过长达 15 分钟的电子束照射后，各种基底上的非晶 RF 溅射 HfO$""_x$ 薄膜的 TEM 图像。在a和b中，薄膜溅射在Si$""_3$N$""_4$膜上，c中溅射在无定形碳上，d中溅射在Si$""_3$N$""_4$/TiN薄膜叠层上。在b中，薄膜在电子束中没有表现出结晶，但一些纳米晶体以原始状态存在。在这种情况下，陶瓷靶材用氧气混合物进行预溅射。插图显示 SAED 图案，其中 TiN 衍射环用红色弧线表示], "/figures/ch05_fig12.png", width: 95.3%)

此外，可以排除作为电子束结晶原因的简单加热效应。经过长时间加热而不是电子辐照后，预计会得到纯的、热力学稳定的单斜 HfO$""_2$ \[56\]。在我们的研究中，由于加热效应，氧含量较高的薄膜也应该结晶，但事实并非如此。此外，一些研究表明，在正常成像条件下，温度升高不超过 10 $""^compose$C \[42, 44, 57, 58, 59\]。

作为结晶的原因，辐射分解似乎是可能的，因为不同的研究报告了当无定形氧化物在电子束中还原时会发生结晶\[60, 61\]。

然而，这种束结晶不受基底是导电（TiN 和非晶碳）还是绝缘（Si$""_3$N$""_4$）的影响。因此，随后的充电效应对于结晶不起主要作用。

考虑到这些研究，我们提出只有初始氧含量，或者就氧空位而言，缺陷浓度决定电子束中非晶态 HfO_x 的结晶以及退火后产生的相。然而，明确的陈述几乎是不可能的。结晶的进一步触发因素可能是例如无定形结构、自由体积和成核中心的存在。

缺陷浓度相关的光束损伤的第二个例子已经在第 2 节中讨论过。 2. 此处，能量高于 3 keV 的 Ar 铣削可以改变晶体 Al$""_2$O$""_3$，使其变得容易受到束流损伤 \[14\]。这些发现强调缺陷浓度对 TEM 中样品的稳定性有重大影响。这可以通过缺陷导致的自由体积增加来解释，该缺陷导致较低的活化能导致较高的扩散速率。另一方面，梁损坏会产生缺陷。一个例子是铁电 BaTiO$""_3$ 薄膜，它可以通过电子束照射转化为具有可配置电阻状态的忆阻薄膜 \[62\]。

在 STEM 模式下，聚焦电子束具有高剂量率（电流密度），与 TEM 模式相比更具破坏性。在图13a中，电子束在HfO$""_2$薄膜上进行EDX线扫描后产生了一行空穴，每个位置的停留时间为6秒。 STEM 图像中靠近孔洞的暗区，附近的高强度表明了这些孔洞的形成机制。 Cazaux 提出了一种可能的机制，从正电荷的积累开始，正电荷的积累是由于电子束附近的二次和俄歇电子发射而发生的\[35\]。这些正电荷排斥阳离子，产生过量的阴离子，可以与分子氧发生反应\[23, 34\]。按照这种机制，图 13a 中孔旁边的明亮 Z 对比度可能暗示 Hf 过量的较厚的火山口边缘。

#figimg("13", [显示线扫描后在非晶 HfO$""_2$ 薄膜中钻孔的 STEM 图像。 b HRTEM 显微照片和 FFT 插图显示孔周围的结晶区域], "/figures/ch05_fig13.png", width: 95.3%)

#figimg("14", [a 和 b 分别是在剂量为 1.3 和 22 Me/nm$""_2$ 后 PECVD 沉积的 SiO$""^2$ 薄膜的 EFTEM（能量损失为 17 eV）图像。在 b 中，富含硅的纳米颗粒在亮点处形成。 c 同一 SiO$""_2$ 薄膜的电子束引起的电导率变化。电流在 3 V 下测量。], "/figures/ch05_fig14.png", width: 95.3%)

这种减少机制与剂量率相关，因此低于某个与材料相关的阈值，不会发生可见光束损伤\[32\]，并且恢复过程可以补偿损伤\[33\]。

以下部分描述了可用于在 TEM 或 SEM 中原位测量该阈值的工具。当要测量缺陷浓度或缺陷变化时（例如，使用 EELS），该阈值变得尤为重要。氧化物的（部分）还原相当于氧空位的产生，这是忆阻切换机制中经常讨论的点缺陷。此外，文献\[42\]中报道的化学计量氧化物的阈值将与有缺陷的氧化物显着不同。为此，对几种薄膜氧化物进行了原位电测量，揭示了由于电子束的减少和随后材料的再氧化而导致的电导率可逆变化（见图14c）。对于 SiO$""_2$ 薄膜，电子剂量诱导的富硅颗粒的形成导致电导率增加 \[63\]。当暴露于大气中时，甚至在 TEM 的真空中（当光束被消隐时），这种效应可以逆转。在图14c的蓝色区域中，电导率在电子束照射期间增加，而在黄色区域中，电导率在电子束消隐时降低。化学变化由能量过滤 (EF)TEM 剂量系列表示，显示通过过滤 17 eV 处的 Si 等离激元峰形成 Si 纳米颗粒。施加22Me/nm$""^2$的剂量时，图14b中逐渐形成白点，表明颗粒的形成。辐照引起的电导率变化可用于确定束损伤的临界剂量，从而为抑制此类效应提供数据。这可以在原位或操作陶瓷 TEM 和 SEM 实验之前使用，以防止光束对 I(V) 特性和形态的影响。由于电子束在 I(V) 特性上的这种可逆行为，我们将此实验标记为 TEMristor。在这些测量中，束损伤主要是辐射分解，如对加速电压的依赖性所示。临界剂量随着加速电压的增加而降低。特别是在电压为 30 kV 及更低的 SEM 中，例如，与 TEM 中的 300 kV 电压相比，TiO$""_2$ 表现出更低的临界剂量。

这一观察结果与第 2 节中的 TEM 准备重新联系起来。 2 并强调电介质可能已在 FIB 制备过程中被电子束损坏。应通过在样品上应用低束剂量以及导电涂层来减少这种影响。

本章描述了 TEM 中光束损伤的不同机制。金属样品更容易受到撞击损坏，而电介质更容易发生辐射分解。在具有高缺陷浓度的忆阻器件中，无论是专门设计的还是通过形成步骤有意生产的，光束损坏都是一个主要问题：所包含的缺陷会促进光束损坏，特别是在发生忆阻切换的感兴趣区域中。因此，应选择低剂量率来研究忆阻器件，以防止或至少减少光束损坏。原位电流测量可用于确定阈值，低于该阈值则不会发生重大损坏。下一章将介绍更多帮助和最佳实践。

#h2([6　解决方案])

材料可能对通过 FIB 和 Ar 离子铣削进行 TEM 样品制备，甚至 TEM 测量本身引起的损坏很敏感，这对于为忆阻器件设计的薄膜尤其如此，即处于非平衡状态且具有高缺陷浓度。在本节中，提出了对忆阻器件进行可靠 TEM 分析的不同方法。

#figimg("15", [概述 a 之前和 b 异位电探测之后的 STEM 图像。双金属 AgPt 纳米颗粒通过 Haberland 簇源沉积在电极顶部，并用 SiON 基质覆盖。 a 中的插图显示了介电击穿的 I(V) 特性。 c. Si$""_3$N$""_4$ 膜上具有结构化 Au 合约的异位网格的示意图设计。 d 中沿橙色箭头的 EDX 线扫描显示分形树突主要由 Ag 组成。 d 的位置由 b 中的橙色方块表示。], "/figures/ch05_fig15.png", width: 95.3%)

验证忆阻器件 TEM 测量可靠性并排除制备或电子束造成的严重改变的最佳方法是在异位方式之前和之后对 TEM 样本进行电表征。这种方法可以通过水平电极设计来实现，该设计可以在电子透明的 Si$""_3$N$""_4$ 膜上光刻结构化。这种电极设计如图15c所示。详细过程参见参考文献\[64\]。通过电子束光刻，电极距离达到了 40 nm 及以下，这使得能够以高分辨率很好地观察感兴趣的区域。随后可以在 TEM 中分析通过溅射等方式沉积的相应原型。采用这种方法，可以观察到低于渗流极限的 AgPt 纳米颗粒薄膜中的分形生长，该纳米颗粒薄膜封装在 SiON 基体中，在电探测过程中该基体遭受介电击穿。图 15c 中的 EDX 测量表明，这些分形枝晶由银组成，并在电偏压后留下富含 Pt 的纳米颗粒。这一观察结果为类似但基于垂直纳米颗粒的扩散忆阻器的开关机制提供了信息\[65\]。在双金属纳米粒子中，不太贵重的金属主要有助于细丝的形成，而贵金属则留在后面并可以作为细丝的锚点以增强忆阻切换\[21\]。然而，这种非原位方法可能还不够，因为（部分）还原的氧化物在转移到非原位测量装置期间可能会重新氧化，并且电子束损坏可能会被忽视。可以肯定的是，原位或现场实验是必要的，下一节将描述合适的方法。

水平布置的原型装置可以很好地用于 TEM 测量和基础研究，但无法与真实装置相比较，因为电极的几何形状对装置的性能有重大影响\[66\]。为此，必须分析真实器件并排除制备伪影，应检查 TEM 样品的功能并与器件进行比较。由于 Pt 和 Ga 污染以及材料再沉积，需要 FIB 的垂直设备的操作实验中的 TEM 样品制备成为主要障碍，所有这些都可能造成短路。为了克服这些问题，Zintler 等人设计了样品几何形状和专门用于原位电偏置的 MEMS 芯片。 \[67\]。制备改进从一个特殊的存根开始，将样品和 MEMS 芯片安装成彼此正交。该存根可实现无排气准备，包括取出、转移、电极接触和减薄。顶部和底部电极与 FIB 仪器中气体注入系统的 Pt 沟槽接触。为了防止短路和忆阻切换远离电子透明区域，通过Ga离子蚀刻在Pt沟槽旁边切割对电极。整个准备过程在\[67\]中有详细描述。成功制备后，可以在原位甚至在 TEM 中对薄片进行电学表征，并且薄片器件与宏观器件的比较显示出惊人的相似性（比较图 16b、c 与 f、e）。此外，可以电测量电子束的影响。

#figimg("16", [FIB 薄片通过 Pt 沟槽安装并接触到 MEMS 芯片的触点。 d 用于原位测量的装置的 STEM 图像。插图显示了具有更高放大倍数的明场 STEM 图像。 b 和 c 显示薄片器件的 I(V) 特性，而 f 和 e 代表宏观器件的数据。 b和f显示逐渐复位，c和e显示单极电阻开关。], "/figures/ch05_fig16.png", width: 95.3%)

尽管有这些惊人的相似之处，该方法也存在一些缺点。首先，准备工作很耗时，而且很可能会陷入短路。其次，薄片装置相当大，因此难以观察电阻切换，因为它可能发生在薄片中的任何点。第二点不仅是一个缺点，因为几何形状没有显着改变并且可以观察到更大的区域。此外，这样的薄片具有两个自由表面，当涉及扩散或迁移时，这两个自由表面可以主导切换。最后但并非最不重要的一点是，小尺寸使得焦耳热变得更加关键，这可能导致器件更快退化并可能限制 TEM 观察 \[67\]。

总之，遵循以下准则可以在忆阻器件上实现可靠的 TEM 实验：

#blist(([必须防止表面扩散过程，例如通过在器件的顶部和底部应用阻挡层，参见\[51\]。],
  [必须防止样品污染，例如，通过使用合适的设备传输系统从溅射设备到 TEM。],
  [如果可能，在准备之前和之后以及 TEM 测量之后检查功能。为此，应生产和分析水平设备而不是垂直设备。这些系统不需要复杂的 TEM 准备，因为它们可以直接制造用于 TEM 分析。],
  [对于真实器件的表征，应在操作中分析电接触 FIB 薄片，并应将 I(V) 特性与真实器件进行严格比较。],
  [在异位、原位或操作实验中，应使用电流测量来确定电子束损伤的阈值。如果这是不可能的，如果要表征介电忆阻器件，则建议使用低剂量率但高加速电压。],))

#h2([7　实验性的])

TEM 测量在不同的显微镜上进行。用于 DBMD 表征的高端 EELS 是在 ESTEEM3 设施提供的 FEI Titan$""^3$ 上完成的。 300 kV 和 80 kV 的加速电压与单色仪、XFEG、GIF 量子能量分析仪和 SuperX EDX 检测器结合使用。二氧化铪薄膜的电子束结晶分析是在具有 200 kV 电压和 LaB$""_6$ 阴极的 JEOL JEM-2100 上进行的。使用具有 300 kV 电压的 Tecnai F30 G$""^2$ 显微镜和场发射枪进行钻孔实验，也使用二氧化铪薄膜。

#h2([参考文献])

#reflist(([Kendall, J.D., Kumar, S.: The building blocks of a brain-inspired computer. Appl. Phys. Rev. 7, 011305 (2020). https:\/\/doi.org/10.1063/1.5129306],
  [Sebastian, A., Le Gallo, M., Khaddam-Aljameh, R., Eleftheriou, E.: Memory devices and applications for in-memory computing. Nat. Nanotechnol. 15, 529–544 (2020). https:\/\/doi.org/10.1038/s41565-020-0655-z],
  [Strobel, J., Neelisetty, K.K., Chakravadhanula, V.S.K., Kienle, L.: Transmission electron microscopy on memristive devices: an overview. Appl. Microsc. 46, 206–216 (2016). https:\/\/doi.org/10.9729/AM.2016.46.4.206],
  [Yang, Y., et al.: Probing electrochemistry at the nanoscale: in situ TEM and STM characterizations of conducting filaments in memristive devices. J. Electroceramics 39, 73–93 (2017). https:\/\/doi.org/10.1007/s10832-017-0069-y],
  [Sun, W., et al.: Understanding memristive switching via in situ characterization and device modeling. Nat. Commun. 10 (2019). https:\/\/doi.org/10.1038/s41467-019-11411-6],
  [Xu, H., et al.: Dynamic structure-properties characterization and manipulation in advanced nanodevices. Mater. Today Nano 7, 100042 (2019). https:\/\/doi.org/10.1016/j.mtnano.2019.100042],
  [Yang, X., et al.: A review of in situ transmission electron microscopy study on the switching mechanism and packaging reliability in non-volatile memory. J. Semicond. 42, 013102 (2021). https:\/\/doi.org/10.1088/1674-4926/42/1/013102],
  [Ielmini, D., Waser, R. (eds.): Resistive Switching: From Fundamentals of Nanoionic Redox Processes to Memristive Device Applications. Wiley (2015). https:\/\/doi.org/10.1002/9783527680870],
  [Du, H., et al.: Nanosized conducting filaments formed by atomic-scale defects in redox-based resistive switching memories. Chem. Mater. 29, 3164–3173 (2017). https:\/\/doi.org/10.1021/acs.chemmater.7b00220],
  [Kwon, D.-H., et al.: Atomic structure of conducting nanofilaments in TiO2 resistive switching memory. Nat. Nanotechnol. 5, 148–153 (2010). https:\/\/doi.org/10.1038/nnano.2009.456],
  [Li, C., et al.: Dynamic observation of oxygen vacancies in hafnia layer by in situ transmission electron microscopy. Nano Res. 8, 3571–3579 (2015). https:\/\/doi.org/10.1007/s12274-015-0857-0],
  [Jang, J.H., et al.: Investigation of oxygen-related defects and the electrical properties of atomic layer deposited $upright(H f O)_2$ films using electron energy-loss spectroscopy. J. Appl. Phys. 109, 023718 (2011). https:\/\/doi.org/10.1063/1.3544039],
  [Zahari, F., et al.: Correlation between sputter deposition parameters and I-V characteristics in double-barrier memristive devices. J. Vac. Sci. Technol. B 37, 061203 (2019). https:\/\/doi.org/10.1116/1.5119984],
  [Nufer, S., et al.: Quantitative atomic-scale analysis of interface structures: transmission electron microscopy and local density functional theory. Phys. Rev. Lett. 86, 5066–5069 (2001). https:\/\/doi.org/10.1103/PhysRevLett.86.5066],
  [Nufer, S.: Spatially Resolved Analytical Electron Microscopy at Grain Boundaries of a-Al2O3 (2001)],
  [Kang, H.-J., Kim, J., Oh, J., Back, T., Kim, H.: Ultra-thin TEM sample preparation with advanced backside FIB milling method. Microsc. Microanal. 16, 170–171 (2010). https:\/\/doi.org/10.1017/S1431927610054474],
  [Gurvitch, M., Washington, M.A., Huggins, H.A.: High quality refractory Josephson tunnel junctions utilizing thin aluminum layers. Appl. Phys. Lett. 42, 472–474 (1983). https:\/\/doi.org/10.1063/1.93974],
  [Ishitani, T., Yaguchi, T.: Cross-sectional sample preparation by focused ion beam: a review of ion-sample interaction. Microsc. Res. Tech. 35(4), 320–333 (1996). https:\/\/doi.org/10.1002/(SICI)1097-0029(19961101)35:4\<320::AID-JEMT3\>3.0.CO;2-Q],
  [Strobel, J., et al.: In depth nano spectroscopic analysis on homogeneously switching double barrier memristive devices. J. Appl. Phys. 121, 245307 (2017). https:\/\/doi.org/10.1063/1.4990145],
  [Kiss, K.: Problem Solving with Microbeam Analysis. OCLC: 1058661531. Elsevier Science, Amsterdam (2014)],
  [Vahl, A., et al.: Single target sputter deposition of alloy nanoparticles with adjustable composition via a gas aggregation cluster source. Nanotechnology 28, 175703 (2017). https:\/\/doi.org/10.1088/1361-6528/aa66ef],
  [Hansen, M. et al.: A double barrier memristive device. Sci. Rep. 5 (2015). https:\/\/doi.org/10.1038/srep13753],
  [Jiang, N., Spence, J.C.: Interpretation of Oxygen K pre-edge peak in complex oxides. Ultramicroscopy 106, 215–219 (2006). https:\/\/doi.org/10.1016/j.ultramic.2005.07.004],
  [Klimenkov, M., Möslang, A., Lindau, R.: EELS analysis of complex precipitates in PM 2000 steel. Eur. Phys. J. Appl. Phys. 42, 293–303 (2008). https:\/\/doi.org/10.1051/epjap:2008084],
  [Nigo, S., et al.: Conduction band caused by oxygen vacancies in aluminum oxide for resistance random access memory. J. Appl. Phys. 112, 033711 (2012). https:\/\/doi.org/10.1063/1.4745048],
  [Bruley, J., et al.: Investigations of the chemistry and bonding at niobiumsapphire interfaces. J. Mater. Res. 9, 2574–2583 (1994). https:\/\/doi.org/10.1557/JMR.1994.2574],
  [Imamura, T., Hasuo, S.: Cross-sectional transmission electron microscopy observation of $upright(N b \/ A l O)_x upright(- A l \/ N b)$ Josephson junctions. Appl. Phys. Lett. 58, 645–647 (1991). https:\/\/doi.org/10.1063/1.104556],
  [Winkler, B., et al.: Oxygen K-edge electron energy loss spectra of hydrous and anhydrous compounds. J. Phys. Condens. Matter 25, 485401 (2013). https:\/\/doi.org/10.1088/0953-8984/25/48/485401],
  [Wirth, R., Wunder, B.: Characterization of OH-containing phases by TEM using electron energy-loss spectroscopy (EELS): Clinohumite-OH, chondrodite-OH, phase A, and the (F, OH)-solid solution series of topaz. J. Trace Microprobe Tech. 18(1), 35–50 (2000)],
  [Garvie, L.A.: Can electron energy-loss spectroscopy (EELS) be used to quantify hydrogen in minerals from the O K edge? Am. Mineral. 95, 92–97 (2010). https:\/\/doi.org/10.2138/am.2010.3290],
  [Kosugi, N., Shigemasa, E., Yagishita, A.: High-resolution and symmetry-resolved oxygen K-edge spectra of 0 2. Chem. Phys. Lett. 190, 8 (1992)],
  [Jiang, N., Spence, J.C.H.: On the dose-rate threshold of beam damage in TEM. Ultramicroscopy 113, 77–82 (2012). https:\/\/doi.org/10.1016/j.ultramic.2011.11.016],
  [Mkhoyan, K.A., Silcox, J., Ellison, A., Ast, D., Dieckmann, R.: Full recovery of electron damage in glass at ambient temperatures. Phys. Rev. Lett. 96 (2006). https:\/\/doi.org/10.1103/PhysRevLett.96.205506],
  [Berger, S.D., Salisbury, I.G., Milne, R.H., Imeson, D., Humphreys, C.J.: Electron energy-loss spectroscopy studies of nanometre-scale structures in alumina produced by intense electron-beam irradiation. Philos. Mag. B 55, 341–358 (1987). https:\/\/doi.org/10.1080/13642818708208619],
  [Cazaux, J.: Correlations between ionization radiation damage and charging effects in transmission electron microscopy. Ultramicroscopy 60, 411–425 (1995). https:\/\/doi.org/10.1016/0304-3991(95)00077-1],
  [Ayoola, H.O., et al.: Origin and suppression of beam damage-induced oxygen-K edge artifact from gamma-Al2O3 using Cryo-EELS. Ultramicroscopy 219, 113127 (2020). https:\/\/doi.org/10.1016/j.ultramic.2020.113127],
  [Arhammar, C., et al.: Unveiling the complex electronic structure of amorphous metal oxides. Proc. Natl. Acad. Sci. 108, 6355–6360 (2011). https:\/\/doi.org/10.1073/pnas.1019698108],
  [Seeman, V., et al.: Atomic, electronic and magnetic structure of an oxygen interstitial in neutron-irradiated Al2O3 single crystals. Sci. Rep. 10, 15852 (2020). https:\/\/doi.org/10.1038/s41598-020-72958-9],
  [Fritz, S., et al.: Correlating the nanostructure of Al-oxide with deposition conditions and dielectric contributions of two-level systems in perspective of superconducting quantum circuits. Sci. Rep. 8, 7956 (2018). https:\/\/doi.org/10.1038/s41598-018-26066-4],
  [Malek, A., Eikerling, M.H.: Chemisorbed Oxygen at Pt(111): a DFT study of structural and electronic surface properties. Electrocatalysis 9, xs370–379 (2018). https:\/\/doi.org/10.1007/s12678-017-0436-0],
  [Tan, E., Mather, P.G., Perrella, A.C., Read, J.C., Buhrman, R.A.: Oxygen stoichiometry and instability in aluminum oxide tunnel barrier layers. Phys. Rev. B 71 (2005). https:\/\/doi.org/10.1103/PhysRevB.71.161401],
  [Egerton, R.: Radiation damage to organic and inorganic specimens in the TEM. Micron 119, 72–87 (2019). https:\/\/doi.org/10.1016/j.micron.2019.01.005],
  [Jiang, N.: Electron beam damage in oxides: a review. Rep. Prog. Phys. 79, 016501 (2016). https:\/\/doi.org/10.1088/0034-4885/79/1/016501],
  [Hobbs, L.W.: Murphy’s law and the uncertainty of electron probes. Micro-anal. Microlithogr. 4, 14 (1990)],
  [Zhang, H.-B., Feng, R.-J., Ura, K.: Utilizing the charging effect in scanning electron microscopy. Sci. Prog. 87, 249–268 (2004). https:\/\/doi.org/10.3184/003685004783238490],
  [Williams, D.B., Carter, C.B.: Transmission Electron Microscopy: A Textbook for Materials Science, 2nd edn., 4 pp. Springer, New York (2008)],
  [Carstens, N., et al.: Enhancing reliability of studies on single filament Memristive switching via an unconventional cAFM approach. Nanomaterials 11, 265 (2021). https:\/\/doi.org/10.3390/nano11020265],
  [Liang, C. et al.: Ionic-electronic conductor nanostructures: template-confined growth and nonlinear electrical transport. Small 1, 971–975 (2005). https:\/\/doi.org/10.1002/smll.200500155],
  [Liang, C., Terabe, K., Hasegawa, T., Aono, M.: Resistance switching of an individual Ag 2 S/Ag nanowire heterostructure. Nanotechnology 18, 485202 (2007). https:\/\/doi.org/10.1088/0957-4484/18/48/485202],
  [Liao, Z.-M., et al.: Resistive switching and metallic-filament formation in Ag2S nanowire transistors. Small 5, 2377–2381 (2009). https:\/\/doi.org/10.1002/smll.200900642],
  [Alissawi, N., et al.: Tuning of the ion release properties of silver nanoparticles buried under a hydrophobic polymer barrier. J. Nanoparticle Res. 14, 928 (2012). https:\/\/doi.org/10.1007/s11051-012-0928-z],
  [Li, Y., Wang, Z., Midya, R., Xia, Q., Yang, J.J.: Review of memristor devices in neuromorphic computing: materials sciences and device challenges. J. Phys. D: Appl. Phys. 51, 503002 (2018). https:\/\/doi.org/10.1088/1361-6463/aade3f],
  [Gritsenko, V.A., Perevalov, T.V., Islamov, D.R.: Electronic properties of hafnium oxide: a contribution from defects and traps. Phys. Rep. 613, 1–20 (2016). https:\/\/doi.org/10.1016/j.physrep.2015.11.002],
  [Grossi, A., Zambelli, C., Olivo, P., Crespo-Yepes, A., Martin-Martinez, J., Rodriguez, R., Nafria, M., Perez, E., Wenger, C.: Electrical characterization and modeling of 1T-1R RRAM arrays with amorphous and poly-crystalline $upright(H f O)_2$. Solid-State Electron. 7, 187–193 (2016). https:\/\/doi.org/10.1016/j.sse.2016.10.025],
  [Mittmann, T. et al.: Origin of ferroelectric phase in undoped $upright(H f O)_2$ films deposited by sputtering. Adv. Mater. Interfaces, 1900042 (2019). https:\/\/doi.org/10.1002/admi.201900042],
  [Narasimhan, V.K., et al.: In situ characterization of ferroelectric $upright(H f O)_2$ during rapid thermal annealing. Physica Status Solidi (RRL) – Rapid Res. Lett. 15, 2000598 (2021). https:\/\/doi.org/10.1002/pssr.202000598],
  [Zhang, Y., et al.: Ion-induced damage accumulation and electron-beam-enhanced recrystallization in SrTiO3. Phys. Rev. B 72, 094112 (2005). https:\/\/doi.org/10.1103/PhysRevB.72.094112],
  [Jencic, I., Bench, M.W., Robertson, I.M., Kirk, M.A.: Electron-beam-induced crystallization of isolated amorphous regions in Si, Ge, GaP, and GaAs. J. Appl. Phys. 78, 974–982 (1995). https:\/\/doi.org/10.1063/1.360764],
  [Lulli, G., Merli, P.G., Antisari, M.V.: Solid-phase epitaxy of amorphous silicon induced by electron irradiation at room temperature. Phys. Rev. B 36, 8038–8042 (1987). https:\/\/doi.org/10.1103/PhysRevB.36.8038],
  [Kern, P., Müller, Y., Patscheider, J., Michler, J.: Electron-beam-induced topographical, chemical, and structural patterning of amorphous titanium oxide films. J. Phys. Chem. B 110, 23660–23668 (2006). https:\/\/doi.org/10.1021/jp0642589],
  [Kern, P., Widmer, R., Gasser, P., Michler, J.: Local tuning of conductivity in amorphous titanium oxide films by selective electron beam irradiation. J. Phys. Chem. C 111, 13972–13980 (2007). https:\/\/doi.org/10.1021/jp0711803],
  [Molinari, A., et al.: Configurable resistive response in BaTiO 3 ferroelectric memristors via electron beam radiation. Adv. Mater. 32, 1907541 (2020). https:\/\/doi.org/10.1002/adma.201907541],
  [Neelisetty, K.K., et al.: Electron beam effects on oxide thin films-structure and electrical property correlations. Microsc. Microanal. 25, 592–600 (2019). https:\/\/doi.org/10.1017/S1431927619000175],
  [Gronenberg, O., Carstens, N., Vahl, A., Faupel, F., Kienle, L.: In: Tiginyanu, I., Sontea, V., Railean, S. (eds.) 4th International Conference on Nanotechnologies and Biomedical Engineering. IFMBE Proceedings, pp. 71–74. Springer International Publishing, Cham (2020). https:\/\/doi.org/10.1007/978-3-030-31866-6_15],
  [Vahl, A., Carstens, N., Strunskus, T., Faupel, F., Hassanien, A.: Diffusive memristive switching on the nanoscale, from individual nanoparticles towards scalable nanocomposite devices. Sci. Rep. 9 (2019). https:\/\/doi.org/10.1038/s41598-019-53720-2],
  [Xia, Q., et al.: Impact of geometry on the performance of memristive nanodevices. Nanotechnology 22, 254026 (2011). https:\/\/doi.org/10.1088/0957-4484/22/25/254026],
  [Zintler, A., et al.: FIB based fabrication of an operative Pt/$upright(H f O)_2$/TiN device for resistive switching inside a transmission electron microscope. Ultramicroscopy 181, 144–149 (2017). https:\/\/doi.org/10.1016/j.ultramic.2017.04.008],))
