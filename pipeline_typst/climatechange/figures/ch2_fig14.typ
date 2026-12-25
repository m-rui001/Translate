// =====================================================================
// 图 2-14 —— 1750–2021 年自然与人为有效辐射强迫（ERF）变化
// 原图：figures/ch2_fig14.png（1200×1008）
// 主图：CO₂、CH₄、N₂O、臭氧、卤代气体、气溶胶、火山、太阳与总强迫；
// 右下插图：人为有效辐射强迫的变化速率（每十年，W/m²）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 1008
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let c-co2 = rgb("#6a3d8f")
#let c-ch4 = rgb("#a05a2c")
#let c-n2o = rgb("#1a8a7a")
#let c-o3 = rgb("#d4b02c")
#let c-halo = rgb("#2c5fa8")
#let c-aer = rgb("#666666")
#let c-oth = rgb("#8fbf6a")
#let c-vol = rgb("#1f5a3a")
#let c-sol = rgb("#c8a94a")
#let axisgray = rgb("#555555")

// 主图坐标
#let X(yr) = 102 + (yr - 1750) * (1042 - 102) / (2025 - 1750)
#let Y(v) = 895 - (v + 5) * (895 - 30) / 8.0

// 由关键点线性插值生成序列
#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}
// 序列转像素点
#let seq(pts, step: 2) = {
  let out = ()
  let a = pts.at(0).at(0)
  let b = pts.at(pts.len() - 1).at(0)
  let n = int((b - a) / step)
  for i in range(n + 1) {
    let yr = a + i * step
    out.push((X(yr), Y(interp(pts, yr))))
  }
  out
}

// 各类强迫控制点（1750–2024，W/m²）
#let co2 = ((1750, 0), (1850, 0.02), (1900, 0.06), (1950, 0.15), (1960, 0.25), (1970, 0.42), (1980, 0.70), (1990, 1.00), (2000, 1.38), (2010, 1.75), (2020, 2.08), (2024, 2.22))
#let ch4 = ((1750, 0), (1850, 0.02), (1900, 0.07), (1950, 0.16), (1970, 0.27), (1990, 0.40), (2005, 0.47), (2020, 0.53), (2024, 0.55))
#let n2o = ((1750, 0), (1850, 0.006), (1900, 0.012), (1950, 0.03), (1970, 0.07), (1990, 0.12), (2010, 0.17), (2024, 0.20))
#let o3 = ((1750, 0), (1850, 0.01), (1900, 0.02), (1950, 0.12), (1980, 0.28), (2000, 0.38), (2024, 0.47))
#let halo = ((1750, 0), (1850, 0), (1900, 0.008), (1930, 0.03), (1950, 0.09), (1970, 0.23), (1990, 0.37), (2000, 0.39), (2010, 0.41), (2024, 0.42))
#let oth = ((1750, 0), (1850, 0), (1900, 0.01), (1950, 0.02), (1980, 0.03), (2000, 0.04), (2024, 0.06))
#let sol = ((1750, 0), (1800, 0.02), (1850, 0.02), (1900, 0.03), (1950, 0.08), (1960, 0.10), (1970, 0.10), (1980, 0.09), (1990, 0.11), (2000, 0.12), (2010, 0.11), (2020, 0.10), (2024, 0.10))
// 人为气溶胶（负强迫）及不确定性上下界
#let aer = ((1750, 0), (1850, -0.02), (1900, -0.08), (1930, -0.16), (1950, -0.35), (1970, -0.68), (1990, -0.98), (2000, -1.12), (2010, -1.24), (2020, -1.32), (2024, -1.36))
#let aer-hi = ((1750, 0), (1850, 0.02), (1900, 0.05), (1930, 0.10), (1950, 0.10), (1970, 0.05), (1990, -0.1), (2000, -0.25), (2010, -0.35), (2020, -0.45), (2024, -0.55))
#let aer-lo = ((1750, 0), (1850, -0.05), (1900, -0.2), (1930, -0.35), (1950, -0.6), (1970, -1.1), (1990, -1.6), (2000, -1.9), (2010, -2.15), (2020, -2.35), (2024, -2.5))
// 总人为强迫（不含火山、太阳）
#let tot-at(yr) = interp(co2, yr) + interp(ch4, yr) + interp(n2o, yr) + interp(o3, yr) + interp(halo, yr) + interp(oth, yr) + interp(aer, yr)

// 火山喷发脉冲：年份 → (振幅, 宽度)
#let volc = ((1783, -1.0, 2), (1809, -0.8, 2), (1815, -1.6, 3), (1835, -0.9, 2), (1883, -1.1, 2), (1902, -0.5, 1), (1963, -0.7, 1.5), (1982, -0.8, 1.5), (1991, -1.0, 2))
// 火山强迫：指数衰减脉冲
#let volc-val(yr) = {
  let v = 0.0
  for p in volc {
    if yr >= p.at(0) { v += p.at(1) * calc.exp(-(yr - p.at(0)) / p.at(2)) }
  }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主图坐标轴
  ln((102, 30), (102, 895), stroke: st(axisgray, 1.0pt))
  ln((102, 895), (1042, 895), stroke: st(axisgray, 1.0pt))
  // 纵轴刻度 -5..3
  for v in range(-5, 4, step: 1) {
    if v != 0 { ln((102, Y(v)), (95, Y(v)), stroke: st(axisgray, 0.8pt)) }
    if v != 0 { txt(88, Y(v), str(v), size: 7.4pt, anchor: "east") }
  }
  for v in range(-4, 4, step: 1) {
    if v != 0 and v != 2 and v != -2 and v != -4 {
      ln((102, Y(v)), (99, Y(v)), stroke: st(axisgray, 0.5pt))
    }
  }
  // 更细的 0.5 刻度
  for i in range(-9, 7) {
    let v = i * 0.5
    if v != 0 and calc.rem(i, 2) != 0 { ln((102, Y(v)), (97, Y(v)), stroke: st(axisgray, 0.5pt)) }
  }
  // 横轴刻度：1750 起每 50 年主刻度，每 10 年小刻度
  for yr in range(1750, 2025, step: 10) {
    let hl = if calc.rem(yr - 1750, 50) == 0 { 10 } else { 5 }
    ln((X(yr), 895), (X(yr), 895 + hl), stroke: st(axisgray, 0.7pt))
    if calc.rem(yr - 1750, 50) == 0 { txt(X(yr), 922, str(yr), size: 7.4pt) }
  }
  txt(52, 460, [W m⁻²], size: 8.0pt, angle: 90deg)
  txt(560, 30, [有效辐射强迫（ERF）变化], size: 9.0pt)

  // 气溶胶不确定性灰带
  let a-hi = seq(aer-hi, step: 5)
  let a-lo = seq(aer-lo, step: 5).rev()
  pl(a-hi + a-lo, fill: rgb("#d6d6d6"), stroke: none, close: true)
  // 气溶胶主曲线（深灰粗线）
  pl(seq(aer, step: 2), stroke: st(c-aer, 2.4pt))

  // 各强迫曲线
  pl(seq(co2, step: 2), stroke: st(c-co2, 2.0pt))
  pl(seq(halo, step: 2), stroke: st(c-halo, 1.4pt))
  pl(seq(ch4, step: 2), stroke: st(c-ch4, 1.4pt))
  pl(seq(n2o, step: 2), stroke: st(c-n2o, 1.4pt))
  pl(seq(o3, step: 2), stroke: st(c-o3, 1.4pt))
  pl(seq(oth, step: 2), stroke: st(c-oth, 1.4pt))
  pl(seq(sol, step: 2), stroke: st(c-sol, 1.4pt))

  // 火山强迫脉冲：快速下探后指数恢复
  let vpts = ()
  for yr in range(1750, 2024, step: 1) {
    let v = volc-val(yr)
    vpts.push((X(yr), Y(v)))
  }
  pl(vpts, stroke: st(c-vol, 1.6pt))

  // 总强迫 = 人为 + 太阳 + 火山（1750–2022）
  let tpts = ()
  for yr in range(1750, 2023, step: 1) {
    let v = tot-at(yr) + interp(sol, yr) + 2.6 * volc-val(yr)
    tpts.push((X(yr), Y(v)))
  }
  pl(tpts, stroke: st(ink, 1.6pt))

  // 总强迫不确定性淡紫带（仅近几十年渐宽）
  let t-hi = ((1750, 0.1), (1850, 0.15), (1900, 0.2), (1950, 0.25), (1970, 0.35), (1990, 0.5), (2000, 0.7), (2010, 0.9), (2020, 1.15), (2024, 1.25))
  let t-lo = ((1750, -0.1), (1850, -0.15), (1900, -0.2), (1950, -0.25), (1970, -0.3), (1990, -0.45), (2000, -0.55), (2010, -0.65), (2020, -0.75), (2024, -0.8))
  // 以总人为强迫为中线绘制淡紫带（只覆盖 1850 年以后）
  let hi = ()
  let lo = ()
  for yr in range(1950, 2023, step: 2) {
    let c = interp(co2, yr)
    let w = 0.05 + (yr - 1950) * 0.008
    hi.push((X(yr), Y(c + w)))
    lo.push((X(yr), Y(c - w)))
  }
  pl(hi + lo.rev(), fill: rgb("#b58cc4").transparentize(40%), stroke: none, close: true)

  // 图例文字（左上，两列）
  txt(102, 96, [二氧化碳（CO₂）], size: 7.4pt, fill: c-co2, anchor: "west")
  txt(102, 124, [甲烷（CH₄）], size: 7.4pt, fill: c-ch4, anchor: "west")
  txt(102, 152, [一氧化二氮（N₂O）], size: 7.4pt, fill: c-n2o, anchor: "west")
  txt(102, 180, [臭氧（O₃）], size: 7.4pt, fill: c-o3, anchor: "west")
  txt(102, 208, [卤代气体], size: 7.4pt, fill: c-halo, anchor: "west")
  txt(358, 96, [对流层气溶胶], size: 7.4pt, fill: c-aer, anchor: "west")
  txt(358, 124, [其他人为], size: 7.4pt, fill: c-oth, anchor: "west")
  txt(358, 152, [火山], size: 7.4pt, fill: c-vol, anchor: "west")
  txt(358, 180, [太阳], size: 7.4pt, fill: c-sol, anchor: "west")
  txt(358, 208, [总计], size: 7.4pt, fill: ink, anchor: "west")

  // 右下插图：人为 ERF 变化速率
  let ix0 = 460
  let ix1 = 1085
  let iy0 = 500
  let iy1 = 895
  ln((ix0, iy1), (ix0, iy0), stroke: st(axisgray, 0.8pt))
  ln((ix0, iy1), (ix1, iy1), stroke: st(axisgray, 0.8pt))
  txt(475, iy0 + 10, [人为 ERF 的变化率], size: 8.0pt, anchor: "west")
  // 右轴刻度 0.0–0.5
  for i in range(0, 6) {
    let y = iy1 - i * (iy1 - iy0 - 20) / 5.0
    ln((ix1, y), (ix1 + 8, y), stroke: st(axisgray, 0.6pt))
    txt(ix1 + 14, y, str(calc.round(i * 0.1, digits: 1)), size: 6.6pt, anchor: "west")
  }
  txt(ix1 + 44, (iy0 + iy1) / 2, [W·m⁻²/十年], size: 7.0pt, angle: 90deg)
  // 散点（每十年一个，约 1860–2010）
  let decade = (1860, 1870, 1880, 1890, 1900, 1910, 1920, 1930, 1940, 1950, 1960, 1970, 1980, 1990, 2000, 2010)
  let rate = (0.06, 0.055, 0.05, 0.04, 0.05, 0.07, 0.085, 0.10, 0.055, 0.035, 0.035, 0.06, 0.20, 0.46, 0.46, 0.51)
  for i in range(decade.len()) {
    let x = ix0 + 50 + i * (ix1 - ix0 - 90) / 15.0
    let y = iy1 - rate.at(i) * (iy1 - iy0 - 20) / 0.5
    circle(x, y, 7.5, fill: ink)
  }
})
