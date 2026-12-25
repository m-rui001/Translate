// =====================================================================
// 图 14.7  串联耦合阻抗测量：|Z_s| 与 arg Z_s 的 Bode 图
// 原图：fig_14_7.png（1014×712 px）。蓝虚线=Reference measurement，
// 红点划线=PRBS measurement；横轴对数频率 1e2–8e4 Hz。
// 曲线按原图关键点分段线性插值（对数频率）近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 1014
#let H = 712
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#0000df")
#let red = rgb("#e01010")

// 分段线性插值：f 为 log10(freq)
#let interp(f, pts) = {
  if f <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if f <= b.at(0) {
      let t = (f - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(1014, 712), fill: white, stroke: none)
  // ============ 上图：|Z_s| dB ============
  let x0 = 132; let pw = 800
  let y0 = 52; let ph = 240
  let X(f) = x0 + ((calc.log(f) / calc.log(10)) - 2) / ((calc.log(80000) / calc.log(10)) - 2) * pw
  let Y1(v) = y0 + ph - (v + 42) / 62 * ph
  // 网格与刻度
  for f in (100, 1000, 10000) {
    draw.line(P(X(f), y0), P(X(f), y0 + ph), stroke: 0.5pt + luma(190))
    draw.content(P(X(f), y0 + ph + 16), text(size: 12pt)[$10^#(calc.floor((calc.log(f) / calc.log(10))))$], anchor: "center")
  }
  for v in (-40, -20, 0, 20) {
    draw.line(P(x0, Y1(v)), P(x0 + pw, Y1(v)), stroke: 0.5pt + luma(190))
    draw.content(P(x0 - 10, Y1(v)), text(size: 12pt)[#v], anchor: "east")
  }
  draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: none, stroke: 0.9pt + luma(60))
  draw.content(P(x0 + pw / 2, y0 + ph + 42), text(size: 13pt)[频率（Hz）], anchor: "center")
  draw.content(P(50, y0 + ph / 2), text(size: 13pt, rotate(-90deg)[$|Z_s|$（dB）]), anchor: "center")
  // 幅值曲线关键点（log10(f) → dB）
  let mag = ((2.0, -25), (2.3, -20), (2.7, -15), (3.0, -14), (3.3, -15), (3.7, -14), (3.9, -14), (4.0, -18), (4.15, -33), (4.3, -25), (4.6, -19), (4.9, -10), (5.1, 0), (5.2, 13), (5.3, -5))
  let curve(pts, col, dash) = {
    let p2 = ()
    for i in range(0, 121) {
      let lf = 2.0 + i * 3.3 / 120
      let v = interp(lf, pts)
      p2.push(P(x0 + (lf - 2) / ((calc.log(80000) / calc.log(10)) - 2) * pw, Y1(v)))
    }
    draw.line(..p2, stroke: (paint: col, thickness: 1.4pt, dash: dash))
  }
  curve(mag, blue, (3pt, 3pt))
  // 红色 PRBS：略加噪声
  let mag-r = ((2.0, -25), (2.3, -20), (2.7, -15), (3.0, -14), (3.3, -15), (3.7, -14), (3.9, -14), (4.0, -17), (4.15, -30), (4.3, -23), (4.6, -18), (4.9, -10), (5.1, 0), (5.2, 12), (5.3, -4))
  curve(mag-r, red, (5pt, 2pt, 1.5pt, 2pt, 1.5pt, 2pt))
  // ============ 下图：arg Z_s ° ============
  let y2 = 388; let ph2 = 200
  let Y2(v) = y2 + ph2 - (v + 200) / 300 * ph2
  for f in (100, 1000, 10000) {
    draw.line(P(X(f), y2), P(X(f), y2 + ph2), stroke: 0.5pt + luma(190))
    draw.content(P(X(f), y2 + ph2 + 16), text(size: 12pt)[$10^#(calc.floor((calc.log(f) / calc.log(10))))$], anchor: "center")
  }
  for v in (-200, -100, 0, 100) {
    draw.line(P(x0, Y2(v)), P(x0 + pw, Y2(v)), stroke: 0.5pt + luma(190))
    draw.content(P(x0 - 10, Y2(v)), text(size: 12pt)[#v], anchor: "east")
  }
  draw.rect(P(x0, y2), P(x0 + pw, y2 + ph2), fill: none, stroke: 0.9pt + luma(60))
  draw.content(P(x0 + pw / 2, y2 + ph2 + 42), text(size: 13pt)[频率（Hz）], anchor: "center")
  draw.content(P(50, y2 + ph2 / 2), text(size: 13pt, rotate(-90deg)[$arg Z_s$（度）]), anchor: "center")
  let phase-b = ((2.0, 70), (2.5, 40), (3.0, 5), (3.4, -8), (3.7, -10), (3.9, 5), (4.0, -40), (4.15, -70), (4.3, 40), (4.7, 72), (5.0, 82), (5.2, 78), (5.3, 45))
  let phase-r = ((2.0, 48), (2.5, 42), (3.0, 0), (3.4, -6), (3.7, -5), (3.9, 12), (4.0, -35), (4.15, -60), (4.3, 55), (4.7, 72), (5.0, 78), (5.2, 72), (5.3, 40))
  let curve2(pts, col, dash) = {
    let p2 = ()
    for i in range(0, 121) {
      let lf = 2.0 + i * 3.3 / 120
      let v = interp(lf, pts)
      p2.push(P(x0 + (lf - 2) / ((calc.log(80000) / calc.log(10)) - 2) * pw, Y2(v)))
    }
    draw.line(..p2, stroke: (paint: col, thickness: 1.4pt, dash: dash))
  }
  curve2(phase-b, blue, (3pt, 3pt))
  curve2(phase-r, red, (5pt, 2pt, 1.5pt, 2pt, 1.5pt, 2pt))
  // 图例
  draw.rect(P(260, 652), P(760, 704), fill: white, stroke: 0.9pt + luma(60))
  draw.line(P(280, 672), P(350, 672), stroke: (paint: blue, thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.content(P(360, 672), text(size: 11pt)[参考测量], anchor: "west")
  draw.line(P(480, 690), P(550, 690), stroke: (paint: red, thickness: 1.4pt, dash: (5pt, 2pt, 1.5pt, 2pt)))
  draw.content(P(560, 690), text(size: 11pt)[PRBS 测量], anchor: "west")
})
