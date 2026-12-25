// =====================================================================
//  图 ch05_fig07 —— 金摩尔分数随气压变化：TEM EDX / XPS / SEM EDX 定量
//  与等离激元峰位定量近似（各带误差棒与拟合虚线）
//  原图：figures/ch05_fig07.png（685×526），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 526, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 526 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#1f3f9f")
#let green = rgb("#2f9a5a")
#let cyan = rgb("#3fa9a0")

#context canvas({
  draw.rect(P(0, 0), P(W, 526), fill: white, stroke: none)

  let ax0 = 88
  let ax1 = 680
  let ay0 = 14
  let ay1 = 432
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.4pt))
  let X(v) = ax0 + (ax1 - ax0) * (v - 28) / 245
  let Y(v) = ay1 - (ay1 - ay0) * (v - 47) / 45
  for v in (50, 100, 150, 200, 250) {
    ln((X(v), ay1), (X(v), ay1 + 10), stroke: st(ink, 1.3pt))
    ln((X(v), ay0), (X(v), ay0 + 8), stroke: st(ink, 1.3pt))
    txt(X(v), ay1 + 36, str(v), size: 17pt)
  }
  for v in (55, 60, 65, 70, 75, 80, 85, 90) {
    ln((ax0, Y(v)), (ax0 - 10, Y(v)), stroke: st(ink, 1.3pt))
    ln((ax1, Y(v)), (ax1 + 8, Y(v)), stroke: st(ink, 1.3pt))
    txt(ax0 - 20, Y(v), str(v), size: 17pt, anchor: "east")
  }
  txt(14, (ay0 + ay1) / 2, [Au 摩尔分数 / %], size: 18pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 84, [压力 / Pa], size: 21pt)

  // 拟合线
  draw.line(P(X(39), Y(80.8)), P(X(190), Y(87.1)), stroke: st(red, 1.8pt, dash: "dotted"))
  draw.line(P(X(38), Y(59.2)), P(X(192), Y(72.8)), stroke: st(blue, 1.8pt, dash: "dashed"))
  draw.line(P(X(104), Y(64.3)), P(X(263), Y(81.3)), stroke: st(green, 1.8pt, dash: "dotted"))

  // TEM EDX（红圆）
  for (x, v, e) in ((39, 83.8, 2.8), (62, 80.2, 2.8), (107, 80.0, 1.8), (136, 85.5, 1.8), (192, 87.6, 1.8)) {
    draw.line(P(X(x), Y(v - e)), P(X(x), Y(v + e)), stroke: st(red, 1.4pt))
    ln((X(x) - 8, Y(v - e)), (X(x) + 8, Y(v - e)), stroke: st(red, 1.4pt))
    ln((X(x) - 8, Y(v + e)), (X(x) + 8, Y(v + e)), stroke: st(red, 1.4pt))
    circle(X(x), Y(v), 6.5, fill: red, stroke: none)
  }
  // XPS（蓝菱形）
  for (x, v, e, ex) in ((39, 59.4, 0.7, 4), (64, 61.5, 0.8, 5), (108, 64.8, 1.0, 7), (138, 68.8, 1.2, 9), (190, 72.6, 1.8, 12)) {
    draw.line(P(X(x), Y(v - e)), P(X(x), Y(v + e)), stroke: st(blue, 1.4pt))
    ln((X(x) - 8, Y(v - e)), (X(x) + 8, Y(v - e)), stroke: st(blue, 1.4pt))
    ln((X(x) - 8, Y(v + e)), (X(x) + 8, Y(v + e)), stroke: st(blue, 1.4pt))
    draw.line(P(X(x - ex), Y(v)), P(X(x + ex), Y(v)), stroke: st(blue, 1.4pt))
    ln((X(x - ex), Y(v) - 7), (X(x - ex), Y(v) + 7), stroke: st(blue, 1.4pt))
    ln((X(x + ex), Y(v) - 7), (X(x + ex), Y(v) + 7), stroke: st(blue, 1.4pt))
    let cx = X(x)
    let cy = Y(v)
    pl(((cx, cy - 8), (cx + 8, cy), (cx, cy + 8), (cx - 8, cy)), close: true, fill: blue, stroke: none)
  }
  // SEM EDX（绿星）
  for (x, v, e, ex) in ((108, 64.7, 1.4, 7), (188, 76.4, 1.8, 10), (250, 81.2, 1.8, 5), (263, 81.3, 0.5, 5)) {
    draw.line(P(X(x), Y(v - e)), P(X(x), Y(v + e)), stroke: st(green, 1.4pt))
    ln((X(x) - 8, Y(v - e)), (X(x) + 8, Y(v - e)), stroke: st(green, 1.4pt))
    ln((X(x) - 8, Y(v + e)), (X(x) + 8, Y(v + e)), stroke: st(green, 1.4pt))
    draw.line(P(X(x - ex), Y(v)), P(X(x + ex), Y(v)), stroke: st(green, 1.4pt))
    let cx = X(x)
    let cy = Y(v)
    let pts = ()
    for k in range(10) {
      let a = (90 + k * 36) * 1deg
      let rr = if calc.rem(k, 2) == 0 { 8 } else { 3.4 }
      pts.push((cx + rr * calc.cos(a), cy - rr * calc.sin(a)))
    }
    pl(pts, close: true, fill: green, stroke: none)
  }
  // 等离激元（青色三角）
  for (x, v, e) in ((188, 86.6, 1.8), (252, 81.0, 1.0), (256, 80.8, 0.8)) {
    draw.line(P(X(x), Y(v - e)), P(X(x), Y(v + e)), stroke: st(cyan, 1.4pt))
    ln((X(x) - 7, Y(v - e)), (X(x) + 7, Y(v - e)), stroke: st(cyan, 1.4pt))
    ln((X(x) - 7, Y(v + e)), (X(x) + 7, Y(v + e)), stroke: st(cyan, 1.4pt))
    let cx = X(x)
    let cy = Y(v)
    pl(((cx - 7, cy + 5), (cx, cy - 7), (cx + 7, cy + 5)), close: true, fill: cyan, stroke: none)
  }

  // 图例
  circle(X(138), Y(61.2), 5.5, fill: red, stroke: none)
  txt(X(146), Y(61.2), [TEM-EDX 定量], size: 11.5pt, anchor: "west")
  pl(((X(186), Y(57.6)), (X(186), Y(57.2)), (X(190), Y(59.2)), (X(186), Y(60.8)), (X(186), Y(60.4))), close: true, fill: cyan, stroke: none)
  txt(X(195), Y(58.6), [SEM-EDX 定量], size: 11.5pt, anchor: "west")
  let cxb = X(75)
  let cyb = Y(57.0)
  pl(((cxb, cyb - 7), (cxb + 7, cyb), (cxb, cyb + 7), (cxb - 7, cyb)), close: true, fill: blue, stroke: none)
  txt(cxb + 10, Y(57.0), [XPS 定量], size: 11.5pt, anchor: "west")
  // 绿星图例
  let gx = X(75)
  let gy = Y(54.6)
  let pts = ()
  for k in range(10) {
    let a = (90 + k * 36) * 1deg
    let rr = if calc.rem(k, 2) == 0 { 7 } else { 3 }
    pts.push((gx + rr * calc.cos(a), gy - rr * calc.sin(a)))
  }
  pl(pts, close: true, fill: green, stroke: none)
  txt(gx + 10, Y(54.6), [通过等离激元峰位定量近似], size: 11pt, anchor: "west")
})
