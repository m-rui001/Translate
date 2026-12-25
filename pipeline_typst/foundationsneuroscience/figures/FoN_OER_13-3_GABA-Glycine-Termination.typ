// ============================================================
//  图：GABA 与甘氨酸的清除（FoN_OER_13-3_GABA-Glycine-Termination，1289x535）
//  左：GABA 由突触前膜与胶质细胞的转运体回收并降解；
//  右：甘氨酸的回收与降解。两栏均标注 Presynaptic membrane
//  与 Postsynaptic membrane with receptors。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 535 / 1289 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1289
#let P(x, y) = (x * u, -y * u)
// 单个末梢面板绘制：x0 为左起点，name 为递质名，chem 为结构式
#let panel(x0, name) = {
  // 突触前末梢（左侧开口）
  draw.bezier(P(x0 + 40, 210), P(x0 + 150, 230), P(x0 + 90, 245), P(x0 + 125, 250), stroke: 2pt + black)
  draw.bezier(P(x0 + 150, 230), P(x0 + 160, 300), P(x0 + 162, 260), P(x0 + 165, 285), stroke: 2pt + black)
  draw.bezier(P(x0 + 160, 300), P(x0 + 130, 350), P(x0 + 155, 325), P(x0 + 145, 345), stroke: 2pt + black)
  draw.bezier(P(x0 + 130, 350), P(x0 + 160, 400), P(x0 + 140, 370), P(x0 + 155, 390), stroke: 2pt + black)
  draw.bezier(P(x0 + 160, 400), P(x0 + 150, 470), P(x0 + 162, 430), P(x0 + 158, 455), stroke: 2pt + black)
  draw.bezier(P(x0 + 150, 470), P(x0 + 40, 500), P(x0 + 110, 490), P(x0 + 80, 498), stroke: 2pt + black)
  draw.bezier(P(x0 + 40, 500), P(x0 + 10, 400), P(x0 + 25, 460), P(x0 + 12, 430), stroke: 2pt + black)
  draw.bezier(P(x0 + 10, 400), P(x0 + 15, 280), P(x0 + 8, 350), P(x0 + 10, 320), stroke: 2pt + black)
  // 囊泡
  for (cx, cy) in ((x0 + 60, 330), (x0 + 55, 420)) {
    draw.circle(P(cx, cy), radius: 0.38, fill: white, stroke: 1.6pt + black)
    for (dx, dy) in ((-10, -10), (10, -8), (-6, 10), (10, 10)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.07, fill: rgb("#3fa9d8"), stroke: 0.7pt + DBLUE)
    }
  }
  // 间隙游离递质
  let nts = ((x0 + 200, 300), (x0 + 240, 360), (x0 + 190, 410), (x0 + 230, 450), (x0 + 280, 390), (x0 + 320, 330), (x0 + 300, 470), (x0 + 340, 420))
  for (x, y) in nts {
    draw.circle(P(x, y), radius: 0.075, fill: rgb("#3fa9d8"), stroke: 0.7pt + DBLUE)
  }
  // 突触后膜与受体
  draw.line(P(x0 + 450, 140), P(x0 + 430, 500), stroke: 2.2pt + black)
  for y in (230, 310, 390, 460) {
    draw.rect(P(x0 + 425, y - 16), P(x0 + 445, y + 16), fill: LORANGE, stroke: 1pt + ORANGE, radius: 0.04)
    draw.line(P(x0 + 425, y), P(x0 + 445, y), stroke: 0.7pt + BROWN)
  }
  // 胶质细胞弧线
  draw.bezier(P(x0 + 120, 120), P(x0 + 300, 90), P(x0 + 200, 100), P(x0 + 260, 90), stroke: 2pt + black)
  draw.bezier(P(x0 + 300, 90), P(x0 + 500, 150), P(x0 + 390, 100), P(x0 + 450, 125), stroke: 2pt + black)
  // 转运体（黄色）
  draw.rect(P(x0 + 280, 105), P(x0 + 320, 145), fill: rgb("#e8e6a0"), stroke: 1.2pt + rgb("#8a8a20"), radius: 0.05)
  draw.rect(P(x0 + 70, 225), P(x0 + 110, 265), fill: rgb("#e8e6a0"), stroke: 1.2pt + rgb("#8a8a20"), radius: 0.05)
  // 标签
  T(P(x0 + 200, 75), [胶质细胞], size: 9.5pt)
  T(P(x0 + 300, 105), [GABA 分解], size: 9.5pt)
  T(P(x0 + 300, 150), [#name transporter], size: 9.5pt)
  T(P(x0 + 200, 210), [Na#super[+]], size: 8.5pt)
  T(P(x0 + 90, 205), [#name breakdown], size: 9.5pt)
  T(P(x0 + 330, 330), [#name], size: 9.5pt)
  T(P(x0 + 150, 505), [突触前膜], size: 9pt)
  T(P(x0 + 470, 520), [带受体的突触后膜], size: 9pt)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1289, 535), fill: white, stroke: none)

  panel(0, [GABA])
  draw.line(P(660, 20), P(660, 515), stroke: 1pt + black)
  panel(670, [甘氨酸])

  // 结构式：GABA（左栏）
  T(P(240, 500), [HO], size: 7.5pt)
  draw.line(P(240, 468), P(270, 468), stroke: 0.9pt + black)
  T(P(280, 458), [O], size: 7.5pt)
  draw.line(P(270, 468), P(282, 458), stroke: 0.7pt + black)
  draw.line(P(270, 468), P(295, 478), stroke: 0.9pt + black)
  draw.line(P(295, 478), P(315, 468), stroke: 0.9pt + black)
  draw.line(P(315, 468), P(335, 478), stroke: 0.9pt + black)
  T(P(345, 478), [NH#sub[2]], size: 7.5pt)
  // 结构式：Glycine（右栏）
  T(P(900, 500), [HO], size: 7.5pt)
  draw.line(P(900, 468), P(930, 468), stroke: 0.9pt + black)
  T(P(940, 458), [O], size: 7.5pt)
  draw.line(P(930, 468), P(942, 458), stroke: 0.7pt + black)
  draw.line(P(930, 468), P(955, 478), stroke: 0.9pt + black)
  T(P(965, 478), [NH#sub[2]], size: 7.5pt)

  // 图例
  draw.circle(P(70, 25), radius: 0.08, fill: rgb("#3fa9d8"), stroke: 0.7pt + DBLUE)
  T(P(100, 25), [神经递质], size: 9pt, anchor: "start")
  draw.rect(P(62, 42), P(78, 68), fill: LORANGE, stroke: 1pt + ORANGE, radius: 0.03)
  T(P(100, 55), [受体], size: 9pt, anchor: "start")
})
