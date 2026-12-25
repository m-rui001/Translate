// =====================================================================
// 图 11.10 —— 水蒸气质量分数 m_H2O 随温度 T 的变化
// 原图：figures/fig11-10.png（1267×1038）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1267
#let H = 1038
#let wcm = 12.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt, lang: "zh", region: "cn")

#let brown = rgb("#7b1a1a")
#let X0 = 175.0
#let X1 = 1200.0
#let Y0 = 30.0
#let Y1 = 845.0
#let px(T) = X0 + T / 100 * (X1 - X0)
#let py(v) = Y1 - v * (Y1 - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  rect(X0, Y0, X1, Y1, stroke: st(ink, 2.6pt))
  // 网格
  for T in range(10, 100, step: 10) {
    pl(((px(T), Y0), (px(T), Y1)), stroke: st(ink, 1.0pt))
  }
  for i in range(1, 10) {
    let v = i * 0.1
    pl(((X0, py(v)), (X1, py(v))), stroke: st(ink, 1.0pt))
  }
  // 轴刻度
  for T in range(0, 101, step: 20) {
    pl(((px(T), Y1), (px(T), Y1 + 16)), stroke: st(ink, 2.0pt))
    txt(px(T), Y1 + 42, str(T), size: 10pt)
  }
  for i in range(0, 6) {
    let v = i * 0.2
    pl(((X0 - 14, py(v)), (X0, py(v))), stroke: st(ink, 2.0pt))
    txt(X0 - 24, py(v), if i == 0 { [0] } else if i == 5 { [1.0] } else { str(v) }, size: 10pt, anchor: "east")
  }
  // 标题
  txt(45, (Y0 + Y1) / 2, rotate(-90deg, reflow: true)[水蒸气质量分数 $m_("H"_2"O")$], size: 11pt,)
  txt((X0 + X1) / 2, 990, [Temperature, T (°C)], size: 11pt)

  // 曲线
  let pts = ()
  for i in range(0, 101) {
    let T = i
    // 饱和蒸汽质量分数随温度近似指数上升：20°C≈0.014, 60°C≈0.13, 80°C≈0.35, 100°C=1.0
    let v = calc.min(1.0, calc.pow(T / 100, 3.25) * 1.0 + 0.0)
    pts.push((px(T), py(v)))
  }
  curve(pts, stroke: st(brown, 3.2pt))
})
