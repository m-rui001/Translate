// =====================================================================
// 图 1-9 —— 美国公众对气候变化的看法（Gallup，2001–2022）
// 原图：figures/ch1_fig9.png（1200×617）
// 四条折线：认知程度、担忧程度、认为已开始、认为主要由人类造成。
// 数据点按原图像素逐点量取（纵轴 %，横轴年份）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 617
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")

#let purple = rgb("#5b4a8a")
#let blue = rgb("#2f6fb0")
#let red = rgb("#c0392b")
#let green = rgb("#2e9a3e")
#let axisgray = rgb("#8a8a8a")

// 坐标映射（像素）
#let X(yr) = 100 + (yr - 2000) * (1115 - 100) / 22.0
#let Y(v) = 570 - (v - 40) * 562 / 50.0

// 各系列数据：年份 → 百分比
#let s-know = ((2001, 69), (2002, 69), (2003, 68), (2004, 68), (2005, 70), (2006, 74), (2007, 76), (2008, 80), (2010, 82), (2011, 80), (2012, 84), (2013, 79), (2014, 84), (2015, 77), (2016, 79), (2017, 79), (2018, 81), (2019, 80), (2020, 83), (2021, 83), (2022, 82))
#let s-worry = ((2001, 63), (2002, 58), (2003, 58), (2004, 51), (2005, 54), (2006, 66), (2007, 65), (2008, 66), (2009, 60), (2010, 52), (2011, 51), (2012, 55), (2013, 58), (2014, 56), (2015, 55), (2016, 64), (2017, 66), (2018, 63), (2019, 66), (2020, 65), (2021, 65))
#let s-red = ((2001, 54), (2002, 53), (2003, 51), (2004, 51), (2005, 54), (2006, 58), (2007, 60), (2008, 61), (2009, 53), (2010, 50), (2011, 49), (2012, 52), (2013, 54), (2014, 54), (2015, 55), (2016, 59), (2017, 62), (2018, 60), (2019, 59), (2020, 61), (2021, 59), (2022, 60))
#let s-green = ((2001, 61), (2003, 61), (2006, 58), (2007, 61), (2008, 58), (2010, 50), (2011, 51), (2013, 57), (2014, 57), (2015, 55), (2016, 65), (2017, 68), (2018, 64), (2019, 66), (2020, 64), (2021, 64), (2022, 65))

// 标记绘制
#let diamond(x, y, r, fill) = pl(((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: fill, stroke: none, close: true)
#let square(x, y, r, fill) = rect(x - r, y - r, x + r, y + r, fill: fill, stroke: none)
#let tri(x, y, r, fill) = pl(((x, y - r), (x + r, y + r * 0.9), (x - r, y + r * 0.9)), fill: fill, stroke: none, close: true)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（仅左、下两条浅灰轴线）
  ln((100, 8), (100, 570), stroke: st(axisgray, 0.8pt))
  ln((100, 570), (1178, 570), stroke: st(axisgray, 0.8pt))
  // 纵轴刻度 40..90
  for v in range(40, 91, step: 5) {
    ln((100, Y(v)), (94, Y(v)), stroke: st(axisgray, 0.6pt))
    txt(86, Y(v), str(v), size: 6.8pt, fill: luma(90), anchor: "east")
  }
  txt(48, 280, [%], size: 7.2pt, fill: luma(90), angle: 90deg)
  // 横轴刻度 2000..2022
  for yr in range(2000, 2023, step: 2) {
    ln((X(yr), 570), (X(yr), 576), stroke: st(axisgray, 0.6pt))
    txt(X(yr), 592, str(yr), size: 6.8pt, fill: luma(90))
  }
  txt(640, 614, [年份], size: 7.2pt, fill: luma(90))

  // 绿色虚线（人类活动造成）——三角形标记
  let gp = s-green.map(p => (X(p.at(0)), Y(p.at(1))))
  pl(gp, stroke: st(green, 1.2pt, dash: "dotted"))
  for p in gp { tri(p.at(0), p.at(1), 5.5, green) }

  // 红色虚线（影响已开始）——方形标记
  let rp = s-red.map(p => (X(p.at(0)), Y(p.at(1))))
  pl(rp, stroke: st(red, 1.3pt, dash: "dashed"))
  for p in rp { square(p.at(0), p.at(1), 5, red) }

  // 蓝色实线（担忧）——圆形标记
  let bp = s-worry.map(p => (X(p.at(0)), Y(p.at(1))))
  pl(bp, stroke: st(blue, 1.4pt))
  for p in bp { circle(p.at(0), p.at(1), 5.2, fill: blue) }

  // 紫色实线（认知）——菱形标记
  let pp = s-know.map(p => (X(p.at(0)), Y(p.at(1))))
  pl(pp, stroke: st(purple, 1.4pt))
  for p in pp { diamond(p.at(0), p.at(1), 5.6, purple) }

  // 系列文字标注（原图无图例框，直接标注）
  txt(998, 38, [了解全球变暖：], size: 7.4pt, fill: purple, anchor: "east")
  txt(998, 60, [非常好/相当好], size: 7.4pt, fill: purple, anchor: "east")
  txt(492, 228, [担忧全球变暖：], size: 7.4pt, fill: blue, anchor: "west")
  txt(492, 250, [很大/相当程度], size: 7.4pt, fill: blue, anchor: "west")
  txt(840, 207, [上世纪全球变暖：], size: 7.4pt, fill: green, anchor: "west")
  txt(840, 229, [更多为人类造成], size: 7.4pt, fill: green, anchor: "west")
  txt(1160, 388, [全球变暖的影响：], size: 7.4pt, fill: red, anchor: "east")
  txt(1160, 410, [已经开始], size: 7.4pt, fill: red, anchor: "east")
})
