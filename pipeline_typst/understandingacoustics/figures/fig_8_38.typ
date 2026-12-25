// =====================================================================
// 图 8.38 —— 传输线/声学二端口网络：声源、声容 C、并联支路 ΔÛ、串联声感 L
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_38.png（543×265 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 265
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * 0.485 * u, -y * u)  // 横向绘制尺寸按 0.485 缩放到原图宽度
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 声源（两个上下相扣的圆）
  draw.circle(P(40, 106), radius: 30 * u, stroke: 1.3pt + ink, fill: white)
  draw.circle(P(40, 138), radius: 30 * u, stroke: 1.3pt + ink, fill: white)
  // 矩形导线回路
  draw.line(P(40, 62), P(212, 62), stroke: 1.3pt + ink)
  draw.line(P(40, 168), P(40, 218), P(436, 218), stroke: 1.3pt + ink)
  // 顶部线：声源到节点 p̂
  draw.line(P(40, 62), P(212, 62), stroke: 1.3pt + ink)
  draw.circle(P(212, 62), radius: 3.5 * u, fill: ink, stroke: none)
  draw.content(P(142, 40), text(size: 15pt)[$hat(p)$], anchor: "center")

  // 并联电容 C（节点向下）
  draw.line(P(212, 62), P(212, 104), stroke: 1.3pt + ink)
  draw.line(P(168, 114), P(256, 114), stroke: 2.2pt + ink)
  draw.line(P(168, 140), P(256, 140), stroke: 2.2pt + ink)
  draw.line(P(212, 140), P(212, 218), stroke: 1.3pt + ink)
  draw.content(P(142, 128), text(size: 15pt, style: "italic")[C], anchor: "center")

  // 并联支路电流 ΔÛ（向下箭头）
  draw.line(P(290, 94), P(290, 172), stroke: 1.3pt + ink)
  draw.line(P(290, 172), P(281, 154), stroke: 1.3pt + ink)
  draw.line(P(290, 172), P(299, 154), stroke: 1.3pt + ink)
  draw.content(P(316, 126), text(size: 15pt)[$Delta hat(U)$], anchor: "center")

  // 顶部串联声感 L（线圈）
  draw.line(P(212, 62), P(744, 62), stroke: 1.3pt + ink)
  draw.content(P(352, 40), text(size: 15pt)[$hat(U) - Delta hat(U)$], anchor: "center")
  let n = 5
  let x0 = 760
  let dx = 54
  for i in range(0, n) {
    let xc = x0 + i * dx
    for j in range(0, 24) {
      let a1 = 2 * calc.pi * j / 24
      let a2 = 2 * calc.pi * (j + 1) / 24
      draw.line(
        P(xc + dx / 2 + dx / 2 * calc.sin(a1), 62 - 21 * calc.cos(a1)),
        P(xc + dx / 2 + dx / 2 * calc.sin(a2), 62 - 21 * calc.cos(a2)),
        stroke: 1.3pt + ink,
      )
    }
  }
  // 线圈下方 L
  draw.content(P(895, 116), text(size: 15pt, style: "italic")[L], anchor: "center")
  // 右端输出
  draw.line(P(1030, 62), P(1080, 62), stroke: 1.3pt + ink)
  draw.line(P(1080, 62), P(1080, 218), stroke: 1.3pt + ink)
  draw.content(P(1092, 54), text(size: 15pt)[$hat(p) - Delta hat(p)$], anchor: "center")

  // 底部接地（在右竖线底）
  draw.line(P(1048, 218), P(1112, 218), stroke: 1.8pt + ink)
  draw.line(P(1064, 232), P(1098, 232), stroke: 1.5pt + ink)
  draw.line(P(1076, 246), P(1086, 246), stroke: 1.3pt + ink)
  draw.line(P(1080, 246), P(1080, 258), stroke: 1.2pt + ink)
  draw.line(P(1072, 258), P(1088, 258), stroke: 1.2pt + ink)
})
