// 图 9.1　四件石锛/石片（原图 948×1441，照片矢量示意近似）
// 语义：白底上四件打制石器，右上大件上有馆藏墨书「E-7857 / TAKAM / 1938.316」。
#import "_kit_pp.typ": *

#fig(948, 1441, wcm: 11.5, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 1441, fill: white)

  // 左上：深灰色长条石刃
  let dk = rgb("#4c4a44")
  let dk-l = rgb("#6a675f")
  let dk-d = rgb("#35332e")
  let p1 = ((166, 64), (238, 56), (280, 92), (286, 200), (292, 560), (286, 612), (220, 620), (164, 610), (154, 320), (160, 150))
  curve(p1, fill: dk, stroke: st(dk-d, 1.2pt), close: true)
  curve(((180, 90), (204, 80), (252, 96), (262, 240)), stroke: st(dk-l, 3pt))
  pl(((202, 160), (236, 170), (238, 520), (204, 520)), fill: rgb("#5a5850"), stroke: none, close: true)
  // 顶部凹口
  curve(((164, 64), (186, 92), (210, 64), (236, 86), (254, 58)), stroke: st(dk-d, 2pt))

  // 右上：大件椭圆形石刃，带墨书
  let p2 = ((690, 66), (780, 60), (828, 96), (840, 200), (834, 420), (818, 640), (742, 668), (650, 660), (566, 620), (548, 420), (556, 190), (600, 108))
  curve(p2, fill: rgb("#55534c"), stroke: st(dk-d, 1.2pt), close: true)
  curve(((690, 90), (760, 90), (800, 130), (808, 280)), stroke: st(dk-l, 3pt))
  // 顶部破口
  curve(((568, 96), (600, 130), (636, 90), (668, 126), (700, 84), (736, 118), (770, 78)), stroke: st(dk-d, 2pt))
  txt(684, 300, [E-7857], size: 12pt, fill: rgb("#151515"), font: "Courier New")
  txt(690, 340, [TAKAM], size: 12pt, fill: rgb("#151515"), font: "Courier New")
  txt(690, 380, [1938.316], size: 11pt, fill: rgb("#151515"), font: "Courier New")
  curve(((600, 460), (680, 480), (790, 470)), stroke: st(dk-d, 1.8pt))

  // 左下：浅褐色石片（横向宽）
  let tan = rgb("#a48a62")
  let tan-l = rgb("#c3ab82")
  let tan-d = rgb("#7d6542")
  let p3 = ((176, 834), (250, 820), (336, 860), (372, 940), (366, 1060), (320, 1140), (242, 1154), (176, 1128), (150, 1030), (154, 920))
  curve(p3, fill: tan, stroke: st(tan-d, 1.2pt), close: true)
  curve(((190, 850), (240, 836), (320, 872), (344, 960)), stroke: st(tan-l, 3pt))
  curve(((190, 950), (230, 1010), (300, 1030), (340, 1000)), stroke: st(tan-d, 0.8pt))
  curve(((180, 1060), (230, 1100), (310, 1100)), stroke: st(tan-d, 0.8pt))

  // 右下：浅褐色长石刃（竖向）
  let p4 = ((674, 800), (748, 790), (800, 850), (812, 1000), (800, 1200), (772, 1330), (710, 1356), (650, 1330), (628, 1180), (626, 980), (640, 860))
  curve(p4, fill: rgb("#9c8862"), stroke: st(tan-d, 1.2pt), close: true)
  curve(((692, 820), (740, 812), (784, 872), (794, 1040)), stroke: st(tan-l, 3pt))
  // 顶部缺口
  curve(((626, 840), (652, 880), (680, 838), (706, 872), (734, 830), (760, 866), (790, 826)), stroke: st(tan-d, 2pt))
  // 表面白斑
  for (x, y, r) in ((680, 1050, 8), (746, 1120, 6), (700, 1220, 9)) {
    circle(x, y, r, fill: rgb("#d6c8a8"), stroke: none)
  }
  // 底部柔和阴影
  ellipse(232, 1180, 110, 16, fill: rgb("#efefed"))
  ellipse(710, 1380, 96, 14, fill: rgb("#efefed"))
})
