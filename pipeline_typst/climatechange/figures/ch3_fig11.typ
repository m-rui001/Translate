// =====================================================================
// 图 3-11 —— 北极陆地与海洋代用温度重建（公元 0–2000）
// 原图：figures/ch3_fig11.png（1200×592）
// 黑色高噪声折线为地表温度距平（相对 1961–1990）；
// 红/蓝双向虚线箭头分别标注“中世纪气候异常”与“小冰期”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 592
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let X(yr) = 85 + yr * (1165 - 85) / 2000.0
#let Y(v) = 500 - (v + 2.5) * (500 - 55) / 4.0
#let c-blue = rgb("#1f6fb5")
#let c-red = rgb("#d62728")

// 背景趋势控制点
#let bg = ((0, -0.15), (200, 0.05), (400, 0.0), (600, -0.15), (800, -0.35), (1000, 0.15), (1100, -0.15), (1200, -0.55), (1350, -0.85), (1500, -0.95), (1650, -1.15), (1750, -1.0), (1850, -1.15), (1950, -0.75), (2000, 0.25))
#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for i in range(-25, 16, step: 5) {
    let v = i / 10.0
    if i != 0 { ln((85, Y(v)), (1165, Y(v)), stroke: st(rgb("#dcdcdc"), 0.5pt)) }
    if calc.rem(i, 5) == 0 { txt(74, Y(v), if v == 0.0 { "0" } else { str(calc.round(v, digits: 1)) }, size: 7.2pt, anchor: "east") }
  }
  ln((85, 55), (85, 500), stroke: st(luma(90), 0.7pt))
  ln((85, 500), (1165, 500), stroke: st(luma(90), 0.7pt))
  for yr in range(0, 2001, step: 200) {
    ln((X(yr), 500), (X(yr), 508), stroke: st(luma(110), 0.5pt))
    txt(X(yr), 520, str(yr), size: 7.2pt)
  }
  txt(36, 270, [温度变化（°C）], size: 7.8pt, angle: 90deg)
  txt(610, 570, [年份], size: 7.8pt)
  txt(600, 18, [北极陆地与海洋古温度代用指标重建：], size: 8.6pt)
  txt(600, 44, [平均地表温度变化，相对于 1961—1990 年平均], size: 8.6pt)

  // 高噪声曲线：多频率确定性叠加，模拟代用指标重建的高频变率
  let pts = ()
  for yr in range(0, 2001) {
    let v = interp(bg, yr)
    v += 0.32 * calc.sin(yr * 0.19 + 1) * calc.sin(yr * 0.071 + 0.4) + 0.30 * calc.sin(yr * 0.43 + 2.2) + 0.22 * calc.sin(yr * 0.97 + 0.3) + 0.18 * calc.sin(yr * 1.9 + 1.4)
    v = calc.max(-2.3, calc.min(1.3, v))
    pts.push((X(yr), Y(v)))
  }
  pl(pts, stroke: st(ink, 0.85pt))

  // 中世纪气候异常（红虚线双向箭头，y≈-1.85）
  ln((X(900), Y(-1.85)), (X(1200), Y(-1.85)), stroke: st(c-red, 1.3pt, dash: "dashed"))
  pl(((X(900) + 12, Y(-1.85)), (X(900) + 2, Y(-1.85) - 8), (X(900) + 2, Y(-1.85) + 8)), fill: c-red, stroke: none, close: true)
  pl(((X(1200) - 12, Y(-1.85)), (X(1200) - 2, Y(-1.85) - 8), (X(1200) - 2, Y(-1.85) + 8)), fill: c-red, stroke: none, close: true)
  txt(X(1000), Y(-2.12), [近似中世纪], size: 8.4pt)
  txt(X(1000), Y(-2.28), [气候异常], size: 8.4pt)

  // 小冰期（蓝虚线双向箭头，y≈0.55）
  ln((X(1600), Y(0.55)), (X(1850), Y(0.55)), stroke: st(c-blue, 1.3pt, dash: "dashed"))
  pl(((X(1600) + 12, Y(0.55)), (X(1600) + 2, Y(0.55) - 8), (X(1600) + 2, Y(0.55) + 8)), fill: c-blue, stroke: none, close: true)
  pl(((X(1850) - 12, Y(0.55)), (X(1850) - 2, Y(0.55) - 8), (X(1850) - 2, Y(0.55) + 8)), fill: c-blue, stroke: none, close: true)
  txt(X(1725), Y(0.98), [近似], size: 8.4pt)
  txt(X(1725), Y(0.80), [小冰期], size: 8.4pt)
  txt(X(1725), Y(0.64), [（部分作者）], size: 7.6pt)
})
