// =====================================================================
// 图 ch03_fig13 —— 不同 MLFrnn 结构在 1~21 天预测提前期上的平均 MAE
// 原图 923×753：4 条折线，横轴 预测提前期（天），纵轴 平均 MAE（0~0.06）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 753
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let x0 = 62
#let x1 = 900
#let y0 = 24
#let y1 = 536
#let Y(v) = y1 - v / 0.06 * (y1 - y0)
#let X(d) = x0 + 24 + (d - 1) / 20 * (x1 - x0 - 24)

#let blue = (0.0022, 0.0038, 0.0055, 0.0075, 0.0098, 0.012, 0.0142, 0.0165, 0.0188, 0.0212, 0.0235, 0.0258, 0.0282, 0.0305, 0.0328, 0.035, 0.0372, 0.0392, 0.041, 0.0428, 0.0445)
#let orange = (0.0022, 0.004, 0.0058, 0.008, 0.0105, 0.013, 0.0155, 0.018, 0.0208, 0.0235, 0.0262, 0.0288, 0.0318, 0.0348, 0.0378, 0.0408, 0.0438, 0.0465, 0.049, 0.0512, 0.054)
#let gray = (0.0022, 0.0038, 0.0056, 0.0078, 0.0102, 0.0126, 0.015, 0.0175, 0.0202, 0.0228, 0.0255, 0.028, 0.0308, 0.0336, 0.0365, 0.0392, 0.0418, 0.044, 0.046, 0.048, 0.050)
#let yellow = (0.0022, 0.0038, 0.0055, 0.0072, 0.0092, 0.0112, 0.0132, 0.0152, 0.0175, 0.0198, 0.022, 0.0242, 0.0262, 0.0282, 0.0302, 0.0322, 0.034, 0.0358, 0.0375, 0.0392, 0.041)

#let series(data, col) = {
  let pp = ()
  for i in range(data.len()) { pp.push((X(i + 1), Y(data.at(i)))) }
  ln(pp, stroke: (paint: col, thickness: 2pt))
  for i in range(data.len()) { circ(X(i + 1), Y(data.at(i)), 3.2, fill: col, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for i in range(7) {
    let v = i * 0.01
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#cccccc"), thickness: 0.6pt))
    txt(x0 - 8, y, if i == 0 { "0" } else { str(v) }, size: 8.5pt, anchor: "east")
  }
  for d in range(1, 22) { txt(X(d), y1 + 16, str(d), size: 8pt) }
  draw.content(P(18, (y0 + y1) / 2), anchor: "center", text(size: 12pt, rotate(-90deg, reflow: true)[平均 MAE]))
  txt((x0 + x1) / 2, y1 + 52, [预测提前期（天）], size: 12pt)

  series(blue, rgb("#4a86c8"))
  series(orange, rgb("#e0662a"))
  series(gray, rgb("#8a8a8a"))
  series(yellow, rgb("#f0b020"))

  let leg = (
    (60, 612, rgb("#4a86c8"), [MLFrnn（3×3 卷积融合，4 层）]),
    (500, 612, rgb("#e0662a"), [MLFrnn（新融合，2 层）]),
    (60, 644, rgb("#8a8a8a"), [MLFrnn（新融合，3 层）]),
    (500, 644, rgb("#f0b020"), [MLFrnn（新融合，4 层）]),
  )
  for g in leg {
    ln(((g.at(0), g.at(1)), (g.at(0) + 40, g.at(1))), stroke: (paint: g.at(2), thickness: 2pt))
    circ(g.at(0) + 20, g.at(1), 3.2, fill: g.at(2), stroke: none)
    txt(g.at(0) + 48, g.at(1), g.at(3), size: 8.5pt, anchor: "west")
  }
})
