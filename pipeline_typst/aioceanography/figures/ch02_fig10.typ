// =====================================================================
// 图 ch02_fig10 —— 温度递归预测的 RMSE 与偏差随递归步数变化
// 原图 608×486：横轴 递归步 1~30，纵轴 温度（°C），两条曲线
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 608
#let H = 486
#let wcm = 11.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 坐标区
#let x0 = 62
#let x1 = 574
#let y0 = 24
#let y1 = 432
// 数据域：x 1~30，y -0.1~1.2
#let X(v) = x0 + (v - 1) / 29 * (x1 - x0)
#let Y(v) = y1 - (v + 0.1) / 1.3 * (y1 - y0)

// RMSE 曲线采样（单调上升趋缓）
#let rmse = ((1, 0.30), (3, 0.42), (5, 0.50), (8, 0.61), (11, 0.71), (14, 0.80), (17, 0.88), (20, 0.94), (23, 0.99), (26, 1.03), (30, 1.06))
// Bias 虚线（接近 0，缓慢上升）
#let bias = ((1, 0.02), (5, 0.00), (10, 0.015), (15, 0.035), (20, 0.055), (25, 0.075), (30, 0.09))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 边框
  rect(x0, y0, x1, y1, fill: white, stroke: 0.8pt)

  // y 轴刻度 -0.1 ~ 1.2，步长 0.2（含 -0.1 与 0）
  let yl = (-0.1, 0, 0.2, 0.4, 0.6, 0.8, 1, 1.2)
  for v in yl {
    let y = Y(v)
    ln(((x0, y), (x0 + 5, y)), stroke: 0.7pt)
    txt(x0 - 5, y, str(v), size: 8pt, anchor: "east")
    ln(((x1 - 5, y), (x1, y)), stroke: 0.7pt)
  }
  // x 轴刻度 1,5,10,...,30
  let xl = (1, 5, 10, 15, 20, 25, 30)
  for v in xl {
    let x = X(v)
    ln(((x, y1), (x, y1 - 5)), stroke: 0.7pt)
    txt(x, y1 + 14, str(v), size: 8pt)
    ln(((x, y0), (x, y0 + 5)), stroke: 0.7pt)
  }
  // 坐标轴标题
  draw.content(P(18, (y0 + y1) / 2), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[温度（°C）]))
  txt((x0 + x1) / 2, y1 + 38, [递归步], size: 9pt)

  // RMSE 实线（平滑插值折线）
  let rp = ()
  for p in rmse { rp.push((X(p.at(0)), Y(p.at(1)))) }
  ln(rp, stroke: (paint: black, thickness: 0.9pt))
  // Bias 虚线
  let bp = ()
  for p in bias { bp.push((X(p.at(0)), Y(p.at(1)))) }
  ln(bp, stroke: (paint: black, thickness: 0.8pt), dash: "dashed")

  // 图例
  ln(((466, 168), (500, 168)), stroke: (paint: black, thickness: 0.9pt))
  txt(506, 168, [RMSE], size: 8.5pt, anchor: "west")
  ln(((466, 190), (500, 190)), stroke: (paint: black, thickness: 0.8pt), dash: "dashed")
  txt(506, 190, [Bias], size: 8.5pt, anchor: "west")
})
