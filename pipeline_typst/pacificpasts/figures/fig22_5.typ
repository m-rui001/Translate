// 图 22.5　陶质双耳器（原图 948×987，照片矢量示意近似）
// 语义：白底上一件浅褐色陶器，圆腹、短颈、左右双系耳，表面有斑驳色差。
#import "_kit_pp.typ": *

#fig(948, 987, wcm: 13.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 948, 987, fill: white)

  let clay = rgb("#b39a70")
  let clay-d = rgb("#8a6f49")
  let clay-l = rgb("#cdb78f")
  let clay-dd = rgb("#6c5335")

  // 投影
  ellipse(486, 908, 310, 36, fill: rgb("#ececec"))

  // 器身（圆腹）
  let body = (
    (300, 250), (260, 330), (238, 440), (236, 580), (268, 720), (330, 830),
    (400, 882), (500, 894), (596, 872), (654, 800), (686, 680), (680, 540),
    (644, 400), (578, 290), (500, 250), (400, 236),
  )
  curve(body, fill: clay, stroke: st(clay-dd, 1.2pt), close: true)
  // 腹部分区色斑
  ellipse(360, 600, 90, 180, fill: rgb("#a68d65"), stroke: none)
  ellipse(560, 520, 70, 130, fill: rgb("#c0aa82"), stroke: none)
  ellipse(480, 760, 150, 80, fill: rgb("#a08760"), stroke: none)

  // 双耳（左右对称的环耳）
  let ear-l = ((286, 360), (222, 330), (184, 400), (194, 500), (240, 560), (256, 520), (222, 480), (214, 420), (240, 378), (280, 392))
  let ear-r = ((662, 360), (726, 330), (764, 400), (754, 500), (708, 560), (692, 520), (726, 480), (734, 420), (708, 378), (668, 392))
  curve(ear-l, fill: clay-d, stroke: st(clay-dd, 1pt), close: true)
  curve(ear-r, fill: clay-d, stroke: st(clay-dd, 1pt), close: true)
  // 耳内侧浅色
  curve(((246, 402), (226, 390), (208, 430), (214, 490), (242, 522), (236, 470), (234, 426)), fill: clay-l, stroke: none, close: true)
  curve(((702, 402), (722, 390), (740, 430), (734, 490), (706, 522), (712, 470), (714, 426)), fill: clay-l, stroke: none, close: true)

  // 肩部刻划纹与颈
  pl(((320, 264), (372, 228), (480, 206), (580, 232), (628, 264), (600, 284), (480, 258), (360, 282)),
     fill: clay-l, stroke: st(clay-dd, 0.8pt), close: true)
  // 口沿（椭圆）
  ellipse(478, 226, 132, 30, fill: clay-d, stroke: st(clay-dd, 1.2pt))
  ellipse(478, 224, 108, 20, fill: rgb("#6b5234"), stroke: st(clay-dd, 0.8pt))
  // 表面细裂纹/划痕
  for pts in (
    ((400, 340), (420, 420), (412, 520)),
    ((560, 360), (576, 460), (568, 560)),
    ((470, 620), (486, 700), (474, 780)),
    ((330, 520), (352, 600), (340, 690)),
  ) {
    curve(pts, stroke: st(rgb("#7f6643"), 0.5pt))
  }
  // 底缘暗部
  curve(((340, 840), (420, 886), (520, 890), (606, 856)), stroke: st(clay-dd, 2pt))
})
