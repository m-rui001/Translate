// 图 31.3　石器、骨器与玉器组合（原图 948×1101，照片矢量示意近似）
// 语义：白底上分两列陈列的石锛、骨钩、骨针、玉坠等藏品。
#import "_kit_pp.typ": *

#fig(948, 1101, wcm: 13.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 948, 1101, fill: rgb("#fbfbf9"))
  let stone = rgb("#5b5c58")
  let stone-d = rgb("#3d3e3b")
  let stone-l = rgb("#85867f")
  let bone = rgb("#e8dfc8")
  let bone-d = rgb("#b9a988")
  let jade = rgb("#3f7d52")
  let jade-l = rgb("#79b58c")
  let black = rgb("#232323")

  // 左上：长条石锛
  pl(((40, 40), (146, 34), (168, 500), (156, 542), (34, 548), (26, 520)), fill: stone, stroke: st(stone-d, 1pt), close: true)
  pl(((60, 60), (118, 56), (136, 470), (110, 500), (66, 490)), fill: stone-l, stroke: none, close: true)
  for (x, y) in ((70, 160), (100, 250), (86, 360), (118, 420)) {
    ln((x, y), (x + 28, y + 46), stroke: st(stone-d, 0.6pt))
  }
  // 左上二：片状石刃
  pl(((230, 130), (304, 122), (326, 220), (310, 460), (250, 392), (222, 300)), fill: stone, stroke: st(stone-d, 1pt), close: true)
  pl(((252, 160), (294, 156), (304, 280), (282, 390), (252, 340)), fill: stone-l, stroke: none, close: true)

  // 右上：扁平石锛（>形）
  pl(((604, 120), (664, 96), (724, 116), (746, 420), (660, 430), (612, 420)), fill: stone, stroke: st(stone-d, 1pt), close: true)
  pl(((636, 130), (696, 120), (710, 400), (660, 406)), fill: stone-l, stroke: none, close: true)
  // 右上二：绿玉锛
  pl(((792, 160), (862, 176), (886, 422), (866, 440), (792, 434), (784, 300)), fill: jade, stroke: st(rgb("#2b5b3a"), 1pt), close: true)
  curve(((804, 200), (840, 230), (860, 330), (842, 410)), stroke: st(jade-l, 2.5pt))

  // 中左：骨钩三件 + 骨针
  curve(((72, 650), (60, 730), (84, 790), (118, 760), (128, 690), (136, 640), (112, 630), (104, 690)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)
  curve(((214, 612), (206, 650), (230, 676), (252, 646), (246, 614), (232, 634), (224, 640)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)
  curve(((298, 668), (350, 646), (392, 650), (382, 692), (336, 700), (318, 682)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)
  ellipse(352, 710, 10, 12, fill: bone, stroke: st(bone-d, 0.8pt))
  // 长骨针（横放）
  pl(((180, 758), (388, 742), (392, 760), (186, 776)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)

  // 中右：鱼钩 与 大钩
  curve(((632, 520), (660, 540), (684, 600), (712, 630), (734, 590), (744, 560), (738, 600), (706, 652), (668, 630), (630, 570)), fill: rgb("#7a5a3a"), stroke: st(rgb("#4d3620"), 0.8pt), close: true)
  curve(((534, 636), (580, 720), (700, 742), (780, 704), (772, 668), (690, 704), (590, 690), (548, 620)), fill: rgb("#5e3b28"), stroke: st(rgb("#3a2416"), 1pt), close: true)
  // 细绳
  curve(((532, 620), (556, 650), (560, 700)), stroke: st(rgb("#b9a988"), 0.8pt))
  // 右侧两枚长骨尖器
  curve(((808, 480), (800, 540), (812, 650), (836, 700)), stroke: st(bone, 7pt))
  curve(((832, 660), (876, 620), (904, 610)), stroke: st(bone, 5pt))

  // 左下：黑色圆筒 / 骨珠 / 骨坠
  rect(60, 820, 168, 910, fill: black, stroke: st(rgb("#111111"), 0.8pt), radius: 10pt)
  ellipse(168, 865, 16, 45, fill: rgb("#3a3a3a"), stroke: st(rgb("#111111"), 0.8pt))
  ellipse(168, 865, 6, 14, fill: rgb("#111111"), stroke: none)
  rect(222, 828, 288, 904, fill: rgb("#e6d3ad"), stroke: st(bone-d, 0.8pt), radius: 12pt)
  pl(((66, 940), (112, 930), (124, 1018), (96, 1060), (70, 1030)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)
  pl(((196, 938), (222, 932), (226, 1010), (204, 1036)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)
  pl(((286, 940), (330, 934), (346, 1010), (314, 1062), (290, 1006)), fill: bone, stroke: st(bone-d, 0.8pt), close: true)

  // 右下：绿玉人面坠 + 玉条 + 骨坠 + 红色小件
  curve(((640, 900), (624, 960), (644, 1040), (700, 1066), (752, 1034), (762, 950), (740, 900), (700, 880)), fill: jade, stroke: st(rgb("#28523a"), 1pt), close: true)
  for (cx, cy) in ((668, 940), (718, 940), (694, 1002)) {
    circle(cx, cy, 14, fill: jade-l, stroke: st(rgb("#28523a"), 1.2pt))
    circle(cx, cy, 6, fill: rgb("#28523a"), stroke: none)
  }
  // 玉条
  pl(((784, 870), (806, 868), (810, 1010), (788, 1016)), fill: jade, stroke: st(rgb("#28523a"), 0.8pt), close: true)
  circle(796, 884, 5, fill: white, stroke: st(rgb("#28523a"), 0.8pt))
  // 骨尖器与红色小件
  curve(((862, 836), (868, 880), (886, 920), (902, 916)), stroke: st(bone, 7pt))
  circle(886, 952, 10, fill: rgb("#b5382c"), stroke: st(rgb("#7d2018"), 0.8pt))
  ln((888, 962), (890, 1000), stroke: st(bone, 3pt))
})
