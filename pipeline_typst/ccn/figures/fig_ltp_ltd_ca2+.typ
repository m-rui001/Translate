// LTP/LTD 与 [Ca2+]i 的关系曲线及 θ-、θ+ 阈值
#set page(width: 11cm, height: 6.49cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(285, 168, wcm: 11.0)
#let (P, txt, arr, ln, curve, dash, circle) = (K.P, K.txt, K.arr, K.ln, K.curve, K.dash, K.circle)
#context canvas({
  draw.rect(P(0,0), P(285,168), fill: white, stroke: none)
  let ox = 50.0; let oy = 100.0
  arr((ox, oy), (260, oy), scale: 0.45)
  arr((ox, oy), (ox, 10), scale: 0.45)
  arr((ox, oy), (ox, 160), scale: 0.45)
  txt(28, 100, [LTD], size: 10pt, anchor: "end")
  txt(28, 60, [LTP], size: 10pt, anchor: "end")
  txt(250, 118, [[Ca2+]], size: 12pt)
  txt(264, 112, [i], size: 6pt)
  txt(258, 118, [2+], size: 6pt)
  // 曲线：先下凹（LTD）再 S 形上升（LTP）
  curve(((ox, 92), (62, 110), (76, 130), (94, 134), (112, 122), (126, 100), (136, 72), (146, 40), (158, 20), (180, 16)), stroke: st(rgb("#3949ab"), 2.0pt))
  // 阈值虚线
  dash((88, 100), (88, 150), d: (2pt, 2pt)); dash((150, 100), (150, 150), d: (2pt, 2pt))
  txt(88, 18, [θ−], size: 10pt)
  txt(150, 18, [θ+], size: 10pt)
})
