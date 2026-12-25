// ============================================================
//  图：髓鞘与郎飞结（FoN_OER_1-5_Myelin，1281x734）
//  绿色髓鞘节段包裹轴突，节段之间的裸露间隙为郎飞结。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 734 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 734), fill: white, stroke: none)

  neuron(u, hl: "myelin", soma-white: true)
  hillock(u)

  T(P(255, 360), [轴丘], size: 10pt)
  ARR(P(300, 360), P(535, 372), stroke: 0.9pt + black, scale: 0.45)

  // 髓鞘标签与三条引线
  T(P(835, 215), [髓鞘], size: 10.5pt)
  for x in (870, 960, 1050) {
    ARR(P(835, 235), P(x, 310), stroke: 0.8pt + black, scale: 0.4)
  }
  // 郎飞结标签与三条引线
  T(P(1080, 170), [朗飞结], size: 10.5pt)
  for x in (1065, 1120, 1175) {
    ARR(P(1080, 200), P(x, 330), stroke: 0.8pt + black, scale: 0.4)
  }
  // 下方括号
  draw.line(P(700, 402), P(1215, 402), stroke: 1.2pt + black)
  draw.line(P(700, 402), P(700, 418), stroke: 1.2pt + black)
  draw.line(P(1215, 402), P(1215, 418), stroke: 1.2pt + black)
  T(P(960, 445), [轴突], size: 10.5pt)
})
