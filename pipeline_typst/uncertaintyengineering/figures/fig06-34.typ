// =====================================================================
// 图 6.34 —— 归一化功能性能随附加载荷（kg）的变化：FDVA vs 减振器
// 原图：figures/fig06-34.png（742×457）
// 说明：水平双向箭头分别标出 FDVA 与减振器的半径/性能；虚线为 f_min。
//       坐标轴按原图像素校准，曲线用 Catmull–Rom 样条平滑绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 742
#let H = 457
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 坐标：载荷 0..80 kg → x 109..720；性能 0.9..1.5 → y 382..17
#let X(m) = 109 + m / 80 * 611
#let Y(v) = 382 - (v - 0.9) / 0.6 * 365
// Catmull–Rom 样条 → 逐段三次贝塞尔
#let drawcur(tab, col, t: 1pt) = {
  let xy(p) = P(X(p.at(0)), Y(p.at(1)))
  for i in range(tab.len() - 1) {
    let p0 = if i == 0 { tab.at(0) } else { tab.at(i - 1) }
    let p1 = tab.at(i)
    let p2 = tab.at(i + 1)
    let p3 = if i + 2 >= tab.len() { tab.at(i + 1) } else { tab.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(xy(p1), xy(p2), xy(c1), xy(c2), stroke: st(t, col))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(109, 382), P(720, 382), stroke: st(1pt, black))
  draw.line(P(109, 382), P(109, 17), stroke: st(1pt, black))
  for m in (0, 20, 40, 60, 80) {
    draw.line(P(X(m), 382), P(X(m), 391), stroke: st(0.8pt, black))
    txt(X(m), 405, str(m), size: 12pt)
  }
  // 刻度标签用字符串列表给出，避免浮点运算产生 1.2000000000000002
  let ylabels = ("0.9", "1.0", "1.1", "1.2", "1.3", "1.4", "1.5")
  for (i, label) in ylabels.enumerate() {
    let v = 0.9 + i * 0.1
    draw.line(P(109, Y(v)), P(100, Y(v)), stroke: st(0.8pt, black))
    txt(82, Y(v), label, size: 12pt)
  }
  draw.content(P(36, 200), text(size: 13pt, rotate(-90deg, reflow: true)[归一化 功能性能]), anchor: "center", padding: 0pt)
  txt(350, 436, [附加载荷], size: 13.5pt)
  txt(505, 436, [kg], size: 13.5pt)

  // 减振器（灰线）与 FDVA（黑线）
  let damper = ((0, 1.425), (20, 1.32), (40, 1.24), (60, 1.08), (70, 1.00), (80, 0.965))
  let fdva = ((0, 1.485), (20, 1.455), (40, 1.375), (60, 1.30), (80, 1.225))
  drawcur(damper, rgb("#a0a0a0"), t: 1.3pt)
  drawcur(fdva, black, t: 1.5pt)

  // f_min 虚线（v=1.0，y≈321），标签置于线右端上方
  draw.line(P(109, Y(1.0)), P(720, Y(1.0)), stroke: (paint: black, thickness: 0.8pt, dash: (5pt, 3pt)))
  txt(158, Y(1.0) - 12, [$f_"min"$], size: 13pt, style: "italic")

  // 半径/性能 水平箭头（FDVA：y=1.125）
  let yfd = Y(1.125)
  draw.line(P(X(0), yfd), P(714, yfd), stroke: st(1.2pt, black), mark: (start: "stealth", fill: black, scale: 0.55))
  // 右端折断符号
  draw.line(P(718, yfd - 12), P(711, yfd - 5), P(718, yfd + 2), P(711, yfd + 9), stroke: st(1.2pt, black))
  txt(240, yfd + 30, [半径], size: 13.5pt)
  txt(345, yfd + 30, [性能], size: 13.5pt)
  txt(465, yfd + 30, [（FDVA）], size: 13.5pt)

  // 半径/性能 水平箭头（减振器：y≈0.97，止于 x=70 对应竖线）
  let ydm = Y(0.966)
  draw.line(P(X(0), ydm), P(X(70), ydm), stroke: st(1.2pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.55))
  draw.line(P(X(70), ydm - 14), P(X(70), 386), stroke: st(0.9pt, black))
  txt(240, ydm + 26, [半径], size: 13.5pt)
  txt(345, ydm + 26, [性能], size: 13.5pt)
  txt(475, ydm + 26, [（减振器）], size: 13.5pt)

  // 曲线标签与引线
  txt(545, 54, [FDVA], size: 13pt)
  draw.line(P(508, 62), P(407, 92), stroke: st(0.8pt, black))
  txt(558, 108, [减振器], size: 13pt)
  draw.line(P(524, 116), P(335, 146), stroke: st(0.8pt, black))
})
