#import "../template.typ": *
#tabcap("32", [世界卫生组织建议考虑添加到强化小麦粉中的营养素平均水平，取决于出粉率、强化剂化学形式和人均面粉可得量。修改自 WHO 等，2009。])
#table(columns: (1.05fr, 0.85fr, 1.6fr, 0.85fr, 0.85fr, 0.9fr, 0.85fr), stroke: (x, y) => (top: if y == 0 { 1pt + c-green } else { 0.3pt + luma(205) }, bottom: if y == 1 { 0.7pt + c-green } else { 0.3pt + luma(205) }, left: none, right: none), inset: (x: 3pt, y: 2.7pt), align: (left + horizon, center + horizon, left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  table.header(table.cell(rowspan: 2, align: left + horizon, fill: c-soft, text(weight: "bold", size: 7.8pt)[营养素]), table.cell(rowspan: 2, fill: c-soft, text(weight: "bold", size: 7.6pt)[面粉出粉率]), table.cell(rowspan: 2, align: left + horizon, fill: c-soft, text(weight: "bold", size: 7.6pt)[强化剂化学形式]), table.cell(colspan: 4, fill: c-soft, align: center, text(weight: "bold", size: 7.5pt)[按估计人均小麦面粉可得量（克/天/人）¹ 的添加水平（毫克/千克）])),
    table.cell(fill: c-soft, text(size: 7.5pt)[$<$75²]), table.cell(fill: c-soft, text(size: 7.5pt)[75–149]), table.cell(fill: c-soft, text(size: 7.5pt)[150–300]), table.cell(fill: c-soft, text(size: 7.5pt)[>300]),
  [铁], [低或高], [NaFeEDTA], [40], [40], [20], [15],
  [], [高], [硫酸亚铁或富马酸亚铁], [60], [60], [30], [20],
  [], [高], [电解铁], [NR³], [NR³], [60], [40],
  [叶酸], [低或高], [叶酸], [5.0], [2.6], [1.3], [1.0],
  [维生素 B12], [低或高], [氰钴胺], [0.04], [0.02], [0.01], [0.008],
  [维生素 A], [低或高], [棕榈酸视黄酯], [5.9], [3.0], [1.5], [1.0],
  [锌⁴], [低], [氧化锌], [95], [55], [40], [30],
  [], [高], [氧化锌], [100], [100], [80], [70],
)
#tabnote[¹ 这些估计水平适用于仅以小麦粉作为主要强化载体的情况。如果其他食品载体得到有效大规模强化，这些建议强化水平可能需要根据需要下调。² 估计人均消费量 $<$75 克/天无法添加足够强化剂以满足育龄妇女的微量营养素需求，应考虑强化其他食品载体和其他干预。³ NR = 不推荐，因为需要非常高的电解铁水平，可能对强化面粉的感官特性产生负面影响。⁴ 假设锌摄入量为 5 毫克且不额外摄入其他膳食来源的植酸。]
