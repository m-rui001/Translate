// 扩散示意：两侧盒子中的红/蓝粒子，中间双向扩散箭头
#set page(width: 12cm, height: 7.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 363
#let H = 228
#let K = kit(W, H, wcm: 12.0)
#let (P, txt, rect, ln, arr, circle) = (K.P, K.txt, K.rect, K.ln, K.arr, K.circle)
#let red = rgb("#e53935")
#let blue = rgb("#3949ab")
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 外框与中间隔板
  rect(24, 28, 340, 200, stroke: st(ink, 1.6pt))
  ln((182, 28), (182, 200), stroke: st(ink, 1.6pt))
  // 左侧粒子
  for (x, y, c) in ((64, 96, blue), (98, 126, red), (70, 150, red), (130, 150, blue), (144, 96, blue), (36, 116, blue)) {
    circle(x, y, 7, fill: c, stroke: none)
  }
  // 右侧粒子
  for (x, y, c) in ((236, 70, red), (250, 100, red), (274, 124, blue), (300, 140, red), (330, 146, red), (214, 140, blue), (238, 160, red), (264, 176, blue)) {
    circle(x, y, 7, fill: c, stroke: none)
  }
  // 两个反向扩散箭头
  arr((160, 110), (204, 110), t: 1.2pt, scale: 0.45)
  arr((204, 134), (160, 134), t: 1.2pt, scale: 0.45)
})
