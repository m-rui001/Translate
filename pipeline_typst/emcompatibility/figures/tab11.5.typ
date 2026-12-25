// 表 11.5 瞬态抑制器件及其典型特性与应用汇总
// 原生 Typst 表格编译为纯矢量 SVG；灰色表头，逐行转录原表文字。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(
  stroke: 0.7pt + rgb("#222222"),
  inset: (x: 4pt, y: 3pt),
)
#set par(leading: 0.55em)
#align(center, table(
  columns: (1.25fr, 0.8fr, 1.1fr, 1.15fr, 2.2fr, 1.9fr, 1.2fr, 1.75fr),
  align: (left, center, center, center, left, left, center, left),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [设备], [类型], [典型响应时间], [典型电容],
    [优点], [缺点], [瞬态的典型类型], [典型应用],
  ),
  [TVS二极管], [钳位], [#("<1纳秒")], [0.1pF…10nF],
  [- 成本极低 \ - 钳位电压低 \ - 电容低],
  [- 功率处理能力有限 \ - 典型值：$I_("PP")$ < 100 A],
  [ESD\突发\浪涌],
  [- 信号线 \ - 直流电源线],

  [标准金属氧化物压敏电阻 (MOV)], [钳位], [#("<25纳秒")], [10pF…10nF],
  [- 成本低 \ - 功率处理能力大（$I$ > 10 kA）],
  [- 高钳位电压 \ - 多次浪涌导致性能下降],
  [浪涌],
  [- 交流电源线 \ - 直流电源线],

  [多层金属氧化物压敏电阻 (MOV)], [钳位], [#("<1纳秒")], [1pF…1nF],
  [- 比 TVS 二极管具有更高的功率处理能力 \ - 开关速度更快，比标准 MOV 更小],
  [- 功率处理能力比标准 MOV 更低 \ - 钳位电压比 TVS 二极管更高],
  [ESD\突发\浪涌],
  [- 信号线],

  [气体放电管], [撬棒], [#(">1 µs")], [0.5pF…2pF],
  [- 功率处理能力大（$I_("PP")$ > 10 kA） \ - 电容低],
  [- 高成本 \ - 高击穿电压],
  [浪涌\电磁脉冲瞬变],
  [- 电信数据线 \ - 天线],

  [TVS晶闸管], [撬棒], [#(">100纳秒")], [10pF…100pF],
  [- 典型值 $I_("PP")$ > 100 A，最高可达 1 kA \ - 多次浪涌不退化],
  [- 高成本 \ - 电容较高，开关速度比 TVS 二极管慢],
  [浪涌],
  [- 电信数据线],
))
