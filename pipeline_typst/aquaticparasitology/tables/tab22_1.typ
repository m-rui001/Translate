#import "../template.typ": *
#tbl("22.1", [气候变化对全球海洋水域主要环境条件影响（依 IPCC 第六次评估报告；据 Arias et al. 2021）。趋势将在 21 世纪剩余时间持续。时间框架提供参考条件。对宿主—寄生虫系统效应已在所引各综述讨论], table(
  columns: (18%, 14%, 16%, 52%),
  inset: 3.0pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*环境条件*], [*效应方向*], [*时间框架*], [*海洋寄生虫效应综述*]),
  [温度], [升高], [1850—1900], [Harvell et al. (2002); Marcogliese (2008, 2016, 2023); Byers (2020, 2021)],
  [盐度差异], [增大], [1950 年代], [Marcogliese (2001, 2008, 2016); Byers (2021)],
  [上层海洋层化], [增强], [1970 年代], [Byers (2021)],
  [海洋热浪], [增加], [1900 年代], [Marcogliese (2008, 2016, 2023)],
  [氧水平], [降低], [1950 年代], [Marcogliese (2001); Byers (2021)],
  [氧最低区], [扩张], [1950 年代], [],
  [酸化], [增加], [1900 年代后期], [Marcogliese (2016); Byers (2021)],
  [海平面], [上升], [1901], [Marcogliese (2001, 2016)],
  [海洋环流], [改变], [1993], [Marcogliese (2001)],
  [冰盖], [减少], [1970 年代后期], [Marcogliese (2001)]
))
