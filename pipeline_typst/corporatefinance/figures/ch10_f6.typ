// 图 10.6 私募股权交易前漏斗（从项目获取到投资完成）
#import "../cf_common.typ": *

#fig(685, 550, {
  tc(342, 48, "交易前筛选漏斗", size: 14)
  let dark = rgb("#16637f")
  let mid = rgb("#2f8fab")
  let light = rgb("#8cc4d4")
  let l2 = rgb("#b6dbe6")
  let l3 = rgb("#d6edf4")
  // 漏斗自左向右变窄
  poly(((2, 2), (104, 160), (104, 380), (2, 548)), fill: dark, stroke: 1.2, color: rgb("#0d3b4d"), close: true)
  poly(((104, 160), (216, 208), (216, 330), (104, 380)), fill: mid, stroke: 1.2, color: rgb("#0d3b4d"), close: true)
  poly(((216, 208), (372, 242), (372, 300), (216, 330)), fill: light, stroke: 1.2, color: rgb("#0d3b4d"), close: true)
  poly(((372, 242), (512, 258), (512, 282), (372, 300)), fill: l2, stroke: 1.2, color: rgb("#0d3b4d"), close: true)
  poly(((512, 258), (648, 262), (648, 278), (512, 282)), fill: l3, stroke: 1.2, color: rgb("#0d3b4d"), close: true)
  // 标注框
  let box(x, y, w, h, s, size: 13) = {
    rect(x, y, w, h, fill: white, stroke: 1.2, color: black)
    tb(x + w / 2, y + h / 2, w - 8, s, size: size)
  }
  // Deal sourcing（左下折线）
  box(52, 490, 160, 44, [项目搜寻], size: 13)
  line(38, 460, 190, 505, color: black, w: 1.2)
  line(38, 460, 90, 486, color: black, w: 1.2)
  line(38, 460, 70, 470, color: black, w: 1.2)
  // Preliminary DD（向上尖角）
  box(122, 376, 176, 46, [初步尽职调查], size: 13)
  poly(((178, 376), (190, 330), (202, 376)), fill: white, stroke: 1.2, color: black, close: true)
  line(190, 376, 190, 360, color: white, w: 2)
  // Investment committee review
  box(235, 118, 192, 68, [投资委员会审议], size: 13)
  line(330, 186, 358, 240, color: black, w: 1.2)
  // Formal DD
  box(372, 332, 146, 46, [正式尽职调查], size: 13)
  poly(((452, 332), (440, 290), (428, 332)), fill: white, stroke: 1.2, color: black, close: true)
  line(440, 332, 440, 318, color: white, w: 2)
  // Investment made
  box(497, 188, 168, 48, [完成投资], size: 13)
  line(560, 236, 580, 262, color: black, w: 1.2)
})
