// =====================================================================
// 图 6.27 —— 相对归一化最大力随力作用角（attack angle）的变化，
//             不同 k（0, 1, 2）曲线对比
// 原图：figures/fig06-27.png（658×392）
// 说明：实线 k=0、虚线 k=1、点划线 k=2；坐标轴位置按原图像素校准，
//       曲线用 Catmull–Rom 三次贝塞尔平滑连接，右侧标签避开曲线末端。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 392
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 坐标：角度 -180..180 → x 152..550；力 0..1.9 → y 305..28
#let X(a) = 152 + (a + 180) / 360 * 398
#let Y(v) = 305 - v * 146
// Catmull–Rom 样条 → 逐段三次贝塞尔，虚线可沿整段路径正确显示
#let drawcurve(tab, dash: none, t: 1.1pt) = {
  let xy(p) = P(X(p.at(0)), Y(p.at(1)))
  for i in range(tab.len() - 1) {
    let p0 = if i == 0 { tab.at(0) } else { tab.at(i - 1) }
    let p1 = tab.at(i)
    let p2 = tab.at(i + 1)
    let p3 = if i + 2 >= tab.len() { tab.at(i + 1) } else { tab.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(xy(p1), xy(p2), xy(c1), xy(c2), stroke: (paint: black, thickness: t, dash: dash))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（与原图轴线一致：y 轴 x=109，x 轴 y=305）
  draw.line(P(109, 305), P(646, 305), stroke: st(1pt, black))
  draw.line(P(109, 305), P(109, 10), stroke: st(1pt, black))
  for a in (-180, -90, 0, 90, 180) {
    draw.line(P(X(a), 305), P(X(a), 313), stroke: st(0.8pt, black))
    txt(X(a), 327, str(a), size: 11.5pt)
  }
  txt(352, 358, [力的作用角（°）], size: 12.5pt, style: "italic")
  draw.content(P(20, 160), text(size: 12.5pt, style: "italic", rotate(-90deg, reflow: true)[相对归一化最大力]), anchor: "center", padding: 0pt)
  for (v, label) in ((0, "0.0"), (0.5, "0.5"), (1, "1.0"), (1.5, "1.5")) {
    draw.line(P(109, Y(v)), P(101, Y(v)), stroke: st(0.8pt, black))
    txt(88, Y(v), label, size: 11.5pt)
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
  drawcurve(k0, t: 1.2pt)
  drawcurve(k1, dash: (5pt, 3pt))
  drawcurve(k2, dash: (7pt, 3pt, 1.5pt, 3pt))

  // 右侧曲线标签（位于曲线末端右侧，互不重叠）
  txt(602, 196, [$k = 2$], size: 12.5pt, style: "italic")
  txt(602, 246, [$k = 1$], size: 12.5pt, style: "italic")
  txt(602, 294, [$k = 0$], size: 12.5pt, style: "italic")
})
