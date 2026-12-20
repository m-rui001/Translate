#import "../template.typ": *
#tabcap("21", [包装正面标签系统的分类。])
#table(columns: (1.15fr, 1.55fr, 0.8fr, 1.9fr), stroke: tstyle.stroke, inset: tstyle.inset, align: (left + top, left + top, left + top, left + top),
  table.header(table.cell(fill: c-soft)[#tabhead[信息类型]], table.cell(fill: c-soft)[#tabhead[形式]], table.cell(fill: c-soft)[#tabhead[判断基调]], table.cell(fill: c-soft)[#tabhead[示例]]),
  [信息性（非指导性）], [基于营养素的标签], [中性], [每日指导摄入量（GDA）],
  table.cell(rowspan: 3)[解释性（指导性）], table.cell(rowspan: 3)[基于营养素的标签（膳食指导性）], [负面], [警告标志],
  [正面], [较健康选择标志（新加坡）],
  [渐进式], [交通灯、健康星级评分],
  table.cell(rowspan: 3)[解释性（指导性）], table.cell(rowspan: 3)[摘要标签（食品指导性）：基于对选定营养素和食物成分的总结评价], [负面], [——],
  [正面], [健康标志：钥匙孔、较健康选择、Weqaya（阿布扎比“预防”健康标志）],
  [渐进式], [Nutri-Score、健康星级评分],
)
