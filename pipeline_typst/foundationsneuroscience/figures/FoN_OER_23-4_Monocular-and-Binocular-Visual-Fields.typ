// ============================================================
//  图：单眼视野与双眼视野（FoN_OER_23-4_Monocular-and-Binocular-Visual-Fields，1281x~500）
//  左：单眼视野（两侧品红月牙为只有单眼看到的颞侧视野）；
//  右：双眼视野（中央黄色区域为双眼重叠的双眼视野）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // ---------- 左：Monocular visual fields ----------
  T(P(320, 45), [单眼视野], size: 12pt)
  // 两个相交椭圆（黑边，白色内部）
  draw.circle(P(250, 190), radius: (215 * u, 105 * u), fill: white, stroke: 2.4pt + black)
  draw.circle(P(400, 190), radius: (215 * u, 105 * u), fill: white, stroke: 2.4pt + black)
  // 品红月牙：左侧椭圆左侧部分 + 右侧椭圆右侧部分
  draw.arc(P(250, 190), start: 90deg, stop: 270deg, radius: 215 * u, stroke: 40pt + rgb("#f0a0e0"))
  draw.arc(P(400, 190), start: -90deg, stop: 90deg, radius: 215 * u, stroke: 40pt + rgb("#f0a0e0"))
  // 重描黑边
  draw.circle(P(250, 190), radius: (215 * u, 105 * u), fill: none, stroke: 2.6pt + black)
  draw.circle(P(400, 190), radius: (215 * u, 105 * u), fill: none, stroke: 2.6pt + black)

  // ---------- 右：Binocular visual field ----------
  T(P(930, 45), [双眼视野], size: 12pt)
  draw.circle(P(930, 190), radius: (215 * u, 105 * u), fill: white, stroke: 2.4pt + black)
  // 中央黄色双眼重叠区（透镜形：两段弧围成）
  draw.bezier(P(820, 150), P(880, 100), P(850, 120), P(900, 105), stroke: 2.2pt + black)
  draw.bezier(P(890, 100), P(960, 105), P(930, 100), P(980, 115), stroke: 2.2pt + black)
  draw.bezier(P(960, 105), P(1020, 150), P(995, 125), P(1015, 140), stroke: 2.2pt + black)
  draw.bezier(P(1020, 150), P(980, 215), P(1010, 185), P(995, 205), stroke: 2.2pt + black)
  draw.bezier(P(980, 215), P(930, 255), P(960, 240), P(945, 252), stroke: 2.2pt + black)
  draw.bezier(P(930, 255), P(860, 235), P(895, 245), P(875, 240), stroke: 2.2pt + black)
  draw.bezier(P(860, 235), P(820, 150), P(835, 190), P(825, 175), stroke: 2.2pt + black)
  // 黄色填充
  draw.line(..(P(820, 150), P(860, 120), P(900, 105), P(960, 105), P(1015, 145), P(1020, 155), P(980, 215), P(930, 255), P(870, 240), P(830, 185)), close: true, fill: rgb("#f8f080").transparentize(25%), stroke: none)
  // 重描黄色边界
  draw.bezier(P(820, 150), P(900, 100), P(850, 115), P(930, 100), stroke: 2.4pt + black)
  draw.bezier(P(930, 100), P(1020, 150), P(980, 108), P(1010, 130), stroke: 2.4pt + black)
  draw.bezier(P(1020, 150), P(930, 258), P(995, 225), P(965, 248), stroke: 2.4pt + black)
  draw.bezier(P(930, 258), P(820, 150), P(880, 240), P(840, 200), stroke: 2.4pt + black)
})
