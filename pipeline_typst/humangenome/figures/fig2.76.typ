// 图 2.76 —— 不完全谱系分选：H-C 快速合并(55%)，H-C/C-G/H-G 未快速合并(各 15%)
// 原图 3814×1656，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3814
#let H = 1656
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let red = rgb("#f06a4a")
  let blue = rgb("#3030c8")
  let w = 4pt
  txt(120, 40, "人–黑猩猩快速溯祖", size: 8.6pt, anchor: "west")
  txt(1320, 40, "人–黑猩猩不快速溯祖", size: 8.6pt, anchor: "west")
  ln((1250, 90), (1250, 1380), stroke: st(rgb("#888888"), 12pt))
  txt(350, 130, "A. 人–黑猩猩树", size: 9.2pt)
  txt(1500, 120, "B. 人–黑", size: 9.2pt); txt(2300, 120, "C. 黑–大", size: 9.2pt); txt(3080, 120, "D. 人–大", size: 9.2pt)
  // 通用四面板：xoff, 两条蓝色横线高度, 叶标签
  let panel(xoff, x, ycoord) = {
    // 竖立谱系线（节间 + 种群支）
    let xs = (x)
    ln((x - 60, 1250), (x - 110, 760), stroke: st(o, w)); ln((x - 110, 760), (x - 150, 600), stroke: st(o, w))
    ln((x, 760), (x, 600), stroke: st(o, w))
    ln((x + 60, 1250), (x + 110, 760), stroke: st(o, w)); ln((x + 110, 760), (x + 150, 600), stroke: st(o, w))
    // 辅助蓝线
    ln((x - 300, 500), (x + 300, 500), stroke: st(blue, 3pt))
    ln((x - 300, 760), (x + 300, 760), stroke: st(blue, 3pt))
    // 三叶红谱系
    curve(((x - 120, 1180), (x - 100, 1100), (x - 80, 1000), (x - 60, 900), (x - 30, 820), (x - 10, 740), (x + 10, 660), (x + 30, 580), (x + 20, 500), (x + 40, 420), (x + 10, 340), (x, 280)), stroke: st(red, w))
    curve(((x, 1180), (x + 10, 1100), (x - 10, 1020), (x + 10, 940), (x + 30, 860), (x + 20, 780), (x + 60, 700), (x + 40, 620), (x + 60, 540), (x + 40, 460), (x + 30, 380), (x + 40, 300), (x + 20, 280)), stroke: st(red, w))
    curve(((x + 120, 1180), (x + 110, 1100), (x + 130, 1020), (x + 110, 940), (x + 90, 860), (x + 100, 780), (x + 70, 700), (x + 90, 620), (x + 80, 540), (x + 60, 460), (x + 50, 380), (x + 60, 300), (x + 40, 280)), stroke: st(red, w))
    // 红点
    for dx in (-120, 0, 120) { circle(x + dx, 1200, 14, fill: red, stroke: none) }
    // 叶 H C G
    txt(x - 160, 1280, "H", size: 11.5pt); txt(x, 1280, "C", size: 11.5pt); txt(x + 160, 1280, "G", size: 11.5pt)
  }
  panel(0, 390, 0)
  txt(300, 330, "HC", size: 8.6pt, fill: blue, anchor: "east")
  txt(210, 370, "祖先", size: 8.6pt, fill: blue, anchor: "east"); txt(180, 450, "群体", size: 8.6pt, fill: blue, anchor: "east")
  curve(((340, 480), (370, 560), (410, 600)), stroke: st(blue, 3pt), mark: (end: "stealth", scale: 1.0, fill: blue))
  txt(680, 320, "HCG", size: 8.6pt, fill: blue, anchor: "west"); txt(660, 410, "祖先", size: 8.6pt, fill: blue, anchor: "west"); txt(680, 500, "群体", size: 8.6pt, fill: blue, anchor: "west")
  curve(((670, 470), (640, 560), (580, 590)), stroke: st(blue, 3pt), mark: (end: "stealth", scale: 1.0, fill: blue))
  // T1/T2
  ln((90, 760), (90, 1000), stroke: st(blue, 4pt))
  arr((80, 1000), (80, 760), col: blue, t: 4pt, scale: 0.7, both: true)
  txt(50, 880, "T", size: 10.4pt, fill: blue); txt(70, 930, "1", size: 6.9pt, fill: blue)
  arr((80, 500), (80, 760), col: blue, t: 4pt, scale: 0.7, both: true)
  txt(50, 620, "T", size: 10.4pt, fill: blue); txt(70, 670, "2", size: 6.9pt, fill: blue)
  // 概率文字
  txt(40, 1450, "概率：1−e", size: 9.8pt, anchor: "west")
  txt(690, 1430, "−T", size: 6.9pt, anchor: "west"); txt(740, 1440, "2", size: 6pt, anchor: "west"); txt(770, 1430, "/2N", size: 6.9pt, anchor: "west"); txt(850, 1440, "HC", size: 6pt, anchor: "west")
  txt(420, 1570, "55%", size: 11.5pt, fill: red)
  // B/C/D
  panel(1, 1560, 0); panel(1, 2360, 0); panel(1, 3150, 0)
  for (x, lab) in ((1500, "1"), (2310, "1"), (3100, "1")) {
    txt(x, 1440, lab, size: 12.7pt, anchor: "east")
    txt(x + 10, 1440, "3", size: 12.7pt, anchor: "east")
  }
  txt(1620, 1430, "e", size: 9.8pt, anchor: "west"); txt(1660, 1410, "−T", size: 6.9pt, anchor: "west"); txt(1720, 1440, "/2N", size: 6.9pt, anchor: "west"); txt(1810, 1460, "HC", size: 6pt, anchor: "west")
  txt(2390, 1430, "e", size: 9.8pt, anchor: "west"); txt(2420, 1410, "−T", size: 6.9pt, anchor: "west"); txt(2480, 1440, "/2N", size: 6.9pt, anchor: "west"); txt(2560, 1460, "HC", size: 6pt, anchor: "west")
  txt(3170, 1430, "e", size: 9.8pt, anchor: "west"); txt(3200, 1410, "−T", size: 6.9pt, anchor: "west"); txt(3260, 1440, "/2N", size: 6.9pt, anchor: "west"); txt(3340, 1460, "HC", size: 6pt, anchor: "west")
  txt(1650, 1580, "15%", size: 11.5pt, fill: red); txt(2440, 1580, "15%", size: 11.5pt, fill: red); txt(3220, 1580, "15%", size: 11.5pt, fill: red)
})
