// 表 15.2 高压瞬态 EMC 测试参数概览
// 原生 Typst 表格编译为纯矢量 SVG；六列参数逐格转录。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.7pt + rgb("#222222"), inset: (x: 5pt, y: 3.5pt))
#set par(leading: 0.55em)
#align(center, table(
  columns: (0.8fr, 1.75fr, 1.15fr, 1.5fr, 1.55fr, 0.95fr),
  align: (center + horizon, left, center + horizon, left, left, center + horizon),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [瞬态],
    [开路峰值脉冲电压范围 $V_p$],
    [源阻抗 $R_s$],
    [上升时间 $t_r$],
    [脉宽 $t_p$],
    [IEC标准],
  ),
  [ESD],
  [±2–8 kV，接触 \ ±2–15 kV，空气],
  [330 Ω],
  [0.7–1 ns，电流脉冲],
  [60 ns，电流脉冲],
  [61000-4-2],
  [EFT（突发）],
  [±0.5–4 kV，电源端口 \ ±0.25–2 kV，信号端口],
  [50 Ω],
  [5 ns，电压脉冲 @ 50 Ω 负载],
  [50 ns，电压脉冲 @ 50 Ω 负载],
  [61000-4-4],
  [浪涌],
  [±0.5–2 kV，线对线 \ ±0.5–4 kV，线对地],
  [2 Ω，线对线 \ 12 Ω，线对地 \ 42 Ω，其他对地],
  [1.2 µs 或 10 µs，电压脉冲（开路）],
  [50 µs 或 700 µs，开路电压],
  [61000-4-5],
))
