#pagebreak(weak: true)

#import "../template.typ": *
#heading(level: 1, outlined: true, bookmarked: true)[附录　能源单位换算表]
#set par(first-line-indent: 0pt)
#block(above: 0.7em, below: 0.8em, width: 100%)[
#set text(size: 8.4pt)
#set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
#table(
  columns: (1.7fr, 2.3fr), inset: (x: 4pt, y: 2.6pt), align: (left + top, center + top), stroke: none,
  table.hline(stroke: 0.85pt),
  table.header([#text(weight: "bold")[换算关系]], [#text(weight: "bold")[等值]]),
  table.hline(stroke: 0.45pt),
  [1 公吨], [2204.62 磅 = 1.1023 短吨],
  [1 千升], [6.2898 桶 = 1 立方米],
  [1 千卡（kcal）], [4.1868 千焦 = 3.968 英热单位（Btu）],
  [1 千焦（kJ）], [0.239 千卡 = 0.948 Btu],
  [1 拍焦（PJ）], [1 千万亿焦耳（1 × 10¹⁵ J）],
  [1 艾焦（EJ）], [1 百亿亿焦耳（1 × 10¹⁸ J）],
  [1 英热单位（Btu）], [0.252 千卡 = 1.055 千焦],
  [1 吨油当量（toe）], [3968.3 万 Btu = 4186.8 万千焦],
  [1 桶油当量（boe）], [580 万 Btu = 611.9 万千焦],
  [1 千瓦时（kWh）], [860 千卡 = 3600 千焦 = 3412 Btu],
  table.hline(stroke: 0.85pt),
)
#v(0.25em)
#block(width: 88%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 8pt, fill: luma(70))
资料来源：BP《世界能源统计年鉴》2019、2020 年。
]
]
#v(0.6em)#text(weight: "bold", size: 10pt)[原油换算（按全球平均相对密度）]
#block(above: 0.7em, below: 0.8em, width: 100%)[
#set text(size: 8.4pt)
#set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
#table(
  columns: (1.1fr, 1fr, 1fr, 1fr, 1fr), inset: (x: 4pt, y: 2.6pt), align: (left + top, center + top, center + top, center + top, center + top, center + top), stroke: none,
  table.hline(stroke: 0.85pt),
  table.header([#text(weight: "bold")[从 \/ 到]], [#text(weight: "bold")[公吨]], [#text(weight: "bold")[千升]], [#text(weight: "bold")[桶]], [#text(weight: "bold")[美制加仑]], [#text(weight: "bold")[吨\/年]]),
  table.hline(stroke: 0.45pt),
  [公吨], [1], [1.165], [7.33], [307.86], [–],
  [千升], [0.8581], [1], [6.2898], [264.17], [–],
  [桶], [0.1364], [0.159], [1], [42], [–],
  [美制加仑], [0.00325], [0.0038], [0.0238], [1], [–],
  [桶\/日], [–], [–], [–], [–], [49.8],
  table.hline(stroke: 0.85pt),
)
#v(0.25em)
#block(width: 88%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 8pt, fill: luma(70))
资料来源：BP《世界能源统计年鉴》2019、2020 年。
]
]
#v(0.6em)#text(weight: "bold", size: 10pt)[石油产品换算系数]
#block(above: 0.7em, below: 0.8em, width: 100%)[
#set text(size: 7.8pt)
#set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
#table(
  columns: (1.3fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), inset: (x: 4pt, y: 2.6pt), align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top), stroke: none,
  table.hline(stroke: 0.85pt),
  table.header([#text(weight: "bold")[产品]], [#text(weight: "bold")[桶→吨]], [#text(weight: "bold")[吨→桶]], [#text(weight: "bold")[千升→吨]], [#text(weight: "bold")[吨→千升]], [#text(weight: "bold")[吨→吉焦]], [#text(weight: "bold")[吨→桶油当量]]),
  table.hline(stroke: 0.45pt),
  [乙烷], [0.059], [16.850], [0.373], [2.679], [49.400], [8.073],
  [液化石油气（LPG）], [0.086], [11.60], [0.541], [1.849], [46.150], [7.542],
  [汽油], [0.120], [8.35], [0.753], [1.328], [44.750], [7.313],
  [煤油], [0.127], [7.88], [0.798], [1.253], [43.920], [7.177],
  [柴油], [0.134], [7.46], [0.843], [1.186], [43.380], [7.089],
  [渣油], [0.157], [6.35], [0.991], [1.010], [41.750], [6.793],
  [产品组合], [0.124], [8.058], [0.781], [1.281], [43.076], [7.039],
  table.hline(stroke: 0.85pt),
)
#v(0.25em)
#block(width: 88%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 8pt, fill: luma(70))
资料来源：BP《世界能源统计年鉴》2019、2020 年。
]
]
#v(0.6em)#text(weight: "bold", size: 10pt)[天然气与液化天然气换算矩阵]
#block(above: 0.7em, below: 0.8em, width: 100%)[
#set text(size: 7.2pt)
#set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
#table(
  columns: (1.55fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr), inset: (x: 4pt, y: 2.6pt), align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top), stroke: none,
  table.hline(stroke: 0.85pt),
  table.header([#text(weight: "bold")[从 \/ 到]], [#text(weight: "bold")[十亿m³ NG]], [#text(weight: "bold")[十亿ft³ NG]], [#text(weight: "bold")[拍焦 NG]], [#text(weight: "bold")[百万吨油当量]], [#text(weight: "bold")[百万吨LNG]], [#text(weight: "bold")[万亿Btu]], [#text(weight: "bold")[百万桶油当量]]),
  table.hline(stroke: 0.45pt),
  [1 十亿立方米天然气], [1.000], [35.315], [36.000], [0.860], [0.735], [34.121], [5.883],
  [1 十亿立方英尺天然气], [0.028], [1.000], [1.019], [0.024], [0.021], [0.966], [0.167],
  [1 拍焦天然气], [0.028], [0.981], [1.000], [0.024], [0.021], [0.952], [0.164],
  [1 百万吨油当量], [1.163], [41.071], [41.868], [1.000], [0.855], [39.683], [6.842],
  [1 百万吨液化天然气], [1.360], [48.028], [48.747], [1.169], [1.000], [46.405], [8.001],
  [1 万亿英热单位], [0.029], [1.035], [1.050], [0.025], [0.022], [1.000], [0.172],
  [1 百万桶油当量], [0.170], [6.003], [6.093], [0.146], [0.125], [5.800], [1.000],
  table.hline(stroke: 0.85pt),
)
#v(0.25em)
#block(width: 88%)[
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 8pt, fill: luma(70))
资料来源：BP《世界能源统计年鉴》2019、2020 年。
]
]
#heading(level: 2, outlined: true, bookmarked: true)[热量当量与换算说明]
#par[1 艾焦（EJ）约等于 239 万亿千卡、948 万亿 Btu、4000 万吨硬煤、9500 万吨褐煤及次烟煤；或约 278 太瓦时电力。]
#par[1 吨油当量（toe）约等于 1000 万千卡、42 吉焦、4000 万 Btu、1.5 吨硬煤、3 吨褐煤及次烟煤，或 12 兆瓦时电力。]
#par[所有燃料能量含量均按净热值（低位热值）计，即扣除燃烧生成水的汽化潜热。1 吨乙醇 = 0.68 吨油当量；1 吨生物柴油 = 0.88 吨油当量；1 桶乙醇 = 0.58 桶油当量；1 桶生物柴油 = 0.86 桶油当量。一座现代电厂中，100 万吨石油约可发电 4400 吉瓦时（4.4 太瓦时）。]
#pagebreak()
#pagebreak(weak: true)

#heading(level: 1, outlined: true, bookmarked: true)[索引]
#par[页码后附“n”表示注释页。本索引中的页码沿用原书页码。]
#block(width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.3em)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt)
#columns(2, gutter: 1.4em)[
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[A]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源获取，693, 694, 702–710
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
美国，713–726
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
阿拉伯地区，667–671, 673–681, 683–685
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[B]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
电池，235–251
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
生物燃料发电厂，121, 122, 128
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
蓝色经济，207
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[C]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
加拿大，713, 715, 718–722, 725
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
容量规划，107
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
资本密集度，501
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
碳价，500–501, 508
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
碳定价，440, 441, 464
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
碳税，498–500, 506, 507
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
碳交易，440, 457, 462–465
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
中国，631–645
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
清洁烹饪，567–570, 580–588
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
气候，713, 714, 716, 717, 719, 722, 725, 726
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
煤炭，395–405, 631, 632, 634, 635, 637–639, 641–644, 714, 715, 718, 719
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
煤炭市场，396–398, 401, 402, 404, 405
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
燃煤电厂，113–114, 118, 125
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
煤炭质量，399–404
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
聚光太阳能发电（CSP），158–168
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
合同，377, 379–381, 383–393, 400, 403–405
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
太阳能成本，162–164, 168
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
风能成本，176–177, 179
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
成本，5, 7–16, 18, 20, 21, 131, 133–142
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[D]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
脱碳，737, 750–753, 755, 756, 758, 759
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
需求，737, 739, 742, 743, 745, 747
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
数字化，613–624
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
可调度性，106
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
调度，107
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
颠覆，621
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
颠覆性的，595–610
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
分布式账本技术，625
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
配电，215, 217, 220–222, 230
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[E]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
经济分析，121–124, 128
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
经济学，235–251, 289, 290, 295, 296
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
767，
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
发电经济学，195–207
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
炼油经济学，69
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
太阳能经济学，157–168
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
风能经济学，173
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
经济，631–645, 713–726
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
效率，518, 526–528, 533, 534, 536, 539–541
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
电力，103–108, 157–161, 164–167, 171–180, 235–251, 255–257, 259–262, 264–266, 270–273, 270n1, 271n2, 273n6, 275–281, 277n9, 280n11, 281n13, 283–292, 284n15, 294–296, 595–597, 598n1, 599–609
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
发电，111–120, 128, 145, 146, 154
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
电气化，568, 570, 571, 573, 574, 576, 578, 580, 584, 585, 587, 588, 597, 602–604, 607–610
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
排放交易体系（ETSs），440–465, 498–500
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
就业，495, 501, 504, 505, 507–508
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
终端用途，516, 529–532, 537–541
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源，301–321, 631–645, 713–726, 731–759
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源获取，567–589
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源与发展，575
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源需求，511–542
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源经济学，183–193
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源市场，471, 473, 474, 477, 481, 484–487
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源政策，168, 179–180
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源监管，475, 476, 487
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源重组，471
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源部门，649–651, 653–658, 663
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
储能，235, 238n2, 239, 243n5, 248, 249, 282, 284–285, 284n15
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源补贴，545–564
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源技术，595–610
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
能源转型，495–509, 642, 650, 653, 658, 660, 663–664, 726
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
环境，637, 638, 645, 718, 723
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
环境保护，668, 686
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
欧洲绿色协议，732, 755
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
欧洲联盟（EU），731, 732, 735–743, 747, 751, 752, 755–759
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
勘探，3–20
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[F]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
融资，301–321
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
融资工具，305–306, 312
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
融资结构，302, 306–309, 312, 316, 319
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
灵活性，255, 257, 261, 262, 264, 265, 270, 277, 278, 280, 282–284, 286, 287, 289–293, 295, 296
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
化石燃料消费，546, 548–554
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
化石燃料生产，546, 554–558
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
化石燃料，117, 120–122, 649, 651, 653, 668, 670, 672, 679, 680, 685
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
期货，413, 415, 424–426, 435
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[G]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
天然气，377–393, 634, 635, 638–643, 713–716, 718–725
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
燃气电厂，115, 126
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
地热能，183–193
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
地热发电，183–193
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
全球石油市场，327–330, 352–355
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[H]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
供热，599–601, 606–609
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
家庭，634, 639
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
枢纽，380, 381, 383, 387–393
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
碳氢化合物，3–8, 10–13, 15–17, 20, 21
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
氢能，75–96, 606–608, 610
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
水电，145–147
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
水力储能，147–154
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[I]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
收入分配，506–507
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
工业，595–610, 632–636, 638–642, 645
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
不平等，506–508
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
基础设施，78, 79, 82–91, 93
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
创新，622
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
一体化，269–296
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
投资，301–321, 499–508
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[L]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
平准化度电成本（LCOE），273, 273n6, 291–292
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
锂离子电池，237, 239–251
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
液化天然气（LNG），23–56
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[M]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
宏观经济学，495–509
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
边际定价，411–413
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
海洋能，195, 202, 203, 206, 207
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
市场设计，415–419
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
市场拆分，474, 479, 485
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
墨西哥，713, 715, 722–725
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
垄断，216–219, 225, 227
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[N]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
天然气，23–56
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
自然资源管理，681, 686
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
需求，512–514, 512n3, 522–524, 523n11, 529–531, 533, 535, 536
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
网络，213–231
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
净零，624
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
核能经济学，131–143
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[O]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
海上风电，172, 173, 175–179
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油，631, 634–636, 638, 639, 643, 644, 713–716, 718–725
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油和天然气，3–21, 693–700, 702, 710
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油基准，328n3, 338, 339n59, 341, 354
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油挂钩，380, 383, 385, 388, 389, 393
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
燃油电厂，119, 120
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油价格，329, 329n8, 330, 332–353, 334n32, 335n42, 340n65, 355
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油产品，359–375
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油贸易，329, 337, 355, 356
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
陆上风电，172, 175–178
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[P]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
石油产品，59, 64, 66, 73
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
光伏（PV），158–168
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
管道，23–56
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
政策，518, 526–528, 533, 534, 536, 731–738, 740, 743, 745, 751, 755, 756, 758, 759
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
改革政治，564
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
发电，103–109, 157–168, 171–180
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
发电厂，104–108
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
电力系统，275–283, 287–289, 291–296
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
电转气（P2G），80, 255–259, 263, 265
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
电转车辆（P2V），256, 261, 262
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
价格发现，327–356, 359–375, 395–405
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
价格，713, 715, 719, 720, 723–726
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
定价，377–383, 385–393, 400, 401
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
生产，3–21
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
抽水蓄能，146, 152
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[R]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
炼油，59–73, 359, 361, 363, 364, 366–369, 373–375
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
可再生能源，184, 187, 191–193, 546, 547, 558–563, 649, 651, 652, 659–662, 664
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
资源诅咒，698–702
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
风险，3, 5, 9, 14, 18, 19, 21
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
核能在脱碳中的作用，132
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
径流式，146–148, 148n1
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
俄罗斯，649–664
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[S]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
部门耦合，80, 255–266
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
服务，632, 635, 638, 641, 644, 645
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
页岩，713–716, 724, 725
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
太阳能，157–168, 599, 604–607, 609
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
太阳能光伏，270–283, 285, 286, 288, 290, 291, 293–295
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
空间占用，108
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
现货，415, 417, 420, 422–425, 425n11, 427n13, 430–432, 435
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
撒哈拉以南非洲能源，693–710
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
供应，735, 736, 738, 739, 742, 743, 747, 751
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
支持机制，167
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
可持续能源，668, 673, 674, 685, 686
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[T]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
税收，10, 17
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
火力发电厂，111, 112, 120, 122–123n1, 127
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
潮汐能，195–207
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
总成本，113, 122–128
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
交易，359–375, 395–405
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
转换，631, 635, 645
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
输电，215, 217, 218, 220–224, 230
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
输配电电网，280, 282, 288–289, 295
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
交通，597–600, 603, 606–610
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[U]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
拆分，219–222, 231
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
非常规，713, 714
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
美国（U.S.），713–720, 722, 723, 725, 726
]
#v(0.35em)#text(weight: "bold", size: 10pt, fill: accent)[W]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
波浪能，195–207
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
批发市场，409, 410, 415–421, 419n5, 423
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
支付意愿（WTP），76, 78, 94–96
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
风能，269–286, 288, 290, 291, 293–295
]
#block(above: 0.16em, below: 0.16em, width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.68em, hanging-indent: 1.1em, justify: true)
风能技术，172, 180
]
]
]
