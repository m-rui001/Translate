// 图 2.114 —— 电泳条带图：左为凝胶照片、右为条带模式(A–G 区段与 Type 1/2-1/2 泳道)
// 原图 795×724
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 795
#let H = 724
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let gbg = rgb("#d8d8d8")
  // 外框
  rect(75, 10, 720, 665, stroke: st(o, 2.5pt))
  ln((400, 10), (400, 665), stroke: st(o, 2.5pt))
  // 左半：凝胶深色斑点
  let spot(cx, cy, rx, ry, col) = {
    let pts = ()
    for i in range(0, 21) {
      let t = i / 20 * 6.283
      pts.push((cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
    }
    pl(pts, fill: col, stroke: none, close: true)
  }
  let dark = rgb("#3a3a3a")
  // lane 1
  spot(138, 130, 17, 14, dark); spot(138, 240, 17, 14, dark); spot(138, 420, 24, 22, dark); spot(138, 540, 24, 22, dark)
  // lane 2-1
  spot(265, 130, 8, 7, rgb("#555555")); spot(265, 240, 8, 8, dark); spot(265, 340, 11, 11, dark); spot(265, 420, 24, 24, dark); spot(265, 540, 12, 11, rgb("#666666"))
  // lane 2
  spot(380, 130, 11, 10, rgb("#555555")); spot(380, 240, 11, 10, dark); spot(380, 350, 14, 14, dark); spot(380, 420, 20, 20, dark)
  // 右半：示意图泳道
  let hatchBand(x, y, w, h) = {
    rect(x, y, x + w, y + h, fill: white, stroke: st(o, 2pt))
    for k in range(1, 5) {
      ln((x + k * w / 5, y + h), (x + k * w / 5 - h, y), stroke: st(o, 1pt))
    }
  }
  let solidBand(x, y, w, h) = rect(x, y, x + w, y + h, fill: rgb("#2a2a2a"), stroke: none)
  // 泳道 x 起点
  let lanes = (465, 550, 635)
  let bw = 45
  for lx in lanes {
    hatchBand(lx, 88, bw, 8)
  }
  // g 行已画；f/e 行全有
  for lx in lanes { solidBand(lx, 140, bw, 18) }
  for lx in lanes { solidBand(lx, 215, bw, 16) }
  // d 行：仅 2-1 与 2
  solidBand(lanes.at(1), 295, bw, 14); solidBand(lanes.at(2), 290, bw, 18)
  // c 行：仅 1
  solidBand(lanes.at(0), 365, bw, 18)
  // b 行：2-1 与 2
  solidBand(lanes.at(1), 372, bw, 10); solidBand(lanes.at(2), 390, bw, 22)
  // a 行：1 与 2-1
  solidBand(lanes.at(0), 480, bw, 20); solidBand(lanes.at(1), 485, bw, 14)
  // 右侧标签 g..a
  for (y, lab) in ((92, "g"), (149, "f"), (223, "e"), (302, "d"), (374, "c"), (395, "b"), (490, "a")) {
    txt(700, y, lab, size: 6.8pt, anchor: "west")
  }
  // 底部泳道标签
  txt(485, 685, "1", size: 6.8pt); txt(570, 685, "2-1", size: 6.8pt); txt(650, 685, "2", size: 6.8pt)
  txt(485, 630, "1", size: 6.8pt); txt(570, 630, "2-1", size: 6.8pt); txt(650, 630, "2", size: 6.8pt)
  txt(2, 685, "Type", size: 6.8pt)
  txt(690, 655, "Origin", size: 6.8pt)
  // 极性
  circle(40, 75, 24, stroke: st(o, 2.5pt)); txt(40, 75, "+", size: 10pt)
  circle(40, 595, 24, stroke: st(o, 2.5pt)); txt(40, 595, "−", size: 10pt)
})
