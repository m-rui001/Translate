// =====================================================================
// 图 6.33 —— 减振器与 FDVA 的车轮载荷 F_w 时间响应及最大载荷标注
// 原图：figures/fig06-33.png（655×439）
// 说明：灰线=减振器，黑线=FDVA；F_max,damper 与 F_max,FDVA 水平线；
//       曲线按原图峰值位置与幅值近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 655
#let H = 439
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 时间 0.9~1.9 s → x 60..600；载荷 0~6 kN → y 368..40
#let X(t) = 60 + (t - 0.9) * 540
#let Y(f) = 368 - f * 54.7
#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}
#let curve(tab, t: 1pt, col: black) = {
  let pts = ()
  for i in range(0, 1100) {
    let tt = 0.9 + i * 0.001
    pts.push(P(X(tt), Y(interp(tt, tab))))
  }
  draw.line(..pts, stroke: st(t, col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(60, 368), P(628, 368), stroke: st(1pt, black))
  draw.line(P(60, 368), P(60, 28), stroke: st(1pt, black))
  for (f, label) in ((0, "0"), (2, "2"), (4, "4"), (6, "6")) {
    draw.line(P(60, Y(f)), P(52, Y(f)), stroke: st(0.8pt, black))
    txt(38, Y(f), label, size: 13pt)
  }
  for t in (1, 1.2, 1.4, 1.6, 1.8) {
    draw.line(P(X(t), 368), P(X(t), 376), stroke: st(0.8pt, black))
    txt(X(t), 392, str(t), size: 13pt)
  }
  draw.content(P(32, 200), text(size: 14.5pt, rotate(-90deg, reflow: true)[车轮 载荷 $F_w$ 以kN]), anchor: "center", padding: 0pt)
  draw.content(P(340, 428), text(size: 14.5pt)[时间以 s], anchor: "center", padding: 0pt)

  // 曲线：减振器（灰）
  let damper = ((0.9, 0), (1.085, 0), (1.10, 1.5), (1.115, 3.1), (1.135, 3.7), (1.155, 2.7),
    (1.17, 2.35), (1.195, 3.2), (1.21, 3.75), (1.225, 4.9), (1.25, 4.3), (1.27, 4.6),
    (1.30, 5.55), (1.33, 4.6), (1.36, 3.6), (1.42, 2.5), (1.47, 1.95), (1.50, 1.8),
    (1.535, 2.5), (1.56, 2.6), (1.62, 2.52), (1.70, 2.48), (1.80, 2.45), (1.90, 2.42), (2.05, 2.38))
  curve(damper, t: 1pt, col: rgb("#9a9a9a"))
  // FDVA（黑）
  let fdva = ((0.9, 0), (1.10, 0), (1.112, 2.2), (1.122, 2.85), (1.135, 2.05), (1.15, 2.0),
    (1.165, 3.1), (1.185, 3.85), (1.20, 3.82), (1.215, 3.92), (1.235, 3.9), (1.25, 4.0),
    (1.27, 3.98), (1.29, 4.05), (1.32, 4.0), (1.36, 3.6), (1.40, 3.2), (1.45, 2.8),
    (1.52, 2.3), (1.58, 2.0), (1.64, 1.88), (1.70, 1.9), (1.76, 2.05), (1.82, 2.3),
    (1.88, 2.48), (1.93, 2.58), (1.99, 2.6), (2.05, 2.42))
  curve(fdva, t: 1.1pt, col: black)

  // 最大载荷水平线
  draw.line(P(60, Y(5.55)), P(340, Y(5.55)), stroke: st(1pt, black))
  txt(106, 40, [$F_("max,damper")$], size: 14pt, style: "italic")
  draw.line(P(60, Y(4.05)), P(290, Y(4.05)), stroke: st(1pt, black))
  txt(150, 128, [$F_("max,FDVA")$], size: 14pt, style: "italic")

  // 引线与标签
  txt(472, 54, [减振器], size: 14pt)
  draw.line(P(420, 62), P(352, 122), stroke: st(0.8pt, black))
  txt(486, 118, [FDVA], size: 14pt)
  draw.line(P(460, 126), P(312, 158), stroke: st(0.8pt, black))
})
