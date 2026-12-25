// =====================================================================
//  图 ch06_fig03 —— 挥发性阈值开关的脉冲测试：(a) 施加电压与源电压随时间；
//  (b) 电流随源电压变化（含 f–a 与 1–5 状态标注）
//  原图：figures/ch06_fig03.png（685×837），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 837, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 837 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f4ea8")
#let red = rgb("#d02020")
#let gdot = rgb("#3fa34d")

#context canvas({
  draw.rect(P(0, 0), P(W, 837), fill: white, stroke: none)

  // ================= (a) =================
  txt(8, 24, [(a)], size: 15pt)
  let ax0 = 102
  let ax1 = 676
  let ay0 = 22
  let ay1 = 300
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.6pt))
  let Xa(t) = ax0 + (ax1 - ax0) * t / 3.0
  let Ya(v) = ay1 - (ay1 - ay0) * (v + 0.3) / 0.8
  for v in (0.0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    ln((Xa(v), ay1), (Xa(v), ay1 + 8), stroke: st(ink, 1.4pt))
    txt(Xa(v), ay1 + 30, str(v), size: 18pt, anchor: if v == 3.0 { "east" } else { "center" })
  }
  for v in (-0.3, -0.2, -0.1, 0.0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    ln((ax0, Ya(v)), (ax0 - 10, Ya(v)), stroke: st(ink, 1.4pt))
    txt(ax0 - 14, Ya(v), str(v).replace("-", "−"), size: 17pt, anchor: "east")
  }
  txt(34, (ay0 + ay1) / 2, [电压（V）], size: 20pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 64, [时间（s）], size: 20pt)

  // 源电压（红三角波）
  let src = ((0, 0), (1.0, 0.5), (2.5, -0.25), (3.0, 0))
  draw.line(..src.map(p => P(Xa(p.at(0)), Ya(p.at(1)))), stroke: st(red, 2.2pt))
  // 施加电压（蓝）
  let app = ((0, 0), (0.67, 0), (0.68, 0.35), (0.70, 0.10), (0.72, 0.19), (0.75, 0.10))
  for k in range(45) {
    let t = 0.76 + k * 0.025
    let v = 0.09 - 0.02 * (t - 0.76) + 0.025 * calc.sin(k * 2.1) * calc.exp(-(t - 0.76) * 3)
    app.push((t, v))
  }
  app.push((1.86, 0.05))
  app.push((1.87, 0))
  draw.line(..app.map(p => P(Xa(p.at(0)), Ya(p.at(1)))), stroke: st(blue, 1.8pt))

  // 绿色状态点
  let gd(t, v) = { circle(Xa(t), Ya(v), 11, fill: gdot, stroke: none) }
  gd(0, 0)
  gd(0.68, 0.075)
  gd(2.02, -0.02)
  gd(2.22, -0.09)
  gd(3.0, 0)
  // 编号圆圈
  let num(x, y, s) = {
    circle(x, y, 21, stroke: st(ink, 1.4pt), fill: white)
    txt(x, y, s, size: 17pt)
  }
  num(Xa(0.26), Ya(-0.02), [1])
  num(Xa(0.72), Ya(-0.06), [2])
  num(Xa(1.86), Ya(-0.05), [3])
  num(Xa(2.16), Ya(-0.19), [4])
  num(Xa(2.75), Ya(0.09), [5])

  // 图例
  rect(428, 32, 670, 104, stroke: st(ink, 1.4pt), fill: white)
  draw.line(P(438, 52), P(478, 52), stroke: st(blue, 2.0pt))
  txt(486, 52, [施加电压], size: 13pt, anchor: "west")
  draw.line(P(438, 88), P(478, 88), stroke: st(red, 2.0pt))
  txt(486, 88, [源电压], size: 13pt, anchor: "west")

  // ================= (b) =================
  txt(8, 434, [(b)], size: 15pt)
  let bx0 = 102
  let bx1 = 676
  let by0 = 442
  let by1 = 740
  rect(bx0, by0, bx1, by1, stroke: st(ink, 1.6pt))
  let Xb(v) = bx0 + (bx1 - bx0) * (v + 0.3) / 0.8
  let Yb(i) = by1 - (by1 - by0) * (i + 80) / 140
  for v in (-0.3, -0.2, -0.1, 0.0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    ln((Xb(v), by1), (Xb(v), by1 + 8), stroke: st(ink, 1.4pt))
    txt(Xb(v), by1 + 30, str(v).replace("-", "−"), size: 17pt, anchor: if v == 0.5 { "east" } else { "center" })
  }
  for i in (-80, -60, -40, -20, 0, 20, 40, 60) {
    ln((bx0, Yb(i)), (bx0 - 9, Yb(i)), stroke: st(ink, 1.4pt))
    txt(bx0 - 14, Yb(i), str(i).replace("-", "−"), size: 17pt, anchor: "east")
  }
  txt(34, (by0 + by1) / 2, [Current ($μ$A)], size: 20pt, angle: 90deg)
  txt((bx0 + bx1) / 2, by1 + 66, [源电压（V）], size: 20pt)

  // 电流曲线（蓝）
  let cur = ((-0.27, -5), (-0.20, -5), (-0.185, -20), (-0.175, -38), (-0.17, -8), (-0.165, -5), (-0.16, -10), (-0.155, -30), (-0.15, -5), (-0.14, 0), (-0.12, -5), (-0.105, -40), (-0.09, -40), (0.0, 0), (0.33, 8), (0.355, 9), (0.358, 50))
  draw.line(..cur.map(p => P(Xb(p.at(0)), Yb(p.at(1)))), stroke: st(blue, 1.8pt))
  // 红色水平点线
  draw.line(P(Xb(0.06), Yb(50)), P(Xb(0.50), Yb(50)), stroke: st(red, 2.2pt, dash: "dotted"))
  // 红色数据点
  for (v, i) in ((-0.27, -5), (-0.22, -5), (-0.16, -5), (-0.115, -5), (-0.165, -31), (-0.09, -40)) {
    circle(Xb(v), Yb(i), 6, fill: red, stroke: none)
  }
  // 绿色数据点
  for (v, i) in ((0.0, 0), (-0.115, -60), (0.36, 50)) {
    circle(Xb(v), Yb(i), 10, fill: gdot, stroke: none)
  }
  // 标签
  txt(126, Yb(-2), [f)], size: 16pt)
  txt(170, Yb(-2), [e)], size: 16pt)
  txt(216, Yb(-24), [d)], size: 16pt)
  txt(246, Yb(6), [b)], size: 16pt)
  txt(310, Yb(9), [c)], size: 16pt)
  txt(330, Yb(-34), [a)], size: 16pt)
  // 编号圆圈
  let num2(x, y, s) = {
    circle(x, y, 22, stroke: st(ink, 1.4pt), fill: white)
    txt(x, y, s, size: 17pt)
  }
  num2(Xb(0.025), Yb(-12), [1])
  num2(Xb(0.43), Yb(32), [2])
  num2(Xb(-0.07), Yb(-55), [3])
  num2(Xb(-0.15), Yb(18), [4])
  num2(Xb(-0.055), Yb(16), [5])
})
