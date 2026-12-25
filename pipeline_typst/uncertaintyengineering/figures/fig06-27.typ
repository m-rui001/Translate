// =====================================================================
// 图 6.27 —— 相对归一化最大力随力作用角（attack angle）的变化，
//             不同 k（0, 1, 2）曲线对比
// 原图：figures/fig06-27.png（658×392）
// 说明：实线 k=0、虚线 k=1、点划线 k=2；曲线按原图逐点近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 392
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.54 * 1cm, height: H * u * 1cm + 0.54 * 1cm, margin: 0.27cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 坐标：角度 -180..180；力 0..1.9
#let X(a) = 112 + (a + 180) / 360 * 518
#let Y(v) = 344 - v / 1.9 * 328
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
// 平滑路径（Catmull-Rom 近似：每段用多点线性插值足够平滑）
#let drawcurve(tab, dash: none, t: 1.1pt) = {
  let pts = ()
  for i in range(0, 720) {
    let a = -180 + i * 0.5
    pts.push(P(X(a), Y(interp(a, tab))))
  }
  draw.line(..pts, stroke: (paint: black, thickness: t, dash: dash))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(112, 344), P(640, 344), stroke: st(1pt, black))
  draw.line(P(112, 344), P(112, 16), stroke: st(1pt, black))
  for a in (-180, -90, 0, 90, 180) {
    draw.line(P(X(a), 344), P(X(a), 352), stroke: st(0.8pt, black))
    txt(X(a) + (if a < 0 { -4 } else if a > 0 { 6 } else { 0 }), 366, str(a), size: 13pt)
  }
  txt(372, 388, [attack angle of force in °], size: 14pt, style: "italic")
  draw.content(P(28, 186), text(size: 14pt, style: "italic", rotate(-90deg, reflow: true)[相对归一化最大力]), anchor: "center", padding: 0pt)
  for (v, label) in ((0, "0.0"), (0.5, "0.5"), (1, "1.0"), (1.5, "1.5")) {
    draw.line(P(112, Y(v)), P(102, Y(v)), stroke: st(0.8pt, black))
    txt(84, Y(v), label, size: 13pt)
  }

  // k=0（实线）
  let k0 = ((-180, 0.085), (-150, 0.08), (-120, 0.075), (-90, 0.09), (-60, 0.15), (-35, 0.40),
    (-20, 0.82), (-8, 1.08), (-2, 1.08), (10, 0.92), (25, 0.72), (45, 0.57), (65, 0.48),
    (90, 0.38), (115, 0.30), (140, 0.20), (165, 0.12), (180, 0.09))
  // k=1（虚线）
  let k1 = ((-180, 0.40), (-150, 0.36), (-120, 0.35), (-90, 0.45), (-65, 0.75), (-45, 1.25),
    (-32, 1.50), (-22, 1.48), (-10, 1.34), (0, 1.21), (15, 1.12), (30, 1.12), (50, 1.18),
    (70, 1.26), (90, 1.33), (105, 1.34), (115, 1.28), (130, 1.06), (150, 0.78), (165, 0.58), (180, 0.50))
  // k=2（点划线）
  let k2 = ((-180, 0.66), (-150, 0.56), (-120, 0.56), (-90, 0.72), (-65, 1.12), (-45, 1.63),
    (-30, 1.78), (-20, 1.72), (-5, 1.48), (10, 1.34), (30, 1.30), (50, 1.35), (70, 1.48),
    (90, 1.62), (106, 1.70), (118, 1.66), (135, 1.42), (155, 1.04), (170, 0.76), (180, 0.66))
  drawcurve(k0, t: 1.3pt)
  drawcurve(k1, dash: (5pt, 4pt))
  drawcurve(k2, dash: (7pt, 3pt, 1.5pt, 3pt))

  // 右侧标签
  txt(596, 232, [$k = 2$], size: 14pt, style: "italic")
  draw.line(P(580, 238), P(626, 246), stroke: st(0.7pt, black))
  txt(596, 286, [$k = 1$], size: 14pt, style: "italic")
  draw.line(P(584, 290), P(628, 294), stroke: st(0.7pt, black))
  txt(598, 338, [$k = 0$], size: 14pt, style: "italic")
  draw.line(P(580, 338), P(626, 342), stroke: st(0.7pt, black))
})
