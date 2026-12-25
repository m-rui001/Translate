// 电荷/电势示意：上方 V 与正负号、斜向箭头；下方盒中正负粒子与双向箭头 G
#set page(width: 11cm, height: 12.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 418
#let H = 457
#let K = kit(W, H, wcm: 11.0)
#let (P, txt, rect, ln, arr, circle, curve) = (K.P, K.txt, K.rect, K.ln, K.arr, K.circle, K.curve)
#let red = rgb("#e53935")
#let blue = rgb("#3949ab")
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 上半：极化符号与 V 表示
  txt(165, 60, [+], size: 20pt)
  txt(165, 130, [V], size: 16pt, style: "italic")
  // 大括号状场线
  curve(((180, 100), (155, 130), (155, 150), (170, 165), (155, 180), (155, 200), (180, 230)), stroke: st(ink, 1.8pt))
  // 斜向箭头从 + 到 -
  arr((210, 110), (310, 190), t: 1.6pt, scale: 0.6)
  txt(330, 195, [−], size: 20pt)
  // 下半盒子
  rect(24, 240, 390, 440, stroke: st(ink, 2.0pt))
  ln((206, 240), (206, 440), stroke: st(ink, 1.6pt))
  txt(150, 270, [+], size: 12pt)
  txt(262, 270, [−], size: 12pt)
  // 左盒红色粒子
  for (x, y) in ((56, 310), (88, 346), (60, 386), (100, 412), (132, 348), (170, 394), (120, 378)) {
    circle(x, y, 8, fill: red, stroke: none)
  }
  // 右盒蓝色粒子
  for (x, y) in ((240, 302), (276, 330), (330, 318), (350, 360), (262, 380), (300, 404), (342, 408), (232, 424)) {
    circle(x, y, 8, fill: blue, stroke: none)
  }
  // 中间 G 与双向箭头
  arr((190, 330), (224, 330), t: 1.2pt, scale: 0.45)
  arr((224, 356), (190, 356), t: 1.2pt, scale: 0.45)
  txt(206, 388, [G], size: 10pt)
})
