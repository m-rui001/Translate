#import "../template.typ": *
#tabcap("10", [海平面条件下用于定义和分类贫血的血红蛋白浓度（克/分升）。世界卫生组织维生素与矿物质营养信息系统（WHO VMNIS），2011 年。])
#table(columns: (1.9fr, 1.2fr, 1.2fr, 1.2fr, 1.1fr), stroke: tstyle.stroke, inset: tstyle.inset, align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  table.header(table.cell(fill: c-soft)[#tabhead[人群]], table.cell(fill: c-soft)[#tabhead[无贫血]], table.cell(fill: c-soft)[#tabhead[轻度]], table.cell(fill: c-soft)[#tabhead[中度]], table.cell(fill: c-soft)[#tabhead[重度]]),
  table.cell(colspan: 5, fill: c-soft2, text(weight: "bold", size: 8.2pt)[儿童]),
  [5 岁以下], [≥11.0], [10.0—10.9], [7.0—9.9], [$<$7.0],
  [5—11 岁], [≥11.5], [11.0—11.4], [8.0—10.9], [$<$8.0],
  [12—14 岁], [≥12.0], [11.0—11.9], [8.0—10.9], [$<$8.0],
  table.cell(colspan: 5, fill: c-soft2, text(weight: "bold", size: 8.2pt)[成年人及青少年（≥15 岁）]),
  [非孕妇], [≥12.0], [11.0—11.9], [8.0—10.9], [$<$8.0],
  [孕妇], [≥11.0], [10.0—10.9], [7.0—9.9], [$<$7.0],
  [男性], [≥13.0], [11.0—12.9], [8.0—10.9], [$<$8.0],
)
