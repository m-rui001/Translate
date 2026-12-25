// 图 12.3　木柄圆盘形器物（原图 454×1218，照片矢量示意近似）
// 语义：浅灰背景上的长柄木器，顶部为带孔圆盘，木纹纵向。
#import "_kit_pp.typ": *

#fig(454, 1218, wcm: 7.5, h => {
  let (rect, ellipse, circle, pl, ln, txt) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt)
  let bg = rgb("#e7e5e2")
  rect(0, 0, 454, 1218, fill: bg)
  // 背景左侧略暗、右侧略亮
  rect(0, 0, 110, 1218, fill: rgb("#dedcd9"))
  rect(340, 0, 454, 1218, fill: rgb("#efeeec"))

  // 木器投影
  ellipse(232, 720, 62, 430, fill: rgb("#d2cfcb"))
  // 长柄（上窄下略收，棕色）
  let wood = rgb("#8d6a4a")
  let wood-dark = rgb("#6d4d32")
  let wood-light = rgb("#b08a63")
  pl(((190, 300), (182, 620), (176, 950), (182, 1160), (210, 1172), (228, 1150),
      (232, 900), (236, 600), (238, 330)), fill: wood, stroke: st(wood-dark, 0.8pt), close: true)
  // 木纹纵线
  for (x0, x1, y0, y1) in ((200, 198, 360, 1130), (211, 208, 340, 1150), (222, 219, 360, 1120)) {
    ln((x0, y0), (x1, y1), stroke: st(wood-dark, 0.6pt))
  }
  // 高光
  pl(((202, 360), (196, 900), (202, 1120), (208, 900), (214, 350)), fill: wood-light, stroke: none, close: true)

  // 顶部圆盘（近似椭圆，深棕）
  ellipse(214, 190, 92, 150, fill: wood-dark, stroke: st(rgb("#4a3120"), 1pt))
  ellipse(208, 176, 80, 130, fill: rgb("#7a5a3d"), stroke: none)
  circle(212, 168, 26, fill: rgb("#3d291b"), stroke: st(rgb("#2c1c12"), 0.8pt))
  // 圆盘边缘高光
  pl(((130, 120), (146, 70), (182, 44), (210, 40)), stroke: st(rgb("#a9865f"), 1.5pt))
  pl(((300, 190), (298, 250), (282, 300)), stroke: st(rgb("#563a25"), 1.2pt))
  // 底面接触阴影
  ellipse(205, 1168, 34, 12, fill: rgb("#bfbcb8"))
})
