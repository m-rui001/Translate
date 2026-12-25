// =====================================================================
// 图 3-9 —— 北半球基于代用指标的温度重建（公元 500–2000）
// 原图：figures/ch3_fig9.png（1200×537）
// 黑色折线为年平均温度距平（相对 1961–1990）；
// 蓝色双向虚线箭头标出部分作者所称的“小冰期”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 537
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.07cm, height: 8.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")

#let X(yr) = 62 + (yr - 500) * (1150 - 62) / 1600.0
#let Y(v) = 252 - v * (252 - 14) / 0.8
#let c-blue = rgb("#1f6fb5")

// 长期背景趋势（500–2000）控制点
#let bg = ((500, 0.05), (600, 0.14), (700, 0.05), (800, 0.04), (900, 0.10), (950, 0.08), (1050, 0.05), (1150, -0.10), (1250, -0.14), (1350, -0.30), (1450, -0.38), (1550, -0.44), (1650, -0.55), (1750, -0.40), (1850, -0.30), (1900, -0.42), (1950, -0.10), (2000, 0.64))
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
  for i in range(-8, 9) {
    let v = i * 0.1
    if i != 0 { ln((62, Y(v)), (1150, Y(v)), stroke: st(rgb("#dcdcdc"), 0.5pt)) }
    if calc.rem(i, 2) == 0 { txt(52, Y(v), if v == 0.0 { "0.00" } else if v > 0 { str(calc.round(v, digits: 2)) } else { "-" + str(calc.round(-v, digits: 2)) }, size: 7.2pt, anchor: "east") }
  }
  ln((62, 14), (62, 496), stroke: st(luma(90), 0.7pt))
  ln((62, 496), (1150, 496), stroke: st(luma(90), 0.7pt))
  for yr in range(500, 2001, step: 100) {
    ln((X(yr), 496), (X(yr), 504), stroke: st(luma(110), 0.5pt))
    txt(X(yr), 520, str(yr), size: 7.2pt)
  }
  txt(34, 250, [年均温（MAT）变化（°C）], size: 7.8pt, angle: 90deg)
  txt(600, 534, [年份], size: 7.8pt)

  // 标题
  txt(600, 30, [北半球古温度代用指标重建：], size: 8.6pt)
  txt(600, 58, [年均温（MAT）变化，相对于 1961—1990 年平均], size: 8.6pt)

  // 曲线：长期背景 + 多尺度波动 + 若干极端冷/暖事件
  let pts = ()
  for yr in range(500, 2001) {
    let v = interp(bg, yr)
    v += 0.07 * calc.sin(yr * 0.115) + 0.055 * calc.sin(yr * 0.23 + 1.1) + 0.045 * calc.sin(yr * 0.47 + 2.2) + 0.03 * calc.sin(yr * 0.93 + 0.3)
    // 局部冷事件（火山/年代际）
    for d in ((536, -0.12), (660, -0.2), (940, -0.2), (1258, -0.25), (1330, -0.22), (1450, -0.18), (1600, -0.2), (1650, -0.22), (1815, -0.22), (1883, -0.2)) {
      v += d.at(1) * calc.exp(-0.5 * calc.pow((yr - d.at(0)) / 18, 2))
    }
    // 中世纪暖期与近代变暖
    v += 0.14 * calc.exp(-0.5 * calc.pow((yr - 980) / 110, 2))
    if yr > 1900 { v += 0.55 * calc.pow((yr - 1900) / 100, 2.4) }
    pts.push((X(yr), Y(v)))
  }
  pl(pts, stroke: st(ink, 1.2pt))

  // 小冰期标注与蓝色双向箭头
  ln((X(1400), Y(0.0)), (X(1850), Y(0.0)), stroke: st(c-blue, 1.3pt, dash: "dashed"))
  pl(((X(1400) + 12, Y(0.0)), (X(1400) + 2, Y(0.0) - 8), (X(1400) + 2, Y(0.0) + 8)), fill: c-blue, stroke: none, close: true)
  pl(((X(1850) - 12, Y(0.0)), (X(1850) - 2, Y(0.0) - 8), (X(1850) - 2, Y(0.0) + 8)), fill: c-blue, stroke: none, close: true)
  txt(X(1625), Y(0.36), [近似], size: 8.4pt, fill: c-blue, weight: "bold")
  txt(X(1625), Y(0.25), [小冰期], size: 8.4pt, fill: c-blue, weight: "bold")
  txt(X(1625), Y(0.14), [（部分作者）], size: 7.6pt, fill: c-blue)
})
