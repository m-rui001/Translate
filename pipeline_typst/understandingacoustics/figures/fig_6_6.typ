// =====================================================================
// 图 6.6 —— 矩形与圆形房间模态数随归一化频率 f 的线性关系（散点+拟合）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_6.png（714×580 px）
// 数据点按原图散点位置逐点量取；拟合公式 N_rect(f)/f = 1.554 f − 0.839, R² = 0.991
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 714
#let Hp = 580
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let ink = luma(20)
#let x0 = 82
#let y0 = 508
#let sx = 104       // 每个 x 单位像素（0..5 对应约 520 px）
#let sy = 73.5      // 每个 y 单位像素（0..7 对应约 514 px）
#let X(v) = x0 + v * sx
#let Y(v) = y0 - v * sy

// 菱形散点
#let diamond(x, y, r: 5) = {
  draw.line(
    P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
    close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, 8), P(x0, 566), stroke: 0.7pt + ink)
  draw.line(P(26, y0), P(710, y0), stroke: 0.7pt + ink)
  // x 刻度 0..5
  for i in range(0, 6) {
    draw.line(P(X(i), y0 - 5), P(X(i), y0 + 5), stroke: 0.6pt + ink)
    draw.content(P(X(i), y0 + 17), text(size: 10pt)[#i], anchor: "center")
  }
  // y 刻度（无数字）
  for j in range(0, 8) {
    draw.line(P(x0 - 5, Y(j)), P(x0 + 5, Y(j)), stroke: 0.6pt + ink)
  }
  // 横轴标签
  draw.content(P(560, y0 + 42), text(size: 10pt)[$f = f_"inc" \/ f_c$], anchor: "center")
  // 纵轴标签（竖排）
  draw.content(P(26, 230), text(size: 10pt, rotate(-90deg)[$N_"rect" (f) \/ f$]), anchor: "center")

  // 散点（按原图量取，长宽比对应该斜率 1.554）
  let pts = (
    (1.0, 0.72), (1.62, 1.38), (1.66, 1.72), (2.20, 2.62), (2.20, 2.98),
    (2.50, 3.20), (2.62, 3.20), (2.80, 3.58), (2.98, 3.66), (3.05, 4.00),
    (3.22, 3.94), (3.36, 4.38), (3.52, 4.28), (3.78, 4.90), (3.95, 5.05),
    (4.12, 5.24), (4.20, 5.52), (4.32, 5.20), (4.38, 5.40), (4.50, 5.62),
    (4.60, 5.50), (4.72, 5.95), (4.82, 6.12), (4.92, 6.38), (5.02, 6.18),
    (5.08, 6.42), (5.18, 6.62),
  )
  for (px, py) in pts {
    diamond(X(px), Y(py))
  }

  // 拟合直线：y = 1.554 x - 0.839
  let xa = 0.0
  let xb = 5.2
  draw.line(P(X(xa), Y(1.554 * xa - 0.839)), P(X(xb), Y(1.554 * xb - 0.839)), stroke: 1.0pt + ink)

  // 公式标注
  draw.content(P(255, 178), text(size: 11pt)[$N_"rect" (f) \/ f = 1.554 thin f - 0.839$], anchor: "west")
  draw.content(P(290, 212), text(size: 11pt)[$R^2 = 0.991$], anchor: "west")
})
