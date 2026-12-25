// 图 11.41a 压敏电阻的电路符号（V 表示压敏特性）
#import "./_kit.typ": *
#fig(188, 115, 8.5, u => {
  let gc = rgb("#9a9a9a")
  let y = 62.0
  // 两端引线
  ln(u, (14, y), (52, y), stroke: 1.0pt + gc)
  ln(u, (136, y), (174, y), stroke: 1.0pt + gc)
  // 矩形本体
  rect(u, 52, 36, 136, 88, fill: white, stroke: 1.0pt + gc)
  // 斜线“V”形压敏标记
  ln(u, (82, 22), (150, 98), stroke: 1.0pt + gc)
  // 底部引出的 V 标注线
  ln(u, (96, 88), (104, 98), stroke: 1.0pt + gc)
  ln(u, (92, 98), (104, 98), stroke: 1.0pt + gc)
  txt(u, 86, 106, "$V$", size: 8pt)
})
