// =====================================================================
//  图 ch15_fig05 —— 阈值开关神经元的膜电位振荡波形
//  每个周期由 −1.5 V 缓慢爬升，在 ~0.5 V 处快速复位；时间轴 0–1.0×10^-5 s
//  原图：figures/ch15_fig05.png（685×443）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 443, wcm: 13.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 13.0cm, height: 443 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 443), fill: white, stroke: none)

  let x0 = 78
  let x1 = 648
  let y0 = 30
  let y1 = 358
  let X(t) = x0 + t * (x1 - x0)
  let Y(v) = y1 - (v + 1.5) / 2.0 * (y1 - y0) // v: -1.5 .. 0.5
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt))
  for v in (-1.5, -1.0, -0.5, 0, 0.5) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 - 5, y), stroke: st(ink, 0.7pt))
    txt(x0 - 8, y, [#(calc.round(v, digits: 1))], size: 9pt, anchor: "east")
  }
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let x = X(t)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: st(ink, 0.7pt))
    txt(x, y1 + 18, [#(calc.round(t, digits: 1))], size: 9pt)
  }
  txt(364, 420, [时间 [s]], size: 11pt)
  txt(x1 + 28, y1 + 8, [×10⁻⁵], size: 10pt)
  txt(x0 - 30, 190, [膜电压 [V]], size: 11pt, angle: 90deg)

  // 锯齿状振荡：周期 0.0535e-5，上升 0.045，快速下降
  let bluec = rgb("#4a90c8")
  let pts = ()
  for k in range(20) {
    let t0 = k * 0.0535
    if t0 > 1.0 { break }
    pts.push((X(t0), Y(-1.5)))
    // 指数爬升
    for j in range(1, 10) {
      let f = j / 10
      let t = t0 + f * 0.049
      let v = -1.5 + 1.95 * f * f * f
      pts.push((X(calc.min(t, 1.0)), Y(v)))
    }
    let t1 = calc.min(t0 + 0.049, 1.0)
    pts.push((X(t1), Y(0.5)))
    pts.push((X(calc.min(t1 + 0.001, 1.0)), Y(-1.5)))
  }
  pl(pts, stroke: st(bluec, 1.0pt))
})