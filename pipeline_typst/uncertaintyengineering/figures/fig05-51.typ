// =====================================================================
// 图 5.51 —— 传递率 V (a) 与相位 ψ (b) 随频率 f 的响应（实验 vs 模型）
// 原图：figures/fig05-51.png（922×462）
// 说明：黑线为实验（含高频噪声），灰线为模型；曲线按原图趋势量取近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 922
#let H = 462
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm + 0.41 * 1cm, height: H * u * 1cm + 0.50 * 1cm + 0.41 * 1cm, margin: 0.46cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)

#let pi = calc.pi

// 左图：传递率 V
#let X1(f) = 98 + (f - 1) / 24 * 332
#let Y1(v) = 405 - v * 375
// 右图：相位 ψ
#let X2(f) = 560 + (f - 1) / 24 * 345
#let Y2(p) = 380 - p / pi * 342

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 传递率 ============
  draw.line(P(98, 405), P(430, 405), stroke: st(1pt, black))
  draw.line(P(98, 405), P(98, 28), stroke: st(1pt, black))
  for f in (0, 5, 10, 15, 20, 25) {
    let px = X1(if f == 0 { 1 } else { f })
    if f == 0 {
      // 轴原点标 0（1 Hz 处对齐到原点）
      txt(98, 432, "0", size: 12pt)
    } else {
      draw.line(P(px, 405), P(px, 413), stroke: st(0.8pt, black))
      txt(px, 432, str(f), size: 12pt)
    }
  }
  for i in range(6) {
    let v = i * 0.2
    draw.line(P(98, Y1(v)), P(90, Y1(v)), stroke: st(0.8pt, black))
    txt(78, Y1(v), if i == 0 { "0" } else if i == 5 { "1" } else { str(v) }, size: 12pt)
  }
  txt(264, 455, [频率 $f$（Hz）], size: 12pt, style: "italic")
  txt(26, 220, [传递率 $V$], size: 12pt, rot: 90deg, style: "italic")

  // 模型曲线（灰，平滑）
  let model = ((1, 0.86), (2, 0.87), (3, 0.92), (3.6, 0.94), (4.5, 0.94), (5.5, 0.90),
    (6.5, 0.83), (8, 0.68), (10, 0.52), (12, 0.35), (14, 0.24), (16, 0.18),
    (19, 0.13), (22, 0.11), (25, 0.10))
  let expv = ((1, 0.73), (1.4, 0.84), (2, 0.89), (3, 0.93), (3.5, 0.95), (4, 0.93),
    (5, 0.93), (6, 0.88), (8, 0.68), (10, 0.50), (12, 0.32), (14, 0.25),
    (16, 0.21), (18, 0.17), (20, 0.13), (22, 0.11), (25, 0.09))
  let interp(x, tab) = {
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
  // 灰模型
  let pm = ()
  for i in range(0, 240) {
    let f = 1 + i * 0.1
    if f > 25 { break }
    pm.push(P(X1(f), Y1(interp(f, model))))
  }
  draw.line(..pm, stroke: st(0.9pt, rgb("#9a9a9a")))
  // 黑实验（含噪声）
  let pe = ()
  for i in range(0, 2400) {
    let f = 1 + i * 0.01
    if f > 25 { break }
    let v = interp(f, expv)
    let noise = 0.006 * calc.sin(f * 17) + 0.004 * calc.sin(f * 43) + 0.003 * calc.sin(f * 91)
    // 3.8~5 Hz 附近轻微抖动
    if f > 3.6 and f < 5.2 { noise += 0.012 * calc.sin(f * 25) }
    pe.push(P(X1(f), Y1(v + noise)))
  }
  draw.line(..pe, stroke: st(0.8pt, black))
  // 文字标注与引线
  txt(300, 210, [试验], size: 12pt, style: "italic")
  draw.line(P(298, 222), P(214, 340), stroke: st(0.8pt, black))
  txt(356, 256, [模型], size: 12pt, style: "italic")
  draw.line(P(340, 268), P(248, 330), stroke: st(0.8pt, black))

  // ============ (b) 相位 ============
  draw.line(P(560, 380), P(905, 380), stroke: st(1pt, black))
  draw.line(P(560, 380), P(560, 30), stroke: st(1pt, black))
  for f in (0, 5, 10, 15, 20, 25) {
    let px = X2(if f == 0 { 1 } else { f })
    if f == 0 {
      txt(560, 406, "0", size: 12pt)
    } else {
      draw.line(P(px, 380), P(px, 388), stroke: st(0.8pt, black))
      txt(px, 406, str(f), size: 12pt)
    }
  }
  // y 刻度 π/2, π
  draw.line(P(560, Y2(pi / 2)), P(552, Y2(pi / 2)), stroke: st(0.8pt, black))
  txt(526, Y2(pi / 2), [$pi \/ 2$], size: 12pt)
  draw.line(P(560, Y2(pi)), P(552, Y2(pi)), stroke: st(0.8pt, black))
  txt(532, Y2(pi), [$pi$], size: 12pt)
  txt(532, 367, [0], size: 12pt)
  txt(732, 455, [频率 $f$（Hz）], size: 12pt, style: "italic")
  txt(498, 215, [相位 $psi$], size: 12pt, rot: 90deg, style: "italic")

  // 灰模型相位
  let phmodel = ((1, 0.10), (1.5, 0.12), (2.5, 0.17), (3.5, 0.24), (5, 0.33), (7, 0.44),
    (9, 0.52), (11, 0.59), (13, 0.66), (15, 0.72), (17, 0.77), (19, 0.81),
    (21, 0.85), (23, 0.90), (25, 0.95))
  let pm2 = ()
  for i in range(0, 240) {
    let f = 1 + i * 0.1
    if f > 25 { break }
    pm2.push(P(X2(f), Y2(interp(f, phmodel) * pi)))
  }
  draw.line(..pm2, stroke: st(0.8pt, rgb("#9a9a9a")))
  // 黑实验相位（锯齿噪声，幅值随频率增大）
  let pe2 = ()
  for i in range(0, 3000) {
    let f = 1 + i * 0.008
    if f > 25 { break }
    let base = interp(f, phmodel)
    let noise = 0.02 * calc.sin(f * 23) + 0.015 * calc.sin(f * 57)
    if f < 2.5 { noise += 0.05 * calc.sin(f * 38) }
    if f > 17 { noise += 0.06 * calc.sin(f * 31) + 0.03 * calc.sin(f * 71) }
    pe2.push(P(X2(f), Y2(calc.clamp(base + noise, 0, 0.995) * pi)))
  }
  draw.line(..pe2, stroke: st(0.8pt, black))
})
