// 表 12.1 EMI 噪声耦合路径汇总
// 原生 Typst 表格编译为纯矢量 SVG；保留原表加粗重点与公式符号。
#set page(width: 15cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(
  stroke: 0.7pt + rgb("#222222"),
  inset: (x: 5pt, y: 4pt),
)
#align(top + center, table(
  columns: (1.35fr, 0.9fr, 1.5fr, 1.35fr, 2.2fr),
  align: (center + horizon, center + horizon, left + horizon, center + horizon, left),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [耦合路径说明], [类别], [典型噪声源],
    [主要物理量], [通常如何降低耦合路径有效性？],
  ),
  [共阻抗耦合], [伽伐尼],
  [高电流电路（源）和敏感电路（受害者）],
  [共阻抗 $Z$],
  [#strong[分离噪声源与受害电路的公共电流路径]。#strong[降低耦合阻抗]。在噪声源或受害电路上增加滤波器（如电容、铁氧体）],

  [电容耦合], [近场],
  [快速信号瞬变、高电压],
  [电场，$E$ 场],
  [#strong[降低噪声源信号的瞬变]。#strong[对噪声源或受害电路屏蔽]。#strong[噪声源与受害电路空间分离]。在受害电路上增加滤波器（如电容、铁氧体）],

  [电感耦合], [近场],
  [大电流、电感器、变压器],
  [磁场，$H$ 场],
  [#strong[减小受害电路的电流环路面积]。#strong[对噪声源或受害电路屏蔽]。#strong[噪声源与受害电路空间分离]。在受害电路上增加滤波器（电容、铁氧体）],

  [辐射耦合], [远场],
  [散热器（无线设备、天线）、PCB 走线和电缆],
  [电磁场],
  [#strong[对噪声源或受害电路屏蔽]。在受害电路/辐射电路上增加#strong[滤波器]（铁氧体磁珠、共模扼流圈、电容）。改善#strong[接地]],
))
