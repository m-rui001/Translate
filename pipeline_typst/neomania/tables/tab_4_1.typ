#tab("4.1", [与数据管理和共享（DMS）相关的活动。], {
  set text(size: 9pt)
  set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.3em)
  table(
    columns: (0.62fr, 1.38fr),
    stroke: (x, y) => if y == 0 { (top: 0.7pt + luma(70), bottom: 0.6pt + luma(70)) } else { (bottom: 0.35pt + luma(200)) },
    inset: 5pt,
    align: left + top,
    fill: (x, y) => if y == 0 { rgb("#efe9e1") } else { white },
    table.header([*活动*], [*内容*]),
    [*数据计划*], [在申请阶段起草符合相关要求的 DMS 计划，并让该计划接受相关评估委员会（例如伦理审查委员会）的审查与批准。],
    [*数据存储*], [DMS 计划管理，包括：数据仓储管理、数据策展、元数据管理、数据摄入、数据安全与隐私。],
    [*数据完整性*], [包括许可、归档、保存、基础设施升级，以及确保数据完整性和研究共同体数据可获取性的其他数据维护任务。],
    [*监测*], [包括持续监测、监督和审计活动，以确保经批准的 DMS 计划得到遵守。],
    [*结项后*], [包括在项目执行期结束后维护数据：行政上和财务上（例如确定数据存储与保留将如何付费）。],
  )
}) <tab-4-1>
