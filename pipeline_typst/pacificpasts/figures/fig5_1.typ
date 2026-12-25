// 图 5.1　石雕人像（正面）（原图 454×506，照片矢量示意近似）
// 语义：白底上一件深灰褐色石雕半身像，圆头、宽肩、双手交叠于腹前，表面风化斑驳。
#import "_kit_pp.typ": *

#fig(454, 506, wcm: 8.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 454, 506, fill: white)
  let stone = rgb("#6c6a62")
  let stone-d = rgb("#514f48")
  let stone-l = rgb("#8e8b80")
  let dark = rgb("#3e3b34")

  // 投影
  ellipse(232, 482, 160, 14, fill: rgb("#ececec"))
  // 头（圆）
  circle(224, 100, 82, fill: stone, stroke: st(stone-d, 1.2pt))
  // 头部亮部
  ellipse(200, 84, 46, 52, fill: rgb("#7e7b71"), stroke: none)
  // 眉弓、眼、鼻、口
  curve(((166, 90), (196, 76), (232, 72)), stroke: st(stone-d, 2pt))
  curve(((240, 72), (270, 80), (286, 96)), stroke: st(stone-d, 2pt))
  ellipse(194, 106, 14, 8, fill: dark, stroke: none)
  ellipse(256, 104, 14, 8, fill: dark, stroke: none)
  pl(((220, 96), (210, 144), (232, 144)), fill: stone-l, stroke: st(stone-d, 1.2pt), close: true)
  curve(((202, 152), (224, 156), (246, 150)), stroke: st(dark, 2pt))
  // 颈部
  pl(((182, 172), (264, 168), (268, 200), (184, 204)), fill: stone-d, stroke: none, close: true)

  // 躯干（宽肩、下收）
  let body = (
    (176, 196), (116, 208), (84, 244), (72, 316), (70, 404), (84, 470),
    (126, 488), (196, 494), (270, 490), (330, 482), (362, 462), (370, 390),
    (368, 312), (358, 244), (330, 212), (268, 198),
  )
  curve(body, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  // 胸肩高光
  curve(((120, 230), (180, 214), (260, 216), (330, 238)), stroke: st(stone-l, 3pt))
  // 双肩与交臂刻线（V 形/弧形）
  curve(((110, 250), (150, 340), (222, 372), (292, 352), (346, 262)), stroke: st(stone-d, 2pt))
  curve(((86, 328), (128, 420), (196, 448), (268, 444), (342, 408), (356, 330)), stroke: st(stone-d, 2.2pt))
  curve(((146, 360), (200, 420), (280, 418)), stroke: st(stone-l, 1.4pt))
  // 手部（腹前横向块）
  curve(((160, 432), (206, 420), (268, 424), (300, 448), (280, 468), (210, 474), (166, 460)), fill: stone-d, stroke: st(dark, 1pt), close: true)
  // 风化麻点
  for (x, y, r) in ((120, 300, 4), (180, 270, 3), (260, 290, 4), (300, 392, 3), (150, 450, 3), (230, 500, 3)) {
    circle(x, y, r, fill: stone-l, stroke: none)
  }
})
