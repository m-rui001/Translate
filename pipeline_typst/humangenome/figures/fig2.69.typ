// 图 2.69 —— 隔离分化中的基因树：A. 合并发生在祖先群体 B. 合并发生在各自群体内
// 原图 3352×1477，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3352
#let H = 1477
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2020e0")
  let red = rgb("#e03030")
  let green = rgb("#2fa540")
  let purple = rgb("#b040c0")
  let w = 5pt
  txt(20, 40, "A.", size: 12.7pt); txt(1800, 40, "B.", size: 12.7pt)
  // 群体容器
  let popA(x0, x1) = {
    ln((x0, 110), (x0, 1040), stroke: st(o, w)); ln((x0, 1040), (x0 - 160, 1380), stroke: st(o, w))
    ln((x1, 110), (x1, 1040), stroke: st(o, w)); ln((x1, 1040), (x1 + 160, 1380), stroke: st(o, w))
  }
  popA(210, 920)
  // A 树：底部蓝 7 个，红 7 个
  // 蓝色簇
  let bpts = (60, 120, 175, 230, 290, 360, 430)
  for (i, x) in bpts.enumerate() {
    curve(((x, 1380), (x, 1320), (x + 8, 1280), (x + 30, 1250), (x + 60, 1230)), stroke: st(blue, w))
    circle(x, 1385, 14, fill: blue, stroke: none)
  }
  // 合并树骨架（简化）
  curve(((80, 1250), (200, 1200), (300, 1150), (380, 1080), (420, 950), (430, 820), (440, 750)), stroke: st(blue, w))
  curve(((330, 1240), (400, 1210), (450, 1150)), stroke: st(blue, w))
  curve(((430, 820), (470, 740), (500, 520), (540, 400), (545, 180)), stroke: st(red, w))
  // 红色簇
  let rpts = (650, 710, 765, 820, 875, 925, 975)
  for (i, x) in rpts.enumerate() {
    curve(((x, 1380), (x, 1320), (x - 6, 1290), (x - 20, 1250)), stroke: st(red, w))
    circle(x, 1385, 14, fill: red, stroke: none)
  }
  curve(((640, 1250), (700, 1080), (760, 900), (820, 800), (860, 760), (930, 720), (960, 640), (990, 560), (1000, 420)), stroke: st(red, w))
  curve(((900, 750), (1000, 700)), stroke: st(red, w))
  // 祖先群体段
  curve(((540, 400), (620, 300), (650, 200), (660, 90)), stroke: st(o, w))
  curve(((1000, 420), (900, 340), (780, 260), (700, 180), (660, 90)), stroke: st(o, w))
  // 标注
  curve(((640, 120), (950, 200), (1100, 400)), stroke: st(o, 2.5pt), mark: (end: "stealth", scale: 1.5, fill: o))
  txt(1130, 580, "祖先群体内\n溯祖", size: 11.1pt, anchor: "west")
  curve(((900, 760), (1050, 680), (1150, 600)), stroke: st(o, 2.5pt), mark: (end: "stealth", scale: 1.5, fill: o))
  curve(((1000, 1080), (1100, 1160), (1200, 1240)), stroke: st(o, 2.5pt), mark: (end: "stealth", scale: 1.5, fill: o))
  txt(1160, 1390, "群体内\n溯祖", size: 11.1pt, anchor: "west")
  // B 树（右侧）
  let xoff = 1780
  let popB(x0, x1) = {
    ln((x0 + xoff, 110), (x0 + xoff, 1040), stroke: st(o, w)); ln((x0 + xoff, 1040), (x0 + xoff - 160, 1380), stroke: st(o, w))
    ln((x1 + xoff, 110), (x1 + xoff, 1040), stroke: st(o, w)); ln((x1 + xoff, 1040), (x1 + xoff + 160, 1380), stroke: st(o, w))
  }
  popB(200, 900)
  for (i, x) in bpts.enumerate() {
    curve(((x + xoff, 1380), (x + xoff, 1320), (x + xoff + 8, 1280), (x + xoff + 30, 1250), (x + xoff + 60, 1230)), stroke: st(blue, w))
    circle(x + xoff, 1385, 14, fill: blue, stroke: none)
    curve(((x + xoff, 1385), (x + xoff, 1300), (x + xoff + 10, 1240)), stroke: st(blue, w))
  }
  curve(((xoff + 80, 1250), (xoff + 200, 1150), (xoff + 330, 1050), (xoff + 420, 900), (xoff + 470, 720), (xoff + 500, 500), (xoff + 520, 300), (xoff + 520, 180)), stroke: st(blue, w))
  curve(((xoff + 500, 500), (xoff + 540, 380), (xoff + 560, 250), (xoff + 570, 180)), stroke: st(o, w))
  for (i, x) in rpts.enumerate() {
    curve(((x + xoff, 1380), (x + xoff, 1310), (x + xoff - 10, 1250)), stroke: st(red, w))
    circle(x + xoff, 1385, 14, fill: red, stroke: none)
  }
  curve(((xoff + 640, 1250), (xoff + 700, 1080), (xoff + 770, 900), (xoff + 850, 800), (xoff + 930, 720), (xoff + 980, 560), (xoff + 995, 420), (xoff + 990, 260), (xoff + 950, 180)), stroke: st(red, w))
  curve(((xoff + 950, 180), (xoff + 850, 300), (xoff + 740, 380), (xoff + 660, 420), (xoff + 640, 520)), stroke: st(o, w))
  curve(((xoff + 640, 520), (xoff + 620, 400), (xoff + 570, 240), (xoff + 570, 180)), stroke: st(o, w))
  // 绿色突变点
  circle(xoff + 505, 430, 15, fill: green, stroke: none)
  circle(xoff + 498, 470, 15, fill: green, stroke: none)
  // 紫色近期变异
  for (x, y) in ((xoff + 480, 740), (xoff + 300, 1000), (xoff + 380, 1080), (xoff + 760, 1080), (xoff + 880, 840), (xoff + 850, 1100)) {
    circle(x, y, 16, fill: purple, stroke: none)
  }
  curve(((xoff + 480, 740), (xoff + 230, 620), (xoff + 140, 450)), stroke: st(o, 2.5pt), mark: (end: "stealth", scale: 1.5, fill: o))
  txt(xoff + 130, 450, "近期\n群体特异\n变异", size: 11.1pt, anchor: "west")
})
