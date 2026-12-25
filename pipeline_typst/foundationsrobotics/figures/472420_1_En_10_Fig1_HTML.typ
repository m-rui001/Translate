// 图 10.1  Kinova Gen3 七自由度机械臂（原图 886×1135）
// 语义：浅灰背景上的白色机械臂：黑色基座、竖直立柱、斜向大臂（印蓝色 KINOVA 标志）、
//       水平上臂、下垂前臂与黑色/蓝色三指夹爪。
#import "_kit.typ": *

#fig(886, 1135, wcm: 9.5, h => {
  let (P, rect, ellipse, circle, ln, pl, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt, h.curve)
  rect(0, 0, 886, 1135, fill: rgb("#ebebeb"))
  let whitec = rgb("#e9e9e7")
  let white-d = rgb("#c4c4c0")
  let white-l = rgb("#f7f7f5")
  let blk = rgb("#1c1c1c")
  let blk-l = rgb("#343434")
  let blue = rgb("#1d4f9e")
  let blue-l = rgb("#4a7ac8")

  // 地面投影
  ellipse(540, 1104, 180, 24, fill: rgb("#d8d8d6"))

  // 基座（黑色）
  ellipse(540, 1070, 118, 42, fill: blk, stroke: st(rgb("#0d0d0d"), 2pt))
  ellipse(540, 1044, 86, 26, fill: blk-l, stroke: st(rgb("#0d0d0d"), 1.6pt))
  pl(((420, 1032), (660, 1032), (654, 1076), (426, 1076)), fill: blk, stroke: st(rgb("#0d0d0d"), 2pt), close: true)
  // 基座边缘黑色螺母凸耳
  for i in range(0, 6) {
    let a = i * 60deg
    circle(540 + 100 * calc.cos(a), 1064 + 34 * calc.sin(a), 16, fill: blk-l, stroke: st(rgb("#0d0d0d"), 1.4pt))
  }

  // 竖直立柱（下段）
  pl(((470, 1032), (486, 760), (502, 700), (566, 696), (590, 730), (598, 810), (616, 1032)),
     fill: whitec, stroke: st(white-d, 2pt), close: true)
  // 立柱分段缝
  ln((482, 850), (604, 850), stroke: st(white-d, 1.4pt))
  ln((478, 930), (610, 930), stroke: st(white-d, 1.4pt))
  // 高光
  curve(((506, 1010), (502, 820), (516, 720)), stroke: st(white-l, 8pt))

  // 肩关节圆盘（左上偏中）
  ellipse(488, 560, 70, 100, fill: whitec, stroke: st(white-d, 2pt))
  ellipse(488, 560, 44, 70, fill: white-l, stroke: st(white-d, 1.4pt))
  circle(480, 560, 12, fill: rgb("#c9c9c5"), stroke: st(white-d, 1.2pt))

  // 斜向大臂（右上）
  let armup = ((500, 520), (700, 96), (778, 130), (580, 574))
  pl(armup, fill: whitec, stroke: st(white-d, 2pt), close: true)
  // 分段缝
  ln((600, 300), (676, 340), stroke: st(white-d, 1.4pt))
  // KINOVA 蓝色标志（沿大臂旋转）
  txt(666, 306, [KINOVA], size: 13pt, fill: blue, font: "Arial", weight: "bold", angle: -66deg)
  // 臂上小色块（蓝）
  rect(700, 222, 724, 246, fill: blue, stroke: none)

  // 肘关节（右上）
  ellipse(716, 130, 88, 74, fill: whitec, stroke: st(white-d, 2pt))
  ellipse(716, 130, 50, 42, fill: white-l, stroke: st(white-d, 1.4pt))

  // 水平上臂（向左）
  pl(((262, 44), (286, 18), (716, 20), (748, 52), (722, 170), (292, 160)),
     fill: whitec, stroke: st(white-d, 2pt), close: true)
  ln((470, 24), (470, 162), stroke: st(white-d, 1.4pt))
  curve(((300, 40), (700, 36)), stroke: st(white-l, 8pt))

  // 腕关节（左上圆盘）
  ellipse(280, 150, 78, 86, fill: whitec, stroke: st(white-d, 2pt))
  ellipse(280, 150, 42, 46, fill: white-l, stroke: st(white-d, 1.4pt))

  // 下垂前臂（向左下）
  pl(((246, 168), (286, 176), (382, 402), (342, 430)), fill: whitec, stroke: st(white-d, 2pt), close: true)
  ln((266, 250), (346, 288), stroke: st(white-d, 1.4pt))
  ln((290, 330), (364, 368), stroke: st(white-d, 1.4pt))

  // 夹爪（黑色 + 蓝色三指）
  ellipse(250, 430, 58, 44, fill: blk, stroke: st(rgb("#0d0d0d"), 2pt))
  ellipse(242, 440, 30, 22, fill: blk-l, stroke: none)
  // 三根蓝色手指
  let finger(pts) = {
    curve(pts, stroke: st(blk, 22pt))
    curve(pts, stroke: st(blue, 14pt))
    curve(pts, stroke: st(blue-l, 4pt))
  }
  finger(((104, 432), (84, 512), (78, 574), (68, 606)))
  finger(((196, 432), (196, 520), (178, 600), (150, 640)))
  finger(((278, 452), (318, 510), (306, 566), (262, 604)))
  // 指端蓝色小尖
  circle(68, 606, 8, fill: blue, stroke: none)
  circle(150, 640, 8, fill: blue, stroke: none)
  circle(262, 604, 8, fill: blue, stroke: none)
})
