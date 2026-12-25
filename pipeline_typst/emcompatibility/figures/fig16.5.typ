// 图 16.5 电缆屏蔽层的 RC 接地网络（C = 10nF 与 R = 100k 并联到地）
#import "./_kit.typ": *
#fig(235, 158, 9.5, u => {
  let redc = rgb("#b03028")
  let greenc = rgb("#2e8b57")
  // CableShield 框
  rect(u, 30, 44, 100, 64, fill: white, stroke: 1.2pt + redc)
  txt(u, 65, 54, "电缆屏蔽", size: 8pt, fill: redc)
  // 绿色导线
  ln(u, (100, 54), (120, 54), stroke: 1.2pt + greenc)
  circ(u, 120, 54, 3.5, fill: greenc)
  ln(u, (120, 54), (120, 72), stroke: 1.2pt + greenc)
  // 电容 C（红色）
  ln(u, (112, 72), (128, 72), stroke: 2.0pt + redc)
  ln(u, (112, 78), (128, 78), stroke: 2.0pt + redc)
  ln(u, (120, 78), (120, 96), stroke: 1.2pt + greenc)
  txt(u, 134, 68, "C", size: 7pt, fill: redc)
  txt(u, 134, 84, "10nF", size: 7pt, fill: redc)
  // 电阻 R（支路）
  ln(u, (120, 54), (154, 54), stroke: 1.2pt + greenc)
  ln(u, (154, 54), (154, 70), stroke: 1.2pt + greenc)
  rect(u, 148, 70, 160, 94, fill: white, stroke: 1.4pt + redc)
  ln(u, (154, 94), (154, 108), stroke: 1.2pt + greenc)
  ln(u, (154, 108), (120, 108), stroke: 1.2pt + greenc)
  txt(u, 166, 74, "R", size: 7pt, fill: redc)
  txt(u, 166, 88, "100k", size: 7pt, fill: redc)
  // 地节点与地符号
  circ(u, 120, 108, 3.5, fill: greenc)
  ln(u, (120, 108), (120, 118), stroke: 1.2pt + greenc)
  // 地符号（红圈）
  circ(u, 120, 136, 15, stroke: 0.9pt + redc)
  ln(u, (113, 132), (127, 132), stroke: 1.0pt + redc)
  ln(u, (116, 136), (124, 136), stroke: 1.0pt + redc)
  ln(u, (118, 140), (122, 140), stroke: 1.0pt + redc)
  ln(u, (120, 118), (120, 124), stroke: 1.2pt + greenc)
  ln(u, (120, 124), (120, 127), stroke: 0.8pt + redc)
})
