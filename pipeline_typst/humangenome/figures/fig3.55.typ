// 图 3.55 —— 现代人起源情形 I：Recent African Origin（大洋洲共享箭头）与情形 II
// 原图 412×595
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 412
#let H = 595
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let bl = rgb("#8fb8d8")
  let blueb = rgb("#5a8ab8")
  // 虚线
  for x in (25, 176, 315) { ln((x, 10), (x, 530), stroke: st(rgb("#bbbbbb"), 0.6pt, dash: "dashed")) }
  // 上半：情形 I
  txt(108, 5, "", size: 1pt)
  // 四条横带（带缺口）
  let band(y, x0, x1) = rect(x0, y, x1, y + 13, fill: bl, stroke: none)
  // Europe
  band(30, 190, 380); band(62, 190, 380); band(90, 200, 380)
  band(120, 190, 380); band(150, 190, 380)
  // Asia
  band(182, 150, 380); band(214, 150, 380); band(242, 150, 380)
  // Oceania
  band(274, 120, 380); band(305, 100, 380); band(330, 130, 380)
  // 左侧斜向汇合带
  pl(((20, 12), (40, 12), (120, 250), (120, 340), (40, 340)), fill: bl, stroke: none, close: true)
  // 大箭头（浅蓝，深边）
  let bigarrow(x, y, w, h) = {
    pl(((x, y), (x + w, y), (x + w, y + h), (x + w + 12, y + h), (x + w / 2, y + h + 18), (x - 4, y + h), (x, y + h)), fill: bl, stroke: st(blueb, 1pt), close: true)
  }
  bigarrow(30, 8, 40, 22)
  bigarrow(55, 60, 30, 25)
  bigarrow(95, 120, 26, 28)
  bigarrow(140, 170, 24, 28)
  // 双向小箭头
  for (x, y0, y1) in ((168, 35, 105), (212, 35, 105), (268, 35, 105), (318, 35, 105), (168, 125, 195), (212, 125, 195), (268, 125, 195), (318, 125, 195), (120, 240, 320), (168, 240, 320), (268, 240, 320), (318, 240, 320)) {
    arr((x, y0), (x, y1), col: o, t: 1.4pt, scale: 0.5, both: true)
  }
  for (y, lab) in ((55, "Europe"), (190, "Asia"), (285, "Oceania")) { txt(390, y, lab, size: 6pt, anchor: "west") }
  // 下半：情形 II
  txt(10, 352, "Recent African Origin", size: 9.1pt, anchor: "west")
  let band2(y, x0, x1) = rect(x0, y, x1, y + 13, fill: bl, stroke: none)
  band2(377, 30, 380); band2(408, 30, 380); band2(436, 30, 380)
  band2(465, 60, 380); band2(493, 60, 380); band2(520, 90, 380)
  // 多条斜带汇合
  pl(((20, 365), (60, 365), (210, 500), (210, 525), (180, 525), (30, 400)), fill: bl, stroke: none, close: true)
  pl(((180, 390), (210, 390), (280, 520), (250, 520)), fill: bl, stroke: none, close: true)
  pl(((230, 390), (260, 390), (350, 520), (320, 520)), fill: bl, stroke: none, close: true)
  pl(((280, 390), (310, 390), (390, 500), (390, 525), (360, 525)), fill: bl, stroke: none, close: true)
  bigarrow(70, 372, 32, 22); bigarrow(160, 372, 32, 22); bigarrow(255, 372, 32, 22); bigarrow(330, 372, 32, 22)
  for (y, lab) in ((382, "Africa"), (425, "Europe"), (470, "Asia"), (510, "Oceania")) { txt(390, y, lab, size: 6pt, anchor: "west") }
  // 时间轴
  ln((20, 548), (380, 548), stroke: st(o, 1pt))
  for (x, lab) in ((25, "2M"), (176, "1M"), (360, "0")) {
    ln((x, 544), (x, 552), stroke: st(o, 1pt))
    txt(x, 566, lab, size: 7.6pt)
  }
  txt(200, 588, "Time Before Present (years)", size: 7.6pt)
})
