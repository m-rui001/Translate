// 图 11.47b 几种压敏/瞬态抑制器件的电路符号（压敏电阻、肖特基/TVS 等）
#import "./_kit.typ": *
#fig(243, 57, 9.5, u => {
  let gc = rgb("#333333")
  let t = 1.1pt
  let y = 30.0
  // 1) 压敏电阻（矩形 + 斜线 V）
  ln(u, (12, y), (36, y), stroke: t + gc)
  rect(u, 36, y - 15, 76, y + 15, fill: white, stroke: t + gc)
  ln(u, (44, y - 24), (84, y + 8), stroke: t + gc)
  ln(u, (74, y + 16), (88, y + 8), stroke: t + gc)
  ln(u, (44, y + 18), (60, y + 8), stroke: t + gc)
  ln(u, (76, y), (96, y), stroke: t + gc)
  // 2) 双向触发二极管/晶闸管类符号
  ln(u, (108, y), (130, y), stroke: t + gc)
  pl(u, ((130, y - 14), (130, y + 14), (152, y)), close: true, fill: white, stroke: t + gc)
  ln(u, (152, y - 14), (152, y + 14), stroke: t + gc)
  ln(u, (152, y + 14), (164, y + 14), stroke: t + gc)
  ln(u, (164, y + 14), (164, y), stroke: t + gc)
  ln(u, (152, y), (172, y), stroke: t + gc)
  // 3) 双向 TVS（两个背对实心三角）
  ln(u, (184, y), (204, y), stroke: t + gc)
  pl(u, ((204, y - 14), (204, y + 14), (224, y)), close: true, fill: ink, stroke: t + gc)
  pl(u, ((242, y - 14), (242, y + 14), (222, y)), close: true, fill: ink, stroke: t + gc)
  ln(u, (224, y - 14), (224, y + 14), stroke: t + gc)
  ln(u, (242, y), (258, y), stroke: t + gc)
})
