// ============================================================
//  图：皮层运动区之间的连接（FoN_OER_35-3_Cortical-Motor-Connections，1281x~450）
//  感觉系统 -> 后顶叶皮层 -> 前运动区 / 前额叶皮层 / 辅助运动区；
//  前额叶与辅助运动区相互联系并投射到前运动区，前运动区与辅助
//  运动区投射到初级运动皮层；辅助运动区经胼胝体投射到对侧。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  T(P(120, 200), [感觉系统], size: 14pt, anchor: "start")
  ARR(P(120, 230), P(250, 230), stroke: 1.8pt + black, scale: 0.42)
  T(P(320, 200), [后顶叶], size: 14pt, anchor: "start")
  T(P(320, 228), [皮层], size: 14pt, anchor: "start")
  // 后顶叶分叉到三项
  draw.line(P(450, 210), P(500, 210), stroke: 1.8pt + black)
  ARR(P(500, 210), P(540, 90), stroke: 1.8pt + black, scale: 0.42)
  ARR(P(500, 210), P(540, 210), stroke: 1.8pt + black, scale: 0.42)
  ARR(P(500, 210), P(540, 330), stroke: 1.8pt + black, scale: 0.42)
  T(P(720, 80), [前运动区], size: 14pt)
  T(P(720, 210), [前额叶皮层], size: 14pt)
  T(P(720, 340), [辅助], size: 14pt)
  T(P(720, 368), [运动区], size: 14pt)
  // 前运动 -> 初级运动
  ARR(P(870, 90), P(960, 180), stroke: 1.8pt + black, scale: 0.42)
  T(P(1020, 200), [初级运动], size: 14pt)
  T(P(1020, 228), [皮层], size: 14pt)
  // 辅助运动 -> 前运动
  ARR(P(800, 300), P(800, 130), stroke: 1.8pt + black, scale: 0.42)
  // 前额叶 <-> 前运动
  ARR(P(720, 160), P(720, 110), stroke: 1.8pt + black, scale: 0.42)
  // 前额叶 <-> 辅助运动
  ARR(P(720, 250), P(720, 310), stroke: 1.8pt + black, scale: 0.42)
  // 辅助运动 -> 初级运动
  ARR(P(840, 330), P(1000, 240), stroke: 1.8pt + black, scale: 0.42)
  // 对侧辅助运动
  draw.line(P(720, 400), P(720, 490), stroke: 1.8pt + black)
  ARR(P(720, 490), P(720, 400), stroke: 1.8pt + black, scale: 0.42)
  T(P(760, 450), [交叉中线经], size: 13pt, anchor: "start")
  T(P(760, 478), [体胼胝体], size: 13pt, anchor: "start")
  T(P(720, 540), [辅助], size: 14pt)
  T(P(720, 568), [运动区], size: 14pt)
  T(P(720, 596), [(对侧)], size: 14pt)
})
