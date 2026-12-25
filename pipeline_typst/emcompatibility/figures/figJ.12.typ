// 图 J.12 台湾 BSMI 标志：圆环内贯穿箭头
#import "./_kit.typ": *
#fig(205, 208, 9.5, u => {
  let dk = rgb("#111111")
  // 粗圆环，开口位于左右（水平穿过中心）
  draw.arc(P(u, 102, 104), anchor: "origin", start: 18deg, stop: 162deg, radius: 74 * u, stroke: 20pt + dk)
  draw.arc(P(u, 102, 104), anchor: "origin", start: 198deg, stop: 342deg, radius: 74 * u, stroke: 20pt + dk)
  // 中央箭头：左侧尾羽 + 右向箭头
  pl(u, ((20, 104), (86, 94), (76, 104), (86, 114)), close: true, fill: dk, stroke: none)
  pl(u, ((74, 98), (176, 104), (74, 110)), close: true, fill: dk, stroke: none)
  pl(u, ((160, 86), (186, 104), (160, 122), (164, 104)), close: true, fill: dk, stroke: none)
})
