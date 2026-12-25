// =====================================================================
// 图 10-19 —— 1950–2100 年北极 9 月海冰范围观测与预估
// 原图：figures/ch10_fig19.png（886×609）
// 黑线+灰带：历史观测与范围；彩线与色带：五条 SSP 预估路径；
// 水平虚线：1.0 百万 km²（“Practically sea ice free”）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 609
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 13.10cm, height: 8.66cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let X(yr) = 62 + (yr - 1950) * (700 - 62) / 150.0
#let Y(v) = 520 - v * (520 - 25) / 10.0

#let c-cyan = rgb("#2c9ab8")
#let c-dblue = rgb("#2c3f68")
#let c-orange = rgb("#e08a2a")
#let c-red = rgb("#d9302a")
#let c-dred = rgb("#8a1a1a")

#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}

// 灰色阴影条带（预估发散较大的时段）
#let bands = ((2030, 2045), (2050, 2065), (2080, 2100))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰色竖带
  for b in bands {
    rect(X(b.at(0)), 25, X(b.at(1)), 520, fill: rgb("#c8c8c8").transparentize(45%), stroke: none)
  }

  // 坐标轴
  ln((62, 25), (62, 520), stroke: st(ink, 1.0pt))
  ln((62, 520), (700, 520), stroke: st(ink, 1.0pt))
  for v in range(0, 11, step: 2) {
    ln((62, Y(v)), (52, Y(v)), stroke: st(ink, 0.9pt))
    txt(44, Y(v), str(v), size: 9.0pt, anchor: "east")
  }
  txt(22, 280, [百万平方公里], size: 10pt, angle: 90deg)
  for yr in (1950, 2000, 2050, 2100) {
    ln((X(yr), 520), (X(yr), 530), stroke: st(ink, 0.9pt))
    txt(X(yr), 548, str(yr), size: 9.4pt)
  }
  // 小刻度
  for yr in range(1950, 2101, step: 10) {
    if yr not in (1950, 2000, 2050, 2100) {
      ln((X(yr), 520), (X(yr), 526), stroke: st(ink, 0.7pt))
    }
  }

  // 历史灰带（1900–2015 观测不确定性）
  let hist-hi = ((1950, 9.5), (1960, 9.2), (1970, 8.8), (1980, 9.0), (1990, 8.4), (2000, 7.6), (2010, 6.0), (2015, 5.6))
  let hist-lo = ((1950, 4.2), (1960, 4.6), (1970, 4.4), (1980, 4.8), (1990, 4.6), (2000, 4.4), (2010, 3.8), (2015, 3.2))
  let hh = ()
  let hl = ()
  for yr in range(1950, 2016, step: 2) {
    hh.push((X(yr), Y(interp(hist-hi, yr) + 0.3 * calc.sin(yr * 2.1))))
    hl.push((X(yr), Y(interp(hist-lo, yr) + 0.3 * calc.sin(yr * 1.7))))
  }
  pl(hh + hl.rev(), fill: rgb("#bdbdbd"), stroke: none, close: true)

  // 历史黑线（1950–2020）
  let hist = ((1950, 6.25), (1955, 6.2), (1960, 6.4), (1963, 6.7), (1968, 6.6), (1972, 6.3), (1976, 6.5), (1980, 6.1), (1984, 5.9), (1988, 6.2), (1990, 5.6), (1994, 5.8), (1998, 4.9), (2002, 4.6), (2006, 4.4), (2008, 4.0), (2010, 4.1), (2012, 3.6), (2015, 3.4), (2018, 3.2), (2020, 3.0))
  pl(hist.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 1.8pt))

  // 情景路径（2015 起）
  let ssp = (
    ("1.9", c-cyan, ((2015, 3.8), (2025, 2.8), (2035, 2.1), (2045, 1.7), (2055, 1.6), (2065, 1.9), (2075, 2.0), (2085, 2.2), (2095, 2.4), (2100, 2.2))),
    ("2.6", c-dblue, ((2015, 3.8), (2025, 2.6), (2035, 1.9), (2045, 1.5), (2055, 1.5), (2065, 1.8), (2075, 2.0), (2085, 1.9), (2095, 1.9), (2100, 1.8))),
    ("4.5", c-orange, ((2015, 3.8), (2025, 2.5), (2035, 1.8), (2045, 1.4), (2055, 1.2), (2065, 1.0), (2075, 0.9), (2085, 0.8), (2095, 0.8), (2100, 0.8))),
    ("7.0", c-red, ((2015, 3.8), (2025, 2.5), (2035, 1.7), (2045, 1.3), (2055, 1.0), (2065, 0.8), (2075, 0.7), (2085, 0.6), (2095, 0.5), (2100, 0.5))),
    ("8.5", c-dred, ((2015, 3.8), (2025, 2.4), (2035, 1.6), (2045, 1.1), (2055, 0.8), (2065, 0.6), (2075, 0.45), (2085, 0.35), (2095, 0.3), (2100, 0.25))),
  )
  for s in ssp {
    let name = s.at(0)
    let col = s.at(1)
    let ctrl = s.at(2)
    // 色带（±0.55，随年份略增）
    let hi = ()
    let lo = ()
    for i in range(0, 171) {
      let yr = 2015 + i * 0.5
      let v = interp(ctrl, yr)
      let w = 0.25 + 0.35 * calc.abs(calc.sin(yr * 0.7))
      hi.push((X(yr), Y(v + w)))
      lo.push((X(yr), Y(calc.max(0, v - w))))
    }
    pl(hi + lo.rev(), fill: col.transparentize(65%), stroke: none, close: true)
  }
  for s in ssp {
    let col = s.at(1)
    let ctrl = s.at(2)
    let pts = ()
    for i in range(0, 171) {
      let yr = 2015 + i * 0.5
      let v = interp(ctrl, yr) + 0.08 * calc.sin(yr * 2.3)
      pts.push((X(yr), Y(calc.max(0.05, v))))
    }
    pl(pts, stroke: st(col, 1.3pt))
  }
  // 历史延续至 2020（黑线终点）
  // 1.0 水平虚线
  draw.line(P(62, Y(1.0)), P(700, Y(1.0)), stroke: st(ink, 1.2pt, dash: "dashed"))
  txt(100, Y(1.0) - 14, [实际无海冰], size: 11pt)

  // 顶部模式数量（彩色数字）
  let nums = (("36", ink), ("9", c-cyan), ("21", c-dblue), ("24", c-orange), ("19", c-red), ("22", c-dred))
  for i in range(nums.len()) {
    txt(100 + i * 30, 32, nums.at(i).at(0), size: 10pt, fill: nums.at(i).at(1))
  }

  // 右侧图例
  txt(720, 400, [历史], size: 9.4pt, anchor: "west")
  let leg = (("SSP1-1.9", c-cyan), ("SSP1-2.6", c-dblue), ("SSP2-4.5", c-orange), ("SSP3-7.0", c-red), ("SSP5-8.5", c-dred))
  for i in range(leg.len()) {
    txt(720, 425 + i * 26, leg.at(i).at(0), size: 9.4pt, fill: leg.at(i).at(1), anchor: "west")
  }
})
