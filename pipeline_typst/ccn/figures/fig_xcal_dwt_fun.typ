// XCAL 权重变化函数：dW 对 <xy>s 的曲线，负半轴蓝、正半轴红，θd/θp 阈值
#set page(width: 11cm, height: 12.23cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(296, 329, wcm: 11.0)
#let (P, txt, ln, rect, curve, dash, circle) = (K.P, K.txt, K.ln, K.rect, K.curve, K.dash, K.circle)
#context canvas({
  draw.rect(P(0,0), P(296,329), fill: white, stroke: none)
  // 图框
  rect(44, 22, 276, 286, stroke: st(ink, 1.0pt))
  // 过原点水平轴
  ln((44, 190), (276, 190), stroke: st(ink, 1.4pt))
  txt(24, 126, [+dW], size: 11pt, angle: -90deg)
  txt(24, 230, [−dW], size: 11pt, angle: -90deg)
  txt(238, 310, [\<xy\>s], size: 12pt)
  // 阈值竖虚线
  dash((52, 30), (52, 282), d: (2pt, 2pt))
  dash((86, 30), (86, 282), d: (2pt, 2pt))
  dash((118, 30), (118, 282), d: (2pt, 2pt))
  txt(52, 300, [θd], size: 10pt); txt(86, 300, [θp], size: 10pt); txt(118, 310, [θp], size: 10pt)
  // 蓝色下降段（从 θd 到 θp 下方）
  curve(((52, 150), (58, 250), (86, 262), (112, 242)), stroke: st(rgb("#1a3fd0"), 3.0pt))
  // 红/蓝线性上升段（θp 之后经原点）
  curve(((86, 190), (118, 178), (180, 110), (250, 42)), stroke: st(rgb("#d32f2f"), 3.0pt))
  // 原点处变蓝的短段
  curve(((86, 190), (100, 184), (112, 176)), stroke: st(rgb("#1a3fd0"), 3.0pt))
})
