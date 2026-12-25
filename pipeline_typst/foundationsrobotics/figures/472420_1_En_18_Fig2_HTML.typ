// 图 18.2  TurtleBot3 Burger 实物（原图 886×901）
// 语义：白底上的小型移动机器人：三层白色圆盘机架、两个黑色驱动轮、前部万向轮，
//       顶层为带散热片的 Raspberry Pi 与激光雷达。
#import "_kit.typ": *

#fig(886, 901, wcm: 10.0, h => {
  let (P, rect, ellipse, circle, ln, pl) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl)
  rect(0, 0, 886, 901, fill: white)

  // 投影
  ellipse(450, 800, 320, 44, fill: rgb("#efefef"))
  let white = rgb("#f1f1f1")
  let white-d = rgb("#c9c9c9")
  let blk = rgb("#1e1e1e")
  let blk-l = rgb("#3a3a3a")
  let green = rgb("#2d7a4f")
  let silver = rgb("#b9b9b9")

  // 后部驱动轮（左右）
  ellipse(210, 590, 62, 118, fill: blk, stroke: st(rgb("#0d0d0d"), 2pt))
  ellipse(214, 586, 44, 92, fill: blk-l, stroke: st(rgb("#111111"), 1pt))
  ellipse(660, 590, 62, 118, fill: blk, stroke: st(rgb("#0d0d0d"), 2pt))
  ellipse(656, 586, 44, 92, fill: blk-l, stroke: st(rgb("#111111"), 1pt))
  for i in range(0, 8) {
    let a = i * 45deg
    ln((210 + 30 * calc.cos(a), 590 + 60 * calc.sin(a)), (210 + 54 * calc.cos(a), 590 + 104 * calc.sin(a)), stroke: st(rgb("#151515"), 2pt))
    ln((660 + 30 * calc.cos(a), 590 + 60 * calc.sin(a)), (660 + 54 * calc.cos(a), 590 + 104 * calc.sin(a)), stroke: st(rgb("#151515"), 2pt))
  }

  // 中层机架（大圆盘）
  ellipse(438, 560, 268, 110, fill: white, stroke: st(white-d, 2pt))
  ellipse(438, 536, 268, 110, fill: rgb("#fafafa"), stroke: st(white-d, 2pt))
  // 中层开孔与小件
  ellipse(300, 520, 34, 16, fill: rgb("#9a9a9a"), stroke: st(rgb("#777777"), 1pt))
  ellipse(560, 520, 34, 16, fill: rgb("#9a9a9a"), stroke: st(rgb("#777777"), 1pt))
  rect(400, 470, 478, 520, fill: rgb("#d9d9d9"), stroke: st(rgb("#a9a9a9"), 1pt), radius: 4pt)

  // 前部万向轮（下方小球）
  ellipse(438, 706, 62, 28, fill: blk, stroke: st(rgb("#0d0d0d"), 1.5pt))
  circle(438, 700, 28, fill: silver, stroke: st(rgb("#777777"), 1.2pt))
  circle(430, 692, 10, fill: rgb("#e6e6e6"), stroke: none)

  // 顶层圆盘（较小）
  ellipse(438, 432, 206, 76, fill: white, stroke: st(white-d, 2pt))
  ellipse(438, 414, 206, 76, fill: rgb("#fcfcfc"), stroke: st(white-d, 2pt))

  // Raspberry Pi 板（绿色）
  pl(((298, 330), (500, 294), (606, 356), (406, 398)), fill: green, stroke: st(rgb("#1c4f33"), 1.4pt), close: true)
  pl(((298, 330), (406, 398), (406, 428), (298, 356)), fill: rgb("#246342"), stroke: st(rgb("#1c4f33"), 1.2pt), close: true)
  // 散热片（银色小方块）
  for i in range(0, 4) {
    for j in range(0, 2) {
      pl(((350 + i * 34, 330 - i * 2 + j * 16), (378 + i * 34, 326 - i * 2 + j * 16), (388 + i * 34, 340 - i * 2 + j * 16), (360 + i * 34, 344 - i * 2 + j * 16)),
         fill: silver, stroke: st(rgb("#777777"), 0.8pt), close: true)
    }
  }
  // 黄色 USB 口 / 黑色排针
  pl(((520, 340), (560, 332), (574, 344), (534, 354)), fill: rgb("#e0b52c"), stroke: st(rgb("#8a6a12"), 0.8pt), close: true)
  for i in range(0, 10) {
    ln((450 + i * 6, 384 - i * 3), (450 + i * 6, 396 - i * 3), stroke: st(rgb("#222222"), 1.4pt))
  }

  // 激光雷达（顶部圆柱）
  ellipse(428, 230, 46, 18, fill: blk, stroke: st(rgb("#111111"), 1pt))
  rect(382, 196, 474, 240, fill: blk, stroke: st(rgb("#111111"), 1pt), radius: 4pt)
  ellipse(428, 196, 46, 16, fill: rgb("#333333"), stroke: st(rgb("#111111"), 1pt))
  ellipse(428, 196, 28, 8, fill: rgb("#555555"), stroke: none)
  // 激光雷达支架
  rect(418, 238, 438, 336, fill: rgb("#2e2e2e"), stroke: st(rgb("#111111"), 0.8pt))

  // 螺钉
  for (x, y) in ((260, 430), (616, 430), (438, 520), (330, 540), (548, 540)) {
    circle(x, y, 7, fill: silver, stroke: st(rgb("#777777"), 0.8pt))
  }
})
