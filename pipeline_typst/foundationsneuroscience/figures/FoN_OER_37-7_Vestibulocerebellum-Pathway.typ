// ============================================================
//  图：前庭小脑通路（FoN_OER_37-7_Vestibulocerebellum-Pathway，1281x~350）
//  前庭核经小脑下脚 -> 前庭小脑（绒球小结叶）-> 小脑下脚 -> 前庭核。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 350 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 350), fill: white, stroke: none)

  // 中线虚线
  for i in range(13) {
    draw.line(P(40 + i * 75, 150), P(80 + i * 75, 150), stroke: 1.4pt + rgb("#999999"))
  }
  T(P(40, 185), [中线], size: 7.5pt, anchor: "start")

  T(P(220, 130), [前庭核], size: 8pt)
  ARR(P(390, 140), P(460, 140), stroke: 1.8pt + black, scale: 0.42)
  T(P(670, 130), [前庭小脑], size: 8pt)
  ARR(P(880, 140), P(950, 140), stroke: 1.8pt + black, scale: 0.42)
  T(P(1140, 130), [前庭核], size: 8pt)

  // 小脑下脚标签（两处）
  for x in (300, 980) {
    T(P(x, 20), [经下], size: 8pt)
    T(P(x, 48), [小脑], size: 8pt)
    T(P(x, 76), [脚], size: 8pt)
    draw.line(P(x - 40, 90), P(x - 30, 140), stroke: 1.8pt + black)
    draw.line(P(x + 40, 90), P(x + 30, 140), stroke: 1.8pt + black)
  }
})
