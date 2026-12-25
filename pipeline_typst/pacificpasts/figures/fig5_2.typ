// 图 5.2　石雕人像（背面）（原图 454×506，照片矢量示意近似）
// 语义：白底上一件深灰褐色石雕人像的背面，圆头、宽背，背部有斜向刻划纹。
#import "_kit_pp.typ": *

#fig(454, 506, wcm: 8.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 454, 506, fill: white)
  let stone = rgb("#6a685f")
  let stone-d = rgb("#4f4d45")
  let stone-l = rgb("#918e82")
  let dark = rgb("#3c3a33")

  ellipse(230, 482, 160, 14, fill: rgb("#ececec"))
  // 背视头部
  circle(228, 96, 82, fill: stone, stroke: st(stone-d, 1.2pt))
  ellipse(206, 80, 44, 50, fill: rgb("#7c796f"), stroke: none)
  // 后脑刻线
  curve(((196, 50), (226, 44), (256, 54)), stroke: st(stone-d, 1.6pt))
  curve(((176, 126), (210, 148), (250, 146), (282, 124)), stroke: st(stone-d, 1.6pt))

  // 躯干背面
  let body = (
    (176, 196), (116, 208), (84, 244), (72, 316), (70, 404), (84, 470),
    (126, 488), (196, 494), (270, 490), (330, 482), (362, 462), (370, 390),
    (368, 312), (358, 244), (330, 212), (268, 198),
  )
  curve(body, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  // 背部斜向刻纹（肩到腰）
  for i in range(0, 5) {
    let x = 112 + i * 8
    curve(((x, 250 + i * 10), (170 + i * 10, 330 + i * 6), (240, 380 + i * 4), (330 - i * 6, 340 + i * 8)), stroke: st(stone-d, 1.6pt))
  }
  // 腰臀弧线
  curve(((92, 352), (140, 428), (222, 456), (300, 440), (352, 376)), stroke: st(stone-d, 2pt))
  curve(((104, 404), (162, 462), (230, 474), (300, 460), (350, 414)), stroke: st(stone-l, 1.4pt))
  // 斑驳
  for (x, y, r) in ((130, 280, 4), (200, 310, 3), (280, 300, 4), (320, 420, 3), (160, 470, 3)) {
    circle(x, y, r, fill: stone-l, stroke: none)
  }
})
