#import "../template.typ": *

= 第 17 章　MRI 中植入式医疗器械的射频诱发非预期刺激

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[James E. Brown、Rui Qiang、Paul J. Stadnik、Larry J. Stotts、Jeffrey A. Von Arx]]

== 1　引言

作为软组织成像的首选成像方式，近年来，人们对为使用有源可植入医疗设备 (AIMD) 的患者提供磁共振成像 (MRI) 产生了浓厚的兴趣。从历史上看，由于与 AIMD 存在多种潜在危险的相互作用，这些患者一直无法使用这一重要的诊断工具 \[1\]。AIMD 的示例包括起搏器、人工耳蜗、植入式血糖监测仪、脊髓刺激器和深部脑刺激器。

AIMD 制造商与 MRI 制造商、监管机构和学术界合作制定了一项技术规范，概述了评估多种危害风险的测试方法 \[2\]。在测试方法中，根据场分量（静态、梯度或射频 (RF)）区分危险，并导出保守的测试条件，以在实验室环境中对设备施加超出复杂 MR 环境中可能承受的压力。

对于使用有源植入式医疗设备的患者来说，MRI 的潜在危险之一是射频感应整流电压。入射到设备上的射频能量可能会被内部有源组件整流，并对设备电极附近的组织造成意外刺激。为了评估患者面临的风险，设备制造商使用计算人体模型来量化设备上的事件射频，并进行台式测试以确定意外刺激的可能性。

对于起搏器等心脏植入式电子设备 (CIED)，如果整流电压超过患者的生理阈值，可能会引起意外的心脏刺激 (UCS)，从而导致心动过速。目前正在开发含铅 CIED 的标准测试，以量化这些设备的 UCS 风险 \[3\]。射频引起的 UCS 的安全评估利用计算人体模型 (CHM)。

在这项工作中，下一节将讨论使用 CHM 评估 RF 引起的意外刺激的一般过程。然后，在下一节中，将该过程应用于起搏器作为示例，了解 UCS 的具体危害。接下来，讨论模型开发对该分析结果的影响。最后，介绍了这项工作的总体影响以及未来工作应考虑的领域。

== 2　使用计算人体模型评估射频引起的意外刺激

使用 CHM 对 MRI 中的 AIMD 进行基于风险的安全评估有很多优点 \[4, 5\]。入射到含铅 AIMD 上的射频感应能量通常通过使用众所周知的传递函数方法 \[6, 7\] 进行计算，如下所示

#eqn($ V_(D U T) = A integral_0^L S (tau) bullet E_(t a n) (tau) d tau . $)

这里，V #sub[DUT] 是被测 AIMD 处的电压，S 是传递函数，E #sub[tan] 是与引线路径相切的入射电场的部分。这些引线模型与通过电磁仿真得出的 CHM 内的射频场分布相结合，以保守地估计感应射频电平。

由于谐振现象的存在，引线设备的预测感应射频电平的变化非常大。这些共振效应在文献 \[8,9,10,11\] 中得到了广泛的研究，通常是在射频感应加热方面，但同样的原理也适用于植入式脉冲发生器 (IPG) 处感应的射频电平。射频加热在引线的远端进行评估，而射频感应能量在近端进行量化，但除此之外，这些现象非常相关。两者都可能受到 IPG 端接阻抗的不同影响 \[12\]。

=== 2.1　CHM 内的 三维场分布

使用涵盖不同身体位置、MR 线圈、地标位置的身高和 BMI 的人群的 CHM 库来研究沿着导联路径的预期电磁场的分布。整体流程如图1流程图所示。

#figcetz("1", [流程图说明了评估防止射频引起的意外刺激对患者造成伤害的工作流程], {
  canvas({
    import "@preview/cetz:0.5.3": draw
    import draw: *

let bx(x1, y1, x2, y2, w, t, b) = {
  rect((x1, y1), (x2, y2), stroke: 0.9pt + c-main-d, fill: c-soft2, radius: 2pt)
  content(((x1 + x2)/2, (y1 + y2)/2), block(width: w, align(center, text(size: 7.3pt)[#text(weight: "bold", fill: c-main-d)[#t]#linebreak()#b])))
}
bx(-5.6, 0.3, -0.15, 2.3, 4.7cm, [建立三维电场模型], [在多种人体模型变体、射频线圈和位置下计算电场分布。])
bx(0.15, 0.3, 5.6, 2.3, 4.7cm, [生成 AIMD 系统模型], [为每种 AIMD 系统配置（器械/导线组合）建立并验证局部单元模型。])
bx(-5.6, -2.15, 5.6, -0.75, 10.3cm, [计算并分析 IPG 处的感应射频电平], [针对每个人体模型变体和每种 AIMD 系统配置，计算多条路径的感应射频电平。])
bx(-4.3, -4.25, 4.3, -2.85, 8.0cm, [确定器械注入的目标射频电平], [确定系统中每条导线组合的目标射频电平；将 AIMD 暴露于目标电流，并监测整流电压（如有）。])
bx(-4.8, -5.95, 4.8, -4.65, 9.0cm, [安全评估], [确保整流电压（如有）不会引起非预期刺激。])
let ar(x1, y1, x2, y2) = line((x1, y1), (x2, y2), stroke: 1.1pt + c-main, mark: (end: ">", fill: c-main, scale: 0.5))
line((-2.875, 0.3), (-2.875, 0.08), (2.875, 0.08), (2.875, 0.3), stroke: 1.1pt + c-main)
ar(0, 0.08, 0, -0.73)
ar(0, -2.15, 0, -2.83)
ar(0, -4.25, 0, -4.63)

  })
}, width: 92%)

=== 2.2　AIMD系统模型

先导模型是在一种或多种组织模拟介质 (TSM) 中通过数值或实验方法开发的 \[13,14,15,16,17\]。一旦传递函数应用于人体（通过 CHM），应选择同质 TSM 来准确计算感应射频电平。第 1 节讨论了在先导模型开发过程中使用的 TSM 计算得出的 RF 电平的可变性。4.

CHM 沿引线轨迹的几何精度（包括放置引线的器官的连续性）对于模型的精度至关重要。周围解剖结构和组织参数等关键参数的变化必须包含在用于生成最坏情况预测射频感应能量的模拟集中。

=== 2.3　AIMD 响应评估

然后进行风险评估以确定台式射频注入测试的一组目标暴露值。由于整流电压的非线性特性，必须使用大信号射频电平进行测试（即结果无法缩放）。观察到的整流电压可以与患者预期的生理反应进行比较，这取决于电极附近的特定组织。

作为评估特定植入设备的这种危险的示例，下一节将详细介绍起搏器系统的这一过程。类似的方法可用于将分析扩展到其他类型的 AIMD，包括脊髓刺激器和深部脑刺激器。

== 3　应用于起搏器系统的方法

为了应用教派的程序。2 到 CIED 中，CHM 中的事件字段被提取用于临床相关路径。双导联起搏器系统的方向示例如图 2 所示。

#figimg("2", [双腔起搏器在人体中的定位示例], "figures/ch17_fig2.jpg", width: 84%)

此外，必须为要评估的所有导联组合开发导联模型。据观察，多导联系统的感应射频水平高于单导联系统 \[3\]。

使用每个导联模型和从 CHM 库中提取的场集创建感应 RF 水平的概率分布。此外，如果设备包含 RF 天线，则必须量化天线上的感应电压 \[18, 19\]。然后，进行台式测试，将起搏器暴露在适当范围的目标射频水平下，以便适当地表征患者面临的风险。然后可以将任何观察到的整流电压与波形引起心脏刺激的统计可能性进行比较，例如通过强度持续时间曲线\[19\]。在\[3\]中，标准是意外心脏刺激的概率P(UCS)应小于万分之一。通过计算积分来评估该概率

#eqn($ upright("P") (upright("UCS")) = integral^oo_0 f ( x ) integral^(upright("x"))_0 g ( y ) upright("d") y med upright("d") x . $)

这里，f(x) 是 MRI 期间感应给定整流电压的概率，g(x) 是给定电压是刺激患者心脏组织所需的最小值的概率。如图 3 所示，其中 y 轴是概率，x 轴是电压。该电压是在组织模拟电阻器上监测到的电压，因此与电流成正比。电流是电荷的替代物，是评估刺激概率的真实品质因数。

#figimg("3", [计算意外刺激的概率], "figures/ch17_fig3.jpg", width: 84%)

整流电压的脉冲宽度对于评估意外刺激的可能性很重要。如图 4 所示，众所周知的强度持续时间曲线 \[20\] 可用于确定分析对整流脉冲宽度的依赖性。

#figimg("4", [强度-持续时间曲线], "figures/ch17_fig4.jpg", width: 84%)

== 4　感应射频电平的变化

计算出的 RF 水平取决于所使用的 CHM 以及先导模型开发过程中所使用的组织模拟介质 (TSM)。文献 \[21,22,23,24,25\] 中对射频感应加热这一主题进行了广泛的研究。在这里，我们讨论了 TSM 对感应射频​​电平计算的影响，这最终会影响对意外刺激概率的评估。

近似植入医疗设备引线的基本结构在\[2\]中被描述为SAIMD-1。此处，引线长度更改为 45 cm，以便更好地代表起搏器引线。器件几何结构如图 5 所示。

#figimg("5", [绝缘线的横截面。电线直径为 0.8 毫米，绝缘壁厚为 0.5 毫米], "figures/ch17_fig5.jpg", width: 84%)

引线模型的合并使用类似于\[7\]的方法，其中在电线和器件接地之间引入电压，然后传递函数与电线上的电流分布成正比。周围介质经过一定范围的介电常数和电导率。例如，图 6 给出了 0.2 S/m、1.2 S/m 和 2.2 S/m 的传递函数幅值。

#figimg("6", [对于三种选定的 TSM 电导率，传递函数幅度（v. 长度）与 TSM 介电常数的关系], "figures/ch17_fig6.jpg", width: 84%)

从这些图中可以看出，TSM 的介电常数较低，导致引线低于谐振。由于波长压缩效应，TSM 的电导率较高，谐振行为更加明显。

当然，这些引导模型将导致对患者体内感应射频水平的不同预测，从而导致意外刺激的风险发生变化。将引导模型沿着代表性路径插入到 VHP-Female v3.0 \[26\] 中，并提取事件场值。该路径及其插入模型如图 7 所示。

#figimg("7", [VHP-female v3.0 内的代表性心脏通路（仅选定的解剖特征可见）], "figures/ch17_fig7.jpg", width: 84%)

对于该路径，针对具有不同 TSM 的每个传递函数计算设备处的 RF 感应能量。归一化电压如图 8 所示。值得注意的是，介电常数和电导率越高，用于设备测试的预测感应射频电平就越高。应注意选择适当的 TSM，以便设备测试是保守的，不会使硬件过度暴露于超出临床环境预期的射频水平。

#figimg("8", [预测体内 MRI 射频感应电压与 TSM 介电常数和电导率的关系], "figures/ch17_fig8.jpg", width: 84%)

== 5　讨论

AIMD 制造商使用 CHM 来保护患者免受因射频引起的意外刺激风险而造成的伤害。CHM 的使用可以对数百万种扫描参数、患者体型和解剖结构以及 MR 系统技术场景进行研究。因此，CHM 允许 AIMD 制造商量化低概率事件，例如（对于心脏植入式电子设备）对患者构成高风险的 UCS。

预测的射频感应能量入射到器件上用于台式测试，以便将入射射频电平的概率转换为整流电压的概率。该概率分布与通过生理模型刺激患者的概率相结合。

值得注意的是，预测的 RF 电平取决于模型；因此，应使用适当的 TSM。显示过度共振导联行为的 TSM 将高估事件射频水平，从而高估患者意外刺激的风险。这将导致本可以从该诊断工具中受益的患者无法获得 MRI。

这项工作探讨了该过程在起搏器示例中的应用，其中心脏组织的意外刺激可能导致心动过速。对于其他类别的设备，这可能意味着从肌肉不适到脊柱中意外纤维的募集，再到与刺激大脑深部组织相关的重大影响。

=== 5.1　未来的工作

此处提供的结果适用于 MRI 场内的单个 CHM 和一个设备方向。这些程序对于扩展到一组 CHM 和许多设备是有效的，通过识别低概率的最坏情况评估来实现 AIMD 的安全评估。

该领域的未来工作可以允许对入射射频场和内部设备硬件的电路模型进行联合仿真，特别是可以纠正入射射频电平的有源组件。一种选择是将电路模型与患者体内真实医疗设备引线几何形状的 Tier 4 模型 \[2\] 以及 MR 线圈相结合。此外，计算方法已被证明可以有效评估一系列匀场条件 \[27, 28\]。

此外，将生理模型纳入电磁 CHM 可以消除对临床数据的需要，以评估校正波形与刺激组织的概率之间的关系。该技术的另一个好处是评估临床环境中不常用的波形，包括可能无法模拟治疗波形的跨通道整流。

== 参考文献

#reflist((
  [Kalin, R., & Stanton, M. S. (Apr 2005). Current clinical issues for MRI scanning of pacemaker and defibrillator patients. Pacing and Clinical Electrophysiology, 28 (4), 326–328.],
  [ISO/TS 10974:2018 (E). (2018). Assessment of the safety of magnetic resonance imaging for patients with an active implantable medical device.],
  [AAMI PC76 (Draft), “Requirements and Test Protocols for Safety of Patients with Pacemakers and ICDs Exposed to MRI”, to be published.],
  [Wilkoff, B. L., et al. (2013). Safe magnetic resonance imaging scanning of patients with cardiac rhythm devices: A role for computer modeling. Heart Rhythm, 10 (12), 1815–1821.],
  [Brown, J. E., et al. (2016). MR conditional safety assessment of implanted medical devices: Advantages of computational human phantoms. In: Proceedings of 38th Annual International Conference IEEE EMBC, Orlando, FL, pp. 6465–6468.],
  [Park, S.-M., et al. (2007). Calculation of MRI-induced heating of an implanted medical Lead wire with an electric field transfer function. Journal of Magnetic Resonance Imaging, 26, 1278–1285.],
  [Feng, S., et al. (2015). A technique to evaluate MRI-induced electric fields at the ends of practical implanted lead. IEEE Transactions on Microwave Theory and Techniques, 63 (1), 305–313.],
  [Brown, J. E. (2012). Radiofrequency heating near medical devices in magnetic resonance imaging. Ph.D. dissertation, Bobby B. Lyle School of Engineering, Southern Methodist University, Dallas, TX.],
  [Brown, J. E., & Lee, C. S. (2013). Radiofrequency resonance heating near medical devices in magnetic resonance imaging. Microwave and Optical Technology Letters, 55, 2–299.],
  [McCabe, S. O., & Scott, J. B. (2014). Cause and amelioration of MRI-induced heating through medical implant lead wires. In 21st electrical New Zealand conference, Hamilton, New Zealand.],
  [McCabe, S. O., & Scott, J. B. (2015). Technique to assess the compatibility of medical implants to the RF field in MRI. In Asia-Pacific Microwave Conference 2015, pp. 6–9.],
  [Liu, J., et al. (2019). On the relationship between impedances of active implantable medical devices and device safety under MRI RF emission. In IEEE Transactions, EMC, Accepted (to be published).],
  [Yao, A., et al. (2019). Efficient and reliable assessment of the maximum local tissue temperature increase at the electrodes of medical implants under MRI exposure. Bioelectromagnetics, 40 (6), 422–433.],
  [Kozlov, M., & Kainz, W. (2017). Comparison of lead electromagnetic model and 3D EM results for helix and straight leads. In Proceedings of 19th International Confernce on Electromagnetic Advances and Applications, pp. 649–652.],
  [Kozlov, M., & Kainz, W. (2018). Lead electromagnetic model to evaluate RF-induced heating of a coax lead: A numerical case study at 128 MHz. IEEE Journal of Electromagnetics. RF and Microwaves in Medicine and Biology, 2 (4), 286–293.],
  [Zastrow, E., Capstick, M., & Kuster, N. (2016).Experimental system for RF-heating characterization of medical implants during MRI. In Proceedings of 24th Annual Meeting ISMRM, Singapore.],
  [Zastrow, E., Yao, A., & Kuster, N. (2017). Practical considerations in experimental evaluations of RF-induced heating of leaded implants. In 32nd URSI GASS, Montreal, Canada.],
  [Brown, J. E., et al. (2018). Calculation of MRI RF-induced voltages for implanted medical devices using computational human models. In S. Makarov et al. (Eds.), Brain and human body modeling: Computational human modeling at EMBC 2018 (pp. 283–294). Cham: Springer Nature.],
  [Brown, J. E., et al. (2018). Calculating RF-induced voltages for implanted medical devices in MRI using computational human models. In Proceedings of 40th annual international conference, IEEE EMBC, Honolulu, HI, pp. 3866–3869.],
  [Coates, S., & Thwaites, B. (2000). The strength-duration curve and its importance in pacing efficiency: A study of 235 pacing leads in 229 patients. PACE, 23, 1273–1277.],
  [Kurpad, K., et al. (2018) MRI RF safety of active implantable medical devices (AIMDs): Effect of conductivity of tissue simulating media on device model accuracy. In Proceedings of 26th annual meeting international society of magnetic resonance in medicine, June 16–21, 2018, Paris, France, pp. 4075.],
  [Min, X., & Sison, S. (2017). Impact of mixed media on transfer functions with a pacemaker system for estimation of RF heating during MRI scans. Computers in Cardiology, 44, 1–4.],
  [Min, X., & Sison, S. (2018). Transfer functions of a spinal cord stimulation systems in mixed media and homogeneous media for estimation of RF heating during MRI Scans. In Proceedings of 40th annual international conference, IEEE EMBC, Honolulu, HI, pp. 2048–2051.],
  [Kurpad, K. N., et al. (Accepted). MRI rf safety of active implantable medical devices (AIMDs): Tissue simulating medium properties for accurate modeling of MRI-conditional AIMDs. In 28th annual meeting international society of magnetic resonance in medicine.],
  [Brown, J. E., et al. (Accepted). MRI safety of active implantable medical devices: Numerical study of the effect of lead insulation thickness on the RF-induced tissue heating at the lead electrode. In 42nd annual international conference, IEEE EMBC.],
  [Noetscher, G. M., et al. (2016). Computational human model VHP-female derived from datasets of the National Library of Medicine. In Proceedings of 38th annual international conference, IEEE EMBC, Orlando, FL, pp. 3350–3353.],
  [Ibrahim, T. S., et al. (2000). Application of finite difference time domain method for the design of birdcage RF head coils using multi-port excitations. Magnetic Resonance Imaging, 10, 733–742.],
  [McElcheran, C. E., Golestanirad, L., Iacono, M. I., et al. (2019). Numerical simulations of realistic lead trajectories and an experimental verification support the efficacy of parallel radiofrequency transmission to reduce heating of deep brain stimulation implants during MRI. Scientific Reports, 9, 2124.]))
