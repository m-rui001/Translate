#import "../template.typ": *
#import "../figures.typ": *

#ch[附录 B　单位与换算因子]

#quote-block[
  A’RTABA：一种波斯容量单位，主要用作谷物量器。据希罗多德记载，它等于 1 medimnus 加 3 choenices，即 51 choenices = 102 罗马 sextarii，约合 12¾ 加仑；但据 Suidas、Hesychius、Polyaenus（Strat. IV.3, 32）和 Epiphanius（Pond. 24）记载，仅等于 1 阿提卡 medimnus = 96 sextarii。\
  #align(right)[——W. Smith《希腊罗马古物词典》，1875 年]
]

我们所有单位的基础标准最终都是国际单位制（“SI 制”）。但在今后许多年中，我们仍需与英制单位及早期公制残余打交道。因此本附录列出一些英制单位和其他单位到 SI 单位的换算因子。更多换算因子以及对 SI 制的详尽讨论见 [B.1]。

传热学中始终使用的量纲是长度、质量、力、能量、温度和时间。我们一般避免在同一方程中同时使用力和质量量纲，因为力总可以用质量、长度和时间表示，反之亦然。我们并不习惯用“力乘长度”消去能量，因为传热问题中功和热常常必须分别核算。正文偶尔提及电学单位；但这些是约定单位，在英制中没有对应物，因此这里不讨论电学单位。

我们以乘数的形式给出换算因子：将其乘在英制单位上即可得到 SI 单位。例如，Btu 与 J 的关系为

#eqn("B.1", $ 1 "Btu" = 1055.05 "J" $)

可将式 (B.1) 变形，得到数值为 1 的换算因子：

#eqn("B.2", $ 1 = 1055.05 "J"/"Btu" $)

因此，将给定的 Btu 数乘以该因子，就得到相应的焦耳数。后一种形式在复杂方程中换算单位时很有用。例如，换算因子

#eqc[$ 1 = 0.0001663 ("m/s")/("furlong/fortnight") $]

可以只乘在方程某一侧的、以“弗隆每两周”为单位的速度上，将其换算为米每秒#footnote[二战后不久，波音飞机公司的一批物理学家面对工程师们“计算必须用英制单位表示”的愤怒要求，提交了一份完全用这类量纲翻译的报告。]。

注意，SI 单位前可以加词头，表示乘以 10 的相应幂。例如词头 “k” 表示乘以 1000（如 1 km = 1000 m）。完整的 SI 词头见表 B.1。

表 B.2 给出了一批常用单位的乘数。作为使用示例，考虑表中第一项，它给出将 lbm/ft³ 换算为 kg/m³ 的换算因子（“乘数”列）为 16.018。若某液体密度为 62.40 lbm/ft³，可按下式换算为 kg/m³：

#eqn("B.3", $ 62.40 "lb"/"ft"^3 times (16.018 ("kg/m"^3)/("lbm/ft"^3)) = 999.5 "kg/m"^3 $)

#tab("B.1", [SI 词头乘数], [
  #table(columns: (auto, auto, auto, auto, auto, auto), stroke: 0.3pt + luma(190), inset: 3pt, align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    table.header([倍数], [词头], [符号], [倍数], [词头], [符号]),
    [$10^(30)$], [昆它 quetta], [Q], [$10^(-30)$], [匮托 quecto], [q],
    [$10^(27)$], [柔它 ronna], [R], [$10^(-27)$], [柔托 ronto], [r],
    [$10^(24)$], [尧它 yotta], [Y], [$10^(-24)$], [幺托 yocto], [y],
    [$10^(21)$], [泽它 zetta], [Z], [$10^(-21)$], [仄托 zepto], [z],
    [$10^(18)$], [艾可萨 exa], [E], [$10^(-18)$], [阿托 atto], [a],
    [$10^(15)$], [拍它 peta], [P], [$10^(-15)$], [飞托 femto], [f],
    [$10^(12)$], [太拉 tera], [T], [$10^(-12)$], [皮托 pico], [p],
    [$10^9$], [吉咖 giga], [G], [$10^(-9)$], [纳诺 nano], [n],
    [$10^6$], [兆 mega], [M], [$10^(-6)$], [微 micro], [$mu$],
    [$10^3$], [千 kilo], [k], [$10^(-3)$], [毫 milli], [m],
    [$10^2$], [百 hecto], [h], [$10^(-2)$], [厘 centi], [c],
    [$10^1$], [十 deka], [da], [$10^(-1)$], [分 deci], [d],
  )
])

#tab("B.2", [部分常用换算因子], [
  #table(columns: (auto, 1fr), stroke: 0.3pt + luma(190), inset: 3pt, align: (left + horizon, left + horizon),
    table.header([量纲], [换算关系（SI 单位 = 乘数 × 其他单位）]),
    [密度], [kg/m#super[3] = 16.018 × lbm/ft#super[3]],
    [密度], [kg/m#super[3] = 10#super[3] × g/cm#super[3]],
    [扩散率（α、ν、D）], [m#super[2]/s = 0.092903 × ft#super[2]/s],
    [扩散率（α、ν、D）], [m#super[2]/s = 10#super[-6] × 厘沲],
    [能量], [J = 1055.05 × Btu#super[a]],
    [能量], [J = 4.1868 × cal#super[b]],
    [能量], [J = 10#super[-7] × 尔格],
    [能量], [J = 3.6 × 10#super[6] × kW·hr],
    [单位质量能量], [J/kg = 2326.0 × Btu/lbm],
    [单位质量能量], [J/kg = 4186.8 × cal/g],
    [流量], [m#super[3]/s = 6.3090 × 10#super[-5] × gal/min (gpm)],
    [流量], [m#super[3]/s = 4.7195 × 10#super[-4] × ft#super[3]/min (cfm)],
    [流量], [m#super[3]/s = 10#super[-3] × L/s],
    [力], [N = 10#super[-5] × 达因],
    [力], [N = 4.4482 × lbf],
    [热流密度], [W/m#super[2] = 3.154 × Btu/hr·ft#super[2]],
    [热流密度], [W/m#super[2] = 10#super[4] × W/cm#super[2]],
    [传热系数], [W/m2K = 5.6786 × Btu/hr·ft#super[2]°F],
    [长度], [m = 10#super[-10] × 埃（ångström） (Å)],
    [长度], [m = 0.0254 × 英寸],
    [长度], [m = 0.3048 × 英尺],
    [长度], [m = 201.168 × 弗隆],
    [长度], [m = 1609.34 × 英里],
    [长度], [m = 3.0857 × 10#super[16] × 秒差距],
    [质量], [kg = 0.45359 × lbm],
    [质量], [kg = 14.594 × slug],
    [功率], [W = 0.022597 × ft·lbf/min],
    [功率], [W = 0.29307 × Btu/hr],
    [功率], [W = 745.700 × 马力],
    [压力], [Pa = 133.32 × mmHg (0 °C)],
    [压力], [Pa = 248.84 × inH2O (60 °F)],
    [压力], [Pa = 3376.9 × inHg (60 °F)],
    [压力], [Pa = 6894.8 × psi],
    [压力], [Pa = 10#super[5] × 巴],
    [压力], [Pa = 10#super[1325] × 标准大气压],
    [比热容], [J/kg·K = 4186.8 × Btu/lbm·°F],
    [比热容], [J/kg·K = 4186.8 × cal/g·°C],
    [温度], [K = 5/9 × °R],
    [温度], [[K] = (◦C + 273.15)],
    [温度], [[K] = (◦F + 459.67)/1.8],
    [热导率], [W/m·K = 0.14413 × Btu·in/hr·ft#super[2]°F],
    [热导率], [W/m·K = 1.7307 × Btu/hr·ft°F],
    [热导率], [W/m·K = 418.68 × cal/s·cm°C],
    [动力黏度], [Pa·s = 10#super[-3] × centipoise],
    [动力黏度], [Pa·s = 1.4881 × lbm/ft·s],
    [动力黏度], [Pa·s = 47.880 × lbf·s/ft#super[2]],
    [体积], [m#super[3] = 10#super[-3] × L],
    [体积], [m#super[3] = 3.7854 × 10#super[-3] × 加仑],
    [体积], [m#super[3] = 0.028317 × ft#super[3]],
  )
], breakable: true)

#footnote[
  英热单位（Btu）最初定义为使 1 lbm 水升高 1 °F 所需的热量，其数值有多种，主要取决于被加热水的初始温度。上表采用国际表（即蒸汽表）Btu。另有常用的“平均”Btu 为 1055.87 J。相关量：1 therm = $10^5$ Btu；1 quad = $10^(15)$ Btu ≈ 1 EJ；1 冷吨 = 12,000 Btu/hr 的吸热量。
]
#footnote[
  卡路里表示使 1 g 水升高 1 °C 所需的热量。与 Btu 一样，卡路里也有多种数值，取决于水的初始温度。上表采用国际表卡路里（IT 卡）。热化学卡（4.184 J）也曾常用。营养学中的“卡路里”实际上是 1 千卡。
]

#refs-head()
#refs((
  [B.1], [#text("A. Thompson and B. N. Taylor. Guide for the Use of the International System of Units (SI). National Institute of Standards and Technology, Gaithersburg, MD, 2008. url: http://physics.nist.gov/SP811. NIST Special Pub. 811.")],
))
