// 突触结构示意：树突棘、突触后受体/通道、突触间隙、突触前囊泡与轴突
#set page(width: 13cm, height: 14.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(505, 549, wcm: 13.0)
#let (P, txt, ln, curve, circle, rect, arr) = (K.P, K.txt, K.ln, K.curve, K.circle, K.rect, K.arr)
#context canvas({
  draw.rect(P(0,0), P(505,549), fill: white, stroke: none)
  // 树突主干（顶部蓝）
  curve(((30, 64), (30, 24), (140, 16), (300, 16), (460, 20), (480, 50), (450, 70), (300, 74), (150, 72)), stroke: st(rgb("#1a3f9a"), 1.2pt), fill: rgb("#a8b8f0"), close: true)
  txt(30, 34, [突触后], size: 7pt); txt(420, 32, [树突], size: 7pt)
  // 树突棘（向下膨大）
  curve(((150, 74), (165, 130), (220, 160), (280, 160), (330, 130), (345, 74)), stroke: st(rgb("#1a3f9a"), 1.2pt), fill: rgb("#b8c4f5"))
  txt(360, 110, [树突棘], size: 7pt); arr((356, 112), (330, 116), t: 0.5pt, scale: 0.3)
  // 突触前末梢（底部红）
  curve(((90, 460), (110, 370), (180, 290), (250, 260), (320, 290), (380, 370), (400, 460), (350, 510), (250, 520), (150, 510)), stroke: st(rgb("#9a1a1a"), 1.2pt), fill: rgb("#f5a0a0"), close: true)
  txt(20, 510, [突触前], size: 7pt); txt(360, 530, [轴突], size: 7pt)
  txt(120, 470, [微管], size: 7pt)
  txt(360, 400, [终末], size: 7pt); txt(360, 412, [纽扣], size: 7pt)
  // 囊泡
  for (x, y) in ((180, 400), (220, 360), (260, 340), (200, 440), (250, 420), (290, 390), (160, 440), (300, 350)) {
    circle(x, y, 9, fill: rgb("#f08080"), stroke: st(rgb("#8a1a1a"), 0.8pt))
  }
  txt(40, 420, [囊泡], size: 7pt); arr((80, 416), (100, 380), t: 0.5pt, scale: 0.3)
  // 间隙与受体
  txt(400, 260, [突触间隙], size: 7pt)
  for (x, col, lbl) in ((170, rgb("#2e9b3a"), [AMPA]), (215, rgb("#c030c0"), [NMDA]), (255, rgb("#30b0c0"), [mGlu])) {
    rect(x, 170, x + 18, 205, fill: col, stroke: st(ink, 0.7pt), radius: 4pt)
    txt(x + 9, 160, lbl, size: 5.5pt)
  }
  rect(350, 170, 380, 200, fill: rgb("#f0a030"), stroke: st(ink, 0.7pt), radius: 8pt)
  txt(365, 158, [VGCC], size: 5.5pt)
  // 递质点
  for i in range(12) { circle(120 + i * 18, 230 + calc.rem(i, 3) * 6, 4, fill: rgb("#e05050")) }
  txt(80, 200, [神经], size: 6pt); txt(80, 212, [递质], size: 6pt); txt(80, 224, [(glutamate)], size: 6pt)
  txt(200, 148, [受体], size: 7pt)
  arr((215, 150), (190, 162), t: 0.5pt, scale: 0.3)
  txt(110, 264, [Na+], size: 7pt); txt(300, 240, [Ca++], size: 7pt); txt(390, 236, [Ca++], size: 7pt)
})
