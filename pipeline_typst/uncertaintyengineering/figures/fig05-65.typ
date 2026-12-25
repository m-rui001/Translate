// =====================================================================
// 图 5.65 —— 支座反力随时间变化：被动(passive) 与 半主动(semi-active)
// 原图：figures/fig05-65.png（481×397）
// 说明：黑线=passive；灰线（含浅灰带）=semi-active；右侧 24% 双箭头
//       标出两条稳态水平之间的差值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 481
#let H = 397
#let wcm = 12.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 时间 0..2 → x 60..440；力 0..40 → y 320..40
#let X(t) = 60 + t / 2 * 380
#let Y(f) = 320 - f / 40 * 280
#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      return a.at(1) + (x - a.at(0)) / (b.at(0) - a.at(0)) * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}
#let curve(tab, t: 1pt, paint: black, n: 1600) = {
  let pts = ()
  for i in range(n) {
    let tt = i / (n - 1) * 2
    pts.push(P(X(tt), Y(interp(tt, tab))))
  }
  draw.line(..pts, stroke: st(t, paint))
}
// 带填充带：均值曲线 + 半宽
#let band(tab, hw, fill) = {
  let up = ()
  let dn = ()
  for i in range(0, 800) {
    let tt = i / 799 * 2
    let v = interp(tt, tab)
    up.push(P(X(tt), Y(v + hw.at(tt))))
    dn.push(P(X(tt), Y(v - hw.at(tt))))
  }
  let pts = up + dn.rev()
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

#let passive = ((0, 0.0), (0.03, -1.0), (0.05, 2.0), (0.065, 10.0), (0.08, 2.5), (0.095, 16.5),
  (0.11, 1.0), (0.125, 20.0), (0.14, 4.0), (0.155, 24.0), (0.17, 6.5), (0.185, 18.0),
  (0.20, 9.0), (0.215, 16.5), (0.23, 11.0), (0.245, 16.0), (0.26, 12.0), (0.28, 16.5),
  (0.30, 13.5), (0.33, 16.0), (0.36, 14.0), (0.40, 13.5), (0.44, 11.5), (0.48, 7.5),
  (0.52, 4.0), (0.56, 5.0), (0.60, 10.0), (0.64, 16.0), (0.67, 18.5), (0.70, 18.0),
  (0.74, 15.0), (0.78, 12.0), (0.82, 8.0), (0.86, 6.0), (0.90, 7.0), (0.94, 11.0),
  (0.98, 14.0), (1.02, 15.0), (1.06, 14.0), (1.12, 11.5), (1.20, 10.2), (1.28, 9.8),
  (1.34, 11.0), (1.42, 12.5), (1.50, 13.0), (1.60, 12.5), (1.70, 10.0), (1.80, 8.5),
  (1.90, 8.0), (2.0, 8.0))
#let semi = ((0, 0.0), (0.03, 0.0), (0.05, 2.5), (0.065, 14.0), (0.08, 22.0), (0.095, 26.0),
  (0.11, 29.0), (0.12, 34.0), (0.13, 35.0), (0.145, 25.0), (0.16, 21.0), (0.18, 28.0),
  (0.20, 24.0), (0.22, 19.0), (0.24, 20.0), (0.26, 12.0), (0.28, 8.5), (0.30, 9.0),
  (0.33, 15.0), (0.36, 13.0), (0.40, 13.5), (0.45, 13.0), (0.48, 14.5), (0.50, 14.0),
  (0.55, 15.5), (0.60, 17.0), (0.65, 18.8), (0.68, 17.5), (0.72, 15.0), (0.76, 11.5),
  (0.80, 9.0), (0.85, 8.3), (0.90, 8.2), (0.94, 9.7), (0.98, 10.5), (1.02, 12.5),
  (1.06, 14.5), (1.10, 15.0), (1.18, 15.0), (1.28, 15.4), (1.40, 15.4), (1.55, 15.6),
  (1.70, 15.5), (1.85, 15.5), (2.0, 15.5))
#let semi-lo = ((0, 0.0), (0.05, 2.0), (0.08, 9.0), (0.11, 15.0), (0.13, 22.0), (0.16, 13.0),
  (0.19, 16.0), (0.22, 10.0), (0.26, 6.5), (0.30, 7.0), (0.35, 11.0), (0.40, 12.5),
  (0.45, 12.0), (0.50, 13.0), (0.55, 14.5), (0.60, 16.0), (0.65, 17.5), (0.70, 15.5),
  (0.75, 11.0), (0.80, 8.5), (0.90, 7.8), (0.98, 9.0), (1.05, 12.0), (1.10, 13.5),
  (1.20, 14.4), (1.40, 14.6), (1.60, 14.8), (1.80, 14.8), (2.0, 14.8))
// 半带宽函数（在峰值处加宽）
#let hw(tt) = 0.4 + 4.5 * calc.exp(-((tt - 0.12) / 0.08) * ((tt - 0.12) / 0.08)) + 1.6 * calc.exp(-((tt - 0.66) / 0.09) * ((tt - 0.66) / 0.09)) + 1.2 * calc.exp(-((tt - 0.98) / 0.08) * ((tt - 0.98) / 0.08)) + 0.5 * calc.exp(-((tt - 0.40) / 0.12) * ((tt - 0.40) / 0.12))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(60, 320), P(452, 320), stroke: st(1pt, black))
  draw.line(P(60, 320), P(60, 32), stroke: st(1pt, black))
  for f in (0, 10, 20, 30, 40) {
    draw.line(P(60, Y(f)), P(53, Y(f)), stroke: st(0.9pt, black))
    txt(42, Y(f), str(f), size: 13pt)
  }
  for t in (0, 0.5, 1.0, 1.5, 2.0) {
    draw.line(P(X(t), 320), P(X(t), 327), stroke: st(0.9pt, black))
    txt(X(t), 338, if t == 0 { "0" } else if t == 2.0 { "2" } else { str(t) }, size: 13pt)
  }
  draw.content(P(20, 180), text(size: 14.5pt, rotate(-90deg, reflow: true)[支座反力（N）]),
    anchor: "center", padding: 0pt)
  draw.content(P(258, 376), text(size: 14.5pt, style: "italic")[时间 $t$（s）], anchor: "center", padding: 0pt)

  // 灰色带（半主动）与黑线带（被动）
  let hw-arr = ()
  let pts-up = ()
  let pts-dn = ()
  for i in range(0, 800) {
    let tt = i / 799 * 2
    let v = interp(tt, semi)
    let h = hw(tt)
    pts-up.push(P(X(tt), Y(v + h)))
    pts-dn.push(P(X(tt), Y(v - h)))
  }
  let bandpts = pts-up + pts-dn.rev()
  draw.line(..bandpts, close: true, fill: rgb("#c8c8c8"), stroke: none)

  // 黑色被动曲线（外加浅灰窄带）
  let hp(tt) = 0.5 + 2.2 * calc.exp(-((tt - 0.15) / 0.07) * ((tt - 0.15) / 0.07)) + 1.2 * calc.exp(-((tt - 0.68) / 0.08) * ((tt - 0.68) / 0.08)) + 0.9 * calc.exp(-((tt - 0.99) / 0.08) * ((tt - 0.99) / 0.08))
  let p-up = ()
  let p-dn = ()
  for i in range(0, 800) {
    let tt = i / 799 * 2
    let v = interp(tt, passive)
    let h = hp(tt)
    p-up.push(P(X(tt), Y(v + h)))
    p-dn.push(P(X(tt), Y(v - h)))
  }
  let pband = p-up + p-dn.rev()
  draw.line(..pband, close: true, fill: rgb("#d8d8d8"), stroke: none)

  // 下方第二条灰带（低稳态 ~8.8）
  let lo-up = ()
  let lo-dn = ()
  for i in range(0, 800) {
    let tt = i / 799 * 2
    let v = interp(tt, semi-lo)
    lo-up.push(P(X(tt), Y(v + 0.5)))
    lo-dn.push(P(X(tt), Y(v - 0.7)))
  }
  let loband = lo-up + lo-dn.rev()
  draw.line(..loband, close: true, fill: rgb("#c8c8c8"), stroke: none)

  // 曲线
  curve(passive, t: 1.1pt, paint: black)
  curve(semi, t: 0.9pt, paint: rgb("#9a9a9a"))
  curve(semi-lo, t: 0.7pt, paint: rgb("#a8a8a8"))

  // 标签：passive
  draw.content(P(240, 108), text(size: 14.5pt, style: "italic")[被动], anchor: "center", padding: 0pt)
  draw.line(P(256, 116), P(226, 236), stroke: st(0.9pt, black))
  // 标签：semi-active（两条引线）
  draw.content(P(380, 108), text(size: 14.5pt, style: "italic")[半主动], anchor: "center", padding: 0pt)
  draw.line(P(360, 116), P(354, 264), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.line(P(392, 116), P(396, 214), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.5))

  // 24% 双箭头（半主动低稳态 13.2 → 被动稳态 10.3 附近；原图在 t≈1.7 处）
  let xa = X(1.72)
  draw.line(P(xa, Y(13.3)), P(xa, Y(10.3)), stroke: st(1pt, black),
    mark: (start: "stealth", end: "stealth", fill: black, scale: 0.5))
  txt(xa + 4, 300, [24%], size: 14pt, anchor: "west")
})
