// ============================================================
// 图 4.1 效应量与标准误关系的概念示意图（Model → 数据）
// 原图：ch04_ch04-0015_0_model_concept_sep.png（751×312）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 751
#let H = 312
#let k = kit(W, H, wcm: 8.5)
#let P = k.P
#let txt = k.txt
#let arr = k.arr

#set page(width: 8.5cm, height: 8.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ----.Model 方框
  draw.rect(P(275, 95), P(609, 210), fill: rgb("#d9d9d9"), stroke: st(ink, 1.3pt))
  txt(442, 152, [Model], size: 16pt)

  // 从模型指向数据的箭头
  arr((275, 145), (180, 145), t: 1.4pt, scale: 0.8)

  // 左侧数据标注
  txt(125, 148, [$hat(theta)_k$], size: 17pt)
  txt(125, 207, [Data], size: 12pt)
})
