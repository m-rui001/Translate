#import "../template.typ": *
#import "../figures.typ": *

#ch[附录 A　部分材料的热物性]

#quote-block[
  所谓性质，一旦从物体中分离割裂，
  便破坏其本性：
  如重量之于岩石，
  热之于火，
  流动之于广水，
  触之于有形之物，
  无形之于不可见之虚空。\
  #align(right)[——卢克莱修《物性论》，公元前 50 年]
]

本附录包含八张热物性数据表及其他物理常数表，列表如下。

#tab("A.0", [附录 A 数据表目录], [
  #table(columns: (auto, 1fr, auto), stroke: 0.3pt + luma(190), inset: 3pt, align: (center + horizon, left + horizon, center + horizon),
    table.header([表], [数据], [页码]),
    [A.1], [金属固体的性质], [365],
    [A.2], [非金属固体的性质], [367],
    [A.3], [饱和液体的性质], [371],
    [A.4], [汽化潜热，$T_("tp")$，$T_c$], [377],
    [A.5], [饱和蒸气的性质（$p != 1 "atm"$）], [378],
    [A.6], [1 atm 下气体的性质], [381],
    [A.7], [国际 CODATA 物理常数], [385],
    [A.8], [正文中的其他物性数据], [385],
  )
])

热物性数据的主要来源是首次报告原始测量数据的文献。次级来源一般指基于原始来源、对其他人的数据作出评述性整理的文献。由于这些表由多种次级（甚至三级）来源整理而成，因此既不是原始来源，也谈不上是次级来源。

不过，我们非常仔细地整理这些数值。我们尝试用不同来源交叉核对，有时会遇到相互矛盾的值。这种矛盾通常源于所报告实验样品之间的差异，或实验本身的精度差异。我们通过判断来源、减少有效数字以迁就分歧，或从表中删去这些数据来解决矛盾。我们尽量不报告超过实际精度的十进制位数。所得数值足以满足大多数计算。但若读者需要高精度，应确认材料的物理组成，然后查阅最新的次级或原始来源。

这些表的格式与半个世纪前 R. M. Drake, Jr. 在其优秀热物性数据附录 [A.1] 中确立的格式十分接近。如今，Drake 的大部分数值已被更精确的测量取代。固体数据的许多次级来源之一是普渡大学的《物质热物性》丛书 [A.2]，该丛书是在 Y. S. Touloukian 及其多位合作者主持下进行的大规模物性汇集工作，各卷自 1970 年起陆续出版，并在随后十年间发布补遗。NIST、IUPAC 等机构此后为许多流体物质建立了标准参考数据与关联式，部分收录于 [A.3–A.11]。这些关联式基于对多次实验的严格评估，并力求保持各热力学性质之间的一致性。我们的流体数据大多取自这些出版物。第三个次级来源是《G. E. 传热数据手册》[A.12]。

未直接取自标准参考关联式 [A.2] 或 [A.3] 的固体数据，来自各类制造商的表格、手册及其他技术文献。虽然我们未逐一记录所有这些不同来源以及在引用时所作的折中，但后面的具体引文涵盖了这些表的大部分数据。

表 A.1 给出各类金属固体的密度、比热、热导率和热扩散率。这些数值取自 [A.2] 第 1、4 卷，或尽可能取自 [A.3]。表中大多数热导率值保留两位有效数字，因为 $k$ 对物理结构的微小差异十分敏感，而这些差异无法在此详述。例如，请注意纯铝与 99% 纯铝之间的显著差异，以及合金铝更大的差异。有关这些金属的特性与使用的更多资料，见 ASM《金属手册》[A.13]。

表 A.1 中大多数金属给出了热导率随温度的变化，比热容则只给出 20 °C 时的值。对大多数材料，低温下热容会低得多。例如，铝、铁、钼和钛的 $c_p$ 在温度从 200 K 降至 20 K 时下降两个数量级。另一方面，对大多数这些金属，$c_p$ 在 300 K 至 800 K 之间变化较为平缓，变化幅度为百分之几十至两倍。在更高温度下，部分金属（铁和钛）的 $c_p$ 出现显著尖峰，这与固-固相变有关。

表 A.2 给出与表 A.1 相同的性质（若有数据），但针对非金属物质。这里许多数据取自 [A.2] 第 2、5 卷及 [A.3]，显示 $k$ 的变化甚至比金属数据更大。例如，所报告的各种砂的 $k$ 相差 500 倍，各种石墨相差 50 倍。由于 $k$ 对纤维材料堆积的微小变化或吸湿材料含水量的变化非常敏感，部分 $k$ 值只能保留一位有效数字。湿土与干土的数据说明了含水量的影响。部分建筑材料数据取自 [A.14] 的大型汇编。

聚合物数据主要来自制造商资料，可靠性明显低于表 A.1 中的金属数据。所引数值主要对应室温。但在加工过程中，大多数这些材料会被加热到几百度，此时流动性更好；从室温到这些温度，比热容可能翻倍。这些聚合物还有多种改性形式；在许多应用中，它们可能添加大量增强填料（例如质量分数 10% 至 40% 的玻璃纤维）。尤其是填料，会显著影响热性能。

表 A.3 给出若干液体的 $rho$、$c_p$、$k$、$alpha$、$nu$、$"Pr"$ 和 $beta$。水的数据来自 [A.15] 和 [A.16]，与截至 2007 年的 IAPWS 推荐值一致；氨的数据来自 [A.4, A.5, A.17]；二氧化碳的数据来自 [A.6–A.8]；甲醇的数据来自 [A.9, A.10, A.18]；氮的数据来自 [A.19, A.20]；氧的数据来自 [A.20, A.21]。HFC-134a 和 HCFC-22 的数据来自 [A.22] 和 [A.23]，CFC-12 和 D2O 的数据来自 [A.11]。对这些液体，$rho$ 的不确定度小于 0.2%，$c_p$ 的不确定度为 1–2%，而 $mu$ 和 $k$ 的典型不确定度为 2–5%；在临界点附近不确定度可能更高。铅的数据遵循 [A.24]，$rho$ 的不确定度为 1%，$c_p$ 和 $mu$ 为 5%，$k$ 约为 10%。汞的数据遵循 [A.3] 和 [A.25]。NaK 的数据遵循 [A.26]，不确定度与铅类似。橄榄油数据来自 [A.27–A.29]。其他物质的数据来自 [A.2]、[A.25] 或其他来源。

表 A.4 的汽化潜热主要来自 NIST 参考数据。表 A.5 给出饱和蒸气的热物性数据，来源与饱和液体相同，不确定度如下一段关于气体的说明。

表 A.6 给出 1 个大气压下气体的热物性：空气数据来自 [A.20, A.30]；氩数据来自 [A.31–A.33]；氨数据取自 [A.4, A.5, A.17]；二氧化碳性质来自 [A.6–A.8]；一氧化碳性质来自 [A.23]；氦数据来自 [A.34–A.36]；氢数据来自 [A.37–A.39]；氮数据来自 [A.19, A.20]；氧数据来自 [A.20, A.21]；水的数据取自 [A.15] 和 [A.16]（与截至 2007 年的 IAPWS 推荐值一致）。这些数据的不确定度因气体而异：通常 $rho$ 的不确定度为 0.02–0.2%，$c_p$ 为 0.2–2%，$mu$ 为 0.3–3%，$k$ 为 2–5%。不确定度在稀薄气体区通常较低，在饱和线或临界点附近较高。低温氦的不确定度稍大。

表 A.7 列出一些基本物理常数的值，取自 [A.40] 及其后续版本。表 A.8 指出本书其他部分列出的物理数据。

#block(breakable: false)[
  #set text(size: 9.3pt)
  #text(weight: "bold")[表 A.1]　金属固体的性质（原文数据表；$20 °"C"$ 下的性质及各温度下的热导率）
  #v(0.25em)
  #align(center)[#image("/figures/appA_753.svg", width: 88%)]
]
#align(center)[#image("/figures/appA_754.svg", width: 88%)]

#block(breakable: false)[
  #set text(size: 9.3pt)
  #text(weight: "bold")[表 A.2]　非金属固体的性质（原文数据表）
  #v(0.25em)
  #align(center)[#image("/figures/appA_755.svg", width: 88%)]
]
#align(center)[#image("/figures/appA_756.svg", width: 88%)]
#align(center)[#image("/figures/appA_757.svg", width: 88%)]
#align(center)[#image("/figures/appA_758.svg", width: 88%)]

#block(breakable: false)[
  #set text(size: 9.3pt)
  #text(weight: "bold")[表 A.3]　饱和液体的热物性（原文数据表）
  #v(0.25em)
  #align(center)[#image("/figures/appA_759.svg", width: 88%)]
]
#align(center)[#image("/figures/appA_760.svg", width: 88%)]
#align(center)[#image("/figures/appA_761.svg", width: 88%)]
#align(center)[#image("/figures/appA_762.svg", width: 88%)]
#align(center)[#image("/figures/appA_763.svg", width: 88%)]
#align(center)[#image("/figures/appA_764.svg", width: 88%)]

#block(breakable: false)[
  #set text(size: 9.3pt)
  #text(weight: "bold")[表 A.4]　部分物质的汽化潜热 $h_("fg")$（kJ/kg），附三相点 $T_("tp")$ 和临界温度 $T_c$（原文数据表）
  #v(0.25em)
  #align(center)[#image("/figures/appA_765.svg", width: 88%)]
]

#block(breakable: false)[
  #set text(size: 9.3pt)
  #text(weight: "bold")[表 A.5]　饱和蒸气的热物性（$p != 1 "atm"$）（原文数据表）
  #v(0.25em)
  #align(center)[#image("/figures/appA_766.svg", width: 88%)]
]
#align(center)[#image("/figures/appA_767.svg", width: 88%)]
#align(center)[#image("/figures/appA_768.svg", width: 88%)]

#block(breakable: false)[
  #set text(size: 9.3pt)
  #text(weight: "bold")[表 A.6]　1 atm 下气体的热物性（原文数据表）
  #v(0.25em)
  #align(center)[#image("/figures/appA_769.svg", width: 88%)]
]
#align(center)[#image("/figures/appA_770.svg", width: 88%)]
#align(center)[#image("/figures/appA_771.svg", width: 88%)]
#align(center)[#image("/figures/appA_772.svg", width: 88%)]
#align(center)[#image("/figures/appA_773.svg", width: 88%)]

#tab("A.7", [2018 CODATA 物理常数。经 2018 年调整后，此处所列所有数值均为精确定义值。], [
  #table(columns: (1fr, auto, auto), stroke: 0.3pt + luma(190), inset: 3pt, align: (left + horizon, right + horizon, left + horizon),
    table.header([常数], [数值], [单位]),
    [阿伏伽德罗常数 $N_A$], [$6.022 140 76 times 10^26$], [$"molecules/kmol"$],
    [玻尔兹曼常数 $k_B$], [$1.380 649 times 10^(-23)$], [$"J/K"$],
    [通用气体常数 $R^° = N_A k_B$], [$8314.462 618 dots$], [$"J/kmol" dot "K"$],
    [真空中光速 $c_o$], [$299 792 458$], [$"m/s"$],
    [标准重力加速度 $g$], [$9.806 65$], [$"m/s"^2$],
    [斯特藩-玻尔兹曼常数 $sigma$], [$5.670 374 419 dots times 10^(-8)$], [$"W/m"^2 "K"^4$],
    [维恩位移定律常数 $(lambda T)_(e_lambda = max)$], [$2897.771 955 dots$], [$mu"m" dot "K"$],
  )
])

#tab("A.8", [正文中给出的其他物性数据], [
  #table(columns: (auto, 1fr, auto), stroke: 0.3pt + luma(190), inset: 3pt, align: (left + horizon, left + horizon, center + horizon),
    table.header([位置], [数据], [页码]),
    [表 1.2], [电磁波谱], [28],
    [图 2.2、2.3], [金属、液体和气体的热导率], [52, 53],
    [式 (9.2a)、表 9.1], [表面张力], [479, 480],
    [表 10.1], [总发射率], [546],
    [表 11.3], [Lennard-Jones 常数和分子量], [689],
    [表 11.4], [碰撞积分], [690],
    [表 11.5], [摩尔比容和潜热], [694],
  )
])

#refs-head()
#refs((
  [A.1], [#text("E. R. G. Eckert and R. M. Drake, Jr. Analysis of Heat and Mass Transfer. McGraw-Hill Book Company, New York, 1972.")],
  [A.2], [#text("Y. S. Touloukian. Thermophysical Properties of Matter. vols. 1–6, 10, and 11. Purdue University, West Lafayette, IN, 1970 to 1975.")],
  [A.3], [#text("C. Y. Ho, R. W. Powell, and P. E. Liley. Thermal conductivity of the elements: A comprehensive review. J. Phys. Chem. Ref. Data, 3, 1974. Published in book format as Supplement No. 1 to the cited volume. References 735")],
  [A.4], [#text("S. A. Monogenidou, M. J. Assael, and M. L. Huber. Reference correlation for the viscosity of ammonia from the triple point to 725 K and up to 50 MPa. J. Phys. Chem. Ref. Data, 47(2):023102, June 2018. doi: 10.1063/1.5036724.")],
  [A.5], [#text("S. A. Monogenidou, M. J. Assael, and M. L. Huber. Reference correlations for thermal conductivity of ammonia from the triple point to 680 K and up to 80 MPa. J. Phys. Chem. Ref. Data, 47(4):043101, October 2018. doi: 10.1063/1.5053087.")],
  [A.6], [#text("R. Span and W. Wagner. A new equation of state for carbon dioxide covering the fluid region from the triple-point temperature to 1100 K at pressures up to 800 MPa. J. Phys. Chem. Ref. Data, 25(6):1509–1596, November 1996. doi: 10.1063/1.555991.")],
  [A.7], [#text("A. Laesecke and C. D. Muzny. Reference correlation for the viscosity of carbon dioxide. J. Phys. Chem. Ref. Data, 46(1):013107, March 2017. doi: 10.1063/1.4977429.")],
  [A.8], [#text("M. L. Huber, E. A. Sykioti, M. J. Assael, and R. A. Perkins. Reference correlation of the thermal conductivity of carbon dioxide from the triple point to 1100 K and up to 200 MPa. J. Phys. Chem. Ref. Data, 45(1): 013102, February 2016. doi: 10.1063/1.4940892.")],
  [A.9], [#text("E. A. Sykioti, M. J. Assael, M. L. Huber, and R. A. Perkins. Reference correlation of the thermal conductivity of methanol from the triple point to 660 K and up to 245 MPa. J. Phys. Chem. Ref. Data, 42(4):043101, November 2013. doi: 10.1063/1.4829449.")],
  [A.10], [#text("H. W. Xiang, A. Laesecke, and M. L. Huber. A new reference correlation for the viscosity of methanol. J. Phys. Chem. Ref. Data, 35(4):1597–1620, November 2006. doi: 10.1063/1.2360605.")],
  [A.11], [#text("E. W. Lemmon, I. H. Bell, M. L. Huber, and M. O. McLinden. NIST Standard Reference Database 23: Reference Fluid Thermodynamic and Transport Properties-REFPROP, Version 10.0. National Institute of Standards and Technology, Gaithersburg, MD, 2018. doi: 10.18434/T4JS3C. url: https: //www.nist.gov/srd/refprop. Properties based upon the most accurate standard reference formulations then available.")],
  [A.12], [#text("R. H. Norris, F. F. Buckland, N. D. Fitzroy, R. H. Roecker, and D. A. Kaminski, editors. Heat Transfer Data Book. General Electric Co., Schenectady, NY, 1977.")],
  [A.13], [#text("ASM Handbook Committee. Metals Handbook. ASM, International, Mate- rials Park, OH, 10th ed., 1990.")],
  [A.14], [#text("American Society of Heating, Refrigerating, and Air-Conditioning En- gineers. 2017 ASHRAE Handbook—Fundamentals (SI Edition). Atlanta, 2017. Chapter 26.")],
  [A.15], [#text("C.A. Meyer, R. B. McClintock, G. J. Silvestri, and R.C. Spencer. ASME Steam Tables. American Society of Mechanical Engineers, New York, NY, 6th ed., 1993.")],
  [A.16], [#text("A. H. Harvey, A. P. Peskin, and S. A. Klein. NIST/ASME Steam Properties. National Institute of Standards and Technology, Gaithersburg, MD, March 2000. NIST Standard Reference Database 10, Version 2.2.")],
  [A.17], [#text("K. Gao, J. Wu, I. H. Bell, A. H. Harvey, and E. W. Lemmon. A reference equation of state with an associating term for the thermodynamic prop- erties of ammonia. J. Phys. Chem. Ref. Data, 52(1):013102, February 2023. Tables based on 2020 prepublication version of this EoS. doi: 10.1063/5.0128269.")],
  [A.18], [#text("K. M. deReuck and R. J. B. Craven. Methanol: International Thermo- dynamic Tables of the Fluid State-12. Blackwell Scientific Publications, Oxford, 1993. Sponsored by the International Union of Pure and Applied Chemistry (IUPAC).")],
  [A.19], [#text("R. Span, E. W. Lemmon, R. T. Jacobsen, W. Wagner, and A. Yokozeki. A reference equation of state for the thermodynamic properties of ni- trogen for temperatures from 63.151 to 1000 K and pressures to 2200 MPa. J. Phys. Chem. Ref. Data, 29(6):1361–1433, November 2000. doi: 10.1063/1.1349047.")],
  [A.20], [#text("E. W. Lemmon and R. T. Jacobsen. Viscosity and thermal conductivity equations for nitrogen, oxygen, argon, and air. Int. J. Thermophys., 25 (6):21–69, January 2004. doi: 10.1023/B:IJOT.0000022327.04529.f37.")],
  [A.21], [#text("R. B. Stewart, R. T. Jacobsen, and W. Wagner. Thermodynamic prop- erties of oxygen from the triple point to 300 K with pressures to 80 MPa. J. Phys. Chem. Ref. Data, 20(5):917–1021, September 1991. doi: 10.1063/1.555897.")],
  [A.22], [#text("R. Tillner-Roth and H. D. Baehr. An international standard formula- tion of the thermodynamic properties of 1,1,1,2-tetrafluoroethane (HFC- 134a) covering temperatures from 170 K to 455 K at pressures up to 70 MPa. J. Phys. Chem. Ref. Data, 23:657–729, September 1994. doi: 10.1063/1.555958.")],
  [A.23], [#text("E. W. Lemmon, A. P. Peskin, M. O. McLinden, and D. G. Friend. Ther- modynamic and Transport Properties of Pure Fluids — NIST Pure Flu- ids. National Institute of Standards and Technology, Gaithersburg, MD, September 2000. NIST Standard Reference Database No. 12, Version 5.")],
  [A.24], [#text("V. Sobolev. Database of thermophysical properties of liquid metal coolants for GEN-IV: sodium, lead, lead-bismuth eutectic. Technical Report CEN-BLG-1069, Belgian Nuclear Research Centre, Mol, Belgium, December 2011. References 737")],
  [A.25], [#text("N. B. Vargaftik, Y. K. Vinogradov, and V. S. Yargin. Handbook of Physical Properties of Liquids and Gases. Begell House, New York, 3rd ed., 1996.")],
  [A.26], [#text("H. J. Bomelburg and C. R. F. Smith. Physical properties. In O. J. Foust, editor, Sodium-NaK Engineering Handbook, Vol. 1, Chapter 1. Gordon and Breach, New York, 1972.")],
  [A.27], [#text("D. S. Viswanath and G. Natarajan. Data Book on the Viscosity of Liquids. Hemisphere Publishing Corp., New York, 1989.")],
  [A.28], [#text("D. Dadarlat, J. Gibkes, D. Bicanic, and A. Pasca. Photopyroelectric (PPE) measurement of thermal parameters in food products. J. Food Engr., 30: 155–162, 1996. doi: 10.1016/S0260-8774(96)00017-9.")],
  [A.29], [#text("H. Abramovic and C. Klofutar. The temperature dependence of dynamic viscosity for some vegetable oils. Acta Chim. Slov., 45(1):69–77, 1998.")],
  [A.30], [#text("E. W. Lemmon, R. T. Jacobsen, S. G. Penoncello, and D. G. Friend. Thermo- dynamic properties of air and mixtures of nitrogen, argon, and oxygen from 60 to 2000 K at pressures to 2000 MPa. J. Phys. Chem. Ref. Data, 29(3):331–385, May 2000. doi: 10.1063/1.1285884.")],
  [A.31], [#text("Ch. Tegeler, R. Span, and W. Wagner. A new equation of state for argon covering the fluid region for temperatures from the melting line to 700 K at pressures up to 1000 MPa. J. Phys. Chem. Ref. Data, 28(3):779–850, May 1999. doi: 10.1063/1.556037.")],
  [A.32], [#text("B. A. Younglove and H. J. M. Hanley. The viscosity and thermal conduc- tivity coefficients of gaseous and liquid argon. J. Phys. Chem. Ref. Data, 15(4):1323–1337, October 1986. doi: 10.1063/1.555765.")],
  [A.33], [#text("R. A. Perkins, D. G. Friend, H. M. Roder, and C. A. Nieto de Castro. Thermal conductivity surface of argon: A fresh analysis. Int. J. Thermophys., 12 (6):965–984, November 1991. doi: 10.1007/BF00503513.")],
  [A.34], [#text("R. D. McCarty and V. D. Arp. A new wide range equation of state for helium. In R. W. Fast, editor, Adv. Cryo. Eng., Vol. 35, pp. 1465–1475. 1990. doi: 10.1007/978-1-4613-0639-9_174.")],
  [A.35], [#text("E. Bich, J. Millat, and E. Vogel. The viscosity and thermal conductivity of pure monatomic gases from their normal boiling point up to 5000 K in the limit of zero density and at 0.101325 MPa. J. Phys. Chem. Ref. Data, 19(6):1289–1305, November 1990. doi: 10.1063/1.555846.")],
  [A.36], [#text("V. D. Arp, R. D. McCarty, and D. G. Friend. Thermophysical properties of helium-4 from 0.8 to 1500 K with pressures to 2000 MPa. Technical Note 1334, National Institute of Standards and Technology, Boulder, CO, 1998.")],
  [A.37], [#text("J. W. Leachman, R. T. Jacobsen, S. G. Penoncello, and E. W. Lemmon. Fundamental equations of state for parahydrogen, normal hydrogen, and orthohydrogen. J. Phys. Chem. Ref. Data, 38(3):721–748, September 2009. doi: 10.1063/1.3160306.")],
  [A.38], [#text("C. D. Muzny, M. L. Huber, and A. F. Kazakov. Correlation for the viscosity of normal hydrogen obtained from symbolic regression. J. Chem. Eng. Data, 58(4):969–979, March 2013. doi: 10.1021/je301273j.")],
  [A.39], [#text("M. J. Assael, J.-A. M. Assael, M. L. Huber, R. A. Perkins, and Y. Takata. Correlation of the thermal conductivity of normal and parahydrogen from the triple point to 1000 K and up to 100 MPa. J. Phys. Chem. Ref. Data, 40(3):033101, July 2011. doi: 10.1063/1.3606499.")],
  [A.40], [#text("P. J. Mohr, D. B. Newell, and B. N. Taylor. CODATA recommended values of the fundamental physical constants: 2014. J. Phys. Chem. Ref. Data, 45(4):043102, 2016. doi: 10.1063/1.4954402. url: https://physics.nist. gov/cuu/Constants/.")],
  [A.41], [#text("W. Wagner and A. Pruß. The iapws formulation 1995 for the thermo- dynamic properties of ordinary water substance for general and sci- entific use. J. Phys. Chem. Ref. Data, 31(2):387–535, June 2002. doi: 10.1063/1.1461829.")],
))