// =====================================================================
// 图 4.31 —— 传递率（dB）随频率比 Ω 变化：结构阻尼比 δ_II 与 DHO 模型对比
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_31.png（796×525 px）
// 实线 δ_II=0.50；点线 δ_II=1.0；虚线 T_DHO。纵轴 10～-40 dB，横轴 0.1～100。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 525
#let Wc = 13.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let ax = 1.3pt + ink
// 绘图区：x=97..760 对应 log10Ω=-1..2；y=14..470 对应 10..-40 dB
#let X(lg) = 97 + (lg + 1) / 3 * 663
#let Y(db) = 14 + (10 - db) / 50 * 456

#let interp(ctrl, lg) = {
  let res = if lg >= ctrl.last().at(0) { ctrl.last().at(1) } else if lg <= ctrl.first().at(0) { ctrl.first().at(1) } else { ctrl.first().at(1) }
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if lg >= x0 and lg <= x1 { res = y0 + (y1 - y0) * (lg - x0) / (x1 - x0) }
  }
  res
}
// δ_II=0.50：峰值约 7 dB，高频 -40 dB/dec
#let c1 = ((-1, 0), (-0.15, 0.2), (0.0, 7), (0.12, 3), (0.3, -6), (0.6, -18), (1, -31), (1.5, -45), (2, -60))
// δ_II=1.0：峰值约 3 dB
#let c2 = ((-1, 0), (-0.15, 0.1), (0.0, 3), (0.1, 2), (0.3, -4), (0.6, -16), (1, -30), (1.5, -45), (2, -60))
// T_DHO：峰值约 1.5 dB
#let c3 = ((-1, 0), (-0.15, 0.1), (0.0, 1.5), (0.1, 1.2), (0.3, -4), (0.6, -15), (1, -29), (1.5, -44), (2, -59))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  draw.line(P(97, 14), P(97, 470), stroke: ax)
  draw.line(P(97, 109), P(760, 109), stroke: 1.0pt + ink) // 0 dB 线

  for db in range(-40, 11, step: 10) {
    let yy = Y(db)
    draw.line(P(97, yy), P(107, yy), stroke: 1.1pt + ink)
    let lbl = if db < 0 { "-" + str(-db) } else { str(db) }
    draw.content(P(90, yy), anchor: "east", text(size: 10pt)[#lbl])
  }
  let xlbls = ("0.1", "1.0", "10.0", "100.0")
  for i in range(0, 4) {
    let xx = X(i - 1)
    draw.line(P(xx, 109), P(xx, 99), stroke: 1.1pt + ink)
    draw.content(P(xx, 117), anchor: "north", text(size: 10pt)[#xlbls.at(i)])
  }

  for (ctrl, st) in (
    (c1, 1.5pt + ink),
    (c2, (paint: ink, thickness: 1.5pt, dash: (1.2pt, 2.8pt))),
    (c3, (paint: ink, thickness: 1.5pt, dash: (6pt, 3pt))),
  ) {
    let pts = ()
    for i in range(0, 241) {
      let lg = -1 + i / 240 * 3
      pts.push(P(X(lg), Y(interp(ctrl, lg))))
    }
    draw.line(..pts, stroke: st, smooth: true)
  }

  // 标注
  draw.content(P(165, 55), anchor: "center", text(size: 10.5pt)[$delta_(II) = 0.50$])
  draw.line(P(230, 58), P(290, 70), stroke: 1.3pt + ink, mark: (end: "stealth", scale: 0.6))
  draw.content(P(165, 235), anchor: "center", text(size: 10.5pt)[$delta_(II) = 1.0$])
  draw.line(P(230, 228), P(300, 190), stroke: 1.3pt + ink, mark: (end: "stealth", scale: 0.6))
  draw.content(P(700, 330), anchor: "center", text(size: 10.5pt)[$T_("DHO")$])
  draw.line(P(655, 318), P(625, 280), stroke: 1.3pt + ink, mark: (end: "stealth", scale: 0.6))

  draw.content(P(30, 250), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[传递率（dB）]))
})
