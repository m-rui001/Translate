// =====================================================================
// 图 4.9 —— 四阶空间格式的稳定性判据（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig4.9.png（1049×806 px）
//
// 黑色曲线为式（4.31）右端随 kΔx/π 的变化：
//   (6/8)[sin(kΔx) - sin(2kΔx)] 对应的稳定界曲线；
// 红线标出其最小值 0.729（位于 kΔx/π ≈ 0.57），即库朗数上限。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1049
#let H = 806
#let u = 13.4 / W
#set page(width: 13.4cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))
#let c-ink = rgb("#1a1a1a")
#let c-red = rgb("#d62728")

#let curve-pts = (
    (101, 24), (126, 46), (140, 183), (154, 316), (168, 393), (182, 442),
    (196, 478), (210, 504), (224, 524), (238, 540), (252, 552), (266, 563),
    (280, 572), (294, 579), (308, 586), (322, 592), (336, 597), (350, 601),
    (364, 605), (378, 608), (392, 612), (406, 614), (420, 616), (434, 619),
    (448, 620), (462, 622), (476, 624), (490, 626), (504, 626), (518, 628),
    (532, 628), (546, 629), (560, 629), (630, 632), (644, 632), (658, 631),
    (672, 631), (686, 630), (700, 630), (714, 629), (728, 628), (742, 626),
    (756, 625), (770, 624), (784, 621), (798, 619), (812, 616), (826, 612),
    (840, 609), (854, 604), (868, 598), (882, 591), (896, 582), (910, 571),
    (924, 556), (938, 537), (952, 508), (966, 466), (980, 390), (994, 235),
    (1008, 199), (1020, 24),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标框与刻度 ----
  draw.line(P(101, 679), P(1020, 679), stroke: 1pt + c-ink)
  draw.line(P(101, 679), P(101, 24), stroke: 1pt + c-ink)
  draw.line(P(101, 24), P(1020, 24), stroke: 1pt + c-ink)
  draw.line(P(1020, 24), P(1020, 679), stroke: 1pt + c-ink)
  for i in range(0, 11) {
    let x = 101 + 919 * i / 10
    draw.line(P(x, 679), P(x, 670), stroke: 0.8pt + c-ink)
    draw.line(P(x, 24), P(x, 33), stroke: 0.8pt + c-ink)
    let lab = if i == 0 [0] else if i == 10 [1.0] else [.#i]
    draw.content(P(x, 705), text(size: 13pt)[#lab])
  }
  for i in range(0, 11) {
    let y = 679 - 646 * i / 10
    draw.line(P(101, y), P(110, y), stroke: 0.8pt + c-ink)
    draw.line(P(1020, y), P(1011, y), stroke: 0.8pt + c-ink)
    draw.content(P(88, y), text(size: 13pt)[#i], anchor: "east")
  }

  // ---- 主曲线 ----
  draw.line(..curve-pts.map(((x, y)) => P(x, y)), stroke: 1.8pt + c-ink)

  // ---- 红色：最小稳定库朗数 0.729 ----
  let ymin = 679 - 646 * 0.729 / 10
  draw.line(P(101, 628), P(624, 628), stroke: 1.6pt + c-red)
  draw.line(P(624, 628), P(624, 679), stroke: 1.6pt + c-red)
  draw.content(P(48, 628), text(size: 12pt, fill: c-red)[0.729])
  draw.content(P(602, 666), text(size: 12pt, fill: c-red)[0.57])

  // ---- 轴标题与纵轴公式 ----
  draw.content(P(560, 768), text(size: 16pt)[$k Delta x \/ pi$])
  draw.content(P(44, 352), rtext(-90deg, text(size: 13pt)[$6\/8[sin(k Delta x) - sin(2 k Delta x)]$]))
})
