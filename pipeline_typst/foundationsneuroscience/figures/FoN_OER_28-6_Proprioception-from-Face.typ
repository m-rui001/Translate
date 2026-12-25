// ============================================================
//  图：面部本体感觉通路流程图（FoN_OER_28-6_Proprioception-from-Face，1281x~500）
//  三叉神经中脑核 → 小脑；以及经丘脑腹后内侧核 → 初级躯体感觉皮层。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let arr(x1, y, x2) = {
  draw.line(P(x1, y), P(x2, y), stroke: 1.6pt + black)
  draw.line(..(P(x2 - 8, y - 5), P(x2, y), P(x2 - 8, y + 5)), close: true, fill: black, stroke: none)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  T(P(100, 130), [外周], size: 11pt)
  T(P(100, 160), [面部与头部], size: 11pt)
  // 经颅神经 V 的箭头
  T(P(230, 80), [经脑神经], size: 11pt)
  T(P(230, 110), [神经 V], size: 11pt)
  ARR(P(260, 130), P(330, 175), stroke: 1.6pt + black, scale: 0.45)
  arr(190, 185, 330)
  // 三叉神经中脑核
  T(P(520, 170), [中脑], size: 11pt)
  T(P(520, 198), [三叉核团], size: 11pt)
  T(P(520, 265), [脑干], size: 11pt)
  // 分支 1：→ 小脑（向上）
  draw.line(P(640, 170), P(720, 170), P(720, 90), stroke: 1.8pt + black)
  ARR(P(720, 90), P(760, 90), stroke: 1.8pt + black, scale: 0.45)
  T(P(830, 90), [小脑], size: 11pt, anchor: "start")
  // 分支 2：→ 丘脑腹后内侧核
  draw.line(P(640, 190), P(720, 190), P(720, 265), stroke: 1.8pt + black)
  ARR(P(720, 265), P(760, 265), stroke: 1.8pt + black, scale: 0.45)
  T(P(860, 250), [腹后], size: 11pt, anchor: "start")
  T(P(860, 278), [内侧核], size: 11pt, anchor: "start")
  T(P(810, 350), [丘脑], size: 11pt)
  // → 初级躯体感觉皮层
  arr(980, 265, 1040)
  T(P(1150, 250), [初级躯体感觉], size: 11pt, anchor: "start")
  T(P(1150, 278), [皮层], size: 11pt, anchor: "start")
  T(P(1150, 365), [顶叶], size: 11pt, anchor: "start")
  T(P(1150, 395), [大脑皮层], size: 11pt, anchor: "start")
})
