// =====================================================================
// 图 4.26 —— 四种模型编号 q 的偏差 δ 及其不确定度区间：(a) 位移 δ（mm）；
//             (b) 力 δ（kN，每个编号并列两根柱）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-26.png（955×463 px）
// 画面：柱状图向下（负值），灰色柱体配黑色误差棒（带端帽）。
//   (a) 纵轴 0..−20 mm，4 根柱，柱底约 −14.2 / −12.5 / −10.0 / −12.4 mm；
//   (b) 纵轴 0..−8 kN，每个模型编号有两根窄柱（成对对比）。
// 全部柱位置、高度与误差棒端点均由原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 955
#set page(width: 14cm, height: 463 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-bar = rgb("#d0d0d0")

// 一根柱 + 误差棒：x0..x1 为柱左右边界，yb 为柱底（原图像素），
// ey0..ey1 为误差棒上下端，cap 为端帽半宽
#let bar-with-err(x0, x1, yb, ey0, ey1, cap: 9) = {
  draw.rect(P(x0, 17), P(x1, yb), fill: c-bar, stroke: 1.1pt + c-ink)
  let xc = (x0 + x1) / 2
  draw.line(P(xc, ey0), P(xc, ey1), stroke: 1.1pt + c-ink)
  draw.line(P(xc - cap, ey0), P(xc + cap, ey0), stroke: 1.1pt + c-ink)
  draw.line(P(xc - cap, ey1), P(xc + cap, ey1), stroke: 1.1pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(955, 463), fill: white, stroke: none)

  // =================== 面板 (a) ===================
  // 坐标轴：左 x=98，上 y=16（0 mm），下 y=326（−20 mm），15.5 px/mm
  draw.line(P(98, 16), P(452, 16), stroke: 1.2pt + c-ink)
  draw.line(P(98, 326), P(452, 326), stroke: 1.2pt + c-ink)
  draw.line(P(98, 16), P(98, 326), stroke: 1.2pt + c-ink)
  // y 轴刻度标签（0/−5/−10/−15/−20）
  for k in range(5) {
    let val = -5 * k
    let yy = 16 + 15.5 * (5 * k)
    draw.line(P(90, yy), P(98, yy), stroke: 0.9pt + c-ink)
    draw.content(P(84, yy), text(size: 11pt)[#val], anchor: "east")
  }
  // x 轴刻度与模型编号 1..4
  for (i, xc) in (169.5, 240.5, 311.5, 382).enumerate() {
    draw.line(P(xc, 326), P(xc, 336), stroke: 1.0pt + c-ink)
    draw.content(P(xc, 354), text(size: 11pt)[#(i + 1)], anchor: "center")
  }
  // 四根柱 + 误差棒（柱底、误差端点由原图像素量取：y=16 为 0）
  bar-with-err(141, 198, 236.5, 198, 274)
  bar-with-err(212, 269, 210.5, 121, 300)
  bar-with-err(283, 340, 171.5, 104, 239)
  bar-with-err(353, 411, 209.5, 113, 305)

  // 轴标题
  draw.content(P(26, 170), text(size: 11pt, style: "italic", rotate(-90deg, reflow: true)[δ in mm]), anchor: "center")
  draw.content(P(275, 408), text(size: 13pt)[模型编号 $q$], anchor: "center")
  draw.content(P(275, 450), text(size: 11pt)[(a)], anchor: "center")

  // =================== 面板 (b) ===================
  // 坐标轴：左 x=586，上 y=16（0 kN），下 y=326（−8 kN），38.75 px/kN
  draw.line(P(586, 16), P(940, 16), stroke: 1.2pt + c-ink)
  draw.line(P(586, 326), P(940, 326), stroke: 1.2pt + c-ink)
  draw.line(P(586, 16), P(586, 326), stroke: 1.2pt + c-ink)
  for k in range(5) {
    let val = -2 * k
    let yy = 16 + 38.75 * (2 * k)
    draw.line(P(578, yy), P(586, yy), stroke: 0.9pt + c-ink)
    draw.content(P(572, yy), text(size: 11pt)[#val], anchor: "east")
  }
  for (i, xc) in (631, 719.5, 808, 896.5).enumerate() {
    draw.line(P(xc, 326), P(xc, 336), stroke: 1.0pt + c-ink)
    draw.content(P(xc, 354), text(size: 11pt)[#(i + 1)], anchor: "center")
  }
  // 四组成对窄柱 + 误差棒
  bar-with-err(608, 629, 80.5, 64, 97, cap: 8)
  bar-with-err(633, 654, 88, 75, 100, cap: 8)
  bar-with-err(696, 717, 177.5, 76, 278, cap: 8)
  bar-with-err(722, 743, 171.5, 94, 248, cap: 8)
  bar-with-err(785, 806, 125, 96, 153, cap: 8)
  bar-with-err(810, 831, 131.5, 102, 160, cap: 8)
  bar-with-err(874, 894, 171.5, 66, 277, cap: 8)
  bar-with-err(899, 920, 172, 89, 255, cap: 8)

  draw.content(P(512, 170), text(size: 11pt, style: "italic", rotate(-90deg, reflow: true)[δ in kN]), anchor: "center")
  draw.content(P(760, 408), text(size: 13pt)[模型编号 $q$], anchor: "center")
  draw.content(P(760, 450), text(size: 11pt)[(b)], anchor: "center")
})
