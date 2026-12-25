// =====================================================================
// 图 6.34 —— 归一化功能性能随附加载荷（kg）的变化：FDVA vs 减振器
// 原图：figures/fig06-34.png（742×457）
// 说明：水平双向箭头分别标出 FDVA 与减振器的半径/性能；虚线为 f_min。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 742
#let H = 457
#let wcm = 13.0
#let u = wcm / W
#set page(width: wcm * 1cm + 0.58 * 1cm, height: H * u * 1cm + 0.58 * 1cm, margin: 0.29cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 坐标：载荷 0~80 kg；性能 0.9~1.5
#let X(m) = 118 + m / 80 * 530
#let Y(v) = 430 - (v - 0.9) / 0.6 * 410

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(118, 430), P(648, 430), stroke: st(1pt, black))
  draw.line(P(118, 430), P(118, 20), stroke: st(1pt, black))
  for m in (0, 20, 40, 60, 80) {
    draw.line(P(X(m), 430), P(X(m), 439), stroke: st(0.8pt, black))
    txt(X(m), 452, str(m), size: 13pt)
  }
  for i in range(7) {
    let v = 0.9 + i * 0.1
    draw.line(P(118, Y(v)), P(110, Y(v)), stroke: st(0.8pt, black))
    txt(88, Y(v), if i == 0 { "0.9" } else if i == 6 { "1.5" } else { str(v) }, size: 13pt)
  }
  draw.content(P(46, 232), text(size: 14.5pt, rotate(-90deg, reflow: true)[归一化 功能性能]), anchor: "center", padding: 0pt)
  txt(300, 448, [附加载荷], size: 15pt)
  txt(466, 450, [kg], size: 15pt)

  // 减振器（灰线）
  let damper = ((0, 1.425), (20, 1.32), (40, 1.24), (60, 1.08), (70, 1.00), (80, 0.965))
  let fdva = ((0, 1.485), (20, 1.455), (40, 1.375), (60, 1.30), (80, 1.225))
  let drawcur(tab, col, t: 1pt) = {
    let pts = ()
    for i in range(0, 400) {
      let m = i / 399 * 80
      let v = tab.at(0).at(1)
      for k in range(tab.len() - 1) {
        let a = tab.at(k)
        let b = tab.at(k + 1)
        if m >= a.at(0) and m <= b.at(0) {
          v = a.at(1) + (m - a.at(0)) / (b.at(0) - a.at(0)) * (b.at(1) - a.at(1))
        }
      }
      if m > tab.at(tab.len() - 1).at(0) { v = tab.at(tab.len() - 1).at(1) }
      pts.push(P(X(m), Y(v)))
    }
    draw.line(..pts, stroke: st(t, col))
  }
  drawcur(damper, rgb("#a0a0a0"), t: 1.2pt)
  drawcur(fdva, black, t: 1.4pt)

  // f_min 虚线
  let xmin = 670
  draw.line(P(118, Y(1.0)), P(xmin, Y(1.0)), stroke: (paint: black, thickness: 0.8pt, dash: (5pt, 3pt)))
  txt(130, 340, [$f_"min"$], size: 14pt, style: "italic")

  // 半径/性能 水平箭头（FDVA：y=1.125）
  let yfd = Y(1.125)
  draw.line(P(X(0), yfd), P(724, yfd), stroke: st(1.2pt, black), mark: (start: "stealth", fill: black, scale: 0.55))
  // 右端折断符号
  draw.line(P(724, yfd - 14), P(716, yfd - 6), P(724, yfd + 2), P(716, yfd + 10), stroke: st(1.2pt, black))
  txt(258, yfd + 30, [半径], size: 15pt)
  txt(366, yfd + 30, [性能], size: 15pt)
  txt(490, yfd + 30, [（FDVA）], size: 15pt)

  // 半径/性能 水平箭头（减振器：y=1.00，止于 x=70 对应竖线）
  let ydm = Y(1.0)
  draw.line(P(X(0), ydm), P(X(70), ydm), stroke: st(1.2pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.55))
  draw.line(P(X(70), ydm - 42), P(X(70), ydm + 8), stroke: st(0.9pt, black))
  txt(252, ydm + 28, [半径], size: 15pt)
  txt(360, ydm + 28, [性能], size: 15pt)
  txt(490, ydm + 28, [（减振器）], size: 15pt)

  // 标签
  txt(532, 66, [FDVA], size: 14pt)
  draw.line(P(500, 72), P(430, 128), stroke: st(0.8pt, black))
  txt(544, 118, [减振器], size: 14pt)
  draw.line(P(514, 124), P(400, 200), stroke: st(0.8pt, black))
})
