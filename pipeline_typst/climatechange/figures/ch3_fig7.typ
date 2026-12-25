// =====================================================================
// 图 3-7 —— 全球平均海平面变化（1880–2020）
// 原图：figures/ch3_fig7.png（1200×600）
// 蓝色：验潮仪/重建曲线（1880–2012，附浅蓝不确定带）；
// 橙色：卫星测高（1993–2020）。线性趋势辅助线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 600
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let X(yr) = 92 + (yr - 1860) * (1125 - 92) / 160.0
#let Y(v) = 540 - (v + 2) * (540 - 10) / 14.0
#let c-blue = rgb("#3f6fb5")
#let c-orange = rgb("#d97a2c")

#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}

// 验潮仪记录控制点（距 2000 年，mm）
#let tide = ((1880, 0.0), (1890, 0.4), (1900, 1.1), (1910, 1.7), (1920, 1.55), (1930, 2.3), (1940, 2.5), (1950, 3.1), (1960, 4.0), (1970, 4.5), (1980, 5.6), (1990, 6.0), (2000, 7.0), (2005, 7.5), (2010, 8.9), (2012, 9.3))
// 卫星测高控制点
#let sat = ((1993, 6.5), (1997, 6.9), (1998, 7.6), (2001, 7.7), (2003, 8.0), (2007, 8.4), (2010, 8.9), (2014, 9.4), (2018, 9.8), (2020, 10.2))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for v in range(-2, 13, step: 2) {
    ln((92, Y(v)), (1130, Y(v)), stroke: st(rgb("#dcdcdc"), 0.6pt))
    txt(82, Y(v), str(v), size: 7.0pt, anchor: "east")
  }
  for yr in range(1860, 2021, step: 20) {
    ln((X(yr), 540), (X(yr), 547), stroke: st(luma(100), 0.6pt))
    txt(X(yr), 562, str(yr), size: 7.2pt)
  }
  ln((92, 540), (1130, 540), stroke: st(luma(90), 0.7pt))
  ln((92, 10), (92, 540), stroke: st(luma(90), 0.7pt))
  txt(36, 300, [海平面变化（mm）], size: 7.6pt, angle: 90deg)
  txt(560, 592, [年份], size: 7.8pt)

  // 不确定带（浅蓝）
  let up = ()
  let dn = ()
  for yr in range(1880, 2013, step: 2) {
    let v = interp(tide, yr) + 0.35 * calc.sin(yr * 1.8) + 0.2 * calc.sin(yr * 0.5)
    up.push((X(yr), Y(v + 0.85)))
    dn.push((X(yr), Y(v - 0.85)))
  }
  pl(up + dn.rev(), fill: rgb("#c7d9ee").transparentize(25%), stroke: none, close: true)

  // 验潮仪曲线
  let tp = ()
  for yr in range(1880, 2012, step: 1) {
    let v = interp(tide, yr) + 0.35 * calc.sin(yr * 1.8) + 0.22 * calc.sin(yr * 0.53 + 1) + 0.16 * calc.sin(yr * 2.9 + 0.4)
    tp.push((X(yr), Y(v)))
  }
  pl(tp, stroke: st(c-blue, 1.6pt))
  // 卫星测高曲线
  let sp = ()
  for yr in range(1993, 2020, step: 1) {
    let v = interp(sat, yr) + 0.25 * calc.sin(yr * 2.1) + 0.18 * calc.sin(yr * 0.7 + 0.4)
    sp.push((X(yr), Y(v)))
  }
  pl(sp, stroke: st(c-orange, 2.4pt))

  // 标题与图例
  txt(540, 42, [海平面], size: 9.0pt)
  ln((158, 76), (208, 76), stroke: st(c-blue, 1.6pt))
  txt(220, 76, [验潮站数据与重建], size: 7.6pt, anchor: "west")
  txt(220, 100, [1880 年至 2012 年], size: 7.6pt, anchor: "west")
  ln((690, 76), (740, 76), stroke: st(c-orange, 2.2pt))
  txt(752, 76, [卫星数据], size: 7.6pt, anchor: "west")
  txt(752, 100, [1993 年至 2020 年], size: 7.6pt, anchor: "west")
  // 底部来源
  txt(1160, 590, [来源：CSIRO], size: 5.4pt, fill: luma(120), anchor: "east")
})
