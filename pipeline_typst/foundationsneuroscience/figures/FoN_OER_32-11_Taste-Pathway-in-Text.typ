// ============================================================
//  图：味觉通路流程（FoN_OER_32-11_Taste-Pathway-in-Text，1281x~400）
//  舌与咽喉 ->（第 VII、IX、X 对脑神经）-> 孤束核（脑干）
//  -> 丘脑腹后内侧核 -> 初级味觉皮层（额叶与颞叶交界）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 400 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 400), fill: white, stroke: none)

  T(P(230, 230), [舌与喉], size: 13pt)
  ARR(P(330, 228), P(400, 228), stroke: 1.8pt + black, scale: 0.45)
  T(P(510, 230), [孤束核], size: 13pt)
  ARR(P(650, 228), P(720, 228), stroke: 1.8pt + black, scale: 0.45)
  T(P(840, 215), [腹后], size: 13pt)
  T(P(840, 243), [内侧核], size: 13pt)
  ARR(P(950, 228), P(1020, 228), stroke: 1.8pt + black, scale: 0.45)
  T(P(1160, 215), [初级味觉皮层], size: 13pt)

  // 上方：经脑神经 VII、IX、X
  T(P(520, 60), [经脑神经], size: 13pt)
  T(P(520, 88), [神经 VII], size: 13pt)
  T(P(520, 116), [IX, 与 X], size: 13pt)
  ARR(P(505, 135), P(450, 190), stroke: 1.8pt + black, scale: 0.45)
  ARR(P(540, 135), P(590, 190), stroke: 1.8pt + black, scale: 0.45)
  draw.line(P(505, 135), P(540, 135), stroke: 3pt + black)

  // 底部分区标签
  T(P(600, 310), [脑干], size: 14pt)
  T(P(820, 310), [丘脑], size: 14pt)
  T(P(1170, 300), [边界额], size: 13pt)
  T(P(1170, 328), [与颞叶], size: 13pt)
  T(P(1170, 356), [大脑皮层], size: 13pt)
})
