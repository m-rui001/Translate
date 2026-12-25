// =====================================================================
// 图 1.4 —— 夜侧扇区等离子体密度随 L 壳层的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig1_4.png（640×684 px）
// 内容：纵轴为质子密度（cm^-3，10^-2–10^5 对数），横轴为 L 壳层（1–7）；
//       四条曲线对应不同活动指数 Kp：Kp<1+（粗虚线）、Kp=2（粗实线）、
//       Kp=3（细实线）、Kp=4–5（点线）。
// 曲线控制点按原图像素位置量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 640
#let H = 684
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // 绘图区：x: 100–585 对应 L=1–7；y: 620（10^-2）→ 42（10^5）
  let x0 = 100
  let x1 = 585
  let yb = 620
  let yt = 42
  let X(L) = x0 + (L - 1) / 6 * (x1 - x0)
  let Y(logd) = yb - (logd + 2) / 7 * (yb - yt)

  // 坐标框与刻度
  draw.rect(P(x0, yt, u), P(x1, yb, u), fill: none, stroke: (paint: ink, thickness: lw(1.2, u)))
  for L in range(1, 8) {
    let xx = X(L)
    draw.line(P(xx, yb, u), P(xx, yb - 10, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(xx, yt, u), P(xx, yt + 10, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, yb + 22, u), anchor: "center", text(font: pfont, size: 8.5pt)[#L])
  }
  for e in range(-2, 6) {
    let yy = Y(e)
    draw.line(P(x0, yy, u), P(x0 + 10, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.line(P(x1, yy, u), P(x1 - 10, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(x0 - 12, yy, u), anchor: "east", text(font: pfont, size: 9pt)[10#super[#e]])
  }
  draw.content(P((x0 + x1) / 2, yb + 52, u), anchor: "center", text(font: pfont, size: 10pt)[L 壳层])
  // 纵轴标题（左上两行，与原图一致）
  draw.content(P(44, 100, u), anchor: "center", text(font: pfont, size: 8.5pt)[质子密度])
  draw.content(P(44, 128, u), anchor: "center", text(font: pfont, size: 8.5pt)[(cm#super[-3])])

  // 数据点 (L, 密度) → 像素坐标 (X(L), Y(log10 密度))
  let conv(ps) = ps.map(p => (X(p.at(0)), Y(calc.log(p.at(1)) / calc.log(10))))

  // ---------- 四条曲线（按原图趋势逐段量取控制点） ----------
  // Kp<1+：粗虚线，直到 L≈5.5 仍维持 10^3，随后陡降
  let c-kp1 = (
    (1.15, 8000), (1.5, 3800), (2.0, 4200), (2.5, 2500), (3.0, 2800),
    (3.5, 2000), (4.0, 1200), (4.5, 700), (5.0, 350), (5.5, 120),
    (5.8, 25), (6.0, 1.2), (6.4, 0.5), (6.8, 0.35), (7.0, 0.3),
  )
  curve(conv(c-kp1), u, color: ink, w: lw(1.6, u), dash: (5pt, 3pt))

  // Kp=2：粗实线，L≈4.6 处陡降
  let c-kp2 = (
    (1.15, 10000), (1.5, 3800), (2.0, 3600), (2.5, 2300), (3.0, 2800),
    (3.5, 1800), (3.8, 1400), (4.1, 700), (4.3, 400), (4.5, 150),
    (4.65, 3), (4.8, 0.4), (5.2, 0.15), (5.6, 0.16), (6.0, 0.14), (6.5, 0.12), (7.0, 0.08),
  )
  curve(conv(c-kp2), u, color: ink, w: lw(1.7, u))

  // Kp=3：细实线，L≈3.75 处陡降
  let c-kp3 = (
    (1.15, 10000), (1.5, 4500), (2.0, 3800), (2.5, 2000), (3.0, 2800),
    (3.4, 1800), (3.6, 1000), (3.72, 300), (3.8, 0.6), (4.0, 0.3),
    (4.3, 0.15), (4.8, 0.12), (5.3, 0.18), (5.8, 0.07), (6.3, 0.06), (7.0, 0.04),
  )
  curve(conv(c-kp3), u, color: ink, w: lw(0.9, u))

  // Kp=4–5：点线，L≈3.5 处骤降，之后在 1 cm^-3 附近平缓
  let c-kp4 = (
    (1.15, 6500), (1.5, 5000), (2.0, 3500), (2.5, 2200), (3.0, 2400),
    (3.3, 1900), (3.45, 1200), (3.5, 2.2), (3.8, 0.7), (4.2, 0.8),
    (4.8, 0.85), (5.4, 0.9), (5.75, 0.75), (5.9, 0.65), (6.1, 0.25), (6.5, 0.2), (7.0, 0.15),
  )
  curve(conv(c-kp4), u, color: ink, w: lw(1.1, u), dash: (1pt, 2pt))

  // ---------- 图例（右上） ----------
  let lx0 = 340
  let lx1 = 510
  let ly(yy) = yy
  draw.line(P(lx0, ly(58), u), P(lx1, ly(58), u), stroke: (paint: ink, thickness: lw(1.6, u), dash: (5pt, 3pt)))
  draw.content(P(lx1 + 10, ly(58), u), anchor: "west", text(font: pfont, size: 8.5pt)[K#sub[P] \< 1#super[+]])

  draw.line(P(lx0, ly(92), u), P(lx1, ly(92), u), stroke: (paint: ink, thickness: lw(1.7, u)))
  draw.content(P(lx1 + 10, ly(92), u), anchor: "west", text(font: pfont, size: 8.5pt)[K#sub[P]=2])

  draw.line(P(lx0, ly(122), u), P(lx1, ly(122), u), stroke: (paint: ink, thickness: lw(0.9, u)))
  draw.content(P(lx1 + 10, ly(122), u), anchor: "west", text(font: pfont, size: 8.5pt)[K#sub[P]=3])

  draw.line(P(lx0, ly(152), u), P(lx1, ly(152), u), stroke: (paint: ink, thickness: lw(1.1, u), dash: (1pt, 2pt)))
  draw.content(P(lx1 + 10, ly(152), u), anchor: "west", text(font: pfont, size: 8.5pt)[K#sub[P]=4-5])
})
