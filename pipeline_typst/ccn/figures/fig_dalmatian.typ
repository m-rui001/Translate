// 斑点狗图片示意（矢量近似：狗身剪影 + 黑色斑点 + 背景纹理）
#set page(width: 14cm, height: 11.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 750
#let H = 600
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, rect, ln, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.curve, K.circle)
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 背景黑斑纹理
  for i in range(90) {
    let x = 20 + calc.rem(i * 97, 700)
    let y = 20 + calc.rem(i * 53, 540)
    let r = 8 + calc.rem(i * 7, 26)
    circle(x, y, r, fill: rgb("#151515"), stroke: none)
  }
  for i in range(40) {
    let x = 40 + calc.rem(i * 61, 680)
    let y = 40 + calc.rem(i * 89, 520)
    circle(x, y, 12 + calc.rem(i * 11, 18), fill: rgb("#f7f7f7"), stroke: none)
  }
  // 狗头（右下，朝右）
  curve(((360, 300), (420, 280), (470, 300), (520, 340), (560, 360), (570, 400), (540, 430), (480, 440),
         (430, 460), (380, 440), (340, 390)), stroke: st(ink, 2.0pt), fill: rgb("#e8e8e8"), close: true)
  // 狗耳
  curve(((420, 300), (400, 360), (420, 410), (450, 360)), stroke: st(ink, 1.6pt), fill: rgb("#1a1a1a"), close: true)
  // 眼与鼻
  circle(510, 370, 5, fill: rgb("#111111"))
  circle(562, 392, 8, fill: rgb("#111111"))
  // 躯干（左下延伸）
  curve(((360, 320), (280, 340), (200, 370), (140, 400), (110, 450), (140, 490), (220, 500),
         (300, 480), (380, 460), (430, 440)), stroke: st(ink, 2.0pt), fill: rgb("#efefef"), close: true)
  // 腿部
  for (x, y) in ((150, 490), (250, 490), (350, 470), (420, 450)) {
    curve(((x, y), (x - 10, y + 70), (x + 14, y + 75), (x + 22, y + 10)), stroke: st(ink, 1.8pt), fill: rgb("#f2f2f2"), close: true)
  }
  // 躯干上的黑斑
  for (x, y, r) in ((200, 390, 20), (260, 420, 16), (320, 390, 22), (370, 350, 18), (160, 440, 14), (300, 450, 12), (440, 410, 16), (480, 390, 12)) {
    circle(x, y, r, fill: rgb("#111111"), stroke: none)
  }
})
