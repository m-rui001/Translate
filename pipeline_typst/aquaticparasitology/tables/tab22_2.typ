#import "../template.typ": *
#tbl("22.2", [气候变化对全球淡水主要环境条件影响，部分来自 IPCC 第五次评估报告（据 Marcogliese 2001, 2008, 2016; Jiménez Cisneros et al. 2014）。对宿主—寄生虫系统效应已在所引各综述讨论。多数变化时间框架同表 23.1 所列（Arias et al. 2021）], table(
  columns: (26%, 22%, 52%),
  inset: 3.0pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*环境条件*], [*效应方向*], [*淡水寄生虫效应综述*]),
  [温度], [升高], [Marcogliese (2001, 2008, 2016)],
  [降水], [增加], [Marcogliese (2001, 2008, 2016)],
  [极端天气], [增加], [Marcogliese (2016)],
  [水文], [改变], [Marcogliese (2001, 2016)],
  [富营养化], [增加], [Marcogliese (2001, 2008, 2016)],
  [水质], [下降], [本研究],
  [层化], [增加及时间偏移], [Marcogliese (2001)],
  [冰盖], [减少], [Marcogliese (2001)],
  [酸化], [改变], [Marcogliese (2001)],
  [海平面上升], [增加], [Marcogliese (2001, 2016)],
  [UV 辐射], [增加], [Marcogliese (2001)]
))
