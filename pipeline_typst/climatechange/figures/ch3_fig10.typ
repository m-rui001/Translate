// =====================================================================
// 图 3-10 —— 热带东太平洋海表温度代用重建（1600–2000）
// 原图：figures/ch3_fig10.png（1200×431）
// 蓝色折线为海表温度距平（相对 1961–1990 平均），展示了年际—年代际波动。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 431
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.07cm, height: 5.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")

#let X(yr) = 62 + (yr - 1600) * (1150 - 62) / 400.0
#let Y(v) = 206 - v * (206 - 14) / 1.5
#let c-blue = rgb("#2c5fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for i in range(-15, 16, step: 5) {
    let v = i / 10.0
    if i != 0 { ln((62, Y(v)), (1150, Y(v)), stroke: st(rgb("#dcdcdc"), 0.5pt)) }
    txt(52, Y(v), if v == 0.0 { "0" } else { str(calc.round(v, digits: 1)) }, size: 7.2pt, anchor: "east")
  }
  ln((62, 14), (62, 398), stroke: st(luma(90), 0.7pt))
  ln((62, 398), (1150, 398), stroke: st(luma(90), 0.7pt))
  for yr in range(1600, 2001, step: 50) {
    ln((X(yr), 398), (X(yr), 406), stroke: st(luma(110), 0.5pt))
    txt(X(yr), 422, str(yr), size: 7.2pt)
  }
  txt(34, 205, [SST 变化（°C）], size: 7.8pt, angle: 90deg)
  txt(600, 430, [年份], size: 7.8pt)
  txt(600, 24, [热带东太平洋古温度代用指标重建：], size: 8.6pt)
  txt(600, 50, [平均海表温度（SST）变化，相对于 1961—1990 年平均], size: 8.6pt)

  let pts = ()
  for yr in range(1600, 2001) {
    let v = 0.16 * calc.sin(yr * 0.31) + 0.14 * calc.sin(yr * 0.73 + 1.0) + 0.12 * calc.sin(yr * 1.37 + 2.3) + 0.10 * calc.sin(yr * 2.21 + 0.7) + 0.08 * calc.sin(yr * 3.1 + 1.7)
    // 负异常峰（La Niña 型）与正异常
    for d in ((1608, 0.5), (1630, -0.85), (1665, -0.45), (1700, 0.55), (1735, -0.3), (1765, 0.6), (1812, -0.55), (1830, 0.35), (1865, 0.3), (1885, -0.45), (1910, 0.25), (1940, 0.35), (1985, 0.45), (1997, 0.7)) {
      v += d.at(1) * calc.exp(-0.5 * calc.pow((yr - d.at(0)) / 2.2, 2))
    }
    // 20 世纪整体升温趋势
    if yr > 1900 { v += 0.18 * calc.pow((yr - 1900) / 100, 1.5) }
    pts.push((X(yr), Y(v)))
  }
  pl(pts, stroke: st(c-blue, 1.1pt))
})
