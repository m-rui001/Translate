// 图 3.54 不同重建滤波器的时域响应（三幅子图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 1110 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 1110, wcm: 14)
  bg()
  let x0 = 50
  let x1 = 650
  // 三幅子图各自的纵向范围
  let gridpanel(y0, y1, x0, x1) = {
    rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
    for k in range(7) {
      ln(x0 + k * (x1 - x0) / 6, y0, x0 + k * (x1 - x0) / 6, y1, stroke: rgb("#e0e0e0"), lw: 0.5)
    }
    for k in range(5) {
      ln(x0, y0 + k * (y1 - y0) / 4, x1, y0 + k * (y1 - y0) / 4, stroke: rgb("#e0e0e0"), lw: 0.5)
    }
  }
  // 子图 1：sinc 脉冲（x -15..15）
  gridpanel(30, 300, x0, x1)
  let pts = ()
  for i in range(121) {
    let t = -15 + i / 120 * 30
    let v = if calc.abs(t) < 0.01 { 1.0 } else { calc.sin(t * PI / 5) / (t * PI / 5) }
    pts.push((350 + t * 20, 165 - v * 120))
  }
  curve(pts, stroke: rgb("#2b5fb0"), lw: 0.9)
  // 子图 2：带纹波重建曲线（多色）
  gridpanel(350, 620, x0, x1)
  let cols = (rgb("#1f77b4"), rgb("#2ca02c"), rgb("#d62728"))
  for ci in range(3) {
    let cp = ()
    for i in range(81) {
      let t = i / 80 * 8
      let v = 1.2 * calc.sin(t * PI / 4.1) + 0.18 * (ci - 1) * calc.sin(t * 5.3)
      cp.push((x0 + t / 8 * (x1 - x0), 560 - v * 90))
    }
    curve(cp, stroke: cols.at(ci), lw: 0.8)
  }
  // 子图 3：阶梯输出
  gridpanel(670, 930, x0, x1)
  let stairs = ((50, 900), (110, 900), (110, 760), (170, 760), (170, 900), (240, 900), (240, 820), (300, 820), (300, 870), (430, 870), (430, 908), (500, 908), (500, 890), (560, 890), (560, 912), (650, 912))
  pl(stairs, stroke: red, lw: 0.9)
  // 最底部单幅小图（x 0..8）
  gridpanel(980, 1100, x0, x1)
  let p2 = ()
  for i in range(61) {
    let t = i / 60 * 8
    p2.push((x0 + t / 8 * (x1 - x0), 1040 - 1.1 * calc.sin(t * PI / 4.1) * 40))
  }
  curve(p2, stroke: rgb("#2b5fb0"), lw: 0.8)
  let st2 = ((50, 1060), (110, 1060), (110, 1010), (170, 1010), (170, 1060), (240, 1060), (240, 1040), (300, 1040), (300, 1058), (450, 1058), (450, 1090), (520, 1090), (520, 1070), (650, 1070))
  pl(st2, stroke: red, lw: 0.8)
})
