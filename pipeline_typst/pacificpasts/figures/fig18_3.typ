// 图 18.3　银质餐具一组（原图 948×630，照片矢量示意近似）
// 语义：浅色台布上横向摆放的刀、叉、勺等餐具，反光呈冷灰色。
#import "_kit_pp.typ": *

#fig(948, 630, wcm: 14.0, h => {
  let (rect, ellipse, pl, ln, circle) = (h.rect, h.ellipse, h.pl, h.ln, h.circle)
  rect(0, 0, 948, 630, fill: rgb("#e6e8e9"))
  // 台布褶皱
  for (x, w, c) in ((80, 40, rgb("#dfe1e2")), (300, 30, rgb("#eef0f1")), (620, 50, rgb("#dcdedf")), (840, 26, rgb("#f1f2f3"))) {
    rect(x, 0, x + w, 630, fill: c)
  }
  let silver = rgb("#c6c8c9")
  let silver-d = rgb("#8e9294")
  let silver-l = rgb("#f3f4f4")

  // 左侧刀（竖向略斜）
  pl(((70, 70), (150, 78), (150, 110), (112, 116), (104, 540), (52, 536), (58, 120)), fill: silver-d, stroke: st(rgb("#5d6062"), 0.8pt), close: true)
  pl(((70, 76), (140, 82), (138, 104), (106, 108)), fill: silver, stroke: none, close: true)
  // 叉（左二）
  for i in range(0, 4) {
    let y = 96 + i * 14
    pl(((300, y), (390, y + 2), (392, y + 8), (300, y + 7)), fill: silver, stroke: st(silver-d, 0.5pt), close: true)
  }
  pl(((336, 100), (390, 106), (372, 150), (344, 152)), fill: silver, stroke: st(silver-d, 0.6pt), close: true)
  pl(((344, 150), (348, 548), (366, 548), (364, 150)), fill: silver-l, stroke: st(silver-d, 0.6pt), close: true)
  // 大勺（中间）
  ellipse(520, 150, 74, 92, fill: silver, stroke: st(silver-d, 0.8pt))
  ellipse(512, 140, 52, 66, fill: silver-l, stroke: none)
  pl(((514, 236), (530, 244), (532, 552), (500, 552), (506, 242)), fill: silver, stroke: st(silver-d, 0.7pt), close: true)
  // 小勺（右二）
  ellipse(726, 142, 54, 70, fill: silver, stroke: st(silver-d, 0.8pt))
  ellipse(720, 136, 36, 46, fill: silver-l, stroke: none)
  pl(((722, 206), (736, 214), (742, 530), (714, 530), (716, 210)), fill: silver, stroke: st(silver-d, 0.7pt), close: true)
  // 右侧餐刀（横放，刀柄在左）
  pl(((820, 300), (922, 292), (926, 352), (838, 356)), fill: silver-l, stroke: st(silver-d, 0.8pt), close: true)
  rect(800, 306, 844, 348, fill: silver-d, stroke: st(rgb("#5d6062"), 0.8pt), radius: 3pt)
  // 其余小件（顶部与右侧银器反光）
  pl(((646, 70), (700, 66), (704, 112), (650, 116)), fill: silver-l, stroke: st(silver-d, 0.7pt), close: true)
  pl(((866, 86), (920, 82), (926, 470), (884, 470)), fill: silver, stroke: st(silver-d, 0.7pt), close: true)
  // 底部暗影
  ellipse(480, 586, 380, 22, fill: rgb("#d5d7d8"))
})
