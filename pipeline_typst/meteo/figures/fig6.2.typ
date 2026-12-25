// =====================================================================
// 图 6.2 —— 时间中心有限差分的计算相速度与群速度（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig6.2.png（1027×743 px）
//
// 画面要素：
//   * 黑线 c = c_g（恒为 1）；
//   * 蓝线 C_D/c（计算相速度，随 ωΔt 增大而增大）；
//   * 红线 C_Dg/c（计算群速度，随 ωΔt 增大迅速增大并在 ωΔt≈0.88 处超过 2）。
// 曲线数据按原图逐列量取，坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1027
#let H = 743
#let u = 13.2 / W
#set page(width: 13.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#222222")
#let c-red = rgb("#d62728")
#let c-blue = rgb("#2f5597")

#let blue-pts = (
    (160, 618), (178, 618), (196, 609), (214, 608), (232, 608), (250, 607),
    (268, 607), (286, 606), (304, 606), (322, 604), (340, 604), (358, 602),
    (376, 602), (394, 600), (412, 598), (430, 598), (448, 596), (466, 601),
    (484, 595), (502, 592), (520, 588), (538, 586), (556, 584), (574, 581),
    (592, 578), (610, 576), (628, 572), (646, 569), (664, 566), (682, 562),
    (700, 557), (718, 554), (736, 556), (754, 539), (772, 540), (790, 532),
    (808, 525), (826, 518), (844, 510), (862, 501), (880, 491), (898, 479),
    (920, 463), (940, 444), (960, 419), (970, 405), (980, 388), (990, 360),
    (995, 340), (999, 312),
)
#let red-pts = (
    (160, 610), (178, 610), (196, 610), (214, 610), (232, 610), (250, 604),
    (268, 602), (286, 600), (304, 598), (322, 596), (340, 592), (358, 590),
    (376, 586), (394, 582), (412, 578), (430, 573), (448, 567), (466, 555),
    (484, 552), (502, 559), (520, 542), (538, 540), (556, 527), (574, 518),
    (592, 508), (610, 497), (628, 485), (646, 472), (664, 458), (682, 442),
    (700, 426), (718, 400), (736, 384), (754, 366), (772, 344), (790, 304),
    (808, 270), (826, 228), (844, 180), (888, 32),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标框与刻度 ----
  draw.rect(P(139, 30), P(999, 609), stroke: 1.1pt + c-ink)
  // 横轴：0.1 ~ 1.0
  for i in range(1, 11) {
    let x = 139 + 860 * i / 10
    draw.line(P(x, 609), P(x, 617), stroke: 0.9pt + c-ink)
    draw.line(P(x, 30), P(x, 38), stroke: 0.9pt + c-ink)
    draw.content(P(x, 640), text(size: 10pt)[#if i == 10 [1.0] else [.#(i)]])
  }
  // 纵轴：1.0 ~ 2.0，步长 0.1
  let yvals = ("1.0", "1.1", "1.2", "1.3", "1.4", "1.5", "1.6", "1.7", "1.8", "1.9", "2.0")
  for i in range(0, 11) {
    let y = 609 - 579 * i / 10
    draw.line(P(139, y), P(147, y), stroke: 0.9pt + c-ink)
    draw.line(P(999, y), P(991, y), stroke: 0.9pt + c-ink)
    draw.content(P(122, y), text(size: 10pt)[#yvals.at(i)], anchor: "east")
  }

  // ---- c = c_g 黑线 ----
  draw.line(P(139, 609), P(999, 609), stroke: 1.2pt + c-ink)

  // ---- 曲线 ----
  draw.line(..blue-pts.map(((x, y)) => P(x, y)), stroke: 1.3pt + c-blue)
  draw.line(..red-pts.map(((x, y)) => P(x, y)), stroke: 1.3pt + c-red)

  // ---- 曲线标注 ----
  draw.content(P(190, 612), text(size: 9pt, fill: c-blue)[CD/c])
  draw.content(P(180, 628), text(size: 9pt, fill: c-red)[CDg/cg])
  draw.content(P(470, 590), rtext(6deg, text(size: 10pt, fill: c-blue)[CD/c]))
  draw.content(P(480, 552), rtext(10deg, text(size: 10pt, fill: c-red)[CDg/cg]))
  draw.content(P(750, 445), rtext(52deg, text(size: 10pt, fill: c-blue)[CD/c]))
  draw.content(P(760, 385), rtext(58deg, text(size: 10pt, fill: c-red)[CDg/cg]))
  draw.content(P(890, 65), rtext(78deg, text(size: 10pt, fill: c-red)[CDg/cg]))
  draw.content(P(972, 360), rtext(72deg, text(size: 10pt, fill: c-blue)[CD/c]))

  // ---- 轴标题 ----
  draw.content(P(560, 720), text(size: 12pt)[$omega Delta t$])
  draw.content(P(38, 320), rtext(-90deg, text(size: 13pt)[$C_D \/ c$]))
})
