// =====================================================================
// 图 6.33 —— 减振器与 FDVA 的车轮载荷 F_w 时间响应及最大载荷标注
// 原图：figures/fig06-33.png（655×439）
// 说明：灰线=减振器，黑线=FDVA；F_max,damper 与 F_max,FDVA 水平线；
//       坐标轴位置按原图像素校准，曲线用 Catmull–Rom 样条平滑绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 655
#let H = 439
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 坐标：时间 1.0..1.8 s → x 155..535（步长 0.2 s = 95 px）；
//       载荷 0..6 kN → y 346..16（1 kN = 55 px）
#let X(t) = 155 + (t - 1) * 475
#let Y(f) = 346 - f * 55
// Catmull–Rom 样条 → 逐段三次贝塞尔
#let curve(tab, t: 1pt, col: black) = {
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
  draw.line(P(77, 346), P(644, 346), stroke: st(1pt, black))
  draw.line(P(77, 346), P(77, 15), stroke: st(1pt, black))
  for (f, label) in ((0, "0"), (2, "2"), (4, "4"), (6, "6")) {
    draw.line(P(77, Y(f)), P(69, Y(f)), stroke: st(0.8pt, black))
    txt(52, Y(f), label, size: 12pt)
  }
  for t in (1, 1.2, 1.4, 1.6, 1.8) {
    draw.line(P(X(t), 346), P(X(t), 354), stroke: st(0.8pt, black))
    txt(X(t), 368, str(t), size: 12pt)
  }
  draw.content(P(20, 180), text(size: 13pt, rotate(-90deg, reflow: true)[车轮载荷 $F_w$ 以 kN]), anchor: "center", padding: 0pt)
  txt(330, 418, [时间以 s], size: 14pt)

  // 曲线：减振器（灰）
  let damper = ((0.9, 0), (1.085, 0), (1.10, 1.5), (1.115, 3.1), (1.135, 3.7), (1.155, 2.3),
    (1.17, 2.25), (1.195, 3.2), (1.21, 4.5), (1.225, 4.15), (1.24, 4.3), (1.265, 5.0),
    (1.29, 5.45), (1.315, 4.6), (1.36, 3.6), (1.42, 2.5), (1.46, 1.95), (1.50, 1.78),
    (1.535, 2.45), (1.57, 2.55), (1.62, 2.5), (1.70, 2.46), (1.80, 2.44), (1.90, 2.41), (2.03, 2.38))
  curve(damper, t: 1pt, col: rgb("#9a9a9a"))
  // FDVA（黑）
  let fdva = ((0.9, 0), (1.10, 0), (1.112, 2.2), (1.122, 2.75), (1.135, 2.0), (1.15, 1.95),
    (1.165, 3.1), (1.185, 3.8), (1.20, 3.78), (1.215, 3.9), (1.235, 3.86), (1.25, 3.96),
    (1.27, 3.94), (1.29, 4.02), (1.32, 3.95), (1.36, 3.6), (1.40, 3.2), (1.45, 2.8),
    (1.52, 2.3), (1.58, 2.0), (1.64, 1.88), (1.70, 1.9), (1.76, 2.05), (1.82, 2.3),
    (1.88, 2.48), (1.93, 2.58), (1.99, 2.58), (2.03, 2.42))
  curve(fdva, t: 1.1pt, col: black)

  // 最大载荷水平线（终点止于灰色曲线峰值处 x≈265）
  draw.line(P(77, Y(5.45)), P(265, Y(5.45)), stroke: st(1pt, black))
  txt(138, 30, [$F_("max,damper")$], size: 13pt, style: "italic")
  draw.line(P(77, Y(4.02)), P(265, Y(4.02)), stroke: st(1pt, black))
  txt(132, 108, [$F_("max,FDVA")$], size: 13pt, style: "italic")

  // 引线与标签
  txt(420, 44, [减振器], size: 13pt)
  draw.line(P(372, 52), P(315, 86), stroke: st(0.8pt, black))
  txt(420, 106, [FDVA], size: 13pt)
  draw.line(P(376, 114), P(322, 146), stroke: st(0.8pt, black))
})
