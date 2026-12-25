#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 H　电化序]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  学会认真对待该认真对待的，对其余的笑一笑。\ 
  ——赫尔曼·黑塞
]

在设计不同金属之间的连接以连接屏蔽或安全接地时，了解电化序很重要。若不在意使用哪些金属，连接可能在短时间内腐蚀，屏蔽效果或安全功能便不再存在。

#h2[H.1　腐蚀]

腐蚀为何发生以及不同金属连接的建议：

#blist((
  [#strong[腐蚀。] 两种金属互连中较不贵重的金属（阳极）在以下情况下发生电化腐蚀：(1) 两种金属存在电化不相容（电位差过高）。数百毫伏的差异很可能导致电化腐蚀，而仅几十毫伏则不太可能成为问题；(2) 存在电解质（例如水、湿气）；(3) 两种金属有导电连接。],
  [#strong[腐蚀速率。] 腐蚀速率取决于环境湿度、金属在电化序中的距离（相距越远腐蚀越快，因为离子转移更快）以及其他参数，如电解质类型（pH、浓度、流速）、温度（温度越高腐蚀速率增大）、充气程度、湿度、压力甚至互连几何形状。],
  [#strong[建议。] 电化序帮助我们在腐蚀方面选择正确的金属组合。以下是根据相对于环境的电位差选择金属的经验法则 [4]：严酷环境（室外、高湿、含盐、军用）：选择电极电位差 $<= 0.15$ V 的金属；普通环境（非温湿度控制、消费品、室内）：选择电极电位差 $<= 0.3$ V 的金属；受控环境（温湿度控制、室内）：选择电极电位差 $<= 0.5$ V 的金属。],
))

#h2[H.2　腐蚀防护]

不同金属连接防腐蚀的三种方法：

#blist((
  [#strong[隔离。] 若不需要导电连接，在不同金属之间放置绝缘体以避免直接接触。],
  [#strong[低电位差。] 若不同金属之间必须有导电连接，则不同金属在电化序中应具有低电压差。],
  [#strong[保持连接干燥。] 防止腐蚀的另一种选择是保持不同金属之间的连接干燥，例如用涂层（无电解质 = 无腐蚀）。],
))

#h2[H.3　标准电极电位序]

表 H.1 给出各种金属的标准电极电位（$E^degree$）。标准电极电位通过在 25 °C、1 atm 压力下使用 1 mol 溶液相对于标准氢电极（SHE）测量电位来定义。可为任意电解质溶液中的金属导出电极电位序。

注意！实际腐蚀速率取决于溶液条件，如电解质浓度、pH、流速、充气程度、温度、湿度和压力。因此通常使用海水电极电位表 H.2，而非标准氢电极电位表 H.1。

#tab("H.1", [标准电极电位 [5]], image("../figures/tabH.1.svg", width: 42%))

#h2[H.4　海水电化序]

海水电化序常用于近似没有数据的其他环境中可能的电化效应。例如，从表 H.1 所示标准电极电位可看出铝（Al）相对于锌（Zn）应呈阳极性，并推测在通常耦合情况下会延缓锌的腐蚀。然而事实相反，可从表 H.2 所建立的海水中金属电化序看出。

表 H.2 中金属被分组。同一组的所有金属、合金和镀层在与室温海水中饱和甘汞电极耦合时，具有相似的电动力（EMF），差异在 0.05 V 以内。无论冶金相似与否，同一组的所有成员都被认为相容。表中已基于最大 0.25 V 电位差规定了组间相容对（绿色区域）。

表 H.3 给出选定金属在海水中的电化序。该序可作为选择直接接触金属时最小化电化腐蚀的参考。一般而言，序中金属越接近，预期电化腐蚀越小。在电化对中，序中位置较高的金属为阳极，在环境中将优先于位置较低的阴极腐蚀。

#tab("H.2", [海水电极电位 [1, 2]], image("../figures/tabH.2.svg", width: 84%))

#tab("H.3", [选定金属在海水中的电化序 [3]], image("../figures/tabH.3.svg", width: 92%))

#h2[参考文献]

#ref-entry[[1] NASA-STD-6012 – Corrosion Protection for Space Flight Hardware. 2012.]
#ref-entry[[2] MIL-DTL-14072F – Detail Specification: Finishes FOR Ground Based Electronic Equipment. 2013.]
#ref-entry[[3] MIL-STD-889C – Standard Practice – Dissimilarmetals. 2016.]
#ref-entry[[4] Jung-Chul (Thomas) Eun. Handbook of Engineering Practice of Materials and Corrosion. 1st edition. Springer Nature Switzerland AG, 2020.]
#ref-entry[[5] Horst Kuchling. Taschenbuch der Physik. 17th edition. Carl Hanser Verlag GmbH & Co. KG, 2001.]
