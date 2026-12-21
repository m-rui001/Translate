#import "../template.typ": *

= 第 9 章　一种微型超聚焦磁刺激器及其在外周神经系统中的初步应用

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Micol Colella、Micaela Liberti、Francesca Apollonio、Giorgio Bonmassar]]

== 1　引言

经颅磁刺激 (TMS) 是一种无创脑刺激技术，利用刺激线圈通过头皮发送高强度脉冲磁场。根据法拉第定律，时变磁场会在脑组织内部感应出电场，这可能会引起神经元反应。由于缺乏身体接触，与电无创技术相比，TMS 产生的刺激几乎是无痛的，因此在过去几十年中得到了深入研究。许多研究已经证明 TMS 作为治疗不同神经精神疾病的治疗方案的有效性，其中包括重度抑郁症 \[1\]、慢性疼痛 \[2,3,4,5\]、癫痫 \[6\] 和强迫症 (OCD) \[7\]。此外，TMS 广泛应用于神经科学研究中，以研究皮质内、皮质-皮质和皮质-皮质下相互作用 \[6,8,9\]，并评估大脑活动和行为之间的因果关系，如言语 \[10,11,12\] 和运动映射 \[13,14,15,16,17,18,19\]。尽管取得了成功，但在神经科学研究中使用 TMS 仍存在重大障碍。目前 TMS 的一个主要限制是其有限的空间分辨率，这使得将刺激专门集中到目标皮层区域的任务非常具有挑战性。TMS 的空间分辨率取决于刺激线圈的几何形状和尺寸。Deng 等人对 50 个 TMS 线圈感应电场的焦点进行了深入研究。\[20\]。在这项工作中，作者表明，八字形线圈比圆形线圈更聚焦。例如，Magstim 70 mm 8 字形线圈（P/N 9925, 3190）的焦度为 15 cm #super[2] \[20, 21\]，而 Magstim 90 mm 圆形线圈（P/N 3192）的焦度为 70 cm #super[2] \[20, 21\]。此外，一般来说，较小的线圈比较大的线圈更聚焦，焦点可以小至 5 cm #super[2] \[20\]。因此，人们尝试通过减小刺激线圈的尺寸来提高 TMS 的空间分辨率 \[22,23,24\]。然而，迄今为止，所有尺寸减小的线圈都是针对侵入性 \[24\] 或非侵入性动物应用 \[23\] 设计的。事实上，随着线圈尺寸的缩小（直径小于2厘米），需要更大的电流（几百千安）才能在人体皮质中产生足够的感应电场（\~60-100V/m）。考虑到传统的工程方法在绝缘外壳内使用几匝（\<30）的电线，通过如此大的电流会产生过量的热量和巨大的磁力，这可能会引起安全问题或超出传统电线的规格。为了克服这些技术障碍，我们引入了柔性电路技术来设计新一代小型化线圈，该线圈允许在直径减小（15-20毫米）的多层结构中实现高匝数（100或更多）。这种方法首先被用于开发用于侵入性磁刺激（μMS）的微型线圈，能够在体外\[25\]和体内\[26\]激活神经元电路。基于这些结果，采用柔性电路技术开发了第一代用于无创磁刺激的小型化线圈（μCoil）。μCoil 结构背后的概念由一定数量的平行铜迹线（称为层）组成，沉积在围绕磁芯缠绕 N 匝的长柔性基板上。μCoil 的原型是使用四迹 Kapton 片材构建的，围绕直径 1 毫米的铜销缠绕 123 圈。由于每层高 1 毫米，相邻两层之间的距离为 0.5 毫米，因此我们制造了一个 8 毫米高的圆形螺线管 (μCoil)，外径为 15 毫米。通过将两个单个μ线圈配对来获得8字形刺激器，从而获得最大尺寸为30毫米的结构。迄今为止，这些线圈是唯一能够对健康志愿者的周围神经系统进行刺激的 8 字形线圈。在本章中，我们对六种不同 μCoil 几何形状的行为进行了数值研究，以展示每种线圈几何形状如何影响周围神经刺激阈值。

== 2　模型与方法

=== 2.1　μCoil 建模

所有模拟均采用电磁仿真软件 Sim4Life（v.5，Zurich MedTech，苏黎世）。平面环形线圈几何形状代表实际的铜迹线配置。选择两个连续环之间的间距为 1.5 毫米来模拟迹线厚度和间距。考虑了六种不同的几何形状，如图 1 所示。研究的第一个几何形状是两层单圆形线圈，每层绕 1 毫米空气芯缠绕 123 匝。其次，在顶部添加具有与上述相同特性的另外两层，以制成四层单圆形线圈。本文研究的第三种几何结构是八字形配置，它由两个配对在一起的四层单圆形线圈组成，并且电流以相反相位循环。另外建立了三个 8 字形线圈模型，以研究理想铁芯的存在和长度（即线性假设：B = μ #sub[r] H 且 μ #sub[r] = 60）如何改变 μCoil 产生的磁场和电场。每个螺线管缠绕 100 圈，内径和外径分别为 10 毫米和 21 毫米。考虑了三种铁芯长度：9 毫米、23 毫米和41 毫米。在所有几何形状中，圆形四层 μCoil 和 8 字形 μCoil 均已制造并测试。对铁芯μ线圈进行了研究，以增强新开发的μTMS线圈的磁场强度，以供未来的皮质应用。使用 Sim4life 软件（v.5.9，Zurich MedTech，苏黎世）的磁准静态求解器进行电磁模拟。该求解器实现了准静态近似，允许将电场与磁场解耦。考虑到源电流密度 J，根据安培定律计算磁矢量势 A，并用于计算 B 场和 E 场。考虑 8 字​​形线圈时，通过在每个 μCoil 中馈送频率为 1.9 kHz 的正弦电流，并在第一个 μCoil 中提供 0° 相位，在第二个 μCoil 中提供 180° 相位来进行电磁仿真。这两个线圈被放置在解剖神经功能化身体模型 Yoon-Sun (ViP., v4 \[27\]) 手臂上的 8 字形线圈中，对应于桡神经的浅表分支，如图 1 所示。Yoon-Sun 模型的特点是周围神经系统和各种神经纤维的详细表示。该模拟设置通过对健康志愿者进行的实验进行了验证\[28\]。μCoil 驱动正弦电流设置为 1 A，以便在不同配置之间进行比较。

#figimg("1", [四个 8 字形 μCoil 模型。μCoil 模型和神经功能化模型 Yoon-Sun 右臂上的放置，以及两个 8 字形 μCoil 接触点恰好位于手腕区域神经轨迹上方], "figures/ch09_fig1.jpg", width: 84%)

=== 2.2　周围神经刺激建模：滴定分析

为了研究感应电场与周围神经系统之间的相互作用，电磁模拟的结果被输入到动态神经元解算器版本（v.5.9）中，该解算器以多物理场方法嵌入 Sim4Life 中。使用 McIntyre-Richardson-Grill 模型模拟纤维的兴奋行为，该模型基于轴突的双电缆表示，允许分离髓磷脂和下面的节间轴突的电表示 \[29, 30\]。

神经可以被外部电位 V #sub[ext,] 所激发，定义如式（1）所示。1，其中 C 是将每个数据点连接到任意零电压参考的线性路径 \[31\]。

#eq("1", $ upright("V")_(upright("ext")) = - integral_C upright(bold(sans(E))) bullet d bold(l) $)

在这项工作中，对所有模拟的 μCoil 几何形状进行了滴定分析。滴定是一个迭代过程，通过增加强度的脉冲刺激神经来确定神经的刺激阈值。

== 3　结果

=== 3.1　μ线圈产生的磁场

图2显示了每个μCoil在中心横截面上产生的B场的矢量图。在线圈内部，更多层的存在将 B 场沿着线圈的轴引导。磁力线在线圈外部发散并形成闭环。层数加倍后，皮肤上感应的 B 的最大强度从 30 mT 增加到 40 mT，因此在不改变其方向的情况下增加了 33%。当通过配对两个反相馈电的圆形μ线圈形成八字形线圈时，由于两个线圈之间的耦合，B磁力线在八字形线圈的中心形成第三个环路。铁芯的使用改变了 B 场的方向，即在铁芯的整个长度上沿着线圈轴并平行于两个铁芯之间的空间中的线圈表面。在铁和空气之间的界面处，矢量 B 发生偏差，以尊重表面法向分量的连续性。此外，在神经水平（即距皮肤表面2.5毫米）处，41毫米长磁芯的线圈的B场强度比23毫米长磁芯和9毫米长磁芯产生的B场强度分别高15％和50％。

#figimg("2", [每个 μCoil 模型生成的 B 场的矢量视图。箭头显示 B 的方向、方位和强度。B 的强度由对数刻度的颜色条表示，0 dB 参考 40 mT，这是最大值 |乙|当馈入 1 A 电流时，由空芯 8 字形 μCoil（图 c）在皮肤表面感应], "figures/ch09_fig2.jpg", width: 84%)

=== 3.2　μ线圈感应的电场

由四层组成的单个圆形线圈在组织内感应出比两层线圈感应的电场更强的电场：在神经水平上感应的最大电场强度为 1 A，两层圆形线圈为 0.27 V/m，四层圆形线圈为 0.40 V/m（见图 3，图 a 和 b）。8 字形线圈配置将神经上的感应电场强度增加至 0.6 V/m（图 3，图 C）。此外，B 场的方向（图 2）引起 E 场主要沿着手臂的纵轴（因此）沿着桡神经定向。铁芯的存在进一步使 E 沿着神经定向，如图 3 d-f 中的矢量箭头所示。此外，芯越长，感应E的最大强度越高：41mm为2.5V/m，23mm为2.3V/m，9mm为1.6V/m。图 4 显示了两个圆形 μCoil 和空芯 8 字形 μCoil 的电场分量，与神经纤维相切 (E #sub[tan]) 和法向 (E #sub[norm])。八字形 μCoil 引起的切向分量分别比四层和两层单圆形 μCoil 引起的高五倍和七倍，而法向分量则低两倍。

#figimg("3", [Yoon-Sun 模型的手臂在穿过刺激线圈中心的手臂纵向平面上感应的 E 场的方向、方位和强度。E 场的矢量视图叠加在强度分布图上], "figures/ch09_fig3.jpg", width: 84%)

#figimg("4", [两层圆形 μCoil、四层圆形 μCoil 和 8 字形 μCoil 沿神经感应的 E 场的切向（左）和法向（右）分量], "figures/ch09_fig4.jpg", width: 84%)

=== 3.3　周围神经刺激阈值的变化

当模拟手臂暴露于双层单圆形线圈时，计算出的桡神经纤维刺激阈值在 259 A 和 269 A 之间变化。在线圈末端附近产生神经动作电位。将层数从两层增加到四层将每层/线圈中的线圈电流阈值降低到 177.56 A 到 184.39 A 之间的值，而神经元反应的激活位点不受影响。当使用八字形线圈进行模拟时，刺激阈值进一步降低：八字形线圈的感应切向电场高出五倍，将阈值降低到58 A至58.5 A之间；如此小的变化范围可能是由于焦点增强所致。对于所有纤维，神经元反应的激活位点位于 8 字形线圈的中心。起效时间不受层数或线圈形状变化的影响，平均时间保持在 0.8 毫秒左右。当从空气芯更换为铁芯时，起始时间从 0.8 毫秒减少到 0.5 毫秒，这意味着更早的尖峰。核心的存在还将短核心、中核心和长核心的刺激阈值分别从 58 A 降低到 14 A、10.1 A 和 9.4 A，并且进一步沿着神经方向定向 E 场。

== 4　讨论与结论

TMS 刺激器缺乏焦点是未来在临床或神经科学研究中部署此类非侵入性神经刺激器的重大障碍。在过去的几年里，已经提出了几种解决方案来克服这个限制。例如，2010年，Talebinejal和Musallam对由编织利兹线组成的多层小型化线圈进行了数值研究\[23\]，并论证了实现TMS线圈尺寸减小的可行性。此外，他们表明，添加更多层可以增加磁场强度，同时保持线圈面积恒定。Tischler 等人遵循类似的几何形状。2011年，开发出外径26.5毫米的微型线圈。值得注意的是，所有减少 TMS 线圈尺寸的尝试都是针对侵入性 \[24\] 或非侵入性 \[23\] 动物模型。据我们所知，新开发的基于柔性电路技术\[32\]的八字形μCoil是第一个为人体应用制造的小型化线圈原型。对健康志愿者的周围神经系统进行的实验表明，当将μCoil放置在桡神经的浅支上时，可以引发体感神经动作电位（SNAP）。在本章中，我们进行了一项数值研究，旨在展示不同可能的 μCoil 几何形状如何影响桡神经刺激阈值。基于实际制造的三种不同的 μCoils，对六种不同的 μCoils 拓扑进行了建模：单圆形四层和 8 字形线圈最初设计用于在 PNS 上进行测试，而铁芯 8 字形线圈则开发用于针对大脑皮层。每个线圈都放置在神经功能化模型 Yoon-Sun 的桡神经浅支上 \[27\]。本文考虑了多物理场方法，并将电磁模拟与动态神经元解决方案相结合。为了研究添加更多层数的效果，我们首先研究了两层单圆形μCoil，并将其与四层μCoil进行了比较。结果表明，将层数从两层增加到四层，B 场的强度增加了 50%，从而感应出更强的 E 场。因此，四层线圈的刺激阈值较低。通过将两个四层圆形线圈配对在一起获得八字形线圈。这种μCoil能够产生更强的磁场，从而在神经上感应出更强的电场。此外，8字形线圈使E场沿着神经纤维的轨迹定向，从而使线圈与神经之间更好的耦合并降低刺激阈值。通过添加铁芯可以进一步增强这种耦合。此外，结果表明，核心的存在不仅如预期那样增加了感应电场的强度，而且还减少了第一个尖峰的出现时间。然而，应该指出的是，本研究没有考虑铁芯的饱和。因此，由于 B 场强度和 E 场强度的高估，计算的刺激阈值被低估。然而，我们计划接下来对真实核心的非线性进行建模。我们证实，八字形线圈比圆形线圈更有效，因为它增强了焦点以及神经纤维与 E 场之间的耦合。此外，结果表明，铁芯的存在进一步降低了刺激阈值，同时增加了深度，使得这种几何结构适合研究μCoil对大脑皮层的刺激。

== 参考文献

#reflist((
  [Pascual-Leone, A., Walsh, V., & Rothwell, J. (2000). Transcranial magnetic stimulation in cognitive neuroscience - virtual lesion, chronometry, and functional connectivity. Current Opinion in Neurobiology, 10 (2), 232–237.],
  [Kobayashi, M., & Pascual-Leone, A. (2003). Basic principles of magnetic stimulation. Lancet, 2, 145–156.],
  [Fitzgerald, P. B., Fountain, S., & Daskalakis, Z. J. (2006). A comprehensive review of the effects of rTMS on motor cortical excitability and inhibition. Clinical Neurophysiology, 117 (12), 2584–2596.],
  [Najib, U., Bashir, S., Edwards, D., Rotenberg, A., & Pascual-Leone, A. (2011). Transcranial brain stimulation: Clinical applications and future directions. Neurosurgery Clinics of North America, 22 (2), 233–251.],
  [Valero-Cabré, A., Pascual-Leone, A., & Coubard, O. A. (2011). Transcranial magnetic stimulation (TMS) in basic and clinical neuroscience research. Revue Neurologique (Paris), 167 (4), 291–316.],
  [Rotenberg, A. (2010). Prospects for clinical applications of transcranial magnetic stimulation and real-time EEG in epilepsy. Brain Topography, 22 (4), 257–266.],
  [Carmi, L., Alyagon, U., Barnea-Ygael, N., Zohar, J., Dar, R., & Zangen, A. (2018). Clinical and electrophysiological outcomes of deep TMS over the medial prefrontal and anterior cingulate cortices in OCD patients (Vol. 11, p. 158). Brain Stimulation.],
  [Horvath, J. C., Perez, J. M., Forrow, L., Fregni, F., & Pascual-Leone, A. (2011). Transcranial magnetic stimulation: A historical evaluation and future prognosis of therapeutically relevant ethical concerns. Journal of Medical Ethics, 37 (3), 137–143.],
  [Rotenberg, A., Horvath, J., & Pascual-Leone, A.. (2014). Transcranial magnetic stimulation series editor. Book],
  [Jennum, P., Friberg, L., Fuglsang-Frederiksen, A., & Dam, M. (1994). Speech localization using repetitive transcranial magnetic stimulation. Neurology, 44 (2), 269.],
  [Wassermann, E. M., et al. (1999). Repetitive transcranial magnetic stimulation of the dominant hemisphere can disrupt visual naming in temporal lobe epilepsy patients. Neuropsychologia, 37, 537–544.],
  [Epstein, C. M., et al. (1999). Localization and characterization of speech arrest during transcranial magnetic stimulation. Clinical Neurophysiology, 110, 1073.],
  [Wassermann, E. M., McShane, L. M., Hallett, M., & Cohen, L. G. (1992). Noninvasive mapping of muscle representations in human motor cortex. Electroencephalography and Clinical Neurophysiology/Evoked Potentials, 85 (1), 1–8.],
  [Brasil-Neto, J. P., Cohen, L. G., Panizza, M., Nilsson, J., Roth, B. J., & Hallett, M. (1992). Optimal focal transcranial magnetic activation of the human motor cortex: Effects of coil orientation, shape of the induced current pulse, and stimulus intensity. Journal of Clinical Neurophysiology, 9 (1), 132–136.],
  [Cincotta, M., et al. (2006). Mechanisms underlying mirror movements in Parkinson’s disease: A transcranial magnetic stimulation study. Movement Disorders, 21 (7), 1019–1025.],
  [Cincotta, M., & Ziemann, U. (2008). Neurophysiology of unimanual motor control and mirror movements. Clinical Neurophysiology, 119, 744.],
  [Civardi, C., Vicentini, R., Collini, A., Boccagni, C., Cantello, R., & Monaco, F. (2009). Motor cortical organization in an adult with hemimegalencephaly and late onset epilepsy (Vol. 460, p. 126). Neuroscience Letters.],
  [Martinez, M., Brezun, J. M., Zennou-Azogui, Y., Baril, N., & Xerri, C. (2009). Sensorimotor training promotes functional recovery and somatosensory cortical map reactivation following cervical spinal cord injury. The European Journal of Neuroscience, 30 (12), 2356–2367.],
  [Karl, A., Birbaumer, N., Lutzenberger, W., Cohen, L. G., & Flor, H. (2001). Reorganization of motor and somatosensory cortex in upper extremity amputees with phantom limb pain. The Journal of Neuroscience, 21 (10), 3609–3618.],
  [De Deng, Z., Lisanby, S. H., & Peterchev, A. V. (2013). Electric field depth-focality tradeoff in transcranial magnetic stimulation: Simulation comparison of 50 coil designs. Brain Stimulation, 6 (1), 1–13.],
  [Hovey, C., & Jalinous, R. (2006). The guide to magnetic stimulation. Magstim, 20 (4), 284–287.],
  [Salinas, F. S., Lancaster, J. L., & Fox, P. T. (2009). 3D modeling of the total electric field induced by transcranial magnetic stimulation using the boundary element method. Physics in Medicine and Biology, 54, 3631.],
  [Talebinejad, M., & Musallam, S. (2010). Effects of TMS coil geometry on stimulation specificity. In 2010 Annual international conference of the IEEE Engineering in Medicine and Biology Society EMBC’10, pp. 1507–1510.],
  [Tischler, H., et al. (2011). Mini-coil for magnetic stimulation in the behaving primate. Journal of Neuroscience Methods, 194 (2), 242–251.],
  [Bonmassar, G., Lee, S. W., Freeman, D. K., Polasek, M., Fried, S. I., & Gale, J. T. (2012). Microscopic magnetic stimulation of neural tissue. Nature Communications, 3, 910–921.],
  [Park, H. J., Bonmassar, G., Kaltenbach, J. A., Machado, A. G., Manzoor, N. F., & Gale, J. T. (2013). Activation of the central nervous system induced by micro-magnetic stimulation. Nature Communications, 4, 1–9.],
  [Gosselin, M.-C., et al. (2014). Development of a new generation of high-resolution anatomical models for medical device evaluation: The virtual population 3.0. Physics in Medicine and Biology, 59 (18), 5287–5303.],
  [Colella, M., et al. (2019). A microTMS system for peripheral nerve stimulation. Brain Stimulation, 12 (2), 521.],
  [McIntyre, C. C., & Grill, W. M. (2002). Extracellular stimulation of central neurons: Influence of stimulus waveform and frequency on neuronal output. Journal of Neurophysiology, 88 (4), 1592–1604.],
  [McIntyre, C. C., Richardson, A. G., & Grill, W. M. (2002). Modeling the excitability of mammalian nerve fibers: Influence of afterpotentials on the recovery cycle. Journal of Neurophysiology, 87 (2), 995–1006.],
  [Sim4life Documentation. ZMT Zurich MedTech AG.],
  [Colella, M., et al. (2019). Ultra-focal magnetic stimulation using a μTMS coil: A computational study, 2019. In 41st Annual international conference of the IEEE Engineering in Medicine and Biology Society, pp. 3987–3990]))
