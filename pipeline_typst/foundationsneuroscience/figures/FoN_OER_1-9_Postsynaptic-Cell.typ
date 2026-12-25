// ============================================================
//  图：突触后细胞（FoN_OER_1-9_Postsynaptic-Cell，1281x734）
//  绿色突触前末梢自左上方伸来，与突触后神经元的树突形成突触；
//  下方为突触后神经元的胞体、轴突与髓鞘。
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

  // 突触后神经元（标准基底）
  neuron(u, hl: none, soma-white: true)

  // 左上方突触前细胞：粗绿色轴突与分支末梢
  draw.bezier(P(200, 20), P(260, 60), P(300, 90), P(340, 140), stroke: 3.6pt + GREEN)
  draw.bezier(P(340, 140), P(390, 210), P(430, 240), P(470, 250), stroke: 3.4pt + GREEN)
  draw.bezier(P(340, 140), P(350, 200), P(370, 230), P(400, 260), stroke: 3.2pt + GREEN)
  draw.bezier(P(360, 170), P(430, 175), P(470, 185), P(520, 200), stroke: 3.2pt + GREEN)
  draw.bezier(P(300, 90), P(340, 70), P(360, 60), P(380, 40), stroke: 2.6pt + GREEN)
  // 终扣
  for (x, y) in ((470, 250), (400, 260), (520, 200), (380, 40)) {
    draw.circle(P(x, y), radius: 0.13, fill: GREEN, stroke: 0.8pt + rgb("#256b33"))
  }

  // 标签
  T(P(130, 250), [突触前细胞], size: 10.5pt)
  ARR(P(175, 235), P(255, 120), stroke: 0.9pt + black, scale: 0.45)
  T(P(730, 105), [突触后细胞], size: 10.5pt)
  ARR(P(720, 145), P(700, 245), stroke: 0.9pt + black, scale: 0.45)
})
