// 图 2.105 —— 插画：爱丽丝追赶红皇后（红皇后假说，作者手绘）
// 原图 700×400
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 700
#let H = 400
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  // 简化线描：左侧爱丽丝奔跑
  curve(((80, 80), (110, 70), (130, 85), (145, 120), (135, 160), (100, 175), (60, 170), (35, 150), (25, 110), (45, 85), (80, 80)), stroke: st(o, 2pt))
  curve(((50, 110), (20, 90), (5, 60)), stroke: st(o, 2pt))
  curve(((100, 170), (70, 240), (40, 300), (55, 310), (85, 250), (130, 200), (160, 260), (180, 310), (200, 300), (180, 230), (160, 180)), stroke: st(o, 2pt))
  circle(85, 125, 4, fill: o, stroke: none); circle(120, 120, 4, fill: o, stroke: none)
  curve(((90, 145), (110, 155), (130, 145)), stroke: st(o, 2pt))
  // 右侧红皇后（穿红袍，黑描边）
  let red = rgb("#e04040")
  curve(((430, 60), (480, 40), (540, 50), (570, 90), (560, 140), (520, 170), (460, 170), (410, 150), (395, 100), (430, 60)), fill: rgb("#f8f8f8"), stroke: st(o, 2pt))
  pl(((400, 80), (470, 50), (520, 70), (560, 100), (590, 160), (620, 300), (560, 320), (500, 280), (450, 250), (420, 180), (380, 120)), fill: red, stroke: st(o, 2pt), close: true)
  // 红皇后奔跑双腿
  curve(((520, 290), (540, 350), (500, 380), (470, 370)), stroke: st(o, 2pt))
  curve(((560, 300), (620, 340), (660, 360), (660, 380)), stroke: st(o, 2pt))
  // 王冠
  pl(((480, 55), (490, 20), (515, 45), (540, 15), (545, 55)), stroke: st(o, 2pt), fill: rgb("#f0c020"), close: true)
  circle(470, 95, 4, fill: o, stroke: none); circle(500, 100, 4, fill: o, stroke: none)
  curve(((470, 125), (490, 135), (510, 120)), stroke: st(o, 2pt))
  // 速度线
  for y in (80, 140, 200, 260) {
    ln((150, y), (230, y), stroke: st(o, 1pt))
  }
  txt(350, 385, "It takes all the running you can do, to keep in the same place.", size: 12pt)
})
