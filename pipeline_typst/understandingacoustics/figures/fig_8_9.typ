// =====================================================================
// 图 8.9 —— 声学-电学类比：声质量（声感）L 的等效电感网络
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_9.png（717×192 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 192
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 顶部 Û 箭头
  draw.line(P(170, 44), P(455, 44), stroke: 1.5pt + ink)
  draw.line(P(455, 44), P(434, 34), stroke: 1.5pt + ink)
  draw.line(P(455, 44), P(434, 54), stroke: 1.5pt + ink)
  draw.content(P(310, 24), text(size: 15pt)[$hat(U)$], anchor: "center")

  // 左端 p̂ 与引线
  draw.content(P(18, 132), text(size: 15pt)[$hat(p)$], anchor: "center")
  draw.line(P(38, 128), P(212, 128), stroke: 1.3pt + ink)
  // 右端 p̂ − Δp̂ 与引线
  draw.line(P(456, 128), P(620, 128), stroke: 1.3pt + ink)
  draw.content(P(670, 132), text(size: 15pt)[$hat(p) - Delta hat(p)$], anchor: "center")

  // 中间螺线管（声质量 L）
  let n = 6
  let x0 = 214
  let dx = 38
  let cy = 128
  for i in range(0, n) {
    let xa = x0 + i * dx
    // 每个线圈为半椭圆弧（上拱）
    for j in range(0, 20) {
      let a1 = calc.pi * j / 20
      let a2 = calc.pi * (j + 1) / 20
      draw.line(
        P(xa + dx / 2 - dx / 2 * calc.cos(a1), cy - 22 * calc.sin(a1) + 11),
        P(xa + dx / 2 - dx / 2 * calc.cos(a2), cy - 22 * calc.sin(a2) + 11),
        stroke: 1.3pt + ink,
      )
      draw.line(
        P(xa + dx / 2 - dx / 2 * calc.cos(a1), cy + 22 * calc.sin(a1) - 11),
        P(xa + dx / 2 - dx / 2 * calc.cos(a2), cy + 22 * calc.sin(a2) - 11),
        stroke: 1.3pt + ink,
      )
    }
  }
  // 两端连接小弧
  draw.line(P(212, 128), P(214, 139), P(233, 139), stroke: 1.3pt + ink)
  draw.line(P(444, 139), P(460, 139), P(456, 128), stroke: 1.3pt + ink)

  // 下方 L 标签
  draw.content(P(330, 176), text(size: 15pt, style: "italic")[L], anchor: "center")
})
