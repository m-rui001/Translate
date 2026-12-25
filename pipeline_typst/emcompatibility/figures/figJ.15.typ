// 图 J.15 美国联邦通信委员会（FCC）标志：左侧 F，右侧双 C 圆弧
#import "./_kit.typ": *
#fig(177, 141, 8.0, u => {
  let dk = rgb("#111111")
  // F 形
  pl(u, ((30, 22), (42, 22), (42, 120), (30, 120)), close: true, fill: dk, stroke: none)
  pl(u, ((30, 22), (82, 22), (82, 34), (30, 34)), close: true, fill: dk, stroke: none)
  pl(u, ((30, 64), (78, 64), (78, 76), (30, 76)), close: true, fill: dk, stroke: none)
  // 外圈 C
  draw.arc(P(u, 98, 72), anchor: "origin", start: 55deg, stop: 305deg, radius: 52 * u, stroke: 11pt + dk)
  // 内圈 C
  draw.arc(P(u, 98, 72), anchor: "origin", start: 55deg, stop: 305deg, radius: 28 * u, stroke: 11pt + dk)
})
