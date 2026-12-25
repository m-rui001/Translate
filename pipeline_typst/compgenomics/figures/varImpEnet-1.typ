// 弹性网络模型变量重要性棒棒糖图（Importance 0..100，前 10 个基因）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 基因与重要性（自上而下按原图）
#let genes = (
  ("NSUN7", 100), ("FERMT1", 62), ("TIMP1", 61), ("AQP5", 60), ("TMEM100", 57),
  ("NCRNA00093", 48), ("TOM1L1", 46), ("SAMD11", 45), ("TNFRSF11B", 42), ("EVC2", 34),
)
#let x0 = 228
#let x1 = 886
#let ytop = 96
#let ybot = 800
#let px(v) = x0 + (v - 26) / 80 * (x1 - x0)
#let rowy(i) = ytop + (i + 0.5) * (ybot - ytop) / genes.len()

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, ytop), P(x1, ybot), fill: white, stroke: 2.2pt + black)
  for (i, (g, imp)) in genes.enumerate() {
    let yy = rowy(i)
    draw.line(P(x0, yy), P(px(imp), yy), stroke: 2.4pt + black)
    draw.circle(P(px(imp), yy), radius: 9.0 * u, fill: rgb("#2b6fe0"), stroke: none)
    draw.content(P(x0 - 14, yy), text(size: 9.9pt)[#g], anchor: "east")
  }
  for v in (40, 60, 80, 100) {
    draw.line(P(px(v), ytop), P(px(v), ytop - 16), stroke: 2pt + black)
    draw.content(P(px(v), ybot + 52), text(size: 12.0pt)[#v], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 908), text(size: 13.5pt)[Importance], anchor: "center")
})
