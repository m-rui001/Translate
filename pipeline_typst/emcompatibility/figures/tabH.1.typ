// 表 H.1 标准电极电位（1 mol/L 水溶液，25 °C，相对于平衡参比）
// 原生 Typst 表格编译为纯矢量 SVG；首列旋转表头，末行附注。
#set page(width: 8.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.6pt + rgb("#222222"), inset: (x: 3pt, y: 2.2pt))
#align(center, table(
  columns: (0.95fr, 1.55fr),
  align: (center + horizon, left + horizon),
  fill: (_, y) => if y < 2 { rgb("#d9d9d9") } else { white },
  table.cell(rowspan: 2, rotate(-90deg, reflow: true)[标准电极电位，水溶液 (1 mol/L)，相应温度 25 °C，平衡状态 [V]]),
  table.cell[顶部 = 最不贵（阳极性）],
  table.cell[底部 = 最贵（阴极性）],
  [−3.02], [锂#super[+] (Li)],
  [−2.92], [铯#super[+] (Cs)],
  [−2.92], [钾#super[+] (K)],
  [−2.84], [钙#super[2+] (Ca)],
  [−2.71], [钠#super[+] (Na)],
  [−2.35], [镁#super[2+] (Mg)],
  [−1.67], [铝#super[3+] (Al)],
  [−1.05], [锰#super[2+] (Mn)],
  [−0.76], [锌#super[2+] (Zn)],
  [−0.74], [铬#super[3+] (Cr)],
  [−0.44], [铁#super[2+] (Fe)],
  [−0.40], [镉#super[2+] (Cd)],
  [−0.28], [钴#super[2+] (Co)],
  [−0.24], [镍#super[2+] (Ni)],
  [−0.14], [锡#super[2+] (Sn)],
  [−0.13], [铅#super[2+] (Pb)],
  [0.00], [氢#super[+] (H)],
  [0.35], [铜#super[2+] (Cu)],
  [0.52], [铜#super[3+] (Cu)],
  [0.80], [银#super[+] (Ag)],
  [0.86], [汞#super[2+] (Hg)],
  [1.20], [铂#super[2+] (Pt)],
  [1.42], [金#super[3+] (Au)],
))
#v(2pt)
#text(size: 7.2pt)[\* 上标表示离子价态。]
