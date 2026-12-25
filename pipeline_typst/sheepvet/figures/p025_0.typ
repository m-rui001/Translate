// =====================================================================
// p025_0 —— 置信区间宽度随样本量变化的曲线图
// 原图：p025_0.jpg（975×563）
// 内容：横轴 Sample size (n) 0–50，纵轴 Confidence interval (95%) 0–40，
//       深红色单调下降曲线（样本量越大，95% 置信区间越窄）。
// 说明：坐标按原图像素量取（左上原点、y 向下），由 _kit 换算并翻转 y。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 975
#let H = 563
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "DejaVu Sans", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 配色
#let axis-col = rgb("#9a9a9a")
#let line-col = rgb("#9e1b2c")

// 坐标换算：样本量 n ∈ [0, 50] → 像素 x；置信区间 CI ∈ [0, 40] → 像素 y
#let X(n) = 137 + n * 15.25
#let Y(v) = 432 - v * 9.55

// 曲线数据点（按原图像素中心线量取，n, CI）
#let pts = (
  (2.6, 37.4), (2.9, 34.7), (3.2, 29.5), (3.6, 24.3), (4.1, 20.5),
  (4.6, 18.0), (5.2, 15.9), (6.0, 14.0), (7.0, 12.1), (8.2, 10.6),
  (9.6, 9.6), (11.4, 8.7), (13.6, 7.9), (16.0, 7.2), (19.0, 6.5),
  (23.0, 5.9), (28.0, 5.3), (34.0, 4.6), (41.0, 3.8), (50.0, 3.0),
)

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  // x 轴（带小刻度），y 轴
  draw.line(P(133, Y(0)), P(910, Y(0)), stroke: st(axis-col, 0.7pt))
  draw.line(P(133, Y(0)), P(133, 42), stroke: st(axis-col, 0.7pt))
  for i in range(0, 6) {
    let x = 133 + i * 152.5
    draw.line(P(x, Y(0)), P(x, Y(0) + 6), stroke: st(axis-col, 0.7pt))
    if i > 0 { txt(x, Y(0) + 22, str(i * 10), size: 9.5pt) }
  }
  txt(133, Y(0) + 22, [0], size: 9.5pt)
  for i in range(0, 5) {
    let y = Y(i * 10)
    draw.line(P(121, y), P(133, y), stroke: st(axis-col, 0.7pt))
    txt(115, y, str(i * 10), size: 9.5pt, anchor: "east")
  }

  // 轴标题
  txt(527, 520, [样本量 (n)], size: 10.5pt)
  txt(76, 230, [置信区间 (95%)], size: 10.5pt, angle: -90deg)

  // ---------------- 曲线 ----------------
  pl(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(line-col, 1.9pt))
})
