// 图 18.4　测绘与航海仪器（原图 948×554，照片矢量示意近似）
// 语义：双筒望远镜、罗盘、木盒、直尺、圆筒等器具置于浅色台面。
#import "_kit_pp.typ": *

#fig(948, 554, wcm: 14.0, h => {
  let (rect, ellipse, pl, ln, circle, arc, txt) = (h.rect, h.ellipse, h.pl, h.ln, h.circle, h.arc, h.txt)
  rect(0, 0, 948, 554, fill: rgb("#e9e8e6"))
  // 台面木纹阴影
  rect(0, 400, 948, 554, fill: rgb("#e1dfdc"))
  let brass = rgb("#b08b4a")
  let brass-d = rgb("#7d5f2e")
  let brass-l = rgb("#d9bf85")
  let woodc = rgb("#8a5a34")
  let woodd = rgb("#5e3b20")

  // 顶部双筒望远镜（黄铜色，两只镜筒）
  for dy in (0, 44) {
    pl(((180, 46 + dy), (330, 40 + dy), (450, 66 + dy), (452, 102 + dy), (326, 86 + dy), (182, 86 + dy)),
       fill: if dy == 0 { brass } else { brass-d }, stroke: st(woodd, 0.8pt), close: true)
  }
  ellipse(455, 84, 14, 22, fill: rgb("#3b3b3b"), stroke: st(woodd, 0.8pt))
  ellipse(455, 128, 14, 22, fill: rgb("#3b3b3b"), stroke: st(woodd, 0.8pt))
  rect(250, 42, 286, 132, fill: brass-l, stroke: st(brass-d, 0.8pt))

  // 右侧长圆筒（褐色，斜向）
  pl(((690, 28), (770, 18), (796, 240), (716, 250)), fill: woodc, stroke: st(woodd, 0.9pt), close: true)
  ellipse(733, 28, 40, 12, fill: rgb("#a9784c"), stroke: st(woodd, 0.8pt))
  ellipse(756, 245, 40, 12, fill: rgb("#5a3a22"), stroke: st(woodd, 0.8pt))
  rect(712, 90, 780, 104, fill: brass, stroke: st(brass-d, 0.7pt))

  // 左下罗盘（圆形，黄铜外壳 + 白色刻度盘 + 指针）
  ellipse(136, 300, 104, 96, fill: brass, stroke: st(brass-d, 1.4pt))
  ellipse(136, 300, 80, 74, fill: rgb("#f2efe6"), stroke: st(brass-d, 1pt))
  circle(136, 300, 56, stroke: st(rgb("#666666"), 0.5pt))
  for i in range(0, 12) {
    let a = i * 30deg
    let r0 = 46
    let r1 = 56
    ln((136 + r0 * calc.cos(a), 300 - r0 * calc.sin(a)), (136 + r1 * calc.cos(a), 300 - r1 * calc.sin(a)), stroke: st(rgb("#555555"), 0.6pt))
  }
  // 罗盘指针（红蓝双色）
  pl(((136, 250), (148, 300), (136, 350), (124, 300)), fill: rgb("#3b4f8a"), stroke: st(rgb("#222222"), 0.5pt), close: true)
  pl(((136, 250), (148, 300), (136, 300)), fill: rgb("#b33a35"), stroke: none, close: true)

  // 中上木盒（盒子带黄铜锁扣）
  pl(((390, 180), (620, 170), (640, 292), (410, 308)), fill: woodc, stroke: st(woodd, 1pt), close: true)
  pl(((390, 180), (620, 170), (610, 154), (404, 162)), fill: rgb("#a9784c"), stroke: st(woodd, 0.8pt), close: true)
  rect(500, 258, 536, 286, fill: brass, stroke: st(brass-d, 0.8pt))

  // 斜放直尺（左上到右下）
  pl(((250, 430), (620, 468), (618, 488), (248, 450)), fill: rgb("#d9bd85"), stroke: st(brass-d, 0.8pt), close: true)
  for i in range(0, 24) {
    let x = 262 + i * 15
    let y = 432 + (x - 250) * 0.10
    ln((x, y), (x, y + (if calc.rem(i, 4) == 0 { 14 } else { 8 })), stroke: st(rgb("#5b4422"), 0.5pt))
  }

  // 中下圆形黄铜盒/盖
  ellipse(520, 420, 76, 66, fill: brass, stroke: st(brass-d, 1.2pt))
  ellipse(520, 420, 56, 48, fill: brass-l, stroke: st(brass-d, 0.8pt))
  ellipse(520, 420, 14, 12, fill: brass-d, stroke: none)

  // 右下小物件
  rect(780, 330, 870, 380, fill: rgb("#3a3a3a"), stroke: st(rgb("#1f1f1f"), 0.8pt), radius: 4pt)
  ellipse(826, 392, 46, 34, fill: brass, stroke: st(brass-d, 1pt))
})
