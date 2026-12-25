// ============================================================
// 图 9.10 p 曲线拟合图（KS 检验损失随效应量的变化）
// 原图：ch09_ch09-0364_0_unnamed-chunk-256-1.png（1152×960）
// V 形损失曲线，最小值 d = 0.389 以实心黑点标出。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 960
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 数据映射：效应量 0→192、1→1015；损失 0→730、1→175
#let px(d) = 192 + d * 823
#let py(l) = 730 - l * 555
#let loss(d) = if d <= 0.389 { 0.52 - d * (0.35 / 0.389) } else { 0.17 + 0.71 * calc.pow((d - 0.389) / 0.611, 1.12) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(618, 82, [How well does each effect size fit? (lower is better)], size: 14pt, weight: "bold")

  // ---- 绘图框 ----
  draw.rect(P(156, 157), P(1070, 760), fill: none, stroke: st(ink, 1.2pt))

  // ---- 开放圆点序列 ----
  for i in range(0, 84) {
    let d = 0.005 + i * 0.012
    dot(px(d), py(loss(d)), 4.6, fill: white, stroke: st(ink, 1.2pt))
  }
  // ---- 最小值实心黑点 ----
  dot(px(0.389), py(0.17), 10.5, fill: ink)

  // ---- 注释 ----
  txt(510, 662, [p-curve's estimate of effect size:], size: 12pt)
  txt(510, 712, [d=0.389], size: 14pt)

  // ---- 坐标刻度 ----
  for (d, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) {
    ln((px(d), 760), (px(d), 780), stroke: st(ink, 1.1pt))
    txt(px(d), 822, lab, size: 14pt)
  }
  for (l, lab) in ((1.0, "1.0"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0.0")) {
    ln((136, py(l)), (156, py(l)), stroke: st(ink, 1.1pt))
    txt(112, py(l), lab, size: 13pt, angle: -90deg)
  }
  txt(48, 458, [Loss (D stat in KS test)], size: 14pt, angle: -90deg)
  txt(612, 868, [Effect size], size: 14pt)
  txt(612, 908, [Cohen-d], size: 14pt)
})
