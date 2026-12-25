// 空间注意侧向交互：Spatial、Object 与 V1（features x location）三框及眼输入
#set page(width: 10cm, height: 10.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(300, 323, wcm: 10.0)
#let (P, txt, rect, ln, arr, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve, K.circle)
#context canvas({
  draw.rect(P(0,0), P(300,323), fill: white, stroke: none)
  // Spatial 蓝框
  rect(20, 18, 110, 82, fill: rgb("#f0f0f8"), stroke: st(ink, 2.0pt)); rect(24, 22, 106, 78, fill: rgb("#8080f0"), stroke: none); txt(65, 44, [空间], size: 10pt)
  // Object 绿框
  rect(190, 18, 282, 82, fill: rgb("#f0f8f0"), stroke: st(ink, 2.0pt)); rect(194, 22, 278, 78, fill: rgb("#40c040"), stroke: none); txt(236, 44, [客体], size: 10pt)
  // V1 青框
  rect(60, 140, 240, 280, fill: rgb("#e0f8f8"), stroke: st(ink, 2.0pt))
  rect(64, 144, 236, 276, fill: rgb("#30c0c0"), stroke: none)
  txt(150, 190, [V1], size: 14pt)
  txt(150, 220, [（特征 ×], size: 11pt)
  txt(150, 244, [位置）], size: 11pt)
  // 双向箭头
  for (x1, x2) in ((90, 80), (120, 105)) { arr((x1, 82), (x2, 140), t: 1.6pt, scale: 0.45); arr((x2 + 6, 140), (x1 + 6, 82), t: 1.6pt, scale: 0.45) }
  for (x1, x2) in ((210, 200), (240, 225)) { arr((x1, 82), (x2, 140), t: 1.6pt, scale: 0.45); arr((x2 + 6, 140), (x1 + 6, 82), t: 1.6pt, scale: 0.45) }
  arr((110, 52), (190, 52), t: 1.6pt, scale: 0.45); arr((190, 62), (110, 62), t: 1.6pt, scale: 0.45)
  // 底部眼睛输入
  curve(((150, 318), (120, 296), (180, 296)), stroke: st(ink, 1.6pt), close: true)
  circle(150, 304, 5, fill: white, stroke: st(ink, 1.4pt)); circle(150, 304, 2, fill: ink)
  ln((150, 280), (150, 296), stroke: st(ink, 1.4pt))
  arr((150, 292), (150, 280), t: 1.4pt, scale: 0.4)
})
