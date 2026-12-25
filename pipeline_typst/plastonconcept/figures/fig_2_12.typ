// =====================================================================
// 图 2.12 —— Fe 与 Ta 均质形核的归一化载荷与形核概率关系（MD 统计）
// 原图：figures/fig_2_12.png（584×433）
// 横轴：归一化载荷 P/R²（10⁻² µN/nm²，0–0.10）；纵轴：形核概率（0–100）。
// 红=Fe，蓝=Ta；圆点为 MD 统计，实线为拟合曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 584
#let H = 433
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

#let c-red = rgb("#e03030")
#let c-blue = rgb("#3a45a8")

#let X(e) = 82 + e / 0.10 * 478
#let Y(v) = 365 - v / 100 * 343

#let smooth(pts, col) = {
  let q = pts.map(p => (X(p.at(0)), Y(p.at(1))))
  // 用分段三次近似：增加平滑密度（线性插值点列）
  draw.line(..q.map(p => P(p.at(0), p.at(1))), stroke: col + 1.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  rect(82, 22, 560, 365, fill: none, stroke: black + 1.4pt)

  // 刻度
  for (k, lab) in ((0, "0.00"), (1, "0.02"), (2, "0.04"), (3, "0.06"), (4, "0.08"), (5, "0.10")) {
    let xx = X(k * 0.02)
    draw.line(P(xx, 365), P(xx, 356), stroke: black + 1.0pt)
    draw.line(P(xx, 22), P(xx, 31), stroke: black + 1.0pt)
    txt(xx, 384, lab, size: 11pt)
  }
  for (k, lab) in ((0, "0.0"), (1, "20.0"), (2, "40.0"), (3, "60.0"), (4, "80.0"), (5, "100.0")) {
    let yy = Y(k * 20)
    draw.line(P(82, yy), P(91, yy), stroke: black + 1.0pt)
    draw.line(P(560, yy), P(551, yy), stroke: black + 1.0pt)
    txt(76, yy, lab, size: 11pt, anchor: "east")
  }
  // 次刻度
  for k in (1, 3, 5, 7, 9) {
    let xx = X(k * 0.01)
    draw.line(P(xx, 365), P(xx, 360), stroke: black + 0.9pt)
  }
  for k in (1, 3, 5, 7, 9) {
    let yy = Y(k * 10)
    draw.line(P(82, yy), P(87, yy), stroke: black + 0.9pt)
  }

  txt((82 + 560) / 2, 410, [Normalized load  $P \/ R^2$ ($10^(-2)$ µN/nm#super[2])], size: 11.5pt)

  // 拟合曲线（Fe 红、Ta 蓝）
  smooth(((0.012, 100), (0.013, 92), (0.015, 83), (0.018, 74), (0.022, 64), (0.028, 54),
          (0.034, 46), (0.042, 39.5), (0.050, 35), (0.060, 30.5), (0.070, 27), (0.080, 24),
          (0.090, 21.5), (0.100, 19.5)), c-red)
  smooth(((0.029, 100), (0.032, 91), (0.036, 82), (0.040, 76), (0.045, 69), (0.050, 63),
          (0.056, 57), (0.062, 52), (0.070, 46.5), (0.080, 40.5), (0.090, 36), (0.100, 31.5)), c-blue)

  // 散点
  for p in ((0.017, 78), (0.032, 49), (0.051, 36), (0.073, 26)) {
    circ(X(p.at(0)), Y(p.at(1)), 6.2, fill: c-red, stroke: none)
  }
  for p in ((0.040, 78), (0.051, 63), (0.061, 53), (0.073, 45), (0.090, 35)) {
    circ(X(p.at(0)), Y(p.at(1)), 6.2, fill: c-blue, stroke: none)
  }

  // 图例
  txt(410, 38, [Fe], size: 13pt)
  circ(472, 38, 6.2, fill: c-red, stroke: none)
  txt(410, 62, [Ta], size: 13pt)
  circ(472, 62, 6.2, fill: c-blue, stroke: none)
})
