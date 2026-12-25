// =====================================================================
// 图 10-9 —— 观测升温与气候模式模拟（1850–2020）
// 原图：figures/ch10_fig9.png（886×670）
// 黑线：观测温度距平；棕线 + 浅棕带：模拟（人为+自然）；
// 青线 + 浅青带：仅自然强迫模拟（太阳+火山）。相对 1850–1900 平均。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 670
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh", region: "cn")

#let c-tan = rgb("#c9a27a")
#let c-teal = rgb("#5fa89a")

#let X(yr) = 76 + (yr - 1850) * (760 - 76) / 170.0
#let Y(v) = 630 - (v + 0.5) * (630 - 36) / 2.5

#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}

#let observed = ((1850, -0.08), (1860, -0.12), (1870, -0.05), (1880, -0.12), (1890, -0.28), (1900, -0.05), (1910, -0.35), (1920, -0.05), (1930, 0.0), (1940, 0.15), (1950, 0.0), (1960, 0.05), (1970, 0.05), (1980, 0.28), (1990, 0.35), (2000, 0.62), (2010, 0.82), (2015, 0.92), (2020, 1.12))
#let human = ((1850, -0.05), (1900, 0.0), (1950, 0.12), (1970, 0.22), (1980, 0.35), (1990, 0.48), (2000, 0.66), (2010, 0.88), (2020, 1.08))
#let natural = ((1850, 0.0), (1900, 0.02), (1950, 0.05), (1970, 0.08), (1990, 0.12), (2010, 0.18), (2020, 0.24))

// 模拟曲线（确定性年际涨落）
#let sim(ctrl, seed, amp) = {
  let pts = ()
  for yr in range(1850, 2021) {
    let v = interp(ctrl, yr) + amp * (0.6 * calc.sin(yr * 1.7 + seed) + 0.4 * calc.sin(yr * 3.1 + seed * 2)) + 0.05 * calc.sin(yr * 0.5)
    pts.push((yr, v))
  }
  pts
}
#let obs-sim = sim(observed, 0.4, 0.12)
#let hum-sim = sim(human, 1.3, 0.05)
#let nat-sim = sim(natural, 2.1, 0.09)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 背景与水平网格
  rect(76, 36, 760, 630, fill: rgb("#f2f2f2"), stroke: none)
  for v in (-0.5, 0.0, 0.5, 1.0, 1.5, 2.0) {
    ln((76, Y(v)), (760, Y(v)), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(66, Y(v), if v == 0.0 { "0.0" } else { str(calc.round(v, digits: 1)) }, size: 9.4pt, anchor: "east")
  }
  txt(28, 30, [°C], size: 10pt)
  ln((76, 36), (760, 36), stroke: st(luma(120), 0.8pt))
  ln((76, 630), (760, 630), stroke: st(ink, 1.4pt))
  ln((76, 36), (76, 630), stroke: st(luma(120), 0.8pt))

  // 水平时间刻度（每 10 年小刻度、每 50 年标签、2020 单独）
  for yr in range(1850, 2021, step: 10) {
    ln((X(yr), 630), (X(yr), 620), stroke: st(ink, 0.9pt))
  }
  for yr in (1850, 1900, 1950, 2000, 2020) {
    ln((X(yr), 630), (X(yr), 614), stroke: st(ink, 1.4pt))
    txt(X(yr), 654, str(yr), size: 11pt)
  }

  // 浅棕模拟带与浅青自然带
  let hum-band = ()
  let hum-band2 = ()
  let nat-band = ()
  let nat-band2 = ()
  for p in hum-sim {
    let w = 0.10 + 0.20 * calc.max(0, (p.at(0) - 1900) / 120.0)
    hum-band.push((X(p.at(0)), Y(p.at(1) + w)))
    hum-band2.push((X(p.at(0)), Y(p.at(1) - w)))
  }
  for p in nat-sim {
    let w = 0.22 + 0.06 * calc.sin(p.at(0) * 0.37)
    nat-band.push((X(p.at(0)), Y(p.at(1) + w)))
    nat-band2.push((X(p.at(0)), Y(p.at(1) - w)))
  }
  pl(nat-band + nat-band2.rev(), fill: rgb("#9fd0c4").transparentize(25%), stroke: none, close: true)
  pl(hum-band + hum-band2.rev(), fill: rgb("#e0c09a").transparentize(10%), stroke: none, close: true)

  // 模拟曲线
  pl(nat-sim.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-teal, 1.8pt))
  pl(hum-sim.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-tan, 2.0pt))
  pl(hum-sim.map(p => (X(p.at(0)), Y(p.at(1) + 0.02))), stroke: st(luma(140), 0.6pt))

  // 观测曲线
  pl(obs-sim.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 2.0pt))

  // 右侧图例文字
  txt(770, 128, [观测值], size: 12pt, weight: "bold")
  txt(770, 165, [模拟值], size: 11pt, weight: "bold", fill: rgb("#7a5a3a"))
  txt(770, 190, [人类与], size: 11pt, weight: "bold", fill: rgb("#7a5a3a"))
  txt(770, 215, [自然], size: 11pt, weight: "bold", fill: rgb("#7a5a3a"))
  txt(770, 292, [模拟值], size: 11pt, weight: "bold", fill: rgb("#2f7a70"))
  txt(770, 317, [仅自然], size: 11pt, weight: "bold", fill: rgb("#2f7a70"))
  txt(770, 342, [（太阳与], size: 11pt, weight: "bold", fill: rgb("#2f7a70"))
  txt(770, 367, [火山）], size: 11pt, weight: "bold", fill: rgb("#2f7a70"))
})
