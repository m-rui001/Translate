#import "../template.typ": *
#import "../figures.typ": *
// ==================== 前言 ====================
#h1[前言]

电磁兼容在现代高科技社会中正变得越来越重要。EMC 不再只是帮助确保吸尘器运行时电视屏幕不闪烁；它还能帮助航天任务或医疗设备等关键应用可靠运行。这意味着符合 EMC 要求的设计正受到工程师和管理层的更多关注。

《电磁兼容设计精要：理论与实践》专为设计 EMC 合规电气设备与电子装置的开发工程师而写。本书既可作为 EMC 入门读物供初学者阅读，也可作为专家的快速参考指南。

本书内容经过压缩，聚焦 EMC 基础；在适当之处，各章给出了进一步深入阅读的文献指引。本书既包含理论知识，也包含实践经验：

#dlist((
  ([#strong[理论]], [EMC 导论、必备专门知识以及 EMC 合规设计的基本概念]),
  ([#strong[实践]], [讨论让产品一次性通过 EMC 测试所面临的最大障碍，并提出一些通用的 EMC 设计准则]),
))

多年来，我一直对 EMC 充满热情。是的，这听起来有些奇怪。我的意思是：EMC 并不是什么时髦的话题，你也没法和朋友们聊它（至少没法和非工程师聊），因为他们很快就会觉得无聊。尽管如此，是什么让 EMC 成为许多工程师着迷的领域？对我而言，EMC 意味着把高深的理论知识与实践经验结合在一起，也意味着我们这些产品开发工程师对用户和社会负有的责任——把安全可靠的产品推向市场。祝阅读愉快！

#v(0.5em)
#align(right)[
  Reto B. Keller\
  瑞士施维茨州艾恩西德伦\
  2022 年 4 月
]

// ==================== 致谢 ====================
#h1[致谢]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  关系建立在四项原则之上：尊重、理解、接纳与欣赏。\
  ——圣雄甘地
]

#v(0.5em)
我坚信教育是繁荣与自由社会的基石。因此，免费开放的教育在我们这个世界至关重要。这正是我决定以开放获取方式出版本书的原因。本书的出版离不开许多人的帮助。借此机会，我谨向所有支持过我的人致以诚挚的谢意：

#blist((
  [#strong[Würth Elektronik eiSos GmbH & Co. KG]：感谢其使本书得以开放获取出版、审阅内容，并提供各种 EMC 元器件的图片与图表。],
  [#strong[Rohde & Schwarz GmbH & Co. KG]：感谢其使本书得以开放获取出版、审阅内容，并提供天线与测量设备的图片与图表。],
  [#strong[A.H. Systems 公司]：感谢其提供无源环形天线 SAS-560 的图片与图表，并支持这本开放获取图书。],
  [#strong[Todd H. Hubing 教授博士]：感谢他在天线与不平衡差分建模（IDM）方面给予的极其宝贵的支持与反馈。Hubing 博士目前是 EMC 领域最杰出的学者之一。Todd，向你致以最诚挚、最深切的谢意。],
  [#strong[Ignacio de Mendizábal 先生]：感谢他对本书内容的反馈。],
  [#strong[Christian Grätzer 先生]：感谢他对本书的支持。],
  [#strong[Heik Heinrich Hellmich 博士]：感谢他对本书的支持：“我对 EMC 学院的活动感到非常兴奋，并相信本书将是弥合 EMC 意识不足这一缺口的又一重要步骤，而即将到来的能源与数字化转型正需要这样的意识。”],
  [#strong[Hans-Dieter Lang 教授博士]：感谢他对本书的支持。],
  [#strong[Claudio Pfister 先生]：感谢他对本书的支持。],
  [#strong[Simon Durrer 先生]：感谢他对本书的支持。],
  [#strong[Simon Saado 先生]：感谢他对本书的支持。],
  [#strong[Veronika Schärer 女士]：感谢她对本书的支持。],
  [#strong[Benyamin Farzaneh Aghajarie 先生]：感谢他对本书的支持。],
  [#strong[Patrick DeRoy 先生]：感谢他对本书的支持：“我很高兴支持 EMC 学院针对 EMC 问题核心根源——教育——所开展的倡议。我坚信，更好地理解电磁学以及我们设计中从集成电路到系统层面所发生的基础物理现象，将使我们每个人在未来都能设计出稳健且合规的解决方案。”],
  [#strong[Adrian Bucher 先生]：感谢他对本书的支持：“Reto，感谢你与我们分享这些有用的专门知识！阅读你的文章让 EMC 变得更有趣，也不再那么神秘！”],
  [#strong[Christoph Hauser 先生]：感谢他对本书的支持：“这个项目有助于理解 EMC 相关主题，并在开发领域与测试设施之间架起了一座桥梁。很棒！”],
  [#strong[Robert Boll 先生]：感谢他对本书的支持。],
  [#strong[Stefan Gaug 先生]：感谢他对本书的支持。],
  [#strong[Simon Flepp 先生]：感谢他对本书的支持：“我很高兴支持这本开放的 EMC 图书和 EMC 学院。这将有助于把这一重要学科的实用知识传授给热切的硬件工程师，使他们的设计从一开始就能正常工作。”],
  [#strong[Jean Philippe Rey 先生]：感谢他对本书的支持：“一本关于 EMC 的开放图书是一项极好的倡议，祝贺！”],
  [#strong[Christian Gwerder 先生]：感谢他对本书的支持。],
  [#strong[Michael Riner 先生]：感谢他对本书的支持。],
  [#strong[Amann Girrbach 股份公司] 与 #strong[Severin Kresser 先生]：感谢他们对本书的支持。],
  [#strong[Joel Messmer 先生]：感谢他对本书的支持。],
  [#strong[UniBox Wireless Platforms]：感谢其对本书的支持。],
  [#strong[John Lichnerowicz 先生]：感谢他对本书的支持。],
  [#strong[Alejandro Hernandez Arieta 先生]：感谢他对本书的支持。],
  [#strong[Manuel Ziegler 先生]：感谢他对本书的支持。],
  [#strong[Thomas Keilbach 先生]：感谢他对本书的支持。],
  [#strong[Francesc Daura 先生]：感谢他对本书的支持。],
  [#strong[Vinicius Caldeira 先生]：感谢他对本书的支持。],
  [#strong[Charles Glaser 先生] 与 Springer Nature：感谢他们给予本书开放获取出版的机会。],
))

#v(0.5em)
#align(right)[
  Reto B. Keller\
  瑞士施维茨州艾恩西德伦\
  2022 年 4 月
]

// ==================== 缩写 ====================
#h1[缩写]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  检验一个缩写词的关键，是问它有助于交流还是妨碍交流。\
  ——埃隆·马斯克
]

#v(0.5em)
以下列出本书中使用的电磁兼容领域最常见的缩略语与首字母缩写：

#let acr = (
  ("AAMI", [美国医疗器械促进协会（Association for the Advancement of Medical Instrumentation）]),
  ("AC", [交流电（Alternating Current）]),
  ("ADC", [模数转换器（Analog-to-Digital Converter）]),
  ("AF", [天线因子（Antenna Factor）]),
  ("AM", [调幅（Amplitude Modulation）]),
  ("ANSI", [美国国家标准学会（American National Standards Institute）]),
  ("BCI", [大电流注入（Bulk Current Injection）]),
  ("CB", [认证机构（Certified Body）]),
  ("CE", [传导发射（Conducted Emissions）]),
  ("CEN", [欧洲标准化委员会（European Committee for Standardization）]),
  ("CENELEC", [欧洲电工标准化委员会（European Committee for Electrotechnical Standardization）]),
  ("CI", [传导抗扰度（Conducted Immunity）]),
  ("CIGRE", [国际大电网会议（International Council on Large Electric Systems）]),
  ("CISPR", [国际无线电干扰特别委员会（International Special Committee on Radio Interference）]),
  ("CS", [传导敏感度（Conducted Susceptibility）]),
  ("CSA", [加拿大标准协会（Canadian Standards Association）]),
  ("dB", [分贝，对数单位（无量纲）]),
  ("dBd", [天线相对偶极子天线/辐射体的增益]),
  ("dBi", [天线相对各向同性天线/辐射体的增益]),
  ("dBm", [分贝毫瓦，对数单位]),
  ("dBW", [分贝瓦，对数单位]),
  ("DC", [直流电（Direct Current）]),
  ("DFT", [离散傅里叶变换（Discrete Fourier Transform），一种数学运算]),
  ("DPI", [直接功率注入（Direct Power Injection）]),
  ("E3", [电磁环境效应（Electromagnetic Environmental Effects）]),
  ("EEE", [电磁环境效应（Electromagnetic Environmental Effects）]),
  ("EFT", [电快速瞬变，也称脉冲群或 EFT/B（Electrical Fast Transients）]),
  ("EM", [电磁（Electromagnetic）]),
  ("EMC", [电磁兼容（Electromagnetic Compatibility）]),
  ("EMI", [电磁干扰（Electromagnetic Interference）]),
  ("EN", [欧洲标准（European Standards）]),
  ("ERP", [有效辐射功率（Effective Radiated Power）]),
  ("ESD", [静电放电（Electrostatic Discharge）]),
  ("ESL", [（电容器的）等效串联电感（Equivalent Series Inductance）]),
  ("ESR", [（电容器的）等效串联电阻（Equivalent Series Resistance）]),
  ("ETSI", [欧洲电信标准协会（European Telecommunications Standards Institute）]),
  ("EUT", [受试设备（Equipment Under Test）]),
  ("FAC", [全电波暗室，一种辐射发射测试场地（Fully Anechoic Chamber）]),
  ("FAR", [全电波暗室，一种辐射发射测试场地（Fully Anechoic Room）]),
  ("FCC", [美国联邦通信委员会（Federal Communications Commission）]),
  ("FDA", [美国食品药品监督管理局（U.S. Food and Drug Administration）]),
  ("FFT", [快速傅里叶变换，计算 DFT 的快速算法（Fast Fourier Transform）]),
  ("GDT", [气体放电管（Gas Discharge Tube）]),
  ("GND", [地（Ground）]),
  ("GTEM", [吉赫兹横电磁（波）室（Gigahertz Transverse Electromagnetic）]),
  ("HBM", [人体模型（Human Body Model）]),
  ("HEMP", [高空核电磁脉冲（High-altitude Electromagnetic Pulse）]),
  ("HF", [高频（High-Frequency）]),
  ("HV", [高压（High-Voltage）]),
  ("IDM", [不平衡差分建模（Imbalance Difference Modeling）]),
  ("IEC", [国际电工委员会（International Electrotechnical Commission）]),
  ("IECEE", [国际电工委员会电工产品合格测试与认证体系（International Electrotechnical Commission for Electrical Equipment）]),
  ("IEEE", [电气电子工程师学会（Institute of Electrical and Electronics Engineers）]),
  ("IL", [插入损耗，一种高频参数（Insertion Loss）]),
  ("ISM", [工业、科学和医疗（Industrial, Scientific, and Medical）]),
  ("ISO", [国际标准化组织（International Organization for Standardization）]),
  ("ITE", [信息技术设备（Information Technology Equipment）]),
  ("ITU", [国际电信联盟，联合国专门机构（International Telecommunication Union）]),
  ("LF", [低频（Low-Frequency）]),
  ("LISN", [线路阻抗稳定网络（Line Impedance Stabilization Network）]),
  ("LV", [低压（Low-Voltage）]),
  ("MLCC", [多层陶瓷电容器（Multilayer Ceramic Capacitor）]),
  ("MV", [中压（Medium Voltage）]),
  ("NEMP", [核电磁脉冲（Nuclear Electromagnetic Pulse）]),
  ("OATS", [开阔场测试场地，一种辐射发射测试场地（Open Area Test Site）]),
  ("PCB", [印制电路板（Printed Circuit Board）]),
  ("PCBA", [组装好的印制电路板（Printed Circuit Board Assembled）]),
  ("RAM", [吸波材料（Radiation-Absorbent Material）]),
  ("RE", [辐射发射（Radiated Emissions）]),
  ("RF", [射频（Radio-Frequency）]),
  ("RFI", [射频干扰（Radio-Frequency Interference）]),
  ("RI", [辐射抗扰度（Radiated Immunity）]),
  ("RL", [回波损耗，一种高频参数（Return Loss）]),
  ("RMS", [均方根（Root Mean Square）]),
  ("RoHS", [限制在电子电气设备中使用某些有害物质指令（Restriction of Hazardous Substances）]),
  ("RS", [辐射敏感度（Radiated Susceptibility）]),
  ("RTCA", [美国航空无线电技术委员会，美国志愿组织（Radio Technical Commission for Aeronautics）]),
  ("SAC", [半电波暗室，一种辐射发射测试场地（Semi-Anechoic Chamber）]),
  ("SAE", [美国汽车工程师学会，美国标准制定组织（Society of Automotive Engineers）]),
  ("SMD", [表面贴装器件（Surface Mount Device）]),
  ("SMT", [表面贴装技术（Surface Mount Technology）]),
  ("SNR", [信噪比（Signal-to-Noise Ratio）]),
  ("SPICE", [以集成电路为重点的仿真程序（Simulation Program with Integrated Circuit Emphasis）]),
  ("TEM", [横电磁（模）（Transverse Electromagnetic）]),
  ("VSWR", [电压驻波比（Voltage Standing Wave Ratio）]),
)

#datatable(
  ([缩写], [含义]),
  acr.map(((a, b)) => (strong(a), b)),
  widths: (auto, 1fr),
  size: 8.3pt,
)

// ==================== 符号与单位 ====================
#h1[符号与单位]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  在科学中只有物理学，其余一切都不过是集邮。\
  ——开尔文勋爵
]

#v(0.4em)
#tab("1", [符号、量纲与单位（第 1/2 部分）], {
  datatable(
    ([物理量], [符号], [定义], [单位]),
    (
      ([导纳], [$Y$], [$Y = I \/ V$], [西门子 $"S"$]),
      ([衰减常数], [$alpha$], [], [$1\/"m"$]),
      ([电容], [$C$], [$C = Q \/ V$], [法拉 $"F"$]),
      ([容抗], [$X_C$], [$X_C = 1 \/ (2 pi f C)$], [$"Ohm"$]),
      ([复介电常数], [$underline(epsilon)$], [$underline(epsilon) = epsilon' - j epsilon''$], [$"F/m"$]),
      ([复磁导率], [$underline(mu)$], [$underline(mu) = mu' - j mu''$], [$"H/m"$]),
      ([复传播常数], [$underline(gamma)$], [$underline(gamma) = alpha + j beta$], [$1\/"m"$]),
      ([电导率], [$sigma$], [$sigma = J \/ E$], [$"S/m"$]),
      ([电流], [$I$], [$|I| = d Q \/ d t$], [安培 $"A"$]),
      ([电流密度], [$J$], [$|J| = d I \/ d A$], [$upright("A/m"^2)$]),
      ([介质电导率], [$sigma$], [$sigma = omega epsilon''$], [$"S/m"$]),
      ([介电常数], [$epsilon'$], [$epsilon' = epsilon'_r epsilon_0 = |D| \/ |E|$], [$"F/m"$]),
      ([耗散因数、损耗因数], [$D$], [$D = tan(delta) = epsilon'' \/ epsilon'$], [无量纲]),
      ([电荷], [$Q$], [], [库仑 $"C"$]),
      ([电场强度], [$E$], [$E = F \/ Q'$], [$"V/m"$]),
      ([电通量密度], [$D$], [$epsilon_0 epsilon_r E$], [$upright("C/m"^2)$]),
      ([电损耗因数], [$epsilon''$], [$epsilon'' = J_"loss" \/ (omega E)$], [$"F/m"$]),
      ([电极化强度], [$P$], [$P = D - epsilon_0 E$], [$upright("F V/m"^2)$]),
      ([电极化率], [$chi_e$], [$chi_e = epsilon_r - 1$], [无量纲]),
      ([电动势], [$upright("emf")$], [$integral.cont (E dot d l)$], [伏特 $"V"$]),
      ([力], [$F$], [$F = q E + q v times B$], [牛顿 $"N"$]),
      ([频率、角频率], [$f, omega$], [$f = 1 \/ T$， $omega = 2 pi f$], [$1\/"sec" = "Hz"$、$1\/"rad"$]),
      ([阻抗], [$Z$], [$Z = V \/ I$], [$"Ohm"$]),
    ),
    widths: (auto, auto, 1fr, auto),
    size: 8.4pt,
  )
})

#tab("2", [符号、量纲与单位（第 2/2 部分）], {
  datatable(
    ([物理量], [符号], [定义], [单位]),
    (
      ([（本征）波阻抗], [$eta$], [$eta = E \/ H$], [$"Ohm"$]),
      ([电感], [$L$], [$L = V \/ (d I \/ d t)$], [亨利 $"H"$]),
      ([感抗], [$X_L$], [$X_L = 2 pi f L$], [$"Ohm"$]),
      ([损耗角正切（耗散因数）], [$tan(delta)$], [$tan(delta) = epsilon'' \/ epsilon'$], [无量纲]),
      ([磁场强度], [$H$], [$integral.cont (H dot d l) = I$], [$"A/m"$]),
      ([磁通量], [$Phi$], [$Phi = B dot A$], [韦伯 $"Wb" = "V s"$]),
      ([磁通密度], [$B$], [$B = mu_0 (H + M)$], [特斯拉 $"T"$]),
      ([磁损耗因数], [$mu''$], [], [$"H/m"$]),
      ([磁导率], [$mu'$], [$mu' = B \/ H$], [$"H/m"$]),
      ([磁化率], [$chi_m$], [$chi_m = mu_r - 1$], [无量纲]),
      ([磁化强度], [$M$], [$M = B \/ mu_0 - H$], [$"A/m"$]),
      ([互感], [$M_(i j)$], [$M_(i j) = Phi_j \/ I_i$], [$"H"$]),
      ([相位常数], [$beta$], [$beta = 2 pi \/ lambda$], [$1\/"m"$]),
      ([功率], [$P$], [$P = d W \/ d t$], [瓦特 $"W"$]),
      ([电容器品质因数], [$Q$], [$Q = 1 \/ tan(delta)$], [无量纲]),
      ([电感器品质因数], [$Q$], [$Q = 2 pi f L \/ R$], [无量纲]),
      ([相对介电常数], [$epsilon_r$], [$epsilon'_r = epsilon' \/ epsilon_0$], [无量纲]),
      ([相对磁导率], [$mu_r'$], [$mu'_r = mu' \/ mu_0$], [无量纲]),
      ([电阻], [$R$], [$Re(Z)$], [$"Ohm"$]),
      ([电阻率], [$rho$], [$rho = 1 \/ sigma$], [$"Ohm m"$]),
      ([电压], [$V$], [$V = -upright("emf")$], [伏特 $"V"$]),
      ([速度], [$v$], [$v = s \/ t$], [$"m/sec"$]),
      ([波长], [$lambda$], [$lambda = 2 pi \/ beta$], [米 $"m"$]),
    ),
    widths: (auto, auto, 1fr, auto),
    size: 8.4pt,
  )
})
