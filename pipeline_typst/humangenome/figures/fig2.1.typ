// 图 2.1 —— 插画：卡通原始人（作者手绘）
// 原图 630×1302
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 630
#let H = 1302
#let wcm = 9.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#0c1a3a")
  let skin = rgb("#f6e3d6")
  let shirt = rgb("#f2f2f2")
  let pants = rgb("#bfc0c6")
  // 头
  pl(((200, 40), (330, 25), (390, 45), (410, 140), (390, 200), (360, 230), (230, 235), (185, 180), (170, 90)), fill: skin, stroke: st(o, 11pt), close: true)
  // 牛角状耳朵
  pl(((120, 160), (85, 120), (110, 95), (160, 120), (170, 155)), fill: skin, stroke: st(o, 10pt), close: true)
  pl(((420, 140), (450, 80), (490, 75), (500, 110), (470, 160)), fill: skin, stroke: st(o, 10pt), close: true)
  for (x, y) in ((100, 120), (115, 135), (120, 115), (455, 105), (470, 95)) { ln((x, y), (x + 6, y + 16), stroke: st(o, 6pt)) }
  // 眉眼
  ln((240, 115), (300, 135), stroke: st(o, 12pt)); ln((330, 120), (360, 105), stroke: st(o, 12pt))
  circle(275, 145, 9, fill: o, stroke: none); circle(340, 135, 9, fill: o, stroke: none)
  // 嘴（方下颌）
  pl(((180, 185), (200, 245), (280, 260), (360, 255), (390, 195), (370, 180), (300, 190), (230, 175)), fill: skin, stroke: st(o, 9pt), close: true)
  for x in (220, 250, 280, 310, 345) { ln((x, 215), (x + 8, 245), stroke: st(o, 6pt)) }
  // 身体（白背心）
  pl(((175, 270), (160, 290), (190, 380), (140, 520), (165, 640), (450, 640), (470, 520), (440, 380), (420, 290), (380, 270)), fill: shirt, stroke: st(o, 11pt), close: true)
  // 手臂
  pl(((160, 285), (85, 360), (55, 500), (40, 600), (70, 650), (140, 660), (150, 560), (175, 440), (185, 350)), fill: skin, stroke: st(o, 11pt), close: true)
  pl(((420, 280), (500, 350), (540, 500), (545, 620), (520, 660), (460, 650), (455, 560), (440, 450), (420, 350)), fill: skin, stroke: st(o, 11pt), close: true)
  // 手臂补丁与纹身
  pl(((95, 440), (130, 420), (145, 445), (110, 465)), fill: rgb("#f0a0a0"), stroke: st(o, 8pt), close: true)
  pl(((480, 355), (520, 345), (530, 390), (490, 400)), fill: rgb("#c8d8b0"), stroke: st(o, 8pt), close: true)
  curve(((505, 365), (520, 380), (505, 390)), stroke: st(o, 5pt))
  // 腋下淡黄
  circle(200, 480, 20, fill: rgb("#f5e6b0").transparentize(40%), stroke: none)
  circle(445, 480, 20, fill: rgb("#f5e6b0").transparentize(40%), stroke: none)
  // 短裤
  pl(((160, 630), (150, 780), (320, 790), (335, 700), (350, 790), (470, 780), (460, 630)), fill: pants, stroke: st(o, 12pt), close: true)
  // 裤脚
  rect(150, 745, 315, 790, fill: pants, stroke: st(o, 12pt))
  rect(335, 745, 480, 790, fill: pants, stroke: st(o, 12pt))
  // 膝盖爱心
  for x in (235, 400) {
    curve(((x - 20, 700), (x - 35, 675), (x - 15, 665), (x, 680), (x + 15, 665), (x + 35, 675), (x + 20, 700), (x, 715)), stroke: st(o, 8pt), close: true, fill: pants)
  }
  // 腿
  rect(175, 790, 300, 860, fill: skin, stroke: st(o, 12pt))
  rect(345, 790, 455, 860, fill: skin, stroke: st(o, 12pt))
  // 脚（鞋）
  rect(165, 815, 310, 865, fill: pants, stroke: st(o, 12pt))
  rect(340, 815, 465, 865, fill: pants, stroke: st(o, 12pt))
  // 签名
  txt(600, 800, "LP", size: 8.2pt, anchor: "east")
})
