// actor-critic 基本结构：Critic 与 Actor 通过 delta 与回报 r 交互
#set page(width: 14cm, height: 4.96cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(364, 129, wcm: 14.0)
#let (P, rect, arr, txt, pl) = (K.P, K.rect, K.arr, K.txt, K.pl)
#context canvas({
  draw.rect(P(0,0), P(364,129), fill: white, stroke: none)
  // 两个方框：Critic 红、Actor 蓝，渐变中心亮
  rect(16, 18, 130, 84, fill: rgb("#e87878"), stroke: st(rgb("#b02020"), 1.4pt))
  rect(16, 18, 130, 84, fill: rgb("#ffffff33"), stroke: none)
  rect(200, 18, 314, 84, fill: rgb("#6a7de0"), stroke: st(rgb("#2030b0"), 1.4pt))
  txt(73, 48, [评论者], size: 14pt)
  txt(257, 48, [行动者], size: 14pt)
  // 箭头与文字
  arr((130, 40), (200, 40))
  txt(165, 34, [δ], size: 11pt)
  arr((314, 51), (350, 51))
  txt(330, 36, [输出], size: 9pt)
  // 回报反馈 r 绕底部回到 Critic
  pl(((350, 51), (374, 51), (374, 112), (8, 112), (8, 51), (16, 51)), stroke: st(ink, 1.0pt))
  arr((8, 51), (16, 51))
  txt(165, 108, [r], size: 11pt, style: "italic")
  // Critic 到 Actor 左侧回线（δ 的输入）
  arr((200, 60), (150, 60))
})
