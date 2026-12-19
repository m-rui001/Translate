#import "template.typ": *
#import "cetz.typ": *
#show: book
== 表格测试

#tbl("4.1", [测试表题 4.1], [#table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 10pt, y: 5pt),
  stroke: (x, y) => (
    top: if y == 0 { 1pt + rgb("#17365d") } else { 0.5pt + rgb("#c9d4e0") },
    bottom: if y == 2 { 1pt + rgb("#17365d") } else { 0.5pt + rgb("#c9d4e0") },
    left: none, right: none,
  ),
  table.header([], [效应出现（$e^+$）], [效应不出现（$e^-$）]),
  [原因出现（$c^+$）], [$N(e^+, c^+)$], [$N(e^-, c^+)$],
  [原因不出现（$c^-$）], [$N(e^+, c^-)$], [$N(e^-, c^-)$],
)])

#tbl("17.1", [测试表题 17.1], [#text(size: 8.6pt)[
#table(
  columns: (auto, auto, auto, auto),
  align: center + horizon,
  inset: (x: 10pt, y: 3.2pt),
  stroke: (x, y) => (
    top: if y == 0 { 0.9pt + rgb("#17365d") } else { 0.4pt + rgb("#d5dde6") },
    bottom: if y == 0 { 0.6pt + rgb("#17365d") } else { none },
    left: none, right: none,
  ),
  table.header([*对象*], [*特征值*], [*人类判断*], [*理性规则模型*]),
  [A1], [0001], [0.77], [0.82],
  [A2], [0101], [0.78], [0.81],
  [A3], [0100], [0.83], [0.92],
  [A4], [0010], [0.64], [0.61],
  [A5], [1000], [0.61], [0.61],
  [B1], [0011], [0.39], [0.47],
  [B2], [1001], [0.41], [0.47],
  [B3], [1110], [0.21], [0.21],
  [B4], [1111], [0.15], [0.07],
  [T1], [0110], [0.56], [0.57],
  [T2], [0111], [0.41], [0.44],
  [T3], [0000], [0.82], [0.95],
  [T4], [1101], [0.40], [0.44],
  [T5], [1010], [0.32], [0.28],
  [T6], [1100], [0.53], [0.57],
  [T7], [1011], [0.20], [0.13]
)]
], note: [注：参与者接受训练，将对象 A1–A5 归为一个类别、B1–B4 归为另一类别，随后被要求对对象 T1–T7 进行泛化。])

#tbl("18.1", [测试表题 18.1], [#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 4pt, y: 4.2pt),
  stroke: (x, y) => (
    top: if y == 0 { 0.9pt + rgb("#17365d") } else { 0.4pt + rgb("#d5dde6") },
    bottom: if y == 4 { 0.6pt + rgb("#17365d") } else { none },
    left: none, right: none,
  ),
  table.header(
    [*混淆证据* \ （试验 1、2）],
    [*强间接证据* \ （试验 3、4）],
    [*弱间接证据* \ （试验 5、6）],
    [*多样证据* \ （试验 7、8）],
  ),
  [$A > B$], [$A > B$], [$A > B$], [$A > B$],
  [$A > B$], [$B > C$], [$B < C$], [$A > C$],
  [$A > B$], [$B > D$], [$B < D$], [$A > D$],
  [懒散，比赛 2：$B$], [$B$，1], [$B$，1], [$C$，2],
)]
], note: [注：每个锦标赛包含三场比赛，每场比赛在两名选手之间进行。“A > B”表示选手 A 在一场比赛中战胜了选手 B；数字 1–8 表示试验类型，并给出所示证据模式的描述性名称。奇数编号的试验被显式展示；另有四种模式（偶数编号试验）除比赛结果反转外与这些模式相同。表格底行展示实验 2 中全知评论者所掌握的信息（例如在混淆证据情形下，评论者报告选手在第二场比赛中偷懒）。])

#tbl("18.2", [测试表题 18.2], [#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 5pt, y: 3.4pt),
  stroke: (x, y) => (
    top: if y == 0 { 0.9pt + rgb("#17365d") } else { 0.4pt + rgb("#d5dde6") },
    bottom: if y == 3 { 0.7pt + rgb("#17365d") } else { none },
    left: none, right: none,
  ),
  table.header(
    [*与搭档混淆* \ （试验 9、10）],
    [*与对手混淆* \ （试验 11、12）],
    [*强间接证据* \ （试验 13、14）],
  ),
  [$A B > C D$], [$A B > E F$], [$A B > E F$],
  [$A B > E F$], [$A C > E G$], [$B C < E F$],
  [$A B > G H$], [$A D > E H$], [$B D < E F$],
)
#v(0.7em)
#table(
  columns: (1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 5pt, y: 3.4pt),
  stroke: (x, y) => (
    top: if y == 0 { 0.9pt + rgb("#17365d") } else { 0.4pt + rgb("#d5dde6") },
    bottom: if y == 3 { 0.6pt + rgb("#17365d") } else { none },
    left: none, right: none,
  ),
  table.header(
    [*弱间接证据* \ （试验 15、16）],
    [*多样证据* \ （试验 17、18）],
    [*循环赛* \ （试验 19、20）],
  ),
  [$A B > E F$], [$A B > E F$], [$A B > C D$],
  [$B C > E F$], [$A C > G H$], [$A C > B D$],
  [$B D > E F$], [$A D > I J$], [$A D > B C$],
)]
], note: [注：此处仅显式展示奇数编号的试验；另有六种模式（偶数编号试验）除比赛结果反转外与这些模式相同。])
