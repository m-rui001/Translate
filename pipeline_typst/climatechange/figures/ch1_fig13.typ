// =====================================================================
// 图 1-13 —— 将应对全球变暖/气候变化列为总统和国会最优先事项的比例
// 原图：figures/ch1_fig13.png（1181×656）
// 两条折线：民主党/倾向民主党（蓝方块）与共和党/倾向共和党（红圆点），
// 2008–2022 年（皮尤研究中心）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1181
#let H = 656
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f7fbf")
#let c-red = rgb("#d8342b")
#let axisgray = rgb("#9a9a9a")

#let X(yr) = 97 + (yr - 2006) * (1150 - 97) / 18.0
#let Y(v) = 555 - v * (555 - 8) / 90.0

// 数据（逐点量取）
#let dem = ((2008, 47), (2009, 45), (2010, 43), (2011, 41), (2012, 38), (2013, 38), (2014, 42), (2015, 46), (2016, 55), (2017, 62), (2018, 68), (2019, 67), (2020, 78), (2021, 59), (2022, 65))
#let rep = ((2008, 15), (2009, 15), (2010, 11), (2011, 10), (2012, 11), (2013, 13), (2014, 14), (2015, 19), (2016, 14), (2017, 15), (2018, 18), (2019, 21), (2020, 21), (2021, 14), (2022, 11))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  ln((97, 8), (97, 555), stroke: st(axisgray, 0.9pt))
  ln((97, 555), (1150, 555), stroke: st(axisgray, 0.9pt))
  for v in range(0, 91, step: 10) {
    if v > 0 { ln((97, Y(v)), (90, Y(v)), stroke: st(axisgray, 0.6pt)) }
    txt(81, Y(v), str(v), size: 7.2pt, fill: luma(100), anchor: "east")
  }
  txt(42, 270, [%], size: 7.6pt, fill: luma(100), angle: 90deg)
  for yr in range(2006, 2025, step: 2) {
    ln((X(yr), 555), (X(yr), 561), stroke: st(axisgray, 0.6pt))
    txt(X(yr), 579, str(yr), size: 7.2pt, fill: luma(100))
  }
  txt(620, 642, [年份], size: 7.6pt, fill: luma(100))

  // 标题（图内文字，原图顶部两行）
  txt(116, 34, [认为全球变暖/气候变化应成为], size: 9.0pt, anchor: "west")
  txt(116, 64, [美国总统和国会的首要任务。], size: 9.0pt, anchor: "west")

  // 民主党折线与方块标记
  let dp = dem.map(p => (X(p.at(0)), Y(p.at(1))))
  pl(dp, stroke: st(c-blue, 2.0pt))
  for p in dp { rect(p.at(0) - 7, p.at(1) - 7, p.at(0) + 7, p.at(1) + 7, fill: c-blue, stroke: none) }

  // 共和党折线与圆点
  let rp = rep.map(p => (X(p.at(0)), Y(p.at(1))))
  pl(rp, stroke: st(c-red, 2.0pt))
  for p in rp { circle(p.at(0), p.at(1), 7, fill: c-red) }

  // 系列名
  txt(255, 222, [民主党/倾向民主党], size: 9.0pt, fill: c-blue, anchor: "west")
  txt(238, 415, [共和党/倾向共和党], size: 9.0pt, fill: c-red, anchor: "west")

  // 数据标签
  txt(178, 268, [47], size: 8.0pt, fill: luma(40))
  txt(292, 298, [43], size: 8.0pt, fill: luma(40))
  txt(178, 460, [15], size: 8.0pt, fill: luma(40))
  txt(338, 502, [11], size: 8.0pt, fill: luma(40))
  txt(948, 80, [78], size: 8.0pt, fill: luma(40))
  txt(1078, 160, [65], size: 8.0pt, fill: luma(40))
  txt(944, 408, [21], size: 8.0pt, fill: luma(40))
  txt(1090, 474, [11], size: 8.0pt, fill: luma(40))
})
