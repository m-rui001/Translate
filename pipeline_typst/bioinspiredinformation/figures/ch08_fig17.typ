// =====================================================================
//  图 ch08_fig17 —— 四路正弦振荡信号 u_1–u_4 随时间变化（周期 0.18 s，
//  u_4 相对 u_1 正交相差 90°；u_2/u_3 与 u_1 有轻微相位/幅值偏差）
//  原图：figures/ch08_fig17.png（685×195），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 195, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 195 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#2f4f9f")
#let orange = rgb("#f08a24")
#let red = rgb("#d02020")
#let grayc = rgb("#7a7a7a")

#context canvas({
  draw.rect(P(0, 0), P(W, 195), fill: white, stroke: none)

  let ax0 = 48
  let ax1 = 678
  let ay0 = 8
  let ay1 = 174
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.4pt))
  let X(t) = ax0 + (ax1 - ax0) * t / 0.9
  let Y(v) = ay1 - (ay1 - ay0) * (v + 1) / 2
  for t in (0, 0.3, 0.6, 0.9) {
    ln((X(t), ay1), (X(t), ay1 + 7), stroke: st(ink, 1.3pt))
    txt(X(t), ay1 + 16, if t == 0 { "0" } else { str(t) }, size: 13pt)
  }
  for v in (-1, 0, 1) {
    ln((ax0, Y(v)), (ax0 - 6, Y(v)), stroke: st(ink, 1.3pt))
    txt(ax0 - 10, Y(v), if v == -1 { "−1" } else { str(v) }, size: 13pt, anchor: "east")
  }
  txt((ax0 + ax1) / 2 - 10, ay1 + 18, [$t$ in s], size: 13pt)
  txt(12, (ay0 + ay1) / 2, [$sin(ω t)$], size: 13pt, angle: 90deg)
  // 轻网格
  for t in (0.3, 0.6) { draw.line(P(X(t), ay0), P(X(t), ay1), stroke: st(rgb("#e8e8e8"), 0.6pt)) }

  // 波形函数（周期 0.18 s，ω=2π/0.18）
  let omega = 2 * calc.pi / 0.18
  let u1(t) = calc.sin(omega * t)
  let u4(t) = -calc.cos(omega * t)
  let u2(t) = 0.98 * calc.sin(omega * (t - 0.012))
  let u3(t) = 0.95 * calc.sin(omega * (t - 0.008))

  let n = 240
  // u4 灰
  let p4 = ()
  let p1 = ()
  let p2 = ()
  let p3 = ()
  for k in range(n + 1) {
    let t = 0.9 * k / n
    p4.push((X(t), Y(u4(t))))
    p1.push((X(t), Y(u1(t))))
    p2.push((X(t), Y(u2(t))))
    p3.push((X(t), Y(u3(t))))
  }
  draw.line(..p4.map(p => P(p.at(0), p.at(1))), stroke: st(grayc, 1.6pt))
  draw.line(..p2.map(p => P(p.at(0), p.at(1))), stroke: st(orange, 1.4pt, dash: "dashed"))
  draw.line(..p3.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.4pt, dash: "dashed"))
  draw.line(..p1.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 1.6pt))
  // u2 圆点与 u3 三角标记（采样点）
  for k in range(55) {
    let t = 0.9 * k / 54
    circle(X(t), Y(u2(t)), 2.6, fill: rgb(255, 220, 180), stroke: st(orange, 0.8pt))
    let x3 = X(t)
    let y3 = Y(u3(t))
    pl(((x3, y3 - 3.2), (x3 - 3, y3 + 2.4), (x3 + 3, y3 + 2.4)), close: true, fill: red, stroke: none)
  }

  // 图例
  rect(598, 4, 662, 78, fill: white, stroke: st(ink, 1.0pt))
  let lg(y, body, drawfn) = {
    drawfn(y)
    txt(642, y, body, size: 11pt, anchor: "west")
  }
  draw.line(P(604, 16), P(622, 16), stroke: st(blue, 1.6pt))
  txt(626, 16, [$u_1$], size: 10pt, anchor: "west")
  draw.line(P(604, 34), P(622, 34), stroke: st(orange, 1.4pt, dash: "dashed"))
  circle(613, 34, 2.2, fill: rgb(255, 220, 180), stroke: st(orange, 0.8pt))
  txt(626, 34, [$u_2$], size: 10pt, anchor: "west")
  draw.line(P(604, 52), P(622, 52), stroke: st(red, 1.4pt, dash: "dashed"))
  pl(((613, 49), (610, 54), (616, 54)), close: true, fill: red, stroke: none)
  txt(626, 52, [$u_3$], size: 10pt, anchor: "west")
  draw.line(P(604, 68), P(622, 68), stroke: st(grayc, 1.6pt))
  txt(626, 68, [$u_4$], size: 10pt, anchor: "west")
})
