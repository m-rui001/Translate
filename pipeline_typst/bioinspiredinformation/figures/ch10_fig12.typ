// =====================================================================
//  图 ch10_fig12 —— 透射率（Transmission）随时间变化曲线：红色参考（空白）与
//  三条蓝色样品曲线；蓝竖线标出 UV 开/关切换时刻（1.8 与 2.7 mW/cm²）
//  原图：figures/ch10_fig12.png（685×221），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 221, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 221 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#2f4f9f")
#let vline = rgb("#2f6fc0")

#let rnd(i) = calc.fract(calc.sin(i * 12.9898 + 1.7) * 43758.5453)

#context canvas({
  draw.rect(P(0, 0), P(W, 221), fill: white, stroke: none)

  let ax0 = 42
  let ax1 = 680
  let ay0 = 6
  let ay1 = 188
  rect(ax0, ay0, ax1, ay1, fill: white, stroke: st(ink, 1.2pt))
  let X(t) = ax0 + (ax1 - ax0) * t / 24
  let Y(v) = ay1 - (ay1 - ay0) * (v - 0.955) / 0.05
  for t in (0, 5, 10, 15, 20) {
    ln((X(t), ay1), (X(t), ay1 + 6), stroke: st(ink, 1.0pt))
    txt(X(t), ay1 + 11, str(t), size: 9.5pt)
  }
  for v in (0.96, 0.97, 0.98, 0.99, 1.0) {
    ln((ax0, Y(v)), (ax0 - 6, Y(v)), stroke: st(ink, 1.0pt))
    txt(ax0 - 5, Y(v), if v == 1.0 { "1" } else { str(v) }, size: 8.0pt, anchor: "east")
  }
  txt(12, (ay0 + ay1) / 2, [透射率], size: 9.5pt, angle: 90deg)
  txt((ax0 + ax1) / 2 - 20, 216, [时间 [分钟]], size: 9pt)
  // 浅灰水平网格
  for v in (0.96, 0.97, 0.98, 0.99, 1.0) { draw.line(P(ax0, Y(v)), P(ax1, Y(v)), stroke: st(rgb("#e2e2e2"), 0.6pt)) }

  // UV 开关竖线
  let uvtimes = (2.4, 7.2, 10.4, 13.8, 16.4, 21.2)
  for t in uvtimes { draw.line(P(X(t), ay0), P(X(t), ay1), stroke: st(vline, 1.6pt)) }

  // 阶段文字标签（底部）
  txt(X(2.6), 180, [紫外开启，1.8 mW/cm²], size: 7.6pt, anchor: "west")
  txt(X(7.3), 180, [紫外关闭], size: 7.6pt, anchor: "west")
  txt(X(10.2), 180, [紫外开启，1.8 mW/cm²], size: 7.6pt, anchor: "west")
  txt(X(14.6), 180, [紫外关闭], size: 7.6pt, anchor: "west")
  txt(X(16.6), 180, [紫外开启，2.7 mW/cm²], size: 7.6pt, anchor: "west")
  txt(X(21.3), 180, [紫外关闭], size: 7.6pt, anchor: "west")

  // ---------------- 红色参考曲线 ----------------
  let pred = ()
  for k in range(601) {
    let t = 24 * k / 600
    let v = 1.0002 + (rnd(k * 1.3) - 0.5) * 0.0012
    if t > 7.25 and t < 7.45 { v = 0.985 + 0.02 * calc.abs(t - 7.35) / 0.1 }
    if t > 10.7 and t < 10.9 { v = 0.992 - 0.004 * calc.sin((t - 10.7) / 0.2 * calc.pi) }
    if t > 21.9 and t < 22.25 { v = 0.994 - 0.008 * calc.sin((t - 21.9) / 0.35 * calc.pi) - (if calc.rem(k, 7) == 0 { 0.004 } else { 0 }) }
    pred.push((X(t), Y(v)))
  }
  draw.line(..pred.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.1pt))

  // ---------------- 蓝色样品曲线（三条） ----------------
  for s in range(3) {
    let pts = ()
    for k in range(601) {
      let t = 24 * k / 600
      let noise = (rnd(k * (1.3 + s * 0.7) + s * 50) - 0.5) * 0.0012
      let v = 1.0
      v -= 0.0015 * calc.min(1, t / 2.4)
      if t > 2.4 and t < 7.2 {
        // 第一段 UV：缓慢下降并在 2.8–3.6 处有小台阶/尖刺
        let u = (t - 2.4) / 4.8
        v -= 0.005 * u + 0.0005 * calc.sin(t * 3 + s)
        if t > 2.8 + s * 0.15 and t < 3.5 + s * 0.15 { v -= 0.004 * calc.sin((t - 2.8 - s * 0.15) / 0.7 * calc.pi) }
      } else if t >= 7.2 and t < 10.4 {
        v -= 0.0085 + 0.0002 * (t - 7.2)
        if t < 7.5 { v -= 0.002 * calc.abs(t - 7.35) / 0.15 }
      } else if t >= 10.4 and t < 13.8 {
        let u = (t - 10.4) / 3.4
        v -= 0.0085 + 0.004 * u
        if t > 10.55 and t < 10.85 { v -= 0.011 * calc.sin((t - 10.55) / 0.3 * calc.pi) + (if calc.rem(k, 5) == 0 { 0.005 } else { 0 }) }
      } else if t >= 13.8 and t < 16.4 {
        v -= 0.0195 + (if s == 0 { 0.0015 } else if s == 1 { 0.0 } else { -0.0015 }) + 0.001 * calc.sin(t * 2 + s)
      } else if t >= 16.4 and t < 21.2 {
        let u = (t - 16.4) / 4.8
        v -= 0.0195 + 0.0075 * u
        if t > 21.0 { v -= 0.0008 * calc.sin((t - 21.0) / 0.2 * calc.pi) }
      } else if t >= 21.2 {
        v -= 0.027 + (if s == 0 { 0.0045 } else if s == 1 { 0.001 } else { -0.0025 })
        if t > 21.2 and t < 21.55 { v -= 0.006 * calc.sin((t - 21.2) / 0.35 * calc.pi) + (if calc.rem(k, 3) == 0 { 0.003 } else { 0 }) }
        if t > 21.9 and t < 22.2 { v += 0.002 * calc.sin((t - 21.9) / 0.3 * calc.pi) }
      }
      pts.push((X(t), Y(v + noise)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(blue.darken(s * 8%), 1.2pt))
  }
})
