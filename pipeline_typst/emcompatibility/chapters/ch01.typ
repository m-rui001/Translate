#import "../template.typ": *
#import "../figures.typ": *
#h1[第 1 章　绪论]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  我并没有失败。我只是找到了 10 000 种行不通的方法。\
  ——托马斯·A·爱迪生
]

#h2[1.1　什么是 EMC？]

电磁兼容（EMC）是电气与电子工程领域中一门成熟的学科。EMC 是设备或系统在其电磁环境中能令人满意地正常工作，同时不对该环境中任何事物引入不可容忍的电磁骚扰的能力 [1]。换言之，每台设备都必须对电磁骚扰具有一定的抗扰度；另一方面，每台设备又必须把自身的电磁发射保持在足够低的水平，以免干扰其环境中的其他设备（图 1.1）。

#fig("1.1", [EMC 设计工程师眼中的产品], fig-1-1())

#h2[1.2　EMC 与 EMI]

EMI 代表电磁干扰，常与 EMC 混淆。EMI 是指一台电子设备 A 对位于其周围的另一台电子设备 B 造成骚扰。

那么 EMC 与 EMI 有什么区别？符合 EMC 要求的产品在其开发过程中必须接受 EMI 测试。对于符合 EMC 要求的产品，EMI 本不应再发生。这是因为 EMC 合规产品已经证明其电磁抗扰度足够高、电磁发射足够低，从而能在预定环境中无缝工作。

#h2[1.3　为什么 EMC 很重要？]

符合 EMC 要求的产品可降低发生意外干扰与骚扰的风险。然而，为什么这如此重要？EMC 之所以重要，是因为电气设备的干扰与骚扰可能严重伤害人员、基础设施和环境。例如，1992 年，一名妇女因救护车上的心脏设备每次在技术人员打开无线电发射机寻求建议时就会停机而死亡 [12]。另一个例子是 1994 年 7 月 24 日英国米尔福德港 Texaco 炼油厂的爆炸：当时一场电暴引起电网浪涌，使若干泵用电动机跳闸，而另一些仍在运行。这场爆炸造成 26 人重伤，损失达 4800 万英镑 [12]。这些只是众多例子中的两个，它们告诉我们：重视 EMC 合规设计不仅是为了销售产品，更意味着一个产品可靠、客户满意的更安全的世界。

#h2[1.4　EMC 术语与定义]

EMC 学科主要可分为发射与抗扰度（或敏感度）两大类。图 1.2 给出了 EMC 中最重要的术语与定义。其他 EMC 缩写与首字母缩略语可参见本书前言部分第 xxiii 页的“缩写”一章。

#fig("1.2", [EMC 术语与定义], fig-1-2())

#h3[1.4.1　发射]

发射分为传导发射（CE）与辐射发射（RE）。

#blist((
  [#strong[传导发射。] 传导发射在与受试设备（EUT）相连的电缆上测量。对于商用与工业用电气/电子设备，又区分不同的发射方面：],
))
#dlist((
  ([–], [#strong[射频传导发射。] 目标：防止所连电缆产生辐射，并避免对所连设备造成干扰。商用与工业产品的射频发射测量频率范围为 150 kHz 至 30 MHz（CISPR 32 [2]、FCC 47 CFR Part 15 [3]）。不过，频率范围取决于行业；对于国防与军用产品，其范围可宽达 30 Hz 至 40 GHz（MIL-STD-461G [13]）。]),
  ([–], [#strong[谐波。] 目标：限制注入公共电网的谐波电流。许多设备与机器的市电输入电流往往不是正弦波形的谐波。]),
  ([–], [#strong[闪烁。] 目标：限制公共低压供电系统中的电压变化、电压波动与闪烁。闪烁是由亮度或光谱分布随时间波动的光刺激所引起的视觉不稳定感 [1]。]),
))
#blist((
  [#strong[射频辐射发射。] 目标：防止干扰附近的电气与机电设备。辐射发射在半电波暗室、全电波暗室或开阔场测试场地（OATS）中测量。对于商用与工业产品，辐射发射测量的频率范围为 30 MHz 至 6 GHz（CISPR 32 [2]）或 30 MHz 至 40 GHz（FCC 47 CFR Part 15 [3]）。不过，频率范围取决于行业；对于国防与军用产品，其范围可宽达 10 kHz 至 40 GHz（MIL-STD-461G [13]）。],
))

#h3[1.4.2　抗扰度]

抗扰度分为传导抗扰度/敏感度（CI、CS）、辐射抗扰度/敏感度（RI、RS），以及对静电放电（ESD）或电磁脉冲（EMP）等现象的抗扰度。

#blist((
  [#strong[传导抗扰度。] 传导抗扰度测试在与 EUT 相连的电缆上进行。对于商用与工业用电气/电子设备，又区分不同的抗扰度方面：],
))
#dlist((
  ([–], [#strong[射频传导抗扰度。] 目标：对射频场感应的传导骚扰具有功能抗扰度。商用与工业产品的传导射频抗扰度测试频率范围为 150 kHz 至 80 MHz（IEC 61000-4-6 [9]）。]),
  ([–], [#strong[EFT。] 目标：对重复性电快速瞬变（EFT，脉冲群）具有功能抗扰度，这类瞬变源于开关瞬变（感性负载中断、继电器触点抖动等）。测试电压为 0.5 kV 至 4 kV（IEC 61000-4-4 [8]）。]),
  ([–], [#strong[浪涌。] 目标：对由开关与雷电瞬变过电压引起的单极性浪涌具有功能抗扰度。测试电压为 0.5 kV 至 4 kV（IEC 61000-4-5 [11]）。]),
  ([–], [#strong[电压暂降。] 目标：对电源端口处的电压暂降、短时中断与电压变化具有功能抗扰度。]),
))
#blist((
  [#strong[射频辐射场抗扰度。] 目标：对远场（80 MHz 至 6 GHz：IEC 61000-4-3 [6]）或近场（26 MHz 至 6 GHz：IEC 61000-4-39 [7]）中的辐射射频电磁波具有功能抗扰度。],
  [#strong[辐射磁场抗扰度。] 目标：对电源频率 50 Hz 与 60 Hz 的磁场骚扰（IEC 61000-4-8 [10]），或无线充电/感应电能传输频率 9 kHz 至 26 MHz 的磁场骚扰（IEC 61000-4-39 [7]）具有功能抗扰度。],
  [#strong[ESD。] 目标：对操作人员直接放电以及人员对相邻物体放电产生的静电放电具有抗扰度。测试电压为 1 kV 至 15 kV（IEC 61000-4-2 [5]）。],
  [#strong[EMP。] 目标：防护电磁脉冲（EMP）。EMP 是一种瞬时、高强度的能量场，可由核爆炸或其他脉冲产生装置引起。如果这种爆炸发生在大气层高空，则称为 HEMP。EMP 是国防与军事应用的主题，而非商用与工业产品的主题。],
))

#h2[1.5　面向 EMC 的设计]

面向 EMC 的设计意味着在产品开发早期就考虑 EMC，而不是只在项目末期才考虑。如果直到产品即将上市前才进行 EMC 测试，就会导致项目延期和预算超支。图 1.3 表明，缺陷在产品生命周期中修复得越晚，代价就越高。以下是关于 EMC 与产品开发的一些要点：

#blist((
  [#strong[EMC 概念。] 必须在开发项目一开始（第一台硬件设计之前）就定义 EMC 概念。该 EMC 概念尤其应明确以下几点：],
))
#dlist((
  ([–], [#strong[接地。] 为产品（系统接地）、产品的子系统（系统内接地）以及 PCBA（板级接地）定义接地概念。]),
  ([–], [#strong[屏蔽。] 定义是否以及如何屏蔽敏感电路与电缆（系统内电缆与外部电缆）。定义屏蔽层的搭接方式。]),
  ([–], [#strong[滤波。] 定义是否以及如何对电缆与导线（系统内电缆与外部电缆）进行滤波。对于离开产品的电缆，尤其要考虑 ESD、EFT 与浪涌。每条电缆都应考虑射频滤波。]),
))
#blist((
  [#strong[迭代测试。] 建议在产品的不同开发迭代阶段测试 EMC 性能（发射、抗扰度）。硬件开发项目通常有四个迭代阶段：面包板、样机、小批试产与量产。良好的做法是在样机阶段进行预合规测试（在内部或未完全认可的合规实验室测试），在后期项目阶段（小批试产、量产）进行完整的合规 EMC 测试。预合规 EMC 测试是节省时间和费用的绝佳选择。内部 EMC 测试的另一个优点是能够持续提升开发团队的 EMC 知识水平。],
))

#fig("1.3", [生命周期成本 [4] 以及不同生命周期阶段修复缺陷的成本], fig-1-3())

#h2[1.6　小结]

#blist((
  [#strong[EMC。] EMC 是设备或系统在其电磁环境中能令人满意地正常工作，同时不对该环境中任何事物引入不可容忍的电磁骚扰的能力。],
  [#strong[EMC 测试。] EMC 测试可分为两类：发射测试与抗扰度测试。],
  [#strong[耦合路径。] EMI 通过传导（相连的电缆）、辐射（直接进出产品）或二者的组合发生。],
  [#strong[面向 EMC 的设计。] 在产品开发早期考虑 EMC 设计，有助于防止预算超支和产品上市延期。],
))

#h2[参考文献]

#ref-entry[[1] International Electrotechnical Commission (IEC). Electropedia: The World's Online Electrotechnical Vocabulary. Feb. 5, 2021. URL: #link("http://www.electropedia.org")[http://www.electropedia.org].]
#ref-entry[[2] CISPR 32 Electromagnetic compatibility of multimedia equipment – Emission requirements. International Electrotechnical Commission (IEC). 2015.]
#ref-entry[[3] Code of Federal Regulations - Title 47 - Chapter I - Subchapter A - Part 15 (FCC 47 CFR Part 15). Federal Communication Commission (FCC, USA). 2021.]
#ref-entry[[4] Commited life cycle costs against time. Fort Belvoir, VA. Defense Acquisition University (DAU). 1993.]
#ref-entry[[5] Electromagnetic compatibility (EMC) - Part 4–2: Testing and measurement techniques - Electrostatic discharge immunity test. International Electrotechnical Commission (IEC). 2008.]
#ref-entry[[6] Electromagnetic compatibility (EMC) - Part 4–3: Testing and measurement techniques - Radiated, radio-frequency, electromagnetic field immunity test. International Electrotechnical Commission (IEC). 2020.]
#ref-entry[[7] Electromagnetic compatibility (EMC) - Part 4–39: Testing and measurement techniques - Radiated fields in close proximity - Immunity test. International Electrotechnical Commission (IEC). 2017.]
#ref-entry[[8] Electromagnetic compatibility (EMC) - Part 4–4: Testing and measurement techniques - Electrical fast transient/burst immunity test. International Electrotechnical Commission (IEC). 2012.]
#ref-entry[[9] Electromagnetic compatibility (EMC) - Part 4–6: Testing and measurement techniques - Immunity to conducted disturbances, induced by radio-frequency fields. International Electrotechnical Commission (IEC). 2013.]
#ref-entry[[10] Electromagnetic compatibility (EMC) - Part 4–8: Testing and measurement techniques - Power frequency magnetic field immunity test. International Electrotechnical Commission (IEC). 2009.]
#ref-entry[[11] Electromagnetic compatibility (EMC) – Part 4–5: Testing and measurement techniques – Surge immunity test. International Electrotechnical Commission (IEC). 2014.]
#ref-entry[[12] Cherry Clough Consultants Ltd. EMI Stories - A collection of 890 real-life short stories about the dangers of electromagnetic interference (EMI). Dec. 8, 2021. URL: https://www.emcstandards.co.uk/emi-stories.]
#ref-entry[[13] MIL-STD-461G - Requirements for the control of electromagnetic interference characteristics of subsystems and equipment. Department of Defense (DoD, USA). 2015.]
