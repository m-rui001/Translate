// 图 9.4 Novozymes 的价值驱动因素（自下而上）
#import "../cf_common.typ": *

#fig(685, 527, {
  let bx(x, y, w, h, s, size: 13) = {
    rect(x, y, w, h, fill: white, stroke: 1.8, color: rgb("#2f3e5c"))
    tb(x + w / 2, y + h / 2, w - 12, s, size: size, fill: rgb("#2f3e5c"))
  }
  bx(240, 2, 200, 72, [估值], size: 15)
  bx(2, 140, 190, 88, [销售增长])
  bx(240, 140, 190, 88, [利润率])
  bx(480, 140, 200, 88, [资本])
  bx(2, 280, 190, 88, [创新])
  bx(2, 420, 190, 88, [人力资本])
  // 连接线
  line(340, 74, 340, 106, color: rgb("#2f3e5c"), w: 1.8)
  line(97, 106, 580, 106, color: rgb("#2f3e5c"), w: 1.8)
  line(97, 106, 97, 140, color: rgb("#2f3e5c"), w: 1.8)
  line(335, 106, 335, 140, color: rgb("#2f3e5c"), w: 1.8)
  line(580, 106, 580, 140, color: rgb("#2f3e5c"), w: 1.8)
  line(97, 228, 97, 280, color: rgb("#2f3e5c"), w: 1.8)
  line(97, 368, 97, 420, color: rgb("#2f3e5c"), w: 1.8)
  // 创新—利润率的粗斜线（核心竞争优势传导）
  line(192, 324, 338, 228, color: black, w: 4.5)
})
