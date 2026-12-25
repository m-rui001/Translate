// =====================================================================
// 图 ch03_fig12 —— 不同 MLFrnn 结构在 1~21 天预测提前期上的平均 RMSE
// 原图 923×739：4 条折线（蓝/橙/灰/黄），横轴 预测提前期（天），
// 纵轴 平均 RMSE（0~0.07），图例位于底部
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 739
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let x0 = 62
#let x1 = 900
#let y0 = 24
#let y1 = 522
#let Y(v) = y1 - v / 0.07 * (y1 - y0)

// 四组数据（day 1..21）
#let blue = (0.003, 0.0046, 0.0066, 0.009, 0.0115, 0.014, 0.0165, 0.019, 0.0215, 0.024, 0.0265, 0.029, 0.0315, 0.0345, 0.0372, 0.040, 0.0425, 0.0448, 0.0472, 0.050, 0.053)
#let orange = (0.003, 0.0048, 0.007, 0.0098, 0.0128, 0.0158, 0.019, 0.022, 0.0252, 0.0285, 0.0318, 0.0352, 0.039, 0.0428, 0.0468, 0.0508, 0.0542, 0.0575, 0.061, 0.064, 0.0668)
#let gray = (0.003, 0.0045, 0.0068, 0.0092, 0.0118, 0.0145, 0.0172, 0.020, 0.0228, 0.0258, 0.0288, 0.032, 0.0352, 0.0385, 0.0418, 0.045, 0.048, 0.051, 0.054, 0.057, 0.060)
#let yellow = (0.003, 0.0048, 0.007, 0.009, 0.011, 0.013, 0.0155, 0.018, 0.0205, 0.023, 0.0255, 0.0282, 0.031, 0.0335, 0.036, 0.0385, 0.041, 0.0435, 0.046, 0.048, 0.0505)

// 横坐标（day 1~21）
#let X(d) = x0 + 24 + (d - 1) / 20 * (x1 - x0 - 24)

// 绘制一条带圆点标记的折线
#let series(data, col) = {
  let pp = ()
  for i in range(data.len()) { pp.push((X(i + 1), Y(data.at(i)))) }
  ln(pp, stroke: (paint: col, thickness: 2pt))
  for i in range(data.len()) { circ(X(i + 1), Y(data.at(i)), 3.2, fill: col, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线与 y 刻度
  for i in range(8) {
    let v = i * 0.01
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#cccccc"), thickness: 0.6pt))
    txt(x0 - 8, y, if i == 0 { "0" } else { str(v) }, size: 8.5pt, anchor: "east")
  }
  // x 刻度 1~21
  for d in range(1, 22) {
    txt(X(d), y1 + 16, str(d), size: 8pt)
  }
  // 轴标题
  draw.content(P(18, (y0 + y1) / 2), anchor: "center", text(size: 12pt, rotate(-90deg, reflow: true)[平均 RMSE]))
  txt((x0 + x1) / 2, y1 + 52, [预测提前期（天）], size: 12pt)

  // 四条折线
  series(blue, rgb("#4a86c8"))
  series(orange, rgb("#e0662a"))
  series(gray, rgb("#8a8a8a"))
  series(yellow, rgb("#f0b020"))

  // 图例（两列两行）
  let leg = (
    (60, 596, rgb("#4a86c8"), [MLFrnn（3×3 卷积融合，4 层）]),
    (500, 596, rgb("#e0662a"), [MLFrnn（新融合，2 层）]),
    (60, 628, rgb("#8a8a8a"), [MLFrnn（新融合，3 层）]),
    (500, 628, rgb("#f0b020"), [MLFrnn（新融合，4 层）]),
  )
  for g in leg {
    ln(((g.at(0), g.at(1)), (g.at(0) + 40, g.at(1))), stroke: (paint: g.at(2), thickness: 2pt))
    circ(g.at(0) + 20, g.at(1), 3.2, fill: g.at(2), stroke: none)
    txt(g.at(0) + 48, g.at(1), g.at(3), size: 8.5pt, anchor: "west")
  }
})
