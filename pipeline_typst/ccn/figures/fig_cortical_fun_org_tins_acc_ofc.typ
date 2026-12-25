// 皮层功能组织示意：外侧额叶 How/What 通路与内侧 ACC/OFC（冷热）示意
#set page(width: 14cm, height: 7.00cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 626
#let H = 313
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, arr, rect, ln, curve, dash) = (K.P, K.txt, K.arr, K.rect, K.ln, K.curve, K.dash)
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 左侧：外侧脑轮廓
  curve(((22, 120), (30, 70), (70, 36), (130, 24), (190, 20), (250, 34), (294, 66), (310, 110),
         (304, 150), (280, 188), (240, 214), (190, 226), (140, 224), (92, 208), (52, 186), (30, 158)), stroke: st(ink, 1.5pt), close: true)
  // 内部虚线分区
  dash((170, 24), (150, 90), d: (3pt, 2pt)); dash((150, 90), (60, 110), d: (3pt, 2pt)); dash((150, 90), (250, 112), d: (3pt, 2pt))
  // 右侧：内侧脑轮廓（冷/热）、ACC/OFC
  curve(((420, 70), (450, 30), (520, 22), (570, 40), (592, 88), (586, 150), (566, 220), (524, 260), (470, 272),
         (440, 240), (432, 190), (444, 150), (426, 112)), stroke: st(ink, 1.5pt), close: true)
  // 文字标注
  txt(80, 100, [如何], size: 10pt, fill: rgb("#1a3fd0"), angle: -18deg)
  txt(96, 118, [(S → R)], size: 7pt, fill: rgb("#1a3fd0"))
  txt(200, 60, [R], size: 9pt, fill: rgb("#1a3fd0"))
  txt(258, 124, [如何\*], size: 9pt, fill: rgb("#1a3fd0"))
  txt(86, 182, [S], size: 8pt, fill: rgb("#1f8a3c"))
  txt(168, 210, [什么], size: 10pt, fill: rgb("#1f8a3c"))
  txt(184, 226, [(S')], size: 7pt, fill: rgb("#1f8a3c"))
  txt(238, 176, [什么\*], size: 9pt, fill: rgb("#1f8a3c"))
  // 数字（TINS 单元编号）
  for (t, x, y) in (("4", 172, 112), ("6", 210, 80), ("8", 238, 70), ("9", 284, 92),
                    ("04/46", 218, 138), ("6", 270, 154), ("44", 218, 168), ("45", 252, 194), ("47", 286, 194), ("10", 310, 180)) {
    txt(x, y, [#t], size: 5.5pt)
  }
  txt(228, 114, [具体], size: 6pt)
  txt(240, 158, [抽象], size: 6pt)
  // How* 方框注释
  rect(310, 150, 396, 196, stroke: st(ink, 0.8pt))
  txt(353, 164, [\* 认知], size: 5.5pt)
  txt(353, 176, [控制与], size: 5.5pt)
  txt(353, 188, [稳健活跃], size: 5.5pt)
  // 内侧脑：Cold/Hot 与 ACC/OFC
  txt(405, 42, [外侧], size: 7pt, angle: 55deg)
  txt(470, 26, [内侧], size: 7pt)
  txt(412, 130, [冷], size: 10pt, fill: rgb("#2346b8"), angle: 70deg)
  txt(560, 96, [热], size: 10pt, fill: rgb("#c62828"), angle: -70deg)
  txt(538, 100, [ACC], size: 8pt, fill: rgb("#c2185b"))
  txt(480, 174, [OFC], size: 8pt, fill: rgb("#8d4a2f"))
  // 绿色/蓝色箭头
  arr((100, 176), (160, 200), col: rgb("#1f8a3c"), t: 1.0pt, scale: 0.4)
  arr((224, 190), (236, 180), col: rgb("#1f8a3c"), t: 1.0pt, scale: 0.4)
  arr((90, 100), (200, 62), col: rgb("#1a3fd0"), t: 1.0pt, scale: 0.4)
  arr((222, 64), (276, 116), col: rgb("#1a3fd0"), t: 1.0pt, scale: 0.4)
})
