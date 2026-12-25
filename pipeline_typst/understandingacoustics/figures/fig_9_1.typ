// =====================================================================
// 图 9.1 —— 高斯脉冲分解为向左右传播的两个半脉冲
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_1.png（1118×342 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1118
#let Hp = 342
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let base = 266

#let gauss(cx, w) = x => calc.exp(-calc.pow((x - cx) / w, 2))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 左侧完整高斯脉冲
  draw.line(P(20, base), P(520, base), stroke: 0.8pt + ink)
  let f = gauss(262, 40)
  let M = 160
  for i in range(0, M) {
    let x = 80 + i * 3.6
    draw.line(
      P(x, base - 190 * f(x)), P(x + 3.6, base - 190 * f(x + 3.6)),
      stroke: 1.8pt + ink,
    )
  }

  // 右侧：两个半脉冲（左半向右？实际为一半向左一半向右的波形）
  draw.line(P(600, base), P(1100, base), stroke: 0.8pt + ink)
  let g = gauss(880, 46)
  let M2 = 140
  // 左半脉冲（x 从 620 到 880）
  for i in range(0, M2) {
    let xa = 620 + 260 * i / M2
    let xb = 620 + 260 * (i + 1) / M2
    draw.line(P(xa, base - 190 * g(xa)), P(xb, base - 190 * g(xb)), stroke: 1.8pt + ink)
  }
  // 右半脉冲（x 从 880 到 1100，镜像）
  for i in range(0, M2) {
    let xa = 880 + 220 * i / M2
    let xb = 880 + 220 * (i + 1) / M2
    let ha = 190 * calc.exp(-calc.pow((xa - 880) / 46, 2))
    let hb = 190 * calc.exp(-calc.pow((xb - 880) / 46, 2))
    draw.line(P(xa, base - ha), P(xb, base - hb), stroke: 1.8pt + ink)
  }

  // 向左右传播的粗箭头
  // 左箭头（指向左）
  draw.line(P(760, 314), P(624, 314), stroke: 14pt + ink)
  draw.line(P(612, 314), P(644, 296), stroke: 14pt + ink)
  draw.line(P(612, 314), P(644, 332), stroke: 14pt + ink)
  // 右箭头（指向右）
  draw.line(P(900, 314), P(1036, 314), stroke: 14pt + ink)
  draw.line(P(1048, 314), P(1016, 296), stroke: 14pt + ink)
  draw.line(P(1048, 314), P(1016, 332), stroke: 14pt + ink)
})
