// 图 11.47c 硅控整流器/晶闸管（SCR）浪涌保护器符号（阳极 A、阴极 K、门极 G）
#import "./_kit.typ": *
#fig(186, 69, 8.5, u => {
  let gc = rgb("#333333")
  let t = 1.1pt
  let y = 30.0
  // 引线
  ln(u, (26, y), (66, y), stroke: t + gc)
  ln(u, (66, y), (90, y), stroke: t + gc)
  ln(u, (90, y), (150, y), stroke: t + gc)
  // 三角形（阳极到阴极）
  pl(u, ((66, y - 18), (66, y + 18), (90, y)), close: true, fill: white, stroke: t + gc)
  // 阴极竖线
  ln(u, (90, y - 18), (90, y + 18), stroke: t + gc)
  // 门极引线
  ln(u, (70, y + 18), (82, y + 30), stroke: t + gc)
  txt(u, 34, y - 14, "阳极", size: 7pt)
  txt(u, 132, y - 14, "阴极", size: 7pt)
  txt(u, 84, 58, "门", size: 7pt)
})
