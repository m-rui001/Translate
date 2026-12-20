#import "../template.typ": *
#tabcap("14", [不健康食品税的类型。根据世界癌症研究基金会（WCRF），2018 年。])
#table(columns: (1.5fr, 3.6fr), stroke: tstyle.stroke, inset: tstyle.inset, align: (left + horizon, left + horizon),
  table.header(table.cell(fill: c-soft)[#tabhead[税种]], table.cell(fill: c-soft)[#tabhead[说明]]),
  [消费税], [向商品生产者征收，但一般通过更高价格转嫁给消费者。],
  [从量消费税], [按销售数量或体积征收（如每克或每升）。],
  [基于营养成分的消费税], [按食品的营养成分征收（如每克糖）。],
  [从价消费税], [相当于商品价值的一定百分比（如税前产品价格的 10%）。],
  [销售税], [在销售点向消费者征收，按价格的一定百分比计算。],
  [增值税], [在每一增加产品价值的生产环节征收。],
  [关税或进口税], [对进口产品征收。],
)
