#import "../template.typ": *
#tbl("22.5", [气候变化及相关非生物变化对污染物毒性潜在效应], table(
  columns: (25%, 45%, 30%),
  inset: 3.0pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*气候变化效应*], [*对污染物效应*], [*参考文献*]),
  [温度升高], [增强毒性], [Noyes et al. (2009)],
  [], [改变代谢物生物转化], [],
  [], [影响吸收、分布、代谢、排泄], [Hooper et al. (2013)],
  [], [损害稳态], [Noyes et al. (2009)],
  [降水与风暴增加], [增加径流和污染物浓度], [Noyes et al. (2009)],
  [盐度变化], [改变生物利用度], [Noyes et al. (2009)],
  [], [增加毒性], [],
  [], [影响吸收、分布、代谢、排泄], [Hooper et al. (2013)],
  [酸度], [影响吸收、分布、代谢、排泄], [Hooper et al. (2013)]
))
