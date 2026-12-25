// ============================================================
//  图：脑的外部区域（FoN_OER_18-1_External-Brain-Regions，1281x711）
//  大脑外侧面：蓝色为大脑（Cerebrum），标注脑回（Gyrus）与脑沟（Sulcus）、
//  小脑（Cerebellum）、脑干（Brainstem）与脊髓（Spinal cord）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 711 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 711), fill: white, stroke: none)

  brain-lat(u, hl: "cerebrum")

  // 大脑括号
  draw.line(P(250, 78), P(950, 78), stroke: 1.6pt + black)
  draw.line(P(250, 78), P(250, 100), stroke: 1.6pt + black)
  draw.line(P(950, 78), P(950, 100), stroke: 1.6pt + black)
  T(P(600, 50), [大脑], size: 11pt)

  // 标签
  T(P(75, 300), [回], size: 10.5pt)
  ARR(P(125, 305), P(180, 320), stroke: 0.9pt + black, scale: 0.45)
  T(P(85, 390), [沟], size: 10.5pt)
  ARR(P(140, 382), P(185, 368), stroke: 0.9pt + black, scale: 0.45)
  T(P(1110, 405), [小脑], size: 10.5pt, anchor: "start")
  ARR(P(1105, 410), P(1000, 435), stroke: 0.9pt + black, scale: 0.45)
  T(P(335, 600), [脑干], size: 10.5pt)
  ARR(P(420, 590), P(660, 600), stroke: 0.9pt + black, scale: 0.45)
  T(P(1090, 580), [脊髓], size: 10.5pt, anchor: "start")
  ARR(P(1085, 585), P(880, 700), stroke: 0.9pt + black, scale: 0.45)
})
